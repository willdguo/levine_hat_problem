import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part015B00
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part015
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0037 : (catalogue 37).count=10 ∧ (catalogue 37).axis=0 ∧
    Numbers.base0037=Block.rawMatrix (catalogue 37).count (catalogue 37) := by decide +kernel

private theorem windows0037_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 37) PriceData.ledger0037 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 37) PriceData.ledger0037 10 0 Numbers.base0037
    (core0037).1 (core0037).2.1 (core0037).2.2 96 0 11 IntegerChecks.batch0037_0000 k

theorem numeric0037 (i : Fin PriceData.ledger0037.ticketCount) :
    Supported (catalogue 37) (PriceData.ledger0037.ticket i).terms
      (PriceData.ledger0037.ticket i).price (PriceData.ledger0037.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0037_0000 k

end Levine.BookPair.Verified.Numeric
