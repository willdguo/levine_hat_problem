import Levine.UpperSeven
import Levine.MixedComplete

namespace Levine

/-- The mixed exceptional-graph cases have been discharged for all nine
other core types. The two remaining inputs are the census of physical
graphs in ranks two through seven and the regular book products. -/
theorem unrestrictedUpperBound_of_graphs_and_regular_books
    (graphs : ArchivePhysical.PhysicalLiftsThroughSeven)
    (books : CorePrices.DistinctPairChecks (fun k => 4≤k.val)) : UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_finite (finiteUpperBound_of_familyCover (highFamilyCover_of_atlas
    (Classification.atlas_of_checks
      (ArchivePhysical.terminalCoverage (ArchivePhysical.physicalChecks_of_seven graphs))
      Mixed.mixedSevenExclusion (CorePrices.productPrices_of_distinct_pairs books)
      SevenProduct.productPrices FiveHats.fiveHatAverages)))

end Levine
