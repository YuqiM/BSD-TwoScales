"""From the repo root, python edition2/render.py tempdir [list-of-eight-wavs].
Without the private voice stems, render part II with silent captions."""
import sys,json,subprocess as sp
from pathlib import Path
from PIL import Image,ImageDraw
sys.path.insert(0,'media')
import film as f
from film import head,center,txt,dot,cyan,hot,pale,gray,ink,line
dest=Path('edition2')
work=Path(sys.argv[1])
work.mkdir(exist_ok=True)
rows=json.loads((dest/'script.json').read_text())
topics=['THE BLIND SPOT','MEASUREMENT ERROR','FROBENIUS','READING A ZERO','LOCAL SAVINGS','POINTS TO ZEROS','ZEROS TO POINTS','RECOVERING POINTS']
data="""Part II    /    The missing square|f(t) = t⁴|g(t) = t⁴ + εt²     (ε > 0)|order 4     /     order 2
Three probes|h                 2h                 3h|5 × 1         −8 × 4          3 × 9|5 − 32 + 27 = 0
What survives?|5 − 128 + 243 = 120|120h⁴  /  120h⁴  =  1|f and g agree on every filtered test
An instrument with a blind spot|M(g − f) = M(εt²) = 0|D ≠ 0     ⇒     order at most 4|What rules out the lower powers?
Which way does the error pull?|5x  −  8y  +  3z|y  →  y + e|change in numerator = −8e
All three errors line up|(+e,  −e,  +e)|5e + 8e + 3e = 16e|radius  =  16e / (120h⁴)
Take half the step|h    →    h / 2|1 / h⁴    × 16           h²    × ¼|noise grows     /     sixth-power bias falls
The quietest step|14Bh²   +   2e / (15h⁴)|u⁶ = 2e / (105B)|degree-six model     •     B, e > 0
Count the solutions|p = 5      /      9 affine + 1 at infinity|10 − (5 + 1) = +4|baseline = field size + one
Which points stay put?|F(x, y) = (x⁵, y⁵)|F(P) = P|5 elements inside a field of 25
Two curves on a surface|graph     (P, F(P))|diagonal     (P, P)|intersection  ⇔  fixed point
A different baseline|A₂ = (−4)² − 2 × 5 = 6|26 − 6 = 20|excess at 5     +4        /        at 25     −6
Make a product speak|L(s) = (s − 1)⁴ H(s)     •     H(1) ≠ 0|L′ / L = 4 / (s − 1) + H′ / H|each copy adds one
One function, two descriptions|near 1        residue = order m|far right        product → sum|logarithmic derivative
The prime five|log(5) × (4 · 5⁻ˢ − 6 · 5⁻²ˢ + …)|absolute convergence for Re(s) > 3/2|What happens near the center?
Weight by overlap|0 ≤ j log p ≤ L|weight proportional to L − j log p|averaging theorem     /     manuscript §1.3
A miniature saving|g(x) = a + bx|g(0) = 0     ⇒     a = 0|one free slope
Two tests become one|g(5) = 0     ⇒     5b = 0|over the rationals     b = 0|modulo 5     every b works
One dimension saved|over the rationals      2 constraints|modulo five      1 constraint|analogy for local overlap
Spaces inside spaces|V₀ ⊇ V₁ ⊇ V₂ ⊇ V₃|more vanishing  →  less freedom|move the conditions and compare
A different kind of length|ĥ(nP) = n² ĥ(P)|canonical height = squared length|ignore torsion
Choose the units|⟨uᵢ, uⱼ⟩ = 0    for i ≠ j|rows     ≥     2r|normalized comparison in the limit
Read by columns|2r  ≤  r + Q     in the limit|8  ≤  4 + Q|four units still needed
The correction remembers the zero|averaged Q   →   m|2r ≤ r + m     ⇒     r ≤ m|OpenAI manuscript     /     chapters 2–7
Freedom in two variables|3 × 5 = 15|w₁w₂ − m |q|²|normalized dimension in the allowed range
The price of coupling|m = 2      |q| = 1|15 − 2 × 1² = 13|range check     15 ≥ 4
Find an angle from lengths|‖u‖² + ‖v‖²|‖u + v‖² = ‖u‖² + ‖v‖² + 2⟨u,v⟩|the cross term measures alignment
From pairs to a table|⟨u,v⟩ = 0     ⇒     u ⟂ v|Gᵢⱼ = ⟨uᵢ,uⱼ⟩|a Gram matrix
A misleading average|[ 1   1 ]     [ 1  −1 ]       [ 1   0 ]|[ 1   1 ]     [−1   1 ]       [ 0   1 ]|rank 1        rank 1       mean rank 2
Directions still need points|second moments constrain fluctuations|if injective     →     slope keeps rising|a fixed upper bound forces a kernel
Return to the rationals|a point in the support     →     degree d|too many degree-one places if d > 1|positive cost for every nonzero relation
Which terms did we throw away?|m ≤ r      and      r ≤ m|4 ≤ r ≤ m ≤ 4     for our example*|*uses external results and numerical checks"""
scenes=[a.replace('|q|','‖q‖').split('|') for a in data.splitlines()]
cn='把输入加倍。/读数几乎变成原来的十六倍。/四次方正有这个性质。/我们找到四阶零点了吗？/靠近零点再试。/看橙色曲线。/比值一路下降，趋近于四。/我们加了一个系数很小的二次项。/离零足够近时，二次项占主导。/零点一直是二阶的。/亲手验算一个点。/代入横坐标零、纵坐标十七。/两边都是二百八十九。/还有一种计数。/将方程对素数取模，再数解。/不同素数处的计数构成一个 L 函数。/每行检验若干系数之和是否为偶数。/看第二行。/唯一的一个一在第三列。/所以第三个系数是偶数。/每个系数都是偶数。/这条曲线没有二阶有理点，所以关系可以除以二。/无限重复。/只有零能留下。/这四个点给出四个独立方向。/独立方向的最大数目称为秩。/在中心附近找第一个系数非零的幂次。/它的指数就是解析秩。/猜想预言两个秩总是相同。/这里的完备函数关于中心是偶函数。/展开式中只有偶次幂。/对这条曲线，三个读数能提取四次项。/分别乘以五、负八和三，再相加。/常数项和二次项消去。/即便二次项存在，仍能估计四次项系数。/那如何排除二次项？/四个点相互独立。/这里用到 OpenAI 证明的一个方向。/秩不超过零点阶数。/四次项系数非零。/数值界给出这条曲线的另一侧界限。/哪些步骤经过形式验证？请看文章。/这些事实共同解释了十六。'.split('/')
assert len(cn)==len(f.cues)
caps=[(a,b,s.replace('|',' '),c) for (a,b,s),c in zip(f.cues,cn)]
trans=['# When doubling looks like sixteen','Yuqi Meng · AI-assisted text, translation and synthetic voice. The proof outline follows the external OpenAI manuscript. See Essay.pdf for assumptions and references.','## 0:00 · Experiment']+[v[2] for v in caps]
for i,rs in enumerate(rows):
    t=171+56*i
    trans+=['## %d:%02d · %s'%(t//60,t%60,topics[i].title())]
    for en,zh in rs:
        caps.append((t,t+7,en,zh));trans+=[en];t+=7
(dest/'Transcript.md').write_text('\n\n'.join(trans)+'\n')
def stamp(t):return '00:%02d:%02d.%03d'%(t//60,t%60,round(1000*t)%1000)
for k,lang in enumerate(['en','zh-CN']):
    (dest/('Film.'+lang+'.vtt')).write_text('WEBVTT\n\n'+''.join(stamp(a)+' --> '+stamp(b)+'\n'+[en,zh][k]+'\n\n' for a,b,en,zh in caps))
def shot(t):
    im=Image.new('RGB',(1280,720),ink);f.D=d=ImageDraw.Draw(im)
    j=int(t//14)
    if j==32:
        center(157,'When doubling looks like sixteen',55,pale,'t')
        center(277,'Yuqi Meng    /    BSD-TwoScales    /    Edition 2',31,cyan)
        center(368,'Proof guide based on the OpenAI manuscript of 19 December 2026',26)
        center(427,'AI-assisted writing, graphics, code and synthetic narration',26,gray)
        center(550,'See Essay.pdf for sources and limits of local verification.',27,hot)
        return im
    title,a,b,c=scenes[j];u=t%14
    head(j,'%02d    /    '%(j//4+1)+topics[j//4],title)
    center(228,a,38,cyan if u<7 else pale)
    center(307,b,38,hot if u>=7 else pale)
    p=f.ease((u-1)/9)
    def seg(x,y,X,Y,col=gray,w=3):d.line((x,y,X,Y),col,w)
    def grid(n,cut):
        for k in range(n):dot(500+70*(k%5),388+48*(k//5),13,hot if k>=cut else cyan)
    if j in [8,11,24,25]:
        grid([10,20,15,15][[8,11,24,25].index(j)],{8:6,11:20,24:15,25:13 if u>=7 else 15}[j])
    elif j in (6,7,15,0,3):
        for i in range(101):
            q=i/100;x=350+580*q
            vals=[q**2, (1-q)**4] if j in [6,7] else ([1-q] if j==15 else [q**4,q**2])
            for l,v in enumerate(vals):dot(x,502-139*v,3,hot if l else cyan)
        seg(350+p*580,356,350+p*580,511,pale,2)
    elif j in [19,16,17,18]:
        for k in range(1+int(3.99*p)):d.rectangle((367+47*k,362+19*k,913-47*k,510-19*k),outline=[cyan,gray,hot,pale][k],width=3)
    elif j in [26,27,20,21]:
        x=610+144*__import__('math').cos(p*1.570796);y=505-144*__import__('math').sin(p*1.570796)
        seg(610,505,780,505,cyan,5);seg(610,505,x,y,hot,5);seg(780,505,x+170,y);seg(x,y,x+170,y);seg(610,505,x+170,y+1,pale,3)
    elif j in [9,10]:
        for i in range(6):
            for k in range(6):dot(388+100*i,370+26*k,7,hot if k==5-i else line)
        for i,k in enumerate([5,2,3,1,4,0][:1+int(p*5)]):dot(388+100*i,370+26*k,12,cyan)
    elif j in [1,2,4,5]:
        vals={1:[5,-32,27],2:[5,-128,243],4:[0,-8,0],5:[5,8,3]}[j]
        seg(290,439,990,439)
        for i,v in enumerate(vals):
            x=410+230*i
            seg(x,439,x,439-v*73/max(map(abs,vals))*(.15+.85*p),[cyan,hot,pale][i],60)
    else:
        for i in range(4):
            labels={12:['× t','× t','× t','× t'],13:['L','L′ / L','pole','m'],14:['+4','−6','…','?'],22:['2','4','6','8'],23:['Q','mean','limit','m'],28:['+1','−1','mean','0'],29:['tests','slope','bound','kernel'],30:['P','K','d','1'],31:['4','r','m','4']}[j]
            x=310+220*i;col=hot if p>=i/4 else line
            if i:seg(x-158,430,x-62,430,col)
            dot(x,430,61,col);dot(x,430,56,ink)
            txt(x,430,labels[i],25,pale,'m','mm')
    center(560,c,29,cyan if u>=7 else gray)
    seg(65,600,1215,600,line,2);seg(65,600,65+1150*u/14,600,cyan,2)
    words=rows[j//4][int(t//7)%8][0].split()
    lines=['']
    for w in words:
        if f.font(27,'a').getlength(lines[-1]+' '+w)>1155:lines.append('')
        lines[-1]=(lines[-1]+' '+w).strip()
    assert len(lines)<=2
    for n,l in enumerate(lines):center(655-18*(len(lines)-1)+37*n,l,27,pale,'a')
    return im
for t in range(0,457,7):shot(t)
v=work/'part2.mp4'
p=sp.Popen(['ffmpeg','-y','-loglevel','error','-f','rawvideo','-pix_fmt','rgb24','-r','6','-s','1280x720','-i','-','-threads','4','-crf','16','-pix_fmt','yuv420p',str(v)],stdin=sp.PIPE)
for i in range(457*6):p.stdin.write(shot(i/6).tobytes())
p.stdin.close()
assert not p.wait()
if len(sys.argv)==2:sys.exit()
args=['ffmpeg','-loglevel','error','-y','-i','media/rc1/TwoScales-Film.mp4','-i',str(v)]
fc='[0:v]fps=16,setsar=1[v0];[1:v]fps=16,setsar=1[v1];[v0][v1]concat=n=2:v=1:a=0[v];'
for path in Path(sys.argv[2]).read_text().splitlines():args+=['-i',path]
for i in [0]+list(range(2,10)):
    fc+=f'[{i}:a]atrim=duration={56 if i else 171},asetpts=PTS-STARTPTS,aresample=44100,aformat=channel_layouts=mono[a{i}];'
fc+='[a0]'+''.join(f'[a{i}]' for i in range(2,10))+'concat=n=9:v=0:a=1,apad=whole_dur=628[a]'
sp.run(args+['-filter_complex',fc,'-map','[v]','-map','[a]','-threads','4','-crf','23','-c:v','libx264','-pix_fmt','yuv420p','-c:a','aac','-b:a','52k','-movflags','+faststart','-t','628',str(work/'Film.mp4')],check=True)
