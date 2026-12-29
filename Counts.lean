import TwoScales

namespace TwoScales
open Finset

def traceInt (E : Model) (p : ℕ) : ℤ :=
  if hp : p.Prime then
    letI : Fact p.Prime := ⟨hp⟩
    (p : ℤ) - affine E p
  else 0

theorem traceInt_cast (E : Model) (p : ℕ) : (traceInt E p : ℂ) = trace E p := by
  unfold traceInt trace
  split <;> simp

def coeffInt (E : Model) (n : ℕ) : ℤ :=
  if _h : 1 < n then
    let p := n.minFac
    let m := n/p
    traceInt E p * coeffInt E m - p * coeffInt E (correction E p m)
  else if n = 1 then 1 else 0
termination_by n
decreasing_by
  all_goals
    have lt := Nat.div_lt_self (by omega : 0 < n)
      (Nat.minFac_prime (by omega : n ≠ 1)).two_le
    first | exact lt | exact (correction_le _ _ _).trans_lt lt

theorem coeffInt_cast (E : Model) (n : ℕ) : (coeffInt E n : ℂ) = fourier E n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    rw [coeffInt, fourier]
    by_cases hn : 1 < n
    · have lt := Nat.div_lt_self (by omega : 0 < n)
        (Nat.minFac_prime (by omega : n ≠ 1)).two_le
      simp only [dite_eq_left hn, Int.cast_sub, Int.cast_mul, Int.cast_natCast,
        traceInt_cast, ih _ lt, ih _ ((correction_le E n.minFac _).trans_lt lt)]
    · simp [hn, apply_ite]

theorem square_test {p : ℕ} [Fact p.Prime] (hp : (2 : ZMod p) ≠ 0)
    (b d y : ZMod p) :
    y^2 + b*y = d ↔ (2*y+b)^2 = b^2+4*d := by
  constructor
  · intro h
    rw [← h]
    ring
  · intro h
    have hz : (2 : ZMod p)^2 * (y^2+b*y-d) = 0 := by
      linear_combination h
    exact sub_eq_zero.mp ((mul_eq_zero.mp hz).resolve_left (pow_ne_zero _ hp))

theorem fiber_square (E : Model) {p : ℕ} [Fact p.Prime] (hp : (2 : ZMod p) ≠ 0)
    (x : ZMod p) :
    (fiber E p x).card = (univ.filter fun t : ZMod p =>
      t^2 = (E.a₁*x+E.a₃)^2 + 4*(x^3 + E.a₂*x^2 + E.a₄*x + E.a₆)).card := by
  let b : ZMod p := E.a₁*x+E.a₃
  let d : ZMod p := x^3 + E.a₂*x^2 + E.a₄*x + E.a₆
  refine card_bij' (fun y _ => 2*y+b) (fun t _ => (t-b)/2) ?_ ?_ ?_ ?_
  · intro y hy
    exact mem_filter.mpr ⟨mem_univ _, (square_test hp b d y).mp (mem_filter.mp hy).2⟩
  · intro t ht
    refine mem_filter.mpr ⟨mem_univ _, (square_test hp b d _).mpr ?_⟩
    rw [mul_div_cancel₀ _ hp, sub_add_cancel]
    exact (mem_filter.mp ht).2
  · intro y _
    rw [add_sub_cancel_right, mul_div_cancel_left₀ _ hp]
  · intro t _
    rw [mul_div_cancel₀ _ hp, sub_add_cancel]

end TwoScales
#print axioms TwoScales.traceInt_cast
#print axioms TwoScales.coeffInt_cast
#print axioms TwoScales.square_test
#print axioms TwoScales.fiber_square
