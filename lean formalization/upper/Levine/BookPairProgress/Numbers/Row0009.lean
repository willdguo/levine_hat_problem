import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part005B02
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part005
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0009 : (catalogue 9).count=13 ∧ (catalogue 9).axis=0 ∧
    Numbers.base0009=Block.rawMatrix (catalogue 9).count (catalogue 9) := by decide +kernel

private theorem windows0009_0000 (k : Fin 49) :
    Arithmetic.window (catalogue 9) PriceData.ledger0009 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 9) PriceData.ledger0009 13 0 Numbers.base0009
    (core0009).1 (core0009).2.1 (core0009).2.2 96 0 49 IntegerChecks.batch0009_0000 k

theorem numeric0009 (i : Fin PriceData.ledger0009.ticketCount) :
    Supported (catalogue 9) (PriceData.ledger0009.ticket i).terms
      (PriceData.ledger0009.ticket i).price (PriceData.ledger0009.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 49 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0009_0000 k

end Levine.BookPair.Verified.Numeric
