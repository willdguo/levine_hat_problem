import Levine.UpperPhysical
import Levine.RankEightRealDecoder

namespace Levine.ArchivePhysical

open Anchor CutSpace QuotientBridge SpaceCensus

/-- For a normalized graph in ranks two through seven, certify its
signed record or bound every possible decoder on the visible hats. -/
def PhysicalLiftsThroughSeven : Prop :=
  ∀ r, 2≤r → r≤7 → ∀ k : Fin (Archive.count r), ∀ m, m≤30 → ∀ d : Levine.Catalogue.Diagram m,
    IsOdd d.first d.second →
    LinearMap.range (projected d.first d.second)=decode (Archive.basis r k.val) →
    Lift (LinearMap.range (cutMap d.first d.second)) (decode (Archive.basis r k.val)) →
    ∀ s∈CensusStars.signedLeaves (Archive.basis r k.val), s.Realizes d.first d.second →
      CensusStars.leafChecked s ∨ NoHighDecoder d

theorem physicalChecks_of_seven (h : PhysicalLiftsThroughSeven) : PhysicalLiftChecks := by
  intro r lo hi k m small d odd im lift s hs real
  by_cases low : r≤7
  · exact h r lo low k m small d odd im lift s hs real
  · have top : r=8 := by omega
    subst r
    have count := RankEightIdentification.roster.1
    have hk : k.val=0 := by have := k.isLt; omega
    rw [hk] at im
    exact Or.inr (noHighDecoder_of_price d _ (RankEight.Physical.price d im))

end Levine.ArchivePhysical

namespace Levine

theorem unrestrictedUpperBound_of_seven_and_books
    (graphs : ArchivePhysical.PhysicalLiftsThroughSeven)
    (mixedBooks : ∀ k∈Mixed.afterEight,Mixed.PriceAll k)
    (books : CorePrices.DistinctPairChecks (fun k => 4≤k.val)) : UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_physical_checks (ArchivePhysical.physicalChecks_of_seven graphs) mixedBooks books

end Levine
