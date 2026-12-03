import Levine.BookPairPriceArithmetic.Part006
import Levine.BookPairPriceArithmetic.ReadyPart010
import Levine.BookPairPriceProgramSound
import Levine.BookPairProgress.EndpointRows.Row0013
import Levine.BookPairProgress.EndpointRows.Row0014
import Levine.BookPairProgress.EndpointRows.Row0015
import Levine.BookPairProgress.EndpointRows.Row0016
import Levine.BookPairProgress.EndpointRows.Row0017
import Levine.BookPairProgress.EndpointRows.Row0018
import Levine.BookPairProgress.EndpointRows.Row0019
import Levine.BookPairProgress.EndpointRows.Row0020
import Levine.BookPairProgress.EndpointRows.Row0021
import Levine.BookPairProgress.EndpointRows.Row0022
import Levine.BookPairProgress.EndpointRows.Row0023
import Levine.BookPairProgress.EndpointRows.Row0024
import Levine.BookPairProgress.Lists
import Levine.BookPairProgress.Numbers.Row0015
import Levine.BookPairProgress.Numbers.Row0016
import Levine.BookPairProgress.Numbers.Row0018
import Levine.BookPairProgress.Numbers.Row0024

namespace Levine.BookPair.Verified.SettledGroup1

private theorem row0013_priced : (catalogue 13).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0013 (catalogue 13) (by decide +kernel)
    Endpoints.covered0013 PriceArithmetic.numeric0013

private theorem row0014_priced : (catalogue 14).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0014 (catalogue 14) (by decide +kernel)
    Endpoints.covered0014 PriceArithmetic.numeric0014

private theorem row0015_priced : (catalogue 15).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0015 (catalogue 15) (by decide +kernel)
    Endpoints.covered0015 Numeric.numeric0015

private theorem row0016_priced : (catalogue 16).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0016 (catalogue 16) (by decide +kernel)
    Endpoints.covered0016 Numeric.numeric0016

private theorem row0017_priced : (catalogue 17).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0017 (catalogue 17) (by decide +kernel)
    Endpoints.covered0017 PriceArithmetic.numeric0017

private theorem row0018_priced : (catalogue 18).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0018 (catalogue 18) (by decide +kernel)
    Endpoints.covered0018 Numeric.numeric0018

private theorem row0019_priced : (catalogue 19).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0019 (catalogue 19) (by decide +kernel)
    Endpoints.covered0019 PriceArithmetic.numeric0019

private theorem row0020_priced : (catalogue 20).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0020 (catalogue 20) (by decide +kernel)
    Endpoints.covered0020 PriceArithmetic.numeric0020

private theorem row0021_priced : (catalogue 21).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0021 (catalogue 21) (by decide +kernel)
    Endpoints.covered0021 PriceArithmetic.numeric0021

private theorem row0022_priced : (catalogue 22).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0022 (catalogue 22) (by decide +kernel)
    Endpoints.covered0022 PriceArithmetic.numeric0022

private theorem row0023_priced : (catalogue 23).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0023 (catalogue 23) (by decide +kernel)
    Endpoints.covered0023 PriceArithmetic.numeric0023

private theorem row0024_priced : (catalogue 24).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0024 (catalogue 24) (by decide +kernel)
    Endpoints.covered0024 Numeric.numeric0024

def rows : List (Fin 8371) := [13,14,15,16,17,18,19,20,21,22,23,24]

theorem prices : AllPriced rows :=
  ⟨row0013_priced, row0014_priced, row0015_priced, row0016_priced, row0017_priced, row0018_priced, row0019_priced, row0020_priced, row0021_priced, row0022_priced, row0023_priced, row0024_priced, True.intro⟩

end Levine.BookPair.Verified.SettledGroup1
