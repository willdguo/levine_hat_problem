import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part3
import Levine.BookPairInteger.Slice8230_0000
import Levine.BookPairInteger.Slice8230_0096
import Levine.BookPairInteger.Slice8230_0192
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part077
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows8230_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8230) PriceData.ledger8230 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8230) PriceData.ledger8230 9 2 ClassNumbers.base8230 ClassNumbers.cap8230
    ClassModels.verified8230.1 ClassModels.verified8230.2.1 ClassModels.verified8230.2.2.1 ClassModels.verified8230.2.2.2 96 0 96 IntegerChecks.batch8230_0000 k

private theorem windows8230_0096 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8230) PriceData.ledger8230 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8230) PriceData.ledger8230 9 2 ClassNumbers.base8230 ClassNumbers.cap8230
    ClassModels.verified8230.1 ClassModels.verified8230.2.1 ClassModels.verified8230.2.2.1 ClassModels.verified8230.2.2.2 96 96 96 IntegerChecks.batch8230_0096 k

private theorem windows8230_0192 (k : Fin 43) :
    Arithmetic.paidWindow (catalogue 8230) PriceData.ledger8230 96 (192+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8230) PriceData.ledger8230 9 2 ClassNumbers.base8230 ClassNumbers.cap8230
    ClassModels.verified8230.1 ClassModels.verified8230.2.1 ClassModels.verified8230.2.2.1 ClassModels.verified8230.2.2.2 96 192 43 IntegerChecks.batch8230_0192 k

theorem numeric8230 (i : Fin PriceData.ledger8230.ticketCount) :
    Supported (catalogue 8230) (PriceData.ledger8230.ticket i).terms
      (PriceData.ledger8230.ticket i).price (PriceData.ledger8230.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 235 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows8230_0000 ⟨k.val-0,by omega⟩
  by_cases h1 : k.val<192
  · have eq : 96+(k.val-96)=k.val := by omega
    simpa only [eq] using windows8230_0096 ⟨k.val-96,by omega⟩
  have eq : 192+(k.val-192)=k.val := by omega
  simpa only [eq] using windows8230_0192 ⟨k.val-192,by omega⟩

end Levine.BookPair.Verified.Numeric
