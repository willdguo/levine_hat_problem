import Levine.Game
import Levine.SearchChecks
import Levine.MixedBookFourSix
import Levine.SevenProductComplete
import Levine.FiveHatThreeGraphs

/-! The upper-bound reduction after the complete five-hat and seven-hat
family proofs. The three finite statements below are still hypotheses. -/

namespace Levine

/-- If the remaining graph census and book certificates hold, then every
pair of almost-everywhere measurable strategies wins with probability at
most seven twentieths on independent infinite stacks of fair hats. -/
theorem unrestrictedUpperBound_of_census_and_books
    (graphs : VisibleCensus.RankedGraphCheck)
    (mixedBooks : ∀ k ∈ Mixed.remainingBookTypes, Mixed.PriceAll k)
    (books : CorePrices.DistinctPairChecks (fun k => 4 ≤ k.val)) : UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_finite (finiteUpperBound_of_familyCover (highFamilyCover_of_atlas
    (Classification.atlas_of_checks (VisibleCensus.terminalCoverage_of_ranked graphs)
      (Mixed.mixedSevenExclusion_of_four_books mixedBooks) (CorePrices.productPrices_of_distinct_pairs books)
      SevenProduct.productPrices FiveHats.fiveHatAverages)))

end Levine
