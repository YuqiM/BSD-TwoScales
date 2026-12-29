# When doubling looks like sixteen

Yuqi Meng · BSD JSP-000003 · Exposition · Edition 2.0

1. [Read the illustrated essay](Essay.pdf). Pages 1–6 develop curve 234446.a1. Pages 7–17 explain both directions of the rank argument from the [December 19 OpenAI manuscript](https://github.com/openai/math/tree/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026). The exercises explore what can go wrong with each inference. Page 18 returns to the rank-four example.
2. [Watch the film](Film.mp4) or [read the transcript](Transcript.md). Download the MP4 for playback. English captions appear in the picture. Load [Chinese](Film.zh-CN.vtt) or [English](Film.en.vtt) in a player that supports external WebVTT. The original introduction ends at 2:51. The filter starts at 2:51, noise at 3:47, Frobenius at 4:43, the logarithmic derivative at 5:39, local savings at 6:35, heights at 7:31, reverse direction at 8:27 and recovery of points at 9:23. The schematic dots illustrate counts or maps. Use the lab for actual coordinates.
3. Download [Lab.html](Lab.html) and open the saved file offline. The model and the curve are separate experiments. Change the middle weight, halve the step at the optimum, test all 16 parity patterns and switch off each input in the final argument. Only the all-even pattern survives. Reduction at 3 allows the descent to continue.

## Audit

From the repository root run the [Lean and numerical commands](../README.md). Then run

    node edition2/test.cjs
    (cd edition2 && sha256sum -c SHA256SUMS)

The Node test uses a small stand-in for the DOM. It runs the inline JavaScript and checks all 16 parity patterns and all eight combinations of premises. It does not test visual layout. The browser uses small exact integers for the finite groups and floating point for the illustrative model.

[Measurement.lean](../Measurement.lean) proves the degree-six filter response, exact blindness to a quadratic perturbation, the deterministic noise bound and its attainment, the unique optimal step under the stated positive model parameters, membership of four integer points and the affine count at five. [Parity.lean](../Parity.lean) assumes the group maps, their values and absence of rational two-torsion. The three series enclosures depend on [24,000 external comparisons](../CERTIFICATION.md). The external rank argument and modular identification remain outside our local verification.

## Sources for the media

Run `python edition2/essay.py edition2/Essay.pdf` with ReportLab, Inter, Lora and DejaVu Sans using the font paths in the script or FONT_ROOT. With Pillow and ffmpeg, `python edition2/render.py /tmp/twoscales` rebuilds the silent extension, transcript and subtitle files. The script imports the existing short film renderer. An optional second argument names a file listing eight 56-second WAVs in order, one path per line. With those it joins the original film and extension and creates Film.mp4 in the supplied temporary directory. Speech stems are not distributed. [script.json](script.json) contains the new narration and translation. Playback does not require rebuilding. The file digests identify the distributed outputs.

[Contributions and AI disclosure](../CONTRIBUTIONS.md) · [Earlier edition](https://github.com/YuqiM/BSD-TwoScales/releases/tag/v1.0.0) · [Review record](../SUBMISSION.md)
