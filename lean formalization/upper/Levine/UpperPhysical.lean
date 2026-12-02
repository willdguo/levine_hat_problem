import Levine.UpperCatalogue
import Levine.MixedAfterEight
import Levine.ArchivePhysical

namespace Levine

/-- The exceptional seven-hat graph has been excluded opposite all
five-hat types and four of the six book types. Every physical graph and
every allowed product arrow is still quantified in the three tests. -/
theorem unrestrictedUpperBound_of_physical_checks
    (graphs : ArchivePhysical.PhysicalLiftChecks)
    (mixedBooks : ∀ k∈Mixed.afterEight,Mixed.PriceAll k)
    (books : CorePrices.DistinctPairChecks (fun k => 4≤k.val)) : UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_finite (finiteUpperBound_of_familyCover (highFamilyCover_of_atlas
    (Classification.atlas_of_checks (ArchivePhysical.terminalCoverage graphs)
      (Mixed.mixedSevenExclusion_of_two_books mixedBooks) (CorePrices.productPrices_of_distinct_pairs books)
      SevenProduct.productPrices FiveHats.fiveHatAverages)))

end Levine
