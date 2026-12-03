import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part004B00
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part004
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0007 : (catalogue 7).count=11 ∧ (catalogue 7).axis=0 ∧
    Numbers.base0007=Block.rawMatrix (catalogue 7).count (catalogue 7) := by decide +kernel

private theorem windows0007_0000 (k : Fin 74) :
    Arithmetic.window (catalogue 7) PriceData.ledger0007 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7) PriceData.ledger0007 11 0 Numbers.base0007
    (core0007).1 (core0007).2.1 (core0007).2.2 96 0 74 IntegerChecks.batch0007_0000 k

theorem numeric0007 (i : Fin PriceData.ledger0007.ticketCount) :
    Supported (catalogue 7) (PriceData.ledger0007.ticket i).terms
      (PriceData.ledger0007.ticket i).price (PriceData.ledger0007.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 74 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0007_0000 k

end Levine.BookPair.Verified.Numeric
