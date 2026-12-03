import Levine.BookPairProgress.RemainingPrices
import Levine.BookPairProgress.CompletedPlacements

namespace Levine.BookPair.Verified

/-- Once the listed prices have been supplied, the joint price bound holds
for every compatible pair among the six regular books. -/
theorem distinct_pairs_of_remaining_prices
    (prices : ∀ j : Fin 8371, j ∈ unpricedDiagrams →
      (catalogue j).Low ∨ (catalogue j).Priced) :
    CorePrices.DistinctPairChecks (fun k => 4 ≤ k.val) := by
  apply distinct_pairs_of_catalogue regular_placement_coverage
  intro j
  by_cases h : j ∈ unpricedDiagrams
  · exact prices j h
  · exact priced_or_low_outside j h

end Levine.BookPair.Verified
