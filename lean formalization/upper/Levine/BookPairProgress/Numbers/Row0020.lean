import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part008B00
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part008
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0020 : (catalogue 20).count=11 ∧ (catalogue 20).axis=0 ∧
    Numbers.base0020=Block.rawMatrix (catalogue 20).count (catalogue 20) := by decide +kernel

private theorem windows0020_0000 (k : Fin 23) :
    Arithmetic.window (catalogue 20) PriceData.ledger0020 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 20) PriceData.ledger0020 11 0 Numbers.base0020
    (core0020).1 (core0020).2.1 (core0020).2.2 96 0 23 IntegerChecks.batch0020_0000 k

theorem numeric0020 (i : Fin PriceData.ledger0020.ticketCount) :
    Supported (catalogue 20) (PriceData.ledger0020.ticket i).terms
      (PriceData.ledger0020.ticket i).price (PriceData.ledger0020.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 23 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0020_0000 k

end Levine.BookPair.Verified.Numeric
