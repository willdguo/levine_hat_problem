import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row8225
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row8225

namespace Levine.BookPair.Verified

theorem row8225_priced : (catalogue 8225).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8225 (catalogue 8225) (by decide +kernel)
    Endpoints.covered8225 Numeric.numeric8225

end Levine.BookPair.Verified
