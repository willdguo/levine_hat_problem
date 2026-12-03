import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0004
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Orbits.Row0004.Complete

namespace Levine.BookPair.Verified

theorem row0004_priced : (catalogue 4).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0004 (catalogue 4) (by decide +kernel)
    Endpoints.covered0004 Orbit0004.numeric0004

end Levine.BookPair.Verified
