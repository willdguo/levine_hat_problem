import Levine.BookPairPriceArithmetic.ReadyPart011
import Levine.BookPairPriceArithmetic.ReadyPart017
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0025
import Levine.BookPairProgress.EndpointRows.Row0026
import Levine.BookPairProgress.EndpointRows.Row0027
import Levine.BookPairProgress.EndpointRows.Row0028
import Levine.BookPairProgress.EndpointRows.Row0029
import Levine.BookPairProgress.EndpointRows.Row0031
import Levine.BookPairProgress.EndpointRows.Row0032
import Levine.BookPairProgress.EndpointRows.Row0033
import Levine.BookPairProgress.EndpointRows.Row0034
import Levine.BookPairProgress.EndpointRows.Row0035
import Levine.BookPairProgress.EndpointRows.Row0036
import Levine.BookPairProgress.EndpointRows.Row0037
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row0027
import Levine.BookPairProgress.Numbers.Row0031
import Levine.BookPairProgress.Numbers.Row0032
import Levine.BookPairProgress.Numbers.Row0033
import Levine.BookPairProgress.Numbers.Row0035

namespace Levine.BookPair.Verified.SettledGroup2

private theorem row0025_priced : (catalogue 25).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0025 (catalogue 25) (by decide +kernel)
    Endpoints.covered0025 PriceArithmetic.numeric0025

private theorem row0026_priced : (catalogue 26).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0026 (catalogue 26) (by decide +kernel)
    Endpoints.covered0026 PriceArithmetic.numeric0026

private theorem row0027_priced : (catalogue 27).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0027 (catalogue 27) (by decide +kernel)
    Endpoints.covered0027 Numeric.numeric0027

private theorem row0028_priced : (catalogue 28).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0028 (catalogue 28) (by decide +kernel)
    Endpoints.covered0028 PriceArithmetic.numeric0028

private theorem row0029_priced : (catalogue 29).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0029 (catalogue 29) (by decide +kernel)
    Endpoints.covered0029 PriceArithmetic.numeric0029

private theorem row0031_priced : (catalogue 31).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0031 (catalogue 31) (by decide +kernel)
    Endpoints.covered0031 Numeric.numeric0031

private theorem row0032_priced : (catalogue 32).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0032 (catalogue 32) (by decide +kernel)
    Endpoints.covered0032 Numeric.numeric0032

private theorem row0033_priced : (catalogue 33).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0033 (catalogue 33) (by decide +kernel)
    Endpoints.covered0033 Numeric.numeric0033

private theorem row0034_priced : (catalogue 34).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0034 (catalogue 34) (by decide +kernel)
    Endpoints.covered0034 PriceArithmetic.numeric0034

private theorem row0035_priced : (catalogue 35).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0035 (catalogue 35) (by decide +kernel)
    Endpoints.covered0035 Numeric.numeric0035

private theorem row0036_priced : (catalogue 36).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0036 (catalogue 36) (by decide +kernel)
    Endpoints.covered0036 PriceArithmetic.numeric0036

private theorem row0037_priced : (catalogue 37).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0037 (catalogue 37) (by decide +kernel)
    Endpoints.covered0037 PriceArithmetic.numeric0037

def rows : List (Fin 8371) := [25,26,27,28,29,31,32,33,34,35,36,37]

theorem prices : AllPriced rows :=
  ⟨row0025_priced, row0026_priced, row0027_priced, row0028_priced, row0029_priced, row0031_priced, row0032_priced, row0033_priced, row0034_priced, row0035_priced, row0036_priced, row0037_priced, True.intro⟩

end Levine.BookPair.Verified.SettledGroup2
