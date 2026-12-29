import TwoScales
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Complex.ExponentialBounds

namespace TwoScales
open MeasureTheory Set Finset

noncomputable def truncExp (y : ℝ) : ℂ :=
  ∑ j ∈ Finset.range 640, (↑(-y) : ℂ)^j / (j.factorial : ℂ)

set_option exponentiation.threshold 700 in
set_option maxRecDepth 4096 in
theorem exp_cut {y : ℝ} (hy : 0 ≤ y) (ht : y ≤ 160) :
    ‖(↑(Real.exp (-y)) : ℂ) - truncExp y‖ ≤ 1/10^90 := by
  have hn : ‖(↑(-y) : ℂ)‖ = y := by
    rw [Complex.norm_real, norm_neg, Real.norm_of_nonneg hy]
  have h : ‖(↑(-y) : ℂ)‖ / (↑(Nat.succ 640) : ℝ) ≤ 1/2 := by
    rw [hn]; norm_num; linarith
  unfold truncExp
  rw [Complex.ofReal_exp]
  apply (Complex.exp_bound' h).trans
  rw [hn]
  have hfac : (0:ℝ) < (Nat.factorial 640 : ℝ) := by exact_mod_cast Nat.factorial_pos _
  calc
    _ ≤ (160:ℝ)^640 / (Nat.factorial 640 : ℝ) * 2 := by gcongr
    _ ≤ _ := by
      have hnat : (160:ℕ)^640 * 2 * 10^90 ≤ Nat.factorial 640 := by decide +kernel
      have hcast : (160:ℝ)^640 * 2 * 10^90 ≤ (Nat.factorial 640 : ℝ) := by
        exact_mod_cast hnat
      field_simp
      linarith

theorem exp_far : Real.exp (-144) ≤ 1 / 10^60 := by
  have hlow : (10:ℝ)^60 ≤ Real.exp 144 := by
    calc
      _ ≤ (27/10:ℝ)^144 := by norm_num
      _ ≤ (Real.exp 1)^144 := pow_le_pow_left₀ (by norm_num)
        (by linarith [Real.exp_one_gt_d9]) _
      _ = _ := by rw [← Real.exp_nat_mul]; norm_num
  rw [Real.exp_neg, ← one_div]
  exact one_div_le_one_div_of_le (by positivity) hlow

theorem wave_tail {r : ℝ} (hr : 1/100 ≤ r) (hu : r ≤ 160)
    {z : ℂ} (hz : ‖z‖ ≤ 1) :
    ‖∫ x : ℝ in Ioi (160/r-1), wave r z x‖ ≤ 2/10^54 := by
  have hp : 0 < r := by linarith
  have h0 : 0 ≤ 160/r-1 := sub_nonneg.mpr ((le_div_iff₀ hp).mpr (by linarith))
  have hm := shifted_mass (by norm_num : (0:ℝ)<1/1000)
  have hi : IntegrableOn (fun x : ℝ => (1/10^60)*((1+x)*Real.exp (-(1/1000*x))))
      (Ioi 0) := hm.2.const_mul (1/10^60)
  have hs := Ioi_subset_Ioi h0
  refine (norm_integral_le_of_norm_le (hi.mono_set hs) ?_).trans ?_
  · filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    have hx' : 0 < x := hs hx
    have hm' : 160 ≤ r*(1+x) := by
      have h' : 160/r-1 < x := hx
      rw [mul_comm]
      exact (div_le_iff₀ hp).mp (by linarith)
    unfold wave
    rw [norm_mul, Complex.norm_cpow_eq_rpow_re_of_pos (by positivity),
        Complex.norm_real, Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
    change _ ≤ (1/10^60)*((1+x)*Real.exp (-(1/1000*x)))
    rw [mul_left_comm]
    apply mul_le_mul _ _ (Real.exp_pos _).le (by positivity)
    · simpa using Real.rpow_le_rpow_of_exponent_le (by linarith : 1 ≤ 1+x)
        ((Complex.re_le_norm _).trans hz)
    · calc
        _ ≤ Real.exp (-144 + -(1/1000*x)) := by
          apply Real.exp_le_exp.mpr
          nlinarith [mul_le_mul_of_nonneg_right hr hx'.le]
        _ ≤ _ := by
          rw [Real.exp_add]
          exact mul_le_mul_of_nonneg_right exp_far (Real.exp_pos _).le
  · have hnn : 0 ≤ᵐ[volume.restrict (Ioi (0:ℝ))]
        (fun x : ℝ => (1/10^60)*((1+x)*Real.exp (-(1/1000*x)))) := by
      filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
      change 0 < x at hx
      change 0 ≤ (1/10^60)*((1+x)*Real.exp (-(1/1000*x)))
      positivity
    refine (setIntegral_mono_set hi hnn (Filter.Eventually.of_forall fun _ h => hs h)).trans ?_
    rw [integral_const_mul, hm.1]
    norm_num


noncomputable def truncatedWave (r : ℝ) (z : ℂ) (x : ℝ) : ℂ :=
  (↑(1+x) : ℂ)^z * truncExp (r*(1+x))

theorem truncated_error {r : ℝ} (hr : 1/100 ≤ r) (hu : r ≤ 160)
    {z : ℂ} (hz : ‖z‖ ≤ 1) :
    ‖(∫ x : ℝ in Ioi 0, wave r z x) -
      ∫ x : ℝ in (0:ℝ)..(160/r-1), truncatedWave r z x‖ ≤ 3/10^54 := by
  have hp : 0 < r := by linarith
  let b := 160/r-1
  have h0 : 0 ≤ b := sub_nonneg.mpr ((le_div_iff₀ hp).mpr (by linarith))
  have hb : b ≤ 15999 := by
    unfold b
    have hh : 160/r ≤ 16000 := (div_le_iff₀ hp).mpr (by linarith)
    linarith
  have hw : IntegrableOn (wave r z) (Ioi 0) := by
    apply (shifted_mass hp).2.mono' ((wave_cont r z).aestronglyMeasurable measurableSet_Ioi)
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    exact wave_bound hp hx hz
  have hi := hw.mono_set (show Ioc 0 b ⊆ Ioi 0 from fun _ h => h.1)
  have spl := setIntegral_union Ioc_disjoint_Ioi_same measurableSet_Ioi hi
    (hw.mono_set (Ioi_subset_Ioi h0))
  rw [Ioc_union_Ioi_eq_Ioi h0, ← intervalIntegral.integral_of_le h0] at spl
  have hs : IntervalIntegrable (truncatedWave r z) volume 0 b := by
    apply ContinuousOn.intervalIntegrable
    rw [uIcc_of_le h0]
    have c : Continuous (fun x : ℝ => (↑(1+x) : ℂ)) := by fun_prop
    apply (c.continuousOn.cpow_const (b := z) (s := Icc 0 b)
      (fun x hx => Complex.ofReal_mem_slitPlane.mpr (by linarith [hx.1]))).mul
    unfold truncExp
    apply Continuous.continuousOn
    apply continuous_finsetSum
    intro i _
    fun_prop
  have he : ‖∫ x : ℝ in (0:ℝ)..b, wave r z x - truncatedWave r z x‖ ≤
      (16000/10^90)*|b-0| := by
    apply intervalIntegral.norm_integral_le_of_norm_le_const
    rw [uIoc_of_le h0]
    intro x hx
    have hx' := hx.1
    have hxb := hx.2
    have hrx : r*(1+x) ≤ 160 := by
      rw [mul_comm]
      apply (le_div_iff₀ hp).mp
      unfold b at hxb
      linarith
    unfold wave truncatedWave
    rw [← mul_sub, norm_mul, Complex.norm_cpow_eq_rpow_re_of_pos (by positivity),
        div_eq_mul_one_div (16000:ℝ)]
    refine mul_le_mul ?_ (exp_cut (by positivity) hrx) (norm_nonneg _) (by norm_num)
    exact (Real.rpow_le_rpow_of_exponent_le (by linarith : 1 ≤ 1+x)
      ((Complex.re_le_norm _).trans hz)).trans (by rw [Real.rpow_one]; linarith)
  rw [intervalIntegral.integral_sub
    ((intervalIntegrable_iff_integrableOn_Ioc_of_le h0).mpr hi) hs, sub_zero,
    abs_of_nonneg h0] at he
  rw [spl, add_sub_right_comm]
  refine (norm_add_le _ _).trans ?_
  exact (add_le_add he (wave_tail hr hu hz)).trans (by linarith)


noncomputable def polyKernel (r : ℝ) (z : ℂ) : ℂ :=
  ∑ j ∈ Finset.range 640, (-(r:ℂ))^j / (j.factorial : ℂ) *
    (((↑(160/r) : ℂ) ^ (z + (j:ℂ) + 1) - 1) / (z + (j:ℂ) + 1))

theorem integral_poly {r : ℝ} (hr : 0 < r) (hu : r ≤ 160)
    {z : ℂ} (hz : -1 < z.re) :
    (∫ x : ℝ in (0:ℝ)..(160/r-1), truncatedWave r z x) = polyKernel r z := by
  have h1 : 1 ≤ 160/r := (le_div_iff₀ hr).mpr (by linarith)
  let f := fun u : ℝ => (u:ℂ)^z * truncExp (r*u)
  change (∫ x : ℝ in (0:ℝ)..(160/r-1), f (1+x)) = _
  rw [intervalIntegral.integral_comp_add_left, add_zero, add_sub_cancel]
  let g := fun (j : ℕ) (u : ℝ) =>
    (-(r:ℂ))^j / (j.factorial : ℂ) * (u:ℂ)^(z+(j:ℂ))
  have eq : EqOn f (fun u => ∑ j ∈ Finset.range 640, g j u) (uIcc 1 (160/r)) := by
    rw [uIcc_of_le h1]
    intro u hx
    have h : (u:ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (by linarith [hx.1])
    unfold f truncExp
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    unfold g
    rw [Complex.cpow_add _ _ h, Complex.cpow_natCast, Complex.ofReal_neg,
      Complex.ofReal_mul, ← neg_mul, mul_pow]
    ring
  have hi (j : ℕ) (_ : j ∈ Finset.range 640) : IntervalIntegrable (g j) volume 1 (160/r) := by
    apply ContinuousOn.intervalIntegrable
    rw [uIcc_of_le h1]
    exact continuousOn_const.mul (Complex.continuous_ofReal.continuousOn.cpow_const
      (fun u hu' => Complex.ofReal_mem_slitPlane.mpr (by linarith [hu'.1])))
  rw [intervalIntegral.integral_congr eq, intervalIntegral.integral_finsetSum hi]
  unfold polyKernel
  apply Finset.sum_congr rfl
  intro j _
  have hj : -1 < (z+(j:ℂ)).re := by simp; linarith [Nat.cast_nonneg (α := ℝ) j]
  unfold g
  rw [intervalIntegral.integral_const_mul, integral_cpow (Or.inl hj),
    Complex.ofReal_one, Complex.one_cpow]

noncomputable def moment (z : ℂ) (x : ℝ) : ℂ :=
  ∑ j ∈ Finset.range 640, (-(x:ℂ))^j / ((j.factorial : ℂ) * (z+j+1))

noncomputable def endpoint (r : ℝ) (z : ℂ) : ℂ :=
  (↑(160/r) : ℂ)^(z+1) * moment z 160 - moment z r

theorem endpoint_formula {r : ℝ} (hr : 0 < r) (z : ℂ) :
    polyKernel r z = endpoint r z := by
  have hp : (↑(160/r) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (by positivity)
  unfold polyKernel endpoint moment
  rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro j _
  have he : (-(r:ℂ))^j * (↑(160/r) : ℂ)^j = (-(↑(160:ℝ) : ℂ))^j := by
    rw [← mul_pow, neg_mul, Complex.ofReal_div, mul_div_cancel₀ _ (Complex.ofReal_ne_zero.mpr hr.ne')]
  rw [show (z+(j:ℂ)+1) = z+1+j by ring, Complex.cpow_add _ _ hp,
    Complex.cpow_natCast, ← he, show z+1+(j:ℂ) = z+j+1 by ring]
  simp only [div_eq_mul_inv, mul_inv]
  ring

theorem kernel_endpoint {n : ℕ} (hn : n < 8000) {z : ℂ} (hz : ‖z‖ < 1) :
    ‖kernel (rate E4) (n+1) z - endpoint (rate E4 * ↑(n+1 : ℕ)) z‖ ≤ 3/10^54 := by
  have hl : 1/100 ≤ rate E4 := by
    have hr : Real.sqrt 234446 ≤ 485 := Real.sqrt_le_iff.mpr (by norm_num)
    unfold rate
    simp only [E4, Nat.cast_ofNat]
    rw [div_le_div_iff₀ (by norm_num) (by positivity)]
    linarith [Real.pi_gt_three]
  have hu : rate E4 ≤ 1/50 := by
    have hr : 400 ≤ Real.sqrt 234446 := (Real.le_sqrt (by norm_num) (by norm_num)).mpr (by norm_num)
    unfold rate
    simp only [E4, Nat.cast_ofNat]
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]
    linarith [Real.pi_lt_four]
  have hp : 0 < rate E4 := by linarith
  have h1 : (1:ℝ) ≤ ↑(n+1 : ℕ) := by exact_mod_cast Nat.succ_pos n
  have h2 : (↑(n+1 : ℕ):ℝ) ≤ 8000 := by exact_mod_cast hn
  have hlow : 1/100 ≤ rate E4 * ↑(n+1 : ℕ) := by nlinarith
  have hhigh : rate E4 * ↑(n+1 : ℕ) ≤ 160 := by nlinarith
  have hre := (abs_lt.mp ((Complex.abs_re_le_norm z).trans_lt hz)).1
  rw [← endpoint_formula (by positivity), ← integral_poly (by positivity) hhigh hre]
  exact truncated_error hlow hhigh hz.le

noncomputable def approxTerm (n : ℕ) (z : ℂ) : ℂ :=
  let r := rate E4 * ↑(n+1 : ℕ)
  fourier E4 (n+1) * (endpoint r z + endpoint r (-z))

theorem term_error {n : ℕ} (hn : n < 8000) {z : ℂ} (hz : ‖z‖ < 1) :
    ‖summand E4 1 n z - approxTerm n z‖ ≤ 1/10^45 := by
  have hc := euler_growth (model_steps E4) (n+1)
  have h2 : (↑(n+1 : ℕ):ℝ) ≤ 8000 := by exact_mod_cast hn
  have h3 : ‖fourier E4 (n+1)‖ ≤ 8000^2 := hc.trans (by gcongr)
  unfold summand approxTerm
  dsimp only
  rw [one_mul, ← mul_sub, norm_mul, add_sub_add_comm]
  refine (mul_le_mul h3 ((norm_add_le _ _).trans
    (add_le_add (kernel_endpoint hn hz) (kernel_endpoint hn (show ‖-z‖ < 1 by simpa using hz))))
    (norm_nonneg _) (by norm_num)).trans ?_
  norm_num


end TwoScales
