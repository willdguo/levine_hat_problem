import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part009B00
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part009
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0023 : (catalogue 23).count=10 ∧ (catalogue 23).axis=0 ∧
    Numbers.base0023=Block.rawMatrix (catalogue 23).count (catalogue 23) := by decide +kernel

private theorem windows0023_0000 (k : Fin 39) :
    Arithmetic.window (catalogue 23) PriceData.ledger0023 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 23) PriceData.ledger0023 10 0 Numbers.base0023
    (core0023).1 (core0023).2.1 (core0023).2.2 96 0 39 IntegerChecks.batch0023_0000 k

theorem numeric0023 (i : Fin PriceData.ledger0023.ticketCount) :
    Supported (catalogue 23) (PriceData.ledger0023.ticket i).terms
      (PriceData.ledger0023.ticket i).price (PriceData.ledger0023.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 39 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0023_0000 k

end Levine.BookPair.Verified.Numeric
