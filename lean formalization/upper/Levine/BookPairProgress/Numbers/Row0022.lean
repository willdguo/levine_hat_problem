import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part009B01
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part009
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0022 : (catalogue 22).count=9 ∧ (catalogue 22).axis=0 ∧
    Numbers.base0022=Block.rawMatrix (catalogue 22).count (catalogue 22) := by decide +kernel

private theorem windows0022_0000 (k : Fin 65) :
    Arithmetic.window (catalogue 22) PriceData.ledger0022 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 22) PriceData.ledger0022 9 0 Numbers.base0022
    (core0022).1 (core0022).2.1 (core0022).2.2 96 0 65 IntegerChecks.batch0022_0000 k

theorem numeric0022 (i : Fin PriceData.ledger0022.ticketCount) :
    Supported (catalogue 22) (PriceData.ledger0022.ticket i).terms
      (PriceData.ledger0022.ticket i).price (PriceData.ledger0022.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 65 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0022_0000 k

end Levine.BookPair.Verified.Numeric
