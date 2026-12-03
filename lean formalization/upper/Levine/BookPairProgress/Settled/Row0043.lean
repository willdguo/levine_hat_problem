import Levine.BookPairPriceArithmetic.ReadyPart017
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0043
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0043_priced : (catalogue 43).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0043 (catalogue 43) (by decide +kernel)
    Endpoints.covered0043 PriceArithmetic.numeric0043

end Levine.BookPair.Verified
