import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0018
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row0018

namespace Levine.BookPair.Verified

theorem row0018_priced : (catalogue 18).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0018 (catalogue 18) (by decide +kernel)
    Endpoints.covered0018 Numeric.numeric0018

end Levine.BookPair.Verified
