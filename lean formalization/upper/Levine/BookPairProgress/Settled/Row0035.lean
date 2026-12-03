import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0035
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row0035

namespace Levine.BookPair.Verified

theorem row0035_priced : (catalogue 35).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0035 (catalogue 35) (by decide +kernel)
    Endpoints.covered0035 Numeric.numeric0035

end Levine.BookPair.Verified
