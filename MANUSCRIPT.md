# When doubling looks like sixteen
## What a measurement can tell us about rational points

Private review draft · JSP-000003 · 29 December 2026  
Project initiated by Yuqi Meng · AI-assisted research and writing · [Contribution record](CONTRIBUTIONS.md)

Take two readings of a function a millionth and two millionths of a unit from zero. The second reading is almost exactly sixteen times the first. A fourth power would do that. Have we found a zero of order four?

Try the [offline experiment](experiment.html). Its function is

$$f(t)=\varepsilon t^2+t^4,\qquad
\frac{f(2h)}{f(h)}=4\frac{\varepsilon+4h^2}{\varepsilon+h^2}.$$

At $h=10^{-3}$ and $\varepsilon=10^{-14}$ the ratio is about 15.99999988. Move the slider to $h=10^{-9}$. The ratio falls to about 4.0012. The order was two all along. Now set the quadratic coefficient exactly to zero. The ratio stays at sixteen however close you get.

This distinction matters for a real mathematical example. Consider

$$E:\quad y^2+xy=x^3-x^2-79x+289.$$

We will meet four independent rational points on E and a ratio very close to sixteen. The hard part is explaining why those observations belong together.

### Two ways of counting

The rational points of an elliptic curve form an abelian group. After discarding the finite torsion subgroup, the group is a copy of $\mathbb Z^r$. Its rank r counts independent directions. A second count uses finite fields. At a good prime p the discrepancy $a_p=p+1-\#E(\mathbb F_p)$ determines a factor

$$\left(1-a_p p^{-s}+p^{1-2s}\right)^{-1}$$

of the Hasse–Weil L-function. Include the bad-prime factors, multiply where the product converges absolutely, and use analytic continuation to reach $s=1$. The order of the first nonzero Taylor term there is the analytic rank.

The Birch–Swinnerton-Dyer rank equality identifies these two integers. The stronger formula also specifies the first nonzero coefficient,

$$\frac{L^{(r)}(E,1)}{r!}=
\frac{\Omega_E\,\mathrm{Reg}_E\,\#\mathrm{Sha}(E/\mathbb Q)\prod_p c_p}
{\#E(\mathbb Q)_{\rm tors}^2}.$$

Here the period measures the real curve, the regulator measures the rational point lattice via heights, the local factors account for reduction at bad primes, and the Tate–Shafarevich group measures a local-to-global obstruction. Measuring an exponent leaves the coefficient undetermined.

### What connects the two counts?

The [external rank proof](REFERENCES.md) treats the two directions separately. Here is a guide to the ideas behind its Theorems 1.2 and 1.3.

At a good prime, points over $\mathbb F_{p^j}$ are fixed by the j-th power of Frobenius. Count them by intersecting the graph of that map with the diagonal. Subtract the two fiber contributions and the answer becomes $\#E(\mathbb F_{p^j})-1-p^j$. Multiply by $\log p$ and this is precisely the coefficient of $p^{-js}$ in the logarithmic derivative of the L-function. Meanwhile a factor $(s-1)^m$ contributes a pole with residue m to that derivative. An explicit formula connects the weighted prime-power counts to the central multiplicity.

**Points force vanishing.** Think of prescribing zeros of a polynomial. Each prescription restricts the allowed coefficients. In the proof, translations along independent rational directions move spaces of sections subject to vanishing conditions. Heights measure the change. Different conditions can coincide after reduction, creating a correction Q. For m independent directions, the comparison has the form $2m\le m+Q$ up to vanishing errors. Controlling these errors uniformly and averaging Q is the difficult part. The limiting average is the analytic order, hence at least m.

**Vanishing forces points.** Vary two vanishing conditions together. The change in dimension contains cross terms, like the inner products recovered from squared lengths. The proof uses ranks of Gram matrices to find orthogonal directions of translation and recovers rational points from them. Orthogonality then gives independence. Producing actual rational points is essential. A vector in a real space need not be a lattice point.

**The leading coefficient requires more.** The [December 25 elliptic-curve paper](REFERENCES.md) uses rank equality and finiteness of the Tate–Shafarevich group. For the rank-two curve 389.a1 its twists by −2 and −1 have ranks zero and one. Call them $T_0,T_1$. The quotient $L(E,s)L(T_0,s)/L(T_1,s)^2$ has a finite nonzero central limit. Cancellation explains why the limit exists. Identifying its arithmetic value requires the paper's relative volume calculation using exact higher-integer values. Our near-center experiment does not supply that calculation.

### What the instrument measures

Use the completed function

$$G(t)=c^{-1-t}\Gamma(1+t)L(E,1+t),\qquad c=2\pi/\sqrt N.$$

The completion factor is nonzero at zero, preserving the order. The functional equation gives $G(-t)=wG(t)$ with sign $w=\pm1$. If $G(t)=t^m(C+o(1))$ and $C\ne0$, then $G(2h)/G(h)\to2^m$. The unknown amplitude cancels.

There is a precise qualification. Suppose each positive magnitude differs from its leading monomial by at most a fraction e, including *both* numerical error and neglected Taylor terms. Set $k=(1+e)/(1-e)$. The allowed ratios for order m fill $[2^m/k,2^m k]$. Adjacent intervals separate exactly when $k^2<2$, or

$$e<3-2\sqrt2\approx 17.16\%.$$

At equality one ratio fits two orders. Below the threshold a ratio in none of the intervals rejects the model. The threshold cannot be used until the full error budget is established. In the opening experiment the neglected term can dominate the reading.

### Five tests, five different burdens of proof

| Curve | Limiting ratio | What establishes the order |
|---|---:|---|
| 11.a1 | 1 | A nonzero central modular symbol gives order zero. |
| 37.a1 | 2 | Odd symmetry and a sample excluding order three or higher give one. |
| 389.a1 | 4 | A zero central symbol, even symmetry and a sample excluding order four or higher give two. |
| 5077.a1 | 8 | Three independent points exclude order one by the classical low-order theorems. Odd symmetry and the upper bound leave three. |
| 234446.a1 | 16 | Four independent points force order at least four by the external points-to-vanishing theorem. Even symmetry and the upper bound leave four. |

Here is the upper-bound argument. If $|G|\le B$ on the unit disk and the order is at least m, Schwarz's lemma gives $|G(h)|\le Bh^m$. A single observation exceeding that ceiling rules out every such order. For 389.a1, at $h=0.1$ the magnitude exceeds 0.02393, but order four would allow at most 0.02.

For 234446.a1 take $B=57394900/27$. At $h=10^{-6}$ the magnitude exceeds $6.89\times10^{-22}$, whereas order six would allow less than $2.13\times10^{-30}$. The even possibilities are now zero, two and four. This is an upper bound only.

### Where the arithmetic enters

The points $(-10,7),(-9,19),(-8,23),(0,17)$ lie on the opening curve. Reducing at primes 5, 11, 23 and 73 gives groups of sizes 10, 18, 30 and 82. Multiply each reduced point by half the group size. Since the sizes have just one factor of two, each result is either the identity or the unique element of order two. Encode these as zero and one.

$$\begin{pmatrix}
0&1&1&0\\
0&0&1&0\\
1&0&1&0\\
0&1&1&1
\end{pmatrix}$$

The matrix is invertible modulo two. Thus every integral relation has even coefficients. Reduction at 3 gives a group of order seven, ruling out rational two-torsion by injectivity on prime-to-three torsion. We can halve any relation repeatedly, so it must be trivial. A torsion combination would also give a relation after multiplying by its order.

The classical results in analytic orders zero and one now exclude zero. Order two still survives. The external theorem taking four independent points to four vanishing coefficients of degrees 0 through 3 removes it. This is the precise point at which our example uses the new rank result.

### A measurement that survives the ambiguity

Even without knowing the central value or quadratic coefficient, write $G(t)=C+At^2+Dt^4+R(t)$. Cauchy's estimate bounds every Taylor coefficient by B. Summing the remaining even powers gives $|R(t)|\le B t^6/(1-t^2)$ for $0<t<1$. The weights 5, −8 and 3 eliminate C and A simultaneously.

$$\widehat D=\frac{5G(h)-8G(2h)+3G(3h)}{120h^4}.$$

With $U(t)=Bt^6/(1-t^2)$ the truncation error is at most
$[5U(h)+8U(2h)+3U(3h)]/(120h^4)$. The denominator also amplifies absolute measurement errors. At $h=10^{-7}$ the interval calculation, including numerical uncertainty, yields

$$D=689.232782\ \pm\ 0.000000789.$$

This is a coefficient of the completed function. Its fourth derivative is $24D$. Either order two or order four can have this positive fourth coefficient.

### From point counts to a checkable interval

What exactly did the computer have to believe? For the opening curve, define
$b_0=0$, $b_1=1$. At a prime p, count affine solutions modulo p and subtract
that count from p to obtain $b_p$. For $n=pm$ with p the smallest prime
divisor, use $b_n=b_pb_m-pb_{m/p}$ when p divides m and does not divide
the conductor. Omit the correction otherwise. For a fixed x the equation
is monic quadratic in y, so the number of solutions lies between zero and
two. This gives $|b_p|\le p$. Induction on n gives $|b_n|\le n^2$.

For this explicit sequence form the even series

$$S(t)=\sum_{n\ge1} b_n\int_1^\infty (u^t+u^{-t})e^{-cnu}\,du.$$

The standard split Mellin representation identifies S with G for this
curve. The local Lean proof starts with the displayed series. It proves
its regularity, disk bound and a uniform error of at most $10^{-38}$
after 9,000 terms. It does not derive the Mellin identification from
the Hasse–Weil Euler product.

The final numerical inputs fit in three rows. Let $S_{9000}$ denote
the 9,000-term sum, and take $h=10^{-7}$. Each row asserts that the real
part of the scaled sum is within 0.9 of the listed integer.

| Scale k | Center for $10^{36}\operatorname{Re} S_{9000}(kh)$ |
|---:|---:|
| 1 | 68,923,278,231 |
| 2 | 1,102,772,451,695 |
| 3 | 5,582,785,536,708 |

The tail contributes at most 0.01 in these units. Rounding the total
radius up to one gives a simple rational input for the three-scale
inequality. Given the three rows, Lean proves

$$689.2327818 < \operatorname{Re} [t^4] S(t) < 689.2327828.$$

The rows themselves come from Arb interval arithmetic. A separate
point-count program checked every coefficient against PARI/GP. Agreement
tests the coefficient data. It does not check the incomplete gamma
evaluation or prove that the lower Taylor coefficients vanish.

We can also split each reading into 8,000 signed integers and an error bound. On the scale of the table, shortening the sum costs at most 0.380. Rounding the integer total to the displayed center costs at most 0.500. The remaining 0.008 comes from allowing one unit of error per term at a scale a million times finer. Together that gives 0.888, inside the target of 0.9.

Lean checks the signed totals, the analytic approximation and the implication from individual term bounds. It also bounds the common rate to a width of $10^{-140}$. Arb checks the remaining 24,000 comparisons. The [certificate guide](CERTIFICATION.md) spells out exactly what a reader would still have to prove.

### Why more readings cannot settle the question alone

Pick any finite collection S of nonzero real sample locations and form

$$P(t)=\prod_{x\in S}(t^2-x^2).$$

The functions $t^4$ and $t^4+\varepsilon t^2P(t)$ agree at every reading. Yet $P(0)\ne0$, so any nonzero ε changes the order to two. The perturbation can be made arbitrarily small on the closed unit disk. These are examples among even analytic functions. They do not establish impossibility for the much narrower class of elliptic L-functions.

An arithmetic separation result would change the experiment. Suppose a theorem guaranteed that every nonzero A in question satisfies $|A|\ge\delta$. An enclosure $|x-A|\le e$ with $|x|+e<\delta$ would prove exact vanishing. We have no such independent separation theorem for this coefficient. The group matrix proves independence of points, not discreteness of a real Taylor coefficient.

Return to the opening ratio. Sixteen is a powerful clue. What makes it a rank statement is a combination of an upper bound from analysis and a lower bound from arithmetic.

### Verification and credits

[Reproduce the five experiments](README.md) · [Detailed derivations](EXPOSITION.md) · [Higher-order checks](HIGHER-ORDERS.md) · [Lean source](TwoScales.lean) · [Sources](REFERENCES.md)

Lean verifies the analysis of the explicit series. The identification with the completed L-function, the point independence argument and the finite numerical enclosures rely on mathematics or software outside our Lean audit. The rank and leading-coefficient proofs are attributed to their authors. ChatGPT assisted with the mathematics, writing, implementation and tests. Independent review is pending. No claim of priority or prize eligibility is made.

