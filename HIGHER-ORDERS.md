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
Mellin evaluation with a rational tail bound. The cross-check tests the
extraction formula only. Lean verifies the stated algebraic error
implications, kernel majorant under hypotheses, disk constant simplification,
Schwarz exclusion and rank logic. The Mellin identity, summation, Cauchy
estimate, arithmetic inputs and numerical runs remain outside that audit.
