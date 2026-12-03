import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part1
import Levine.BookPairInteger.Slice0150_0000
import Levine.BookPairInteger.Slice0150_0096
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part024
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows0150_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 150) PriceData.ledger0150 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 150) PriceData.ledger0150 9 0 ClassNumbers.base0150 ClassNumbers.cap0150
    ClassModels.verified0150.1 ClassModels.verified0150.2.1 ClassModels.verified0150.2.2.1 ClassModels.verified0150.2.2.2 96 0 96 IntegerChecks.batch0150_0000 k

private theorem windows0150_0096 (k : Fin 85) :
    Arithmetic.paidWindow (catalogue 150) PriceData.ledger0150 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 150) PriceData.ledger0150 9 0 ClassNumbers.base0150 ClassNumbers.cap0150
    ClassModels.verified0150.1 ClassModels.verified0150.2.1 ClassModels.verified0150.2.2.1 ClassModels.verified0150.2.2.2 96 96 85 IntegerChecks.batch0150_0096 k

theorem numeric0150 (i : Fin PriceData.ledger0150.ticketCount) :
    Supported (catalogue 150) (PriceData.ledger0150.ticket i).terms
      (PriceData.ledger0150.ticket i).price (PriceData.ledger0150.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 181 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0150_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows0150_0096 ⟨k.val-96,by omega⟩

end Levine.BookPair.Verified.Numeric
