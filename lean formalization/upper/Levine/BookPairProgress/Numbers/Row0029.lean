import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part011B00
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part011
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0029 : (catalogue 29).count=11 ∧ (catalogue 29).axis=0 ∧
    Numbers.base0029=Block.rawMatrix (catalogue 29).count (catalogue 29) := by decide +kernel

private theorem windows0029_0000 (k : Fin 22) :
    Arithmetic.window (catalogue 29) PriceData.ledger0029 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 29) PriceData.ledger0029 11 0 Numbers.base0029
    (core0029).1 (core0029).2.1 (core0029).2.2 96 0 22 IntegerChecks.batch0029_0000 k

theorem numeric0029 (i : Fin PriceData.ledger0029.ticketCount) :
    Supported (catalogue 29) (PriceData.ledger0029.ticket i).terms
      (PriceData.ledger0029.ticket i).price (PriceData.ledger0029.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 22 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0029_0000 k

end Levine.BookPair.Verified.Numeric
