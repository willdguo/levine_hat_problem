import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0033
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row0033

namespace Levine.BookPair.Verified

theorem row0033_priced : (catalogue 33).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0033 (catalogue 33) (by decide +kernel)
    Endpoints.covered0033 Numeric.numeric0033

end Levine.BookPair.Verified
