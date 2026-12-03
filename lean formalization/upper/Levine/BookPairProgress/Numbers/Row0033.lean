import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part1
import Levine.BookPairInteger.Slice0033_0000
import Levine.BookPairInteger.Slice0033_0096
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part014
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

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

end Levine.BookPair.Verified.Numeric
