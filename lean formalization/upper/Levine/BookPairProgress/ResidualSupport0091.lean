import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part019B01
import Levine.BookPairMachineSound

namespace Levine.BookPair.PriceArithmetic

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceSearch

private theorem core0091 : (catalogue 91).count = 10 ∧ (catalogue 91).axis = 0 ∧
    Numbers.base0091 = Block.rawMatrix (catalogue 91).count (catalogue 91) := by decide +kernel

theorem numeric0091 (i : Fin PriceData.ledger0091.ticketCount) :
    Supported (catalogue 91) (PriceData.ledger0091.ticket i).terms
      (PriceData.ledger0091.ticket i).price (PriceData.ledger0091.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 35 (by decide) (by decide +kernel) _ i
  intro k
  simpa only [Nat.zero_add] using Machine.window_of_batch (catalogue 91) (PriceData.ledger0091) 10 0 Numbers.base0091
    core0091.1 core0091.2.1 core0091.2.2 96 0 35 IntegerChecks.batch0091_0000 k

end Levine.BookPair.PriceArithmetic
