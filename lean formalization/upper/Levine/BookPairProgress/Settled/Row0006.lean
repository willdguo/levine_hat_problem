import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0006
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row0006

namespace Levine.BookPair.Verified

theorem row0006_priced : (catalogue 6).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0006 (catalogue 6) (by decide +kernel)
    Endpoints.covered0006 Numeric.numeric0006

end Levine.BookPair.Verified
