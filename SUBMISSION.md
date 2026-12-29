# JSP-000003 · Exposition review record

## Edition 2.0

The [new materials](edition2/README.md) extend the [original MathDB entry](https://mathdb.com/p/m2cceec934a6#s44) under Exposition. The new essay develops both directions of the external rank proof. The extended film, bilingual caption files, offline lab and seven additional Lean results accompany the essay. This release is separate from the original publication date and makes no priority claim. Only a public candidate listing starts a prize review period.

## Edition 1.0 archive

Yuqi Meng authorized public release and MathDB submission on 29 December 2026.
The fixed edition retains the original RC1 identifiers in the media and their
[checksums](media/rc1/SHA256SUMS). The edition date is distinct from the actual
public release time. The GitHub release records the latter. This document
describes the entry and does not serve as a submission receipt or award claim.

## Material for the MathDB entry

**When doubling looks like sixteen — an experiment in analytic rank**

Yuqi Meng initiated BSD-TwoScales. The entry is an AI-assisted exposition.
See [contributions](CONTRIBUTIONS.md) for authorship and implementation details.
No institutional sponsorship is claimed.

Doubling the input can multiply the output by almost sixteen even when the
first nonzero term is quadratic. A counterexample introduces a test using three
readings. We then follow one elliptic curve from point counts to a rank
calculation. The example separates a numerical upper bound from the arithmetic
theorem needed for exact lower-order vanishing. The essay explains the two
directions of OpenAI’s rank argument over the rationals and credits the
external result. The supporting Lean development proves analytic estimates
and a conditional independence test. The numerical comparisons are checked
in Arb. This is an exposition submission only.

- [Essay](media/rc1/TwoScales-Essay-RC1.pdf), [film](media/rc1/TwoScales-Film.mp4),
  [transcript](media/TRANSCRIPT.md), [captions](media/rc1/TwoScales-English.vtt)
- [Technical manuscript](MANUSCRIPT.md), [interactive experiment](experiment.html),
  [sources](REFERENCES.md), [verification boundary](CERTIFICATION.md)
- [Proof revision](https://github.com/YuqiM/BSD-TwoScales/tree/c53b0fa4e4583c2b127b7a14c5a8515a116e5a54)
  and [file checksums](media/rc1/SHA256SUMS)

## Review and prize process

The [official BSD page](https://mathdb.com/p/315850/birch-and-swinnerton-dyer-conjecture)
is listed in the [prize pilot](https://github.com/TheJustinSunPrize/awards/blob/main/problems/mathdb-pilot.md).
The entry is for Exposition only. Publication does not imply acceptance.
Under the [pilot procedure](https://github.com/TheJustinSunPrize/awards/blob/main/docs/award-process-mathdb.md),
MathDB reviews content and the committee selects the first satisfactory exposition.
The 14-day public review starts with candidate listing. Announcement and payment
require verification of a complete Lean formalization of the original problem
and fulfillment of the remaining prize conditions.

## Open research separate from release

All three numerical enclosures still require external term checks. The
curve-specific reduction maps and the Mellin identification are external.
The arithmetic rank inequality is attributed to its authors. None of these
dependencies may be silently treated as a local proof of BSD.
