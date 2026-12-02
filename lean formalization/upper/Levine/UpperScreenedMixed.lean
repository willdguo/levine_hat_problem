import Levine.UpperScreened
import Levine.MixedComplete

namespace Levine

/-- The exceptional seven-hat graph has now been treated against every
other type. The remaining finite arguments concern the classification of
physical graphs and the joint contributions of two regular books. -/
theorem unrestrictedUpperBound_of_remaining_charts_and_book_pairs
    (graphs : ScreenedCharts.Required)
    (books : CorePrices.DistinctPairChecks (fun k => 4 ≤ k.val)) :
    UnrestrictedUpperBound := by
  apply unrestrictedUpperBound_of_finite
  apply finiteUpperBound_of_familyCover
  apply highFamilyCover_of_atlas
  exact Classification.atlas_of_checks (ScreenedCharts.terminal graphs)
    Mixed.mixedSevenExclusion (CorePrices.productPrices_of_distinct_pairs books)
    SevenProduct.productPrices FiveHats.fiveHatAverages

end Levine
