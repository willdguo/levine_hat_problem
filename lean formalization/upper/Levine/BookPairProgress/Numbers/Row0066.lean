import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part1
import Levine.BookPairInteger.Slice0066_0000
import Levine.BookPairInteger.Slice0066_0096
import Levine.BookPairInteger.Slice0066_0192
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part017
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows0066_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 66) PriceData.ledger0066 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 66) PriceData.ledger0066 9 0 ClassNumbers.base0066 ClassNumbers.cap0066
    ClassModels.verified0066.1 ClassModels.verified0066.2.1 ClassModels.verified0066.2.2.1 ClassModels.verified0066.2.2.2 96 0 96 IntegerChecks.batch0066_0000 k

private theorem windows0066_0096 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 66) PriceData.ledger0066 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 66) PriceData.ledger0066 9 0 ClassNumbers.base0066 ClassNumbers.cap0066
    ClassModels.verified0066.1 ClassModels.verified0066.2.1 ClassModels.verified0066.2.2.1 ClassModels.verified0066.2.2.2 96 96 96 IntegerChecks.batch0066_0096 k

private theorem windows0066_0192 (k : Fin 29) :
    Arithmetic.paidWindow (catalogue 66) PriceData.ledger0066 96 (192+k.val) :=
  Projected.paidWindow_of_batch (catalogue 66) PriceData.ledger0066 9 0 ClassNumbers.base0066 ClassNumbers.cap0066
    ClassModels.verified0066.1 ClassModels.verified0066.2.1 ClassModels.verified0066.2.2.1 ClassModels.verified0066.2.2.2 96 192 29 IntegerChecks.batch0066_0192 k

theorem numeric0066 (i : Fin PriceData.ledger0066.ticketCount) :
    Supported (catalogue 66) (PriceData.ledger0066.ticket i).terms
      (PriceData.ledger0066.ticket i).price (PriceData.ledger0066.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 221 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0066_0000 ⟨k.val-0,by omega⟩
  by_cases h1 : k.val<192
  · have eq : 96+(k.val-96)=k.val := by omega
    simpa only [eq] using windows0066_0096 ⟨k.val-96,by omega⟩
  have eq : 192+(k.val-192)=k.val := by omega
  simpa only [eq] using windows0066_0192 ⟨k.val-192,by omega⟩

end Levine.BookPair.Verified.Numeric
