import Levine.BookPairPriceChecks.Group048
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row8229

namespace Levine.BookPair.Verified

theorem row8229_priced : (catalogue 8229).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8229 (catalogue 8229) (by decide +kernel)
    PriceChecks.covered8229 Numeric.numeric8229

end Levine.BookPair.Verified
