import Levine.LocalDoublePolarWeighted

/-! A signed upper bound may use the relative colour of two specified
endpoints. Either this colour is a linear function of the cut, or a
translation inside each fibre interchanges the two colours. In the
second case we can average the two bounds before summing over cuts. -/

namespace Levine.RankSixSigned

open Anchor CutSpace FiniteGame GradientDistance GradientMask GradientMixture
open QuotientBridge SpaceCensus PhysicalCutMasks RankSeven.Ambient Finset
open private weighted weighted_high paired from Levine.WeightedCuts
open private hits_physical from Levine.GradientScreen
open private sum_eq from Levine.PhysicalCutMaskPrice
open private lift_exists from Levine.LocalDoublePolarSection
open scoped BigOperators

set_option maxHeartbeats 1400000

variable {n r k m : ℕ} {i j : Point → Fin n} {f : Word n → Four →ₗ[Bit] Bit}

noncomputable def signedScore (w : Weights) (i j : Point → Fin n) (X : Observations n) :=
  GradientScreen.spread (physicalWeights w)
    (signedCut (bits (cutMap i j X)) (X ∘ i))

private theorem sum_large (w : Weights) (pos : ∃ u, 0 < w u)
    (high : GraphRelabel.High i j f) :
    16*(wordCount n : ℤ)*(∑ u, (w u : ℤ)) < 5*∑ X, signedScore w i j X := by
  let W := physicalWeights w
  have physical (X : Observations n) : GradientScreen.physical i j (physicalWord n X) =
      signedCut (bits (cutMap i j X)) (X ∘ i) := by
    funext v
    change indicator (decide (X (i v) = 0)) - indicator (decide (X (j v) = 0)) =
      if decide (X (i v)+X (j v) ≠ 0) then GradientSwitch.character (X (i v)) else 0
    exact (by decide : ∀ a b : Bit, indicator (decide (a=0)) - indicator (decide (b=0)) =
      if decide (a+b ≠ 0) then GradientSwitch.character a else 0) _ _
  have each (X : Observations n) : weighted W i j f (physicalWord n X) +
      weighted W i j f (flip (physicalWord n X)) ≤ 2*signedScore w i j X := by
    obtain ⟨a,b,eq⟩ := paired W i j f (physicalWord n X)
    rw [eq, hits_physical, hits_physical, physical]
    exact mul_le_mul_of_nonneg_left
      (sub_le_sub (Finset.le_sup' _ (mem_univ a)) (Finset.inf'_le _ (mem_univ b))) (by decide)
  have together := Finset.sum_le_sum (s:=univ) (fun X _ => each X)
  rw [sum_add_distrib, Equiv.sum_comp (physicalWord n) (weighted W i j f),
    Equiv.sum_comp (physicalWord n) (fun x => weighted W i j f (flip x)),
    sum_flip, ← Finset.mul_sum] at together
  obtain ⟨u,hu⟩ := pos
  have lower := weighted_high W ⟨numbered u, by simpa only
    [W,physicalWeights,numbered.symm_apply_apply] using hu⟩ i j f high
  have weights : (∑ v,(W v:ℤ))=∑ u,(w u:ℤ) := by
    simpa only [W,physicalWeights,numbered.symm_apply_apply] using
      (numbered.sum_comp (fun v => (W v:ℤ))).symm
  rw [weights] at lower
  linarith only [together, lower]

def exceeds (r k m : ℕ) (w : Weights) (cap : (Point → Bit) → ℤ) :=
  32*(Fintype.card (Members r m) : ℤ)*(∑ u, (w u : ℤ)) <
    5*∑ x : Members r m, cap (signBits (field k x.val))

theorem shifted_screen (rep : Represents r k m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (high : GraphRelabel.High i j f) (w : Weights) (pos : ∃ u, 0 < w u)
    (Y : Observations n) (cap : (Point → Bit) → ℤ)
    (bound : ∀ X, signedScore w i j X + signedScore w i j (X + Y) ≤ cap (cutMap i j X)) :
    exceeds r k m w cap := by
  classical
  let F := cutMap i j
  have lower := sum_large w pos high
  have upper := Finset.sum_le_sum (s:=univ) (fun X _ => bound X)
  have perm := Equiv.sum_comp (Equiv.addRight Y) (signedScore w i j)
  change (∑ X, signedScore w i j (X+Y)) = _ at perm
  rw [sum_add_distrib, perm] at upper
  have sizes := uniform_image_sum F (fun _ => (1 : ℤ))
  simp only [QuotientBridge.rangeSum,sum_const,card_univ,nsmul_eq_mul,mul_one,
    ←Nat.card_eq_fintype_card] at sizes
  have card : (wordCount n : ℤ) = (Nat.card (LinearMap.ker F) : ℤ)*Nat.card (LinearMap.range F) := by
    simpa only [Nat.card_eq_fintype_card,observation_count] using sizes
  have hk : (0 : ℤ) < Nat.card (LinearMap.ker F) := by
    rw [Nat.card_eq_fintype_card]
    exact_mod_cast Fintype.card_pos (α:=LinearMap.ker F)
  have total := uniform_image_sum F cap
  rw [card] at lower
  have h : 32*(Nat.card (LinearMap.range F) : ℤ)*(∑ u, (w u : ℤ)) <
      5*QuotientBridge.rangeSum F cap := by
    apply (mul_lt_mul_iff_right₀ hk).mp
    change _ ≤ ∑ X, cap (F X) at upper
    rw [total] at upper
    linarith only [lower,upper]
  unfold F at h
  rw [←sum_eq rep chart rank,←Nat.card_congr (cuts rep chart rank),Nat.card_eq_fintype_card] at h
  simpa only [exceeds,field_read] using h

/-- A nonconstant relative colour on one fibre has the same involution
on every fibre. When the relative colour is constant, a single linear
functional recovers it on all cuts. -/
theorem pair_screen (rep : Represents r k m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (high : GraphRelabel.High i j f) (w : Weights) (pos : ∃ u, 0 < w u)
    (D : Observations n →ₗ[Bit] Bit) (cap : (Point → Bit) → Bit → ℤ)
    (bound : ∀ X, signedScore w i j X ≤ cap (cutMap i j X) (D X)) :
    exceeds r k m w (fun c => cap c 0 + cap c 1) ∨
      ∃ L : (Point → Bit) →ₗ[Bit] Bit, (∀ X, D X = L (cutMap i j X)) ∧
        exceeds r k m w (fun c => 2 * cap c (L c)) := by
  by_cases h : ∃ Y, cutMap i j Y = 0 ∧ D Y = 1
  · obtain ⟨Y,zero,one⟩ := h
    left
    apply shifted_screen rep chart rank high w pos Y
    intro X
    have b := add_le_add (bound X) (bound (X + Y))
    rw [map_add, zero, add_zero, map_add, one] at b
    rcases (by decide : ∀ a : Bit, a = 0 ∨ a = 1) (D X) with eq | eq
    · simpa only [eq,zero_add] using b
    · rw [eq, show (1 : Bit)+1 = 0 by decide, add_comm (cap _ 1)] at b
      exact b
  right
  obtain ⟨B,hB⟩ := lift_exists (cutMap i j)
  have agree (X : Observations n) : D X = (D.comp B) (cutMap i j X) := by
    change D X = D (B (cutMap i j X))
    by_contra ne
    apply h
    refine ⟨X - B (cutMap i j X), by rw [map_sub,hB,sub_self], ?_⟩
    rw [map_sub]
    exact (by decide : ∀ a b : Bit, a ≠ b → a - b = 1) _ _ ne
  refine ⟨D.comp B, agree, shifted_screen rep chart rank high w pos 0 _ ?_⟩
  intro X
  rw [add_zero, ← agree, two_mul]
  exact add_le_add (bound X) (bound X)

end Levine.RankSixSigned
