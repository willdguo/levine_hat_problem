import Levine.BookPairPriceArithmetic.ReadyPart017
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0037
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0037_priced : (catalogue 37).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0037 (catalogue 37) (by decide +kernel)
    Endpoints.covered0037 PriceArithmetic.numeric0037

end Levine.BookPair.Verified
