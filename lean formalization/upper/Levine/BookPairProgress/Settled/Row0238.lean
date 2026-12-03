import Levine.BookPairPriceChecks.Group016
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row0238

namespace Levine.BookPair.Verified

theorem row0238_priced : (catalogue 238).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0238 (catalogue 238) (by decide +kernel)
    PriceChecks.covered0238 Numeric.numeric0238

end Levine.BookPair.Verified
