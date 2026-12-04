import Levine.BookPairPriceArithmetic.Part023
import Levine.BookPairPriceArithmetic.Part070
import Levine.BookPairPriceArithmetic.Part071
import Levine.BookPairPriceArithmetic.Part082
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.ResidualEndpoint0026
import Levine.BookPairProgress.ResidualEndpoint0028
import Levine.BookPairProgress.ResidualEndpoint0029
import Levine.BookPairProgress.ResidualEndpoint0091
import Levine.BookPairProgress.ResidualEndpoint0133
import Levine.BookPairProgress.ResidualEndpoint0134
import Levine.BookPairProgress.ResidualEndpoint0147
import Levine.BookPairProgress.ResidualEndpoint8148
import Levine.BookPairProgress.ResidualEndpoint8159
import Levine.BookPairProgress.ResidualEndpoint8161
import Levine.BookPairProgress.ResidualEndpoint8162
import Levine.BookPairProgress.ResidualEndpoint8171
import Levine.BookPairProgress.ResidualEndpoint8191
import Levine.BookPairProgress.ResidualEndpoint8203
import Levine.BookPairProgress.ResidualEndpoint8221
import Levine.BookPairProgress.ResidualEndpoint8264
import Levine.BookPairProgress.ResidualEndpoint8268
import Levine.BookPairProgress.ResidualEndpoint8271
import Levine.BookPairProgress.ResidualEndpoint8273
import Levine.BookPairProgress.ResidualEndpoint8274
import Levine.BookPairProgress.ResidualEndpoint8280
import Levine.BookPairProgress.ResidualSupport0026
import Levine.BookPairProgress.ResidualSupport0028
import Levine.BookPairProgress.ResidualSupport0029
import Levine.BookPairProgress.ResidualSupport0091
import Levine.BookPairProgress.ResidualSupport0133
import Levine.BookPairProgress.ResidualSupport0134

namespace Levine.BookPair.Verified.ResidualPricesExistingArithmetic

set_option maxRecDepth 65536

def rows : List (Fin 8371) :=
  [26, 28, 29, 91, 133, 134, 147, 8148, 8159, 8161, 8162, 8171, 8191, 8203, 8221, 8264, 8268, 8271, 8273, 8274, 8280]

/-- Each endpoint search and each ticket price refer to the same ledger. -/
theorem prices : AllPriced rows :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0026 (catalogue 26) (by decide +kernel)
      PriceChecks.covered0026 PriceArithmetic.numeric0026,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0028 (catalogue 28) (by decide +kernel)
      PriceChecks.covered0028 PriceArithmetic.numeric0028,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0029 (catalogue 29) (by decide +kernel)
      PriceChecks.covered0029 PriceArithmetic.numeric0029,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0091 (catalogue 91) (by decide +kernel)
      PriceChecks.covered0091 PriceArithmetic.numeric0091,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0133 (catalogue 133) (by decide +kernel)
      PriceChecks.covered0133 PriceArithmetic.numeric0133,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0134 (catalogue 134) (by decide +kernel)
      PriceChecks.covered0134 PriceArithmetic.numeric0134,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0147 (catalogue 147) (by decide +kernel)
      PriceChecks.covered0147 PriceArithmetic.numeric0147,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8148 (catalogue 8148) (by decide +kernel)
      PriceChecks.covered8148 PriceArithmetic.numeric8148,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8159 (catalogue 8159) (by decide +kernel)
      PriceChecks.covered8159 PriceArithmetic.numeric8159,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8161 (catalogue 8161) (by decide +kernel)
      PriceChecks.covered8161 PriceArithmetic.numeric8161,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8162 (catalogue 8162) (by decide +kernel)
      PriceChecks.covered8162 PriceArithmetic.numeric8162,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8171 (catalogue 8171) (by decide +kernel)
      PriceChecks.covered8171 PriceArithmetic.numeric8171,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8191 (catalogue 8191) (by decide +kernel)
      PriceChecks.covered8191 PriceArithmetic.numeric8191,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8203 (catalogue 8203) (by decide +kernel)
      PriceChecks.covered8203 PriceArithmetic.numeric8203,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8221 (catalogue 8221) (by decide +kernel)
      PriceChecks.covered8221 PriceArithmetic.numeric8221,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8264 (catalogue 8264) (by decide +kernel)
      PriceChecks.covered8264 PriceArithmetic.numeric8264,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8268 (catalogue 8268) (by decide +kernel)
      PriceChecks.covered8268 PriceArithmetic.numeric8268,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8271 (catalogue 8271) (by decide +kernel)
      PriceChecks.covered8271 PriceArithmetic.numeric8271,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8273 (catalogue 8273) (by decide +kernel)
      PriceChecks.covered8273 PriceArithmetic.numeric8273,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8274 (catalogue 8274) (by decide +kernel)
      PriceChecks.covered8274 PriceArithmetic.numeric8274,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8280 (catalogue 8280) (by decide +kernel)
      PriceChecks.covered8280 PriceArithmetic.numeric8280,
    True.intro⟩

end Levine.BookPair.Verified.ResidualPricesExistingArithmetic
