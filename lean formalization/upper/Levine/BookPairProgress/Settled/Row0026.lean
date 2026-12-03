import Levine.BookPairPriceArithmetic.ReadyPart011
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0026
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0026_priced : (catalogue 26).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0026 (catalogue 26) (by decide +kernel)
    Endpoints.covered0026 PriceArithmetic.numeric0026

end Levine.BookPair.Verified
