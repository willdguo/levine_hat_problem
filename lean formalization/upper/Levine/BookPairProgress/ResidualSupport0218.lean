import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part2
import Levine.BookPairProgress.ResidualArithmetic0218
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceSearch

theorem numeric0218 (i : Fin PriceData.ledger0218.ticketCount) :
    Supported (catalogue 218) (PriceData.ledger0218.ticket i).terms
      (PriceData.ledger0218.ticket i).price (PriceData.ledger0218.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 111 (by decide) (by decide +kernel) _ i
  intro k
  simpa only [Nat.zero_add] using Projected.paidWindow_of_batch (catalogue 218) (PriceData.ledger0218) 8 0 ClassNumbers.base0218 ClassNumbers.cap0218
    ClassModels.verified0218.1 ClassModels.verified0218.2.1 ClassModels.verified0218.2.2.1 ClassModels.verified0218.2.2.2 96 0 111 IntegerChecks.residualBatch0218 k

end Levine.BookPair.PriceArithmetic
