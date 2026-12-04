import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part3
import Levine.BookPairProgress.ResidualArithmetic8226
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceSearch

theorem numeric8226 (i : Fin PriceData.ledger8226.ticketCount) :
    Supported (catalogue 8226) (PriceData.ledger8226.ticket i).terms
      (PriceData.ledger8226.ticket i).price (PriceData.ledger8226.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 1069 (by decide) (by decide +kernel) _ i
  intro k
  simpa only [Nat.zero_add] using Projected.paidWindow_of_batch (catalogue 8226) (PriceData.ledger8226) 10 2 ClassNumbers.base8226 ClassNumbers.cap8226
    ClassModels.verified8226.1 ClassModels.verified8226.2.1 ClassModels.verified8226.2.2.1 ClassModels.verified8226.2.2.2 96 0 1069 IntegerChecks.residualBatch8226 k

end Levine.BookPair.PriceArithmetic
