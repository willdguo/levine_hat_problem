import Levine.BookPairCatalogue
import Levine.BookPairMachineSound
import Levine.BookPairProgress.ResidualArithmetic0025

namespace Levine.BookPair.PriceArithmetic

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceSearch

private theorem core0025 : (catalogue 25).count = 10 ∧ (catalogue 25).axis = 0 ∧
    Numbers.base0025 = Block.rawMatrix (catalogue 25).count (catalogue 25) := by decide +kernel

theorem numeric0025 (i : Fin PriceData.ledger0025.ticketCount) :
    Supported (catalogue 25) (PriceData.ledger0025.ticket i).terms
      (PriceData.ledger0025.ticket i).price (PriceData.ledger0025.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 84 (by decide) (by decide +kernel) _ i
  intro k
  simpa only [Nat.zero_add] using Machine.window_of_batch (catalogue 25) (PriceData.ledger0025) 10 0 Numbers.base0025
    core0025.1 core0025.2.1 core0025.2.2 96 0 84 IntegerChecks.residualBatch0025 k

end Levine.BookPair.PriceArithmetic
