import Levine.BookPairPriceArithmetic.ReadyPart011
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0028
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0028_priced : (catalogue 28).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0028 (catalogue 28) (by decide +kernel)
    Endpoints.covered0028 PriceArithmetic.numeric0028

end Levine.BookPair.Verified
