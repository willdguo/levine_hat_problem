import Levine.BookPairPriceArithmetic.Part029
import Levine.BookPairPriceChecks.Group014
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0218_priced : (catalogue 218).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0218 (catalogue 218) (by decide +kernel)
    PriceChecks.covered0218 PriceArithmetic.numeric0218

end Levine.BookPair.Verified
