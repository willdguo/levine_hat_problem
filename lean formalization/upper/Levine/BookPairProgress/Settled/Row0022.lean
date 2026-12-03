import Levine.BookPairPriceArithmetic.ReadyPart010
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0022
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0022_priced : (catalogue 22).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0022 (catalogue 22) (by decide +kernel)
    Endpoints.covered0022 PriceArithmetic.numeric0022

end Levine.BookPair.Verified
