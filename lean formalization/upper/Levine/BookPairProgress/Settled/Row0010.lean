import Levine.BookPairPriceArithmetic.ReadyPart010
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0010
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0010_priced : (catalogue 10).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0010 (catalogue 10) (by decide +kernel)
    Endpoints.covered0010 PriceArithmetic.numeric0010

end Levine.BookPair.Verified
