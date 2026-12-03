import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part022B00
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part022
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0133 : (catalogue 133).count=10 ∧ (catalogue 133).axis=0 ∧
    Numbers.base0133=Block.rawMatrix (catalogue 133).count (catalogue 133) := by decide +kernel

private theorem windows0133_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 133) PriceData.ledger0133 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 133) PriceData.ledger0133 10 0 Numbers.base0133
    (core0133).1 (core0133).2.1 (core0133).2.2 96 0 12 IntegerChecks.batch0133_0000 k

theorem numeric0133 (i : Fin PriceData.ledger0133.ticketCount) :
    Supported (catalogue 133) (PriceData.ledger0133.ticket i).terms
      (PriceData.ledger0133.ticket i).price (PriceData.ledger0133.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0133_0000 k

end Levine.BookPair.Verified.Numeric
