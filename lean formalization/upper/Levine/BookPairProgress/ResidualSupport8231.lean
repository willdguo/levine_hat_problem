import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part4
import Levine.BookPairProgress.ResidualArithmetic8231
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceSearch

theorem numeric8231 (i : Fin PriceData.ledger8231.ticketCount) :
    Supported (catalogue 8231) (PriceData.ledger8231.ticket i).terms
      (PriceData.ledger8231.ticket i).price (PriceData.ledger8231.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 262 (by decide) (by decide +kernel) _ i
  intro k
  simpa only [Nat.zero_add] using Projected.paidWindow_of_batch (catalogue 8231) (PriceData.ledger8231) 9 2 ClassNumbers.base8231 ClassNumbers.cap8231
    ClassModels.verified8231.1 ClassModels.verified8231.2.1 ClassModels.verified8231.2.2.1 ClassModels.verified8231.2.2.2 96 0 262 IntegerChecks.residualBatch8231 k

end Levine.BookPair.PriceArithmetic
