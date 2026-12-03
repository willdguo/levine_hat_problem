import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part005B01
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part005
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0013 : (catalogue 13).count=9 ∧ (catalogue 13).axis=0 ∧
    Numbers.base0013=Block.rawMatrix (catalogue 13).count (catalogue 13) := by decide +kernel

private theorem windows0013_0000 (k : Fin 42) :
    Arithmetic.window (catalogue 13) PriceData.ledger0013 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 13) PriceData.ledger0013 9 0 Numbers.base0013
    (core0013).1 (core0013).2.1 (core0013).2.2 96 0 42 IntegerChecks.batch0013_0000 k

theorem numeric0013 (i : Fin PriceData.ledger0013.ticketCount) :
    Supported (catalogue 13) (PriceData.ledger0013.ticket i).terms
      (PriceData.ledger0013.ticket i).price (PriceData.ledger0013.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 42 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0013_0000 k

end Levine.BookPair.Verified.Numeric
