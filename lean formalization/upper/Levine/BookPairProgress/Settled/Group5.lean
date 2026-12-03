import Levine.BookPairPriceChecks.Group043
import Levine.BookPairPriceChecks.Group047
import Levine.BookPairPriceChecks.Group048
import Levine.BookPairPriceChecks.Group049
import Levine.BookPairPriceChecks.Group050
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row8131
import Levine.BookPairProgress.EndpointRows.Row8133
import Levine.BookPairProgress.EndpointRows.Row8136
import Levine.BookPairProgress.EndpointRows.Row8225
import Levine.BookPairProgress.EndpointRows.Row8226
import Levine.BookPairProgress.EndpointRows.Row8227
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row8133
import Levine.BookPairProgress.Numbers.Row8136
import Levine.BookPairProgress.Numbers.Row8145
import Levine.BookPairProgress.Numbers.Row8225
import Levine.BookPairProgress.Numbers.Row8226
import Levine.BookPairProgress.Numbers.Row8228
import Levine.BookPairProgress.Numbers.Row8229
import Levine.BookPairProgress.Numbers.Row8230
import Levine.BookPairProgress.Numbers.Row8231
import Levine.BookPairProgress.Numbers.Row8243
import Levine.BookPairProgress.Orbits.Row8131.Complete
import Levine.BookPairProgress.Orbits.Row8227.Complete

namespace Levine.BookPair.Verified.SettledGroup5

private theorem row8131_priced : (catalogue 8131).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8131 (catalogue 8131) (by decide +kernel)
    Endpoints.covered8131 Orbit8131.numeric8131

private theorem row8133_priced : (catalogue 8133).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8133 (catalogue 8133) (by decide +kernel)
    Endpoints.covered8133 Numeric.numeric8133

private theorem row8136_priced : (catalogue 8136).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8136 (catalogue 8136) (by decide +kernel)
    Endpoints.covered8136 Numeric.numeric8136

private theorem row8145_priced : (catalogue 8145).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8145 (catalogue 8145) (by decide +kernel)
    PriceChecks.covered8145 Numeric.numeric8145

private theorem row8225_priced : (catalogue 8225).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8225 (catalogue 8225) (by decide +kernel)
    Endpoints.covered8225 Numeric.numeric8225

private theorem row8226_priced : (catalogue 8226).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8226 (catalogue 8226) (by decide +kernel)
    Endpoints.covered8226 Numeric.numeric8226

private theorem row8227_priced : (catalogue 8227).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8227 (catalogue 8227) (by decide +kernel)
    Endpoints.covered8227 Orbit8227.numeric8227

private theorem row8228_priced : (catalogue 8228).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8228 (catalogue 8228) (by decide +kernel)
    PriceChecks.covered8228 Numeric.numeric8228

private theorem row8229_priced : (catalogue 8229).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8229 (catalogue 8229) (by decide +kernel)
    PriceChecks.covered8229 Numeric.numeric8229

private theorem row8230_priced : (catalogue 8230).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8230 (catalogue 8230) (by decide +kernel)
    PriceChecks.covered8230 Numeric.numeric8230

private theorem row8231_priced : (catalogue 8231).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8231 (catalogue 8231) (by decide +kernel)
    PriceChecks.covered8231 Numeric.numeric8231

private theorem row8243_priced : (catalogue 8243).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8243 (catalogue 8243) (by decide +kernel)
    PriceChecks.covered8243 Numeric.numeric8243

def rows : List (Fin 8371) := [8131,8133,8136,8145,8225,8226,8227,8228,8229,8230,8231,8243]

theorem prices : AllPriced rows :=
  ⟨row8131_priced, row8133_priced, row8136_priced, row8145_priced, row8225_priced, row8226_priced, row8227_priced, row8228_priced, row8229_priced, row8230_priced, row8231_priced, row8243_priced, True.intro⟩

end Levine.BookPair.Verified.SettledGroup5
