import Levine.BookPairPriceArithmetic.Part023
import Levine.BookPairPriceArithmetic.Part029
import Levine.BookPairPriceArithmetic.ReadyPart022
import Levine.BookPairPriceChecks.Group011
import Levine.BookPairPriceChecks.Group014
import Levine.BookPairPriceChecks.Group015
import Levine.BookPairPriceChecks.Group016
import Levine.BookPairPriceChecks.Group026
import Levine.BookPairPriceChecks.Group036
import Levine.BookPairPriceChecks.Group037
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0134
import Levine.BookPairProgress.EndpointRows.Row0147
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row0219
import Levine.BookPairProgress.Numbers.Row0233
import Levine.BookPairProgress.Numbers.Row0238
import Levine.BookPairProgress.Numbers.Row0988
import Levine.BookPairProgress.Numbers.Row2923
import Levine.BookPairProgress.Orbits.Row2922.Complete

namespace Levine.BookPair.Verified.SettledGroup4

private theorem row0134_priced : (catalogue 134).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0134 (catalogue 134) (by decide +kernel)
    Endpoints.covered0134 PriceArithmetic.numeric0134

private theorem row0147_priced : (catalogue 147).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0147 (catalogue 147) (by decide +kernel)
    Endpoints.covered0147 PriceArithmetic.numeric0147

private theorem row0150_priced : (catalogue 150).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0150 (catalogue 150) (by decide +kernel)
    PriceChecks.covered0150 PriceArithmetic.numeric0150

private theorem row0199_priced : (catalogue 199).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0199 (catalogue 199) (by decide +kernel)
    PriceChecks.covered0199 PriceArithmetic.numeric0199

private theorem row0211_priced : (catalogue 211).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0211 (catalogue 211) (by decide +kernel)
    PriceChecks.covered0211 PriceArithmetic.numeric0211

private theorem row0218_priced : (catalogue 218).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0218 (catalogue 218) (by decide +kernel)
    PriceChecks.covered0218 PriceArithmetic.numeric0218

private theorem row0219_priced : (catalogue 219).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0219 (catalogue 219) (by decide +kernel)
    PriceChecks.covered0219 Numeric.numeric0219

private theorem row0233_priced : (catalogue 233).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0233 (catalogue 233) (by decide +kernel)
    PriceChecks.covered0233 Numeric.numeric0233

private theorem row0238_priced : (catalogue 238).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0238 (catalogue 238) (by decide +kernel)
    PriceChecks.covered0238 Numeric.numeric0238

private theorem row0988_priced : (catalogue 988).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0988 (catalogue 988) (by decide +kernel)
    PriceChecks.covered0988 Numeric.numeric0988

private theorem row2922_priced : (catalogue 2922).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2922 (catalogue 2922) (by decide +kernel)
    PriceChecks.covered2922 Orbit2922.numeric2922

private theorem row2923_priced : (catalogue 2923).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2923 (catalogue 2923) (by decide +kernel)
    PriceChecks.covered2923 Numeric.numeric2923

def rows : List (Fin 8371) := [134,147,150,199,211,218,219,233,238,988,2922,2923]

theorem prices : AllPriced rows :=
  ⟨row0134_priced, row0147_priced, row0150_priced, row0199_priced, row0211_priced, row0218_priced, row0219_priced, row0233_priced, row0238_priced, row0988_priced, row2922_priced, row2923_priced, True.intro⟩

end Levine.BookPair.Verified.SettledGroup4
