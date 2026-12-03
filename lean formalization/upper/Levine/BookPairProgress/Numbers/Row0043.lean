import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part015B01
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part015
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0043 : (catalogue 43).count=12 ∧ (catalogue 43).axis=0 ∧
    Numbers.base0043=Block.rawMatrix (catalogue 43).count (catalogue 43) := by decide +kernel

private theorem windows0043_0000 (k : Fin 21) :
    Arithmetic.window (catalogue 43) PriceData.ledger0043 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 43) PriceData.ledger0043 12 0 Numbers.base0043
    (core0043).1 (core0043).2.1 (core0043).2.2 96 0 21 IntegerChecks.batch0043_0000 k

theorem numeric0043 (i : Fin PriceData.ledger0043.ticketCount) :
    Supported (catalogue 43) (PriceData.ledger0043.ticket i).terms
      (PriceData.ledger0043.ticket i).price (PriceData.ledger0043.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 21 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0043_0000 k

end Levine.BookPair.Verified.Numeric
