# Research and release checklist

- [x] Recover the seven original supporting Lean theorems.
- [x] Add finite-step fit and identification theorems with explicit remainder hypotheses.
- [x] Audit all public theorem dependencies.
- [x] Reproduce two numerical experiments.
- [x] Confirm initial nine-theorem GitHub Actions verification.
- [ ] Review literature on order estimation, Richardson extrapolation and worst-case relative measurement error.
- [x] Compare with existing MathDB expositions and document the measurement-based approach. Independent assessment is pending.
- [x] Expand the algebraic and analytic background and explain the external rank proof and leading coefficient strategy with precise sources.
- [ ] Certify finite-sum rounding and Taylor errors for representative curves. Clarify how rank-dependent hypotheses can be supplied without circularity.
- [ ] Confirm MathDB's adoption of the external complete Lean verification and current award availability.
- [ ] Review all claims, attribution, license and authorship with Yuqi.
- [ ] Obtain explicit approval before public release.
- [ ] Obtain explicit approval before any MathDB prize submission.

The supporting theorems are not the prize's complete Lean formalization of BSD. No automatic qualification or award is asserted.

## General spacing and noise

- [x] Prove the limiting ratio, uniqueness and boundary counterexample at arbitrary k > 1.
- [x] Derive a sufficient error budget and prove global minimization at fixed k for positive order and positive error constants.
- [x] Compare 389.a1 against 11.a1 to separate orders of the same parity.
- [ ] Obtain independently certified numerical intervals before using finite samples to certify an order.
- [x] Bound the omitted Mellin tails analytically and compute rational bounds for all three curves.

## Independent order tests

- [x] Compute ball enclosures including tail and rounding errors for three example curves.
- [x] Use central modular symbols, parity and a disk bound to separate orders 0, 1 and 2 without supplying reference ranks.
- [x] Prove the general Schwarz exclusion step, multiscale consistency and fixed-step spacing criterion.
- [x] Extend the discussion to inconclusive cases of higher order. Separate external computations from formal theorems throughout.
- [x] Check independent points by reduction and identify where RankBound enters.
- [x] Cross-check degree four without assuming central vanishing.
- [x] Formalize Cauchy remainder bounds and connect them to the interval lemmas.
- [x] Review the external rank theorem and its hypotheses against the explicit curve models.
- [x] Derive the parity-restricted HasSum hypotheses directly from the Taylor expansion and functional equation.
- [ ] Seek a curve-specific arithmetic certificate for the quadratic zero independent of the points-to-vanishing theorem. A bounded fourth-order quotient is equivalent here.
- [ ] Instantiate the disk hypotheses for the particular completed functions inside Lean and verify the numerical inputs independently.
- [x] Derive the shifted kernel integral bound and sum the series in Lean.
- [x] Prove conditional disk estimates at conductors 5077 and 234446 and connect the latter to the three-sample coefficient theorem.
- [x] Prepare a standalone review manuscript with five examples and credit the external proof.
- [x] Derive EulerSteps from the point-count recursion, including characteristic two.
- [x] Prove regularity, parity, disk estimates and the 9,000-term tail for the explicit series used for 234446.a1.
- [x] Check 10,300 Fourier coefficients against a second point-count implementation, including a separate conductor and root sign check.
- [x] Prove the fourth-coefficient interval conditional on three finite numerical inputs.
- [x] Bound the common rate to 140 decimal places in Lean.
- [x] Reduce the integrals to finite endpoint expressions, check the signed totals and propagate the error budget in Lean.
- [x] Check all 24,000 comparisons externally using Arb.
- [x] Prove the integer coefficient recurrence agrees at every index and justify completing the square for odd primes.
- [ ] Prove the three finite enclosures unconditionally. Start with the coefficient evaluator and outward-rounded power bounds, then discharge EndpointChecks.
- [ ] Identify the point-count series with the completed Hasse–Weil L-functions in Lean. The modularity and Mellin arguments remain external.

- [x] Prove parity descent from four supplied homomorphisms and injectivity of doubling.
- [x] Render the illustrated essay and narrated film with captions and a descriptive transcript.
- [ ] Record the final release and submission decisions in accordance with [the release checklist](SUBMISSION.md).
