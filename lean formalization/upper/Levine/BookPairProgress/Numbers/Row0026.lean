import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part011B00
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part011
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0026 : (catalogue 26).count=11 ∧ (catalogue 26).axis=0 ∧
    Numbers.base0026=Block.rawMatrix (catalogue 26).count (catalogue 26) := by decide +kernel

private theorem windows0026_0000 (k : Fin 22) :
    Arithmetic.window (catalogue 26) PriceData.ledger0026 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 26) PriceData.ledger0026 11 0 Numbers.base0026
    (core0026).1 (core0026).2.1 (core0026).2.2 96 0 22 IntegerChecks.batch0026_0000 k

theorem numeric0026 (i : Fin PriceData.ledger0026.ticketCount) :
    Supported (catalogue 26) (PriceData.ledger0026.ticket i).terms
      (PriceData.ledger0026.ticket i).price (PriceData.ledger0026.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 22 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0026_0000 k

end Levine.BookPair.Verified.Numeric
