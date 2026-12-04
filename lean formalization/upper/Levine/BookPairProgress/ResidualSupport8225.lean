import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part3
import Levine.BookPairProgress.ResidualArithmetic8225
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceSearch

theorem numeric8225 (i : Fin PriceData.ledger8225.ticketCount) :
    Supported (catalogue 8225) (PriceData.ledger8225.ticket i).terms
      (PriceData.ledger8225.ticket i).price (PriceData.ledger8225.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 1020 (by decide) (by decide +kernel) _ i
  intro k
  simpa only [Nat.zero_add] using Projected.paidWindow_of_batch (catalogue 8225) (PriceData.ledger8225) 9 2 ClassNumbers.base8225 ClassNumbers.cap8225
    ClassModels.verified8225.1 ClassModels.verified8225.2.1 ClassModels.verified8225.2.2.1 ClassModels.verified8225.2.2.2 96 0 1020 IntegerChecks.residualBatch8225 k

end Levine.BookPair.PriceArithmetic
