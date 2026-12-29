"""Generate witnesses for Mathlib's pi bounds. Lean checks every inequality."""
from math import isqrt
# Enough guard digits for sqrt and pi, independently checked in Lean.
from decimal import Decimal, localcontext
with localcontext() as ctx:
    ctx.prec=165
    # Machin formula supplies proposed digits only.
    def atan(q):
        x=Decimal(1)/q
        return sum((-1)**n*x**(2*n+1)/(2*n+1) for n in range(125))
    pi=16*atan(5)-4*atan(239)
    p=int(pi*10**145)
    a=int((2*pi/Decimal(234446).sqrt())*10**140)
s=isqrt(234446*10**290)
D=10**305
def witness(up):
    x=0
    nums=[]
    for _ in range(248):
        x=isqrt((2*D+x)*D)+int(up)
        nums.append(f"{x}/10^305")
    return ',\n    '.join(nums)
print(f"""import TwoScales
import Mathlib.Analysis.Real.Pi.Bounds
namespace TwoScales
open Real
set_option maxRecDepth 4096
set_option maxHeartbeats 16000000
theorem rate_precise :
    {a}/10^140 < rate E4 ∧
    rate E4 < {a+1}/10^140 := by
  have h₁ : {p}/10^145 < π := by
    pi_lower_bound [{witness(True)}]
  have h₂ : π < {p+1}/10^145 := by
    pi_upper_bound [{witness(False)}]
  have s₁ : ({s}:ℝ)/10^145 ≤ √234446 := le_sqrt_of_sq_le (by norm_num)
  have s₂ : √234446 ≤ ({s+1}:ℝ)/10^145 := sqrt_le_iff.mpr (by norm_num)
  unfold rate
  simp only [E4, Nat.cast_ofNat]
  constructor
  · rw [lt_div_iff₀ (by positivity)]
    linarith only [h₁,s₂]
  · rw [div_lt_iff₀ (by positivity)]
    linarith only [h₂,s₁]
end TwoScales
#print axioms TwoScales.rate_precise""")
