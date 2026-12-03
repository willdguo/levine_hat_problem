import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part1
import Levine.BookPairInteger.Slice0035_0000
import Levine.BookPairInteger.Slice0035_0096
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part014
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows0035_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 35) PriceData.ledger0035 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 35) PriceData.ledger0035 11 0 ClassNumbers.base0035 ClassNumbers.cap0035
    ClassModels.verified0035.1 ClassModels.verified0035.2.1 ClassModels.verified0035.2.2.1 ClassModels.verified0035.2.2.2 96 0 96 IntegerChecks.batch0035_0000 k

private theorem windows0035_0096 (k : Fin 15) :
    Arithmetic.paidWindow (catalogue 35) PriceData.ledger0035 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 35) PriceData.ledger0035 11 0 ClassNumbers.base0035 ClassNumbers.cap0035
    ClassModels.verified0035.1 ClassModels.verified0035.2.1 ClassModels.verified0035.2.2.1 ClassModels.verified0035.2.2.2 96 96 15 IntegerChecks.batch0035_0096 k

theorem numeric0035 (i : Fin PriceData.ledger0035.ticketCount) :
    Supported (catalogue 35) (PriceData.ledger0035.ticket i).terms
      (PriceData.ledger0035.ticket i).price (PriceData.ledger0035.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 111 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0035_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows0035_0096 ⟨k.val-96,by omega⟩

end Levine.BookPair.Verified.Numeric
