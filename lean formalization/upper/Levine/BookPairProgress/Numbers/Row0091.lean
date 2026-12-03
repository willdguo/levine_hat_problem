import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part019B01
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part019
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0091 : (catalogue 91).count=10 ∧ (catalogue 91).axis=0 ∧
    Numbers.base0091=Block.rawMatrix (catalogue 91).count (catalogue 91) := by decide +kernel

private theorem windows0091_0000 (k : Fin 35) :
    Arithmetic.window (catalogue 91) PriceData.ledger0091 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 91) PriceData.ledger0091 10 0 Numbers.base0091
    (core0091).1 (core0091).2.1 (core0091).2.2 96 0 35 IntegerChecks.batch0091_0000 k

theorem numeric0091 (i : Fin PriceData.ledger0091.ticketCount) :
    Supported (catalogue 91) (PriceData.ledger0091.ticket i).terms
      (PriceData.ledger0091.ticket i).price (PriceData.ledger0091.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 35 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0091_0000 k

end Levine.BookPair.Verified.Numeric
