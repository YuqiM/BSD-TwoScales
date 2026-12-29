import Mathlib.Algebra.Field.ZMod
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.Complex.TaylorSeries
import Mathlib.Analysis.Complex.Liouville
import Mathlib.Analysis.Complex.Schwarz
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! Two-scale order detection. The last section constructs explicit split series
from point counts. Identification with the Hasse–Weil L-functions is external. -/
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

theorem ratio_limit {k : ℝ} (hk : 1 < k) {F : ℝ → ℝ} {C : ℝ} (r : ℕ) (hc : C ≠ 0)
    (lead : Tendsto (fun h => F h / h ^ r) (𝓝[>] 0) (𝓝 C)) :
    Tendsto (fun h => F (k*h) / F h) (𝓝[>] 0) (𝓝 ((k:ℝ)^r)) := by
  have kp : 0 < k := by linarith
  have scale : Tendsto (fun h : ℝ => k*h) (𝓝[>] 0) (𝓝[>] 0) := by
    apply tendsto_nhdsWithin_iff.mpr
    constructor
    · simpa using (tendsto_const_nhds (x := (k:ℝ))).mul
        (tendsto_nhdsWithin_of_tendsto_nhds (s := Set.Ioi 0)
          (tendsto_id (x := 𝓝 (0:ℝ))))
    · filter_upwards [self_mem_nhdsWithin] with h hh
      exact mul_pos kp (show 0 < h from hh)
  have lim := (tendsto_const_nhds (x := (k:ℝ)^r)).mul ((lead.comp scale).div lead hc)
  rw [div_self hc, mul_one] at lim
  apply lim.congr'
  filter_upwards [self_mem_nhdsWithin, lead.eventually_ne hc] with h hh hn
  change 0 < h at hh
  change F h / h ^ r ≠ 0 at hn
  have hf : F h ≠ 0 := fun he => hn (by rw [he, zero_div])
  change k^r * ((F (k*h) / (k*h)^r) / (F h / h^r)) = _
  rw [mul_pow]
  field_simp

def FitsAt (k : ℝ) (e x y : ℝ) (r : ℕ) : Prop :=
  ∃ A : ℝ, 0 < A ∧ (1-e)*A ≤ x ∧ x ≤ (1+e)*A ∧
    (1-e)*k^r*A ≤ y ∧ y ≤ (1+e)*k^r*A

private theorem apart {k : ℝ} (hk : 1 < k) {e x y : ℝ} {r s : ℕ} (he : 0 ≤ e) (hlt : e < 1)
    (gap : (1+e)^2 < k*(1-e)^2) (hr : FitsAt k e x y r) (hs : FitsAt k e x y s)
    (lt : r < s) : False := by
  have kp : 0 < k := by linarith
  obtain ⟨A,ha,la,_,_,ua⟩ := hr
  obtain ⟨B,hb,_,ub,lb,_⟩ := hs
  have m : (1-e)*A ≤ (1+e)*B := la.trans ub
  have p : (k:ℝ)^r * k ≤ k^s := by
    rw [← pow_succ]
    exact pow_le_pow_right₀ (hk.le) lt
  have q : (1-e)*(k^r*k)*B ≤ (1+e)*k^r*A :=
    (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left p (by linarith)) hb.le).trans
      (lb.trans ua)
  have d := mul_le_mul_of_nonneg_left m (show 0 ≤ k*(1-e)*k^r by
    have : 0 < 1-e := by linarith
    positivity)
  have f := mul_le_mul_of_nonneg_left q (show 0 ≤ 1+e by linarith)
  have g := mul_lt_mul_of_pos_right gap (show 0 < (k:ℝ)^r*A by positivity)
  linarith only [d,f,g]

noncomputable def tolerance (k : ℝ) := (Real.sqrt k - 1)/(Real.sqrt k + 1)

private theorem boundary {k : ℝ} (hk : 1 < k) :
    0 < tolerance k ∧ tolerance k < 1 ∧
    1 + tolerance k = Real.sqrt k * (1 - tolerance k) := by
  have hs : 1 < Real.sqrt k := by
    nlinarith [Real.sq_sqrt (show 0 ≤ k by linarith), Real.sqrt_nonneg k]
  have hp : 0 < Real.sqrt k + 1 := by linarith
  unfold tolerance
  refine ⟨div_pos (by linarith) hp, (div_lt_iff₀ hp).mpr (by linarith), ?_⟩
  field_simp
  ring

theorem unique_at {k e x y : ℝ} {r s : ℕ} (hk : 1 < k)
    (he : 0 ≤ e) (ht : e < tolerance k)
    (hr : FitsAt k e x y r) (hs : FitsAt k e x y s) : r = s := by
  obtain ⟨_,hl,eq⟩ := boundary hk
  have h := ht.trans hl
  have gap : (1+e)^2 < k*(1-e)^2 := by
    have hp : 1+e < Real.sqrt k * (1-e) := by
      nlinarith [Real.sqrt_nonneg k]
    have q := pow_lt_pow_left₀ hp (show 0 ≤ 1+e by linarith) (show 2 ≠ 0 by decide)
    rwa [mul_pow, Real.sq_sqrt (by linarith)] at q
  rcases lt_trichotomy r s with l|l|l
  · exact (apart hk he h gap hr hs l).elim
  · exact l
  · exact (apart hk he h gap hs hr l).elim

theorem sharp_at {k : ℝ} (hk : 1 < k) :
    ∃ x y : ℝ, FitsAt k (tolerance k) x y 0 ∧ FitsAt k (tolerance k) x y 1 := by
  obtain ⟨h,l,eq⟩ := boundary hk
  let t := tolerance k
  have bal : (1+t)^2 = k*(1-t)^2 := by
    calc
      _ = (Real.sqrt k * (1-t))^2 := congrArg (fun z : ℝ => z^2) eq
      _ = _ := by rw [mul_pow, Real.sq_sqrt (by linarith)]
  change 0 < t at h
  change t < 1 at l
  refine ⟨(1-t)*(1+t),(1+t)^2,?_,?_⟩
  · change FitsAt k t _ _ _
    refine ⟨1+t, by linarith, le_rfl, ?_, ?_, ?_⟩ <;> norm_num <;> nlinarith
  · change FitsAt k t _ _ _
    refine ⟨1-t, by linarith, ?_, ?_, ?_, ?_⟩ <;> norm_num
    · nlinarith
    · nlinarith
    · linarith only [bal]
    · nlinarith [mul_nonneg (show 0 ≤ k*t by positivity) (show 0 ≤ 1-t by linarith)]

/-- Each measurement differs from the underlying sample by at most σ. -/
theorem noise_fit {k C M h σ e x y u v : ℝ} (r : ℕ)
    (hk : 1 < k) (hc : 0 < C) (hh : 0 < h) (hm : 0 ≤ M) (hn : 0 ≤ σ)
    (budget : M*k*h + σ/h^r ≤ e*C)
    (hu : |u-C*h^r| ≤ M*h*h^r) (hv : |v-C*(k*h)^r| ≤ M*(k*h)*(k*h)^r)
    (hx : |x-u| ≤ σ) (hy : |y-v| ≤ σ) : FitsAt k e x y r := by
  have kp : 0 < k := by linarith
  have hkh : h ≤ k*h := by nlinarith
  have aux : ∀ t z w : ℝ, h ≤ t → t ≤ k*h →
      |w-C*t^r| ≤ M*t*t^r → |z-w| ≤ σ → |z-C*t^r| ≤ e*C*t^r := by
    intro t z w lo hi hw hz
    have tp := hh.trans_le lo
    have bd : M*t + σ/t^r ≤ e*C := by
      have div := div_le_div_of_nonneg_left hn (pow_pos hh r) (pow_le_pow_left₀ hh.le lo r)
      nlinarith [mul_le_mul_of_nonneg_left hi hm]
    have d := (div_le_iff₀ (pow_pos tp r)).mp (show σ/t^r ≤ e*C-M*t by linarith)
    rw [abs_le] at hw hz ⊢
    constructor <;> linarith
  have a := abs_le.mp (aux h x u le_rfl hkh hu hx)
  have b := abs_le.mp (aux (k*h) y v hkh le_rfl hv hy)
  rw [mul_pow] at b
  refine ⟨C*h^r, by positivity, ?_, ?_, ?_, ?_⟩ <;> linarith only [a.1,a.2,b.1,b.2]

noncomputable def stepSize (B σ : ℝ) (r : ℕ) : ℝ :=
  ((r:ℝ)*σ/B) ^ (↑(r+1 : ℕ) : ℝ)⁻¹

/-- B = M*k. Dividing the objective by positive C preserves this minimum. -/
theorem optimal_step {B σ h : ℝ} {r : ℕ} (hb : 0 < B) (hn : 0 < σ)
    (hr : 0 < r) (hh : 0 < h) :
    0 < stepSize B σ r ∧
    B * stepSize B σ r + σ / stepSize B σ r ^ r ≤ B*h + σ/h^r := by
  let t := stepSize B σ r
  have tp : 0 < t := by unfold t stepSize; positivity
  have eq : B*t^(r+1) = (r:ℝ)*σ := by
    unfold t stepSize
    rw [Real.rpow_inv_natCast_pow (by positivity) (by omega)]
    field_simp
  have p := one_add_mul_le_pow (show -2 ≤ t/h-1 by
    linarith [div_pos tp hh]) r
  rw [show 1+(t/h-1) = t/h by ring, div_pow] at p
  have q : 2-h/t ≤ t/h := by
    field_simp
    nlinarith [sq_nonneg (t-h)]
  have u : 1+(r:ℝ)*(1-h/t) ≤ t^r/h^r := by
    nlinarith [mul_le_mul_of_nonneg_left q (Nat.cast_nonneg (α := ℝ) r)]
  have z := mul_le_mul_of_nonneg_left u (show 0 ≤ σ/t^r by positivity)
  have bal : B = (r:ℝ)*σ / t^(r+1) := (eq_div_iff (by positivity)).mpr eq
  refine ⟨tp, ?_⟩
  change B*t + σ/t^r ≤ _
  rw [bal, pow_succ]
  field_simp at z ⊢
  linarith only [z]

theorem robust_order {k C M h σ e x y u v : ℝ} (r : ℕ)
    (hk : 1 < k) (hc : 0 < C) (hh : 0 < h) (hm : 0 ≤ M) (hn : 0 ≤ σ)
    (he : 0 ≤ e) (ht : e < tolerance k)
    (budget : M*k*h + σ/h^r ≤ e*C)
    (hu : |u-C*h^r| ≤ M*h*h^r) (hv : |v-C*(k*h)^r| ≤ M*(k*h)*(k*h)^r)
    (hx : |x-u| ≤ σ) (hy : |y-v| ≤ σ) :
    ∀ s : ℕ, FitsAt k e x y s ↔ s = r := by
  have fit := noise_fit r hk hc hh hm hn budget hu hv hx hy
  intro s
  exact ⟨fun hs => unique_at hk he ht hs fit, fun eq => eq.symm ▸ fit⟩

/-- Turn an absolute discrepancy bound into a fractional one, using only
the observed value in the budget test. -/
theorem observed_budget {x a d e : ℝ} (he : 0 ≤ e)
    (h : |x-a| ≤ d) (budget : (1+e)*d ≤ e*x) :
    (1-e)*a ≤ x ∧ x ≤ (1+e)*a := by
  rw [abs_le] at h
  have u := mul_le_mul_of_nonneg_left h.2 he
  constructor <;> linarith

/-- The two ideal readings need a common power law, but the error
tests do not involve its order or its coefficient. -/
theorem observed_identification {k e x y a d f : ℝ} {r : ℕ}
    (hk : 1 < k) (he : 0 ≤ e) (ht : e < tolerance k) (ha : 0 < a)
    (hx : |x-a| ≤ d) (hy : |y-k^r*a| ≤ f)
    (bx : (1+e)*d ≤ e*x) (byy : (1+e)*f ≤ e*y) :
    ∀ s : ℕ, FitsAt k e x y s ↔ s = r := by
  obtain ⟨u,v⟩ := observed_budget he hx bx
  obtain ⟨p,q⟩ := observed_budget he hy byy
  have fit : FitsAt k e x y r := ⟨a,ha,u,v,by rwa [mul_assoc],by rwa [mul_assoc]⟩
  intro s
  exact ⟨fun hs => unique_at hk he ht hs fit, fun h => h.symm ▸ fit⟩

/-- Pairwise consistency of closed amplitude intervals is sufficient
for one common amplitude, even for an arbitrary nonempty index type. -/
theorem common_amplitude {ι : Type} [Nonempty ι] (lo hi : ι → ℝ) :
    (∃ a, ∀ i, lo i ≤ a ∧ a ≤ hi i) ↔ ∀ i j, lo i ≤ hi j := by
  constructor
  · rintro ⟨a,h⟩ i j
    exact (h i).1.trans (h j).2
  · intro h
    obtain ⟨j⟩ := ‹Nonempty ι›
    have hb : BddAbove (Set.range lo) := ⟨hi j, by rintro _ ⟨i,rfl⟩; exact h i j⟩
    exact ⟨sSup (Set.range lo), fun i => ⟨le_csSup hb (Set.mem_range_self i),
      csSup_le (Set.range_nonempty lo) (by rintro _ ⟨l,rfl⟩; exact h l i)⟩⟩

/-- Model-free exclusion conditional on a holomorphic disk bound.
If f is too large at one point it cannot vanish to order ≥ n+1. -/
theorem exclude_higher {f : ℂ → ℂ} {c z : ℂ} {R B : ℝ} {n : ℕ}
    (hd : DifferentiableOn ℂ f (Metric.ball c R))
    (bound : Set.MapsTo f (Metric.ball c R) (Metric.closedBall 0 B))
    (hz : z ∈ Metric.ball c R) (large : B * (‖z-c‖/R)^(n+1) < ‖f z‖) :
    ¬ (f c = 0 ∧ (f · - f c) =o[𝓝 c] (fun w ↦ ‖w-c‖^n)) := by
  rintro ⟨zero,small⟩
  have b := Complex.dist_le_mul_div_pow_of_mapsTo_ball_of_isLittleO hd (by rw [zero]; exact bound) small hz
  rw [zero, dist_zero_right, dist_eq_norm_sub] at b
  exact large.not_ge b

/-- At fixed h put a=M*h/C, t=√k. The slack is
(t-1)/(t+1)-a*t² minus a constant independent of t. -/
theorem best_spacing {a t u : ℝ} (ht : 1 < t) (hu : 1 < u)
    (stationary : a*t*(t+1)^2 = 1) :
    (u-1)/(u+1)-a*u^2 ≤ (t-1)/(t+1)-a*t^2 := by
  have tp : 0 < t := by linarith
  have up : 0 < u := by linarith
  have eq : a = 1/(t*(t+1)^2) := (eq_div_iff (by positivity)).mpr (by linarith)
  rw [eq]
  field_simp
  nlinarith only [mul_nonneg (sq_nonneg (u-t)) (show 0 ≤ u+2*t+1 by linarith)]

/-- Portable interval division check. A ratio lies inside [l,u]
whenever its numerator and positive denominator pass two cross-products. -/
theorem ratio_enclosure {x y xl xu yl yu l u : ℝ} (hx : 0 < xl)
    (xx : xl ≤ x ∧ x ≤ xu) (yy : yl ≤ y ∧ y ≤ yu) (hl : 0 ≤ l) (hu : 0 ≤ u)
    (low : l*xu ≤ yl) (high : yu ≤ u*xl) : l ≤ y/x ∧ y/x ≤ u := by
  have hp := hx.trans_le xx.1
  exact ⟨(le_div_iff₀ hp).mpr ((mul_le_mul_of_nonneg_left xx.2 hl).trans (low.trans yy.1)),
    (div_le_iff₀ hp).mpr (yy.2.trans (high.trans (mul_le_mul_of_nonneg_left xx.1 hu)))⟩


/-- Upper bound for both Mellin sums, given the elementary scalar
kernel bound and a coefficient estimate. -/
theorem term_majorant {a q : ℝ} {n : ℕ} {b u v : ℂ} (ha : 0 < a)
    (hn : 0 < n) (hb : ‖b‖ ≤ (n:ℝ)^2)
    (hu : ‖u‖ ≤ q^n * (1/(a*n)+1/(a*n)^2))
    (hv : ‖v‖ ≤ q^n * (1/(a*n)+1/(a*n)^2)) :
    ‖b*(u+v)‖ ≤ 2*q^n*((n:ℝ)/a + 1/a^2) := by
  have np : 0 < (n:ℝ) := by positivity
  rw [norm_mul]
  calc
    _ ≤ (n:ℝ)^2 * (q^n * (1/(a*n)+1/(a*n)^2) + q^n * (1/(a*n)+1/(a*n)^2)) :=
      mul_le_mul hb ((norm_add_le u v).trans (add_le_add hu hv)) (norm_nonneg _) (by positivity)
    _ = _ := by field_simp; ring

/-- At q=1/(1+a), the geometric disk bound simplifies exactly. -/
theorem disk_constant {a : ℝ} (ha : 0 < a) :
    let q := 1/(1+a)
    2*(q/((1-q)^2*a)+q/((1-q)*a^2)) = 2*(2+a)/a^3 := by
  dsimp
  rw [show 1-1/(1+a) = a/(1+a) by field_simp; ring]
  field_simp
  ring

/-- Two-scale intervals for consecutive parity-compatible coefficients
after factoring out the lowest permitted power of the argument. -/
theorem parity_intervals {A D h u v p q : ℝ} (hh : 0 < h)
    (hu : |u-(A+D*h^2)| ≤ p) (hv : |v-(A+D*(2*h)^2)| ≤ q) :
    |(4*u-v)/3-A| ≤ (4*p+q)/3 ∧
    |(v-u)/(3*h^2)-D| ≤ (p+q)/(3*h^2) := by
  rw [abs_le] at hu hv
  constructor
  · rw [abs_le]
    constructor <;> linarith
  · rw [abs_le]
    constructor <;> field_simp <;> linarith

/-- A nonzero rescaled higher coefficient is compatible with a tiny,
nonzero lower coefficient, even with the required parity. -/
theorem tiny_term {h δ : ℝ} (hh : 0 < h) (hd : 0 < δ) (d : ℕ) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ t : ℝ, 0 < t → t ≤ 2*h →
    |(ε*t^d+t^(d+2))-t^(d+2)| ≤ δ := by
  refine ⟨δ/(2*h)^d, by positivity, ?_⟩
  intro t ht hle
  rw [add_sub_cancel_right, abs_of_pos (by positivity)]
  exact (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ ht.le hle d)
    (show 0 ≤ δ/(2*h)^d by positivity)).trans_eq (div_mul_cancel₀ _ (by positivity))

theorem rank_sandwich {algebraic analytic lower : ℕ}
    (points : lower ≤ algebraic) (external_bound : algebraic ≤ analytic)
    (parity : analytic % 2 = lower % 2) (upper : analytic < lower + 2) :
    algebraic = lower ∧ analytic = lower := by omega

/-- Cancel the unknown constant and quadratic terms simultaneously. -/
theorem fourth_interval {C A D h x y z p q r : ℝ} (hh : 0 < h)
    (hx : |x-(C+A*h^2+D*h^4)| ≤ p)
    (hy : |y-(C+A*(2*h)^2+D*(2*h)^4)| ≤ q)
    (hz : |z-(C+A*(3*h)^2+D*(3*h)^4)| ≤ r) :
    |(5*x-8*y+3*z)/(120*h^4)-D| ≤ (5*p+8*q+3*r)/(120*h^4) := by
  rw [abs_le] at hx hy hz ⊢
  constructor <;> field_simp <;> linarith

open Filter Topology
noncomputable def coeffRe (F : ℂ → ℂ) (k : ℕ) : ℝ :=
  (iteratedDeriv k F 0).re / (k.factorial : ℝ)

theorem cauchy_coeff {F : ℂ → ℂ} {B : ℝ}
    (hf : DiffContOnCl ℂ F (Metric.ball 0 1))
    (hb : ∀ z ∈ Metric.sphere (0 : ℂ) 1, ‖F z‖ ≤ B) (k : ℕ) :
    |coeffRe F k| ≤ B := by
  have h := Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le k
    (by norm_num : (0:ℝ) < 1) hf hb
  have hp : (0 : ℝ) < k.factorial := by exact_mod_cast Nat.factorial_pos k
  rw [coeffRe, abs_div, abs_of_pos hp, div_le_iff₀ hp, mul_comm B]
  simpa using (Complex.abs_re_le_norm _).trans h

theorem cauchy_tail {F : ℂ → ℂ} {B t S : ℝ}
    (hf : DiffContOnCl ℂ F (Metric.ball 0 1))
    (hb : ∀ z ∈ Metric.sphere (0 : ℂ) 1, ‖F z‖ ≤ B)
    (ht : 0 ≤ t) (hlt : t < 1) (d m : ℕ)
    (hs : HasSum (fun n : ℕ => coeffRe F (d+2*n) * (t^2)^n) S) :
    |S - ∑ n ∈ Finset.range m, coeffRe F (d+2*n) * (t^2)^n| ≤
      B * (t^2)^m / (1-t^2) := by
  have hg := (hasSum_geometric_of_lt_one (sq_nonneg t)
    (by nlinarith : t^2 < 1)).mul_left (B * (t^2)^m)
  rw [div_eq_mul_inv, ← Real.norm_eq_abs]
  apply ((hasSum_nat_add_iff' m).mpr hs).norm_le_of_bounded hg
  intro n
  simp only [Real.norm_eq_abs, abs_mul, abs_of_nonneg (show 0 ≤ (t^2)^(n+m) by positivity)]
  exact (mul_le_mul_of_nonneg_right (cauchy_coeff hf hb _) (by positivity :
    0 ≤ (t^2)^(n+m))).trans_eq (by rw [pow_add]; ring)

theorem cauchy_two {F : ℂ → ℂ} {B h u v : ℝ}
    (hf : DiffContOnCl ℂ F (Metric.ball 0 1))
    (hb : ∀ z ∈ Metric.sphere (0 : ℂ) 1, ‖F z‖ ≤ B)
    (hh : 0 < h) (hlt : 2*h < 1) (d : ℕ)
    (hu : HasSum (fun n : ℕ => coeffRe F (d+2*n) * (h^2)^n) u)
    (hv : HasSum (fun n : ℕ => coeffRe F (d+2*n) * ((2*h)^2)^n) v) :
    let p := B*h^4/(1-h^2)
    let q := B*(2*h)^4/(1-(2*h)^2)
    |(4*u-v)/3-coeffRe F d| ≤ (4*p+q)/3 ∧
    |(v-u)/(3*h^2)-coeffRe F (d+2)| ≤ (p+q)/(3*h^2) := by
  dsimp only
  apply parity_intervals hh
  · simpa [Finset.sum_range_succ, ← pow_mul] using
      cauchy_tail hf hb hh.le (by linarith) d 2 hu
  · simpa [Finset.sum_range_succ, ← pow_mul] using
      cauchy_tail hf hb (by linarith : 0 ≤ 2*h) hlt d 2 hv

theorem cauchy_even {F : ℂ → ℂ} {B t x : ℝ}
    (hf : DiffContOnCl ℂ F (Metric.ball 0 1))
    (hb : ∀ z ∈ Metric.sphere (0 : ℂ) 1, ‖F z‖ ≤ B)
    (ht : 0 ≤ t) (hlt : t < 1)
    (hx : HasSum (fun n : ℕ => coeffRe F (0+2*n) * (t^2)^n) x) :
    |x-(coeffRe F 0+coeffRe F 2*t^2+coeffRe F 4*t^4)| ≤ B*t^6/(1-t^2) := by
  simpa [Finset.sum_range_succ, ← pow_mul] using cauchy_tail hf hb ht hlt 0 3 hx

/-- A bounded fourth-order quotient forces the quadratic coefficient to vanish. -/
theorem bounded_fourth_zero {G : ℝ → ℝ} {A M : ℝ}
    (ha : Tendsto (fun t => G t / t^2) (𝓝[>] 0) (𝓝 A))
    (hb : ∀ᶠ t in 𝓝[>] (0:ℝ), |G t / t^4| ≤ M) : A = 0 := by
  have lim : Tendsto (fun t : ℝ => M*t^2) (𝓝[>] 0) (𝓝 0) := by
    simpa using (tendsto_const_nhds (x := M)).mul
      ((tendsto_nhdsWithin_of_tendsto_nhds (s := Set.Ioi 0)
        (tendsto_id (x := 𝓝 (0:ℝ)))).pow 2)
  apply abs_nonpos_iff.mp
  apply le_of_tendsto_of_tendsto ha.abs lim
  filter_upwards [hb, self_mem_nhdsWithin] with t h ht
  have hp : 0 < t := ht
  change |G t / t^2| ≤ M*t^2
  rw [show G t / t^2 = G t / t^4 * t^2 by field_simp, abs_mul, abs_of_pos (sq_pos_of_pos hp)]
  exact mul_le_mul_of_nonneg_right h (sq_nonneg t)

/-- Exact agreement at three scales still permits a different quadratic term. -/
theorem three_sample_alias {h : ℝ} (hh : 0 < h) :
    let P := fun t : ℝ => (t^2-h^2)*(t^2-(2*h)^2)*(t^2-(3*h)^2)
    P h = 0 ∧ P (2*h) = 0 ∧ P (3*h) = 0 ∧ P 0 ≠ 0 := by
  dsimp only
  simp [hh.ne']

theorem real_taylor {F : ℂ → ℂ} {t : ℝ}
    (hf : DiffContOnCl ℂ F (Metric.ball 0 1)) (ht : |t| < 1) :
    HasSum (fun n => coeffRe F n * t^n) (F t).re := by
  have hz : (t : ℂ) ∈ Metric.ball (0 : ℂ) 1 := by simpa using ht
  have H := Complex.hasSum_re (Complex.hasSum_taylorSeries_on_ball hf.differentiableOn hz)
  convert H using 1
  funext n
  simp only [coeffRe, smul_eq_mul, sub_zero, ← Complex.ofReal_natCast,
    ← Complex.ofReal_inv, ← Complex.ofReal_pow, Complex.re_ofReal_mul]
  ring

theorem even_series {F : ℂ → ℂ} {t : ℝ}
    (hf : DiffContOnCl ℂ F (Metric.ball 0 1)) (ht : |t| < 1)
    (he : F (-(t : ℂ)) = F t) :
    HasSum (fun n : ℕ => coeffRe F (0+2*n) * (t^2)^n) (F t).re := by
  have hm := real_taylor hf (show |-t| < 1 by rwa [abs_neg])
  rw [Complex.ofReal_neg, he] at hm
  have H := ((real_taylor hf ht).add hm).div_const 2
  rw [show ((F t).re + (F t).re)/2 = (F t).re by ring] at H
  have inj : Function.Injective (fun n : ℕ => 2*n) := by intro i j h; dsimp at h; omega
  have sub := (inj.hasSum_iff (f := fun n => (coeffRe F n * t^n +
    coeffRe F n * (-t)^n)/2) (by
      intro n hn
      rcases Nat.even_or_odd n with ⟨k,hk⟩ | ho
      · exact (hn ⟨k, by dsimp; omega⟩).elim
      · rw [ho.neg_pow]; ring)).mpr H
  convert sub using 1
  funext n
  simp only [Function.comp_apply, zero_add, pow_mul, neg_sq]
  ring

theorem even_normalized {F : ℂ → ℂ} {t : ℝ}
    (hf : DiffContOnCl ℂ F (Metric.ball 0 1)) (ht : |t| < 1) (hp : 0 < t)
    (he : F (-(t : ℂ)) = F t) (hc : F 0 = 0) :
    HasSum (fun n : ℕ => coeffRe F (2+2*n) * (t^2)^n) ((F t).re / t^2) := by
  have H := ((hasSum_nat_add_iff' 1).mpr (even_series hf ht he)).div_const (t^2)
  have h0 : coeffRe F 0 = 0 := by simp [coeffRe, hc]
  simp only [Finset.sum_range_one, mul_zero, zero_add, h0, zero_mul, sub_zero] at H
  convert H using 1
  funext n
  rw [show 2*(n+1) = 2+2*n by omega, pow_succ (t^2) n]
  field_simp

theorem odd_normalized {F : ℂ → ℂ} {t : ℝ}
    (hf : DiffContOnCl ℂ F (Metric.ball 0 1)) (ht : |t| < 1) (hp : 0 < t)
    (he : F (-(t : ℂ)) = -F t) :
    HasSum (fun n : ℕ => coeffRe F (1+2*n) * (t^2)^n) ((F t).re / t) := by
  have hm := real_taylor hf (show |-t| < 1 by rwa [abs_neg])
  rw [Complex.ofReal_neg, he, Complex.neg_re] at hm
  have H := ((real_taylor hf ht).sub hm).div_const (2*t)
  rw [show ((F t).re - -(F t).re)/(2*t) = (F t).re/t by ring] at H
  have inj : Function.Injective (fun n : ℕ => 1+2*n) := by intro i j h; dsimp at h; omega
  have sub := (inj.hasSum_iff (f := fun n => (coeffRe F n * t^n -
    coeffRe F n * (-t)^n)/(2*t)) (by
      intro n hn
      rcases Nat.even_or_odd n with ev | ⟨k,hk⟩
      · rw [ev.neg_pow]; ring
      · exact (hn ⟨k, by dsimp; omega⟩).elim)).mpr H
  convert sub using 1
  funext n
  simp only [Function.comp_apply, pow_add, pow_one, pow_mul, neg_sq]
  field_simp
  ring

theorem analytic_fourth {F : ℂ → ℂ} {B h : ℝ}
    (hf : DiffContOnCl ℂ F (Metric.ball 0 1))
    (hb : ∀ z ∈ Metric.sphere (0 : ℂ) 1, ‖F z‖ ≤ B)
    (he : ∀ z, F (-z) = F z) (hh : 0 < h) (hlt : 3*h < 1) :
    let R := fun t : ℝ => B*t^6/(1-t^2)
    let g := fun t : ℝ => (F t).re
    |(5*g h-8*g (2*h)+3*g (3*h))/(120*h^4)-coeffRe F 4| ≤
      (5*R h+8*R (2*h)+3*R (3*h))/(120*h^4) := by
  have aux (t : ℝ) (ht : 0 ≤ t) (hs : t < 1) :=
    cauchy_even hf hb ht hs (even_series hf (by rwa [abs_of_nonneg ht]) (he t))
  exact fourth_interval hh (aux h hh.le (by linarith))
    (aux (2*h) (by linarith) (by linarith)) (aux (3*h) (by linarith) hlt)


theorem sum_majorant {a : ℝ} (ha : 0 < a) :
    let q := 1/(1+a)
    HasSum (fun n : ℕ => 2*q^(n+1)*(((n:ℝ)+1)/a+1/a^2)) (2*(2+a)/a^3) := by
  let q := 1/(1+a)
  have hq : 0 < q := by unfold q; positivity
  have hl : q < 1 := by unfold q; rw [div_lt_one (by positivity)]; linarith
  have H : HasSum (fun n : ℕ => ((n:ℝ)+1)*q^n) (1/(1-q)^2) := by
    simpa using hasSum_choose_mul_geometric_of_norm_lt_one 1
      (show ‖q‖ < 1 by rwa [Real.norm_eq_abs, abs_of_pos hq])
  have K := (H.mul_left (2*q/a)).add
    ((hasSum_geometric_of_lt_one hq.le hl).mul_left (2*q/a^2))
  change HasSum (fun n : ℕ => 2*q^(n+1)*(((n:ℝ)+1)/a+1/a^2)) _
  convert K using 1
  · funext n
    rw [pow_succ]
    ring
  · rw [← disk_constant ha]
    change 2*(q/((1-q)^2*a)+q/((1-q)*a^2)) = _
    have hq1 : 0 < 1-q := by linarith
    field_simp

theorem mellin_bound {a : ℝ} (ha : 0 < a) {b u v : ℕ → ℂ} {S : ℂ}
    (hs : HasSum (fun n : ℕ => b (n+1)*(u (n+1)+v (n+1))) S)
    (hb : ∀ n : ℕ, 0 < n → ‖b n‖ ≤ (n:ℝ)^2)
    (hu : ∀ n : ℕ, 0 < n → ‖u n‖ ≤ (1/(1+a))^n * (1/(a*n)+1/(a*n)^2))
    (hv : ∀ n : ℕ, 0 < n → ‖v n‖ ≤ (1/(1+a))^n * (1/(a*n)+1/(a*n)^2)) :
    ‖S‖ ≤ 2*(2+a)/a^3 := by
  apply hs.norm_le_of_bounded (sum_majorant ha)
  intro n
  simpa using term_majorant ha (Nat.succ_pos n) (hb _ (Nat.succ_pos n))
    (hu _ (Nat.succ_pos n)) (hv _ (Nat.succ_pos n))

open MeasureTheory Set Real

theorem shifted_mass {r : ℝ} (hr : 0 < r) :
    (∫ x : ℝ in Ioi 0, (1+x)*Real.exp (-(r*x))) = 1/r + 1/r^2 ∧
    IntegrableOn (fun x : ℝ => (1+x)*Real.exp (-(r*x))) (Ioi 0) := by
  have h1 : (∫ x : ℝ in Ioi 0, Real.exp (-(r*x))) = 1/r := by
    simpa using Real.integral_rpow_mul_exp_neg_mul_Ioi (by norm_num : (0:ℝ)<1) hr
  have h2 : (∫ x : ℝ in Ioi 0, x*Real.exp (-(r*x))) = 1/r^2 := by
    simpa [show (2:ℝ)-1=1 by norm_num, Real.rpow_two] using
      Real.integral_rpow_mul_exp_neg_mul_Ioi (by norm_num : (0:ℝ)<2) hr
  have i1 : IntegrableOn (fun x : ℝ => Real.exp (-(r*x))) (Ioi 0) := by
    by_contra h
    exact (show 1/r ≠ 0 by positivity) (h1.symm.trans (integral_undef h))
  have i2 : IntegrableOn (fun x : ℝ => x*Real.exp (-(r*x))) (Ioi 0) := by
    by_contra h
    exact (show 1/r^2 ≠ 0 by positivity) (h2.symm.trans (integral_undef h))
  simp only [add_mul, one_mul]
  exact ⟨(integral_add i1 i2).trans (congrArg₂ (· + ·) h1 h2), i1.add i2⟩


noncomputable def kernel (c : ℝ) (n : ℕ) (z : ℂ) : ℂ :=
  ∫ x : ℝ in Ioi 0, ((↑(1+x) : ℂ)^z) * ↑(Real.exp (-(c*n*(1+x))))

theorem kernel_bound {c a : ℝ} {n : ℕ} {z : ℂ} (ha : 0 < a)
    (hac : a ≤ c) (hn : 0 < n) (hz : z.re ≤ 1) :
    ‖kernel c n z‖ ≤ (1/(1+a))^n * (1/(a*n)+1/(a*n)^2) := by
  have hr : 0 < a*n := by positivity
  have hm := shifted_mass hr
  have hq : Real.exp (-a) ≤ 1/(1+a) := by
    rw [Real.exp_neg, ← one_div]
    exact one_div_le_one_div_of_le (by positivity) (by linarith [Real.add_one_le_exp a])
  unfold kernel
  refine (norm_integral_le_of_norm_le (hm.2.const_mul ((1/(1+a))^n)) ?_).trans_eq ?_
  · filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    have hx' : 0 < x := hx
    rw [norm_mul, Complex.norm_cpow_eq_rpow_re_of_pos (by positivity),
      Complex.norm_real, Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
    change _ ≤ (1/(1+a))^n * ((1+x)*Real.exp (-(a*n*x)))
    rw [mul_left_comm]
    apply mul_le_mul _ _ (Real.exp_pos _).le (by positivity)
    · simpa using Real.rpow_le_rpow_of_exponent_le (by linarith : 1 ≤ 1+x) hz
    · calc
        _ ≤ Real.exp (↑n*(-a) + -(a*n*x)) := by
          apply Real.exp_le_exp.mpr
          nlinarith [mul_le_mul_of_nonneg_right hac (by positivity : 0 ≤ (n:ℝ)*(1+x))]
        _ ≤ _ := by
          rw [Real.exp_add, Real.exp_nat_mul]
          exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (Real.exp_pos _).le hq n)
            (Real.exp_pos _).le
  · rw [integral_const_mul, hm.1]

def SplitAt (N : ℝ) (w : ℂ) (b : ℕ → ℂ) (F : ℂ → ℂ) (z : ℂ) : Prop :=
  let c := 2*Real.pi/Real.sqrt N
  HasSum (fun n : ℕ => b (n+1)*(kernel c (n+1) z + w*kernel c (n+1) (-z))) (F z)

theorem conductor_disk {N M : ℝ} {w : ℂ} {b : ℕ → ℂ} {F : ℂ → ℂ}
    (hn : 0 < N) (hm : 0 < M) (hN : N ≤ M^2) (hw : ‖w‖ = 1)
    (hb : ∀ n : ℕ, 0 < n → ‖b n‖ ≤ (n:ℝ)^2)
    {z : ℂ} (hz : ‖z‖ ≤ 1) (hs : SplitAt N w b F z) :
    ‖F z‖ ≤ 2*(2+6/M)/(6/M)^3 := by
  have ha : 0 < 6/M := by positivity
  have hc : 6/M ≤ 2*Real.pi/Real.sqrt N := by
    have hrt := (Real.sqrt_le_iff.mpr ⟨hm.le, hN⟩)
    rw [div_le_div_iff₀ hm (by positivity)]
    nlinarith [mul_lt_mul_of_pos_right Real.pi_gt_three hm]
  apply mellin_bound ha (b := b) (u := fun n => kernel (2*Real.pi/Real.sqrt N) n z)
    (v := fun n => w*kernel (2*Real.pi/Real.sqrt N) n (-z)) hs hb
  · exact fun _ h => kernel_bound ha hc h ((Complex.re_le_norm _).trans hz)
  · intro n h
    rw [norm_mul, hw, one_mul]
    exact kernel_bound ha hc h ((Complex.re_le_norm _).trans (by simpa using hz))

theorem disk234446 {b : ℕ → ℂ} {F : ℂ → ℂ}
    (hb : ∀ n : ℕ, 0 < n → ‖b n‖ ≤ (n:ℝ)^2)
    {z : ℂ} (hz : ‖z‖ ≤ 1) (hs : SplitAt 234446 1 b F z) :
    ‖F z‖ ≤ 57394900/27 := by
  have h := conductor_disk (M := 485) (by norm_num) (by norm_num) (by norm_num)
    (by simp) hb hz hs
  norm_num at h ⊢
  exact h

theorem disk5077 {b : ℕ → ℂ} {F : ℂ → ℂ}
    (hb : ∀ n : ℕ, 0 < n → ‖b n‖ ≤ (n:ℝ)^2)
    {z : ℂ} (hz : ‖z‖ ≤ 1) (hs : SplitAt 5077 (-1) b F z) :
    ‖F z‖ ≤ 7200 := by
  have h := conductor_disk (M := 72) (by norm_num) (by norm_num) (by norm_num)
    (by simp) hb hz hs
  norm_num at h
  exact h

/-- A zero index encodes an absent Euler correction term. -/
def EulerSteps (b : ℕ → ℂ) : Prop :=
  b 0 = 0 ∧ ∀ n : ℕ, 0 < n → ‖b n‖ ≤ (n:ℝ) ∨
    ∃ p m k : ℕ, 2 ≤ p ∧ n = p*m ∧ k ≤ m ∧
      ‖b n‖ ≤ (p:ℝ) * (‖b m‖ + ‖b k‖)

theorem euler_growth {b : ℕ → ℂ} (h : EulerSteps b) (n : ℕ) :
    ‖b n‖ ≤ (n:ℝ)^2 := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn : n = 0
    · simp [hn, h.1]
    have hn' : 0 < n := Nat.pos_of_ne_zero hn
    rcases h.2 n hn' with hs | ⟨p,m,k,hp,he,hk,hs⟩
    · have ho : (1:ℝ) ≤ n := by exact_mod_cast hn'
      exact hs.trans (by nlinarith)
    have hm : m < n := by
      have : 2*m ≤ n := he.symm ▸ Nat.mul_le_mul_right m hp
      omega
    have hpr : (2:ℝ) ≤ p := by exact_mod_cast hp
    have hkr : (k:ℝ) ≤ m := by exact_mod_cast hk
    calc
      _ ≤ _ := hs
      _ ≤ (p:ℝ) * ((m:ℝ)^2 + (m:ℝ)^2) := by
        apply mul_le_mul_of_nonneg_left _ (by positivity)
        exact add_le_add (ih m hm) ((ih k (hk.trans_lt hm)).trans (by gcongr))
      _ ≤ (n:ℝ)^2 := by
        rw [he, Nat.cast_mul, mul_pow]
        nlinarith [mul_le_mul_of_nonneg_right (show 2*(p:ℝ) ≤ (p:ℝ)^2 by nlinarith)
          (sq_nonneg (m:ℝ))]

theorem fourth234446 {b : ℕ → ℂ} {F : ℂ → ℂ} {h : ℝ}
    (hb : EulerSteps b) (hf : DiffContOnCl ℂ F (Metric.ball 0 1))
    (hs : ∀ z, ‖z‖ ≤ 1 → SplitAt 234446 1 b F z)
    (he : ∀ z, F (-z) = F z) (hh : 0 < h) (hlt : 3*h < 1) :
    let R := fun t : ℝ => (57394900/27)*t^6/(1-t^2)
    let g := fun t : ℝ => (F t).re
    |(5*g h-8*g (2*h)+3*g (3*h))/(120*h^4)-coeffRe F 4| ≤
      (5*R h+8*R (2*h)+3*R (3*h))/(120*h^4) := by
  apply analytic_fourth hf _ he hh hlt
  intro z hz
  have hn : ‖z‖ ≤ 1 := le_of_eq (by simpa using hz)
  exact disk234446 (fun n _ => euler_growth hb n) hn (hs z hn)

/-- Any finite set of nonzero real samples misses this perturbation. -/
theorem finite_alias (s : Finset ℝ) (h : 0 ∉ s) :
    let P := fun t : ℝ => ∏ x ∈ s, (t^2-x^2)
    (∀ t ∈ s, P t = 0) ∧ P 0 ≠ 0 := by
  dsimp only
  constructor
  · intro t ht
    exact Finset.prod_eq_zero ht (by simp)
  · apply Finset.prod_ne_zero_iff.mpr
    intro x hx
    have hn : x ≠ 0 := by rintro rfl; exact h hx
    simp [hn]

/-- Given a proved gap for nonzero values, a small interval forces zero. -/
theorem gap_zero {A x e δ : ℝ} (enc : |x-A| ≤ e)
    (sep : A ≠ 0 → δ ≤ |A|) (small : |x|+e < δ) : A = 0 := by
  by_contra hn
  have h := abs_sub x (x-A)
  have h' := sep hn
  rw [sub_sub_cancel] at h
  linarith


open Finset

structure Model where
  a₁ : ℤ
  a₂ : ℤ
  a₃ : ℤ
  a₄ : ℤ
  a₆ : ℤ
  level : ℕ

def E4 : Model := ⟨1,-1,0,-79,289,234446⟩
def E3 : Model := ⟨0,0,1,-7,6,5077⟩

def fiber (E : Model) (p : ℕ) [NeZero p] (x : ZMod p) : Finset (ZMod p) :=
  univ.filter fun y => y^2 + (E.a₁*x + E.a₃)*y =
    x^3 + E.a₂*x^2 + E.a₄*x + E.a₆

theorem fiber_bound (E : Model) (p : ℕ) [Fact p.Prime] (x : ZMod p) :
    (fiber E p x).card ≤ 2 := by
  by_cases h : (fiber E p x).Nonempty
  · obtain ⟨y, hy⟩ := h
    have sub : fiber E p x ⊆ {y, -(E.a₁*x + E.a₃)-y} := by
      intro t ht
      have ht' := (mem_filter.mp ht).2
      have hy' := (mem_filter.mp hy).2
      have eq : (t-y)*(t+y+(E.a₁*x+E.a₃)) = 0 := by
        linear_combination ht' - hy'
      rcases mul_eq_zero.mp eq with l | r
      · exact mem_insert.mpr (Or.inl (sub_eq_zero.mp l))
      · apply mem_insert.mpr
        right
        apply mem_singleton.mpr
        linear_combination r
    exact (Finset.card_le_card sub).trans ((card_insert_le _ _).trans (by simp))
  · simp [Finset.not_nonempty_iff_eq_empty.mp h]

def affine (E : Model) (p : ℕ) [NeZero p] : ℕ :=
  ∑ x : ZMod p, (fiber E p x).card

theorem affine_bound (E : Model) (p : ℕ) [Fact p.Prime] :
    affine E p ≤ 2*p := by
  simpa [affine, ZMod.card, mul_comm] using
    (sum_le_card_nsmul univ (fun x : ZMod p => (fiber E p x).card) 2
      (fun x _ => fiber_bound E p x))

noncomputable def trace (E : Model) (p : ℕ) : ℂ :=
  if h : p.Prime then
    letI : Fact p.Prime := ⟨h⟩
    ((p : ℝ) - (affine E p : ℝ) : ℝ)
  else 0

theorem trace_bound (E : Model) {p : ℕ} (hp : p.Prime) : ‖trace E p‖ ≤ (p:ℝ) := by
  let : Fact p.Prime := ⟨hp⟩
  have h : (affine E p : ℝ) ≤ 2*p := by exact_mod_cast affine_bound E p
  unfold trace
  rw [dite_eq_left hp, Complex.norm_real, Real.norm_eq_abs, abs_le]
  constructor <;> linarith [Nat.cast_nonneg (α := ℝ) (affine E p)]

def correction (E : Model) (p m : ℕ) : ℕ :=
  if p ∣ m ∧ ¬ p ∣ E.level then m / p else 0

theorem correction_le (E : Model) (p m : ℕ) : correction E p m ≤ m := by
  unfold correction
  split
  · exact Nat.div_le_self _ _
  · exact Nat.zero_le _

noncomputable def fourier (E : Model) (n : ℕ) : ℂ :=
  if _h : 1 < n then
    let p := n.minFac
    let m := n/p
    trace E p * fourier E m - p * fourier E (correction E p m)
  else if n = 1 then 1 else 0
termination_by n
decreasing_by
  all_goals
    have lt := Nat.div_lt_self (by omega : 0 < n)
      (Nat.minFac_prime (by omega : n ≠ 1)).two_le
    first | exact lt | exact (correction_le _ _ _).trans_lt lt

theorem model_steps (E : Model) : EulerSteps (fourier E) := by
  constructor
  · rw [fourier]; norm_num
  intro n hn
  by_cases h : 1 < n
  · let p := n.minFac
    let m := n/p
    have hp : p.Prime := Nat.minFac_prime (by omega)
    right
    refine ⟨p, m, correction E p m, hp.two_le,
      (Nat.mul_div_cancel' (Nat.minFac_dvd n)).symm, correction_le _ _ _, ?_⟩
    rw [fourier, dite_eq_left h]
    dsimp only
    refine (norm_sub_le _ _).trans ?_
    rw [norm_mul, norm_mul, Complex.norm_natCast, mul_add]
    exact add_le_add (mul_le_mul_of_nonneg_right (trace_bound E hp) (norm_nonneg _)) le_rfl
  · left
    have he : n = 1 := by omega
    subst n
    rw [fourier]; norm_num

open MeasureTheory Set Filter Topology

noncomputable def wave (r : ℝ) (z : ℂ) (x : ℝ) : ℂ :=
  ((↑(1+x) : ℂ)^z) * ↑(Real.exp (-(r*(1+x))))

theorem wave_cont (r : ℝ) (z : ℂ) :
    ContinuousOn (wave r z) (Ioi 0) := by
  have c : Continuous (fun x : ℝ => (↑(1+x) : ℂ)) := by fun_prop
  exact (c.continuousOn.cpow_const (fun x hx =>
    Complex.ofReal_mem_slitPlane.mpr (by change 0 < x at hx; positivity))).mul
      (by fun_prop : ContinuousOn (fun x : ℝ => (↑(Real.exp (-(r*(1+x)))) : ℂ)) (Ioi 0))

theorem wave_bound {r x : ℝ} {z : ℂ} (hr : 0 < r) (hx : 0 < x) (hz : ‖z‖ ≤ 1) :
    ‖wave r z x‖ ≤ (1+x)*Real.exp (-(r*x)) := by
  unfold wave
  rw [norm_mul, Complex.norm_cpow_eq_rpow_re_of_pos (by positivity),
      Complex.norm_real, Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
  apply mul_le_mul _ _ (Real.exp_pos _).le (by positivity)
  · simpa using Real.rpow_le_rpow_of_exponent_le (by linarith : 1 ≤ 1+x)
      ((Complex.re_le_norm z).trans hz)
  · exact Real.exp_le_exp.mpr (by linarith)

theorem wave_deriv {x : ℝ} (hx : 0 < x) (r : ℝ) (z : ℂ) :
    HasDerivAt (fun t => wave r t x) (wave r z x * ↑(Real.log (1+x))) z := by
  have h : (↑(1+x) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (by positivity)
  simpa [wave, Complex.ofReal_log (by positivity : 0 ≤ 1+x), mul_assoc, mul_comm,
    mul_left_comm] using ((hasDerivAt_id' z).const_cpow (Or.inl h)).mul_const
      (↑(Real.exp (-(r*(1+x)))) : ℂ)

theorem kernel_diff {c : ℝ} {n : ℕ} (hc : 0 < c) (hn : 0 < n) :
    DiffContOnCl ℂ (kernel c n) (Metric.ball 0 1) := by
  let r : ℝ := c*n
  have hr : 0 < r := by unfold r; positivity
  let μ := volume.restrict (Ioi (0:ℝ))
  have meas (z : ℂ) : AEStronglyMeasurable (wave r z) μ :=
    (wave_cont r z).aestronglyMeasurable measurableSet_Ioi
  have bound (z : ℂ) (hz : ‖z‖ ≤ 1) :
      ∀ᵐ x ∂μ, ‖wave r z x‖ ≤ (1+x)*Real.exp (-(r*x)) := by
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    exact wave_bound hr hx hz
  have int := (shifted_mass hr).2
  change DiffContOnCl ℂ (fun z => ∫ x, wave r z x ∂μ) (Metric.ball 0 1)
  constructor
  · intro z hz
    have hz' : ‖z‖ < 1 := by simpa using hz
    have i3 : IntegrableOn (fun x : ℝ => x^2 * Real.exp (-(r*x))) (Ioi 0) := by
      by_contra h
      have H := Real.integral_rpow_mul_exp_neg_mul_Ioi (by norm_num : (0:ℝ)<3) hr
      rw [show (3:ℝ)-1=2 by norm_num] at H
      simp only [Real.rpow_two] at H
      have hG := Real.Gamma_pos_of_pos (by norm_num : (0:ℝ)<3)
      exact (show (1/r)^(3:ℝ)*Real.Gamma 3 ≠ 0 by positivity) (H.symm.trans (integral_undef h))
    let D := fun (s : ℂ) (x : ℝ) => wave r s x * ↑(Real.log (1+x))
    have md : AEStronglyMeasurable (D z) μ := by
      have cont : ContinuousOn (fun x : ℝ => (↑(Real.log (1+x)) : ℂ)) (Ioi 0) :=
        Complex.continuous_ofReal.comp_continuousOn ((continuous_const.add continuous_id).continuousOn.log
          (fun x hx => by change 0 < x at hx; change (1:ℝ)+x ≠ 0; positivity))
      exact ((wave_cont r z).mul cont).aestronglyMeasurable measurableSet_Ioi
    have hi : Integrable (wave r z) μ := int.mono' (meas z) (bound z hz'.le)
    suffices H : HasDerivAt (fun t => ∫ x, wave r t x ∂μ) (∫ x, D z x ∂μ) z from
      H.differentiableAt.differentiableWithinAt
    refine (hasDerivAt_integral_of_dominated_loc_of_deriv_le
      (Metric.isOpen_ball.mem_nhds hz) (Eventually.of_forall meas) hi md ?_ (int.add i3) ?_).2
    · filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
      intro t ht
      change 0 < x at hx
      dsimp only [D, Pi.add_apply]
      rw [norm_mul, Complex.norm_real, Real.norm_eq_abs,
        abs_of_nonneg (Real.log_nonneg (by linarith : 1 ≤ 1+x))]
      have hx1 := Real.log_le_sub_one_of_pos (by positivity : 0 < 1+x)
      have hwt := wave_bound hr hx (show ‖t‖ ≤ 1 from le_of_lt (by simpa using ht))
      exact (mul_le_mul hwt (by linarith : Real.log (1+x) ≤ x)
        (Real.log_nonneg (by linarith)) (by positivity)).trans (by nlinarith [Real.exp_pos (-(r*x))])
    · filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
      exact fun t _ => wave_deriv hx r t
  · refine continuousOn_of_dominated (fun z _ => meas z) (fun z hz => bound z ?_) int ?_
    · simpa using (Metric.closure_ball_subset_closedBall hz)
    · filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
      exact fun t _ => (wave_deriv hx r t).continuousAt.continuousWithinAt

noncomputable def rate (E : Model) := 2*Real.pi / Real.sqrt E.level

noncomputable def summand (E : Model) (w : ℂ) (n : ℕ) (z : ℂ) : ℂ :=
  fourier E (n+1)*(kernel (rate E) (n+1) z + w*kernel (rate E) (n+1) (-z))

/-- This is the explicit split series. Identification with the continuation
of the Hasse–Weil Euler product is a separate mathematical assertion. -/
noncomputable def series (E : Model) (w z : ℂ) : ℂ := ∑' n, summand E w n z

theorem summand_diff {E : Model} (h : 0 < rate E) (w : ℂ) (n : ℕ) :
    DiffContOnCl ℂ (summand E w n) (Metric.ball 0 1) := by
  have k := kernel_diff h (Nat.succ_pos n)
  have kn := k.comp (g := fun z : ℂ => -z) (t := Metric.ball 0 1)
    (differentiable_id.neg.diffContOnCl) (by intro z hz; simpa using hz)
  exact (k.add (kn.const_smul w)).const_smul (fourier E (n+1))

noncomputable def limitTerm (a : ℝ) (n : ℕ) : ℝ :=
  2*(1/(1+a))^(n+1)*(((n:ℝ)+1)/a+1/a^2)

theorem summand_bound {E : Model} (h : 0 < rate E) {w : ℂ} (hw : ‖w‖ = 1)
    (n : ℕ) (z : ℂ) (hz : ‖z‖ ≤ 1) : ‖summand E w n z‖ ≤ limitTerm (rate E) n := by
  have hu := kernel_bound h le_rfl (Nat.succ_pos n) ((Complex.re_le_norm z).trans hz)
  have hv := kernel_bound h le_rfl (Nat.succ_pos n) ((Complex.re_le_norm (-z)).trans
    (show ‖-z‖ ≤ 1 by simpa using hz))
  rw [show ‖kernel (rate E) n.succ (-z)‖ = ‖w * kernel (rate E) n.succ (-z)‖ by
    rw [norm_mul, hw, one_mul]] at hv
  simpa only [summand, limitTerm, Nat.cast_succ, Nat.cast_add, Nat.cast_one] using
    term_majorant h (Nat.succ_pos n) (euler_growth (model_steps E) (n+1)) hu hv

theorem model_split {E : Model} (h : 0 < rate E) {w : ℂ} (hw : ‖w‖ = 1)
    (z : ℂ) (hz : ‖z‖ ≤ 1) : SplitAt E.level w (fourier E) (series E w) z := by
  have summable : Summable (fun n => summand E w n z) :=
    (sum_majorant h).summable.of_norm_bounded (fun n => summand_bound h hw n z hz)
  exact summable.hasSum

theorem model_regular {E : Model} (h : 0 < rate E) {w : ℂ} (hw : ‖w‖ = 1) :
    DiffContOnCl ℂ (series E w) (Metric.ball 0 1) := by
  have su : Summable (limitTerm (rate E)) := (sum_majorant h).summable
  apply DiffContOnCl.mk_ball
  · exact Complex.differentiableOn_tsum_of_summable_norm su
      (fun n => (summand_diff h w n).differentiableOn) Metric.isOpen_ball
      (fun n z hz => summand_bound h hw n z (le_of_lt (by simpa using hz)))
  · exact continuousOn_tsum (fun n => (summand_diff h w n).continuousOn_ball) su
      (fun n z hz => summand_bound h hw n z (by simpa using hz))

theorem series_even (E : Model) (z : ℂ) : series E 1 (-z) = series E 1 z := by
  unfold series
  apply tsum_congr
  intro n
  simp [summand, add_comm]

theorem series_odd (E : Model) (z : ℂ) : series E (-1) (-z) = -series E (-1) z := by
  unfold series
  rw [← tsum_neg]
  apply tsum_congr
  intro n
  simp only [summand, neg_neg]
  ring

theorem explicit_disk_E3 {z : ℂ} (hz : ‖z‖ ≤ 1) : ‖series E3 (-1) z‖ ≤ 7200 := by
  have hp : 0 < rate E3 := by unfold rate; simp only [E3]; positivity
  have hs := model_split hp (show ‖(-1:ℂ)‖ = 1 by simp) z hz
  simp only [E3, Nat.cast_ofNat] at hs
  exact disk5077 (fun n _ => euler_growth (model_steps E3) n) hz hs

theorem explicit_disk_E4 {z : ℂ} (hz : ‖z‖ ≤ 1) :
    ‖series E4 1 z‖ ≤ 57394900/27 := by
  have hp : 0 < rate E4 := by unfold rate; simp only [E4]; positivity
  have hs := model_split hp (show ‖(1:ℂ)‖ = 1 by simp) z hz
  simp only [E4, Nat.cast_ofNat] at hs
  exact disk234446 (fun n _ => euler_growth (model_steps E4) n) hz hs

theorem explicit_fourth {h : ℝ} (hh : 0 < h) (hlt : 3*h < 1) :
    let R := fun t : ℝ => (57394900/27)*t^6/(1-t^2)
    let g := fun t : ℝ => (series E4 1 t).re
    |(5*g h-8*g (2*h)+3*g (3*h))/(120*h^4)-coeffRe (series E4 1) 4| ≤
      (5*R h+8*R (2*h)+3*R (3*h))/(120*h^4) := by
  have hp : 0 < rate E4 := by unfold rate; simp only [E4]; positivity
  apply analytic_fourth (model_regular hp (norm_one (α := ℂ))) _ (series_even E4) hh hlt
  intro z hz
  exact explicit_disk_E4 (le_of_eq (by simpa using hz))

/-- Outward rational boxes tested independently by fourth.py. -/
noncomputable def reading (k : ℝ) : ℝ :=
  (series E4 1 (↑(k*(1/10^7) : ℝ) : ℂ)).re

theorem fourth_from_boxes
    (hx : |reading 1 * 10^36 - 68923278231| ≤ 1)
    (hy : |reading 2 * 10^36 - 1102772451695| ≤ 1)
    (hz : |reading 3 * 10^36 - 5582785536708| ≤ 1) :
    6892327818/10^7 < coeffRe (series E4 1) 4 ∧
    coeffRe (series E4 1) 4 < 6892327828/10^7 := by
  have bound := explicit_fourth (h := 1/10^7) (by norm_num) (by norm_num)
  dsimp only at bound
  rw [show (series E4 1 (↑(1/10^7 : ℝ) : ℂ)).re = reading 1 by
        unfold reading; rw [one_mul]] at bound
  change |(5*reading 1-8*reading 2+3*reading 3)/(120*(1/10^7)^4) -
    coeffRe (series E4 1) 4| ≤ _ at bound
  rw [abs_le] at hx hy hz bound
  norm_num at bound
  constructor <;> linarith

theorem shifted_majorant {a : ℝ} (ha : 0 < a) (n k : ℕ) :
    limitTerm a (n+k) ≤ ((1/(1+a))^k * (1+k*a)) * limitTerm a n := by
  let q := 1/(1+a)
  have hq : 0 < q := by unfold q; positivity
  have h : (((n:ℝ)+k)+1)/a + 1/a^2 ≤ (1+k*a)*(((n:ℝ)+1)/a + 1/a^2) := by
    field_simp
    nlinarith [show 0 ≤ (k:ℝ)*a^2*(n+1) by positivity]
  unfold limitTerm
  rw [Nat.cast_add, show n+k+1 = k+(n+1) by omega, pow_add]
  exact (mul_le_mul_of_nonneg_left h (show 0 ≤ 2*(q^k*q^(n+1)) by positivity)).trans_eq (by
    unfold q; ring)

theorem model_tail {E : Model} {w z : ℂ} {a : ℝ} (ha : 0 < a) (hc : a ≤ rate E)
    (hw : ‖w‖ = 1) (hz : ‖z‖ ≤ 1) (k : ℕ) :
    ‖series E w z - ∑ n ∈ Finset.range k, summand E w n z‖ ≤
      ((1/(1+a))^k * (1+k*a)) * (2*(2+a)/a^3) := by
  have hs : HasSum (fun n => summand E w n z) (series E w z) :=
    model_split (ha.trans_le hc) hw z hz
  apply ((hasSum_nat_add_iff' k).mpr hs).norm_le_of_bounded
    ((sum_majorant ha).mul_left ((1/(1+a))^k * (1+k*a)))
  intro n
  refine le_trans ?_ (shifted_majorant ha n k)
  have hu := kernel_bound ha hc (Nat.succ_pos (n+k)) ((Complex.re_le_norm z).trans hz)
  have hv := kernel_bound ha hc (Nat.succ_pos (n+k)) ((Complex.re_le_norm (-z)).trans
    (show ‖-z‖ ≤ 1 by simpa using hz))
  rw [show ‖kernel (rate E) (n+k).succ (-z)‖ = ‖w * kernel (rate E) (n+k).succ (-z)‖ by
    rw [norm_mul, hw, one_mul]] at hv
  simpa only [summand, limitTerm, Nat.cast_succ, Nat.cast_add, Nat.cast_one] using
    term_majorant ha (Nat.succ_pos (n+k)) (euler_growth (model_steps E) (n+k+1)) hu hv

theorem tail9000 {z : ℂ} (hz : ‖z‖ ≤ 1) :
    ‖series E4 1 z - ∑ n ∈ Finset.range 9000, summand E4 1 n z‖ ≤ 1/10^38 := by
  have hc : 6/485 ≤ rate E4 := by
    have hr : Real.sqrt 234446 ≤ 485 := Real.sqrt_le_iff.mpr (by norm_num)
    unfold rate
    simp only [E4, Nat.cast_ofNat]
    rw [div_le_div_iff₀ (by norm_num) (by positivity)]
    linarith [Real.pi_gt_three]
  have hq : (1/(1+6/485) : ℝ)^9000 ≤ (3/10:ℝ)^90 := by
    rw [show (9000:ℕ) = 100*90 by decide, pow_mul]
    exact pow_le_pow_left₀ (by positivity) (by norm_num) _
  refine (model_tail (by norm_num) hc (norm_one (α := ℂ)) hz 9000).trans ?_
  refine (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_right hq (by positivity : 0 ≤ 1+(↑(9000:ℕ):ℝ)*(6/485)))
      (by positivity : 0 ≤ 2*(2+(6/485:ℝ))/(6/485)^3)).trans ?_
  norm_num

noncomputable def finiteReading (k : ℝ) : ℝ :=
  (∑ n ∈ Finset.range 9000, summand E4 1 n (↑(k*(1/10^7) : ℝ) : ℂ)).re

private theorem add_tail_error {x a b : ℝ} (h : |b * 10^36 - x| ≤ 9/10)
    (hd : |a - b| ≤ 1/10^38) : |a * 10^36 - x| ≤ 1 := by
  rw [abs_le] at hd h ⊢
  constructor <;> linarith

private theorem complex_tail_error {x : ℝ} {a b : ℂ} (h : |b.re * 10^36 - x| ≤ 9/10)
    (hd : ‖a - b‖ ≤ 1/10^38) : |a.re * 10^36 - x| ≤ 1 := by
  apply add_tail_error h
  rw [← Complex.sub_re]
  exact (Complex.abs_re_le_norm _).trans hd

theorem reading_bound {k x : ℝ} (hk : |k| ≤ 3)
    (h : |finiteReading k * 10^36 - x| ≤ 9/10) :
    |reading k * 10^36 - x| ≤ 1 := by
  have hz : ‖(↑(k*(1/10^7) : ℝ) : ℂ)‖ ≤ 1 := by
    rw [Complex.norm_real, Real.norm_eq_abs, abs_mul,
      abs_of_pos (by norm_num : (0:ℝ) < 1/10^7)]
    linarith
  unfold finiteReading at h
  unfold reading
  exact complex_tail_error h (tail9000 hz)

theorem fourth_from_finite_sums
    (hx : |finiteReading 1 * 10^36 - 68923278231| ≤ 9/10)
    (hy : |finiteReading 2 * 10^36 - 1102772451695| ≤ 9/10)
    (hz : |finiteReading 3 * 10^36 - 5582785536708| ≤ 9/10) :
    6892327818/10^7 < coeffRe (series E4 1) 4 ∧
    coeffRe (series E4 1) 4 < 6892327828/10^7 :=
  fourth_from_boxes (reading_bound (by norm_num) hx)
    (reading_bound (by norm_num) hy) (reading_bound (by norm_num) hz)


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
#print axioms TwoScales.ratio_limit
#print axioms TwoScales.unique_at
#print axioms TwoScales.sharp_at
#print axioms TwoScales.noise_fit
#print axioms TwoScales.optimal_step
#print axioms TwoScales.robust_order
#print axioms TwoScales.observed_budget
#print axioms TwoScales.observed_identification
#print axioms TwoScales.common_amplitude
#print axioms TwoScales.exclude_higher
#print axioms TwoScales.best_spacing
#print axioms TwoScales.ratio_enclosure
#print axioms TwoScales.term_majorant
#print axioms TwoScales.disk_constant
#print axioms TwoScales.parity_intervals
#print axioms TwoScales.tiny_term
#print axioms TwoScales.rank_sandwich
#print axioms TwoScales.fourth_interval
#print axioms TwoScales.cauchy_coeff
#print axioms TwoScales.cauchy_tail
#print axioms TwoScales.cauchy_two
#print axioms TwoScales.cauchy_even
#print axioms TwoScales.bounded_fourth_zero
#print axioms TwoScales.three_sample_alias
#print axioms TwoScales.real_taylor
#print axioms TwoScales.even_series
#print axioms TwoScales.even_normalized
#print axioms TwoScales.odd_normalized
#print axioms TwoScales.analytic_fourth
#print axioms TwoScales.sum_majorant
#print axioms TwoScales.mellin_bound
#print axioms TwoScales.shifted_mass
#print axioms TwoScales.kernel_bound
#print axioms TwoScales.conductor_disk
#print axioms TwoScales.disk234446
#print axioms TwoScales.disk5077
#print axioms TwoScales.euler_growth
#print axioms TwoScales.fourth234446
#print axioms TwoScales.finite_alias
#print axioms TwoScales.gap_zero
#print axioms TwoScales.fiber_bound
#print axioms TwoScales.affine_bound
#print axioms TwoScales.trace_bound
#print axioms TwoScales.correction_le
#print axioms TwoScales.model_steps
#print axioms TwoScales.wave_cont
#print axioms TwoScales.wave_bound
#print axioms TwoScales.wave_deriv
#print axioms TwoScales.kernel_diff
#print axioms TwoScales.summand_diff
#print axioms TwoScales.summand_bound
#print axioms TwoScales.model_split
#print axioms TwoScales.model_regular
#print axioms TwoScales.series_even
#print axioms TwoScales.series_odd
#print axioms TwoScales.explicit_disk_E3
#print axioms TwoScales.explicit_disk_E4
#print axioms TwoScales.explicit_fourth
#print axioms TwoScales.fourth_from_boxes
#print axioms TwoScales.shifted_majorant
#print axioms TwoScales.model_tail
#print axioms TwoScales.tail9000
#print axioms TwoScales.reading_bound
#print axioms TwoScales.fourth_from_finite_sums
