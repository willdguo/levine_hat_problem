import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0024
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row0024

namespace Levine.BookPair.Verified

theorem row0024_priced : (catalogue 24).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0024 (catalogue 24) (by decide +kernel)
    Endpoints.covered0024 Numeric.numeric0024

end Levine.BookPair.Verified
