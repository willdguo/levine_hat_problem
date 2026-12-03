import Levine.BookPairPriceChecks.Group049
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row8231

namespace Levine.BookPair.Verified

theorem row8231_priced : (catalogue 8231).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8231 (catalogue 8231) (by decide +kernel)
    PriceChecks.covered8231 Numeric.numeric8231

end Levine.BookPair.Verified
