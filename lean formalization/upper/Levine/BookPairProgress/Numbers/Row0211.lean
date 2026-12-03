import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part2
import Levine.BookPairInteger.Slice0211_0000
import Levine.BookPairInteger.Slice0211_0096
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part028
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows0211_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 211) PriceData.ledger0211 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 211) PriceData.ledger0211 9 0 ClassNumbers.base0211 ClassNumbers.cap0211
    ClassModels.verified0211.1 ClassModels.verified0211.2.1 ClassModels.verified0211.2.2.1 ClassModels.verified0211.2.2.2 96 0 96 IntegerChecks.batch0211_0000 k

private theorem windows0211_0096 (k : Fin 93) :
    Arithmetic.paidWindow (catalogue 211) PriceData.ledger0211 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 211) PriceData.ledger0211 9 0 ClassNumbers.base0211 ClassNumbers.cap0211
    ClassModels.verified0211.1 ClassModels.verified0211.2.1 ClassModels.verified0211.2.2.1 ClassModels.verified0211.2.2.2 96 96 93 IntegerChecks.batch0211_0096 k

theorem numeric0211 (i : Fin PriceData.ledger0211.ticketCount) :
    Supported (catalogue 211) (PriceData.ledger0211.ticket i).terms
      (PriceData.ledger0211.ticket i).price (PriceData.ledger0211.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 189 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0211_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows0211_0096 ⟨k.val-96,by omega⟩

end Levine.BookPair.Verified.Numeric
