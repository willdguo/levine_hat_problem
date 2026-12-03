import Levine.BookPairPriceArithmetic.ReadyPart022
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0134
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0134_priced : (catalogue 134).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0134 (catalogue 134) (by decide +kernel)
    Endpoints.covered0134 PriceArithmetic.numeric0134

end Levine.BookPair.Verified
