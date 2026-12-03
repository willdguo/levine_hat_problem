import Levine.BookPairPriceArithmetic.ReadyPart010
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0012
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0012_priced : (catalogue 12).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0012 (catalogue 12) (by decide +kernel)
    Endpoints.covered0012 PriceArithmetic.numeric0012

end Levine.BookPair.Verified
