import Levine.BookPairPriceArithmetic.ReadyPart022
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0091
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0091_priced : (catalogue 91).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0091 (catalogue 91) (by decide +kernel)
    Endpoints.covered0091 PriceArithmetic.numeric0091

end Levine.BookPair.Verified
