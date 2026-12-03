import Levine.BookPairPriceArithmetic.Part023
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0147
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0147_priced : (catalogue 147).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0147 (catalogue 147) (by decide +kernel)
    Endpoints.covered0147 PriceArithmetic.numeric0147

end Levine.BookPair.Verified
