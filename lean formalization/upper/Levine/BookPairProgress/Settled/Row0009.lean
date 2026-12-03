import Levine.BookPairPriceArithmetic.ReadyPart010
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0009
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0009_priced : (catalogue 9).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0009 (catalogue 9) (by decide +kernel)
    Endpoints.covered0009 PriceArithmetic.numeric0009

end Levine.BookPair.Verified
