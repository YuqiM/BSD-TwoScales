# Can a ratio of sixteen prove order four?

With $F(t)=εt^2+t^4$ the ratio $F(2h)/F(h)=4(ε+4h^2)/(ε+h^2)$
is close to sixteen when $0<ε\ll h^2$. Yet the true order is two.
Open [experiment.html](experiment.html) locally, decrease the step, then set
the coefficient exactly to zero. The distinction drives the following tests.

## First establish upper bounds

Use the [split Mellin representation](EXPOSITION.md) for
$G(z)=c^{-1-z}Γ(1+z)L(E,1+z)$ with $c=2π/\sqrt N$.
The prefactor is nonzero near zero. The functional equation gives
$G(-z)=wG(z)$. Put $a=6/(1+\lfloor\sqrt N\rfloor)<c$ and $q=1/(1+a)$.
On the unit disk the same kernel estimate as in the first three cases gives

$$|G(z)|\le 2\sum_{n\ge1}q^n(n/a+1/a^2)=2(2+a)/a^3=B.$$

Order at least m implies $|G(h)|\le Bh^m$ by Schwarz's lemma.
Here are outward comparisons from [higher-results.txt](higher-results.txt) at $h=10^{-6}$.

| Curve | Sign | m | Lower bound on absolute sample | Upper bound on ceiling | Orders left |
|---|---|---|---|---|---|
| 5077.a1 | − | 5 | 1.96 × 10⁻¹⁷ | 7.21 × 10⁻²⁷ | 1, 3 |
| 234446.a1 | + | 6 | 6.89 × 10⁻²² | 2.13 × 10⁻³⁰ | 0, 2, 4 |

## What supplies a lower bound?

[The reduction script](independence.gp) lists the models, points and primes.
Both curves have good reduction at 3 with group size seven. Injectivity on
prime-to-3 torsion excludes rational two-torsion. At each other chosen good
prime the group size M is twice an odd number. Multiplication by M/2 maps
the reduced group to its unique subgroup of order two. Encode identity by
zero and the other element by one. This gives a homomorphism to the additive
group of the field with two elements. The [row matrices](independence.txt)
have odd determinant, so every integral relation has even coefficients.
Halving the coefficients gives another relation since rational two-torsion
is trivial. Infinite descent proves independence, hence ranks at least 3 and 4.

The classical Gross–Zagier and Kolyvagin results for analytic orders zero and
one exclude those orders here. This fixes order three for 5077.a1 and leaves
two or four for 234446.a1. In particular the even example now has G(0)=0.

With the **external** RankBound inequality (see [references](REFERENCES.md)),
the point rank is at most the analytic order. Together with parity and the
table this forces both ranks to be three and four respectively.
The local rank_sandwich lemma takes this inequality as a hypothesis.
Using it to claim an independent general BSD proof would be circular.

## Measuring two coefficients

By Cauchy's estimate every Taylor coefficient has absolute value at most B
(take radii tending to one). Write $G(t)/t^d=A+Dt^2+R(t)$ for d equal to
one or two respectively. Parity gives $|R(t)|\le Bt^4/(1-t^2)$ for $0<t<1$.
Call these bounds p and q at h and 2h, and call the normalized samples u and v.
The lemma parity_intervals encloses A around $(4u-v)/3$ with radius
$(4p+q)/3$, and D around $(v-u)/(3h^2)$ with radius $(p+q)/(3h^2)$.
Arb accounts for sample errors in addition to those radii. Both A intervals
contain zero. D is approximately 19.63966 and 689.2328 respectively.
These are coefficients of the completed function. The corresponding
derivatives of G include factorial factors.

## Cross-check without assuming any central zero

For the even example take $h=10^{-7}$ and write
$G(t)=C+At^2+Dt^4+E(t)$ with $|E(t)|\le Bt^6/(1-t^2)$.
Weights 5, −8, 3 at h, 2h, 3h cancel both C and A because
$5-8+3=5-32+27=0$. The fourth powers give $5-128+243=120$.
Consequently

$$D\approx\frac{5G(h)-8G(2h)+3G(3h)}{120h^4}.$$

If the three error bounds are p, q, r, the error is at most
$(5p+8q+3r)/(120h^4)$ by fourth_interval.
[The calculation](fourth.py) yields [689.232782 ± 0.000000789](fourth.txt).
This establishes a nonzero fourth coefficient under the analytic and
computational inputs even if the central value is unknown. It cannot
establish that the quadratic coefficient vanishes.

Both estimators share PARI Fourier coefficients and the same 320-bit Arb
finite Mellin evaluation. The fourth-order cross-check now uses a separate
Lean-proved tail bound for the completed series. The cross-check tests the
extraction formula only. Lean verifies the stated algebraic error
implications, kernel majorant under hypotheses, disk constant simplification,
Schwarz exclusion and rank logic. The Mellin identity, curve-specific
arithmetic inputs and numerical runs remain outside that audit.

## What Lean now supplies

For a function holomorphic on the open unit disk and continuous on its
closure, assume the boundary norm is at most B. In the completed example
the same integral majorant works on the boundary since the kernel bound
allows both endpoints of the real-part interval. Alternatively use
continuity and radial limits of the interior bound.

The Lean definition coeffRe takes the real part of the k-th derivative at
zero divided by k factorial. The theorem cauchy_coeff applies Mathlib's
Cauchy estimate. Given a series for the normalized real observation with
these coefficients of index d+2n, cauchy_tail removes m terms and bounds
the rest by $B(t^2)^m/(1-t^2)$ for $0\le t<1$. The theorem cauchy_two
feeds m = 2 directly into parity_intervals. With d = 0, cauchy_even
supplies the m = 3 remainder used at each input to fourth_interval.
The theorem real_taylor takes real parts in Mathlib’s complex Taylor series.
Adding the expansions at t and −t gives even_series. Subtracting instead
selects the odd terms. The results even_normalized and odd_normalized
provide the series inputs to cauchy_two. For d = 2 we use G(0) = 0.
Finally analytic_fourth derives the three-sample error bound from even
symmetry, the disk hypotheses and 0 < h < 1/3. It needs neither a
series assumption nor central vanishing.

## The exact-zero question

Even exact measurements at h, 2h, 3h cannot determine the order among
all even analytic functions. Take

$$P(t)=(t^2-h^2)(t^2-4h^2)(t^2-9h^2).$$

The Lean lemma three_sample_alias verifies the three zeros and the nonzero
constant for positive h. Thus $t^4$ and $t^4+εt^2P(t)$ agree at all
three samples. The second has quadratic coefficient $-36εh^6$.
Choosing ε sufficiently small also respects any common unit disk bound
strictly above one, by the triangle inequality. These polynomials are
a test of the measurement argument, not examples of elliptic L-functions.

A sufficient extra hypothesis is a uniform bound on $|G(t)/t^4|$ for
all sufficiently small positive t. Then $|G(t)/t^2|\le Mt^2$ forces the
quadratic coefficient to vanish by bounded_fourth_zero. For an even
analytic G with zero constant this bound is equivalent to the desired
vanishing. Replacing the unknown coefficient with this hypothesis does
not remove the need for an arithmetic proof.

For 234446.a1, four independent points and Theorem 1.2 of the December 19
rank paper directly force all coefficients of L below degree four to
vanish. Multiplication by the analytic completion factor preserves this.
This is precisely the external lower-bound direction. Reduction tests
alone only show point independence. Parity permits both 2 and 4, and
a positive fourth coefficient is compatible with both. No independent
arithmetic certificate for the second derivative was obtained here.

### Checking the inputs to the cited theorem

For the integral models in independence.gp, the standard Weierstrass
invariants $(b_2,b_4,b_6,b_8)$ are respectively $(0,-14,25,-49)$ and
$(-3,-158,1156,-7108)$. Substitution into
$-b_2^2b_8-8b_4^3-27b_6^2+9b_2b_4b_6$ gives 5077 and 468892.
These nonzero discriminants give elliptic curves over the rationals.
The second discriminant is twice the conductor. They play different
roles in the nonsingularity check and the completion factor.

If a combination of the displayed points were torsion, multiplying by
its positive order would give an integral relation. Independence therefore
also holds modulo torsion, as required by Theorem 1.2. The analytic input
is the continuation of the Hasse–Weil Euler product for that same model
via modularity. The factor relating it to G at zero has value
$\sqrt N/(2π)$, which is nonzero. These checks explain the mathematical
application. The repository does not import the external Lean project.

## From a kernel integral to the bound for 234446.a1

Define $c=2π/\sqrt N$ and shift the Mellin integral by writing $u=1+x$.
The kernel in TwoScales.lean is

$$K_n(z)=\int_0^\infty(1+x)^z e^{-cn(1+x)}\,dx.$$

For $a=6/M$, $N\le M^2$ and positive M and N, we have $a\le c$.
On $|z|\le1$, both z and −z have real part at most one. Thus each
integrand has magnitude at most $q^n(1+x)e^{-anx}$ with
$q=1/(1+a)$, using $1+a\le e^a$. The exact integral of the latter
is $q^n(1/(an)+1/(an)^2)$. The Lean statements shifted_mass and
kernel_bound prove these estimates, with the first two Gamma integrals.

EulerSteps asks for a zero sentinel at index zero and a bound at each
positive index. Either the coefficient has magnitude at most n or one
has $n=pm$, $p\ge2$, $k\le m$ and
$|b_n|\le p(|b_m|+|b_k|)$. In the usual Euler recursion, take k = m/p
when the correction occurs and zero otherwise. Strong induction gives
$|b_n|\le n^2$ because $2pm^2\le p^2m^2$. The theorem model_steps now derives this bound for the point-count recurrence. The identification with the coefficients of the actual L-function uses the standard Euler factors.

SplitAt asserts that the series with terms $b_n(K_n(z)+wK_n(-z))$
sums to F(z). Given this identity and the growth bound, mellin_bound and
conductor_disk sum the majorant. For M = 72 and 485, disk5077 and
disk234446 yield 7200 and 57394900/27 respectively. Finally fourth234446
uses EulerSteps, the split identity on the closed disk, holomorphy with
boundary continuity, even symmetry and $0<h<1/3$. Its conclusion is the
three-sample error inequality. It does not require a central zero.

The finite_alias lemma extends the polynomial construction to any finite
set of nonzero real sample points. The gap_zero lemma supplies the final
logical step if a nonzero coefficient has a proved minimum magnitude.
For the recorded quadratic enclosure, any independently justified gap
strictly larger than 1.42 × 10⁻¹⁷ would suffice. No such bound was established.

## The explicit series and the three finite inputs

In TwoScales.lean, E3 and E4 name the two integral models and the
specified levels. The names are labels. Their definitions do not include
a rank assumption. For each x modulo a prime, two roots y and t of the
same equation satisfy $(t-y)(t+y+a_1x+a_3)=0$. Thus a nonempty fiber
is contained in a pair, even in characteristic two. Summing gives at
most 2p affine points. Subtraction from p yields the trace bound.
The recursion uses the smallest prime factor of n, with a separate
base case for 0 and 1. This proves model_steps for arbitrary model data.

The split series uses this sequence and a chosen sign. For each kernel,
differentiating in z introduces a logarithm. On the unit disk the absolute
derivative is bounded by $(1+x+x^2)e^{-rx}$ for $r=cn>0$, because
$0\le\log(1+x)\le x$. The first three Gamma integrals control this bound.
Dominated differentiation gives kernel_diff. Uniform summability on the
closed disk gives boundary continuity, and locally uniform convergence
gives holomorphy on the open disk. The two choices of sign give the two
parities by direct substitution. See model_regular, series_even, series_odd,
explicit_disk_E3, explicit_disk_E4 and explicit_fourth.

The geometric majorant indexed from zero is
$U_n=2q^{n+1}((n+1)/a+1/a^2)$. Shifting it by k gives
$U_{n+k}\le q^k(1+ka)U_n$. For $a=6/485$, $q=485/491$ and
$k=9000$, Lean proves $q^{100}\le3/10$, then
$q^{9000}\le(3/10)^{90}$. Multiplying by $(1+9000a)B$ proves
the absolute tail bound $10^{-38}$ throughout the closed unit disk.

The theorem fourth_from_finite_sums needs only the three finite enclosures
printed in [the manuscript](MANUSCRIPT.md). The script fourth.py checks
them directly using incomplete Gamma functions. For a positive real t
the substitution $v=cn(1+x)$ in the kernel integral gives
$K_n(t)=(cn)^{-1-t}\Gamma(1+t,cn)$, and similarly for −t.
This substitution and Arb's evaluation remain external. After adding the
tail and applying the Taylor estimate, the exact Lean interval is
$(689.2327818,689.2327828)$. The shorter displayed Arb ball in fourth.txt
is rounded outward and therefore wider.

See the [finite polynomial reduction](CERTIFICATION.md) for an alternative to incomplete gamma functions, the Lean-checked rate and totals, and the remaining hypotheses.

### Local data check

check_coefficients.py computes the discriminant, factors it by trial
division and checks that every bad prime has discriminant valuation below
12 and does not divide $c_4$. Thus these integral models are minimal and
have multiplicative reduction at their bad primes. Using the semistable
formulas, each such prime contributes exponent one to the conductor and
local sign $-a_p$. The real place contributes −1.

| Model | Bad prime | Discriminant valuation | Trace | Local sign |
|---|---:|---:|---:|---:|
| 5077.a1 | 5077 | 1 | −1 | +1 |
| 234446.a1 | 2 | 2 | −1 | +1 |
| 234446.a1 | 117223 | 1 | +1 | −1 |

The resulting global signs are −1 and +1. For odd p the checker counts
square roots of the discriminant in y, and for p = 2 it enumerates all
four pairs. It compares the first 1,300 and 9,000 coefficients respectively
with PARI/GP. It does not supply a formal proof of the conductor formulas
or the equality of the split series with the continued Euler product.

### Which part of the four-point test is formal?

[Parity.lean](Parity.lean) accepts four additive maps into the integers
modulo two whose images on the four points are the recorded rows. Applying
them to any relation shows all four coefficients are even. If multiplication
by two has trivial kernel, halving the coefficients gives another relation.
The Lean proof descends on the sum of their absolute values. The result also
rules out nonzero combinations that are torsion, by multiplying by a positive
annihilator. This last observation is a paper deduction.

The four maps arise mathematically from reduction, multiplication by half the
finite group order, and identifying the unique subgroup of order two with
the integers modulo two. Their construction for this particular curve,
the PARI/GP output, and the good-reduction argument at 3 remain external.
This proof does not infer central vanishing from the parity matrix.
