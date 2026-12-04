import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part022B00
import Levine.BookPairMachineSound

namespace Levine.BookPair.PriceArithmetic

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceSearch

private theorem core0134 : (catalogue 134).count = 11 ∧ (catalogue 134).axis = 0 ∧
    Numbers.base0134 = Block.rawMatrix (catalogue 134).count (catalogue 134) := by decide +kernel

theorem numeric0134 (i : Fin PriceData.ledger0134.ticketCount) :
    Supported (catalogue 134) (PriceData.ledger0134.ticket i).terms
      (PriceData.ledger0134.ticket i).price (PriceData.ledger0134.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 17 (by decide) (by decide +kernel) _ i
  intro k
  simpa only [Nat.zero_add] using Machine.window_of_batch (catalogue 134) (PriceData.ledger0134) 11 0 Numbers.base0134
    core0134.1 core0134.2.1 core0134.2.2 96 0 17 IntegerChecks.batch0134_0000 k

end Levine.BookPair.PriceArithmetic
