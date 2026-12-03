import Levine.BookPairInteger.Part066B00
import Levine.BookPairMachineSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core8132 : (catalogue 8132).count=10 ∧ (catalogue 8132).axis=1 ∧
    Numbers.base8132=Block.rawMatrix (catalogue 8132).count (catalogue 8132) := by decide +kernel

private theorem windows8132_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 8132) PriceData.ledger8132 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8132) PriceData.ledger8132 10 1 Numbers.base8132
    (core8132).1 (core8132).2.1 (core8132).2.2 96 0 10 IntegerChecks.batch8132_0000 k

theorem numeric8132 (i : Fin PriceData.ledger8132.ticketCount) :
    Supported (catalogue 8132) (PriceData.ledger8132.ticket i).terms
      (PriceData.ledger8132.ticket i).price (PriceData.ledger8132.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8132_0000 k

end Levine.BookPair.PriceArithmetic
