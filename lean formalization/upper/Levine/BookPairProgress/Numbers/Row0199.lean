import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part2
import Levine.BookPairInteger.Slice0199_0000
import Levine.BookPairInteger.Slice0199_0096
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part027
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows0199_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 199) PriceData.ledger0199 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 199) PriceData.ledger0199 9 0 ClassNumbers.base0199 ClassNumbers.cap0199
    ClassModels.verified0199.1 ClassModels.verified0199.2.1 ClassModels.verified0199.2.2.1 ClassModels.verified0199.2.2.2 96 0 96 IntegerChecks.batch0199_0000 k

private theorem windows0199_0096 (k : Fin 95) :
    Arithmetic.paidWindow (catalogue 199) PriceData.ledger0199 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 199) PriceData.ledger0199 9 0 ClassNumbers.base0199 ClassNumbers.cap0199
    ClassModels.verified0199.1 ClassModels.verified0199.2.1 ClassModels.verified0199.2.2.1 ClassModels.verified0199.2.2.2 96 96 95 IntegerChecks.batch0199_0096 k

theorem numeric0199 (i : Fin PriceData.ledger0199.ticketCount) :
    Supported (catalogue 199) (PriceData.ledger0199.ticket i).terms
      (PriceData.ledger0199.ticket i).price (PriceData.ledger0199.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 191 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0199_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows0199_0096 ⟨k.val-96,by omega⟩

end Levine.BookPair.Verified.Numeric
