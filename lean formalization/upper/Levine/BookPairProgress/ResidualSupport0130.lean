import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part1
import Levine.BookPairProgress.ResidualArithmetic0130
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceSearch

theorem numeric0130 (i : Fin PriceData.ledger0130.ticketCount) :
    Supported (catalogue 130) (PriceData.ledger0130.ticket i).terms
      (PriceData.ledger0130.ticket i).price (PriceData.ledger0130.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 189 (by decide) (by decide +kernel) _ i
  intro k
  simpa only [Nat.zero_add] using Projected.paidWindow_of_batch (catalogue 130) (PriceData.ledger0130) 9 0 ClassNumbers.base0130 ClassNumbers.cap0130
    ClassModels.verified0130.1 ClassModels.verified0130.2.1 ClassModels.verified0130.2.2.1 ClassModels.verified0130.2.2.2 96 0 189 IntegerChecks.residualBatch0130 k

end Levine.BookPair.PriceArithmetic
