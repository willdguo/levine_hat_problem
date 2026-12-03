import Levine.RankSevenVerified
import Levine.RankSevenData.Tetra10
import Levine.RankSevenData.Tetra12
import Levine.RankSevenData.Tetra14
import Levine.RankSevenData.Tetra17
import Levine.RankSevenData.Tetra20
import Levine.RankSevenData.Tetra23
import Levine.RankSevenData.Tetra25
import Levine.RankSevenData.Tetra26
import Levine.RankSevenData.Tetra36

/-! A price on the marked tetrahedron rules out each additional quotient row
for every physical realization of that row. -/
namespace Levine.RankSeven.PhysicalRows
open Anchor CutSpace QuotientBridge SpaceCensus PhysicalChartRanks

def additional : List (Fin 37) := [10, 12, 14, 17, 20, 23, 25, 26, 36]
def rows := additional ++ Verified.rows

theorem checked (k : Fin 37) (h : k∈rows) : Checked (Archive.basis 7 k.val) := by
  rcases List.mem_append.mp h with hi | hi
  · intro n i j distinct _ image f high
    let d : Levine.Catalogue.Diagram n := ⟨i,j,distinct⟩
    have priced : ∃ w,VisibleCensus.priceCheck d w := by
      simp only [additional,List.mem_cons,List.not_mem_nil,or_false] at hi
      rcases hi with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact Data.Tetra10.price d image
      · exact Data.Tetra12.price d image
      · exact Data.Tetra14.price d image
      · exact Data.Tetra17.price d image
      · exact Data.Tetra20.price d image
      · exact Data.Tetra23.price d image
      · exact Data.Tetra25.price d image
      · exact Data.Tetra26.price d image
      · exact Data.Tetra36.price d image
    obtain ⟨w,hw⟩ := priced
    obtain ⟨g,hg⟩ := ArchivePhysical.exists_high_decoder d (Function.Embedding.refl _) f high
    exact (VisibleCensus.price_excludes d w hw g hg).elim
  · exact Verified.checked k hi

end Levine.RankSeven.PhysicalRows
