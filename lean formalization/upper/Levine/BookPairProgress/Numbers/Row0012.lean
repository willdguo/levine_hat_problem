import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part005B00
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part005
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0012 : (catalogue 12).count=10 ∧ (catalogue 12).axis=0 ∧
    Numbers.base0012=Block.rawMatrix (catalogue 12).count (catalogue 12) := by decide +kernel

private theorem windows0012_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 12) PriceData.ledger0012 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 12) PriceData.ledger0012 10 0 Numbers.base0012
    (core0012).1 (core0012).2.1 (core0012).2.2 96 0 13 IntegerChecks.batch0012_0000 k

theorem numeric0012 (i : Fin PriceData.ledger0012.ticketCount) :
    Supported (catalogue 12) (PriceData.ledger0012.ticket i).terms
      (PriceData.ledger0012.ticket i).price (PriceData.ledger0012.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0012_0000 k

end Levine.BookPair.Verified.Numeric
