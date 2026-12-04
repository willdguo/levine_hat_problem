import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part2
import Levine.BookPairProgress.ResidualArithmetic0233
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceSearch

theorem numeric0233 (i : Fin PriceData.ledger0233.ticketCount) :
    Supported (catalogue 233) (PriceData.ledger0233.ticket i).terms
      (PriceData.ledger0233.ticket i).price (PriceData.ledger0233.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 164 (by decide) (by decide +kernel) _ i
  intro k
  simpa only [Nat.zero_add] using Projected.paidWindow_of_batch (catalogue 233) (PriceData.ledger0233) 9 0 ClassNumbers.base0233 ClassNumbers.cap0233
    ClassModels.verified0233.1 ClassModels.verified0233.2.1 ClassModels.verified0233.2.2.1 ClassModels.verified0233.2.2.2 96 0 164 IntegerChecks.residualBatch0233 k

end Levine.BookPair.PriceArithmetic
