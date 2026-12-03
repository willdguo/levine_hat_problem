import Levine.BookPairPriceArithmetic.ReadyPart017
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0039
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0039_priced : (catalogue 39).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0039 (catalogue 39) (by decide +kernel)
    Endpoints.covered0039 PriceArithmetic.numeric0039

end Levine.BookPair.Verified
