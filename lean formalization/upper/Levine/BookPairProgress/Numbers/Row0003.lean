import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part0
import Levine.BookPairInteger.Slice0003_0000
import Levine.BookPairInteger.Slice0003_0096
import Levine.BookPairInteger.Slice0003_0192
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part002
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows0003_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 3) PriceData.ledger0003 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 3) PriceData.ledger0003 10 0 ClassNumbers.base0003 ClassNumbers.cap0003
    ClassModels.verified0003.1 ClassModels.verified0003.2.1 ClassModels.verified0003.2.2.1 ClassModels.verified0003.2.2.2 96 0 96 IntegerChecks.batch0003_0000 k

private theorem windows0003_0096 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 3) PriceData.ledger0003 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 3) PriceData.ledger0003 10 0 ClassNumbers.base0003 ClassNumbers.cap0003
    ClassModels.verified0003.1 ClassModels.verified0003.2.1 ClassModels.verified0003.2.2.1 ClassModels.verified0003.2.2.2 96 96 96 IntegerChecks.batch0003_0096 k

private theorem windows0003_0192 (k : Fin 34) :
    Arithmetic.paidWindow (catalogue 3) PriceData.ledger0003 96 (192+k.val) :=
  Projected.paidWindow_of_batch (catalogue 3) PriceData.ledger0003 10 0 ClassNumbers.base0003 ClassNumbers.cap0003
    ClassModels.verified0003.1 ClassModels.verified0003.2.1 ClassModels.verified0003.2.2.1 ClassModels.verified0003.2.2.2 96 192 34 IntegerChecks.batch0003_0192 k

theorem numeric0003 (i : Fin PriceData.ledger0003.ticketCount) :
    Supported (catalogue 3) (PriceData.ledger0003.ticket i).terms
      (PriceData.ledger0003.ticket i).price (PriceData.ledger0003.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 226 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0003_0000 ⟨k.val-0,by omega⟩
  by_cases h1 : k.val<192
  · have eq : 96+(k.val-96)=k.val := by omega
    simpa only [eq] using windows0003_0096 ⟨k.val-96,by omega⟩
  have eq : 192+(k.val-192)=k.val := by omega
  simpa only [eq] using windows0003_0192 ⟨k.val-192,by omega⟩

end Levine.BookPair.Verified.Numeric
