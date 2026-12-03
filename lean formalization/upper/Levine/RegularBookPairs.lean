import Levine.BookJoint.Complete
import Levine.BookPairCheckedPrices

namespace Levine.BookPair

/-- Every aligned placement of two of the six regular books either fails
the common baseline or admits a price for every choice of directed edges. -/
theorem regular_distinct_pairs : CorePrices.DistinctPairChecks (fun k => 4≤k.val) :=
  distinct_pairs_of_catalogue Joint.covers checked_prices

end Levine.BookPair
