"""Render with python media/film.py - silent.mp4 or supply a voice directory
in place of the dash. See media/README.md for full reproduction details."""
from PIL import Image,ImageDraw,ImageFont
import sys,os,math,subprocess as sp
from functools import lru_cache
from pathlib import Path
F=16
root=Path(os.getenv('FONT_ROOT','/usr/share/fonts/truetype/artifacts'))
@lru_cache(None)
def font(sz,style):
    return ImageFont.truetype(str({'t':root/'lora/Lora_400Regular.ttf','b':root/'inter/Inter_700Bold.ttf','a':root/'inter/Inter_400Regular.ttf','m':'/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf'}[style]),sz)
ink='#101f32'; pale='#f8f6ec'; cyan='#6be3c6'; hot='#ff9f52'; gray='#a6bdc9'; line='#30465c'
def txt(x,y,s,size=30,color=pale,style='a',anchor='lm'):
    f=font(size,style)
    box=D.textbbox((x,y),s,font=f,anchor=anchor)
    assert box[0]>0 and box[2]<1280,(s,box)
    D.text((x,y),s,font=f,fill=color,anchor=anchor)
def dot(x,y,r,col):
    D.ellipse((x-r,y-r,x+r,y+r),fill=col)
def lim(v):return min(max(v,0),1)
def ease(v):
    a=lim(v)
    return a*a*(3-2*a)
def head(n,topic,title):
    txt(66,49,'TWO SCALES     /     '+topic,19,cyan,'b')
    txt(1210,49,'JSP-000003',19,gray,'a','rm')
    D.line((66,81,1214,81),line,2)
    txt(65,138,title,53,pale,'t')
def center(y,t,s=32,col=pale,st='m'):
    txt(640,y,t,s,col,st,'mm')
def caption(t):
    for a,b,s in cues:
        if a<=t<b:
            for j,l in enumerate(s.split('|')):
                center(636+38*j if '|' in s else 651,l,29,pale,'a')
cues=[
(1,2.8,'Double the input.'),(2.8,6.3,'The reading grows almost sixteen times as large.'),(6.3,10,'A fourth power does exactly that.'),(10,15.7,'So, have we found a zero of order four?'),(16,19.9,"Let’s move closer to zero and try again."),
(20.5,23.4,'Watch the orange curve.'),(23.4,28.5,'The ratio drops, all the way down towards four.'),(28.5,32.8,'We slipped in a tiny multiple of the square.'),(32.8,36.8,'Close enough to zero, the square wins.'),(36.8,40,'The order was two all along.'),
(40,42.2,'Try a point yourself.'),(42.2,46.8,'Put zero in for x, and seventeen in for y.'),(46.8,51,'Both sides give 289.'),
(51.3,53.5,'There’s another count.'),(53.5,58.1,'Reduce the equation modulo a prime and count the solutions.'),(58.1,63.5,'Counts at different primes build a function called the L-function.'),
(63.5,68,'Each row tests whether a sum of coefficients is even.'),
(68,71.5,'Look at the second row.'),(71.5,74.9,'The only one sits in column three.'),(74.9,79,'That forces the third coefficient to be even.'),
(79,81.4,'Every coefficient is even.'),(81.4,85.9,'We can halve the relation because this curve|has no rational point of order two.'),
(85.9,87.3,'Repeat forever.'),(87.3,89.7,'Only zero can survive.'),(89.7,92.7,'The four points give four independent directions.'),
(92.7,97,'We call the total number of independent directions the rank.'),
(97,102,'Near the center, look for the first power|with a nonzero coefficient.'),(102,106,'Its exponent is the analytic rank.'),
(106,110.2,'The prediction is that these two ranks always agree.'),(110.2,113.5,'For our example, the completed function is even.'),(113.5,117,'Its expansion uses only even powers.'),
(117,122.5,'For our curve, three readings let us isolate the fourth power.'),(122.5,128.5,'Multiply by five, minus eight, and three, then add.'),(128.5,131.8,'The constant and the square cancel.'),(131.8,137,'We can measure the fourth coefficient|even if the square is still there.'),
(137.9,140.6,'So what rules out the square?'),(140.6,143,'The four points are independent.'),
(143,147,'Here we use one direction of the proof by OpenAI.'),(147,150,'The rank cannot exceed the order of vanishing.'),
(150,152.5,'The fourth coefficient is nonzero.'),(152.5,156,'Our numerical bounds give the other direction for this curve.'),
(156,159.5,'Read the essay to see which checks are formal.'),(159.5,163,'Together, those facts explain the sixteen.')]
def matrix(t):
    head(4,'INDEPENDENCE','Could a combination vanish?')
    center(222,'a P₁ + b P₂ + c P₃ + d P₄ = 0',34,pale)
    for j,k in enumerate(['Prime','a','b','c','d']):
        txt(153+j*123,284,k,24,gray,'b','mm')
    for i,(p,row) in enumerate([(5,[0,1,1,0]),(11,[0,0,1,0]),(23,[1,0,1,0]),(73,[0,1,1,1])]):
        y=338+61*i
        if (68<=t<77 and i==1) or t>=77+[0,0,.7,1.4][i]:
            D.rounded_rectangle((84,y-26,693,y+26),10,fill=line)
        txt(153,y,str(p),29,pale,'m','mm')
        for j,v in enumerate(row):
            txt(276+123*j,y,str(v),32,hot if v else gray,'b','mm')
    if t<68:
        txt(752,353,'Reduce each point.',28,cyan,'b')
        txt(752,413,'Multiply by half the',27,pale)
        txt(752,453,'finite group size.',27,pale)
        txt(752,525,'0 = identity    1 = order two',23,gray)
    elif t<81.4:
        for j,(when,msg) in enumerate([(68,'11     c is even'),(77,'5       b + c is even'),(77.7,'23     a + c is even'),(78.4,'73     b + c + d is even')]):
            if t>=when:txt(755,326+j*62,msg,28,cyan if j==0 else pale,'m')
    else:
        txt(740,333,'At the prime 3',29,cyan,'b')
        txt(740,394,'Group size = 7',30,pale)
        txt(740,456,'No rational 2-torsion',29,pale)
        if t>=86:txt(740,524,'a = b = c = d = 0',33,hot,'m')
def frame(clock):
    global D
    im=Image.new('RGB',(1280,720),ink);D=ImageDraw.Draw(im)
    if clock<51:t=clock
    elif clock<63.5:t=clock+3
    elif clock<97:t=60
    elif clock<117:t=70
    elif clock<143:t=clock-43
    elif clock<150:t=100+6.6*(clock-143)/7
    elif clock<159.5:t=108
    elif clock<163:t=112
    else:t=116
    if 63.5<=clock<89.7:matrix(clock)
    elif 89.7<=clock<97:
        head(4,'THE LATTICE','How many independent directions?')
        center(284,'P₁       P₂       P₃       P₄',55,cyan)
        center(392,'No nontrivial integer relation',37)
        center(514,'rank E(ℚ) ≥ 4',46,hot)
    elif 152.5<=clock<159.5:
        head(6,'EVIDENCE','Where the two bounds meet')
        center(275,'4  ≤  rank  ≤  order  ≤  4',47,cyan)
        center(372,'Lean proves the implication from the numerical bounds.',29)
        center(444,'Arb checks the 24,000 individual comparisons.',29)
        center(515,'The general rank theorem is external.',27,hot)
    elif t<20:
        head(1,'A MEASUREMENT','When doubling looks like sixteen')
        txt(72,243,'Input',24,gray,'b')
        txt(247,243,'Reading relative to f(h)',24,gray,'b')
        for y,l,w,c in [(326,'h',51,cyan),(444,'2h',51+765*ease((t-1.5)/3.8),hot)]:
            txt(76,y,l,47,pale,'t')
            D.rounded_rectangle((247,y-29,247+w,y+29),radius=6,fill=c)
            if y==326 or t>5.3:txt(272+w,y,'1' if y==326 else '≈ 16',36,c,'b')
        if t>6:center(547,'(2h)⁴ / h⁴ = 16' if t<10.5 else 'Does the first nonzero term have degree 4?',34,cyan,'m')
    elif t<40:
        head(2,'A COUNTEREXAMPLE','One hidden term changes the answer')
        txt(84,218,'f(t) = t⁴ + 10⁻¹⁴ t²',33,hot,'m')
        txt(805,218,'Reference      f(t) = t⁴',27,cyan,'m')
        def val(v):return 4+12/(1+10**(2*v-14))
        X=lambda v:127+131*(v-3)
        Y=lambda v:494-(v-4)*17
        for r in [4,8,12,16]:
            D.line((127,Y(r),913,Y(r)),line,2);txt(102,Y(r),str(r),21,gray,'m','rm')
        for n,s in zip(range(3,10),'³⁴⁵⁶⁷⁸⁹'):txt(X(n),531,'10⁻'+s,21,gray,'m','mm')
        D.line((127,290,913,290),cyan,4)
        v=3+6*ease((t-20.8)/6.8)
        D.line([(X(3+i*.01),Y(val(3+i*.01))) for i in range(601)],'#865b40',3)
        D.line([(X(3+i*.01),Y(val(3+i*.01))) for i in range(1+int(100*(v-3)))],hot,6)
        dot(X(v),Y(val(v)),10,hot)
        txt(973,332,'f(2h) / f(h)',26,gray,'m')
        txt(966,402,f'{val(v):.4f}',50,hot,'b')
        txt(126,576,'Sampling distance h decreases from left to right',21,gray)
    elif t<54:
        head(3,'TRY IT   /   234446.a1','Four rational points on one curve')
        txt(74,228,'y² + xy = x³ − x² − 79x + 289',31,cyan,'m')
        X=lambda x:114+(x+11)*30
        Y=lambda y:404-y*6.1
        # Split the two real components. Parameterize the oval between its
        # discriminant roots, so the endpoints meet without stray chords.
        def delta(x):return 4*x**3-3*x*x-316*x+1156
        def root_in(a,b):
            assert delta(a)*delta(b)<0
            for _ in range(55):
                c=(a+b)/2
                if delta(a)*delta(c)<=0:b=c
                else:a=c
            return (a+b)/2
        lo,hi,start=root_in(-11,-10),root_in(5,5.5),root_in(5.5,6)
        for sign in (1,-1):
            for xs in [[lo+(hi-lo)*(1-math.cos(i*math.pi/360))/2 for i in range(361)],
                       [start+(7.3-start)*(i/100)**2 for i in range(101)]]:
                D.line([(X(x),Y((-x+sign*math.sqrt(max(0,delta(x))))/2)) for x in xs],gray,4)
        D.line((X(0),268,X(0),563),line,2);D.line((87,Y(0),613,Y(0)),line,2)
        for i,(x,y) in enumerate([(-10,7),(-9,19),(-8,23),(0,17)]):
            if t>=40+.6*i:
                col=hot if i==3 else cyan
                dot(X(x),Y(y),8,col);txt(745,222+i*62,'P'+str(i+1),25,col,'b');txt(829,222+i*62,f'({x}, {y})'.replace('-','−'),28,pale,'m')
        if t>45:txt(737,519,'17² = 289',42,hot,'m')
    elif t<66.4:
        head(4,'LOCAL DATA','Count the solutions modulo five')
        for x in range(5):
            txt(166+x*76,548,str(x),22,gray,'m','mm');txt(104,489-x*66,str(x),22,gray,'m','mm')
            for y in range(5):
                hit=(y*y+x*y-x**3+x*x+79*x-289)%5==0 and t>=54.4+x*.83
                dot(166+x*76,489-y*66,16 if hit else 4,cyan if hit else gray)
        txt(555,551,'x',26,gray);txt(74,208,'y',26,gray)
        if t>58:txt(653,253,'9 affine solutions',33,cyan,'b')
        if t>59:txt(653,320,'+ 1 point at infinity',29,gray)
        if t>60:txt(653,409,'a₅ = 5 + 1 − 10 = −4',36,pale,'m')
        if t>62:txt(653,497,'A trace for one Euler factor',29,hot)
    elif t<74:
        head(4,'BIRCH AND SWINNERTON-DYER','Two ways to count')
        center(302,'rank E(ℚ)   =   ordₛ₌₁ L(E, s)',57,cyan)
        center(434,'How many independent directions?     How many powers of (s − 1)?',29,pale,'a')
        center(533,'G(t) is the completed L-function at 1 + t. Its order is unchanged.',25,gray,'a')
        if clock<106:center(220,'L(E, 1 + t) = tᵐ × a factor nonzero at 0',26,hot)
    elif t<94:
        head(5,'THREE READINGS','Measure the fourth coefficient')
        center(220,'G(t) = C + A t² + D t⁴ + higher even powers',33,cyan)
        for j,name in enumerate(['Input','Weight','C','A h²','D h⁴']):
            x=[135,347,577,820,1070][j]
            txt(x,302,name,24,gray,'b','mm')
            for i,row in enumerate([['h','5','5','5','5'],['2h','−8','−8','−32','−128'],['3h','3','3','27','243'],['Sum','','0','0','120']]):
                if (j==0 and i<3) or t>=([79.8,81.3,82.8,85.5][i]):
                    txt(x,359+61*i,row[j],34,hot if j==1 or (j==4 and i==3) else cyan if i==3 else pale,'m','mm')
        D.line((64,511,1216,511),line,2)
    elif t<114:
        head(6,'THE LOGICAL STEP','Which coefficient comes first?')
        for i,s in enumerate(['C','A t²','D t⁴']):
            x=235+400*i
            txt(x,292,s,65,hot if i==2 else pale,'m','mm')
            if i<2 and t>101+i:D.line((x-79,342,x+79,242),cyan,6)
        if t<100:center(456,'Four independent points   →   rank at least 4',37,cyan)
        elif t<106.7:
            center(420,'OpenAI rank proof   ·   points force vanishing',29,gray,'a')
            center(510,'Order ≥ 4     ⇒     C = A = 0',43,cyan)
        elif t<110:
            center(411,'D ≈ 689.232782',46,hot)
            center(505,'Arb enclosures + analytic error bound',26,gray,'a')
        else:center(457,'G(2h) / G(h)   →   2⁴ = 16',49,cyan)
    else:
        head(7,'SOURCES   /   EXPOSITION','When doubling looks like sixteen')
        for j,(a,b) in enumerate([('Project','Yuqi Meng   /   BSD-TwoScales'),('Rank argument','OpenAI, elliptic curves over ℚ, 19 December 2026'),('Computations','PARI/GP and Arb. Lean checks conditional bounds.'),('Production','ChatGPT assistance and synthetic narration')]):
            txt(68,251+77*j,a,24,cyan,'b');txt(356,251+77*j,b,26,pale,'m')
        center(595,'See the companion essay for the hypotheses and references.',26,gray,'a')
    if t<114:D.line((66,599,1214,599),line,2)
    caption(clock)
    D.rectangle((0,714,1280*clock/171,720),fill=cyan)
    return im

if __name__=='__main__':
    folder,dest=sys.argv[1:]
    cmd=['ffmpeg','-loglevel','error','-y','-f','rawvideo','-pix_fmt','rgb24','-s','1280x720','-r',str(F),'-i','-']
    if folder!='-':
        inputs=[('0',1,20,1),('1',.4,20,20.4),('N0',.2,9.78,40.2),
                ('3',.4,12.28,51.4),('N1',6.5,16.88,68),('N2',.2,10.4,79.2),
                ('N2',12.62,19.9,89.7),('N3',.2,19.8,97.2),('4',.2,20,117.2),
                ('5old',.5,5.85,137.5),('N4',.2,7,143.2),('5old',12.9,15.5,150),
                ('N4',13.18,20,152.6),('5old',15.85,20,159.45)]
        filters=''
        for j,(file,a,b,d) in enumerate(inputs,1):
            cmd+=['-i',str(Path(folder)/(file+'.wav'))]
            filters+=f'[{j}:a]atrim=start={a}:end={b},asetpts=PTS-STARTPTS,afade=t=in:d=0.04,afade=t=out:st={b-a-.06}:d=0.05,adelay={round(1000*d)}:all=1[v{j}];'
        filters+=''.join(f'[v{i}]' for i in range(1,len(inputs)+1))+f'amix=inputs={len(inputs)}:normalize=0,apad=whole_dur=171,alimiter=limit=0.93[m]'
        cmd+=['-filter_complex',filters,'-map','0:v','-map','[m]','-c:a','aac','-b:a','160k']
    cmd+=['-c:v','libx264','-threads','4','-crf','16','-preset','veryfast','-pix_fmt','yuv420p','-movflags','+faststart',dest]
    p=sp.Popen(cmd,stdin=sp.PIPE)
    for i in range(171*F):p.stdin.write(frame(i/F).tobytes())
    p.stdin.close()
    if p.wait():raise SystemExit('Encoding failed')
