import Levine.BookPairPriceArithmetic.ReadyPart004
import Levine.BookPairPriceArithmetic.ReadyPart010
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0000
import Levine.BookPairProgress.EndpointRows.Row0001
import Levine.BookPairProgress.EndpointRows.Row0002
import Levine.BookPairProgress.EndpointRows.Row0003
import Levine.BookPairProgress.EndpointRows.Row0004
import Levine.BookPairProgress.EndpointRows.Row0006
import Levine.BookPairProgress.EndpointRows.Row0007
import Levine.BookPairProgress.EndpointRows.Row0008
import Levine.BookPairProgress.EndpointRows.Row0009
import Levine.BookPairProgress.EndpointRows.Row0010
import Levine.BookPairProgress.EndpointRows.Row0011
import Levine.BookPairProgress.EndpointRows.Row0012
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row0000
import Levine.BookPairProgress.Numbers.Row0003
import Levine.BookPairProgress.Numbers.Row0006
import Levine.BookPairProgress.Numbers.Row0008
import Levine.BookPairProgress.Orbits.Row0001.Complete
import Levine.BookPairProgress.Orbits.Row0004.Complete

namespace Levine.BookPair.Verified.SettledGroup0

private theorem row0000_priced : (catalogue 0).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0000 (catalogue 0) (by decide +kernel)
    Endpoints.covered0000 Numeric.numeric0000

private theorem row0001_priced : (catalogue 1).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0001 (catalogue 1) (by decide +kernel)
    Endpoints.covered0001 Orbit0001.numeric0001

private theorem row0002_priced : (catalogue 2).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0002 (catalogue 2) (by decide +kernel)
    Endpoints.covered0002 PriceArithmetic.numeric0002

private theorem row0003_priced : (catalogue 3).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0003 (catalogue 3) (by decide +kernel)
    Endpoints.covered0003 Numeric.numeric0003

private theorem row0004_priced : (catalogue 4).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0004 (catalogue 4) (by decide +kernel)
    Endpoints.covered0004 Orbit0004.numeric0004

private theorem row0006_priced : (catalogue 6).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0006 (catalogue 6) (by decide +kernel)
    Endpoints.covered0006 Numeric.numeric0006

private theorem row0007_priced : (catalogue 7).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0007 (catalogue 7) (by decide +kernel)
    Endpoints.covered0007 PriceArithmetic.numeric0007

private theorem row0008_priced : (catalogue 8).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0008 (catalogue 8) (by decide +kernel)
    Endpoints.covered0008 Numeric.numeric0008

private theorem row0009_priced : (catalogue 9).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0009 (catalogue 9) (by decide +kernel)
    Endpoints.covered0009 PriceArithmetic.numeric0009

private theorem row0010_priced : (catalogue 10).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0010 (catalogue 10) (by decide +kernel)
    Endpoints.covered0010 PriceArithmetic.numeric0010

private theorem row0011_priced : (catalogue 11).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0011 (catalogue 11) (by decide +kernel)
    Endpoints.covered0011 PriceArithmetic.numeric0011

private theorem row0012_priced : (catalogue 12).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0012 (catalogue 12) (by decide +kernel)
    Endpoints.covered0012 PriceArithmetic.numeric0012

def rows : List (Fin 8371) := [0,1,2,3,4,6,7,8,9,10,11,12]

theorem prices : AllPriced rows :=
  ⟨row0000_priced, row0001_priced, row0002_priced, row0003_priced, row0004_priced, row0006_priced, row0007_priced, row0008_priced, row0009_priced, row0010_priced, row0011_priced, row0012_priced, True.intro⟩

end Levine.BookPair.Verified.SettledGroup0
