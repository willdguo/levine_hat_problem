import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part0
import Levine.BookPairInteger.Slice0016_0000
import Levine.BookPairInteger.Slice0016_0096
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part008
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows0016_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 16) PriceData.ledger0016 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 16) PriceData.ledger0016 10 0 ClassNumbers.base0016 ClassNumbers.cap0016
    ClassModels.verified0016.1 ClassModels.verified0016.2.1 ClassModels.verified0016.2.2.1 ClassModels.verified0016.2.2.2 96 0 96 IntegerChecks.batch0016_0000 k

private theorem windows0016_0096 (k : Fin 14) :
    Arithmetic.paidWindow (catalogue 16) PriceData.ledger0016 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 16) PriceData.ledger0016 10 0 ClassNumbers.base0016 ClassNumbers.cap0016
    ClassModels.verified0016.1 ClassModels.verified0016.2.1 ClassModels.verified0016.2.2.1 ClassModels.verified0016.2.2.2 96 96 14 IntegerChecks.batch0016_0096 k

theorem numeric0016 (i : Fin PriceData.ledger0016.ticketCount) :
    Supported (catalogue 16) (PriceData.ledger0016.ticket i).terms
      (PriceData.ledger0016.ticket i).price (PriceData.ledger0016.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 110 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0016_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows0016_0096 ⟨k.val-96,by omega⟩

end Levine.BookPair.Verified.Numeric
