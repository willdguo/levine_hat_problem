import Levine.BookPairPriceArithmetic.ReadyPart017
import Levine.BookPairPriceArithmetic.SelectedPart017
import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part1
import Levine.BookPairInteger.Part014B00
import Levine.BookPairInteger.Part015B00
import Levine.BookPairInteger.Part015B01
import Levine.BookPairInteger.Part015B02
import Levine.BookPairInteger.Part017B00
import Levine.BookPairInteger.Slice0031_0000
import Levine.BookPairInteger.Slice0031_0096
import Levine.BookPairInteger.Slice0031_0192
import Levine.BookPairInteger.Slice0031_0288
import Levine.BookPairInteger.Slice0031_0384
import Levine.BookPairInteger.Slice0031_0480
import Levine.BookPairInteger.Slice0032_0000
import Levine.BookPairInteger.Slice0032_0096
import Levine.BookPairInteger.Slice0032_0192
import Levine.BookPairInteger.Slice0032_0288
import Levine.BookPairInteger.Slice0032_0384
import Levine.BookPairInteger.Slice0032_0480
import Levine.BookPairInteger.Slice0033_0000
import Levine.BookPairInteger.Slice0033_0096
import Levine.BookPairInteger.Slice0035_0000
import Levine.BookPairInteger.Slice0035_0096
import Levine.BookPairInteger.Slice0041_0000
import Levine.BookPairInteger.Slice0041_0096
import Levine.BookPairInteger.Slice0066_0000
import Levine.BookPairInteger.Slice0066_0096
import Levine.BookPairInteger.Slice0066_0192
import Levine.BookPairMachineSound
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows0031_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 31) PriceData.ledger0031 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 31) PriceData.ledger0031 10 0 ClassNumbers.base0031 ClassNumbers.cap0031
    ClassModels.verified0031.1 ClassModels.verified0031.2.1 ClassModels.verified0031.2.2.1 ClassModels.verified0031.2.2.2 96 0 96 IntegerChecks.batch0031_0000 k

private theorem windows0031_0096 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 31) PriceData.ledger0031 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 31) PriceData.ledger0031 10 0 ClassNumbers.base0031 ClassNumbers.cap0031
    ClassModels.verified0031.1 ClassModels.verified0031.2.1 ClassModels.verified0031.2.2.1 ClassModels.verified0031.2.2.2 96 96 96 IntegerChecks.batch0031_0096 k

private theorem windows0031_0192 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 31) PriceData.ledger0031 96 (192+k.val) :=
  Projected.paidWindow_of_batch (catalogue 31) PriceData.ledger0031 10 0 ClassNumbers.base0031 ClassNumbers.cap0031
    ClassModels.verified0031.1 ClassModels.verified0031.2.1 ClassModels.verified0031.2.2.1 ClassModels.verified0031.2.2.2 96 192 96 IntegerChecks.batch0031_0192 k

private theorem windows0031_0288 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 31) PriceData.ledger0031 96 (288+k.val) :=
  Projected.paidWindow_of_batch (catalogue 31) PriceData.ledger0031 10 0 ClassNumbers.base0031 ClassNumbers.cap0031
    ClassModels.verified0031.1 ClassModels.verified0031.2.1 ClassModels.verified0031.2.2.1 ClassModels.verified0031.2.2.2 96 288 96 IntegerChecks.batch0031_0288 k

private theorem windows0031_0384 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 31) PriceData.ledger0031 96 (384+k.val) :=
  Projected.paidWindow_of_batch (catalogue 31) PriceData.ledger0031 10 0 ClassNumbers.base0031 ClassNumbers.cap0031
    ClassModels.verified0031.1 ClassModels.verified0031.2.1 ClassModels.verified0031.2.2.1 ClassModels.verified0031.2.2.2 96 384 96 IntegerChecks.batch0031_0384 k

private theorem windows0031_0480 (k : Fin 5) :
    Arithmetic.paidWindow (catalogue 31) PriceData.ledger0031 96 (480+k.val) :=
  Projected.paidWindow_of_batch (catalogue 31) PriceData.ledger0031 10 0 ClassNumbers.base0031 ClassNumbers.cap0031
    ClassModels.verified0031.1 ClassModels.verified0031.2.1 ClassModels.verified0031.2.2.1 ClassModels.verified0031.2.2.2 96 480 5 IntegerChecks.batch0031_0480 k

theorem numeric0031 (i : Fin PriceData.ledger0031.ticketCount) :
    Supported (catalogue 31) (PriceData.ledger0031.ticket i).terms
      (PriceData.ledger0031.ticket i).price (PriceData.ledger0031.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 485 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0031_0000 ⟨k.val-0,by omega⟩
  by_cases h1 : k.val<192
  · have eq : 96+(k.val-96)=k.val := by omega
    simpa only [eq] using windows0031_0096 ⟨k.val-96,by omega⟩
  by_cases h2 : k.val<288
  · have eq : 192+(k.val-192)=k.val := by omega
    simpa only [eq] using windows0031_0192 ⟨k.val-192,by omega⟩
  by_cases h3 : k.val<384
  · have eq : 288+(k.val-288)=k.val := by omega
    simpa only [eq] using windows0031_0288 ⟨k.val-288,by omega⟩
  by_cases h4 : k.val<480
  · have eq : 384+(k.val-384)=k.val := by omega
    simpa only [eq] using windows0031_0384 ⟨k.val-384,by omega⟩
  have eq : 480+(k.val-480)=k.val := by omega
  simpa only [eq] using windows0031_0480 ⟨k.val-480,by omega⟩

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0032 : (catalogue 32).count=10 ∧ (catalogue 32).axis=0 ∧
    Numbers.base0032=Block.rawMatrix (catalogue 32).count (catalogue 32) := by decide +kernel

private theorem windows0032_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 32) PriceData.ledger0032 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 32) PriceData.ledger0032 10 0 ClassNumbers.base0032 ClassNumbers.cap0032
    ClassModels.verified0032.1 ClassModels.verified0032.2.1 ClassModels.verified0032.2.2.1 ClassModels.verified0032.2.2.2 96 0 96 IntegerChecks.batch0032_0000 k

private theorem windows0032_0096 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 32) PriceData.ledger0032 96 (96+k.val) :=
  Arithmetic.paid_of_window _ _ _ _ (
    Machine.window_of_batch (catalogue 32) PriceData.ledger0032 10 0 Numbers.base0032
    (core0032).1 (core0032).2.1 (core0032).2.2 96 96 96 IntegerChecks.batch0032_0096 k)

private theorem windows0032_0192 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 32) PriceData.ledger0032 96 (192+k.val) :=
  Projected.paidWindow_of_batch (catalogue 32) PriceData.ledger0032 10 0 ClassNumbers.base0032 ClassNumbers.cap0032
    ClassModels.verified0032.1 ClassModels.verified0032.2.1 ClassModels.verified0032.2.2.1 ClassModels.verified0032.2.2.2 96 192 96 IntegerChecks.batch0032_0192 k

private theorem windows0032_0288 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 32) PriceData.ledger0032 96 (288+k.val) :=
  Projected.paidWindow_of_batch (catalogue 32) PriceData.ledger0032 10 0 ClassNumbers.base0032 ClassNumbers.cap0032
    ClassModels.verified0032.1 ClassModels.verified0032.2.1 ClassModels.verified0032.2.2.1 ClassModels.verified0032.2.2.2 96 288 96 IntegerChecks.batch0032_0288 k

private theorem windows0032_0384 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 32) PriceData.ledger0032 96 (384+k.val) :=
  Projected.paidWindow_of_batch (catalogue 32) PriceData.ledger0032 10 0 ClassNumbers.base0032 ClassNumbers.cap0032
    ClassModels.verified0032.1 ClassModels.verified0032.2.1 ClassModels.verified0032.2.2.1 ClassModels.verified0032.2.2.2 96 384 96 IntegerChecks.batch0032_0384 k

private theorem windows0032_0480 (k : Fin 4) :
    Arithmetic.paidWindow (catalogue 32) PriceData.ledger0032 96 (480+k.val) :=
  Projected.paidWindow_of_batch (catalogue 32) PriceData.ledger0032 10 0 ClassNumbers.base0032 ClassNumbers.cap0032
    ClassModels.verified0032.1 ClassModels.verified0032.2.1 ClassModels.verified0032.2.2.1 ClassModels.verified0032.2.2.2 96 480 4 IntegerChecks.batch0032_0480 k

theorem numeric0032 (i : Fin PriceData.ledger0032.ticketCount) :
    Supported (catalogue 32) (PriceData.ledger0032.ticket i).terms
      (PriceData.ledger0032.ticket i).price (PriceData.ledger0032.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 484 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0032_0000 ⟨k.val-0,by omega⟩
  by_cases h1 : k.val<192
  · have eq : 96+(k.val-96)=k.val := by omega
    simpa only [eq] using windows0032_0096 ⟨k.val-96,by omega⟩
  by_cases h2 : k.val<288
  · have eq : 192+(k.val-192)=k.val := by omega
    simpa only [eq] using windows0032_0192 ⟨k.val-192,by omega⟩
  by_cases h3 : k.val<384
  · have eq : 288+(k.val-288)=k.val := by omega
    simpa only [eq] using windows0032_0288 ⟨k.val-288,by omega⟩
  by_cases h4 : k.val<480
  · have eq : 384+(k.val-384)=k.val := by omega
    simpa only [eq] using windows0032_0384 ⟨k.val-384,by omega⟩
  have eq : 480+(k.val-480)=k.val := by omega
  simpa only [eq] using windows0032_0480 ⟨k.val-480,by omega⟩

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0033 : (catalogue 33).count=11 ∧ (catalogue 33).axis=0 ∧
    Numbers.base0033=Block.rawMatrix (catalogue 33).count (catalogue 33) := by decide +kernel

private theorem windows0033_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 33) PriceData.ledger0033 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 33) PriceData.ledger0033 11 0 ClassNumbers.base0033 ClassNumbers.cap0033
    ClassModels.verified0033.1 ClassModels.verified0033.2.1 ClassModels.verified0033.2.2.1 ClassModels.verified0033.2.2.2 96 0 96 IntegerChecks.batch0033_0000 k

private theorem windows0033_0096 (k : Fin 1) :
    Arithmetic.paidWindow (catalogue 33) PriceData.ledger0033 96 (96+k.val) :=
  Arithmetic.paid_of_window _ _ _ _ (
    Machine.window_of_batch (catalogue 33) PriceData.ledger0033 11 0 Numbers.base0033
    (core0033).1 (core0033).2.1 (core0033).2.2 96 96 1 IntegerChecks.batch0033_0096 k)

theorem numeric0033 (i : Fin PriceData.ledger0033.ticketCount) :
    Supported (catalogue 33) (PriceData.ledger0033.ticket i).terms
      (PriceData.ledger0033.ticket i).price (PriceData.ledger0033.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 97 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0033_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows0033_0096 ⟨k.val-96,by omega⟩

private theorem windows0035_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 35) PriceData.ledger0035 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 35) PriceData.ledger0035 11 0 ClassNumbers.base0035 ClassNumbers.cap0035
    ClassModels.verified0035.1 ClassModels.verified0035.2.1 ClassModels.verified0035.2.2.1 ClassModels.verified0035.2.2.2 96 0 96 IntegerChecks.batch0035_0000 k

private theorem windows0035_0096 (k : Fin 15) :
    Arithmetic.paidWindow (catalogue 35) PriceData.ledger0035 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 35) PriceData.ledger0035 11 0 ClassNumbers.base0035 ClassNumbers.cap0035
    ClassModels.verified0035.1 ClassModels.verified0035.2.1 ClassModels.verified0035.2.2.1 ClassModels.verified0035.2.2.2 96 96 15 IntegerChecks.batch0035_0096 k

theorem numeric0035 (i : Fin PriceData.ledger0035.ticketCount) :
    Supported (catalogue 35) (PriceData.ledger0035.ticket i).terms
      (PriceData.ledger0035.ticket i).price (PriceData.ledger0035.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 111 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0035_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows0035_0096 ⟨k.val-96,by omega⟩

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows0041_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 41) PriceData.ledger0041 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 41) PriceData.ledger0041 11 0 ClassNumbers.base0041 ClassNumbers.cap0041
    ClassModels.verified0041.1 ClassModels.verified0041.2.1 ClassModels.verified0041.2.2.1 ClassModels.verified0041.2.2.2 96 0 96 IntegerChecks.batch0041_0000 k

private theorem windows0041_0096 (k : Fin 16) :
    Arithmetic.paidWindow (catalogue 41) PriceData.ledger0041 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 41) PriceData.ledger0041 11 0 ClassNumbers.base0041 ClassNumbers.cap0041
    ClassModels.verified0041.1 ClassModels.verified0041.2.1 ClassModels.verified0041.2.2.1 ClassModels.verified0041.2.2.2 96 96 16 IntegerChecks.batch0041_0096 k

theorem numeric0041 (i : Fin PriceData.ledger0041.ticketCount) :
    Supported (catalogue 41) (PriceData.ledger0041.ticket i).terms
      (PriceData.ledger0041.ticket i).price (PriceData.ledger0041.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 112 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0041_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows0041_0096 ⟨k.val-96,by omega⟩

private theorem windows0066_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 66) PriceData.ledger0066 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 66) PriceData.ledger0066 9 0 ClassNumbers.base0066 ClassNumbers.cap0066
    ClassModels.verified0066.1 ClassModels.verified0066.2.1 ClassModels.verified0066.2.2.1 ClassModels.verified0066.2.2.2 96 0 96 IntegerChecks.batch0066_0000 k

private theorem windows0066_0096 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 66) PriceData.ledger0066 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 66) PriceData.ledger0066 9 0 ClassNumbers.base0066 ClassNumbers.cap0066
    ClassModels.verified0066.1 ClassModels.verified0066.2.1 ClassModels.verified0066.2.2.1 ClassModels.verified0066.2.2.2 96 96 96 IntegerChecks.batch0066_0096 k

private theorem windows0066_0192 (k : Fin 29) :
    Arithmetic.paidWindow (catalogue 66) PriceData.ledger0066 96 (192+k.val) :=
  Projected.paidWindow_of_batch (catalogue 66) PriceData.ledger0066 9 0 ClassNumbers.base0066 ClassNumbers.cap0066
    ClassModels.verified0066.1 ClassModels.verified0066.2.1 ClassModels.verified0066.2.2.1 ClassModels.verified0066.2.2.2 96 192 29 IntegerChecks.batch0066_0192 k

theorem numeric0066 (i : Fin PriceData.ledger0066.ticketCount) :
    Supported (catalogue 66) (PriceData.ledger0066.ticket i).terms
      (PriceData.ledger0066.ticket i).price (PriceData.ledger0066.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 221 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0066_0000 ⟨k.val-0,by omega⟩
  by_cases h1 : k.val<192
  · have eq : 96+(k.val-96)=k.val := by omega
    simpa only [eq] using windows0066_0096 ⟨k.val-96,by omega⟩
  have eq : 192+(k.val-192)=k.val := by omega
  simpa only [eq] using windows0066_0192 ⟨k.val-192,by omega⟩

end Levine.BookPair.PriceArithmetic
