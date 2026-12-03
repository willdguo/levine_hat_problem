import Levine.BookPairPriceArithmetic.ReadyPart017
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0034
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0034_priced : (catalogue 34).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0034 (catalogue 34) (by decide +kernel)
    Endpoints.covered0034 PriceArithmetic.numeric0034

end Levine.BookPair.Verified
