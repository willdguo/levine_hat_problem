import Levine.BookPairPriceArithmetic.Part029
import Levine.BookPairPriceChecks.Group011
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0150_priced : (catalogue 150).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0150 (catalogue 150) (by decide +kernel)
    PriceChecks.covered0150 PriceArithmetic.numeric0150

end Levine.BookPair.Verified
