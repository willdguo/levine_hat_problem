import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part2
import Levine.BookPairInteger.Slice0238_0000
import Levine.BookPairInteger.Slice0238_0096
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part032
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows0238_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 238) PriceData.ledger0238 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 238) PriceData.ledger0238 8 0 ClassNumbers.base0238 ClassNumbers.cap0238
    ClassModels.verified0238.1 ClassModels.verified0238.2.1 ClassModels.verified0238.2.2.1 ClassModels.verified0238.2.2.2 96 0 96 IntegerChecks.batch0238_0000 k

private theorem windows0238_0096 (k : Fin 41) :
    Arithmetic.paidWindow (catalogue 238) PriceData.ledger0238 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 238) PriceData.ledger0238 8 0 ClassNumbers.base0238 ClassNumbers.cap0238
    ClassModels.verified0238.1 ClassModels.verified0238.2.1 ClassModels.verified0238.2.2.1 ClassModels.verified0238.2.2.2 96 96 41 IntegerChecks.batch0238_0096 k

theorem numeric0238 (i : Fin PriceData.ledger0238.ticketCount) :
    Supported (catalogue 238) (PriceData.ledger0238.ticket i).terms
      (PriceData.ledger0238.ticket i).price (PriceData.ledger0238.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 137 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0238_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows0238_0096 ⟨k.val-96,by omega⟩

end Levine.BookPair.Verified.Numeric
