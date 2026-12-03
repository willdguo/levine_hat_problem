import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part1
import Levine.BookPairInteger.Slice0041_0000
import Levine.BookPairInteger.Slice0041_0096
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part015
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows0041_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 41) PriceData.ledger0041 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 41) PriceData.ledger0041 11 0 ClassNumbers.base0041 ClassNumbers.cap0041
    ClassModels.verified0041.1 ClassModels.verified0041.2.1 ClassModels.verified0041.2.2.1 ClassModels.verified0041.2.2.2 96 0 96 IntegerChecks.batch0041_0000 k

private theorem windows0041_0096 (k : Fin 16) :
    Arithmetic.paidWindow (catalogue 41) PriceData.ledger0041 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 41) PriceData.ledger0041 11 0 ClassNumbers.base0041 ClassNumbers.cap0041
    ClassModels.verified0041.1 ClassModels.verified0041.2.1 ClassModels.verified0041.2.2.1 ClassModels.verified0041.2.2.2 96 96 16 IntegerChecks.batch0041_0096 k

theorem numeric0041 (i : Fin PriceData.ledger0041.ticketCount) :
    Supported (catalogue 41) (PriceData.ledger0041.ticket i).terms
      (PriceData.ledger0041.ticket i).price (PriceData.ledger0041.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 112 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0041_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows0041_0096 ⟨k.val-96,by omega⟩

end Levine.BookPair.Verified.Numeric
