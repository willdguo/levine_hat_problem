import Levine.PhysicalChartRanks
import Levine.LowStarRows.Complete
import Levine.LowUnsigned
import Levine.LowSignedPublished

/-! First locate the unsigned graph. A price that works in every orientation
disposes of the first group of graphs. For every other graph, normalize the
arrows and apply the signed test. Each surviving signed graph has a checked
change of coordinates to the published list. -/

namespace Levine.RankTwoPhysical

open Anchor CutSpace FiniteGame GraphRelabel QuotientBridge SpaceCensus PhysicalChartRanks
open private admissible from Levine.CensusStars
open private distinct_change from Levine.ArchivePhysicalBase

private theorem on_chart (k : Fin (Archive.count 2)) {n : ℕ} (i j : Point → Fin n)
    (distinct : ∀ v, i v ≠ j v) (range : LinearMap.range (projected i j) = decode (Archive.basis 2 k.val))
    (f : Word n → Four →ₗ[Bit] Bit) (high : High i j f) : VisibleCensus.Listed i j := by
  obtain ⟨u,carried⟩ := LowStarRows.all_charts k i j distinct range
  obtain ⟨z,c,placed⟩ := LowUnsigned.normalize u carried
  let r := LowUnsigned.target u
  have transformed := high_change c i j f high
  cases h : LowUnsigned.paid r with
  | true => exact (LowUnsigned.rejects_paid r h z placed (c.selector f) transformed).elim
  | false =>
    obtain ⟨t,listed,⟨w⟩⟩ := LowSigned.published_of_high r h z placed (c.selector f) transformed
    exact undo i j c ⟨t,listed,w.change,w.realizes _ _ placed⟩

theorem chart (k : Fin (Archive.count 2)) : Checked (Archive.basis 2 k.val) :=
  fun i j distinct _ range f high => on_chart k i j distinct range f high

/-- A loopless physical graph of projected rank two that admits a high
selector is on the published list up to relabeling. The selector receives
the entire ambient word. -/
theorem listed {n : ℕ} (i j : Point → Fin n) (distinct : ∀ v, i v ≠ j v)
    (f : Word n → Four →ₗ[Bit] Bit) (high : High i j f)
    (rank : Module.finrank Bit (LinearMap.range (projected i j)) = 2) : VisibleCensus.Listed i j := by
  obtain ⟨k, hk, orbit⟩ := Archive.representative (LinearMap.range (projected i j))
    (by rw [rank]; decide) (by rw [rank]; decide) (admissible i j f high)
  rw [rank] at hk orbit
  obtain ⟨_, _, c, _, image⟩ := ArchivePhysical.normalize i j distinct (Archive.basis 2 k) orbit
  exact undo i j c (on_chart ⟨k, hk⟩ _ _ (distinct_change c i j distinct)
    image (c.selector f) (high_change c i j f high))

theorem terminal (rest : ∀ r,3≤r → r≤7 → ∀ k : Fin (Archive.count r),Checked (Archive.basis r k.val)) :
    Classification.TerminalCoverage := by
  apply PhysicalChartRanks.terminal
  intro r lo hi k
  by_cases two : r=2
  · subst r; exact chart k
  · exact rest r (by omega) hi k

end Levine.RankTwoPhysical
