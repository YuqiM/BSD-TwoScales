# BSD TwoScales

**When doubling looks like sixteen** · JSP-000003 · Exposition · Edition 1.0 (RC1 media)

[Read the illustrated essay](media/rc1/TwoScales-Essay-RC1.pdf) · [Watch the 2:51 film](media/rc1/TwoScales-Film.mp4) · [Read the transcript](media/TRANSCRIPT.md) · [Review the entry](SUBMISSION.md)

Order of vanishing of an analytic function can be interpreted as a two-scale measurement problem. Our Lean development establishes the limit of the doubling ratio, a sharp deterministic error threshold of 3 − 2√2, and conditional finite-step and extrapolation guarantees. Five elliptic curves illustrate the idea numerically.

**Scope:** These are supporting results in real and complex analysis and measurement uncertainty. They do not prove the Birch–Swinnerton-Dyer conjecture, certify an arbitrary curve's rank, or establish priority for an original solution. The full BSD verification is external. Research novelty and prize eligibility remain unconfirmed.

## Repository map

- [Start here • When doubling looks like sixteen](MANUSCRIPT.md)
- [Detailed derivations](EXPOSITION.md)
- [Lean theorems](TwoScales.lean)
- [Four-point independence by parity descent](Parity.lean) and [dependency audit](parity-axioms.txt)
- [Axiom audit](axioms.txt)
- [Simulation](examples.py) and [recorded output](examples.txt)
- [Research tasks](ROADMAP.md)
- [Human–AI contributions](CONTRIBUTIONS.md)
- [References and review status](REFERENCES.md)

## Reproduction

The repository pins Lean 4.34.1 and a Mathlib commit, including its transitive dependency manifest. From the repository root, with elan, Git and Python 3 available:

```sh
lake exe cache get $(awk '/^import / {print $2}' TwoScales.lean Polynomial.lean | grep '^Mathlib[.]' | sort -u)
bash scripts/verify.sh
python -m pip install -r requirements.txt
python examples.py
python term_check.py
```

The verification script treats warnings as failures and checks each public theorem's axiom list. GitHub Actions is configured to run these checks on pushes and pull requests. The audit checks 73 base results, 23 interval entries, four integer point-count results, one precise rate bound and three parity results, for 104 total. The build regenerates the integer lists and rate witnesses in a temporary directory. See [the numerical proof](CERTIFICATION.md) for the remaining term hypotheses and the distinction between kernel and Arb checks.

## Publication status

Yuqi Meng authorized publication and submission to MathDB for the JSP-000003 Exposition category on 29 December 2026. The [contribution record](CONTRIBUTIONS.md) details the use of AI, including synthetic narration. No separate reuse license has been added. This release does not establish committee selection or an award.

## Independent analytic-order checks

Run these additional commands with PARI/GP installed (locally tested with
2.17.2). The interval script reads the committed symbols after the comparison.

```sh
gp -fq -s 128M symbols.gp > /tmp/bsd-symbols.txt
diff -u symbols.txt /tmp/bsd-symbols.txt
python intervals.py
```

See [interval results](intervals.txt). The 73 base Lean statements include the explicit point-count series and their disk estimates. The first three worked analytic-order deductions
also rely on mathematical background and separate PARI/GP and Arb calculations.
See the verification boundary in the exposition.

## Higher orders

Read [the order-three and order-four study](HIGHER-ORDERS.md). Open
[experiment.html](experiment.html) in a browser from a local clone for
the polynomial demonstration. Reproduce the higher-order checks with

```sh
gp -fq -s 128M independence.gp | diff -u independence.txt -
gp -fq -s 128M higher.gp > /tmp/bsd-higher.txt
python check_coefficients.py < /tmp/bsd-higher.txt
python higher.py < /tmp/bsd-higher.txt
python fourth.py < /tmp/bsd-higher.txt
```

## Illustrated exposition

See [the essay and film sources](media/README.md) and [video transcript](media/TRANSCRIPT.md). The exposition explicitly separates computations, formal implications and the external rank result.
