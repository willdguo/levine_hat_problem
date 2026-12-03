import Levine.BookPairPriceArithmetic.SelectedPart034
import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part2
import Levine.BookPairInteger.Part030B00
import Levine.BookPairInteger.Part030B01
import Levine.BookPairInteger.Part031B00
import Levine.BookPairInteger.Part031B01
import Levine.BookPairInteger.Part032B00
import Levine.BookPairInteger.Part032B01
import Levine.BookPairInteger.Part032B02
import Levine.BookPairInteger.Part033B00
import Levine.BookPairInteger.Part033B01
import Levine.BookPairInteger.Part033B02
import Levine.BookPairInteger.Part034B00
import Levine.BookPairInteger.Part034B01
import Levine.BookPairInteger.Part034B02
import Levine.BookPairInteger.Part034B03
import Levine.BookPairInteger.Slice0219_0000
import Levine.BookPairInteger.Slice0219_0096
import Levine.BookPairInteger.Slice0219_0192
import Levine.BookPairInteger.Slice0233_0000
import Levine.BookPairInteger.Slice0233_0096
import Levine.BookPairInteger.Slice0238_0000
import Levine.BookPairInteger.Slice0238_0096
import Levine.BookPairMachineSound
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows0219_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 219) PriceData.ledger0219 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 219) PriceData.ledger0219 9 0 ClassNumbers.base0219 ClassNumbers.cap0219
    ClassModels.verified0219.1 ClassModels.verified0219.2.1 ClassModels.verified0219.2.2.1 ClassModels.verified0219.2.2.2 96 0 96 IntegerChecks.batch0219_0000 k

private theorem windows0219_0096 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 219) PriceData.ledger0219 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 219) PriceData.ledger0219 9 0 ClassNumbers.base0219 ClassNumbers.cap0219
    ClassModels.verified0219.1 ClassModels.verified0219.2.1 ClassModels.verified0219.2.2.1 ClassModels.verified0219.2.2.2 96 96 96 IntegerChecks.batch0219_0096 k

private theorem windows0219_0192 (k : Fin 6) :
    Arithmetic.paidWindow (catalogue 219) PriceData.ledger0219 96 (192+k.val) :=
  Projected.paidWindow_of_batch (catalogue 219) PriceData.ledger0219 9 0 ClassNumbers.base0219 ClassNumbers.cap0219
    ClassModels.verified0219.1 ClassModels.verified0219.2.1 ClassModels.verified0219.2.2.1 ClassModels.verified0219.2.2.2 96 192 6 IntegerChecks.batch0219_0192 k

theorem numeric0219 (i : Fin PriceData.ledger0219.ticketCount) :
    Supported (catalogue 219) (PriceData.ledger0219.ticket i).terms
      (PriceData.ledger0219.ticket i).price (PriceData.ledger0219.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 198 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0219_0000 ⟨k.val-0,by omega⟩
  by_cases h1 : k.val<192
  · have eq : 96+(k.val-96)=k.val := by omega
    simpa only [eq] using windows0219_0096 ⟨k.val-96,by omega⟩
  have eq : 192+(k.val-192)=k.val := by omega
  simpa only [eq] using windows0219_0192 ⟨k.val-192,by omega⟩

private theorem windows0233_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 233) PriceData.ledger0233 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 233) PriceData.ledger0233 9 0 ClassNumbers.base0233 ClassNumbers.cap0233
    ClassModels.verified0233.1 ClassModels.verified0233.2.1 ClassModels.verified0233.2.2.1 ClassModels.verified0233.2.2.2 96 0 96 IntegerChecks.batch0233_0000 k

private theorem windows0233_0096 (k : Fin 68) :
    Arithmetic.paidWindow (catalogue 233) PriceData.ledger0233 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 233) PriceData.ledger0233 9 0 ClassNumbers.base0233 ClassNumbers.cap0233
    ClassModels.verified0233.1 ClassModels.verified0233.2.1 ClassModels.verified0233.2.2.1 ClassModels.verified0233.2.2.2 96 96 68 IntegerChecks.batch0233_0096 k

theorem numeric0233 (i : Fin PriceData.ledger0233.ticketCount) :
    Supported (catalogue 233) (PriceData.ledger0233.ticket i).terms
      (PriceData.ledger0233.ticket i).price (PriceData.ledger0233.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 164 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0233_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows0233_0096 ⟨k.val-96,by omega⟩

private theorem windows0238_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 238) PriceData.ledger0238 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 238) PriceData.ledger0238 8 0 ClassNumbers.base0238 ClassNumbers.cap0238
    ClassModels.verified0238.1 ClassModels.verified0238.2.1 ClassModels.verified0238.2.2.1 ClassModels.verified0238.2.2.2 96 0 96 IntegerChecks.batch0238_0000 k

private theorem windows0238_0096 (k : Fin 41) :
    Arithmetic.paidWindow (catalogue 238) PriceData.ledger0238 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 238) PriceData.ledger0238 8 0 ClassNumbers.base0238 ClassNumbers.cap0238
    ClassModels.verified0238.1 ClassModels.verified0238.2.1 ClassModels.verified0238.2.2.1 ClassModels.verified0238.2.2.2 96 96 41 IntegerChecks.batch0238_0096 k

theorem numeric0238 (i : Fin PriceData.ledger0238.ticketCount) :
    Supported (catalogue 238) (PriceData.ledger0238.ticket i).terms
      (PriceData.ledger0238.ticket i).price (PriceData.ledger0238.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 137 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0238_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows0238_0096 ⟨k.val-96,by omega⟩

end Levine.BookPair.PriceArithmetic
