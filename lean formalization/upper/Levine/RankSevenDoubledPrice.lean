import Levine.RankSevenDoubled
import Levine.RankSevenFrozenBudget
import Levine.RankSevenData.R05M03
import Levine.RankSevenData.R10M03
import Levine.RankSevenData.R12M03
import Levine.RankSevenData.R14M03
import Levine.RankSevenData.R17M03
import Levine.RankSevenData.R18M03
import Levine.RankSevenData.R25M03
import Levine.RankSevenData.R36M03
import Levine.RankSevenData.R20M02
import Levine.RankSevenData.R22M14
import Levine.RankSevenData.R23M06
import Levine.RankSevenData.R24M08
import Levine.RankSevenData.R26M06
import Levine.RankSevenData.R28M10
import Levine.RankSevenData.R32M06
import Levine.RankSevenData.R33M10

/-! One marked exterior covers the entire doubled-triangle realization
of each of the sixteen rank-seven tetrahedral rows. -/

namespace Levine.RankSeven.TetrahedralRows

open Anchor Quotient CutSpace QuotientBridge QuotientSymmetry SpaceCensus Finset
open scoped BigOperators Classical

private theorem budget (a : Fin 16) : ∃ (b : Fin 16→ℤ) (c : ℤ),
    Spectrum.capVerified (Frozen.price (row a) (markedEdge a)) b ∧
    coefficient (Frozen.price (row a) (markedEdge a)) (vector (frequency a))≤c ∧
      5*(∑ w : Fin 16,Frozen.total (markedEdge a) c b w)≤BitScores.threshold (markedEdge a)*2048 := by
  fin_cases a
  · exact ⟨_,_,Data.R05M03.certificate,Data.R05M03.point_bound,Data.R05M03.payment⟩
  · exact ⟨_,_,Data.R10M03.certificate,Data.R10M03.point_bound,Data.R10M03.payment⟩
  · exact ⟨_,_,Data.R12M03.certificate,Data.R12M03.point_bound,Data.R12M03.payment⟩
  · exact ⟨_,_,Data.R14M03.certificate,Data.R14M03.point_bound,Data.R14M03.payment⟩
  · exact ⟨_,_,Data.R17M03.certificate,Data.R17M03.point_bound,Data.R17M03.payment⟩
  · exact ⟨_,_,Data.R18M03.certificate,Data.R18M03.point_bound,Data.R18M03.payment⟩
  · exact ⟨_,_,Data.R25M03.certificate,Data.R25M03.point_bound,Data.R25M03.payment⟩
  · exact ⟨_,_,Data.R36M03.certificate,Data.R36M03.point_bound,Data.R36M03.payment⟩
  · exact ⟨_,_,Data.R20M02.certificate,Data.R20M02.point_bound,Data.R20M02.payment⟩
  · exact ⟨_,_,Data.R22M14.certificate,Data.R22M14.point_bound,Data.R22M14.payment⟩
  · exact ⟨_,_,Data.R23M06.certificate,Data.R23M06.point_bound,Data.R23M06.payment⟩
  · exact ⟨_,_,Data.R24M08.certificate,Data.R24M08.point_bound,Data.R24M08.payment⟩
  · exact ⟨_,_,Data.R26M06.certificate,Data.R26M06.point_bound,Data.R26M06.payment⟩
  · exact ⟨_,_,Data.R28M10.certificate,Data.R28M10.point_bound,Data.R28M10.payment⟩
  · exact ⟨_,_,Data.R32M06.certificate,Data.R32M06.point_bound,Data.R32M06.payment⟩
  · exact ⟨_,_,Data.R33M10.certificate,Data.R33M10.point_bound,Data.R33M10.payment⟩

theorem pay_doubled {n : ℕ} (d : Levine.Catalogue.Diagram n) (a : Fin 16)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 (row a).val))
    (placed : let L:=points (change (group a))
      RankEight.Packing.Placed .doubled (d.first ∘ L) (d.second ∘ L)) :
    VisibleCensus.priceCheck d (BitScores.normals (markedEdge a)) := by
  obtain ⟨b,c,ok,fixed,small⟩ := budget a
  exact Frozen.pay_all d (row a) (markedEdge a) (markedEdge a) image (vector (frequency a))
    (tagged a) (opposite_present d a placed) b c ok fixed small

end Levine.RankSeven.TetrahedralRows
