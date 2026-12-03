import Levine.RankSevenData.WeightFits

namespace Levine.RankSeven.CoreProfile

open Anchor CutSpace Quotient QuotientBridge SpaceCensus SpaceCensus.Packed LowSigned Finset
open scoped BigOperators Classical

def Pays {m : ℕ} (k : Fin 37) (L : Layout) (loc : Fin 15→Point)
    (p : Fin m ↪ Fin 15) (r : Fin m→Fin 15) (ref : WordCode m) : Prop :=
  ∀ {n : ℕ} (d : Levine.Catalogue.Diagram n),
    LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 k.val) →
    ∀ (e : Fin L.count ↪ Fin n) (o : Fin 15→Bool),Cores.Matches L loc d.first d.second e o →
    ∀ (shift : Fin 16) (rev : Bool),Switch p (word (o ∘ r)) ref shift rev →
      ∃ w,VisibleCensus.priceCheck d w

theorem uniform_pays {m : ℕ} (k : Fin 37) (L : Layout) (loc : Fin 15→Point)
    (p : Fin m ↪ Fin 15) (r : Fin m→Fin 15) (positions : ∀ u,loc (r u)=numbered (p u))
    (ref : WordCode m) (planes : List ℕ)
    (fits : Fits k L p r ref (fun z=>(value planes (encoded z):ℤ))) (small : Small planes) :
    Pays k L loc p r ref := by
  intro n d image e o matches_ shift rev switch_
  exact ⟨_,price d k image L loc e o matches_ p r positions ref shift rev switch_ _ fits
    (small _ (Ambient.covers d.first d.second image (Ambient.seven_rank k)))⟩

theorem weighted_pays {m : ℕ} (k : Fin 37) (L : Layout) (loc : Fin 15→Point)
    (p : Fin m ↪ Fin 15) (r : Fin m→Fin 15) (positions : ∀ u,loc (r u)=numbered (p u))
    (ref : WordCode m) (w : Point→ℕ) (norm : ℕ) (positive : 0<∑ t,w t)
    (total : (∑ t,(w t:ℤ))=norm) (planes : List ℕ)
    (fits : WeightedCore.Fits w k L p r ref (fun z=>(value planes (encoded z):ℤ)))
    (small : WeightedCore.Small planes norm) : Pays k L loc p r ref := by
  intro n d image e o matches_ shift rev switch_
  refine ⟨w,WeightedCore.price d k w positive image L loc e o matches_ p r positions ref shift rev switch_ _ fits ?_⟩
  rw [total]
  exact small _ (Ambient.covers d.first d.second image (Ambient.seven_rank k))

end Levine.RankSeven.CoreProfile
