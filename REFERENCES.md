# Sources and audit boundaries

- MathDB JSP-000003 problem: https://mathdb.com/p/m2cceec934a6/birch-and-swinnerton-dyer-conjecture
- Official pilot requirements: https://github.com/TheJustinSunPrize/awards/blob/main/docs/award-process-mathdb.md
- Official pilot register: https://github.com/TheJustinSunPrize/awards/blob/main/problems/mathdb-pilot.md
- Independent external BSD verification: https://math.mit.edu/~drew/full-bsd/ (report as of December 29, 2026; distinction between published commit and patched checks matters).
- LMFDB curve 11.a1: https://www.lmfdb.org/EllipticCurve/Q/11/a/1
- LMFDB curve 37.a1: https://www.lmfdb.org/EllipticCurve/Q/37/a/1

These references support the background and numerical comparison. The local Lean check covers real and complex analysis, including conditional disk estimates for two conductors. The LMFDB comparisons are numerical illustrations and use supplied conductors and root signs. Neither the code nor the comparisons independently prove BSD. A comprehensive prior-art and competing-exposition review is still required.

## Competing exposition (initial search, December 29, 2026)

- *Local Prime Clocks Reading a Global Mordell-Weil Lattice: An Illustrated Mathematical Exposition and Architectural Guide to the Birch–Swinnerton–Dyer Conjecture*, MathDB 2612.00047v1, https://mathdb.com/pdf/2612.00047v1 . It includes a narrated film and rational verifier. This is evidence of competing work, not evidence of selection by the committee. Compare scope and original contributions before investing in a public release.

The official pilot requires content review and committee selection for an exposition. Payment additionally requires verification of the complete original problem. Our private timestamp does not establish public priority.

- LMFDB 389.a1, rank two and normalized special value https://www.lmfdb.org/EllipticCurve/Q/389/a/1

- [PARI modular symbols](https://pari.math.u-bordeaux.fr/dochtml/html/Modular_symbols.html), especially msfromell and mseval. The path orientation only affects the sign here.
- [Python-FLINT Arb documentation](https://python-flint.readthedocs.io/en/stable/arb.html), including gamma_upper and interval comparisons.
- [Mathlib Schwarz lemma](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/Analysis/Complex/Schwarz.lean).

## Higher-order case studies

- [5077.a1](https://www.lmfdb.org/EllipticCurve/Q/5077/a/1) and [234446.a1](https://www.lmfdb.org/EllipticCurve/Q/234446/a/1). The examples use known curves. The scripts do not take tabulated ranks as inputs.
- [External weak BSD verification](https://math.mit.edu/~drew/openai-bsd/index.html). See HW.RankBound for the direction used, and distinguish it from the full leading-term formula.
- Gross and Zagier, *Heegner points and derivatives of L-series* (1986), and Kolyvagin, *Euler systems* (1990), for the classical low-order background.
- [Bober on analytic rank bounds](https://mathweb.ucsd.edu/~kedlaya/ants10/bober/paper.pdf) uses explicit formula techniques under hypotheses. Our educational focus is the distinction between a finite interval and an exact zero. No originality or performance comparison is claimed.

## Proof guide sources

- [OpenAI, rank equality over Q, December 19](https://github.com/openai/math/tree/main/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026), introduction and Theorems 1.1–1.3.
- [OpenAI, leading coefficient over Q, December 25](https://github.com/openai/math/tree/main/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026), Theorem 1.1 and section 1.1. This argument uses the earlier rank result.
- [Mathlib Cauchy estimate](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/Analysis/Complex/Liouville.lean).

## Nearby work and limits of verification

- [A Certified Four-Zero Disk for the Elliptic Curve 234446.a1](https://www.alphaxiv.org/abs/2612.certified-zero-disk-elliptic-curve), alphaXiv AI Track, December 5, 2026. The abstract reports a count with multiplicities in a tiny disk. A count in a disk does not force all those zeros to coincide. This citation is for comparison only. We did not verify or use its computations.
- Our manuscript uses the numerical ambiguity of order two versus four to motivate the proof. The competing illustrated MathDB entry above focuses on local point counts and the global lattice. This difference in emphasis is an editorial choice. Originality and committee selection remain unconfirmed.

For the local checks see the “Local data at primes of bad reduction” tables on the two LMFDB pages linked above. [MIT 18.783 Lecture 24](https://math.mit.edu/classes/18.783/2025/LectureNotes24.pdf) gives background on the conductor and L-function. The project uses those standard identifications externally.

## Exposition comparison, 29 December 2026

The [MathDB problem discussion](https://mathdb.com/p/m2cceec934a6/birch-and-swinnerton-dyer-conjecture)
includes an extended proof walkthrough by Eugene Sandugey, Yao Xu’s discussion
of rank equality and an illustrated exposition with a finite-field laboratory.
This project starts with a misleading observed ratio and asks what extra
evidence makes it conclusive. The short film works through one parity test
and one three-sample calculation. The comparison concerns emphasis and format.
It establishes neither novelty nor selection priority.
