import Levine.BookPairPriceArithmetic.SelectedPart057
import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part2
import Levine.BookPairInteger.Part048B00
import Levine.BookPairInteger.Part048B01
import Levine.BookPairInteger.Part048B02
import Levine.BookPairInteger.Part048B03
import Levine.BookPairInteger.Part049B00
import Levine.BookPairInteger.Part049B01
import Levine.BookPairInteger.Part049B02
import Levine.BookPairInteger.Part049B03
import Levine.BookPairInteger.Part050B00
import Levine.BookPairInteger.Part050B01
import Levine.BookPairInteger.Part050B02
import Levine.BookPairInteger.Part050B03
import Levine.BookPairInteger.Slice2922_0000
import Levine.BookPairInteger.Slice2922_0096
import Levine.BookPairInteger.Slice2922_0192
import Levine.BookPairInteger.Slice2922_0288
import Levine.BookPairInteger.Slice2922_0384
import Levine.BookPairInteger.Slice2923_0000
import Levine.BookPairInteger.Slice2923_0096
import Levine.BookPairInteger.Slice2923_0192
import Levine.BookPairMachineSound
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows2922_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 2922) PriceData.ledger2922 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 2922) PriceData.ledger2922 10 0 ClassNumbers.base2922 ClassNumbers.cap2922
    ClassModels.verified2922.1 ClassModels.verified2922.2.1 ClassModels.verified2922.2.2.1 ClassModels.verified2922.2.2.2 96 0 96 IntegerChecks.batch2922_0000 k

private theorem windows2922_0096 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 2922) PriceData.ledger2922 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 2922) PriceData.ledger2922 10 0 ClassNumbers.base2922 ClassNumbers.cap2922
    ClassModels.verified2922.1 ClassModels.verified2922.2.1 ClassModels.verified2922.2.2.1 ClassModels.verified2922.2.2.2 96 96 96 IntegerChecks.batch2922_0096 k

private theorem windows2922_0192 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 2922) PriceData.ledger2922 96 (192+k.val) :=
  Projected.paidWindow_of_batch (catalogue 2922) PriceData.ledger2922 10 0 ClassNumbers.base2922 ClassNumbers.cap2922
    ClassModels.verified2922.1 ClassModels.verified2922.2.1 ClassModels.verified2922.2.2.1 ClassModels.verified2922.2.2.2 96 192 96 IntegerChecks.batch2922_0192 k

private theorem windows2922_0288 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 2922) PriceData.ledger2922 96 (288+k.val) :=
  Projected.paidWindow_of_batch (catalogue 2922) PriceData.ledger2922 10 0 ClassNumbers.base2922 ClassNumbers.cap2922
    ClassModels.verified2922.1 ClassModels.verified2922.2.1 ClassModels.verified2922.2.2.1 ClassModels.verified2922.2.2.2 96 288 96 IntegerChecks.batch2922_0288 k

private theorem windows2922_0384 (k : Fin 53) :
    Arithmetic.paidWindow (catalogue 2922) PriceData.ledger2922 96 (384+k.val) :=
  Projected.paidWindow_of_batch (catalogue 2922) PriceData.ledger2922 10 0 ClassNumbers.base2922 ClassNumbers.cap2922
    ClassModels.verified2922.1 ClassModels.verified2922.2.1 ClassModels.verified2922.2.2.1 ClassModels.verified2922.2.2.2 96 384 53 IntegerChecks.batch2922_0384 k

theorem numeric2922 (i : Fin PriceData.ledger2922.ticketCount) :
    Supported (catalogue 2922) (PriceData.ledger2922.ticket i).terms
      (PriceData.ledger2922.ticket i).price (PriceData.ledger2922.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 437 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows2922_0000 ⟨k.val-0,by omega⟩
  by_cases h1 : k.val<192
  · have eq : 96+(k.val-96)=k.val := by omega
    simpa only [eq] using windows2922_0096 ⟨k.val-96,by omega⟩
  by_cases h2 : k.val<288
  · have eq : 192+(k.val-192)=k.val := by omega
    simpa only [eq] using windows2922_0192 ⟨k.val-192,by omega⟩
  by_cases h3 : k.val<384
  · have eq : 288+(k.val-288)=k.val := by omega
    simpa only [eq] using windows2922_0288 ⟨k.val-288,by omega⟩
  have eq : 384+(k.val-384)=k.val := by omega
  simpa only [eq] using windows2922_0384 ⟨k.val-384,by omega⟩

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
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

end Levine.BookPair.PriceArithmetic
