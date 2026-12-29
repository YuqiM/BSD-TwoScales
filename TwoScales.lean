import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! Two-scale order detection. All statements concern real functions or
two real observations. No assumption about elliptic curves is made. -/
open Filter Topology
namespace TwoScales

/-- The leading term F(h) ~ C h^r determines the limiting doubling ratio. -/
theorem doubling {F : ℝ → ℝ} {C : ℝ} (r : ℕ) (hc : C ≠ 0)
    (lead : Tendsto (fun h => F h / h ^ r) (𝓝[>] 0) (𝓝 C)) :
    Tendsto (fun h => F (2*h) / F h) (𝓝[>] 0) (𝓝 ((2:ℝ)^r)) := by
  have scale : Tendsto (fun h : ℝ => 2*h) (𝓝[>] 0) (𝓝[>] 0) := by
    apply tendsto_nhdsWithin_iff.mpr
    constructor
    · simpa using (tendsto_const_nhds (x := (2:ℝ))).mul
        (tendsto_nhdsWithin_of_tendsto_nhds (s := Set.Ioi 0)
          (tendsto_id (x := 𝓝 (0:ℝ))))
    · filter_upwards [self_mem_nhdsWithin] with h hh
      exact mul_pos (show (0:ℝ) < 2 by norm_num) (show 0 < h from hh)
  have lim := (tendsto_const_nhds (x := (2:ℝ)^r)).mul ((lead.comp scale).div lead hc)
  rw [div_self hc, mul_one] at lim
  apply lim.congr'
  filter_upwards [self_mem_nhdsWithin, lead.eventually_ne hc] with h hh hn
  change 0 < h at hh
  change F h / h ^ r ≠ 0 at hn
  have hf : F h ≠ 0 := fun he => hn (by rw [he, zero_div])
  change 2^r * ((F (2*h) / (2*h)^r) / (F h / h^r)) = _
  rw [mul_pow]
  field_simp

/-- A is the unknown leading magnitude at h. Both observations include
all errors, including the error from truncating the Taylor series. -/
def Fits (e x y : ℝ) (r : ℕ) : Prop :=
  ∃ A : ℝ, 0 < A ∧ (1-e)*A ≤ x ∧ x ≤ (1+e)*A ∧
    (1-e)*2^r*A ≤ y ∧ y ≤ (1+e)*2^r*A

private theorem separate {e x y : ℝ} {r s : ℕ} (he : 0 ≤ e) (hlt : e < 1)
    (gap : (1+e)^2 < 2*(1-e)^2) (hr : Fits e x y r) (hs : Fits e x y s)
    (lt : r < s) : False := by
  obtain ⟨A,ha,la,_,_,ua⟩ := hr
  obtain ⟨B,hb,_,ub,lb,_⟩ := hs
  have m : (1-e)*A ≤ (1+e)*B := la.trans ub
  have p : (2:ℝ)^r * 2 ≤ 2^s := by
    rw [← pow_succ]
    exact pow_le_pow_right₀ (by norm_num) lt
  have q : (1-e)*(2^r*2)*B ≤ (1+e)*2^r*A :=
    (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left p (by linarith)) hb.le).trans
      (lb.trans ua)
  have d := mul_le_mul_of_nonneg_left m (show 0 ≤ 2*(1-e)*2^r by
    have : 0 < 1-e := by linarith
    positivity)
  have f := mul_le_mul_of_nonneg_left q (show 0 ≤ 1+e by linarith)
  have g := mul_lt_mul_of_pos_right gap (show 0 < (2:ℝ)^r*A by positivity)
  linarith only [d,f,g]

noncomputable def threshold : ℝ := 3 - 2 * Real.sqrt 2

theorem unique {e x y : ℝ} {r s : ℕ} (he : 0 ≤ e) (ht : e < threshold)
    (hr : Fits e x y r) (hs : Fits e x y s) : r = s := by
  unfold threshold at ht
  have hsq := Real.sq_sqrt (show (0:ℝ) ≤ 2 by norm_num)
  have hpos := Real.sqrt_nonneg 2
  have hl : e < 1 := by nlinarith
  have gap : (1+e)^2 < 2*(1-e)^2 := by
    nlinarith [mul_pos (show 0 < 3-2*Real.sqrt 2-e by linarith)
      (show 0 < 3+2*Real.sqrt 2-e by linarith)]
  rcases lt_trichotomy r s with h|h|h
  · exact (separate he hl gap hr hs h).elim
  · exact h
  · exact (separate he hl gap hs hr h).elim

/-- At the threshold, the same two measurements can have orders 0 and 1. -/
theorem sharp : ∃ x y : ℝ, Fits threshold x y 0 ∧ Fits threshold x y 1 := by
  have sq := Real.sq_sqrt (show (0:ℝ) ≤ 2 by norm_num)
  have pos := Real.sqrt_nonneg 2
  have h : 0 < threshold := by unfold threshold; nlinarith
  have l : threshold < 1 := by unfold threshold; nlinarith
  have eq : (1+threshold)^2 = 2*(1-threshold)^2 := by unfold threshold; nlinarith
  refine ⟨(1-threshold)*(1+threshold), (1+threshold)^2, ?_, ?_⟩
  · refine ⟨1+threshold, by linarith, le_rfl, ?_, ?_, ?_⟩ <;> norm_num <;> nlinarith
  · refine ⟨1-threshold, by linarith, ?_, ?_, ?_, ?_⟩ <;> norm_num <;> nlinarith

/-- Extrapolation from two normalized samples cancels unknown linear drift.
The two inequalities are explicit remainder assumptions. -/
theorem coefficient {C D h M u v : ℝ}
    (hu : |u - (C + D*h)| ≤ M*h^2)
    (hv : |v - (C + D*(2*h))| ≤ M*(2*h)^2) :
    |(2*u - v) - C| ≤ 6*M*h^2 := by
  rw [abs_le] at hu hv ⊢
  constructor <;> linarith

/-- For a positive leading coefficient, the noiseless samples eventually
meet the relative error model for any positive tolerance. -/
theorem eventually_fits {F : ℝ → ℝ} {C e : ℝ} (r : ℕ) (hc : 0 < C) (he : 0 < e)
    (lead : Tendsto (fun h => F h / h ^ r) (𝓝[>] 0) (𝓝 C)) :
    ∀ᶠ h in 𝓝[>] (0:ℝ), Fits e (F h) (F (2*h)) r := by
  have scale : Tendsto (fun h : ℝ => 2*h) (𝓝[>] 0) (𝓝[>] 0) := by
    apply tendsto_nhdsWithin_iff.mpr
    constructor
    · simpa using (tendsto_const_nhds (x := (2:ℝ))).mul
        (tendsto_nhdsWithin_of_tendsto_nhds (s := Set.Ioi 0)
          (tendsto_id (x := 𝓝 (0:ℝ))))
    · filter_upwards [self_mem_nhdsWithin] with h hh
      exact mul_pos (show (0:ℝ) < 2 by norm_num) (show 0 < h from hh)
  have window : ∀ᶠ h in 𝓝[>] (0:ℝ),
      (1-e)*C < F h / h^r ∧ F h / h^r < (1+e)*C :=
    (lead.eventually (lt_mem_nhds (show (1-e)*C < C by nlinarith))).and
      (lead.eventually (gt_mem_nhds (show C < (1+e)*C by nlinarith)))
  filter_upwards [self_mem_nhdsWithin, window, scale.eventually window] with h hh u v
  change 0 < h at hh
  have p : 0 < h^r := pow_pos hh _
  have q : 0 < (2*h)^r := by positivity
  refine ⟨C*h^r, by positivity, ?_, ?_, ?_, ?_⟩
  · rw [← mul_assoc]; exact ((lt_div_iff₀ p).mp u.1).le
  · rw [← mul_assoc]; exact ((div_lt_iff₀ p).mp u.2).le
  · have lo := (lt_div_iff₀ q).mp v.1
    rw [mul_pow] at lo
    linarith only [lo]
  · have hi := (div_lt_iff₀ q).mp v.2
    rw [mul_pow] at hi
    linarith only [hi]

/-- For all sufficiently small h, exactly one order fits, and it is r. -/
theorem eventual_identification {F : ℝ → ℝ} {C e : ℝ} (r : ℕ)
    (hc : 0 < C) (he : 0 < e) (ht : e < threshold)
    (lead : Tendsto (fun h => F h / h ^ r) (𝓝[>] 0) (𝓝 C)) :
    ∀ᶠ h in 𝓝[>] (0:ℝ), ∀ s : ℕ, Fits e (F h) (F (2*h)) s ↔ s = r := by
  filter_upwards [eventually_fits r hc he lead] with h fit
  intro s
  exact ⟨fun hs => unique he.le ht hs fit, fun eq => eq.symm ▸ fit⟩

/-- Zero and one remain indistinguishable for every larger tolerance. -/
theorem ambiguous {e : ℝ} (ht : threshold ≤ e) :
    ∃ x y : ℝ, Fits e x y 0 ∧ Fits e x y 1 := by
  obtain ⟨x,y,h,k⟩ := sharp
  have mono : ∀ r : ℕ, Fits threshold x y r → Fits e x y r := by
    rintro r ⟨A,ha,a,b,c,d⟩
    have hm := mul_le_mul_of_nonneg_right ht ha.le
    have hn := mul_le_mul_of_nonneg_right ht (show 0 ≤ (2:ℝ)^r*A by positivity)
    refine ⟨A,ha,?_,?_,?_,?_⟩ <;> linarith
  exact ⟨x,y,mono 0 h,mono 1 k⟩
/-- A finite-step criterion from certified normalized remainder bounds.
The same inequality also permits additive numerical error provided it is
included in M. -/
theorem finite_step_fits {C M h e x y : ℝ} (r : ℕ)
    (hc : 0 < C) (hh : 0 < h) (hm : 0 ≤ M)
    (budget : 2*M*h ≤ e*C)
    (hx : |x / h^r - C| ≤ M*h)
    (hy : |y / (2*h)^r - C| ≤ M*(2*h)) :
    Fits e x y r := by
  have p : 0 < h^r := pow_pos hh _
  have q : 0 < (2*h)^r := by positivity
  have small : M*h ≤ e*C := by nlinarith
  rw [abs_le] at hx hy
  have a : (1-e)*C ≤ x / h^r := by linarith
  have b : x / h^r ≤ (1+e)*C := by linarith
  have c : (1-e)*C ≤ y / (2*h)^r := by linarith
  have d : y / (2*h)^r ≤ (1+e)*C := by linarith
  refine ⟨C*h^r, by positivity, ?_, ?_, ?_, ?_⟩
  · rw [← mul_assoc]; exact (le_div_iff₀ p).mp a
  · rw [← mul_assoc]; exact (div_le_iff₀ p).mp b
  · have lo := (le_div_iff₀ q).mp c
    rw [mul_pow] at lo
    linarith only [lo]
  · have hi := (div_le_iff₀ q).mp d
    rw [mul_pow] at hi
    linarith only [hi]

/-- The certified bounds identify exactly one nonnegative integer order. -/
theorem finite_step_identification {C M h e x y : ℝ} (r : ℕ)
    (hc : 0 < C) (hh : 0 < h) (hm : 0 ≤ M)
    (he : 0 ≤ e) (ht : e < threshold)
    (budget : 2*M*h ≤ e*C)
    (hx : |x / h^r - C| ≤ M*h)
    (hy : |y / (2*h)^r - C| ≤ M*(2*h)) :
    ∀ s : ℕ, Fits e x y s ↔ s = r := by
  have fit := finite_step_fits r hc hh hm budget hx hy
  intro s
  exact ⟨fun hs => unique he ht hs fit, fun eq => eq.symm ▸ fit⟩

end TwoScales
#print axioms TwoScales.doubling
#print axioms TwoScales.unique
#print axioms TwoScales.sharp
#print axioms TwoScales.coefficient
#print axioms TwoScales.eventually_fits
#print axioms TwoScales.eventual_identification
#print axioms TwoScales.ambiguous

#print axioms TwoScales.finite_step_fits
#print axioms TwoScales.finite_step_identification
