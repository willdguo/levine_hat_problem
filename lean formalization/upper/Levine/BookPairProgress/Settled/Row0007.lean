import Levine.BookPairPriceArithmetic.ReadyPart004
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0007
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0007_priced : (catalogue 7).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0007 (catalogue 7) (by decide +kernel)
    Endpoints.covered0007 PriceArithmetic.numeric0007

end Levine.BookPair.Verified
