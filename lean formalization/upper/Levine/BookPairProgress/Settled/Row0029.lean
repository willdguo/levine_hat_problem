import Levine.BookPairPriceArithmetic.ReadyPart011
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0029
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0029_priced : (catalogue 29).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0029 (catalogue 29) (by decide +kernel)
    Endpoints.covered0029 PriceArithmetic.numeric0029

end Levine.BookPair.Verified
