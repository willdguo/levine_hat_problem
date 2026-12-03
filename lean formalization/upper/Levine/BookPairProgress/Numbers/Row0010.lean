import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part005B00
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part005
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0010 : (catalogue 10).count=9 ∧ (catalogue 10).axis=0 ∧
    Numbers.base0010=Block.rawMatrix (catalogue 10).count (catalogue 10) := by decide +kernel

private theorem windows0010_0000 (k : Fin 42) :
    Arithmetic.window (catalogue 10) PriceData.ledger0010 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 10) PriceData.ledger0010 9 0 Numbers.base0010
    (core0010).1 (core0010).2.1 (core0010).2.2 96 0 42 IntegerChecks.batch0010_0000 k

theorem numeric0010 (i : Fin PriceData.ledger0010.ticketCount) :
    Supported (catalogue 10) (PriceData.ledger0010.ticket i).terms
      (PriceData.ledger0010.ticket i).price (PriceData.ledger0010.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 42 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0010_0000 k

end Levine.BookPair.Verified.Numeric
