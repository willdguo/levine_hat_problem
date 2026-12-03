import Levine.BookPairPriceArithmetic.ReadyPart017
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0038
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0038_priced : (catalogue 38).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0038 (catalogue 38) (by decide +kernel)
    Endpoints.covered0038 PriceArithmetic.numeric0038

end Levine.BookPair.Verified
