import Levine.BookPairPriceArithmetic.ReadyPart010
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0017
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0017_priced : (catalogue 17).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0017 (catalogue 17) (by decide +kernel)
    Endpoints.covered0017 PriceArithmetic.numeric0017

end Levine.BookPair.Verified
