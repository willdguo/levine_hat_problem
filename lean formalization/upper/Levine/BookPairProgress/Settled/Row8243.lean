import Levine.BookPairPriceChecks.Group050
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row8243

namespace Levine.BookPair.Verified

theorem row8243_priced : (catalogue 8243).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8243 (catalogue 8243) (by decide +kernel)
    PriceChecks.covered8243 Numeric.numeric8243

end Levine.BookPair.Verified
