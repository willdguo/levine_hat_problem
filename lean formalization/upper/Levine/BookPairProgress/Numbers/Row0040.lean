import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part015B00
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part015
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0040 : (catalogue 40).count=11 ∧ (catalogue 40).axis=0 ∧
    Numbers.base0040=Block.rawMatrix (catalogue 40).count (catalogue 40) := by decide +kernel

private theorem windows0040_0000 (k : Fin 16) :
    Arithmetic.window (catalogue 40) PriceData.ledger0040 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 40) PriceData.ledger0040 11 0 Numbers.base0040
    (core0040).1 (core0040).2.1 (core0040).2.2 96 0 16 IntegerChecks.batch0040_0000 k

theorem numeric0040 (i : Fin PriceData.ledger0040.ticketCount) :
    Supported (catalogue 40) (PriceData.ledger0040.ticket i).terms
      (PriceData.ledger0040.ticket i).price (PriceData.ledger0040.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 16 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0040_0000 k

end Levine.BookPair.Verified.Numeric
