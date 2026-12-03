import Levine.BookPairPriceArithmetic.ReadyPart017
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0036
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0036_priced : (catalogue 36).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0036 (catalogue 36) (by decide +kernel)
    Endpoints.covered0036 PriceArithmetic.numeric0036

end Levine.BookPair.Verified
