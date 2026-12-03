import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part015B01
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part015
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0039 : (catalogue 39).count=11 ∧ (catalogue 39).axis=0 ∧
    Numbers.base0039=Block.rawMatrix (catalogue 39).count (catalogue 39) := by decide +kernel

private theorem windows0039_0000 (k : Fin 17) :
    Arithmetic.window (catalogue 39) PriceData.ledger0039 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 39) PriceData.ledger0039 11 0 Numbers.base0039
    (core0039).1 (core0039).2.1 (core0039).2.2 96 0 17 IntegerChecks.batch0039_0000 k

theorem numeric0039 (i : Fin PriceData.ledger0039.ticketCount) :
    Supported (catalogue 39) (PriceData.ledger0039.ticket i).terms
      (PriceData.ledger0039.ticket i).price (PriceData.ledger0039.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 17 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0039_0000 k

end Levine.BookPair.Verified.Numeric
