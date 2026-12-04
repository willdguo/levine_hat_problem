import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part2
import Levine.BookPairProgress.ResidualArithmetic0211
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceSearch

theorem numeric0211 (i : Fin PriceData.ledger0211.ticketCount) :
    Supported (catalogue 211) (PriceData.ledger0211.ticket i).terms
      (PriceData.ledger0211.ticket i).price (PriceData.ledger0211.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 189 (by decide) (by decide +kernel) _ i
  intro k
  simpa only [Nat.zero_add] using Projected.paidWindow_of_batch (catalogue 211) (PriceData.ledger0211) 9 0 ClassNumbers.base0211 ClassNumbers.cap0211
    ClassModels.verified0211.1 ClassModels.verified0211.2.1 ClassModels.verified0211.2.2.1 ClassModels.verified0211.2.2.2 96 0 189 IntegerChecks.residualBatch0211 k

end Levine.BookPair.PriceArithmetic
