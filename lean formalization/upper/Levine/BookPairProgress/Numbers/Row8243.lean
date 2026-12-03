import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part4
import Levine.BookPairInteger.Slice8243_0000
import Levine.BookPairInteger.Slice8243_0096
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part080
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows8243_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8243) PriceData.ledger8243 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8243) PriceData.ledger8243 10 2 ClassNumbers.base8243 ClassNumbers.cap8243
    ClassModels.verified8243.1 ClassModels.verified8243.2.1 ClassModels.verified8243.2.2.1 ClassModels.verified8243.2.2.2 96 0 96 IntegerChecks.batch8243_0000 k

private theorem windows8243_0096 (k : Fin 4) :
    Arithmetic.paidWindow (catalogue 8243) PriceData.ledger8243 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8243) PriceData.ledger8243 10 2 ClassNumbers.base8243 ClassNumbers.cap8243
    ClassModels.verified8243.1 ClassModels.verified8243.2.1 ClassModels.verified8243.2.2.1 ClassModels.verified8243.2.2.2 96 96 4 IntegerChecks.batch8243_0096 k

theorem numeric8243 (i : Fin PriceData.ledger8243.ticketCount) :
    Supported (catalogue 8243) (PriceData.ledger8243.ticket i).terms
      (PriceData.ledger8243.ticket i).price (PriceData.ledger8243.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 100 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows8243_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows8243_0096 ⟨k.val-96,by omega⟩

end Levine.BookPair.Verified.Numeric
