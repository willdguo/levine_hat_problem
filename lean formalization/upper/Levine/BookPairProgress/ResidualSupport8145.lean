import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part3
import Levine.BookPairProgress.ResidualArithmetic8145
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceSearch

theorem numeric8145 (i : Fin PriceData.ledger8145.ticketCount) :
    Supported (catalogue 8145) (PriceData.ledger8145.ticket i).terms
      (PriceData.ledger8145.ticket i).price (PriceData.ledger8145.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 97 (by decide) (by decide +kernel) _ i
  intro k
  simpa only [Nat.zero_add] using Projected.paidWindow_of_batch (catalogue 8145) (PriceData.ledger8145) 10 1 ClassNumbers.base8145 ClassNumbers.cap8145
    ClassModels.verified8145.1 ClassModels.verified8145.2.1 ClassModels.verified8145.2.2.1 ClassModels.verified8145.2.2.2 96 0 97 IntegerChecks.residualBatch8145 k

end Levine.BookPair.PriceArithmetic
