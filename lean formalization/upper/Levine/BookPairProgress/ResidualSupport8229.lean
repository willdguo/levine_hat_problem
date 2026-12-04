import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part3
import Levine.BookPairProgress.ResidualArithmetic8229
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceSearch

theorem numeric8229 (i : Fin PriceData.ledger8229.ticketCount) :
    Supported (catalogue 8229) (PriceData.ledger8229.ticket i).terms
      (PriceData.ledger8229.ticket i).price (PriceData.ledger8229.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 242 (by decide) (by decide +kernel) _ i
  intro k
  simpa only [Nat.zero_add] using Projected.paidWindow_of_batch (catalogue 8229) (PriceData.ledger8229) 9 2 ClassNumbers.base8229 ClassNumbers.cap8229
    ClassModels.verified8229.1 ClassModels.verified8229.2.1 ClassModels.verified8229.2.2.1 ClassModels.verified8229.2.2.2 96 0 242 IntegerChecks.residualBatch8229 k

end Levine.BookPair.PriceArithmetic
