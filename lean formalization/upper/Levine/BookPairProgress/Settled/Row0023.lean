import Levine.BookPairPriceArithmetic.ReadyPart010
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0023
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0023_priced : (catalogue 23).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0023 (catalogue 23) (by decide +kernel)
    Endpoints.covered0023 PriceArithmetic.numeric0023

end Levine.BookPair.Verified
