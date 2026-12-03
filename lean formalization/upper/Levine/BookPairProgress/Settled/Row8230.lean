import Levine.BookPairPriceChecks.Group047
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row8230

namespace Levine.BookPair.Verified

theorem row8230_priced : (catalogue 8230).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8230 (catalogue 8230) (by decide +kernel)
    PriceChecks.covered8230 Numeric.numeric8230

end Levine.BookPair.Verified
