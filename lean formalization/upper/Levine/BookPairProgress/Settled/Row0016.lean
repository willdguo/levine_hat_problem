import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0016
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row0016

namespace Levine.BookPair.Verified

theorem row0016_priced : (catalogue 16).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0016 (catalogue 16) (by decide +kernel)
    Endpoints.covered0016 Numeric.numeric0016

end Levine.BookPair.Verified
