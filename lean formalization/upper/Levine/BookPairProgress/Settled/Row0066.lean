import Levine.BookPairPriceChecks.Group007
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row0066

namespace Levine.BookPair.Verified

theorem row0066_priced : (catalogue 66).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0066 (catalogue 66) (by decide +kernel)
    PriceChecks.covered0066 Numeric.numeric0066

end Levine.BookPair.Verified
