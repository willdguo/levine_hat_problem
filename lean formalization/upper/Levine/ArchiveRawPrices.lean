import Levine.RawPhysical.Complete
import Levine.UpperSeven

/-! A surviving signed record of the original physical enumeration can
be used directly at a normalized graph. Its checked change of coordinates
and relabeling identify a member of the published 477-record list. -/

namespace Levine.RawPhysical

open Anchor CutSpace FiniteGame GraphRelabel QuotientBridge SpaceCensus ArchivePhysical
open private compose from Levine.CensusPruning

def Listed {m : ℕ} (i j : Point → Fin m) : Prop :=
  ∃ k : Fin 2973, ∃ c : Change,(source k.val).Realizes (c.head i j) (c.head j i)

theorem to_published {m : ℕ} {i j : Point → Fin m} (raw : Listed i j) : VisibleCensus.Listed i j := by
  obtain ⟨k,c,real⟩ := raw
  obtain ⟨t,mem,⟨move⟩⟩ := published k
  have placed := move.realizes _ _ real
  obtain ⟨d,hd⟩ := compose c move.change
  exact ⟨t,mem,d,by rw [hd,hd]; exact placed⟩

def PricesThroughSeven : Prop :=
  ∀ r,2≤r → r≤7 → ∀ k : Fin (Archive.count r), ∀ m,m≤30 → ∀ d : Levine.Catalogue.Diagram m,
    IsOdd d.first d.second →
    LinearMap.range (projected d.first d.second)=decode (Archive.basis r k.val) →
    Lift (LinearMap.range (cutMap d.first d.second)) (decode (Archive.basis r k.val)) →
    ∀ s∈CensusStars.signedLeaves (Archive.basis r k.val),s.Realizes d.first d.second →
      Listed d.first d.second ∨ ∃ w : Point → ℕ,VisibleCensus.priceCheck d w

theorem remaining_prices (h : PricesThroughSeven) : RankEight.PricesThroughSeven := by
  intro r lo hi k m size d odd im lift s mem real
  exact (h r lo hi k m size d odd im lift s mem real).imp_left to_published

end Levine.RawPhysical

namespace Levine

theorem unrestrictedUpperBound_of_raw_prices
    (graphs : RawPhysical.PricesThroughSeven)
    (mixedBooks : ∀ k∈Mixed.afterEight,Mixed.PriceAll k)
    (books : CorePrices.DistinctPairChecks (fun k => 4≤k.val)) : UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_finite (finiteUpperBound_of_familyCover (highFamilyCover_of_atlas
    (Classification.atlas_of_checks
      (VisibleCensus.terminalCoverage_of_ranked (RankEight.rankedGraphCheck (RawPhysical.remaining_prices graphs)))
      (Mixed.mixedSevenExclusion_of_two_books mixedBooks) (CorePrices.productPrices_of_distinct_pairs books)
      SevenProduct.productPrices FiveHats.fiveHatAverages)))

end Levine
