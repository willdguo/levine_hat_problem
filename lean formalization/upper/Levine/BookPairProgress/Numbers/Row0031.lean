import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part1
import Levine.BookPairInteger.Slice0031_0000
import Levine.BookPairInteger.Slice0031_0096
import Levine.BookPairInteger.Slice0031_0192
import Levine.BookPairInteger.Slice0031_0288
import Levine.BookPairInteger.Slice0031_0384
import Levine.BookPairInteger.Slice0031_0480
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part012
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows0031_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 31) PriceData.ledger0031 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 31) PriceData.ledger0031 10 0 ClassNumbers.base0031 ClassNumbers.cap0031
    ClassModels.verified0031.1 ClassModels.verified0031.2.1 ClassModels.verified0031.2.2.1 ClassModels.verified0031.2.2.2 96 0 96 IntegerChecks.batch0031_0000 k

private theorem windows0031_0096 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 31) PriceData.ledger0031 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 31) PriceData.ledger0031 10 0 ClassNumbers.base0031 ClassNumbers.cap0031
    ClassModels.verified0031.1 ClassModels.verified0031.2.1 ClassModels.verified0031.2.2.1 ClassModels.verified0031.2.2.2 96 96 96 IntegerChecks.batch0031_0096 k

private theorem windows0031_0192 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 31) PriceData.ledger0031 96 (192+k.val) :=
  Projected.paidWindow_of_batch (catalogue 31) PriceData.ledger0031 10 0 ClassNumbers.base0031 ClassNumbers.cap0031
    ClassModels.verified0031.1 ClassModels.verified0031.2.1 ClassModels.verified0031.2.2.1 ClassModels.verified0031.2.2.2 96 192 96 IntegerChecks.batch0031_0192 k

private theorem windows0031_0288 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 31) PriceData.ledger0031 96 (288+k.val) :=
  Projected.paidWindow_of_batch (catalogue 31) PriceData.ledger0031 10 0 ClassNumbers.base0031 ClassNumbers.cap0031
    ClassModels.verified0031.1 ClassModels.verified0031.2.1 ClassModels.verified0031.2.2.1 ClassModels.verified0031.2.2.2 96 288 96 IntegerChecks.batch0031_0288 k

private theorem windows0031_0384 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 31) PriceData.ledger0031 96 (384+k.val) :=
  Projected.paidWindow_of_batch (catalogue 31) PriceData.ledger0031 10 0 ClassNumbers.base0031 ClassNumbers.cap0031
    ClassModels.verified0031.1 ClassModels.verified0031.2.1 ClassModels.verified0031.2.2.1 ClassModels.verified0031.2.2.2 96 384 96 IntegerChecks.batch0031_0384 k

private theorem windows0031_0480 (k : Fin 5) :
    Arithmetic.paidWindow (catalogue 31) PriceData.ledger0031 96 (480+k.val) :=
  Projected.paidWindow_of_batch (catalogue 31) PriceData.ledger0031 10 0 ClassNumbers.base0031 ClassNumbers.cap0031
    ClassModels.verified0031.1 ClassModels.verified0031.2.1 ClassModels.verified0031.2.2.1 ClassModels.verified0031.2.2.2 96 480 5 IntegerChecks.batch0031_0480 k

theorem numeric0031 (i : Fin PriceData.ledger0031.ticketCount) :
    Supported (catalogue 31) (PriceData.ledger0031.ticket i).terms
      (PriceData.ledger0031.ticket i).price (PriceData.ledger0031.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 485 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0031_0000 ⟨k.val-0,by omega⟩
  by_cases h1 : k.val<192
  · have eq : 96+(k.val-96)=k.val := by omega
    simpa only [eq] using windows0031_0096 ⟨k.val-96,by omega⟩
  by_cases h2 : k.val<288
  · have eq : 192+(k.val-192)=k.val := by omega
    simpa only [eq] using windows0031_0192 ⟨k.val-192,by omega⟩
  by_cases h3 : k.val<384
  · have eq : 288+(k.val-288)=k.val := by omega
    simpa only [eq] using windows0031_0288 ⟨k.val-288,by omega⟩
  by_cases h4 : k.val<480
  · have eq : 384+(k.val-384)=k.val := by omega
    simpa only [eq] using windows0031_0384 ⟨k.val-384,by omega⟩
  have eq : 480+(k.val-480)=k.val := by omega
  simpa only [eq] using windows0031_0480 ⟨k.val-480,by omega⟩

end Levine.BookPair.Verified.Numeric
