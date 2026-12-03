import Levine.PhysicalChartRanks
import Levine.RankSevenRowFilters
import Levine.RankSevenSpikes
import Levine.RankSevenOne

/-! Prices and geometric exclusions for physical diagrams in the rank-seven
archive. The dimension of the underlying hat space is arbitrary. -/

namespace Levine.RankSeven.Verified

open Anchor CutSpace QuotientBridge SpaceCensus PhysicalChartRanks

/-- Indices for which every physical realization is covered. -/
def rows : List (Fin 37) := 1 :: 18 :: ShortRows.verified

theorem price {n : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37) (h : k∈rows)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 k.val)) :
    ∃ w, VisibleCensus.priceCheck d w := by
  rcases List.mem_cons.mp h with rfl | h
  · exact OneCore.row_one d image
  rcases List.mem_cons.mp h with rfl | h
  · exact ⟨_,row_eighteen d image⟩
  · exact ShortRows.price d k h image

/-- A covered row satisfies the physical chart classification in every dimension. -/
theorem checked (k : Fin 37) (h : k∈rows) : Checked (Archive.basis 7 k.val) := by
  intro n i j distinct _ image f high
  let d : Levine.Catalogue.Diagram n := ⟨i,j,distinct⟩
  obtain ⟨w,hw⟩ := price d k h image
  obtain ⟨p,ph⟩ := ArchivePhysical.exists_high_decoder d (Function.Embedding.refl _) f high
  exact (VisibleCensus.price_excludes d w hw p ph).elim

end Levine.RankSeven.Verified
