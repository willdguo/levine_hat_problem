import Levine.Upper
import Levine.BookPairCoverage

namespace Levine

/-- The book-pair hypothesis can be supplied by two certificates. The
first places every physical pair in the finite catalogue. The second
checks its price there, including every choice of the eight added edges. -/
theorem unrestrictedUpperBound_of_catalogue_checks
    (graphs : VisibleCensus.RankedGraphCheck)
    (mixedBooks : ∀ k ∈ Mixed.remainingBookTypes, Mixed.PriceAll k)
    (placement : BookPair.PlacementCoverage) (prices : BookPair.PriceChecks) :
    UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_census_and_books graphs mixedBooks
    (BookPair.distinct_pairs_of_catalogue placement prices)

end Levine
