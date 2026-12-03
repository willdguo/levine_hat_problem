import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part009B00
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part009
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0021 : (catalogue 21).count=12 ∧ (catalogue 21).axis=0 ∧
    Numbers.base0021=Block.rawMatrix (catalogue 21).count (catalogue 21) := by decide +kernel

private theorem windows0021_0000 (k : Fin 19) :
    Arithmetic.window (catalogue 21) PriceData.ledger0021 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 21) PriceData.ledger0021 12 0 Numbers.base0021
    (core0021).1 (core0021).2.1 (core0021).2.2 96 0 19 IntegerChecks.batch0021_0000 k

theorem numeric0021 (i : Fin PriceData.ledger0021.ticketCount) :
    Supported (catalogue 21) (PriceData.ledger0021.ticket i).terms
      (PriceData.ledger0021.ticket i).price (PriceData.ledger0021.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 19 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0021_0000 k

end Levine.BookPair.Verified.Numeric
