import Levine.LocalDoublePolarSection

/-! An affine section may be chosen with one prescribed difference.
Specifically, toggling the star of a vertex can toggle just that
vertex. Translating the section by a uniformly chosen kernel vector
still samples every fiber uniformly. -/
namespace Levine.LocalDoubleCut.Polar

open Anchor CutSpace QuotientBridge GradientMask Finset FiniteGame
open RankSeven.Ambient SpaceCensus PhysicalCutMasks
open private lift_exists from Levine.LocalDoublePolarSection
open private sum_eq from Levine.PhysicalCutMaskPrice
open scoped BigOperators

variable {r k m n : ℕ} {i j : Point → Fin n} {f : Word n → Four →ₗ[Bit] Bit}

private theorem prescribe (F : Observations n →ₗ[Bit] (Point → Bit))
    (Y : Observations n) (nz : F Y ≠ 0) :
    ∃ B : SectionMap n, (∀ X, F (B (F X)) = F X) ∧ B (F Y) = Y := by
  obtain ⟨B,hB⟩ := lift_exists F
  have witness : ∃ p, F Y p ≠ 0 := by
    by_contra! eq
    exact nz (funext eq)
  obtain ⟨v,hv⟩ := witness
  have one : F Y v = 1 := (by decide : ∀ b : Bit, b ≠ 0 → b = 1) _ hv
  let T : SectionMap n := (LinearMap.proj v).smulRight (Y - B (F Y))
  refine ⟨B + T,?_,?_⟩
  · intro X
    change F (B (F X) + F X v • (Y - B (F Y))) = _
    rw [map_add,map_smul,map_sub,hB,hB,sub_self,smul_zero,add_zero]
  · change B (F Y) + F Y v • (Y - B (F Y)) = _
    rw [one,one_smul]
    abel

private theorem translate (F : Observations n →ₗ[Bit] (Point → Bit)) (score : Observations n → ℤ)
    (B : SectionMap n) (hB : ∀ X, F (B (F X)) = F X) :
    ∃ K : LinearMap.ker F, (∑ X, score X) ≤ ∑ X, score (B (F X) + K.val) := by
  classical
  have atX (X : Observations n) :
      (∑ K : LinearMap.ker F, score (B (F X) + K.val)) = ∑ K : LinearMap.ker F, score (X + K.val) := by
    let t : LinearMap.ker F := ⟨X - B (F X),by rw [LinearMap.mem_ker,map_sub,hB,sub_self]⟩
    rw [←Equiv.sum_comp (Equiv.addRight t) (fun K => score (B (F X) + K.val))]
    apply sum_congr rfl
    intro K _
    congr 1
    change B (F X) + (K.val + (X - B (F X))) = _
    abel
  have law : (∑ K : LinearMap.ker F, ∑ X, score (B (F X) + K.val)) =
      ∑ _ : LinearMap.ker F, ∑ X, score X := by
    rw [sum_comm]
    simp_rw [atX]
    rw [sum_comm]
    exact sum_congr rfl fun K _ => Equiv.sum_comp (Equiv.addRight K.val) score
  by_contra! none
  exact (ne_of_lt (Finset.sum_lt_sum_of_nonempty univ_nonempty (fun K _ => none K))) law

theorem affine_pairs (rep : Represents r k m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (high : GraphRelabel.High i j f)
    (Y : Observations n) (nz : cutMap i j Y ≠ 0) :
    ∃ (B : SectionMap n) (K : Observations n),
      B (cutMap i j Y) = Y ∧ cutMap i j K = 0 ∧
      (∀ x : Cells r, m.testBit x.val = true →
        signBits (cachedField k x) = cutMap i j (B (signBits (cachedField k x)))) ∧
      12*(Fintype.card (Members r m) : ℤ) <
        ∑ x : Members r m, paired i j f (B (signBits (cachedField k x.val)) + K) := by
  classical
  let F := cutMap i j
  obtain ⟨B,hB,special⟩ := prescribe F Y nz
  obtain ⟨K,comp⟩ := translate F (paired i j f) B hB
  refine ⟨B,K.val,special,K.property,?_,?_⟩
  · intro x hx
    rw [cachedField_eq,field_read]
    obtain ⟨Y,hy⟩ := (cuts rep chart rank ⟨x,hx⟩).property
    change F Y = packed r k (GraphicMinor.Codes.vector x) at hy
    rw [←hy]
    exact (hB Y).symm
  let g := fun c => paired i j f (B c + K.val)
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
