import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part1
import Levine.BookPairInteger.Slice0130_0000
import Levine.BookPairInteger.Slice0130_0096
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part022
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows0130_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 130) PriceData.ledger0130 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 130) PriceData.ledger0130 9 0 ClassNumbers.base0130 ClassNumbers.cap0130
    ClassModels.verified0130.1 ClassModels.verified0130.2.1 ClassModels.verified0130.2.2.1 ClassModels.verified0130.2.2.2 96 0 96 IntegerChecks.batch0130_0000 k

private theorem windows0130_0096 (k : Fin 93) :
    Arithmetic.paidWindow (catalogue 130) PriceData.ledger0130 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 130) PriceData.ledger0130 9 0 ClassNumbers.base0130 ClassNumbers.cap0130
    ClassModels.verified0130.1 ClassModels.verified0130.2.1 ClassModels.verified0130.2.2.1 ClassModels.verified0130.2.2.2 96 96 93 IntegerChecks.batch0130_0096 k

theorem numeric0130 (i : Fin PriceData.ledger0130.ticketCount) :
    Supported (catalogue 130) (PriceData.ledger0130.ticket i).terms
      (PriceData.ledger0130.ticket i).price (PriceData.ledger0130.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 189 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0130_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows0130_0096 ⟨k.val-96,by omega⟩

end Levine.BookPair.Verified.Numeric
