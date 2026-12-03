import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row8227
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Orbits.Row8227.Complete

namespace Levine.BookPair.Verified

theorem row8227_priced : (catalogue 8227).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8227 (catalogue 8227) (by decide +kernel)
    Endpoints.covered8227 Orbit8227.numeric8227

end Levine.BookPair.Verified
