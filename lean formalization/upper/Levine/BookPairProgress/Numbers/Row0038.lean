import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part015B00
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part015
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0038 : (catalogue 38).count=10 ∧ (catalogue 38).axis=0 ∧
    Numbers.base0038=Block.rawMatrix (catalogue 38).count (catalogue 38) := by decide +kernel

private theorem windows0038_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 38) PriceData.ledger0038 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 38) PriceData.ledger0038 10 0 Numbers.base0038
    (core0038).1 (core0038).2.1 (core0038).2.2 96 0 11 IntegerChecks.batch0038_0000 k

theorem numeric0038 (i : Fin PriceData.ledger0038.ticketCount) :
    Supported (catalogue 38) (PriceData.ledger0038.ticket i).terms
      (PriceData.ledger0038.ticket i).price (PriceData.ledger0038.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0038_0000 k

end Levine.BookPair.Verified.Numeric
