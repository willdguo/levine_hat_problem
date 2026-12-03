import Levine.BookPairPriceArithmetic.ReadyPart004
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0002
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0002_priced : (catalogue 2).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0002 (catalogue 2) (by decide +kernel)
    Endpoints.covered0002 PriceArithmetic.numeric0002

end Levine.BookPair.Verified
