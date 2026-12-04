import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part3
import Levine.BookPairProgress.ResidualArithmetic8136
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceSearch

theorem numeric8136 (i : Fin PriceData.ledger8136.ticketCount) :
    Supported (catalogue 8136) (PriceData.ledger8136.ticket i).terms
      (PriceData.ledger8136.ticket i).price (PriceData.ledger8136.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 253 (by decide) (by decide +kernel) _ i
  intro k
  simpa only [Nat.zero_add] using Projected.paidWindow_of_batch (catalogue 8136) (PriceData.ledger8136) 9 1 ClassNumbers.base8136 ClassNumbers.cap8136
    ClassModels.verified8136.1 ClassModels.verified8136.2.1 ClassModels.verified8136.2.2.1 ClassModels.verified8136.2.2.2 96 0 253 IntegerChecks.residualBatch8136 k

end Levine.BookPair.PriceArithmetic
