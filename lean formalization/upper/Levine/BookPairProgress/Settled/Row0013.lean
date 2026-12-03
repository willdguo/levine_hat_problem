import Levine.BookPairPriceArithmetic.ReadyPart010
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0013
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0013_priced : (catalogue 13).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0013 (catalogue 13) (by decide +kernel)
    Endpoints.covered0013 PriceArithmetic.numeric0013

end Levine.BookPair.Verified
