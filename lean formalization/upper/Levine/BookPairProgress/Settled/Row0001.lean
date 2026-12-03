import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0001
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Orbits.Row0001.Complete

namespace Levine.BookPair.Verified

theorem row0001_priced : (catalogue 1).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0001 (catalogue 1) (by decide +kernel)
    Endpoints.covered0001 Orbit0001.numeric0001

end Levine.BookPair.Verified
