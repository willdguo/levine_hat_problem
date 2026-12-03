import Levine.BookPairPriceArithmetic.ReadyPart010
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0011
import Levine.BookPairProgress.Lists

namespace Levine.BookPair.Verified

theorem row0011_priced : (catalogue 11).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0011 (catalogue 11) (by decide +kernel)
    Endpoints.covered0011 PriceArithmetic.numeric0011

end Levine.BookPair.Verified
