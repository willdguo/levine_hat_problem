import Levine.BookPairPriceChecks.Group047
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row8228

namespace Levine.BookPair.Verified

theorem row8228_priced : (catalogue 8228).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8228 (catalogue 8228) (by decide +kernel)
    PriceChecks.covered8228 Numeric.numeric8228

end Levine.BookPair.Verified
