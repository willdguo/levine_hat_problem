import Levine.RankSevenVerified
import Levine.RankSevenData.Tetra05
import Levine.RankSevenData.Tetra10
import Levine.RankSevenData.Tetra12
import Levine.RankSevenData.Tetra14
import Levine.RankSevenData.Tetra17
import Levine.RankSevenData.Tetra20
import Levine.RankSevenData.Tetra22
import Levine.RankSevenData.Tetra23
import Levine.RankSevenData.Tetra24
import Levine.RankSevenData.Tetra25
import Levine.RankSevenData.Tetra26
import Levine.RankSevenData.Tetra28
import Levine.RankSevenData.Tetra32
import Levine.RankSevenData.Tetra33
import Levine.RankSevenData.Tetra36

/-! Physical rank-seven rows covered by the Fourier and marked-core proofs.
The quantifiers in `checked` include every finite collection of hats and
every diagram on those hats, with arbitrary ordered endpoints. -/

namespace Levine.RankSeven.TetrahedralVerified

open Anchor CutSpace QuotientBridge SpaceCensus PhysicalChartRanks

def tetrahedral : List (Fin 37) := [5, 10, 12, 14, 17, 20, 22, 23, 24, 25, 26, 28, 32, 33, 36]
def rows := tetrahedral ++ Verified.rows

theorem price {n : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37) (h : k∈rows)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 k.val)) :
    ∃ w,VisibleCensus.priceCheck d w := by
  rcases List.mem_append.mp h with h|h
  · simp only [tetrahedral,List.mem_cons,List.not_mem_nil,or_false] at h
    rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact Data.Tetra05.price d image
    · exact Data.Tetra10.price d image
    · exact Data.Tetra12.price d image
    · exact Data.Tetra14.price d image
    · exact Data.Tetra17.price d image
    · exact Data.Tetra20.price d image
    · exact Data.Tetra22.price d image
    · exact Data.Tetra23.price d image
    · exact Data.Tetra24.price d image
    · exact Data.Tetra25.price d image
    · exact Data.Tetra26.price d image
    · exact Data.Tetra28.price d image
    · exact Data.Tetra32.price d image
    · exact Data.Tetra33.price d image
    · exact Data.Tetra36.price d image
  · exact Verified.price d k h image

theorem checked (k : Fin 37) (h : k∈rows) : Checked (Archive.basis 7 k.val) := by
  intro n i j distinct _ image f high
  let d : Levine.Catalogue.Diagram n := ⟨i,j,distinct⟩
  obtain ⟨w,hw⟩ := price d k h image
  obtain ⟨p,ph⟩ := ArchivePhysical.exists_high_decoder d (Function.Embedding.refl _) f high
  exact (VisibleCensus.price_excludes d w hw p ph).elim

theorem remaining : (List.finRange 37).filter (fun k=>!rows.contains k)=[0,2,4,13,15,16] := by decide

end Levine.RankSeven.TetrahedralVerified
