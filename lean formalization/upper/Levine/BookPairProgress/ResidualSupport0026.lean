import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part011B00
import Levine.BookPairMachineSound

namespace Levine.BookPair.PriceArithmetic

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceSearch

private theorem core0026 : (catalogue 26).count = 11 ∧ (catalogue 26).axis = 0 ∧
    Numbers.base0026 = Block.rawMatrix (catalogue 26).count (catalogue 26) := by decide +kernel

theorem numeric0026 (i : Fin PriceData.ledger0026.ticketCount) :
    Supported (catalogue 26) (PriceData.ledger0026.ticket i).terms
      (PriceData.ledger0026.ticket i).price (PriceData.ledger0026.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 22 (by decide) (by decide +kernel) _ i
  intro k
  simpa only [Nat.zero_add] using Machine.window_of_batch (catalogue 26) (PriceData.ledger0026) 11 0 Numbers.base0026
    core0026.1 core0026.2.1 core0026.2.2 96 0 22 IntegerChecks.batch0026_0000 k

end Levine.BookPair.PriceArithmetic
