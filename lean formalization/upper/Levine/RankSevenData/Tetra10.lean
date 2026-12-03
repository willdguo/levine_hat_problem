import Levine.RankSevenTetrahedralCase
import Levine.RankSevenData.R10M03
import Levine.RankSevenData.G10S0
import Levine.RankSevenData.G10S1
import Levine.RankSevenData.G10S2

namespace Levine.RankSeven.Data.Tetra10

open Anchor CutSpace QuotientBridge SpaceCensus TetrahedralRows

theorem price {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 10)) :
    ∃ w,VisibleCensus.priceCheck d w := by
  apply price_of_mean 1 _ _ _ R10M03.certificate R10M03.point_bound R10M03.payment d image
  intro s
  fin_cases s
  · exact G10S0.mean
  · exact G10S1.mean
  · exact G10S2.mean

end Levine.RankSeven.Data.Tetra10
