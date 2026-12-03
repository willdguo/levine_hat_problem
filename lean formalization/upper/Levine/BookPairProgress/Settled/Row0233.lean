import Levine.BookPairPriceChecks.Group016
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row0233

namespace Levine.BookPair.Verified

theorem row0233_priced : (catalogue 233).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0233 (catalogue 233) (by decide +kernel)
    PriceChecks.covered0233 Numeric.numeric0233

end Levine.BookPair.Verified
