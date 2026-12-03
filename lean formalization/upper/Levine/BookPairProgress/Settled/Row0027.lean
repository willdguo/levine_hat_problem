import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0027
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row0027

namespace Levine.BookPair.Verified

theorem row0027_priced : (catalogue 27).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0027 (catalogue 27) (by decide +kernel)
    Endpoints.covered0027 Numeric.numeric0027

end Levine.BookPair.Verified
