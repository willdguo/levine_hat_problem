import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part2
import Levine.BookPairInteger.Slice2923_0000
import Levine.BookPairInteger.Slice2923_0096
import Levine.BookPairInteger.Slice2923_0192
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part057
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows2923_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 2923) PriceData.ledger2923 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 2923) PriceData.ledger2923 11 0 ClassNumbers.base2923 ClassNumbers.cap2923
    ClassModels.verified2923.1 ClassModels.verified2923.2.1 ClassModels.verified2923.2.2.1 ClassModels.verified2923.2.2.2 96 0 96 IntegerChecks.batch2923_0000 k

private theorem windows2923_0096 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 2923) PriceData.ledger2923 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 2923) PriceData.ledger2923 11 0 ClassNumbers.base2923 ClassNumbers.cap2923
    ClassModels.verified2923.1 ClassModels.verified2923.2.1 ClassModels.verified2923.2.2.1 ClassModels.verified2923.2.2.2 96 96 96 IntegerChecks.batch2923_0096 k

private theorem windows2923_0192 (k : Fin 59) :
    Arithmetic.paidWindow (catalogue 2923) PriceData.ledger2923 96 (192+k.val) :=
  Projected.paidWindow_of_batch (catalogue 2923) PriceData.ledger2923 11 0 ClassNumbers.base2923 ClassNumbers.cap2923
    ClassModels.verified2923.1 ClassModels.verified2923.2.1 ClassModels.verified2923.2.2.1 ClassModels.verified2923.2.2.2 96 192 59 IntegerChecks.batch2923_0192 k

theorem numeric2923 (i : Fin PriceData.ledger2923.ticketCount) :
    Supported (catalogue 2923) (PriceData.ledger2923.ticket i).terms
      (PriceData.ledger2923.ticket i).price (PriceData.ledger2923.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 251 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows2923_0000 ⟨k.val-0,by omega⟩
  by_cases h1 : k.val<192
  · have eq : 96+(k.val-96)=k.val := by omega
    simpa only [eq] using windows2923_0096 ⟨k.val-96,by omega⟩
  have eq : 192+(k.val-192)=k.val := by omega
  simpa only [eq] using windows2923_0192 ⟨k.val-192,by omega⟩

end Levine.BookPair.Verified.Numeric
