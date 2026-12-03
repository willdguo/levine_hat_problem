import Levine.BookPairPriceArithmetic.ReadyPart017
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0044
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0044_priced : (catalogue 44).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0044 (catalogue 44) (by decide +kernel)
    Endpoints.covered0044 PriceArithmetic.numeric0044

end Levine.BookPair.Verified
