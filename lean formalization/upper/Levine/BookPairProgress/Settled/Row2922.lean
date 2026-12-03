import Levine.BookPairPriceChecks.Group036
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Orbits.Row2922.Complete

namespace Levine.BookPair.Verified

theorem row2922_priced : (catalogue 2922).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2922 (catalogue 2922) (by decide +kernel)
    PriceChecks.covered2922 Orbit2922.numeric2922

end Levine.BookPair.Verified
