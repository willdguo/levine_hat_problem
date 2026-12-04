import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part2
import Levine.BookPairProgress.ResidualArithmetic2923
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceSearch

theorem numeric2923 (i : Fin PriceData.ledger2923.ticketCount) :
    Supported (catalogue 2923) (PriceData.ledger2923.ticket i).terms
      (PriceData.ledger2923.ticket i).price (PriceData.ledger2923.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 251 (by decide) (by decide +kernel) _ i
  intro k
  simpa only [Nat.zero_add] using Projected.paidWindow_of_batch (catalogue 2923) (PriceData.ledger2923) 11 0 ClassNumbers.base2923 ClassNumbers.cap2923
    ClassModels.verified2923.1 ClassModels.verified2923.2.1 ClassModels.verified2923.2.2.1 ClassModels.verified2923.2.2.2 96 0 251 IntegerChecks.residualBatch2923 k

end Levine.BookPair.PriceArithmetic
