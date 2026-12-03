import Levine.BookPairInteger.Part006B00
import Levine.BookPairMachineSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0014 : (catalogue 14).count=10 ∧ (catalogue 14).axis=0 ∧
    Numbers.base0014=Block.rawMatrix (catalogue 14).count (catalogue 14) := by decide +kernel

private theorem windows0014_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 14) PriceData.ledger0014 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 14) PriceData.ledger0014 10 0 Numbers.base0014
    (core0014).1 (core0014).2.1 (core0014).2.2 96 0 14 IntegerChecks.batch0014_0000 k

theorem numeric0014 (i : Fin PriceData.ledger0014.ticketCount) :
    Supported (catalogue 14) (PriceData.ledger0014.ticket i).terms
      (PriceData.ledger0014.ticket i).price (PriceData.ledger0014.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0014_0000 k

end Levine.BookPair.PriceArithmetic
