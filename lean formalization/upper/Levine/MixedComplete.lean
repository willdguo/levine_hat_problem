import Levine.MixedAfterNine
import Levine.MixedCertificates.Book5Complete

namespace Levine.Mixed

/-- The exceptional seven-hat chart cannot share a high anchor with
any other graph on the complete list of ten surviving core types. -/
theorem mixedSevenExclusion : Classification.MixedSevenExclusion :=
  mixedSevenExclusion_of_book_five Book5.all_prices

end Levine.Mixed
