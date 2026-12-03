import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0000
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row0000

namespace Levine.BookPair.Verified

theorem row0000_priced : (catalogue 0).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0000 (catalogue 0) (by decide +kernel)
    Endpoints.covered0000 Numeric.numeric0000

end Levine.BookPair.Verified
