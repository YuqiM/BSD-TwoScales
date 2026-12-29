# How close are the three readings to a Lean certificate?

For the explicit even series for the model 234446.a1, the task is to prove

$$|10^{36}\operatorname{Re} S_{9000}(k/10^7)-B_k|\le 0.9,\qquad k=1,2,3.$$

Here $S_N$ sums the first $N$ terms. Lean checks the integer totals and all
error propagation. The three hypotheses in [boxes_from_endpoints](Intervals.lean)
remain open in Lean. Each asks for 8,000 comparisons of a finite expression
with signed integers. Arb passes these checks. Counting axioms alone cannot
detect missing inputs to a conditional theorem.

## What does one line of the table mean?

Write $c=2\pi/\sqrt{234446}$, $r=nc$ and $z=k/10^7$. Line $n$ of
[each table](centers) is an integer $m_{k,n}$, for $1\le n\le8000$.
Lean uses index $n-1$. With $b_n$ the Fourier coefficient from the model's
point counts, define

$$M_z(x)=\sum_{j=0}^{639}\frac{(-x)^j}{j!(j+1+z)},\qquad
A_z(r)=(160/r)^{1+z}M_z(160)-M_z(r).$$

The remaining comparison for one line is

$$|10^{42}\operatorname{Re}(b_n(A_z(r)+A_{-z}(r)))-m_{k,n}|\le 0.51.$$

[Polynomial.lean](Polynomial.lean) proves why this is enough. The kernel
integrates $u^z e^{-ru}$ from 1 to infinity. Here $0.01\le r\le160$.
On $1\le u\le160/r$, replacing the exponential by its Taylor polynomial
of degree 639 costs at most $10^{-90}$ pointwise for the exponential.
Integrating the polynomial times the power gives $A_z(r)$ exactly.
The integral beyond the cutoff has norm at most $2\cdot10^{-54}$.
Together these give an error at most $3\cdot10^{-54}$ per kernel for
$|z|<1$. Using both signs and $|b_n|\le n^2$ gives at most $10^{-45}$
per summand. On multiplying by $10^{42}$ this costs just 0.001.
Thus a comparison at 0.51 implies a bound of one unit for the original term.

## Why signed integer sums work

The first summands are far larger than the final reading. Summing signed
integers keeps every digit through the cancellation. Lean checks the
length and sum of each generated integer list by kernel reduction.

| k | $B_k$ | Total $T_k=\sum_n m_{k,n}$ | $T_k-10^6 B_k$ |
|---:|---:|---:|---:|
| 1 | 68923278231 | 68923278230951207 | −48793 |
| 2 | 1102772451695 | 1102772451695260593 | +260593 |
| 3 | 5582785536708 | 5582785536707605107 | −394893 |

For the shorter sum, use $a=1297/100000\le c$ and $q=1/(1+a)$.
Since $q^{100}\le0.276$, the existing geometric bound gives a tail
at most $37/10^{38}$ after 8,000 terms. The 9,000-term tail is at most
$1/10^{38}$. Comparing the two partial sums through the full series
therefore costs at most 0.38 in units of the target reading.

| Source of uncertainty in the scaled reading | Bound |
|---|---:|
| Replacing 9,000 terms by 8,000 | 0.380 |
| Adding 8,000 per-term errors, conditional on the comparisons | 0.008 |
| Replacing the rescaled integer total by the displayed center | 0.500 |
| Total | 0.888 |

This fits within 0.9. The separate step from 9,000 terms to the full
series then uses its own 0.01 allowance. The theorem
`fourth_from_endpoints` concludes that the real fourth Taylor coefficient
lies strictly between 689.2327818 and 689.2327828, subject to the comparisons.
The conclusion alone cannot establish that the quadratic coefficient is zero.

## Reproduction and outstanding work

Run the [README commands](README.md). The script `scripts/make_centers.py`
renders the tables as balanced Lean lists with small leaves. Lean checks
each leaf using `decide +kernel` and proves the sums under concatenation.
The file conversion is external. The Lean statements refer to the generated
lists. The build checks [the interval audit](interval-axioms.txt) separately
from the base audit.

The recorded centers were obtained by rounding scaled incomplete-gamma
evaluations. The script `term_check.py` verifies nonzero terms by Horner
evaluation at 640-bit precision and by upper incomplete gamma at 320-bit
precision. For a zero coefficient it checks the integer is zero directly.
Both methods share Arb and the same Python coefficient routine. The
second calculation helps catch formula and indexing errors. Neither
calculation supplies a Lean proof.

The theorem `rate_precise` encloses the shared rate between consecutive multiples of $10^{-140}$. The script `scripts/make_rate.py` proposes rational witnesses for Mathlib’s iterated square-root bounds on π. Lean verifies them along with the square-root bounds on the conductor. The proof does not assume the accuracy of Python decimal arithmetic.

[Counts.lean](Counts.lean) proves that the integer recurrence casts to the complex coefficient at every index. For invertible 2 it proves that completing the square preserves the count of each fiber via a bijection. At 2 the original fiber definition applies. This does not certify the Python histogram implementation.

To close the gap, certify the efficient evaluation of those integer counts,
bound the positive-base powers, and certify the finite
polynomial evaluations using exact integer bounds with directed rounding.
Start with the first nonzero term at each scale to test cancellation and
resource use. The acceptance test is a proof of the three inequalities
with no numerical hypotheses. The modular identification and the arithmetic
lower bound on order are separate obligations.
