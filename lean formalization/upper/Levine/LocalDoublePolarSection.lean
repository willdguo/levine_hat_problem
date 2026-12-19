import Levine.LocalDoublePolarLift

/-! Average the score over linear sections. For a nonzero cut, choosing
a linear map into the kernel uniformly samples the entire fiber. We
implement the averaging by two finite permutations. The zero cut
contributes nothing regardless of the chosen representative. -/
namespace Levine.LocalDoubleCut.Polar

open Anchor CutSpace QuotientBridge GradientMask Finset FiniteGame
open RankSeven.Ambient SpaceCensus PhysicalCutMasks
open private sum_eq from Levine.PhysicalCutMaskPrice
open scoped BigOperators

abbrev SectionMap (n : ℕ) := (Point → Bit) →ₗ[Bit] Observations n
variable {r k m n : ℕ} {i j : Point → Fin n} {f : Word n → Four →ₗ[Bit] Bit}

private theorem lift_exists (F : Observations n →ₗ[Bit] (Point → Bit)) :
    ∃ B : SectionMap n, ∀ X, F (B (F X)) = F X := by
  obtain ⟨b,hb⟩ := F.rangeRestrict.exists_rightInverse_of_surjective F.range_rangeRestrict
  obtain ⟨B,hB⟩ := b.exists_extend
  refine ⟨B,fun X => ?_⟩
  have h : B (F X) = b (F.rangeRestrict X) := LinearMap.congr_fun hB (F.rangeRestrict X)
  rw [h]
  exact congrArg Subtype.val (LinearMap.congr_fun hb (F.rangeRestrict X))

private def shear (F : Observations n →ₗ[Bit] (Point → Bit))
    (R : (Point → Bit) →ₗ[Bit] LinearMap.ker F) : Equiv.Perm (Observations n) where
  toFun X := X + (R (F X)).val
  invFun X := X - (R (F X)).val
  left_inv X := by
    simp only [map_add,LinearMap.map_coe_ker,add_zero,add_sub_cancel_right]
  right_inv X := by
    simp only [map_sub,LinearMap.map_coe_ker,sub_zero,sub_add_cancel]

set_option maxHeartbeats 1000000 in
theorem section_average (F : Observations n →ₗ[Bit] (Point → Bit))
    (score : Observations n → ℤ) (zero : ∀ X, F X = 0 → score X = 0) :
    ∃ B : SectionMap n, (∀ X, F (B (F X)) = F X) ∧
      (∑ X, score X) ≤ ∑ X, score (B (F X)) := by
  classical
  obtain ⟨B,hB⟩ := lift_exists F
  let A := (Point → Bit) →ₗ[Bit] LinearMap.ker F
  letI := Fintype.ofInjective (fun R : A => fun c : Point → Bit => (R c).val) (by
    intro R S h
    exact LinearMap.ext fun c => Subtype.ext (congrFun h c))
  let L (R : A) := B + (LinearMap.ker F).subtype.comp R
  have atX (X : Observations n) :
      (∑ R : A, score (L R (F X))) = ∑ R : A, score (X + (R (F X)).val) := by
    by_cases z : F X = 0
    · simp only [z,map_zero,ZeroMemClass.coe_zero,add_zero,zero X z,zero 0 (map_zero F)]
    have witness : ∃ p, F X p ≠ 0 := by
      by_contra! eq
      exact z (funext eq)
    obtain ⟨v,hv⟩ := witness
    have one : F X v = 1 := (by decide : ∀ b : Bit, b ≠ 0 → b = 1) _ hv
    let y : LinearMap.ker F := ⟨X - B (F X),by rw [LinearMap.mem_ker,map_sub,hB,sub_self]⟩
    let T : A := (LinearMap.proj v).smulRight y
    have e : T (F X) = y := by
      change F X v • y = y
      rw [one,one_smul]
    rw [←Equiv.sum_comp (Equiv.addRight T) (fun R => score (L R (F X)))]
    apply sum_congr rfl
    intro R _
    congr 1
    change B (F X) + ((R + T) (F X)).val = _
    rw [LinearMap.add_apply,e,Submodule.coe_add]
    change B (F X) + ((R (F X)).val + (X - B (F X))) = _
    abel
  have law : (∑ R : A, ∑ X, score (L R (F X))) = ∑ _ : A, ∑ X, score X := by
    rw [sum_comm]
    simp_rw [atX]
    rw [sum_comm]
    exact sum_congr rfl fun R _ => Equiv.sum_comp (shear F R) score
  have h : ∃ R : A, (∑ X, score X) ≤ ∑ X, score (L R (F X)) := by
    by_contra! none
    exact (ne_of_lt (Finset.sum_lt_sum_of_nonempty univ_nonempty (fun R _ => none R))) law
  obtain ⟨R,large⟩ := h
  refine ⟨L R,fun X => ?_,large⟩
  change F (B (F X) + (R (F X)).val) = _
  rw [map_add,hB,LinearMap.map_coe_ker,add_zero]

theorem linear_pairs (rep : Represents r k m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (high : GraphRelabel.High i j f) :
    ∃ B : SectionMap n,
      (∀ x : Cells r, m.testBit x.val = true →
        signBits (cachedField k x) = cutMap i j (B (signBits (cachedField k x)))) ∧
      12*(Fintype.card (Members r m) : ℤ) <
        ∑ x : Members r m, paired i j f (B (signBits (cachedField k x.val))) := by
  classical
  let F := cutMap i j
  have nil (X : Observations n) (h : F X = 0) : paired i j f X = 0 := by
    have agree (v : Point) : physicalWord n X (i v) = physicalWord n X (j v) := by
      have bit : X (i v) + X (j v) = 0 := congrFun h v
      exact congrArg bitToHat ((by decide : ∀ x y : Bit, x+y=0 → x=y) _ _ bit)
    simp only [paired,value,FiniteGame.flip,agree,sub_self,zero_mul,sum_const_zero,add_zero]
  obtain ⟨B,hB,comp⟩ := section_average F (paired i j f) nil
  refine ⟨B,?_,?_⟩
  · intro x hx
    rw [cachedField_eq,field_read]
    obtain ⟨Y,hy⟩ := (cuts rep chart rank ⟨x,hx⟩).property
    change F Y = packed r k (GraphicMinor.Codes.vector x) at hy
    rw [←hy]
    exact (hB Y).symm
  let g := fun c => paired i j f (B c)
  have law := uniform_image_sum F g
  change (∑ X, paired i j f X) ≤ ∑ X, g (F X) at comp
  rw [law] at comp
  let score := fun x => ∑ v, value i j f x v
  have count : (∑ X, paired i j f X) = (∑ x, score x) + (∑ x, score x) := by
    change (∑ X, (score (physicalWord n X) + score (flip (physicalWord n X)))) = _
    rw [sum_add_distrib, Equiv.sum_comp (physicalWord n) score,
      Equiv.sum_comp (physicalWord n) (fun x => score (flip x)), sum_flip score]
  rw [count] at comp
  have large : 6*(wordCount n : ℤ) < ∑ x, score x := FullCutCharts.high_total high
  have sizes := uniform_image_sum F (fun _ => (1 : ℤ))
  simp only [QuotientBridge.rangeSum,sum_const,card_univ,nsmul_eq_mul,mul_one,
    ←Nat.card_eq_fintype_card] at sizes
  have card : (wordCount n : ℤ) = (Nat.card (LinearMap.ker F) : ℤ)*Nat.card (LinearMap.range F) := by
    simpa only [Nat.card_eq_fintype_card,observation_count] using sizes
  have hk : (0 : ℤ) < Nat.card (LinearMap.ker F) := by
    rw [Nat.card_eq_fintype_card]
    exact_mod_cast Fintype.card_pos (α:=LinearMap.ker F)
  have screen : 12*(Nat.card (LinearMap.range F) : ℤ) < QuotientBridge.rangeSum F g := by
    rw [card] at large
    apply (mul_lt_mul_iff_right₀ hk).mp
    linarith only [large,comp]
  unfold F at screen
  rw [←sum_eq rep chart rank,←Nat.card_congr (cuts rep chart rank),Nat.card_eq_fintype_card] at screen
  simp only [cachedField_eq,field_read]
  exact screen

end Levine.LocalDoubleCut.Polar
