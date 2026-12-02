import Levine.Game
import Levine.RankedCensus
import Levine.BookPairs
import Levine.MixedFamilies

namespace Levine

/-- The bounded searches may discard bipartite graphs and graphs
outside the required rank range. Both product searches may restrict to
arrows with two distinct endpoints, including when the true game has
tied scores. Each argument below is a remaining proof obligation. -/
theorem unrestrictedUpperBound_of_search_checks
    (graphs : VisibleCensus.RankedGraphCheck)
    (mixedBooks : ∀ k : Fin 10, 4≤k.val → Mixed.PriceAll k)
    (books : CorePrices.DistinctPairChecks (fun k => 4≤k.val))
    (seven : CorePrices.DistinctPairChecks (fun k => k=0))
    (five : Classification.FiveHatAverages) : UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_finite (finiteUpperBound_of_familyCover (highFamilyCover_of_atlas
    (Classification.atlas_of_checks (VisibleCensus.terminalCoverage_of_ranked graphs)
      (Mixed.mixedSevenExclusion_of_books mixedBooks) (CorePrices.productPrices_of_distinct_pairs books)
      (CorePrices.productPrices_of_distinct_pairs seven) five)))

end Levine
