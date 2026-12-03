import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row8131
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Orbits.Row8131.Complete

namespace Levine.BookPair.Verified

theorem row8131_priced : (catalogue 8131).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8131 (catalogue 8131) (by decide +kernel)
    Endpoints.covered8131 Orbit8131.numeric8131

end Levine.BookPair.Verified
