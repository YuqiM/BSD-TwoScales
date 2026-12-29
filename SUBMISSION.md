# JSP-000003 · Exposition review record

**No submission or award claim has been made by this project.**
Release candidate 1 was prepared on 29 December 2026. This is not a public
priority date. Publication and MathDB submission need Yuqi Meng’s approval.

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

## Review and release sequence

1. Verify the examples and limits in the essay against the fixed sources.
   Ask a specialist to check the proof sketch and an unfamiliar reader to
   explain why the fourth coefficient alone cannot settle the order. Record
   actual feedback before describing the work as independently reviewed.
2. Confirm the contributor statement, permissions to publish the assets and
   intended license. Inspect the full Git history, author metadata, branches,
   issues and Actions logs for private information before changing visibility.
   Check the release revision’s tests and the hashes of the files to be posted.
3. Check the [pilot register](https://github.com/TheJustinSunPrize/awards/blob/main/problems/mathdb-pilot.md)
   again. An empty row only means no public record. If an exposition candidate
   or award appears, check the procedure before attempting a new claim.
4. After explicit publication approval, release the exact reviewed version.
   Record the 40-character package commit, tag, actual public UTC time and
   stable public links. Verify the links anonymously. The proof revision above
   identifies the mathematical code and is distinct from the media revision.
5. After explicit submission approval, use the
   [official MathDB BSD page](https://mathdb.com/p/315850/birch-and-swinnerton-dyer-conjecture).
   Select Exposition where available and provide the title, contributors,
   disclosures, source citations, publication date, fixed version, public
   links and both media files. Save the actual receipt and entry URL.
6. Follow the [MathDB pilot procedure](https://github.com/TheJustinSunPrize/awards/blob/main/docs/award-process-mathdb.md).
   MathDB reviews the material and the committee selects the first satisfactory
   exposition. MathDB handles the qualifying claim issue. Avoid duplicate
   claims. If the submission interface is unclear, ask the official prize
   team for procedural guidance. Never put identity or payment details in
   public files.
7. If listed as a candidate, retain the public start time and follow the
   14-day review. Respond to official confirmation requests privately.
   Announcement and payment depend on the prize team confirming full Lean
   verification of the original problem, including any adopted external
   verification, and satisfying the other award conditions. Check the
   [candidate register](https://github.com/TheJustinSunPrize/awards/tree/main/candidates)
   and [official announcements](https://www.hejustinsun.com/prize/announcements).

## Open research separate from release

All three numerical enclosures still require external term checks. The
curve-specific reduction maps and the Mellin identification are external.
The arithmetic rank inequality is attributed to its authors. None of these
dependencies may be silently treated as a local proof of BSD.
