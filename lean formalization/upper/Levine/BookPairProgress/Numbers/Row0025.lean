import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part011B01
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part011
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0025 : (catalogue 25).count=10 ∧ (catalogue 25).axis=0 ∧
    Numbers.base0025=Block.rawMatrix (catalogue 25).count (catalogue 25) := by decide +kernel

private theorem windows0025_0000 (k : Fin 84) :
    Arithmetic.window (catalogue 25) PriceData.ledger0025 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 25) PriceData.ledger0025 10 0 Numbers.base0025
    (core0025).1 (core0025).2.1 (core0025).2.2 96 0 84 IntegerChecks.batch0025_0000 k

theorem numeric0025 (i : Fin PriceData.ledger0025.ticketCount) :
    Supported (catalogue 25) (PriceData.ledger0025.ticket i).terms
      (PriceData.ledger0025.ticket i).price (PriceData.ledger0025.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 84 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0025_0000 k

end Levine.BookPair.Verified.Numeric
