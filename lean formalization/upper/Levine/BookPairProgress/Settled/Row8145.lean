import Levine.BookPairPriceChecks.Group043
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row8145

namespace Levine.BookPair.Verified

theorem row8145_priced : (catalogue 8145).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8145 (catalogue 8145) (by decide +kernel)
    PriceChecks.covered8145 Numeric.numeric8145

end Levine.BookPair.Verified
