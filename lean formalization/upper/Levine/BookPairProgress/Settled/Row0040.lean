import Levine.BookPairPriceArithmetic.ReadyPart017
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0040
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0040_priced : (catalogue 40).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0040 (catalogue 40) (by decide +kernel)
    Endpoints.covered0040 PriceArithmetic.numeric0040

end Levine.BookPair.Verified
