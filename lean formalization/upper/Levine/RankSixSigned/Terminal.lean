import Levine.RankSixSigned.Score
import Levine.LowSigned
import Levine.LowUnsignedGeometry
import Levine.LowStarChart
import Levine.RawPhysical.Tables
import Levine.VisibleCensus

/-! Each of the surviving unsigned layouts in rank six has a single normalized
orientation whose uniform signed total exceeds six. Relabeling the hats may
change the normalized orientation, so normalize after transporting the stars. -/
namespace Levine.RankSixSigned

open Anchor CutSpace FiniteGame GraphRelabel GraphRankOne LowSigned LowUnsigned

structure SignedTerminal (index : Fin 477) where
  stars : List ℕ
  layout : Layout
  survivor : Fin 1024
  incidence : shapeOK layout stars = true
  signature : RawPhysical.target index.val = ⟨survivor.val, stars⟩
  paid : ∀ z : Fin 1024, z ≠ survivor → layout.Paid (fun _ => 1) z

def Certificate.terminal (c : Certificate) (k : Fin 477)
    (shape : shapeOK c.row.layout c.row.stars = true)
    (entry : RawPhysical.target k.val = ⟨c.row.survivor.val, c.row.stars⟩) : SignedTerminal k :=
  ⟨c.row.stars, c.row.layout, c.row.survivor, shape, entry, by
    intro z other
    have bound := c.distance_total z other
    have spread (cut neg : ℕ) : GradientMixture.spreadBound (fun _ => 1) cut neg =
        8 * GradientMask.distanceRange cut neg := by
      rw [← GradientMixture.spread_eq]
      exact GradientMask.uniform_spread _ _
    unfold Layout.Paid
    simp only [spread, orientation_eq, ← Finset.mul_sum, Nat.cast_one, Finset.sum_const,
      Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one]
    norm_num only [Nat.cast_ofNat]
    linarith only [bound]⟩

/-- A physical pattern in the unsigned orbit of this terminal layout can be
high only in its published orientation, even when the selector uses extra hats. -/
theorem SignedTerminal.listed {k : Fin 477} (t : SignedTerminal k) {s : List ℕ}
    (move : Transport s t.stars) {n : ℕ} {i j : Point → Fin n}
    (carried : Carries s i j) (f : Word n → Four →ₗ[Bit] Bit)
    (high : High i j f) : VisibleCensus.Listed i j := by
  have shape := facts_of_check t.incidence
  obtain ⟨z, c, placed⟩ := normalize_of_transport move t.layout shape i j carried
  by_cases hit : z = t.survivor
  · subst z
    exact ⟨RawPhysical.target k.val, RawPhysical.target_mem _ k.isLt, c, t.signature.symm ▸ placed⟩
  have reads : t.layout.Reads t.stars := by
    have zero : ∀ u : Fin 15, CensusOrientation.representative 0 u = false := by decide +kernel
    refine ⟨shape.length, fun u => ?_⟩
    simpa only [record_ends, zero, Bool.false_eq_true, if_false] using shape.endpoints u
  have paid := t.paid z hit
  exact (t.layout.rejects_signature (fun _ => 1) z ⟨0, by decide⟩ paid t.stars
    reads placed (c.selector f) (high_change c i j f high)).elim

end Levine.RankSixSigned
