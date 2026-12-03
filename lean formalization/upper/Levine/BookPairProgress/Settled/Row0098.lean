import Levine.BookPairPriceChecks.Group009
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row0098

namespace Levine.BookPair.Verified

theorem row0098_priced : (catalogue 98).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0098 (catalogue 98) (by decide +kernel)
    PriceChecks.covered0098 Numeric.numeric0098

end Levine.BookPair.Verified
