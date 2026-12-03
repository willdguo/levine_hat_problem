import Levine.BookPairPriceChecks.Group011
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row0130

namespace Levine.BookPair.Verified

theorem row0130_priced : (catalogue 130).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0130 (catalogue 130) (by decide +kernel)
    PriceChecks.covered0130 Numeric.numeric0130

end Levine.BookPair.Verified
