import TwoScales

/-! A signed three-sample filter. All bounds are deterministic. -/
namespace TwoScales
noncomputable section

def meter (h x y z : ℝ) : ℝ := (5*x-8*y+3*z)/(120*h^4)

def signal (C A D B t : ℝ) : ℝ := C + A*t^2 + D*t^4 + B*t^6

theorem response (C A D B h : ℝ) (hh : h ≠ 0) :
    meter h (signal C A D B h) (signal C A D B (2*h))
      (signal C A D B (3*h)) = D + 14*B*h^2 := by
  unfold meter signal
  field_simp
  ring

theorem identical_meter (a h : ℝ) (hh : h ≠ 0) :
    meter h (h^4+a*h^2) ((2*h)^4+a*(2*h)^2) ((3*h)^4+a*(3*h)^2) = 1 := by
  unfold meter
  field_simp
  ring

theorem noise_radius (h x y z u v w e : ℝ) (hh : 0 < h)
    (hu : |u| ≤ e) (hv : |v| ≤ e) (hw : |w| ≤ e) :
    |meter h (x+u) (y+v) (z+w) - meter h x y z| ≤ 2*e/(15*h^4) := by
  unfold meter
  rw [← sub_div, abs_div, abs_of_pos (show (0:ℝ) < 120*h^4 by positivity)]
  have bd : |5*(x+u)-8*(y+v)+3*(z+w)-(5*x-8*y+3*z)| ≤ 16*e := by
    rw [abs_le] at *
    constructor <;> linarith
  calc
    _ ≤ 16*e/(120*h^4) := div_le_div_of_nonneg_right bd (by positivity)
    _ = _ := by field_simp; ring

theorem noise_attained (h x y z e : ℝ) (hh : 0 < h) :
    meter h (x+e) (y-e) (z+e) - meter h x y z = 2*e/(15*h^4) := by
  unfold meter
  field_simp
  ring

/-- Exact balance, without differentiation. u is the optimum step, B the
    magnitude of the sixth coefficient. For B>0 equality is unique. -/
theorem balance (h u B e : ℝ) (hh : 0 < h) (hu : 0 < u) (hb : 0 < B)
    (he : 2*e = 105*B*u^6) :
    21*B*u^2 ≤ 14*B*h^2 + 2*e/(15*h^4) ∧
    (21*B*u^2 = 14*B*h^2 + 2*e/(15*h^4) ↔ h = u) := by
  have id : 14*B*h^2 + 2*e/(15*h^4) - 21*B*u^2 =
      7*B*(h-u)^2*(h+u)^2*(2*h^2+u^2)/h^4 := by
    rw [he]
    field_simp
    ring
  by_cases eq : h = u
  · rw [eq, sub_self] at id
    simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
      mul_zero, zero_mul, zero_div] at id
    subst h
    exact ⟨by linarith, iff_of_true (by linarith) rfl⟩
  · have pos : 0 < (h-u)^2 := sq_pos_of_ne_zero (sub_ne_zero.mpr eq)
    have strict : 0 < 14*B*h^2 + 2*e/(15*h^4) - 21*B*u^2 := by rw [id]; positivity
    exact ⟨by linarith, iff_of_false (by linarith) eq⟩

theorem point_check :
    ∀ p ∈ ([(-10,7),(-9,19),(-8,23),(0,17)] : List (ℤ × ℤ)),
      p.2^2 + p.1*p.2 = p.1^3 - p.1^2 - 79*p.1 + 289 := by
  simp only [List.mem_cons,List.not_mem_nil,or_false]
  rintro p (rfl|rfl|rfl|rfl) <;> norm_num

theorem five_count :
    ((List.range 5).map (fun x => ((List.range 5).filter fun y =>
      (y^2+x*y+x^2+79*x)%5 = (x^3+289)%5).length)).sum = 9 := by decide

end
end TwoScales
#print axioms TwoScales.response
#print axioms TwoScales.identical_meter
#print axioms TwoScales.noise_radius
#print axioms TwoScales.noise_attained
#print axioms TwoScales.balance
#print axioms TwoScales.point_check
#print axioms TwoScales.five_count
