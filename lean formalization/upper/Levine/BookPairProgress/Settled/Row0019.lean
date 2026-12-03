import Levine.BookPairPriceArithmetic.ReadyPart010
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0019
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0019_priced : (catalogue 19).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0019 (catalogue 19) (by decide +kernel)
    Endpoints.covered0019 PriceArithmetic.numeric0019

end Levine.BookPair.Verified
