import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part011B00
import Levine.BookPairMachineSound

namespace Levine.BookPair.PriceArithmetic

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceSearch

private theorem core0028 : (catalogue 28).count = 10 ∧ (catalogue 28).axis = 0 ∧
    Numbers.base0028 = Block.rawMatrix (catalogue 28).count (catalogue 28) := by decide +kernel

theorem numeric0028 (i : Fin PriceData.ledger0028.ticketCount) :
    Supported (catalogue 28) (PriceData.ledger0028.ticket i).terms
      (PriceData.ledger0028.ticket i).price (PriceData.ledger0028.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa only [Nat.zero_add] using Machine.window_of_batch (catalogue 28) (PriceData.ledger0028) 10 0 Numbers.base0028
    core0028.1 core0028.2.1 core0028.2.2 96 0 14 IntegerChecks.batch0028_0000 k

end Levine.BookPair.PriceArithmetic
