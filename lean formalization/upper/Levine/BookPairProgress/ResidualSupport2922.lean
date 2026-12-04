import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part2
import Levine.BookPairProgress.ResidualArithmetic2922
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceSearch

theorem numeric2922 (i : Fin PriceData.ledger2922.ticketCount) :
    Supported (catalogue 2922) (PriceData.ledger2922.ticket i).terms
      (PriceData.ledger2922.ticket i).price (PriceData.ledger2922.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 437 (by decide) (by decide +kernel) _ i
  intro k
  simpa only [Nat.zero_add] using Projected.paidWindow_of_batch (catalogue 2922) (PriceData.ledger2922) 10 0 ClassNumbers.base2922 ClassNumbers.cap2922
    ClassModels.verified2922.1 ClassModels.verified2922.2.1 ClassModels.verified2922.2.2.1 ClassModels.verified2922.2.2.2 96 0 437 IntegerChecks.residualBatch2922 k

end Levine.BookPair.PriceArithmetic
