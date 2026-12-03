import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0032
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row0032

namespace Levine.BookPair.Verified

theorem row0032_priced : (catalogue 32).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0032 (catalogue 32) (by decide +kernel)
    Endpoints.covered0032 Numeric.numeric0032

end Levine.BookPair.Verified
