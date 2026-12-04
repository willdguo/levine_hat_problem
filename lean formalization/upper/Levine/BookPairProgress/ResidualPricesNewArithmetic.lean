import Levine.BookPairPriceChecks.Group007
import Levine.BookPairPriceChecks.Group009
import Levine.BookPairPriceChecks.Group011
import Levine.BookPairPriceChecks.Group014
import Levine.BookPairPriceChecks.Group015
import Levine.BookPairPriceChecks.Group016
import Levine.BookPairPriceChecks.Group026
import Levine.BookPairPriceChecks.Group036
import Levine.BookPairPriceChecks.Group037
import Levine.BookPairPriceChecks.Group043
import Levine.BookPairPriceChecks.Group048
import Levine.BookPairPriceChecks.Group049
import Levine.BookPairPriceChecks.Group050
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.ResidualEndpoint0025
import Levine.BookPairProgress.ResidualEndpoint0027
import Levine.BookPairProgress.ResidualEndpoint8136
import Levine.BookPairProgress.ResidualEndpoint8225
import Levine.BookPairProgress.ResidualEndpoint8226
import Levine.BookPairProgress.ResidualSupport0025
import Levine.BookPairProgress.ResidualSupport0027
import Levine.BookPairProgress.ResidualSupport0066
import Levine.BookPairProgress.ResidualSupport0098
import Levine.BookPairProgress.ResidualSupport0130
import Levine.BookPairProgress.ResidualSupport0150
import Levine.BookPairProgress.ResidualSupport0199
import Levine.BookPairProgress.ResidualSupport0211
import Levine.BookPairProgress.ResidualSupport0218
import Levine.BookPairProgress.ResidualSupport0219
import Levine.BookPairProgress.ResidualSupport0233
import Levine.BookPairProgress.ResidualSupport0238
import Levine.BookPairProgress.ResidualSupport0988
import Levine.BookPairProgress.ResidualSupport2922
import Levine.BookPairProgress.ResidualSupport2923
import Levine.BookPairProgress.ResidualSupport8136
import Levine.BookPairProgress.ResidualSupport8145
import Levine.BookPairProgress.ResidualSupport8225
import Levine.BookPairProgress.ResidualSupport8226
import Levine.BookPairProgress.ResidualSupport8229
import Levine.BookPairProgress.ResidualSupport8231
import Levine.BookPairProgress.ResidualSupport8243

namespace Levine.BookPair.Verified.ResidualPricesNewArithmetic

set_option maxRecDepth 65536

def rows : List (Fin 8371) :=
  [25, 27, 66, 98, 130, 150, 199, 211, 218, 219, 233, 238, 988, 2922, 2923, 8136, 8145, 8225, 8226, 8229, 8231, 8243]

/-- Each endpoint search and each ticket price refer to the same ledger. -/
theorem prices : AllPriced rows :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0025 (catalogue 25) (by decide +kernel)
      PriceChecks.covered0025 PriceArithmetic.numeric0025,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0027 (catalogue 27) (by decide +kernel)
      PriceChecks.covered0027 PriceArithmetic.numeric0027,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0066 (catalogue 66) (by decide +kernel)
      PriceChecks.covered0066 PriceArithmetic.numeric0066,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0098 (catalogue 98) (by decide +kernel)
      PriceChecks.covered0098 PriceArithmetic.numeric0098,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0130 (catalogue 130) (by decide +kernel)
      PriceChecks.covered0130 PriceArithmetic.numeric0130,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0150 (catalogue 150) (by decide +kernel)
      PriceChecks.covered0150 PriceArithmetic.numeric0150,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0199 (catalogue 199) (by decide +kernel)
      PriceChecks.covered0199 PriceArithmetic.numeric0199,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0211 (catalogue 211) (by decide +kernel)
      PriceChecks.covered0211 PriceArithmetic.numeric0211,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0218 (catalogue 218) (by decide +kernel)
      PriceChecks.covered0218 PriceArithmetic.numeric0218,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0219 (catalogue 219) (by decide +kernel)
      PriceChecks.covered0219 PriceArithmetic.numeric0219,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0233 (catalogue 233) (by decide +kernel)
      PriceChecks.covered0233 PriceArithmetic.numeric0233,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0238 (catalogue 238) (by decide +kernel)
      PriceChecks.covered0238 PriceArithmetic.numeric0238,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0988 (catalogue 988) (by decide +kernel)
      PriceChecks.covered0988 PriceArithmetic.numeric0988,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2922 (catalogue 2922) (by decide +kernel)
      PriceChecks.covered2922 PriceArithmetic.numeric2922,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2923 (catalogue 2923) (by decide +kernel)
      PriceChecks.covered2923 PriceArithmetic.numeric2923,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8136 (catalogue 8136) (by decide +kernel)
      PriceChecks.covered8136 PriceArithmetic.numeric8136,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8145 (catalogue 8145) (by decide +kernel)
      PriceChecks.covered8145 PriceArithmetic.numeric8145,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8225 (catalogue 8225) (by decide +kernel)
      PriceChecks.covered8225 PriceArithmetic.numeric8225,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8226 (catalogue 8226) (by decide +kernel)
      PriceChecks.covered8226 PriceArithmetic.numeric8226,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8229 (catalogue 8229) (by decide +kernel)
      PriceChecks.covered8229 PriceArithmetic.numeric8229,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8231 (catalogue 8231) (by decide +kernel)
      PriceChecks.covered8231 PriceArithmetic.numeric8231,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8243 (catalogue 8243) (by decide +kernel)
      PriceChecks.covered8243 PriceArithmetic.numeric8243,
    True.intro⟩

end Levine.BookPair.Verified.ResidualPricesNewArithmetic
