import Levine.BookPairPriceArithmetic.ReadyPart010
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0020
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0020_priced : (catalogue 20).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0020 (catalogue 20) (by decide +kernel)
    Endpoints.covered0020 PriceArithmetic.numeric0020

end Levine.BookPair.Verified
