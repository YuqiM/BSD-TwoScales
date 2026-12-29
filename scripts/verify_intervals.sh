#!/usr/bin/env bash
# Run from the repo root in a lake environment, after building TwoScales.olean.
set -euo pipefail
out="$1"
export LEAN_PATH="$out:${LEAN_PATH:-}"
lean -s 65536 -DwarningAsError=true -o "$out/Polynomial.olean" Polynomial.lean
python3 scripts/make_rate.py > "$out/Rate.lean"
(cd "$out" && lean -s 65536 -DwarningAsError=true Rate.lean) | tee "$out/rate-audit.txt"
diff -u rate-axioms.txt "$out/rate-audit.txt"
lean -DwarningAsError=true Counts.lean | tee "$out/counts-audit.txt"
diff -u counts-axioms.txt "$out/counts-audit.txt"
for k in 1 2 3; do
    python3 scripts/make_centers.py "$k" > "$out/Centers$k.lean"
    (cd "$out" && lean -DwarningAsError=true -o "Centers$k.olean" "Centers$k.lean")
done
lean -s 65536 -DwarningAsError=true Intervals.lean | tee "$out/interval-audit.txt"
diff -u interval-axioms.txt "$out/interval-audit.txt"
python3 - "$out/interval-audit.txt" <<'PY'
from pathlib import Path
import re, sys
report = Path(sys.argv[1]).read_text()
names = set()
for line in report.splitlines():
    match = re.fullmatch(r"'TwoScales\.(\w+)' depends on axioms: \[([^\]]*)\]", line)
    if not match:
        raise ValueError(line)
    name, deps = match.groups()
    if set(deps.split(", ")) - {"propext", "Classical.choice", "Quot.sound"}:
        raise ValueError(line)
    names.add(name)
if len(names) != 23 or not {"boxes_from_endpoints", "fourth_from_endpoints"} <= names:
    raise ValueError("Missing interval results")
print("23 interval audit entries passed. EndpointChecks remain hypotheses.")
PY
lean -DwarningAsError=true Parity.lean | tee "$out/parity-audit.txt"
diff -u parity-axioms.txt "$out/parity-audit.txt"
lean -DwarningAsError=true Measurement.lean | tee "$out/measurement-audit.txt"
diff -u measurement-axioms.txt "$out/measurement-audit.txt"
