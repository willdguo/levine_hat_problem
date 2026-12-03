import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part1
import Levine.BookPairInteger.Slice0032_0000
import Levine.BookPairInteger.Slice0032_0096
import Levine.BookPairInteger.Slice0032_0192
import Levine.BookPairInteger.Slice0032_0288
import Levine.BookPairInteger.Slice0032_0384
import Levine.BookPairInteger.Slice0032_0480
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part013
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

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

end Levine.BookPair.Verified.Numeric
