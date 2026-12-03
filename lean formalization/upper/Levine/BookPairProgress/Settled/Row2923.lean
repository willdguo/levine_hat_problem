import Levine.BookPairPriceChecks.Group037
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row2923

namespace Levine.BookPair.Verified

theorem row2923_priced : (catalogue 2923).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2923 (catalogue 2923) (by decide +kernel)
    PriceChecks.covered2923 Numeric.numeric2923

end Levine.BookPair.Verified
