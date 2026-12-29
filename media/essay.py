"""Render the illustrated companion. Run with the desired PDF path as argument."""
from reportlab.pdfgen.canvas import Canvas
from reportlab.pdfbase import pdfmetrics as pm
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.lib.colors import HexColor
from reportlab.lib.utils import simpleSplit
from pathlib import Path
import sys,os
root=Path(os.getenv('FONT_ROOT','/usr/share/fonts/truetype/artifacts'))
for f,file in [('r','inter/Inter_400Regular.ttf'),('b','inter/Inter_700Bold.ttf'),('t','lora/Lora_400Regular.ttf'),('m','/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf')]:
    pm.registerFont(TTFont(f,str(root/file)))
c=Canvas(sys.argv[1],pagesize=(612,792),invariant=1)
c.setTitle('When doubling looks like sixteen | An experiment in analytic rank')
c.setAuthor('BSD-TwoScales • Project initiated by Yuqi Meng • AI-assisted exposition')
dark='#132A3E'; sea='#086C68'; orange='#B84411'; gray='#465D68';rule='#CADAD8';paper='#FAFAF5'
def tx(x,y,s,size=11,f='r',col=dark,center=False):
    w=pm.stringWidth(s,f,size)
    if center:x-=w/2
    assert x>=12 and x+w<=602,(x,s,w)
    assert all(ord(z) in pm.getFont(f).face.charWidths for z in s),[(z,ord(z)) for z in s if ord(z) not in pm.getFont(f).face.charWidths]
    c.setFillColor(HexColor(col));c.setFont(f,size);c.drawString(x,792-y,s)
def ln(x,y,X,Y,col=rule,width=.75):
    c.setStrokeColor(HexColor(col));c.setLineWidth(width);c.line(x,792-y,X,792-Y)
def dot(x,y,R,col):
    c.setFillColor(HexColor(col));c.circle(x,792-y,R,fill=1,stroke=0)
def page(i,topic,title):
    global y
    c.setFillColor(HexColor(paper));c.rect(0,0,612,792,stroke=0,fill=1)
    tx(50,40,'BSD   /   TWO SCALES      +      '+topic.upper(),9,'b',sea)
    tx(503,40,'0%d   /   05'%i,9,'b',sea)
    ln(50,53,562,53)
    tx(49,99,title,30,'t');y=131
    ln(50,743,562,743)
    tx(50,763,'JSP-000003     /     Exposition     /     Edition 1.0 RC1',8.5,'b',gray)
    tx(467,763,'29 DEC 2026',8.5,'b',gray)
def paragraph(s,size=11.45):
    global y
    for l in simpleSplit(s,'r',size,510):
        tx(50,y,l,size);y+=size*1.47
    y+=7
def sub(s):
    global y
    y+=5;tx(50,y,s,15,'b',sea);y+=23
def eq(s,size=16):
    global y
    y+=7;tx(306,y,s,size,'m',orange,True);y+=30
def table(cols,rows,step=25):
    global y
    for i,row in enumerate(rows):
        ln(50,y-13,562,y-13)
        for x,s in zip(cols,row):tx(x,y+2,s,10.5,'m' if i else 'b',dark if i else sea)
        y+=step
    y+=6
def finish():
    print('End of content',y)
    assert y<758
    c.showPage()
page(1,'The experiment','When doubling looks like sixteen')
tx(50,128,'Yuqi Meng’s BSD-TwoScales project   /   AI-assisted essay and illustrations',10,'b',gray)
y=163
paragraph('Double the distance from a zero and the reading grows almost sixteenfold. That is what a fourth power does. Would you bet that the first nonzero term has degree four?')
paragraph('Try the following function. It contains a square so small that at first you could miss it. The ratio of two measurements cancels any common gain.')
eq('f(t) = t⁴ + εt²        R(h) = f(2h) / f(h) = 4 + 12h² / (ε + h²)',14)
y+=4
tx(51,y,'DOUBLING RATIO',9,'b',sea);tx(296,y,'Pure fourth power',9,'b',sea);tx(422,y,'With a small square',9,'b',orange)
start=y+22
X=lambda k:78+(k-3)*77
Y=lambda r:start+(16-r)*10.7
for r in [4,8,12,16]:
    ln(78,Y(r),540,Y(r));tx(49,Y(r)+4,str(r),10,'b',gray)
for k,g in zip(range(3,10),'³⁴⁵⁶⁷⁸⁹'):tx(X(k),Y(4)+20,'10⁻'+g,10,'m',gray,True)
ln(78,Y(16),540,Y(16),sea,2.2)
val=lambda k:4+12/(1+10**(2*k-14))
for j in range(360):
    u=3+j/60;v=u+1/60
    ln(X(u),Y(val(u)),X(v),Y(val(v)),orange,2.5)
for k in [3,7,9]:dot(X(k),Y(val(k)),3.5,orange)
y=Y(4)+43
tx(50,y,'Distance h shrinks to the right. The orange curve uses ε = 10⁻¹⁴.',10,'m',gray)
y+=33
paragraph('At one thousandth, the orange ratio is about 15.99999988. At one ten-millionth the two terms have equal size, and the ratio is ten. At one billionth it is about 4.0012. The order was two the entire time.')
sub('A reading from an elliptic curve')
paragraph('For the completed function of an elliptic curve the corresponding ratio is about 16.000000000060 at a distance of one millionth. This time the order really is four [3, 5]. To see why, we need a fact about rational points that the instrument cannot measure.')
finish()
page(2,'The two counts','What could a zero count?')
paragraph('Consider the elliptic curve labeled 234446.a1 in the LMFDB [1]. The rational solutions, together with the point at infinity, form a group. One solution is easy to spot. Put x equal to zero, and the equation says that the square of y is 289.')
eq('y² + xy = x³ − x² − 79x + 289')
paragraph('The Mordell–Weil theorem says that after removing the finite group of torsion points, the rational points form an integer lattice. Its number of independent directions is the algebraic rank. Four points that might supply such directions are')
eq('(−10, 7)      (−9, 19)      (−8, 23)      (0, 17)',15)
sub('The second count starts with remainders')
paragraph('Work modulo five. Each dot below represents a pair of residues satisfying the equation. Count the nine dots and include the point at infinity. The discrepancy from five plus one is minus four.')
for x in range(5):
    tx(82+25*x,y+118,str(x),9,'r',gray,True);tx(58,y+101-24*x,str(x),9,'r',gray,True)
    for a in range(5):
        hit=(a*a+x*a-x**3+x*x+79*x-289)%5==0
        dot(82+x*25,y+98-a*24,4.8 if hit else 1.6,sea if hit else rule)
tx(202,y+119,'x',9,'b',gray);tx(52,y-10,'y',9,'b',gray)
tx(230,y+16,'Each good prime p gives a trace',12,'b',sea)
tx(230,y+44,'aₚ = p + 1 − #E(Fₚ).',16,'m')
tx(230,y+77,'At p = 5 the Euler factor is',11,'r',gray)
tx(230,y+105,'1 / (1 + 4u + 5u²),   u = 5⁻ˢ.',14,'m',orange)
y+=152
paragraph('Replace 5 by p and 4 by the negative trace for each good prime. Multiply all these factors with the bad-prime factors in the region of absolute convergence. Modularity supplies the continuation of the resulting L-function to the center, s = 1 [2].')
sub('The Birch and Swinnerton-Dyer prediction')
paragraph('Write m for the first exponent with a nonzero coefficient in the Taylor expansion of L(E, 1 + t). A nonzero central value gives m = 0. The rank prediction says that m equals the number of independent rational directions, for every elliptic curve over the rationals. The refined formula also predicts the leading coefficient. We focus on the rank statement [2, 3].')
finish()
page(3,'Arithmetic','Why four points are enough')
paragraph('Four points on a curve need not be independent. One could be the sum of the other three. To rule out every integer relation, we can ask four small finite groups to reveal just one bit each.')
sub('A parity test for each relation')
paragraph('Reduce the points in the order given on page 2. At each prime below, the finite group has size twice an odd number. Multiply every reduced point by that odd number. The result is either the identity (0) or the unique point of order two (1). The group law makes this a homomorphism to the integers modulo two.')
table([55,133,233,328,391,455,518],[['Prime','Group size','Multiply by','P1','P2','P3','P4'],['5','10','5','0','1','1','0'],['11','18','9','0','0','1','0'],['23','30','15','1','0','1','0'],['73','82','41','0','1','1','1']])
paragraph('The rows come from the group computations in independence.gp [5]. Try solving for the parities of the four coefficients of a relation. Row two forces the third coefficient to be even. Rows one and three then force the second and first to be even. The last row takes care of the fourth.')
paragraph('Can we divide the relation by two? After halving the coefficients the new sum is killed by two. At the good prime 3 the group has order seven. Reduction injects rational two-torsion there, so this new sum must be zero. Repeating the argument forces every coefficient to be divisible by every power of two. All are zero. A torsion sum would give a relation on multiplication by its order.')
paragraph('Lean checks this descent in Parity.lean [5] given the four maps, their values and the absence of rational two-torsion. The reductions and the test at 3 are external inputs.',10.6)
sub('The step no ratio can replace')
paragraph('We have proved rank at least four. The points-to-vanishing direction of the external theorem [3] gives m at least four. This is where the deep arithmetic enters the example. If the coefficient of degree four is nonzero, the two bounds meet. Page 4 tests that coefficient without assuming the lower bound.')
finish()
page(4,'Analysis','Three readings, one coefficient')
paragraph('Set c = 2π / √234446 and complete the L-function as below. The extra factor is analytic and nonzero at zero, preserving m. The sign for this curve is positive, so the completed function is even [1, 5].')
eq('G(t) = c⁻¹⁻ᵗ Γ(1 + t) L(E, 1 + t) = C + A t² + D t⁴ + …',14)
paragraph('Suppose temporarily that C and A are unknown. A useful measurement should work even when those terms overwhelm the one we want. Multiply the readings at h, 2h and 3h by the following weights, then sum down the columns.')
table([55,148,247,344,445],[['Input','Weight','C','A h²','D h⁴'],['h','5','5','5','5'],['2h','−8','−8','−32','−128'],['3h','3','3','27','243'],['Total','','0','0','120']])
eq('D estimate = [5G(h) − 8G(2h) + 3G(3h)] / (120h⁴)',14)
paragraph('Why trust the last digits? The explicit even series has a bound B = 57,394,900 / 27 on the closed unit disk. Cauchy bounds each Taylor coefficient by B. The terms from degree six on contribute at most U(t) = Bt⁶ / (1 − t²) for real |t| below one. The numerator’s error is bounded by 5U(h) + 8U(2h) + 3U(3h), plus the weighted numerical errors. Dividing by 120h⁴ amplifies those errors too.')
sub('At a spacing of one ten-millionth')
paragraph('With the numerical inputs on page 5, the Lean implication gives the following strict interval for the real fourth coefficient of the explicit series. The standard split Mellin formula identifies it with the coefficient of G [5].')
eq('689.2327818  <  D  <  689.2327828',19)
paragraph('The inequalities now read 4 ≤ rank ≤ m ≤ 4. Factoring out the fourth power now proves that G(2h) / G(h) tends to sixteen. A positive D on its own would still allow a nonzero A.')
finish()
page(5,'Proof and evidence','What closes the argument?')
sub('How the external proof connects the counts')
paragraph('OpenAI’s December 19 manuscript [3] obtains the two inequalities separately. A key observation is that a point fixed by an iterate of Frobenius lies where its graph meets the diagonal. Such intersections encode point counts over finite fields. A weighted average of normalized counts detects the central order through the logarithmic derivative of the L-function.',10.9)
paragraph('For r independent rational directions, translate vanishing conditions on spaces of sections. A height comparison bounds the same change below by 2r and above by r + Q, to leading order. Q records coincidences after reduction. Uniform control of the errors lets the authors average Q to recover m. This gives r ≤ m. Conversely, varying pairs of conditions produces cross terms. Their Gram matrices detect directions of translation, from which the proof constructs independent rational points. This gives m ≤ r. Our example uses only the first direction.',10.9)
sub('Which steps can be checked here?')
paragraph('Write bₙ for the Dirichlet coefficients of L. The split series sums bₙ times the integral of (uᵗ + u⁻ᵗ) exp(−cnu) from 1 to infinity. Take 9,000 terms at h, 2h and 3h as on page 4. Multiply the real parts by 10³⁶. The target radius is 0.9 about each center below. The additional infinite tail costs at most 0.01 in these units.',10.9)
eq('68,923,278,231       1,102,772,451,695       5,582,785,536,708',13)
paragraph('Lean checks the signed totals and reduces the three enclosures to 24,000 individual comparisons. It bounds the rate c within 10⁻¹⁴⁰. Arb checks the remaining comparisons externally, using polynomial and incomplete-gamma evaluations. Both use the same coefficient routine. The local Lean proof remains conditional. The Mellin identification and the external rank proof also lie outside this audit.',10.9)
sub('Sources and review record')
urls=[
('1   LMFDB, curve 234446.a1. Equation, conductor and local data.','https://www.lmfdb.org/EllipticCurve/Q/234446/a/1'),
('2   MathDB #315850, rank statement over the rationals and refined formula.','https://mathdb.com/p/315850/birch-and-swinnerton-dyer-conjecture'),
('3   OpenAI, On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q, §1.','https://github.com/openai/math/tree/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026'),
('4   A. V. Sutherland, independent verification files for weak BSD, 20 December 2026.','https://math.mit.edu/~drew/openai-bsd/index.html'),
('5   BSD-TwoScales, code and numerical checks at c53b0fa4. See CERTIFICATION.md.','https://github.com/YuqiM/BSD-TwoScales/tree/c53b0fa4e4583c2b127b7a14c5a8515a116e5a54')]
for label,url in urls:
    tx(50,y,label,9.8,'r',sea);c.linkURL(url,(50,792-y-3,562,792-y+10),relative=0);y+=17
y+=6
paragraph('Yuqi Meng initiated the project. ChatGPT assisted with writing, mathematics, Lean code and numerical work. Independent human review is pending. The external verification [4] concerns the cited proof. This essay claims no original solution to BSD.',9.75)
finish()
c.save()
