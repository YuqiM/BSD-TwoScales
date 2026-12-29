import TwoScales

/-! Parity descent for the four rows of independence.gp.
The reductions and the absence of rational two-torsion are inputs. -/
namespace TwoScales

theorem parity_rows {a b c d : ZMod 2}
    (h5 : b + c = 0) (h11 : c = 0)
    (h23 : a + c = 0) (h73 : b + c + d = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 := by
  simp only [h11, add_zero] at h5 h23
  simp only [h5, h11, zero_add] at h73
  exact ⟨h23, h5, h11, h73⟩

variable {G : Type*} [AddCommGroup G]

structure FourRows (P Q R S : G) where
  f5 : G →+ ZMod 2
  f11 : G →+ ZMod 2
  f23 : G →+ ZMod 2
  f73 : G →+ ZMod 2
  row5 : f5 P = 0 ∧ f5 Q = 1 ∧ f5 R = 1 ∧ f5 S = 0
  row11 : f11 P = 0 ∧ f11 Q = 0 ∧ f11 R = 1 ∧ f11 S = 0
  row23 : f23 P = 1 ∧ f23 Q = 0 ∧ f23 R = 1 ∧ f23 S = 0
  row73 : f73 P = 0 ∧ f73 Q = 1 ∧ f73 R = 1 ∧ f73 S = 1

theorem even_relation {P Q R S : G} (rows : FourRows P Q R S)
    {a b c d : ℤ} (h : a • P + b • Q + c • R + d • S = 0) :
    2 ∣ a ∧ 2 ∣ b ∧ 2 ∣ c ∧ 2 ∣ d := by
  have apply_row (f : G →+ ZMod 2) :
      (a:ZMod 2)*f P + b*f Q + c*f R + d*f S = 0 := by
    simpa only [map_add, map_zsmul, zsmul_eq_mul, map_zero] using congrArg f h
  have mod2 : (a:ZMod 2) = 0 ∧ (b:ZMod 2) = 0 ∧ (c:ZMod 2) = 0 ∧ (d:ZMod 2) = 0 := by
    apply parity_rows
    · obtain ⟨p,q,r,s⟩ := rows.row5
      simpa [p,q,r,s] using apply_row rows.f5
    · obtain ⟨p,q,r,s⟩ := rows.row11
      simpa [p,q,r,s] using apply_row rows.f11
    · obtain ⟨p,q,r,s⟩ := rows.row23
      simpa [p,q,r,s] using apply_row rows.f23
    · obtain ⟨p,q,r,s⟩ := rows.row73
      simpa [p,q,r,s] using apply_row rows.f73
  simpa only [ZMod.intCast_zmod_eq_zero_iff_dvd, Nat.cast_ofNat] using mod2

theorem four_point_descent {P Q R S : G} (rows : FourRows P Q R S)
    (ht : ∀ x : G, (2:ℤ) • x = 0 → x = 0)
    (a b c d : ℤ) (h : a • P + b • Q + c • R + d • S = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 := by
  generalize he : a.natAbs + b.natAbs + c.natAbs + d.natAbs = n
  induction n using Nat.strong_induction_on generalizing a b c d with
  | h n ih =>
    by_cases hn : n = 0
    · omega
    obtain ⟨⟨u,rfl⟩,⟨v,rfl⟩,⟨w,rfl⟩,⟨t,rfl⟩⟩ := even_relation rows h
    have half : u • P + v • Q + w • R + t • S = 0 := by
      apply ht
      simpa only [mul_smul, smul_add] using h
    simp only [Int.natAbs_mul, show (2:ℤ).natAbs = 2 by decide] at he
    obtain ⟨hu,hv,hw,ht'⟩ := ih (u.natAbs+v.natAbs+w.natAbs+t.natAbs)
      (by omega) u v w t half rfl
    simp [hu,hv,hw,ht']

end TwoScales
#print axioms TwoScales.parity_rows
#print axioms TwoScales.even_relation
#print axioms TwoScales.four_point_descent
