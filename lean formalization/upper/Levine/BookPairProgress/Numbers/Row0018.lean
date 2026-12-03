import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part0
import Levine.BookPairInteger.Slice0018_0000
import Levine.BookPairInteger.Slice0018_0096
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part008
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows0018_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 18) PriceData.ledger0018 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 18) PriceData.ledger0018 10 0 ClassNumbers.base0018 ClassNumbers.cap0018
    ClassModels.verified0018.1 ClassModels.verified0018.2.1 ClassModels.verified0018.2.2.1 ClassModels.verified0018.2.2.2 96 0 96 IntegerChecks.batch0018_0000 k

private theorem windows0018_0096 (k : Fin 5) :
    Arithmetic.paidWindow (catalogue 18) PriceData.ledger0018 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 18) PriceData.ledger0018 10 0 ClassNumbers.base0018 ClassNumbers.cap0018
    ClassModels.verified0018.1 ClassModels.verified0018.2.1 ClassModels.verified0018.2.2.1 ClassModels.verified0018.2.2.2 96 96 5 IntegerChecks.batch0018_0096 k

theorem numeric0018 (i : Fin PriceData.ledger0018.ticketCount) :
    Supported (catalogue 18) (PriceData.ledger0018.ticket i).terms
      (PriceData.ledger0018.ticket i).price (PriceData.ledger0018.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 101 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0018_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows0018_0096 ⟨k.val-96,by omega⟩

end Levine.BookPair.Verified.Numeric
