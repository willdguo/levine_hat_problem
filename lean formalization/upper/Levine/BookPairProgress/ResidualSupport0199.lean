import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part2
import Levine.BookPairProgress.ResidualArithmetic0199
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceSearch

theorem numeric0199 (i : Fin PriceData.ledger0199.ticketCount) :
    Supported (catalogue 199) (PriceData.ledger0199.ticket i).terms
      (PriceData.ledger0199.ticket i).price (PriceData.ledger0199.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 191 (by decide) (by decide +kernel) _ i
  intro k
  simpa only [Nat.zero_add] using Projected.paidWindow_of_batch (catalogue 199) (PriceData.ledger0199) 9 0 ClassNumbers.base0199 ClassNumbers.cap0199
    ClassModels.verified0199.1 ClassModels.verified0199.2.1 ClassModels.verified0199.2.2.1 ClassModels.verified0199.2.2.2 96 0 191 IntegerChecks.residualBatch0199 k

end Levine.BookPair.PriceArithmetic
