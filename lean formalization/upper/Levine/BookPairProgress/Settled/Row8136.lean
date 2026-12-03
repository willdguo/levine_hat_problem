import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row8136
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row8136

namespace Levine.BookPair.Verified

theorem row8136_priced : (catalogue 8136).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8136 (catalogue 8136) (by decide +kernel)
    Endpoints.covered8136 Numeric.numeric8136

end Levine.BookPair.Verified
