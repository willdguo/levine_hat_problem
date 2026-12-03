import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0015
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row0015

namespace Levine.BookPair.Verified

theorem row0015_priced : (catalogue 15).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0015 (catalogue 15) (by decide +kernel)
    Endpoints.covered0015 Numeric.numeric0015

end Levine.BookPair.Verified
