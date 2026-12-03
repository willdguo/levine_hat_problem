import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0041
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row0041

namespace Levine.BookPair.Verified

theorem row0041_priced : (catalogue 41).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0041 (catalogue 41) (by decide +kernel)
    Endpoints.covered0041 Numeric.numeric0041

end Levine.BookPair.Verified
