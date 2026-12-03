import Levine.BookPairPriceArithmetic.Part029
import Levine.BookPairPriceChecks.Group014
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0199_priced : (catalogue 199).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0199 (catalogue 199) (by decide +kernel)
    PriceChecks.covered0199 PriceArithmetic.numeric0199

end Levine.BookPair.Verified
