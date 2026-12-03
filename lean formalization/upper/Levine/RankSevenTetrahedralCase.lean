import Levine.RankSevenGenuineMean
import Levine.RankSevenDoubled
import Levine.RankSevenFrozenBudget

namespace Levine.RankSeven.TetrahedralRows

open Anchor Quotient CutSpace QuotientBridge SpaceCensus Finset
open scoped BigOperators Classical

theorem price_of_mean (a : Fin 16) (means : ∀ s : Fin 3,Mean a s)
    (b : Fin 16→ℤ) (c : ℤ) (bounds : Spectrum.capVerified (Frozen.price (row a) (markedEdge a)) b)
    (fixed : coefficient (Frozen.price (row a) (markedEdge a)) (vector (frequency a))≤c)
    (small : 5*(∑ w : Fin 16,Frozen.total (markedEdge a) c b w)≤BitScores.threshold (markedEdge a)*2048)
    {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 (row a).val)) :
    ∃ w,VisibleCensus.priceCheck d w := by
  rcases core d.first d.second d.distinct a image with tetra|doubled
  · refine ⟨_,uniform_genuine d a image tetra (fun s=>means s _ ?_)⟩
    exact Ambient.covers d.first d.second image (Ambient.seven_rank (row a))
  · exact ⟨_,Frozen.pay_all d (row a) (markedEdge a) (markedEdge a) image (vector (frequency a))
      (tagged a) (opposite_present d a doubled) b c bounds fixed small⟩

end Levine.RankSeven.TetrahedralRows
