import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part2
import Levine.BookPairProgress.ResidualArithmetic0238
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceSearch

theorem numeric0238 (i : Fin PriceData.ledger0238.ticketCount) :
    Supported (catalogue 238) (PriceData.ledger0238.ticket i).terms
      (PriceData.ledger0238.ticket i).price (PriceData.ledger0238.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 137 (by decide) (by decide +kernel) _ i
  intro k
  simpa only [Nat.zero_add] using Projected.paidWindow_of_batch (catalogue 238) (PriceData.ledger0238) 8 0 ClassNumbers.base0238 ClassNumbers.cap0238
    ClassModels.verified0238.1 ClassModels.verified0238.2.1 ClassModels.verified0238.2.2.1 ClassModels.verified0238.2.2.2 96 0 137 IntegerChecks.residualBatch0238 k

end Levine.BookPair.PriceArithmetic
