import Levine.BookPairPriceArithmetic.Part029
import Levine.BookPairPriceChecks.Group014
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0211_priced : (catalogue 211).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0211 (catalogue 211) (by decide +kernel)
    PriceChecks.covered0211 PriceArithmetic.numeric0211

end Levine.BookPair.Verified
