import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part2
import Levine.BookPairInteger.Slice0233_0000
import Levine.BookPairInteger.Slice0233_0096
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part031
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows0233_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 233) PriceData.ledger0233 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 233) PriceData.ledger0233 9 0 ClassNumbers.base0233 ClassNumbers.cap0233
    ClassModels.verified0233.1 ClassModels.verified0233.2.1 ClassModels.verified0233.2.2.1 ClassModels.verified0233.2.2.2 96 0 96 IntegerChecks.batch0233_0000 k

private theorem windows0233_0096 (k : Fin 68) :
    Arithmetic.paidWindow (catalogue 233) PriceData.ledger0233 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 233) PriceData.ledger0233 9 0 ClassNumbers.base0233 ClassNumbers.cap0233
    ClassModels.verified0233.1 ClassModels.verified0233.2.1 ClassModels.verified0233.2.2.1 ClassModels.verified0233.2.2.2 96 96 68 IntegerChecks.batch0233_0096 k

theorem numeric0233 (i : Fin PriceData.ledger0233.ticketCount) :
    Supported (catalogue 233) (PriceData.ledger0233.ticket i).terms
      (PriceData.ledger0233.ticket i).price (PriceData.ledger0233.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 164 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0233_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows0233_0096 ⟨k.val-96,by omega⟩

end Levine.BookPair.Verified.Numeric
