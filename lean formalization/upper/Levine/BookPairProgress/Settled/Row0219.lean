import Levine.BookPairPriceChecks.Group015
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row0219

namespace Levine.BookPair.Verified

theorem row0219_priced : (catalogue 219).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0219 (catalogue 219) (by decide +kernel)
    PriceChecks.covered0219 Numeric.numeric0219

end Levine.BookPair.Verified
