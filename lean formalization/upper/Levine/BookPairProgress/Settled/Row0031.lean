import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0031
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row0031

namespace Levine.BookPair.Verified

theorem row0031_priced : (catalogue 31).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0031 (catalogue 31) (by decide +kernel)
    Endpoints.covered0031 Numeric.numeric0031

end Levine.BookPair.Verified
