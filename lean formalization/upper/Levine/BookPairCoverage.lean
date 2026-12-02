import Levine.BookPairCatalogue
import Levine.BookScoreTransport
import Levine.BookPairTransport
import Levine.BookPairPricing
import Levine.BookPairs

/-! The physical book branch follows from two finite certificate families.
One locates the pair in the 8,371 normalized diagrams. The other checks
the loss or the joint price on every diagram. -/

namespace Levine.BookPair

open Anchor CutSpace FiniteGame GraphRelabel SevenProduct CorePrices
open scoped Classical

def PlacementCoverage : Prop :=
  ∀ (k l : Books.Kind) m, m≤(OldProfile.coreScreen (Books.core k)).size+
      (OldProfile.coreScreen (Books.core l)).size+16 →
    ∀ (a : Sites k ↪ Fin m) (b : Sites l ↪ Fin m) (c d : Change),
      aligned (Books.core k) (Books.core l) c d a b →
      let p := corePrice (Books.core k)
      let q := corePrice (Books.core l)
      ∃ j : Fin 8371, Nonempty (Realizes (catalogue j) (q.m.normalWeight*p.m.normalWeight)
        (fun w s => (q.m.normalWeight:ℤ)*p.readScore (Gauge.ofChange c) a w s)
        (fun w s => (p.m.normalWeight:ℤ)*q.readScore (Gauge.ofChange d) b w s))

def PriceChecks : Prop := ∀ j : Fin 8371,(catalogue j).Low ∨ (catalogue j).Priced

theorem distinct_pairs_of_catalogue (cover : PlacementCoverage) (prices : PriceChecks) :
    CorePrices.DistinctPairChecks (fun k => 4≤k.val) := by
  intro i j hi hj m hm a b ai bi c d al ed ne
  have kind (z : Fin 10) (hz : 4≤z.val) : ∃ k, Books.core k=z := by
    refine ⟨⟨z.val-4,by omega⟩,Fin.ext ?_⟩
    change 4+(z.val-4)=z.val
    omega
  obtain ⟨k,rfl⟩ := kind i hi
  obtain ⟨l,rfl⟩ := kind j hj
  obtain ⟨v,⟨h⟩⟩ := cover k l m hm ⟨a,ai⟩ ⟨b,bi⟩ c d al
  rcases prices v with low|paid
  · exact Or.inl (h.incompatible low)
  · exact Or.inr (h.price_of_priced paid ed ne)

end Levine.BookPair
