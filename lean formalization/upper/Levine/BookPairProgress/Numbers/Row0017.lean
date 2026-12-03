import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part008B00
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part008
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0017 : (catalogue 17).count=11 ∧ (catalogue 17).axis=0 ∧
    Numbers.base0017=Block.rawMatrix (catalogue 17).count (catalogue 17) := by decide +kernel

private theorem windows0017_0000 (k : Fin 25) :
    Arithmetic.window (catalogue 17) PriceData.ledger0017 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 17) PriceData.ledger0017 11 0 Numbers.base0017
    (core0017).1 (core0017).2.1 (core0017).2.2 96 0 25 IntegerChecks.batch0017_0000 k

theorem numeric0017 (i : Fin PriceData.ledger0017.ticketCount) :
    Supported (catalogue 17) (PriceData.ledger0017.ticket i).terms
      (PriceData.ledger0017.ticket i).price (PriceData.ledger0017.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 25 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0017_0000 k

end Levine.BookPair.Verified.Numeric
