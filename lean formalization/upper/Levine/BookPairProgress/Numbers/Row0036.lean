import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part015B02
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part015
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0036 : (catalogue 36).count=10 ∧ (catalogue 36).axis=0 ∧
    Numbers.base0036=Block.rawMatrix (catalogue 36).count (catalogue 36) := by decide +kernel

private theorem windows0036_0000 (k : Fin 55) :
    Arithmetic.window (catalogue 36) PriceData.ledger0036 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 36) PriceData.ledger0036 10 0 Numbers.base0036
    (core0036).1 (core0036).2.1 (core0036).2.2 96 0 55 IntegerChecks.batch0036_0000 k

theorem numeric0036 (i : Fin PriceData.ledger0036.ticketCount) :
    Supported (catalogue 36) (PriceData.ledger0036.ticket i).terms
      (PriceData.ledger0036.ticket i).price (PriceData.ledger0036.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 55 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0036_0000 k

end Levine.BookPair.Verified.Numeric
