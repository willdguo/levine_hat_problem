import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part014B00
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part014
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0034 : (catalogue 34).count=10 ∧ (catalogue 34).axis=0 ∧
    Numbers.base0034=Block.rawMatrix (catalogue 34).count (catalogue 34) := by decide +kernel

private theorem windows0034_0000 (k : Fin 54) :
    Arithmetic.window (catalogue 34) PriceData.ledger0034 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 34) PriceData.ledger0034 10 0 Numbers.base0034
    (core0034).1 (core0034).2.1 (core0034).2.2 96 0 54 IntegerChecks.batch0034_0000 k

theorem numeric0034 (i : Fin PriceData.ledger0034.ticketCount) :
    Supported (catalogue 34) (PriceData.ledger0034.ticket i).terms
      (PriceData.ledger0034.ticket i).price (PriceData.ledger0034.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 54 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0034_0000 k

end Levine.BookPair.Verified.Numeric
