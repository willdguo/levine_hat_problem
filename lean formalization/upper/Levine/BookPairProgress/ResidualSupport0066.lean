import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part1
import Levine.BookPairProgress.ResidualArithmetic0066
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceSearch

theorem numeric0066 (i : Fin PriceData.ledger0066.ticketCount) :
    Supported (catalogue 66) (PriceData.ledger0066.ticket i).terms
      (PriceData.ledger0066.ticket i).price (PriceData.ledger0066.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 221 (by decide) (by decide +kernel) _ i
  intro k
  simpa only [Nat.zero_add] using Projected.paidWindow_of_batch (catalogue 66) (PriceData.ledger0066) 9 0 ClassNumbers.base0066 ClassNumbers.cap0066
    ClassModels.verified0066.1 ClassModels.verified0066.2.1 ClassModels.verified0066.2.2.1 ClassModels.verified0066.2.2.2 96 0 221 IntegerChecks.residualBatch0066 k

end Levine.BookPair.PriceArithmetic
