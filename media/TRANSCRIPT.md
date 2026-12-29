# When doubling looks like sixteen

English transcript with visual descriptions. The film uses synthetic narration. Times are minutes and seconds.


**Visual**  The displayed ratio is near sixteen. The first bar has length one and the second approaches sixteen.

- 00:01  Double the input.
- 00:02  The reading grows almost sixteen times as large.
- 00:06  A fourth power does exactly that.
- 00:10  So, have we found a zero of order four?
- 00:16  Let’s move closer to zero and try again.

**Visual**  For f(t) = t⁴ + 10⁻¹⁴ t² the orange ratio drops from near sixteen to near four as h decreases. For t⁴ alone it stays at sixteen.

- 00:20  Watch the orange curve.
- 00:23  The ratio drops, all the way down towards four.
- 00:28  We slipped in a tiny multiple of the square.
- 00:32  Close enough to zero, the square wins.
- 00:36  The order was two all along.

**Visual**  For curve 234446.a1 the points shown are (−10,7), (−9,19), (−8,23) and (0,17). The equation is y² + xy = x³ − x² − 79x + 289.

- 00:40  Try a point yourself.
- 00:42  Put zero in for x, and seventeen in for y.
- 00:46  Both sides give 289.

**Visual**  Nine affine solutions plus the point at infinity give ten points modulo five. The trace is −4.

- 00:51  There’s another count.
- 00:53  Reduce the equation modulo a prime and count the solutions.
- 00:58  Counts at different primes build a function called the L-function.

**Visual**  A relation has coefficients a, b, c, d. Reducing at primes 5, 11, 23 and 73 and multiplying by half each group size gives the rows 0110, 0010, 1010 and 0111. A one denotes the order-two point. Each row must sum to zero modulo two when weighted by the coefficients.

- 01:03  Each row tests whether a sum of coefficients is even.
- 01:08  Look at the second row.
- 01:11  The only one sits in column three.
- 01:14  That forces the third coefficient to be even.

**Visual**  The rows force c, b, a and d even in that order. Good reduction at 3 has group order seven. This excludes rational two-torsion and allows descent.

- 01:19  Every coefficient is even.
- 01:21  We can halve the relation because this curve has no rational point of order two.
- 01:25  Repeat forever.
- 01:27  Only zero can survive.
- 01:29  The four points give four independent directions.
- 01:32  We call the total number of independent directions the rank.

**Visual**  Birch and Swinnerton-Dyer equate algebraic rank with the order of the L-function at one. Completion preserves that order.

- 01:37  Near the center, look for the first power with a nonzero coefficient.
- 01:42  Its exponent is the analytic rank.
- 01:46  The prediction is that these two ranks always agree.
- 01:50  For our example, the completed function is even.
- 01:53  Its expansion uses only even powers.

**Visual**  For G(t) = C + A t² + D t⁴ + higher even terms, the weighted readings at h, 2h, 3h give zero, zero and 120 as factors of C, A h² and D h⁴.

- 01:57  For our curve, three readings let us isolate the fourth power.
- 02:02  Multiply by five, minus eight, and three, then add.
- 02:08  The constant and the square cancel.
- 02:11  We can measure the fourth coefficient even if the square is still there.
- 02:17  So what rules out the square?
- 02:20  The four points are independent.

**Visual**  The points-to-vanishing result is from OpenAI’s external proof. The fourth coefficient of G is approximately 689.232782. The bounds force 4 ≤ rank ≤ order ≤ 4. Lean checks the conditional implication. Arb checks the 24,000 comparisons.

- 02:23  Here we use one direction of the proof by OpenAI.
- 02:27  The rank cannot exceed the order of vanishing.
- 02:30  The fourth coefficient is nonzero.
- 02:32  Our numerical bounds give the other direction for this curve.
- 02:36  Read the essay to see which checks are formal.
- 02:39  Together, those facts explain the sixteen.
- 02:43  Yuqi Meng · BSD-TwoScales   OpenAI rank proof, 19 December 2026.   AI-assisted production and synthetic narration.
