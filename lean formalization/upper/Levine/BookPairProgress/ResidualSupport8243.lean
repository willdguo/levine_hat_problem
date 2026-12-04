import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part4
import Levine.BookPairProgress.ResidualArithmetic8243
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceSearch

theorem numeric8243 (i : Fin PriceData.ledger8243.ticketCount) :
    Supported (catalogue 8243) (PriceData.ledger8243.ticket i).terms
      (PriceData.ledger8243.ticket i).price (PriceData.ledger8243.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 100 (by decide) (by decide +kernel) _ i
  intro k
  simpa only [Nat.zero_add] using Projected.paidWindow_of_batch (catalogue 8243) (PriceData.ledger8243) 10 2 ClassNumbers.base8243 ClassNumbers.cap8243
    ClassModels.verified8243.1 ClassModels.verified8243.2.1 ClassModels.verified8243.2.2.1 ClassModels.verified8243.2.2.2 96 0 100 IntegerChecks.residualBatch8243 k

end Levine.BookPair.PriceArithmetic
