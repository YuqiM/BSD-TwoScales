"""Generate a plain Lean proof of the length and sum of each signed table.

This generator is not trusted for arithmetic. Lean checks all literals and
block totals by kernel reduction. The analytic meaning of a table is handled
separately in Intervals.lean.
"""
import sys
from pathlib import Path

k = int(sys.argv[1])
if k not in (1, 2, 3):
    raise ValueError("Expected scale 1, 2 or 3")
data = [int(x) for x in Path(f'centers/{k}.txt').read_text().splitlines()]
if len(data) != 8000:
    raise ValueError("Wrong table length")
print("""import Init
namespace TwoScales
set_option maxRecDepth 4096
set_option maxHeartbeats 800000
private theorem join {a b : List Int} {n m : Nat} {s t : Int}
    (ha : a.length = n ∧ a.sum = s) (hb : b.length = m ∧ b.sum = t) :
    (a ++ b).length = n+m ∧ (a ++ b).sum = s+t := by
  rw [List.length_append, List.sum_append_int, ha.1, ha.2, hb.1, hb.2]
  exact ⟨rfl,rfl⟩
""")

def emit(i, j, name):
    print_data = data[i:j]
    if j-i <= 100:
        expression = '[' + ','.join(map(str,print_data)) + ']'
        proof = 'by decide +kernel'
    else:
        m = (i+j)//2
        emit(i, m, name+'L')
        emit(m, j, name+'R')
        expression = f'{name}L ++ {name}R'
        proof = f'join {name}L_ok {name}R_ok'
    print(f'def {name} : List Int := {expression}')
    print(f'theorem {name}_ok : {name}.length = {j-i} ∧ {name}.sum = {sum(print_data)} := {proof}')

emit(0, len(data), f'centers{k}')
print('end TwoScales')
