import Levine.BookPairPriceArithmetic.ReadyPart011
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0025
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0025_priced : (catalogue 25).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0025 (catalogue 25) (by decide +kernel)
    Endpoints.covered0025 PriceArithmetic.numeric0025

end Levine.BookPair.Verified
