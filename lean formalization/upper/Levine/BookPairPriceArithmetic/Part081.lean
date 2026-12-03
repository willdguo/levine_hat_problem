import Levine.BookPairPriceArithmetic.SelectedPart081
import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part3
import Levine.BookPairClassModels.Part4
import Levine.BookPairInteger.Part079B00
import Levine.BookPairInteger.Part079B01
import Levine.BookPairInteger.Part079B02
import Levine.BookPairInteger.Part079B03
import Levine.BookPairInteger.Part079B04
import Levine.BookPairInteger.Part080B00
import Levine.BookPairInteger.Part080B01
import Levine.BookPairInteger.Part080B02
import Levine.BookPairInteger.Part081B00
import Levine.BookPairInteger.Part081B01
import Levine.BookPairInteger.Part081B02
import Levine.BookPairInteger.Part081B03
import Levine.BookPairInteger.Slice8230_0000
import Levine.BookPairInteger.Slice8230_0096
import Levine.BookPairInteger.Slice8230_0192
import Levine.BookPairInteger.Slice8231_0000
import Levine.BookPairInteger.Slice8231_0096
import Levine.BookPairInteger.Slice8231_0192
import Levine.BookPairInteger.Slice8243_0000
import Levine.BookPairInteger.Slice8243_0096
import Levine.BookPairMachineSound
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows8230_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8230) PriceData.ledger8230 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8230) PriceData.ledger8230 9 2 ClassNumbers.base8230 ClassNumbers.cap8230
    ClassModels.verified8230.1 ClassModels.verified8230.2.1 ClassModels.verified8230.2.2.1 ClassModels.verified8230.2.2.2 96 0 96 IntegerChecks.batch8230_0000 k

private theorem windows8230_0096 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8230) PriceData.ledger8230 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8230) PriceData.ledger8230 9 2 ClassNumbers.base8230 ClassNumbers.cap8230
    ClassModels.verified8230.1 ClassModels.verified8230.2.1 ClassModels.verified8230.2.2.1 ClassModels.verified8230.2.2.2 96 96 96 IntegerChecks.batch8230_0096 k

private theorem windows8230_0192 (k : Fin 43) :
    Arithmetic.paidWindow (catalogue 8230) PriceData.ledger8230 96 (192+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8230) PriceData.ledger8230 9 2 ClassNumbers.base8230 ClassNumbers.cap8230
    ClassModels.verified8230.1 ClassModels.verified8230.2.1 ClassModels.verified8230.2.2.1 ClassModels.verified8230.2.2.2 96 192 43 IntegerChecks.batch8230_0192 k

theorem numeric8230 (i : Fin PriceData.ledger8230.ticketCount) :
    Supported (catalogue 8230) (PriceData.ledger8230.ticket i).terms
      (PriceData.ledger8230.ticket i).price (PriceData.ledger8230.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 235 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows8230_0000 ⟨k.val-0,by omega⟩
  by_cases h1 : k.val<192
  · have eq : 96+(k.val-96)=k.val := by omega
    simpa only [eq] using windows8230_0096 ⟨k.val-96,by omega⟩
  have eq : 192+(k.val-192)=k.val := by omega
  simpa only [eq] using windows8230_0192 ⟨k.val-192,by omega⟩

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows8231_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8231) PriceData.ledger8231 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8231) PriceData.ledger8231 9 2 ClassNumbers.base8231 ClassNumbers.cap8231
    ClassModels.verified8231.1 ClassModels.verified8231.2.1 ClassModels.verified8231.2.2.1 ClassModels.verified8231.2.2.2 96 0 96 IntegerChecks.batch8231_0000 k

private theorem windows8231_0096 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8231) PriceData.ledger8231 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8231) PriceData.ledger8231 9 2 ClassNumbers.base8231 ClassNumbers.cap8231
    ClassModels.verified8231.1 ClassModels.verified8231.2.1 ClassModels.verified8231.2.2.1 ClassModels.verified8231.2.2.2 96 96 96 IntegerChecks.batch8231_0096 k

private theorem windows8231_0192 (k : Fin 70) :
    Arithmetic.paidWindow (catalogue 8231) PriceData.ledger8231 96 (192+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8231) PriceData.ledger8231 9 2 ClassNumbers.base8231 ClassNumbers.cap8231
    ClassModels.verified8231.1 ClassModels.verified8231.2.1 ClassModels.verified8231.2.2.1 ClassModels.verified8231.2.2.2 96 192 70 IntegerChecks.batch8231_0192 k

theorem numeric8231 (i : Fin PriceData.ledger8231.ticketCount) :
    Supported (catalogue 8231) (PriceData.ledger8231.ticket i).terms
      (PriceData.ledger8231.ticket i).price (PriceData.ledger8231.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 262 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows8231_0000 ⟨k.val-0,by omega⟩
  by_cases h1 : k.val<192
  · have eq : 96+(k.val-96)=k.val := by omega
    simpa only [eq] using windows8231_0096 ⟨k.val-96,by omega⟩
  have eq : 192+(k.val-192)=k.val := by omega
  simpa only [eq] using windows8231_0192 ⟨k.val-192,by omega⟩

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows8243_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8243) PriceData.ledger8243 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8243) PriceData.ledger8243 10 2 ClassNumbers.base8243 ClassNumbers.cap8243
    ClassModels.verified8243.1 ClassModels.verified8243.2.1 ClassModels.verified8243.2.2.1 ClassModels.verified8243.2.2.2 96 0 96 IntegerChecks.batch8243_0000 k

private theorem windows8243_0096 (k : Fin 4) :
    Arithmetic.paidWindow (catalogue 8243) PriceData.ledger8243 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8243) PriceData.ledger8243 10 2 ClassNumbers.base8243 ClassNumbers.cap8243
    ClassModels.verified8243.1 ClassModels.verified8243.2.1 ClassModels.verified8243.2.2.1 ClassModels.verified8243.2.2.2 96 96 4 IntegerChecks.batch8243_0096 k

theorem numeric8243 (i : Fin PriceData.ledger8243.ticketCount) :
    Supported (catalogue 8243) (PriceData.ledger8243.ticket i).terms
      (PriceData.ledger8243.ticket i).price (PriceData.ledger8243.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 100 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows8243_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows8243_0096 ⟨k.val-96,by omega⟩

end Levine.BookPair.PriceArithmetic
