import Levine.BookPairPriceChecks.Group026
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row0988

namespace Levine.BookPair.Verified

theorem row0988_priced : (catalogue 988).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0988 (catalogue 988) (by decide +kernel)
    PriceChecks.covered0988 Numeric.numeric0988

end Levine.BookPair.Verified
