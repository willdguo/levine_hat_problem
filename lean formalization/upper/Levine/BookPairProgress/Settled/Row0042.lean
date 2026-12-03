import Levine.BookPairPriceArithmetic.ReadyPart017
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0042
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0042_priced : (catalogue 42).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0042 (catalogue 42) (by decide +kernel)
    Endpoints.covered0042 PriceArithmetic.numeric0042

end Levine.BookPair.Verified
