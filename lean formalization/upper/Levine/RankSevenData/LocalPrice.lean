import Levine.RankSevenData.PriceProfile
import Levine.RankSevenData.FrequencyTotals
import Levine.RankSevenFrozen

/-! A fixed weight vector may price a particular physical frequency
space even when other completions of the marked graph need another
argument. The frequency sum here uses exactly the realized annihilator. -/

namespace Levine.RankSeven.LocalPrice

open Anchor CutSpace Quotient QuotientBridge SpaceCensus SpaceCensus.Packed LowSigned
open RankEight.Fourier CoreProfile Finset
open scoped BigOperators Classical

def Exact {n : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37) (xs : List Code) :=
  ∀ u : Code,u∈xs ↔ vector u∈orthogonal (Frozen.physical d k)

def Enough (q : List ℕ) (offset amount : ℕ) (xs : List Code) :=
  5*(xs.map (fun u=>(value q u:ℤ)-offset)).sum≤16*(amount:ℤ)*2048

def ByFrequency {m : ℕ} (k : Fin 37) (L : Layout) (loc : Fin 15→Point)
    (p : Fin m ↪ Fin 15) (r : Fin m→Fin 15) (ref : WordCode m) (q : List ℕ) (offset amount : ℕ) :=
  ∀ {n : ℕ} (d : Levine.Catalogue.Diagram n),
    LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 k.val) →
    ∀ (e : Fin L.count ↪ Fin n) (o : Fin 15→Bool),Cores.Matches L loc d.first d.second e o →
    ∀ (shift : Fin 16) (rev : Bool),Switch p (word (o ∘ r)) ref shift rev →
    ∀ xs : List Code,xs.Nodup → Exact d k xs → Enough q offset amount xs →
      ∃ w,VisibleCensus.priceCheck d w

theorem weighted {m : ℕ} (k : Fin 37) (L : Layout) (loc : Fin 15→Point)
    (p : Fin m ↪ Fin 15) (r : Fin m→Fin 15) (positions : ∀ u,loc (r u)=numbered (p u))
    (ref : WordCode m) (w : Point→ℕ) (norm : ℕ) (positive : 0<∑ t,w t)
    (total : (∑ t,(w t:ℤ))=norm) (primal q : List ℕ) (offset : ℕ)
    (fits : WeightedCore.Fits w k L p r ref (fun z=>(value primal (encoded z):ℤ)))
    (law : ∀ x,FrequencyTree.score q offset x=coefficient (fun z=>(value primal (encoded z):ℤ)) x) :
    ByFrequency k L loc p r ref q offset norm := by
  intro n d image e o placed shift rev observed xs distinct full small
  refine ⟨w,WeightedCore.price d k w positive image L loc e o placed p r positions ref shift rev observed
    _ fits ?_⟩
  rw [total]
  exact FrequencyTotals.mean (Frozen.physical d k) primal q offset norm law xs distinct full small

end Levine.RankSeven.LocalPrice
