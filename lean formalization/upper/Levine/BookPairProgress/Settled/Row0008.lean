import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0008
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row0008

namespace Levine.BookPair.Verified

theorem row0008_priced : (catalogue 8).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0008 (catalogue 8) (by decide +kernel)
    Endpoints.covered0008 Numeric.numeric0008

end Levine.BookPair.Verified
