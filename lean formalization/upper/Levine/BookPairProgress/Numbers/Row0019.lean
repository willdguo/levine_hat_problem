import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part008B00
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part008
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0019 : (catalogue 19).count=10 ∧ (catalogue 19).axis=0 ∧
    Numbers.base0019=Block.rawMatrix (catalogue 19).count (catalogue 19) := by decide +kernel

private theorem windows0019_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 19) PriceData.ledger0019 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 19) PriceData.ledger0019 10 0 Numbers.base0019
    (core0019).1 (core0019).2.1 (core0019).2.2 96 0 14 IntegerChecks.batch0019_0000 k

theorem numeric0019 (i : Fin PriceData.ledger0019.ticketCount) :
    Supported (catalogue 19) (PriceData.ledger0019.ticket i).terms
      (PriceData.ledger0019.ticket i).price (PriceData.ledger0019.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0019_0000 k

end Levine.BookPair.Verified.Numeric
