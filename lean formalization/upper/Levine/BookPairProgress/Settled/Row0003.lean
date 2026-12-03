import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0003
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row0003

namespace Levine.BookPair.Verified

theorem row0003_priced : (catalogue 3).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0003 (catalogue 3) (by decide +kernel)
    Endpoints.covered0003 Numeric.numeric0003

end Levine.BookPair.Verified
