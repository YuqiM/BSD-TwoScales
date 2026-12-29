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
    tx(503,40,'%02d   /   18'%i,9,'b',sea)
    ln(50,53,562,53)
    tx(49,99,title,30,'t');y=131
    ln(50,743,562,743)
    tx(50,763,'JSP-000003     /     Exposition     /     Edition 2.0',8.5,'b',gray)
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
paragraph('Work modulo five. Each dot below represents a pair of residues satisfying the equation. Count the nine dots and include the point at infinity. The baseline six minus the count ten gives a trace of minus four.')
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
paragraph('With the numerical inputs on page 6, the Lean implication gives the following strict interval for the real fourth coefficient of the explicit series. The standard split Mellin formula identifies it with the coefficient of G [5].')
eq('689.2327818  <  D  <  689.2327828',19)
paragraph('The inequalities now read 4 ≤ rank ≤ m ≤ 4. Factoring out the fourth power now proves that G(2h) / G(h) tends to sixteen. A positive D on its own would still allow a nonzero A.')
finish()
questions=iter([
('Can repeated trials eliminate the error?', 'Only with more assumptions. The same adverse sign pattern can recur on every trial.'),
('How much noise can the filter add?', 'Insert 0.91 times ten to the minus 36 for e on page 5. The radius is about 1.21 times ten to the minus 9, before allowing for the analytic remainder.'),
('Why is one arrow enough in our example?', 'The three readings supply an upper bound on m. The independent points supply a lower bound on r. Only the inequality connecting them is missing.'),
('Why does the second trace differ from sixteen?', 'Squaring a sum adds twice the product. Subtract twice five to keep just the sum of the squares.'),
('Where did the minus sign come from?', 'The derivative of p raised to minus s brings down minus log p. Check that the ten points at five therefore contribute with a positive sign.'),
('Try replacing five by twenty-five.', 'The two values must now agree modulo twenty-five. The image has index twenty-five even though reduction modulo five again loses just one test.'),
('Try r equal to four.', 'The row estimate asks for eight units in the limit. Translation alone contributes four to the column estimate. The difference must come from the correction.'),
('Double the shift.', 'A shift of L divided by three leaves two thirds of the interval. Twice the shift leaves one third. At a shift of L the pair disappears.'),
('What if the coupling doubles?', 'The formal substitution would give seven. But fifteen is smaller than sixteen, so this particular formula no longer justifies that answer.'),
('Check the angle example.', 'The cross term is thirty-one minus nine minus sixteen. Halving gives three. Dividing by the product of lengths gives cosine one quarter.'),
('Can all trials be deficient?', 'If they were, the expected squared deviation would be at least one sixteenth. The estimate excludes that possibility for large n.'),
('Why insist on a unique point?', 'The prime tests must all constrain the same coordinates. A different point for each finite list of primes would prevent the next argument.'),
('Try degree two.', 'A lower bound of 1.96 forces two degree-one places. One place alone would allow the estimate to hold over the rational numbers.'),
])
def note(text):
    global y
    a,b=next(questions)
    y=max(y+8,586)
    tx(50,y,a,12.3,'b',sea)
    y+=20
    paragraph(b,10.7)
    assert y<687,y
    ln(50,687,562,687)
    tx(50,707,'READING GUIDE',8.8,'b',orange)
    tx(50,724,text,9.35,'m',gray)
    finish()
def explain(s):
    for a in s.split(' / '):paragraph(a,11.6)
def strip(items):
    global y
    y+=18
    w=506/len(items)
    for j,(top,bot) in enumerate(items):
        x=53+(j+.5)*w
        if j:ln(x-w/2,y-20,x-w/2,y+32)
        tx(x,y,top,17,'m',sea,True)
        tx(x,y+25,bot,10,'b',gray,True)
    y+=67
page(5,'Instrument design','How close is too close?')
explain('An engineer can ask what the instrument loses before asking how accurately it works. Denote the weighted expression on page 4 by M. Feed it the two curves on page 1. It returns exactly one for both, at every positive step. The square is invisible by design. / A different failure comes from errors in the three inputs. Suppose each error lies between minus e and plus e. Choose the signs to match the weights. This adds 5e + 8e + 3e to the numerator. The triangle inequality shows that this choice really is worst possible.')
eq('largest change in M = 16e / (120h⁴) = 2e / (15h⁴)')
sub('A step size you can defend')
explain('For a sixth power the weighted sum is 5 − 512 + 2187 = 1680 in units of h to the sixth. After division the bias is 14 times the sixth coefficient times h squared. Call the absolute value of that coefficient B. For this degree-six model with B and e positive, minimize the sum of the two error bounds.')
eq('J(h) = 14Bh² + 2e / (15h⁴)        u⁶ = 2e / (105B)',15)
eq('J(h) − J(u) = 7B(h − u)²(h + u)²(2h² + u²) / h⁴',14)
explain('Every factor on the right is nonnegative for a positive step. Only h equal to u gives equality. At that point bias is twice the noise radius. Halve the step and the bias falls fourfold while the noise grows sixteenfold. Higher terms change this optimization. For the actual elliptic curve we used the disk bound instead.')
note('Measurement.lean, response through balance. Try the noise control in Lab.html.')
page(6,'Evidence','A certificate with a missing input')
explain('One digit in a reading can matter after division by h to the fourth. To inspect that risk, start with the split Mellin representation of the completed function. Here bₙ are the Dirichlet coefficients and c is the constant from page 4.')
eq('G(t) = ∑ bₙ ∫₁∞ (uᵗ + u⁻ᵗ) exp(−cnu) du',16)
explain('Let S be the first 9,000 terms and take h equal to one ten-millionth. In the units below each finite sum must be within 0.9 of its center. The tail beyond 9,000 costs at most another 0.01. Every radius here is absolute.')
table([56,166,394],[['Argument','Center for 10³⁶ Re S','Total radius allowed'],['h','68,923,278,231','0.91'],['2h','1,102,772,451,695','0.91'],['3h','5,582,785,536,708','0.91']])
sub('Follow the dependency in reverse')
explain('Lean verifies the signed integer totals, the tail estimates and the implication from three sets of endpoint comparisons. Each set has 8,000 terms. The other 1,000 terms per sum are covered by bounds. Lean also pins c between consecutive multiples of ten to the power minus 140. / The open input consists of 24,000 comparisons. The external program uses Arb interval arithmetic with both a degree-639 polynomial and incomplete gamma functions. They share a coefficient routine. A bug there could affect both. The separate identification of this explicit series with G uses standard modular theory.')
note('Read CERTIFICATION.md and Intervals.lean. Search for EndpointChecks before reading the audits.')
page(7,'The argument in two directions','Which way does the arrow go?')
explain('We used only half the rank argument in the worked example. Suppose we knew just that a function began with a fourth power. Where could we look for four rational points? Substituting a smaller number into a power series will never print their coordinates.')
strip([('r','rational directions'),('m','order at the center'),('D','fourth coefficient')])
sub('Start with points')
explain('OpenAI’s December 19 manuscript [3] starts with r independent rational directions. It moves conditions on functions using those directions and compares the cost in two ways. The difference is paid for by a weighted sum over prime powers. That sum tends to m. Pages 8–12 trace the calculation leading to r ≤ m.')
sub('Start with vanishing')
explain('In reverse there are no known independent directions to move along. The manuscript varies the conditions themselves. A quadratic loss in dimension reveals angles. From those angles it obtains directions and eventually rational points. Pages 13–17 explain why several steps are needed to get from a length to a point. This yields m ≤ r. / We follow the manuscript’s proof sketch, using r throughout for algebraic rank and m for analytic order. Its own letters change between directions. We omit technical estimates and give their locations so the reader can check what each one must accomplish.')
note('[3] Theorems 1.1–1.3. This is a guide to the rank equality. The refined formula is separate.')
page(8,'Points to zeros   /   1','A point count in disguise')
explain('Let F raise both coordinates to their p-th powers on the reduced curve over an algebraic closure. A point is defined over the field with p elements precisely when F fixes it. Iterating j times tests the field with p to the j elements. Include the point at infinity every time. / On the product of the curve with itself, draw the diagonal and the graph of the iterate. A common point has equal coordinates, so it records a fixed point. The derivative of Frobenius vanishes in characteristic p. The graph and diagonal therefore meet transversely, giving one intersection per point.')
eq('A(pʲ) = 1 + pʲ − #E(𝔽ₚʲ)',16)
sub('Two counts at one prime')
explain('At five, the roots α and β of the local quadratic have sum minus four and product five. The trace for the second iterate is the sum of their squares. This is sixteen minus ten, or six. It gives twenty points over the field of twenty-five elements.')
table([55,158,266,366,457],[['Field size','Baseline','Count','Trace','Excess'],['5','6','10','−4','+4'],['25','26','20','6','−6']])
explain('Subtract the contributions along the two fibers from the graph classes. Their remaining intersection is exactly the excess in the last column. A geometric count now has the right sign to enter a logarithmic derivative.')
note('[3] §1.3.1, Figure 2. The field with 25 elements differs from arithmetic modulo 25.')
page(9,'Points to zeros   /   2','Why differentiate a product?')
explain('Write L(s) for the L-function on this page. If m factors of s minus one can be taken out, write the remaining function as H. It is analytic and nonzero at one. Differentiating and dividing removes the unknown size of H from the singular term.')
eq('L′(s) / L(s) = m / (s − 1) + H′(s) / H(s)')
explain('Thus the residue at one measures the order. Farther right the Euler product converges absolutely. There the same operation turns multiplication into addition. For a good prime expand the two geometric series from its local roots. With u equal to p raised to minus s the contribution is')
eq('−log(p) [ (α + β)u + (α² + β²)u² + … ].',15)
explain('At five the two coefficients inside the brackets are minus four and six. After multiplication by the minus sign we recover the two excesses from page 8. Each carries the factor log five. This is why prime powers have to appear alongside primes.')
sub('The dangerous substitution')
explain('The absolutely convergent expansion works to the right of real part three halves. It does not license substitution at one. The proof uses a weighted sum with a growing cutoff. Controlling contributions from other zeros and the error in that passage is a theorem in the argument. It does not follow from the formal power series calculation.')
note('[3] §1.3.1 and Chapter 2. Bad primes are finite in number and handled separately.')
page(10,'Points to zeros   /   3','What does a prime save?')
explain('Take a line g(x) = a + bx. Record its values at zero and five. Over the rational numbers, asking for both to vanish forces a and b to vanish. Modulo five the second request duplicates the first. Suddenly the slope is free.')
strip([('a','first value'),('a + 5b','second value'),('5','determinant')])
explain('Over the integers the two recorded values always agree modulo five. Conversely, any pair agreeing modulo five comes from an integer line. The image lattice has index five. Its missing freedom has a numerical price, the logarithm of five.')
sub('Move the two evaluation sites')
explain('A section of a line bundle behaves locally like a function, with a rule for changing its expression on overlapping patches. On a curve take a bundle of degree at least three. Evaluate a section at a moving point Y and at its image under the j-th Frobenius iterate. / At distinct sites the two values can be prescribed independently. At a fixed point they must agree. The failure of joint evaluation to cover all target values has length one there by transversality. Summed over the curve these lengths recover the point count. / The line calculation models one overlap. To reach the number field problem the manuscript must compare many conditions at many primes simultaneously. Adding an index of five for every pair indiscriminately would overcount.')
note('[3] §1.3.1 and Example 1.4. The line is a teaching example, separate from the curve.')
page(11,'Points to zeros   /   4','One quantity, two estimates')
explain('Require a section to vanish at Q, then to vanish twice, then three times. Each demand cuts down the preceding space. This nested list of subspaces is a flag. A rational point P lets us move the whole list by replacing Q with Q + P. / Height measures arithmetic size. For a plane in three dimensions with primitive integer normal vector, the area of a fundamental lattice cell is the length of that normal. Its logarithm measures the cost of the associated linear constraint. On rational points the canonical height is a squared length after removing torsion.')
eq('ĥ(nP) = n² ĥ(P)')
explain('Choose orthonormal directions in the real span of the rational lattice. Approximate the required displacements using scaled lattice points. Normalize the cost by the square of the displacement. Each unit direction then contributes one.')
sub('Read the same array twice')
explain('Rows correspond to small intervals. An extra copy of the flag gains height, forcing compensating losses on the others up to controlled error. The weight integrates to two, giving a lower bound of 2r. Columns correspond to translation rounds. Comparing with restrictions of a single flag gives r plus a correction Q for overlaps. Here Q denotes a number, no longer a point.')
eq('2r ≤ W ≤ r + Q      (leading terms only)',15)
explain('Both estimates need the same flags. Simultaneous interpolation and packing are essential because optimizing each row separately could destroy the column bound.')
note('[3] §1.3.2, Chapters 3–7, especially (7.22)–(7.24).')
page(12,'Points to zeros   /   5','Where the two halves meet')
explain('Use L for the length of a log-frequency interval. The two frequencies s and pʲs are separated by j log p. Both lie in the interval over a length L minus j log p when this is positive. That gives the triangular weight below.')
for k in range(2):
    a=80+135*k
    ln(a,y+17+29*k,a+315,y+17+29*k,sea if not k else orange,5)
    ln(215,y+8,215,y+57,gray);ln(395,y+8,395,y+57,gray)
tx(305,y+78,'overlap = L − j log p',11,'m',gray,True);y+=110
explain('The common quotient contributes a factor of p to the power minus j over two. A second such factor arrives with the trace A from the correlation of the two weights. Their recurrence comes from Frobenius. The special trace-zero case requires averaging neighboring starting positions. / Each end contributes 2 divided by L. The pair enters with multiplier minus one half. Combining these factors gives the sum over good prime powers below the cutoff exp(L).')
eq('T(L) = (−2 / L²) ∑ (L − j log p) A(pʲ) log(p) / pʲ',15)
explain('The column correction has a lower bound of r in the limiting comparison. Averaging preserves the bound. After the summed errors are controlled, the averaged correction and T have the same limit m. This proves r ≤ m. The order of limits matters. First increase L with the auxiliary truncation parameter fixed, then increase that parameter.')
note('[3] §1.3.2, Proposition 2.16 and (3.3). This step also uses the source numbered [36] there.')
page(13,'Zeros to points   /   1','How much freedom was lost?')
explain('Now discard the known points. Suppose the central zero has order m. The case m equal to zero already follows from the first direction and nonnegativity. For positive m we need a source of directions that does not presuppose the desired points. / In a tensor product a basis is indexed by pairs of basis vectors. Widths in the proof are normalized dimensions. With two uncoupled variables the corresponding count is the product of the widths. Vary conditions tying the variables together while keeping the remaining widths fixed.')
eq('limiting dimension = w₁w₂ − m|q|²',18)
for i in range(15):dot(94+33*(i%5),y+15+28*(i//5),9,orange if i>=13 else sea)
tx(280,y+23,'15 units before coupling',13,'b')
tx(280,y+49,'2 units lost when m = 2 and |q| = 1',12,'m',orange)
tx(280,y+76,'13 units remain',13,'b',sea)
y+=117
explain('This is a scaled illustration. The formula applies to the manuscript’s family in the limit and in the range w₁w₂ ≥ m²|q|². For widths three and five the test reads fifteen at least four. The dots stand for units of normalized dimension. They do not represent individual rational points. / The extra term first appears in the arithmetic degree of a kernel of joint evaluation. Chapter 8 converts that term into a dimension loss. Its coefficient remembers the order m. To recognize directions we need more than its size.')
note('[3] §1.3.3, Definition 8.9 and (8.0).')
page(14,'Zeros to points   /   2','Measure an angle without turning')
explain('How can we vary a coupling without also changing the widths? The construction attaches a phase γ to each frequency. Think of a unit quaternion as four real coordinates on a sphere, with a multiplication rule that tracks the Frobenius steps. The actual phase group can be smaller for curves with complex multiplication. / The phase average is zero and the second moment matrix is one quarter of the identity. The ordinary degrees depend only on the mean. Adding a term linear in the phase leaves them fixed. The mixed degree sees a second factor of the phase, so it changes.')
eq('average of 4γ⟨γ,q⟩ = 4 average(γγᵀ) q = q',14)
sub('An experiment with squared lengths')
explain('Suppose two variations have squared lengths nine and sixteen. A combined squared length of twenty-five means they are perpendicular. A combined value of thirty-one means their inner product is three. In both cases we only measured squares.')
eq('2⟨u,v⟩ = ‖u + v‖² − ‖u‖² − ‖v‖²')
explain('Apply that identity across many pairs. The resulting table of inner products is a Gram matrix. Its rank tells us the dimension of the span. There is a compatibility condition hidden in this explanation. Measurements from unrelated spaces cannot be put into a single table just because their numbers look plausible. Chapter 9 realizes the variations on common subspaces.')
note('[3] §1.3.3, Definition 8.6 and Chapter 9. The angle example uses ordinary real vectors.')
page(15,'Zeros to points   /   3','The average can invent a direction')
explain('Pick a sign at random. Use the vector with first component one and second component that sign. Its outer product is one of the two matrices below. Each has two proportional rows. The average has two independent rows.')
table([60,235,403],[['Positive sign','Negative sign','Equal mixture'],['1        1',' 1       −1','1        0'],['1        1','−1        1','0        1'],['rank one','rank one','rank two']])
explain('A perfect average would therefore be compatible with a missing direction in every single trial. The manuscript needs a stronger statement about its random Gram matrices. In real coordinates the rank is at most 4m. The factor four comes from the quaternion coordinates.')
sub('A missing eigenvalue has a price')
explain('Divide by the number n of sampled rows. Consider the largest 4m eigenvalues, padding with zeros as needed. The manuscript controls the expected total squared deviation from one quarter.')
eq('E ∑ (λᵢ − 1/4)² = O(1/n)',17)
explain('One missing eigenvalue costs at least one sixteenth. For sufficiently large n the expectation is smaller. Hence some realization has full rank 4m. Two commuting quaternion actions then give four isometric summands in the construction, with enlargement as needed. In one summand the authors obtain m orthonormal directions compatible with Frobenius. A real direction still has no rational coordinates on the curve.')
note('[3] Lemma 10.80 and Theorem 12.1. The two matrices illustrate why a mean alone fails.')
page(16,'Zeros to points   /   4','How a kernel locates a point')
explain('A point in the plane can be recovered by intersecting all lines through it. In dual language, the linear forms vanishing there determine the evaluation functional up to scale. The manuscript uses a thicker version of this idea, retaining finitely many Taylor coefficients at a point.')
strip([('F(u) = u','local test'),('kernel','support on zeros'),('P','unique location')])
explain('For a prime ℓ, asking whether a coordinate u equals its ℓ-th power is a test for membership in the prime field. A construction with a third variable gives a related test killing at least 98 percent of a certain local length when the third width is large enough. This percentage measures length in an algebraic object. It is not a success probability.')
sub('Why the kernel has to appear')
explain('Fix finitely many large primes. Choose a width that works for all of them and combine the congruences in a single form. Pull it back along the x-coordinate and repeatedly apply dual multiplication maps. If every map remained injective in characteristic zero, the large kernels after reduction would force an increase in slope, a normalized arithmetic degree. / The lower bound grows with a divergent sum of log ℓ divided by ℓ, even after accounting for the cost at infinity. An upper bound forbids this. The first failure of injectivity supplies a kernel supported on zeros of the section. A diagonal comparison isolates one point P and proves uniqueness independent of the finite set of primes.')
note('[3] Lemmas 15.12 and 15.14, inequalities (15.11)–(15.12).')
page(17,'Zeros to points   /   5','Why rational? Why independent?')
explain('The point just obtained is fixed while we vary the prime. For a finite point let K be the field generated by one coordinate and let d be its degree. A degree-one place above ℓ means a prime ideal whose residue field has ℓ elements. The local estimate forces at least 0.98d such places at every sufficiently large prime. / If d were at least two, integrality would force at least two choices at each large prime. Products of prime ideals amplify this surplus. For instance a square-free product of k such primes would give at least two to the k distinct ideals of that norm. Section 15.7 turns the surplus into a contradiction with the linear upper bound on the number of ideals of norm at most X. Apply the argument to each coordinate.')
sub('A relation also has a cost')
explain('Clear torsion from any putative dependence. The resulting integer sum map sends the recovered tuple to the identity. Pull back a section vanishing there. A power vanishes on the product of the infinitesimal neighborhoods, imposing an extra quadratic cost. At the original minimum its essential term has the form')
eq('‖∑ vᵢ tᵢ eᵢ‖² = ∑ vᵢ² tᵢ² .',17)
explain('There is no cancellation because the directions are orthonormal. Applying the slope comparison to multiples of the relation bounds this expression by a constant times R times the sum of the squared integer coefficients. The construction makes every tᵢ² divided by R larger than that constant. All coefficients must vanish. We now have m independent rational points, so m ≤ r.')
note('[3] Lemma 15.15, §15.7 and proof of Theorem 15.1. Together with page 12 this gives m = r.')
page(18,'Reproduction and credit','Try removing one assumption')
explain('In Lab.html, switch off the external implication from points to vanishing. Four independent points and a nonzero fourth coefficient now leave the lower coefficients undetermined by these two observations alone. Switch the implication back on and remove the coefficient test. Higher vanishing is no longer excluded by the displayed bounds.')
eq('4 ≤ r ≤ m ≤ 4',20)
explain('With both inputs restored, factor the completed function as t to the fourth times an analytic function nonzero at zero. The latter cancels in the limit of the doubling ratio. The remaining factor is sixteen. / The reverse direction of the general argument explains why the equality extends beyond this example. It was unnecessary to certify the rank in this particular chain of deductions. The refined leading-coefficient formula is outside our scope.')
sub('Check the work')
explain('Run the commands in README.md. The Lean audit includes the measurement model, conditional interval implications and parity descent. Use the lab to reproduce the point counts and inspect the hypotheses. The lab uses ordinary floating-point arithmetic for the model. The sources below are clickable.')
urls=[
('1   LMFDB, curve 234446.a1. Equation, conductor and local data.','https://www.lmfdb.org/EllipticCurve/Q/234446/a/1'),
('2   MathDB #315850, rank statement over the rationals and refined formula.','https://mathdb.com/p/m2cceec934a6'),
('3   OpenAI, On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q, §1.3 and Chapters 2–15.','https://github.com/openai/math/tree/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026'),
('4   A. V. Sutherland, independent verification files for weak BSD, 20 December 2026.','https://math.mit.edu/~drew/openai-bsd/index.html'),
('5   BSD-TwoScales, code and numerical checks at c53b0fa4. See CERTIFICATION.md.','https://github.com/YuqiM/BSD-TwoScales/tree/c53b0fa4e4583c2b127b7a14c5a8515a116e5a54')]
for label,url in urls:
    tx(50,y,label,9.1,'r',sea);c.linkURL(url,(50,792-y-3,562,792-y+10),relative=0);y+=17
y+=6
paragraph('Yuqi Meng initiated the project and authorized publication. ChatGPT drafted this essay, illustrations, Lean code, computation, lab, translation and synthetic narration. No independent review of this exposition is claimed. [4] concerns the external proof. This entry claims no original solution to BSD.',9.75)
finish()
c.save()
