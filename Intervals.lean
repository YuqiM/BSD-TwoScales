import Polynomial
import Centers1
import Centers2
import Centers3

/-! Exact summation for the three finite readings. The only numerical
hypotheses in the final implication are individual term enclosures.
The decimal table totals below are checked by the Lean kernel. -/

namespace TwoScales

theorem tail8000 {z : ℂ} (hz : ‖z‖ ≤ 1) :
    ‖series E4 1 z - ∑ n ∈ Finset.range 8000, summand E4 1 n z‖ ≤ 37/10^38 := by
  have hc : 1297/100000 ≤ rate E4 := by
    have hr : Real.sqrt 234446 ≤ 4843/10 := Real.sqrt_le_iff.mpr (by norm_num)
    unfold rate
    simp only [E4, Nat.cast_ofNat]
    rw [div_le_div_iff₀ (by norm_num) (by positivity)]
    linarith [Real.pi_gt_d4]
  have hq : (1/(1+1297/100000) : ℝ)^8000 ≤ (276/1000:ℝ)^80 := by
    rw [show (8000:ℕ) = 100*80 by decide, pow_mul]
    exact pow_le_pow_left₀ (by positivity) (by norm_num) _
  refine (model_tail (by norm_num) hc (norm_one (α := ℂ)) hz 8000).trans ?_
  refine (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_right hq (by positivity : 0 ≤ 1+(↑(8000:ℕ):ℝ)*(1297/100000)))
      (by positivity : 0 ≤ 2*(2+(1297/100000:ℝ))/(1297/100000)^3)).trans ?_
  norm_num

private theorem compare_sums {a b c : ℂ} (h : ‖c-a‖ ≤ 37/10^38)
    (h' : ‖c-b‖ ≤ 1/10^38) : |b.re - a.re| ≤ 38/10^38 := by
  rw [← Complex.sub_re]
  refine (Complex.abs_re_le_norm _).trans ?_
  have aux := norm_sub_le (c-a) (c-b)
  rw [sub_sub_sub_cancel_left] at aux
  linarith

noncomputable def shortReading (k : ℝ) : ℝ :=
  (∑ n ∈ Finset.range 8000, summand E4 1 n (↑(k*(1/10^7) : ℝ) : ℂ)).re

theorem trim_reading {k : ℝ} (hk : |k| ≤ 3) :
    |finiteReading k - shortReading k| ≤ 38/10^38 := by
  have hz : ‖(↑(k*(1/10^7) : ℝ) : ℂ)‖ ≤ 1 := by
    rw [Complex.norm_real, Real.norm_eq_abs, abs_mul,
      abs_of_pos (by norm_num : (0:ℝ) < 1/10^7)]
    linarith
  unfold finiteReading shortReading
  exact compare_sums (tail8000 hz) (tail9000 hz)

def EnclosesTerms (k : ℝ) (table : List ℤ) : Prop :=
  ∀ n : ℕ, n < 8000 →
    |(summand E4 1 n (↑(k*(1/10^7) : ℝ) : ℂ)).re * 10^42 -
      (table.getD n 0 : ℝ)| ≤ 1

theorem sum_entries (l : List ℤ) :
    ∑ n ∈ Finset.range l.length, l.getD n 0 = l.sum := by
  rw [Finset.sum_range]
  have eq : (fun i : Fin l.length => l.getD i.val 0) = l.get := by
    funext i
    rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem i.isLt, List.get_eq_getElem]
    rfl
  change ∑ i : Fin l.length, (fun i : Fin l.length => l.getD i.val 0) i = l.sum
  rw [eq, ← List.sum_ofFn, List.ofFn_get]

theorem aggregate_terms {f : ℕ → ℂ} {l : List ℤ} {s : ℤ}
    (cert : l.length = 8000 ∧ l.sum = s)
    (h : ∀ n : ℕ, n < 8000 → |(f n).re * 10^42 - (l.getD n 0 : ℝ)| ≤ 1) :
    |(∑ n ∈ Finset.range 8000, f n).re * 10^42 - (s : ℝ)| ≤ 8000 := by
  have tot := sum_entries l
  rw [cert.1, cert.2] at tot
  rw [Complex.re_sum, ← tot, Int.cast_sum, Finset.sum_mul, ← Finset.sum_sub_distrib]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  calc
    _ ≤ ∑ _n ∈ Finset.range 8000, (1:ℝ) :=
      Finset.sum_le_sum fun n hn => h n (Finset.mem_range.mp hn)
    _ = 8000 := by simp

private theorem scale_down {s x a b : ℝ} (ht : |b-a| ≤ 38/10^38) (margin : |s - 10^6*x| ≤ 500000)
    (ag : |a * 10^42 - s| ≤ 8000) : |b * 10^36 - x| ≤ 9/10 := by
  rw [abs_le] at ht margin ag ⊢
  constructor <;> linarith

private theorem box_generic {f : ℕ → ℂ} {x y : ℝ} {l : List ℤ} {s : ℤ}
    (cert : l.length = 8000 ∧ l.sum = s)
    (margin : |(s:ℝ) - 10^6*x| ≤ 500000)
    (trim : |y - (∑ n ∈ Finset.range 8000, f n).re| ≤ 38/10^38)
    (h : ∀ n : ℕ, n < 8000 → |(f n).re * 10^42 - (l.getD n 0 : ℝ)| ≤ 1) :
    |y * 10^36 - x| ≤ 9/10 :=
  scale_down trim margin (aggregate_terms cert h)

set_option maxRecDepth 50000 in
theorem box_of_terms {k x : ℝ} {l : List ℤ} {s : ℤ}
    (cert : l.length = 8000 ∧ l.sum = s)
    (hk : |k| ≤ 3)
    (margin : |(s:ℝ) - 10^6*x| ≤ 500000)
    (h : EnclosesTerms k l) :
    |finiteReading k * 10^36 - x| ≤ 9/10 := by
  have ht := trim_reading hk
  unfold shortReading at ht
  unfold EnclosesTerms at h
  exact box_generic (f := fun n => summand E4 1 n (↑(k*(1/10^7) : ℝ) : ℂ)) cert margin ht h

theorem first_box (h : EnclosesTerms 1 centers1) :
    |finiteReading 1 * 10^36 - 68923278231| ≤ 9/10 :=
  box_of_terms centers1_ok (by norm_num) (by norm_num) h

theorem second_box (h : EnclosesTerms 2 centers2) :
    |finiteReading 2 * 10^36 - 1102772451695| ≤ 9/10 :=
  box_of_terms centers2_ok (by norm_num) (by norm_num) h

theorem third_box (h : EnclosesTerms 3 centers3) :
    |finiteReading 3 * 10^36 - 5582785536708| ≤ 9/10 :=
  box_of_terms centers3_ok (by norm_num) (by norm_num) h

theorem fourth_from_terms (hx : EnclosesTerms 1 centers1)
    (hy : EnclosesTerms 2 centers2) (hz : EnclosesTerms 3 centers3) :
    6892327818/10^7 < coeffRe (series E4 1) 4 ∧
    coeffRe (series E4 1) 4 < 6892327828/10^7 :=
  fourth_from_finite_sums (first_box hx) (second_box hy) (third_box hz)

/-- The remaining checks involve finite power expressions only. -/
def EndpointChecks (k : ℝ) (l : List ℤ) : Prop :=
  ∀ n : ℕ, n < 8000 →
    |(approxTerm n (↑(k*(1/10^7) : ℝ) : ℂ)).re * 10^42 -
      (l.getD n 0 : ℝ)| ≤ 51/100

private theorem round_transfer {x y : ℂ} {m : ℝ} (he : ‖x-y‖ ≤ 1/10^45)
    (hy : |y.re * 10^42 - m| ≤ 51/100) : |x.re * 10^42 - m| ≤ 1 := by
  have h := (Complex.abs_re_le_norm _).trans he
  rw [Complex.sub_re, abs_le] at h
  rw [abs_le] at hy ⊢
  constructor <;> linarith

theorem terms_of_endpoints {k : ℝ} {l : List ℤ} (hk : |k| ≤ 3)
    (h : EndpointChecks k l) : EnclosesTerms k l := by
  have hz : ‖(↑(k*(1/10^7) : ℝ) : ℂ)‖ < 1 := by
    rw [Complex.norm_real, Real.norm_eq_abs, abs_mul,
      abs_of_pos (by norm_num : (0:ℝ) < 1/10^7)]
    linarith
  exact fun n hn => round_transfer (term_error hn hz) (h n hn)

theorem boxes_from_endpoints (h1 : EndpointChecks 1 centers1)
    (h2 : EndpointChecks 2 centers2) (h3 : EndpointChecks 3 centers3) :
    |finiteReading 1 * 10^36 - 68923278231| ≤ 9/10 ∧
    |finiteReading 2 * 10^36 - 1102772451695| ≤ 9/10 ∧
    |finiteReading 3 * 10^36 - 5582785536708| ≤ 9/10 :=
  ⟨first_box (terms_of_endpoints (by norm_num) h1),
    second_box (terms_of_endpoints (by norm_num) h2),
    third_box (terms_of_endpoints (by norm_num) h3)⟩

theorem fourth_from_endpoints (h1 : EndpointChecks 1 centers1)
    (h2 : EndpointChecks 2 centers2) (h3 : EndpointChecks 3 centers3) :
    6892327818/10^7 < coeffRe (series E4 1) 4 ∧
    coeffRe (series E4 1) 4 < 6892327828/10^7 := by
  obtain ⟨x,y,z⟩ := boxes_from_endpoints h1 h2 h3
  exact fourth_from_finite_sums x y z

end TwoScales

#print axioms TwoScales.centers1_ok
#print axioms TwoScales.centers2_ok
#print axioms TwoScales.centers3_ok
#print axioms TwoScales.tail8000
#print axioms TwoScales.trim_reading
#print axioms TwoScales.sum_entries
#print axioms TwoScales.aggregate_terms
#print axioms TwoScales.box_of_terms
#print axioms TwoScales.first_box
#print axioms TwoScales.second_box
#print axioms TwoScales.third_box
#print axioms TwoScales.fourth_from_terms
#print axioms TwoScales.exp_cut
#print axioms TwoScales.exp_far
#print axioms TwoScales.wave_tail
#print axioms TwoScales.truncated_error
#print axioms TwoScales.integral_poly
#print axioms TwoScales.endpoint_formula
#print axioms TwoScales.kernel_endpoint
#print axioms TwoScales.term_error
#print axioms TwoScales.terms_of_endpoints
#print axioms TwoScales.boxes_from_endpoints
#print axioms TwoScales.fourth_from_endpoints

