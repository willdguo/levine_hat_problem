import Levine.BookPairPriceArithmetic.ReadyPart017
import Levine.BookPairPriceArithmetic.ReadyPart022
import Levine.BookPairPriceChecks.Group007
import Levine.BookPairPriceChecks.Group009
import Levine.BookPairPriceChecks.Group011
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0038
import Levine.BookPairProgress.EndpointRows.Row0039
import Levine.BookPairProgress.EndpointRows.Row0040
import Levine.BookPairProgress.EndpointRows.Row0041
import Levine.BookPairProgress.EndpointRows.Row0042
import Levine.BookPairProgress.EndpointRows.Row0043
import Levine.BookPairProgress.EndpointRows.Row0044
import Levine.BookPairProgress.EndpointRows.Row0091
import Levine.BookPairProgress.EndpointRows.Row0133
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row0041
import Levine.BookPairProgress.Numbers.Row0066
import Levine.BookPairProgress.Numbers.Row0098
import Levine.BookPairProgress.Numbers.Row0130

namespace Levine.BookPair.Verified.SettledGroup3

private theorem row0038_priced : (catalogue 38).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0038 (catalogue 38) (by decide +kernel)
    Endpoints.covered0038 PriceArithmetic.numeric0038

private theorem row0039_priced : (catalogue 39).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0039 (catalogue 39) (by decide +kernel)
    Endpoints.covered0039 PriceArithmetic.numeric0039

private theorem row0040_priced : (catalogue 40).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0040 (catalogue 40) (by decide +kernel)
    Endpoints.covered0040 PriceArithmetic.numeric0040

private theorem row0041_priced : (catalogue 41).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0041 (catalogue 41) (by decide +kernel)
    Endpoints.covered0041 Numeric.numeric0041

private theorem row0042_priced : (catalogue 42).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0042 (catalogue 42) (by decide +kernel)
    Endpoints.covered0042 PriceArithmetic.numeric0042

private theorem row0043_priced : (catalogue 43).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0043 (catalogue 43) (by decide +kernel)
    Endpoints.covered0043 PriceArithmetic.numeric0043

private theorem row0044_priced : (catalogue 44).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0044 (catalogue 44) (by decide +kernel)
    Endpoints.covered0044 PriceArithmetic.numeric0044

private theorem row0066_priced : (catalogue 66).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0066 (catalogue 66) (by decide +kernel)
    PriceChecks.covered0066 Numeric.numeric0066

private theorem row0091_priced : (catalogue 91).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0091 (catalogue 91) (by decide +kernel)
    Endpoints.covered0091 PriceArithmetic.numeric0091

private theorem row0098_priced : (catalogue 98).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0098 (catalogue 98) (by decide +kernel)
    PriceChecks.covered0098 Numeric.numeric0098

private theorem row0130_priced : (catalogue 130).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0130 (catalogue 130) (by decide +kernel)
    PriceChecks.covered0130 Numeric.numeric0130

private theorem row0133_priced : (catalogue 133).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0133 (catalogue 133) (by decide +kernel)
    Endpoints.covered0133 PriceArithmetic.numeric0133

def rows : List (Fin 8371) := [38,39,40,41,42,43,44,66,91,98,130,133]

theorem prices : AllPriced rows :=
  ⟨row0038_priced, row0039_priced, row0040_priced, row0041_priced, row0042_priced, row0043_priced, row0044_priced, row0066_priced, row0091_priced, row0098_priced, row0130_priced, row0133_priced, True.intro⟩

end Levine.BookPair.Verified.SettledGroup3
