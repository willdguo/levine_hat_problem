import Levine.BookPairPriceArithmetic.ReadyPart010
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0021
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0021_priced : (catalogue 21).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0021 (catalogue 21) (by decide +kernel)
    Endpoints.covered0021 PriceArithmetic.numeric0021

end Levine.BookPair.Verified
