# Sources and audit boundaries

- MathDB JSP-000003 problem: https://mathdb.com/p/m2cceec934a6/birch-and-swinnerton-dyer-conjecture
- Official pilot requirements: https://github.com/TheJustinSunPrize/awards/blob/main/docs/award-process-mathdb.md
- Official pilot register: https://github.com/TheJustinSunPrize/awards/blob/main/problems/mathdb-pilot.md
- Independent external BSD verification: https://math.mit.edu/~drew/full-bsd/ (report as of December 29, 2026; distinction between published commit and patched checks matters).
- LMFDB curve 11.a1: https://www.lmfdb.org/EllipticCurve/Q/11/a/1
- LMFDB curve 37.a1: https://www.lmfdb.org/EllipticCurve/Q/37/a/1

These references support the background and numerical comparison. The local Lean check is for general real functions, including hypotheses on remainder bounds. The LMFDB comparisons are numerical illustrations and use supplied conductors and root signs. Neither the code nor the comparisons independently prove BSD. A comprehensive prior-art and competing-exposition review is still required.

## Competing exposition (initial search, December 29, 2026)

- *Local Prime Clocks Reading a Global Mordell-Weil Lattice: An Illustrated Mathematical Exposition and Architectural Guide to the Birch–Swinnerton–Dyer Conjecture*, MathDB 2612.00047v1, https://mathdb.com/pdf/2612.00047v1 . It includes a narrated film and rational verifier. This is evidence of competing work, not evidence of selection by the committee. Compare scope and original contributions before investing in a public release.

The official pilot requires content review and committee selection for an exposition. Payment additionally requires verification of the complete original problem. Our private timestamp does not establish public priority.

- LMFDB 389.a1, rank two and normalized special value https://www.lmfdb.org/EllipticCurve/Q/389/a/1

- [PARI modular symbols](https://pari.math.u-bordeaux.fr/dochtml/html/Modular_symbols.html), especially msfromell and mseval. The path orientation only affects the sign here.
- [Python-FLINT Arb documentation](https://python-flint.readthedocs.io/en/stable/arb.html), including gamma_upper and interval comparisons.
- [Mathlib Schwarz lemma](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/Analysis/Complex/Schwarz.lean).
