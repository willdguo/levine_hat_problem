import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row8133
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row8133

namespace Levine.BookPair.Verified

theorem row8133_priced : (catalogue 8133).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8133 (catalogue 8133) (by decide +kernel)
    Endpoints.covered8133 Numeric.numeric8133

end Levine.BookPair.Verified
