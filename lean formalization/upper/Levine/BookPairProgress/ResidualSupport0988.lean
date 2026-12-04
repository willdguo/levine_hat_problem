import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part2
import Levine.BookPairProgress.ResidualArithmetic0988
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceSearch

theorem numeric0988 (i : Fin PriceData.ledger0988.ticketCount) :
    Supported (catalogue 988) (PriceData.ledger0988.ticket i).terms
      (PriceData.ledger0988.ticket i).price (PriceData.ledger0988.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 131 (by decide) (by decide +kernel) _ i
  intro k
  simpa only [Nat.zero_add] using Projected.paidWindow_of_batch (catalogue 988) (PriceData.ledger0988) 9 0 ClassNumbers.base0988 ClassNumbers.cap0988
    ClassModels.verified0988.1 ClassModels.verified0988.2.1 ClassModels.verified0988.2.2.1 ClassModels.verified0988.2.2.2 96 0 131 IntegerChecks.residualBatch0988 k

end Levine.BookPair.PriceArithmetic
