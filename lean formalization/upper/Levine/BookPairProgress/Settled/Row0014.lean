import Levine.BookPairPriceArithmetic.Part006
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0014
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0014_priced : (catalogue 14).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0014 (catalogue 14) (by decide +kernel)
    Endpoints.covered0014 PriceArithmetic.numeric0014

end Levine.BookPair.Verified
