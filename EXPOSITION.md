# Can two measurements reveal the rank of an elliptic curve?

Private exposition draft · JSP-000003 · 29 December 2026

Imagine two instruments. One measures a value of 0.25415 and then 0.25446 as you double the distance from a reference point. The other measures 0.00030619 and then 0.00061274. The second signal nearly doubles. The first barely changes. Why would this tell us anything about rational solutions to a cubic equation?

## Two meanings of rank

On an elliptic curve E over the rationals, rational points can be added. After the finite torsion subgroup is removed, the group looks like a lattice of dimension r. Each independent generator gives one direction of motion. This dimension is the algebraic rank.

For every good prime p one can instead count points modulo p. The discrepancy between p+1 and that count is called aₚ. The numbers aₚ determine factors in a product defining L(E,s) far enough to the right of s=1. Analytic continuation is essential here. Simply evaluating the product at s=1 is unjustified.

The Birch–Swinnerton-Dyer rank formula says the dimension r equals the order of vanishing at 1. That is, for a nonzero C,

$$F(h)=L(E,1+h)=h^r(C+o(1)).$$

The refined formula identifies C with the product of the real period, regulator, Tamagawa numbers and order of the Tate–Shafarevich group, divided by the square of the torsion order. In particular it predicts a positive C. For r=0 we are measuring a value, for r=1 a derivative, and for r=2 half a second derivative. The exponent and the coefficient contain different information.

This article takes the rank formula as an external result when interpreting the experiment. The Lean supplement proves the measurement statements under explicit real and complex analytic hypotheses. It does not prove BSD or claim priority for its solution.

## Where the rank equality comes from

A ratio can recover a Taylor exponent. Why should that exponent count
independent rational points? This guide follows the December 19 rank
paper, Theorems 1.1–1.3 and the introductory proof outline linked in
[References](REFERENCES.md). The deep estimates and constructions here
are external inputs.

At a good prime put $A(p^j)=1+p^j-\#E(\mathbb F_{p^j})$. There are two
ways to see the same number with its sign reversed.

* Expand the logarithmic derivative of the Euler product where it
  converges absolutely. The coefficient of $p^{-js}$ is
  $-A(p^j)\log p$. Near the center a factor $(s-1)^r$ contributes
  $r/(s-1)$ to the logarithmic derivative. An explicit formula relates
  a suitably weighted average over prime powers to this multiplicity.
* Intersect the diagonal on the product of the reduced curve with itself
  with the graph of the j-th power of Frobenius. A point lies on both
  exactly when Frobenius fixes it after j steps. Each intersection
  contributes once. Removing the two fiber contributions subtracts
  $1+p^j$, leaving $-A(p^j)$. Thus the same local counts enter geometry.

**From points to vanishing.** Imagine imposing linear conditions on
polynomials by requiring them to vanish at specified points. Translating
those points changes the subspaces of allowed polynomials. The paper
measures that change using heights and m independent rational directions.
When conditions coincide after reduction, counting them separately
overcounts constraints. A correction Q records local coincidences.
In the paper's normalization the upper comparison gives m + Q, while
an auxiliary construction with extra copies gives 2m from below, up
to errors tending to zero. Uniform error control permits averaging.
The limiting average of Q is at least m and the explicit formula
identifies it with the analytic order. This proves the direction
needed in our fourth-order example. A finite list of reductions by
itself does not give this asymptotic estimate.

**From vanishing to points.** The converse requires a construction.
Vary vanishing conditions on pairs of variables and measure the resulting
loss of dimension. Joint variations produce cross terms like the entries
of a Gram matrix. The paper uses ranks of those matrices to obtain as many
orthogonal translation directions as the analytic order, then recovers
rational points from those directions. Orthogonality gives independence
modulo torsion. The recovery step is essential. A vector in a real
inner-product space need not be a point of the rational lattice.

**From order to magnitude.** The December 25 paper on elliptic curves
over the rationals uses rank equality and finiteness of the Tate–Shafarevich
group. Compare a rank-r curve with twists of ranks zero and one.
In the quotient

$$\frac{L(E,s)L(T_0,s)^{r-1}}{L(T_1,s)^r}$$

the numerator and denominator have the same order for $r\ge1$.
For our rank-two example 389.a1 the twists are by −2 and −1 respectively.
The limit is $L^*(E)L(T_0,1)/L'(T_1,1)^2$, where $L^*(E)=L''(E,1)/2$
here. Cancellation alone gives no arithmetic value for this limit.
The paper identifies it with a relative volume using exact higher-integer
values. Our samples near one measure local scaling and quantify uncertainty
in the coefficients.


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
$L(E,s)=k^s[T(s)+wT(2-s)]/\Gamma(s)$, where w is the root sign. The script truncates at n=72 with 40 decimal digits of working precision. The computation is illustrative. A later section gives an upper bound for the omitted tail. Finite-precision error is still uncertified. The signs already contain parity information.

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

## Choosing the spacing when observations are noisy

Let k > 1. Writing F(t) = t^r U(t) with U(t) tending to a nonzero C,
the ratio F(kh)/F(h) tends to k^r. The unknown coefficient cancels.
For relative error e in [0,1), the possible ratios for order r run from
k^r / b to k^r b, where b = (1+e)/(1−e). Adjacent intervals touch when
b² = k. Thus a uniform guarantee of at most one order requires

$$e < T(k) = (\sqrt{k}-1)/(\sqrt{k}+1).$$

At equality set x=(1−e)(1+e) and y=(1+e)². The two explanations are
order zero with A=1+e, and order one with A=1−e. The identity
(1+e)² = k(1−e)² makes both possible. Increasing e retains these fits.
The Lean results are ratio_limit, unique_at and sharp_at.

Suppose the exact samples at t=h,kh satisfy
$|F(t)-Ct^r|\le Mt^{r+1}$, with C>0, M≥0. Each observed sample
may incur additional absolute error of at most σ≥0. Dividing the sum
of errors by the leading magnitude gives the conservative common bound

$$E(h,k) = (Mkh+\sigma/h^r)/C.$$

The Taylor error is largest at the outer scale and the noise term is
largest at the inner scale. Consequently this sum may overestimate
the worst error. When E < T(k), noise_fit and robust_order imply that
exactly the true order fits. The threshold is sharp for the independent
relative-error model. We make no sharpness claim for this sufficient
absolute-noise budget.

### A global minimum without differentiation

For r≥1, M>0 and σ>0, put B=Mk. Define
$t=(r\sigma/B)^{1/(r+1)}$. For every h>0 the elementary inequality
$t/h + h/t \ge 2$ and Bernoulli's inequality give

$$(t/h)^r \ge 1+r(t/h-1) \ge 1+r(1-h/t).$$

Multiply by σ/t^r and use $Bt^{r+1}=r\sigma$. Rearranging yields
$Bh+\sigma/h^r \ge Bt+\sigma/t^r$. This is the optimal_step proof.
It minimizes the conservative bound at fixed k. Both sampling
locations must still be inside the region of valid remainder bounds.
If r=0 the noise term is constant and decreasing h reduces the Taylor
bound. For unknown r, optimizing with the tabulated rank is a
retrospective exercise. Inferring r from two values needs independent
control of the error model.

### A same-parity test

The curve [389.a1](https://www.lmfdb.org/EllipticCurve/Q/389/a/1)
has equation y²+y=x³+x²−2x. It shares the positive functional equation
sign of 11.a1. The sign alone cannot distinguish their orders zero
and two. The following computation uses 240 terms for 389.a1.

| h | Doubling ratio | Extrapolated coefficient using r=2 |
|---:|---:|---:|
| 0.1 | 3.741930043 | 0.7608916735 |
| 0.001 | 3.997728883 | 0.7593168846 |
| 0.0000001 | 3.999999773 | 0.7593165003 |

The ratio is computed without supplying r. The extrapolation uses r.
The tabulated comparison is L''(E,1)/2!, approximately 0.7593165003.
At the smallest step the inner reading is only about 7.59 × 10⁻¹⁵.
Even a small absolute noise floor could dominate that reading.

## Bounding the terms we leave out

This analytic argument uses the Mellin representation above and the Euler
coefficient recurrence used in examples.py. The finite-tail calculation is separate from the Lean
development. To avoid a conflict with the measurement spacing k, write
$c=2\pi/\sqrt N$ here. Let $1\le s\le 2$ and truncate both sums after L terms.

First, $|a_n|\le n^2$. At each prime the affine equation has at most two
solutions in y for each x, so $|a_p|\le p$. In the recursion for a composite
n, take a prime divisor p. Induction bounds the first term by $n^2/p$.
If the correction term is present it contributes at most $n^2/p^3$.
Their sum is at most $n^2$ since p is at least two.

For z equal to s or 2−s the integral kernel obeys

$$\int_1^\infty u^{z-1}e^{-cnu}\,du
\le e^{-cn}\left(\frac1{cn}+\frac1{(cn)^2}\right),$$

because $u^{z-1}\le u$ there. Also $c<2$ for these conductors,
$c^s\le4$, and $\Gamma(s)\ge\int_1^2 e^{-2}\,du>1/9$.
Both sums together therefore cost a factor of at most 72.

Set $a=6/\lceil\sqrt N\rceil<c$ and
$q=1/(\sum_{j=0}^{8}a^j/j!)$. Then $e^{-c}<q<1$.
Writing $m=L+1$ and summing the two geometric tails gives the following
absolute error bound for a single L-value.

$$72q^m\left[\frac1a\left(\frac m{1-q}+\frac q{(1-q)^2}\right)
+\frac1{a^2(1-q)}\right].$$

The function omitted_tail evaluates this expression with rational arithmetic.
The resulting bounds are below 10⁻⁴³ for 11.a1 (72 terms), 10⁻²³ for
37.a1 (72 terms) and 10⁻²⁶ for 389.a1 (240 terms). The last bound
is about twelve orders of magnitude smaller than the smallest tabulated
rank-two inner value. Finite-sum rounding, cancellation and deviation from
the leading monomial still need their own bounds. These estimates alone
do not certify the observed order.

## Can we rule out a higher order without knowing the answer?

Two readings alone leave an important ambiguity. With no control on the
remainder, a polynomial can interpolate any two readings and have any
prescribed nonnegative order at zero. Here is one way to supply extra
information for the three examples. It uses a central modular symbol,
the sign in the functional equation and a bound on a whole complex disk.
It makes no use of the algebraic rank or BSD.

Let $G(z)=c^{-(1+z)}\Gamma(1+z)L(E,1+z)$, where $c=2\pi/\sqrt N$.
The additional factors are analytic and nonzero near zero. Thus G has the
same order there as the L-function at one. The functional equation gives
$G(-z)=wG(z)$. A nonzero Taylor coefficient of degree j therefore requires
$(-1)^j=w$. In particular, an even function can have order zero, two,
four or higher. Parity alone cannot tell which.

The plus modular symbol on the path from zero to infinity evaluates,
up to orientation, to the central L-value divided by a positive period.
We need only its exact vanishing. PARI/GP returns a nonzero rational
for 11.a1 and zero for the other two curves. For 389.a1, this removes
order zero. Its positive sign then leaves two as the smallest possibility.

### One value can eliminate infinitely many higher orders

On the open disk $|z|<1$, the real parts of $1+z$ and $1-z$ lie between
zero and two. The integral estimate above applies to both kernels by
taking absolute values inside the integral. With $a=3/10<c$ for all
three conductors and $q=1/(1+a)=10/13>e^{-c}$ we obtain

$$|G(z)|\le 2\sum_{n\ge1}q^n(n/a+1/a^2)
=2\left[\frac{q}{a(1-q)^2}+\frac{q}{a^2(1-q)}\right]<200.$$

This summable bound also gives locally uniform convergence. The factor
72 from the earlier estimate is unnecessary since we work directly
with the completed function. If G vanishes to order at least m, divide
by $z^m$, remove the singularity, and apply the maximum modulus principle
on a circle of radius ρ between h and one. Letting ρ increase to one
gives $|G(h)|\le 200h^m$. The Lean lemma exclude_higher formalizes
the contrapositive using Mathlib's Schwarz lemma.

Starting at h=0.1 and shrinking by factors of ten, the script stops at
the first strict separation from the ceiling for the next possible
order. It returns inconclusive if none succeeds. The following values
are rounded for display. The comparisons use enclosing balls.

| Curve | Sign | Central symbol zero? | h | Lower bound on absolute completed value | Ceiling for next order | Analytic order |
|---|---:|---|---:|---:|---:|---:|
| 11.a1 | +1 | No | — | — | — | 0 |
| 37.a1 | −1 | Yes | 0.01 | 0.00296 | 0.0002 | 1 |
| 389.a1 | +1 | Yes | 0.1 | 0.02393 | 0.02 | 2 |

For example, if 389.a1 had order four or greater, its completed value at
0.1 could be at most 0.02 in magnitude. The enclosure lies strictly above
that. This leaves order two. The doubling ratio near four now has an
independent explanation. The nonvanishing of a computed floating-point
central value was never used as a test for an exact zero.

### Verification boundary

The order argument assumes the standard weight-two modular form
representation, functional equation, and modular-symbol identity.
PARI/GP supplies the conductor, sign and central symbol. Arb encloses
the finite sums at 256-bit working precision and we add the rational
omitted-tail bound before division. The resulting ratios enclose the
true ratios under those inputs. The comparisons do not use the reference
ranks in examples.py. The arithmetic inputs, Mellin identity and software
calculations are outside Lean. This argument does not derive the
Mordell–Weil ranks or prove the general BSD formula. Curves vanishing
above the parity-based minimum may give inconclusive results.

## Designing an experiment without a known rank

For a reading x and unknown ideal a, a certified absolute bound
$|x-a|\le d$ implies relative error at most e whenever
$(1+e)d\le ex$ and $a>0$. Indeed $a\ge x-d$, hence $ea\ge d$.
Apply this separately to both readings. The resulting tests use
observable quantities. The bounds must cover departure from the
monomial as well as numerical error. Ball arithmetic alone only covers
the numerical part. For several readings at positive scales $k_i$,
a proposed order s gives the amplitude intervals
$[x_i/((1+e)k_i^s),x_i/((1-e)k_i^s)]$ for positive readings and
$0\le e<1$. The common_amplitude theorem says a single amplitude
exists exactly when each lower endpoint is at most every upper endpoint.

For fixed h, maximize the difference between the allowed relative error
and the conservative error bound. Write $t=\sqrt{k}$ and $a=Mh/C$.
Dropping the constant noise term leaves $(t-1)/(t+1)-at^2$.
For $0<a<1/4$, the equation $at(t+1)^2=1$ has exactly one solution
above one by continuity and strict increase. The Lean theorem
best_spacing verifies global optimality given this equation. If
$a\ge1/4$ the derivative is negative for t>1. For a=0 the slack
increases with t. In practice the sampled region must remain inside
the domain of the error estimate. This optimizes spacing at fixed h,
not a joint optimization of both parameters.

## What can three exact measurements miss?

Read the [higher-order examples and proof checks](HIGHER-ORDERS.md)
alongside the [offline experiment](experiment.html). Compare 5077.a1
and 234446.a1. The first can be settled by the classical low-order results
and an upper bound. The second requires excluding a quadratic term.
Even three exact measurements permit a polynomial perturbation that
changes that term without changing any reading. Four independent points
supply the missing evidence only when combined with the external theorem
taking points to vanishing.

The [reproduction guide](README.md) gives the Lean audit and the separate
numerical checks. Compare the [axiom report](axioms.txt) with the actual
hypotheses in each theorem. A clean axiom report cannot establish an
assumption such as the Mellin identity for a particular completed function.
