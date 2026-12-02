import Levine.RankEightPhysical

/-! The remaining finite exterior-price obligation is now confined to
the normalized graphs in quotient ranks two through seven. -/

namespace Levine.RankEight

open Anchor CutSpace QuotientBridge SpaceCensus ArchivePhysical

/-- Every common rational decoder on the visible hats has an exterior
of expectation at most 16/5 when the quotient rank is eight. -/
theorem noHighDecoder {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (rank : Module.finrank Bit (LinearMap.range (projected d.first d.second))=8) : NoHighDecoder d :=
  noHighDecoder_of_price d (fun _=>1) (Physical.price_of_rank d rank)

def PricesThroughSeven : Prop :=
  ∀ r,2≤r → r≤7 → ∀ k : Fin (Archive.count r), ∀ m,m≤30 → ∀ d : Levine.Catalogue.Diagram m,
    IsOdd d.first d.second →
    LinearMap.range (projected d.first d.second)=decode (Archive.basis r k.val) →
    Lift (LinearMap.range (cutMap d.first d.second)) (decode (Archive.basis r k.val)) →
    ∀ s∈CensusStars.signedLeaves (Archive.basis r k.val), s.Realizes d.first d.second →
      VisibleCensus.Listed d.first d.second ∨ ∃ w : Point→ℕ,VisibleCensus.priceCheck d w

theorem normalizedPrices (h : PricesThroughSeven) : NormalizedPrices := by
  intro r lo hi k m size d odd image lift s hs real
  by_cases small:r≤7
  · exact h r lo small k m size d odd image lift s hs real
  · have eq:r=8 := by omega
    subst r
    have single := RankEightIdentification.roster.1
    have k0 : k.val=0 := by have := k.isLt; omega
    rw [k0] at image
    exact Or.inr ⟨_,Physical.price d image⟩

theorem rankedGraphCheck (h : PricesThroughSeven) : VisibleCensus.RankedGraphCheck :=
  ArchivePhysical.rankedGraphCheck (normalizedPrices h)

end Levine.RankEight

namespace Levine

theorem unrestrictedUpperBound_of_prices_through_seven (graphs : RankEight.PricesThroughSeven)
    (mixedBooks : ∀ k ∈ Mixed.remainingBookTypes,Mixed.PriceAll k)
    (books : CorePrices.DistinctPairChecks (fun k=>4≤k.val)) : UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_archived_prices (RankEight.normalizedPrices graphs) mixedBooks books

end Levine
