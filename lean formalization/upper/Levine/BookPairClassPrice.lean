import Levine.BookPairProjectedSound
import Levine.BookPairInteger.Class8132
import Levine.BookPairPriceChecks.Single066_00
import Levine.BookPairPriceProgramSound
import Levine.BookPairCatalogue

/-! The compressed frequency arithmetic, the actual physical model,
and the endpoint coverage are independently verified for this placement. -/
namespace Levine.BookPair
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem checkedModel : Projected.Bounded (catalogue 8132) ClassNumbers.cap8132 := by
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw8132_0 ClassNumbers.raw8132_1 <;> decide +kernel

private theorem tickets (i : Fin PriceData.ledger8132.ticketCount) :
    Supported (catalogue 8132) (PriceData.ledger8132.ticket i).terms (PriceData.ledger8132.ticket i).price
      (PriceData.ledger8132.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa only [Nat.zero_add] using Projected.paidWindow_of_batch (catalogue 8132) PriceData.ledger8132
    10 1 ClassNumbers.base8132 ClassNumbers.cap8132 (by decide +kernel) (by decide +kernel)
    (by decide +kernel) checkedModel 96 0 10 IntegerChecks.classes8132 k

theorem priced8132 : (catalogue 8132).Priced :=
  PriceLedger.priced_of_certificate PriceData.ledger8132 (catalogue 8132) (by decide +kernel)
    PriceChecks.covered8132 tickets

end Levine.BookPair
