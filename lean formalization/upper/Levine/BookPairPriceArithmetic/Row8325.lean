import Levine.BookPairInteger.Part084B00
import Levine.BookPairMachineSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core8325 : (catalogue 8325).count=9 ∧ (catalogue 8325).axis=2 ∧
    Numbers.base8325=Block.rawMatrix (catalogue 8325).count (catalogue 8325) := by decide +kernel

private theorem windows8325_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8325) PriceData.ledger8325 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8325) PriceData.ledger8325 9 2 Numbers.base8325
    (core8325).1 (core8325).2.1 (core8325).2.2 96 0 9 IntegerChecks.batch8325_0000 k

theorem numeric8325 (i : Fin PriceData.ledger8325.ticketCount) :
    Supported (catalogue 8325) (PriceData.ledger8325.ticket i).terms
      (PriceData.ledger8325.ticket i).price (PriceData.ledger8325.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8325_0000 k

end Levine.BookPair.PriceArithmetic
