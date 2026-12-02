import Levine.ArchivePhysical
import Levine.ArchivePriceChange

namespace Levine.ArchivePhysical

/-- The public finite graph assumption follows from checking the
realizable signed physical lifts of the published quotient rows. -/
theorem rankedGraphCheck (certificates : NormalizedPrices) : VisibleCensus.RankedGraphCheck :=
  ranked_of_prices representatives certificates

end Levine.ArchivePhysical

namespace Levine

theorem unrestrictedUpperBound_of_archived_prices
    (graphs : ArchivePhysical.NormalizedPrices)
    (mixedBooks : ∀ k ∈ Mixed.remainingBookTypes, Mixed.PriceAll k)
    (books : CorePrices.DistinctPairChecks (fun k => 4 ≤ k.val)) : UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_census_and_books (ArchivePhysical.rankedGraphCheck graphs) mixedBooks books

end Levine
