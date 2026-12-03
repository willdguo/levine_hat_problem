import Levine.BookPairPriceArithmetic.ReadyPart022
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0133
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0133_priced : (catalogue 133).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0133 (catalogue 133) (by decide +kernel)
    Endpoints.covered0133 PriceArithmetic.numeric0133

end Levine.BookPair.Verified
