import Levine.BookPairPriceArithmetic.SelectedPart069
import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part3
import Levine.BookPairInteger.Part069B00
import Levine.BookPairInteger.Part069B01
import Levine.BookPairInteger.Part069B02
import Levine.BookPairInteger.Slice8145_0000
import Levine.BookPairInteger.Slice8145_0096
import Levine.BookPairMachineSound
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core8145 : (catalogue 8145).count=10 ∧ (catalogue 8145).axis=1 ∧
    Numbers.base8145=Block.rawMatrix (catalogue 8145).count (catalogue 8145) := by decide +kernel

private theorem windows8145_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8145) PriceData.ledger8145 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8145) PriceData.ledger8145 10 1 ClassNumbers.base8145 ClassNumbers.cap8145
    ClassModels.verified8145.1 ClassModels.verified8145.2.1 ClassModels.verified8145.2.2.1 ClassModels.verified8145.2.2.2 96 0 96 IntegerChecks.batch8145_0000 k

private theorem windows8145_0096 (k : Fin 1) :
    Arithmetic.paidWindow (catalogue 8145) PriceData.ledger8145 96 (96+k.val) :=
  Arithmetic.paid_of_window _ _ _ _ (
    Machine.window_of_batch (catalogue 8145) PriceData.ledger8145 10 1 Numbers.base8145
    (core8145).1 (core8145).2.1 (core8145).2.2 96 96 1 IntegerChecks.batch8145_0096 k)

theorem numeric8145 (i : Fin PriceData.ledger8145.ticketCount) :
    Supported (catalogue 8145) (PriceData.ledger8145.ticket i).terms
      (PriceData.ledger8145.ticket i).price (PriceData.ledger8145.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 97 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows8145_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows8145_0096 ⟨k.val-96,by omega⟩

end Levine.BookPair.PriceArithmetic
