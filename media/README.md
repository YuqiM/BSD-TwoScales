# When doubling looks like sixteen

The five-page illustrated essay and 122-second video are review drafts. The
sources here accompany the private exports. [Transcript](TRANSCRIPT.md)
includes the text-only passages. The technical notes are in
[the manuscript](../MANUSCRIPT.md) and [the numerical audit](../CERTIFICATION.md).
The proof baseline is commit 1bf8e1720cf87bd487d674e0135b507574d90e53.

## Local rendering

Use Python 3 with ReportLab and Pillow, plus ffmpeg with libx264. Set
FONT_ROOT to a directory containing inter/Inter_400Regular.ttf,
inter/Inter_700Bold.ttf and lora/Lora_400Regular.ttf. Both scripts also use
DejaVuSans.ttf under /usr/share/fonts/truetype/dejavu. From the repository root run

```sh
python media/essay.py essay.pdf
python media/film.py - captioned.mp4
```

The second command makes the captioned silent cut. The private audio mix uses
separately stored synthetic voice takes. No voice recordings are committed.
The exercise at 40–54 seconds, rank statement at 66–74 seconds and arithmetic
implication at 100–107 seconds rely on the visible text. A voice take was
unavailable and two unclear phrases were removed in editing. For full
accessibility, record these passages clearly before release.

## Review before release

- Check the independent points, the factor of 120, completed versus uncompleted
  coefficients, and the exact hypotheses of the external rank theorem.
- Confirm that readers can explain why a positive fourth coefficient alone
  permits order two. Ask one specialist and one reader new to BSD.
- Keep the 24,000 external term checks distinct from Lean theorems. If that
  changes, update the essay, film and transcript together.
- Obtain Yuqi Meng’s approval of attribution, licensing, public visibility
  and the final fixed version. Recheck the MathDB problem and category status.
  Submission needs a separate explicit authorization.
