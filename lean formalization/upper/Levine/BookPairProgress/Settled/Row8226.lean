import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row8226
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row8226

namespace Levine.BookPair.Verified

theorem row8226_priced : (catalogue 8226).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8226 (catalogue 8226) (by decide +kernel)
    Endpoints.covered8226 Numeric.numeric8226

end Levine.BookPair.Verified
