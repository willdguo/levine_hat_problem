import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part1
import Levine.BookPairProgress.ResidualArithmetic0150
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceSearch

theorem numeric0150 (i : Fin PriceData.ledger0150.ticketCount) :
    Supported (catalogue 150) (PriceData.ledger0150.ticket i).terms
      (PriceData.ledger0150.ticket i).price (PriceData.ledger0150.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 181 (by decide) (by decide +kernel) _ i
  intro k
  simpa only [Nat.zero_add] using Projected.paidWindow_of_batch (catalogue 150) (PriceData.ledger0150) 9 0 ClassNumbers.base0150 ClassNumbers.cap0150
    ClassModels.verified0150.1 ClassModels.verified0150.2.1 ClassModels.verified0150.2.2.1 ClassModels.verified0150.2.2.2 96 0 181 IntegerChecks.residualBatch0150 k

end Levine.BookPair.PriceArithmetic
