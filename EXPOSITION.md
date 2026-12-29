# Can two measurements reveal the rank of an elliptic curve?

Private exposition draft · JSP-000003 · 29 December 2026

Imagine two instruments. One measures a value of 0.25415 and then 0.25446 as you double the distance from a reference point. The other measures 0.00030619 and then 0.00061274. The second signal nearly doubles. The first barely changes. Why would this tell us anything about rational solutions to a cubic equation?

## Two meanings of rank

On an elliptic curve E over the rationals, rational points can be added. After the finite torsion subgroup is removed, the group looks like a lattice of dimension r. Each independent generator gives one direction of motion. This dimension is the algebraic rank.

For every good prime p one can instead count points modulo p. The discrepancy between p+1 and that count is called aₚ. The numbers aₚ determine factors in a product defining L(E,s) far enough to the right of s=1. Analytic continuation is essential here. Simply evaluating the product at s=1 is unjustified.

The Birch–Swinnerton-Dyer rank formula says the dimension r equals the order of vanishing at 1. That is, for a nonzero C,

$$F(h)=L(E,1+h)=h^r(C+o(1)).$$

The refined formula identifies C with the product of the real period, regulator, Tamagawa numbers and order of the Tate–Shafarevich group, divided by the square of the torsion order. In particular it predicts a positive C. For r=0 we are measuring a value, for r=1 a derivative, and for r=2 half a second derivative. The exponent and the coefficient contain different information.

This article takes the rank formula as an external result when interpreting the experiment. The Lean supplement proves the measurement statements for arbitrary real functions. It does not prove BSD or claim priority for its solution.

## A ratio that removes the unknown coefficient

Divide the second observation by the first. For small positive h,

$$
\frac{F(2h)}{F(h)}=2^r
\frac{F(2h)/(2h)^r}{F(h)/h^r}\longrightarrow 2^r .
$$

The denominator in the last fraction tends to a nonzero number, so division is justified eventually. The same reasoning works with a negative C. For the remaining error analysis take C positive, or measure absolute magnitudes. The ratio tells us which power of two to expect without knowing the size of C.

## Exactly how accurate must each measurement be?

Suppose the two readings x and y are consistent with an unknown A>0 and an integer r≥0 in the following sense, with 0≤e<1.

$$
(1-e)A\le x\le(1+e)A,\qquad
(1-e)2^r A\le y\le(1+e)2^r A.
$$

A is the ideal leading magnitude at h. The tolerance e covers *all* departures from the leading monomial, including Taylor remainder, rounding and measurement error. No probability distribution or independence is assumed.

Write k=(1+e)/(1-e). The possible ratios are exactly the closed interval

$$I_r=[2^r/k,2^r k].$$

Necessity follows by division. For sufficiency the intervals for A inferred from x and y overlap exactly when the ratio belongs to this interval, for positive x and y. Adjacent intervals are disjoint precisely when k²<2. Larger gaps are then disjoint as well. Solving gives the sharp uniform condition

$$e < 3-2\sqrt{2}=0.171572875\ldots .$$

For a concrete 10% tolerance the first two intervals are [0.8182,1.2222] and [1.6364,2.4444], rounded. A ratio of 1.4 fits neither. Always allow the answer “inconsistent with the model.”

**Why strict inequality matters.** Put t=3−2√2. Let x=(1−t)(1+t) and y=(1+t)². Order zero works with A=1+t. Order one works with A=1−t because (1+t)²=2(1−t)². Larger tolerances retain this ambiguity. This example shows that a uniformly better threshold is impossible with these assumptions and two readings.

For any fixed positive tolerance below the threshold, the leading asymptotic makes the true order fit for all sufficiently small h. The uniqueness result then identifies that order. This is an existence statement with no computable step size. If only two values are supplied without an error bound, one can interpolate them with h^r times a polynomial with nonzero constant term for any proposed r. Two arbitrary samples cannot certify rank.

## Recovering the coefficient

After choosing r set U(h)=F(h)/h^r. If |U(t)−C−Dt|≤Mt² at t=h and 2h, then

$$|2U(h)-U(2h)-C|\le 6Mh^2.$$

The linear terms cancel. The two errors contribute at most 2Mh² and 4Mh². With an absolute noise floor, dividing by h^r amplifies noise for r>0. Smaller steps need not give a better measurement.

## Two numerical experiments

The opening measurements used h=0.001. The first curve is LMFDB 11.a1, the second 37.a1. Both have an equation of the form y²+y=x³+bx²+cx+d. The first uses (b,c,d)=(−1,−7820,−263580), the second (0,−1,0). In the last column we use the tabulated rank to normalize the samples.

| Curve | h | Doubling ratio | Extrapolated C |
|---|---:|---:|---:|
| 11.a1 | 0.01 | 1.01202751 | 0.2538398142 |
| 11.a1 | 0.001 | 1.00121480 | 0.2538418384 |
| 37.a1 | 0.01 | 2.01185348 | 0.3060270329 |
| 37.a1 | 0.001 | 2.00121585 | 0.3060000473 |

At h=10⁻⁷ the two extrapolations agree with LMFDB's special values to within 10⁻¹². In the second case the table gives a real period of about 5.98691729 and a regulator of about 0.05111141. Their product is about 0.30599977. The other tabulated factors are one. The analytic order of the Tate–Shafarevich group in the database is inferred using the formula, so the agreement is not independent proof of that formula.

The script counts affine points modulo primes, adds the point at infinity implicitly and uses the Euler factor recurrence for composite indices. It assumes the tabulated conductors and root signs +1 and −1. With k=2π/√N and Γ(z,x) the upper incomplete gamma function, set

$$T(z)=\sum_{n\ge1} a_n(kn)^{-z}\Gamma(z,kn).$$

Splitting the completed Mellin integral at 1 and using the functional equation gives
$L(E,s)=k^s[T(s)+wT(2-s)]/\Gamma(s)$, where w is the root sign. The script truncates at n=72 with 40 decimal digits of working precision. The computation is illustrative. It has no certified tail or roundoff bound. The signs already contain parity information.

## Reproduction and attribution

Run from the repository root with elan, Git and Python 3 installed.

```sh
lake update
lake exe cache get
lake env lean TwoScales.lean
python -m pip install mpmath==1.3.0
python examples.py
```

The source was checked with Lean 4.34.1 against the Mathlib revision in lakefile.toml in an existing project. The clean install commands are provided for reproduction. Compare with axioms.txt and examples.txt. The Lean file proves the doubling limit, eventual fit, uniqueness, sharpness, ambiguity for all larger errors, eventual identification and coefficient bound. It does not formalize the numerical integration or the arithmetic rank formula.

This AI-assisted draft contributes a teaching argument, its Lean implementation and a numerical experiment. No claim of research novelty or first formalization is made. Review authorship and provenance before any public release.

- [MathDB problem and normalization](https://mathdb.com/p/m2cceec934a6/birch-and-swinnerton-dyer-conjecture)
- [Andrew Sutherland's independent checks and links to OpenAI's sources and patches](https://math.mit.edu/~drew/full-bsd/)
- [LMFDB 11.a1](https://www.lmfdb.org/EllipticCurve/Q/11/a/1) and [LMFDB 37.a1](https://www.lmfdb.org/EllipticCurve/Q/37/a/1)
- [Prize rules](https://github.com/TheJustinSunPrize/awards/blob/main/docs/award-process-mathdb.md)

## A finite-step guarantee

For a positive leading coefficient C and h > 0, assume both normalized
readings obey |x/h^r − C| ≤ Mh and |y/(2h)^r − C| ≤ 2Mh, with M ≥ 0.
If 2Mh ≤ eC and 0 ≤ e < 3−2√2, our finite-step theorem proves that
exactly the true order fits the observations. For M > 0 a sufficient step
size is h < (3−2√2)C/(2M), with e chosen within the allowable interval.
The case M=0 has exact normalized readings. Importantly these hypotheses
must be certified independently before treating the result as a practical
rank certificate. We have not established computable rank-independent
bounds for arbitrary elliptic curves.
