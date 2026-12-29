#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
lake env lean -DwarningAsError=true -o "$out/TwoScales.olean" TwoScales.lean | tee "$out/base.txt"
diff -u axioms.txt "$out/base.txt"
python3 - <<'PY'
import re
from pathlib import Path
expected = {"doubling", "unique", "sharp", "coefficient", "eventually_fits",
            "eventual_identification", "ambiguous", "finite_step_fits",
            "finite_step_identification","ratio_limit","unique_at","sharp_at","noise_fit","optimal_step","robust_order","observed_budget","observed_identification","common_amplitude","exclude_higher","best_spacing","ratio_enclosure","term_majorant","disk_constant","parity_intervals","tiny_term","rank_sandwich","fourth_interval","cauchy_coeff","cauchy_tail","cauchy_two","cauchy_even","bounded_fourth_zero","three_sample_alias","real_taylor","even_series","even_normalized","odd_normalized","analytic_fourth","sum_majorant","mellin_bound","shifted_mass","kernel_bound","conductor_disk","disk234446","disk5077","euler_growth","fourth234446","finite_alias","gap_zero","fiber_bound","affine_bound","trace_bound","correction_le","model_steps","wave_cont","wave_bound","wave_deriv","kernel_diff","summand_diff","summand_bound","model_split","model_regular","series_even","series_odd","explicit_disk_E3","explicit_disk_E4","explicit_fourth","fourth_from_boxes","shifted_majorant","model_tail","tail9000","reading_bound","fourth_from_finite_sums"}
text = Path("axioms.txt").read_text()
seen = set()
for theorem, axioms in re.findall(r"'TwoScales\.(\w+)' depends on axioms: \[([^\]]*)\]", text):
    required = {"propext"} if theorem == "correction_le" else {"propext", "Classical.choice", "Quot.sound"}
    assert set(axioms.split(", ")) == required, (theorem, axioms)
    seen.add(theorem)
assert seen == expected, seen
print("All 73 public theorem axiom audits passed.")
PY

lake env bash scripts/verify_intervals.sh "$out"
