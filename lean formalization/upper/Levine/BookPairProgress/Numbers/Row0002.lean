import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part002B00
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part002
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0002 : (catalogue 2).count=9 ∧ (catalogue 2).axis=0 ∧
    Numbers.base0002=Block.rawMatrix (catalogue 2).count (catalogue 2) := by decide +kernel

private theorem windows0002_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 2) PriceData.ledger0002 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2) PriceData.ledger0002 9 0 Numbers.base0002
    (core0002).1 (core0002).2.1 (core0002).2.2 96 0 11 IntegerChecks.batch0002_0000 k

theorem numeric0002 (i : Fin PriceData.ledger0002.ticketCount) :
    Supported (catalogue 2) (PriceData.ledger0002.ticket i).terms
      (PriceData.ledger0002.ticket i).price (PriceData.ledger0002.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0002_0000 k

end Levine.BookPair.Verified.Numeric
