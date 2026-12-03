import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part3
import Levine.BookPairInteger.Slice8225_0000
import Levine.BookPairInteger.Slice8225_0096
import Levine.BookPairInteger.Slice8225_0192
import Levine.BookPairInteger.Slice8225_0288
import Levine.BookPairInteger.Slice8225_0384
import Levine.BookPairInteger.Slice8225_0480
import Levine.BookPairInteger.Slice8225_0576
import Levine.BookPairInteger.Slice8225_0672
import Levine.BookPairInteger.Slice8225_0768
import Levine.BookPairInteger.Slice8225_0864
import Levine.BookPairInteger.Slice8225_0960
import Levine.BookPairInteger.Slice8226_0000
import Levine.BookPairInteger.Slice8226_0096
import Levine.BookPairInteger.Slice8226_0192
import Levine.BookPairInteger.Slice8226_0288
import Levine.BookPairInteger.Slice8226_0384
import Levine.BookPairInteger.Slice8226_0480
import Levine.BookPairInteger.Slice8226_0576
import Levine.BookPairInteger.Slice8226_0672
import Levine.BookPairInteger.Slice8226_0768
import Levine.BookPairInteger.Slice8226_0864
import Levine.BookPairInteger.Slice8226_0960
import Levine.BookPairInteger.Slice8226_1056
import Levine.BookPairInteger.Slice8227_0000
import Levine.BookPairInteger.Slice8227_0096
import Levine.BookPairInteger.Slice8227_0192
import Levine.BookPairInteger.Slice8227_0288
import Levine.BookPairInteger.Slice8227_0384
import Levine.BookPairInteger.Slice8227_0480
import Levine.BookPairInteger.Slice8227_0576
import Levine.BookPairInteger.Slice8227_0672
import Levine.BookPairInteger.Slice8227_0768
import Levine.BookPairInteger.Slice8227_0864
import Levine.BookPairInteger.Slice8227_0960
import Levine.BookPairInteger.Slice8227_1056
import Levine.BookPairInteger.Slice8228_0000
import Levine.BookPairInteger.Slice8228_0096
import Levine.BookPairInteger.Slice8228_0192
import Levine.BookPairInteger.Slice8229_0000
import Levine.BookPairInteger.Slice8229_0096
import Levine.BookPairInteger.Slice8229_0192
import Levine.BookPairMachineSound
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows8225_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8225) PriceData.ledger8225 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8225) PriceData.ledger8225 9 2 ClassNumbers.base8225 ClassNumbers.cap8225
    ClassModels.verified8225.1 ClassModels.verified8225.2.1 ClassModels.verified8225.2.2.1 ClassModels.verified8225.2.2.2 96 0 96 IntegerChecks.batch8225_0000 k

private theorem windows8225_0096 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8225) PriceData.ledger8225 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8225) PriceData.ledger8225 9 2 ClassNumbers.base8225 ClassNumbers.cap8225
    ClassModels.verified8225.1 ClassModels.verified8225.2.1 ClassModels.verified8225.2.2.1 ClassModels.verified8225.2.2.2 96 96 96 IntegerChecks.batch8225_0096 k

private theorem windows8225_0192 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8225) PriceData.ledger8225 96 (192+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8225) PriceData.ledger8225 9 2 ClassNumbers.base8225 ClassNumbers.cap8225
    ClassModels.verified8225.1 ClassModels.verified8225.2.1 ClassModels.verified8225.2.2.1 ClassModels.verified8225.2.2.2 96 192 96 IntegerChecks.batch8225_0192 k

private theorem windows8225_0288 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8225) PriceData.ledger8225 96 (288+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8225) PriceData.ledger8225 9 2 ClassNumbers.base8225 ClassNumbers.cap8225
    ClassModels.verified8225.1 ClassModels.verified8225.2.1 ClassModels.verified8225.2.2.1 ClassModels.verified8225.2.2.2 96 288 96 IntegerChecks.batch8225_0288 k

private theorem windows8225_0384 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8225) PriceData.ledger8225 96 (384+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8225) PriceData.ledger8225 9 2 ClassNumbers.base8225 ClassNumbers.cap8225
    ClassModels.verified8225.1 ClassModels.verified8225.2.1 ClassModels.verified8225.2.2.1 ClassModels.verified8225.2.2.2 96 384 96 IntegerChecks.batch8225_0384 k

private theorem windows8225_0480 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8225) PriceData.ledger8225 96 (480+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8225) PriceData.ledger8225 9 2 ClassNumbers.base8225 ClassNumbers.cap8225
    ClassModels.verified8225.1 ClassModels.verified8225.2.1 ClassModels.verified8225.2.2.1 ClassModels.verified8225.2.2.2 96 480 96 IntegerChecks.batch8225_0480 k

private theorem windows8225_0576 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8225) PriceData.ledger8225 96 (576+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8225) PriceData.ledger8225 9 2 ClassNumbers.base8225 ClassNumbers.cap8225
    ClassModels.verified8225.1 ClassModels.verified8225.2.1 ClassModels.verified8225.2.2.1 ClassModels.verified8225.2.2.2 96 576 96 IntegerChecks.batch8225_0576 k

private theorem windows8225_0672 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8225) PriceData.ledger8225 96 (672+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8225) PriceData.ledger8225 9 2 ClassNumbers.base8225 ClassNumbers.cap8225
    ClassModels.verified8225.1 ClassModels.verified8225.2.1 ClassModels.verified8225.2.2.1 ClassModels.verified8225.2.2.2 96 672 96 IntegerChecks.batch8225_0672 k

private theorem windows8225_0768 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8225) PriceData.ledger8225 96 (768+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8225) PriceData.ledger8225 9 2 ClassNumbers.base8225 ClassNumbers.cap8225
    ClassModels.verified8225.1 ClassModels.verified8225.2.1 ClassModels.verified8225.2.2.1 ClassModels.verified8225.2.2.2 96 768 96 IntegerChecks.batch8225_0768 k

private theorem windows8225_0864 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8225) PriceData.ledger8225 96 (864+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8225) PriceData.ledger8225 9 2 ClassNumbers.base8225 ClassNumbers.cap8225
    ClassModels.verified8225.1 ClassModels.verified8225.2.1 ClassModels.verified8225.2.2.1 ClassModels.verified8225.2.2.2 96 864 96 IntegerChecks.batch8225_0864 k

private theorem windows8225_0960 (k : Fin 60) :
    Arithmetic.paidWindow (catalogue 8225) PriceData.ledger8225 96 (960+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8225) PriceData.ledger8225 9 2 ClassNumbers.base8225 ClassNumbers.cap8225
    ClassModels.verified8225.1 ClassModels.verified8225.2.1 ClassModels.verified8225.2.2.1 ClassModels.verified8225.2.2.2 96 960 60 IntegerChecks.batch8225_0960 k

theorem numeric8225 (i : Fin PriceData.ledger8225.ticketCount) :
    Supported (catalogue 8225) (PriceData.ledger8225.ticket i).terms
      (PriceData.ledger8225.ticket i).price (PriceData.ledger8225.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 1020 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows8225_0000 ⟨k.val-0,by omega⟩
  by_cases h1 : k.val<192
  · have eq : 96+(k.val-96)=k.val := by omega
    simpa only [eq] using windows8225_0096 ⟨k.val-96,by omega⟩
  by_cases h2 : k.val<288
  · have eq : 192+(k.val-192)=k.val := by omega
    simpa only [eq] using windows8225_0192 ⟨k.val-192,by omega⟩
  by_cases h3 : k.val<384
  · have eq : 288+(k.val-288)=k.val := by omega
    simpa only [eq] using windows8225_0288 ⟨k.val-288,by omega⟩
  by_cases h4 : k.val<480
  · have eq : 384+(k.val-384)=k.val := by omega
    simpa only [eq] using windows8225_0384 ⟨k.val-384,by omega⟩
  by_cases h5 : k.val<576
  · have eq : 480+(k.val-480)=k.val := by omega
    simpa only [eq] using windows8225_0480 ⟨k.val-480,by omega⟩
  by_cases h6 : k.val<672
  · have eq : 576+(k.val-576)=k.val := by omega
    simpa only [eq] using windows8225_0576 ⟨k.val-576,by omega⟩
  by_cases h7 : k.val<768
  · have eq : 672+(k.val-672)=k.val := by omega
    simpa only [eq] using windows8225_0672 ⟨k.val-672,by omega⟩
  by_cases h8 : k.val<864
  · have eq : 768+(k.val-768)=k.val := by omega
    simpa only [eq] using windows8225_0768 ⟨k.val-768,by omega⟩
  by_cases h9 : k.val<960
  · have eq : 864+(k.val-864)=k.val := by omega
    simpa only [eq] using windows8225_0864 ⟨k.val-864,by omega⟩
  have eq : 960+(k.val-960)=k.val := by omega
  simpa only [eq] using windows8225_0960 ⟨k.val-960,by omega⟩

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows8226_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8226) PriceData.ledger8226 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8226) PriceData.ledger8226 10 2 ClassNumbers.base8226 ClassNumbers.cap8226
    ClassModels.verified8226.1 ClassModels.verified8226.2.1 ClassModels.verified8226.2.2.1 ClassModels.verified8226.2.2.2 96 0 96 IntegerChecks.batch8226_0000 k

private theorem windows8226_0096 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8226) PriceData.ledger8226 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8226) PriceData.ledger8226 10 2 ClassNumbers.base8226 ClassNumbers.cap8226
    ClassModels.verified8226.1 ClassModels.verified8226.2.1 ClassModels.verified8226.2.2.1 ClassModels.verified8226.2.2.2 96 96 96 IntegerChecks.batch8226_0096 k

private theorem windows8226_0192 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8226) PriceData.ledger8226 96 (192+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8226) PriceData.ledger8226 10 2 ClassNumbers.base8226 ClassNumbers.cap8226
    ClassModels.verified8226.1 ClassModels.verified8226.2.1 ClassModels.verified8226.2.2.1 ClassModels.verified8226.2.2.2 96 192 96 IntegerChecks.batch8226_0192 k

private theorem windows8226_0288 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8226) PriceData.ledger8226 96 (288+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8226) PriceData.ledger8226 10 2 ClassNumbers.base8226 ClassNumbers.cap8226
    ClassModels.verified8226.1 ClassModels.verified8226.2.1 ClassModels.verified8226.2.2.1 ClassModels.verified8226.2.2.2 96 288 96 IntegerChecks.batch8226_0288 k

private theorem windows8226_0384 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8226) PriceData.ledger8226 96 (384+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8226) PriceData.ledger8226 10 2 ClassNumbers.base8226 ClassNumbers.cap8226
    ClassModels.verified8226.1 ClassModels.verified8226.2.1 ClassModels.verified8226.2.2.1 ClassModels.verified8226.2.2.2 96 384 96 IntegerChecks.batch8226_0384 k

private theorem windows8226_0480 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8226) PriceData.ledger8226 96 (480+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8226) PriceData.ledger8226 10 2 ClassNumbers.base8226 ClassNumbers.cap8226
    ClassModels.verified8226.1 ClassModels.verified8226.2.1 ClassModels.verified8226.2.2.1 ClassModels.verified8226.2.2.2 96 480 96 IntegerChecks.batch8226_0480 k

private theorem windows8226_0576 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8226) PriceData.ledger8226 96 (576+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8226) PriceData.ledger8226 10 2 ClassNumbers.base8226 ClassNumbers.cap8226
    ClassModels.verified8226.1 ClassModels.verified8226.2.1 ClassModels.verified8226.2.2.1 ClassModels.verified8226.2.2.2 96 576 96 IntegerChecks.batch8226_0576 k

private theorem windows8226_0672 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8226) PriceData.ledger8226 96 (672+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8226) PriceData.ledger8226 10 2 ClassNumbers.base8226 ClassNumbers.cap8226
    ClassModels.verified8226.1 ClassModels.verified8226.2.1 ClassModels.verified8226.2.2.1 ClassModels.verified8226.2.2.2 96 672 96 IntegerChecks.batch8226_0672 k

private theorem windows8226_0768 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8226) PriceData.ledger8226 96 (768+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8226) PriceData.ledger8226 10 2 ClassNumbers.base8226 ClassNumbers.cap8226
    ClassModels.verified8226.1 ClassModels.verified8226.2.1 ClassModels.verified8226.2.2.1 ClassModels.verified8226.2.2.2 96 768 96 IntegerChecks.batch8226_0768 k

private theorem windows8226_0864 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8226) PriceData.ledger8226 96 (864+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8226) PriceData.ledger8226 10 2 ClassNumbers.base8226 ClassNumbers.cap8226
    ClassModels.verified8226.1 ClassModels.verified8226.2.1 ClassModels.verified8226.2.2.1 ClassModels.verified8226.2.2.2 96 864 96 IntegerChecks.batch8226_0864 k

private theorem windows8226_0960 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8226) PriceData.ledger8226 96 (960+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8226) PriceData.ledger8226 10 2 ClassNumbers.base8226 ClassNumbers.cap8226
    ClassModels.verified8226.1 ClassModels.verified8226.2.1 ClassModels.verified8226.2.2.1 ClassModels.verified8226.2.2.2 96 960 96 IntegerChecks.batch8226_0960 k

private theorem windows8226_1056 (k : Fin 13) :
    Arithmetic.paidWindow (catalogue 8226) PriceData.ledger8226 96 (1056+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8226) PriceData.ledger8226 10 2 ClassNumbers.base8226 ClassNumbers.cap8226
    ClassModels.verified8226.1 ClassModels.verified8226.2.1 ClassModels.verified8226.2.2.1 ClassModels.verified8226.2.2.2 96 1056 13 IntegerChecks.batch8226_1056 k

theorem numeric8226 (i : Fin PriceData.ledger8226.ticketCount) :
    Supported (catalogue 8226) (PriceData.ledger8226.ticket i).terms
      (PriceData.ledger8226.ticket i).price (PriceData.ledger8226.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 1069 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows8226_0000 ⟨k.val-0,by omega⟩
  by_cases h1 : k.val<192
  · have eq : 96+(k.val-96)=k.val := by omega
    simpa only [eq] using windows8226_0096 ⟨k.val-96,by omega⟩
  by_cases h2 : k.val<288
  · have eq : 192+(k.val-192)=k.val := by omega
    simpa only [eq] using windows8226_0192 ⟨k.val-192,by omega⟩
  by_cases h3 : k.val<384
  · have eq : 288+(k.val-288)=k.val := by omega
    simpa only [eq] using windows8226_0288 ⟨k.val-288,by omega⟩
  by_cases h4 : k.val<480
  · have eq : 384+(k.val-384)=k.val := by omega
    simpa only [eq] using windows8226_0384 ⟨k.val-384,by omega⟩
  by_cases h5 : k.val<576
  · have eq : 480+(k.val-480)=k.val := by omega
    simpa only [eq] using windows8226_0480 ⟨k.val-480,by omega⟩
  by_cases h6 : k.val<672
  · have eq : 576+(k.val-576)=k.val := by omega
    simpa only [eq] using windows8226_0576 ⟨k.val-576,by omega⟩
  by_cases h7 : k.val<768
  · have eq : 672+(k.val-672)=k.val := by omega
    simpa only [eq] using windows8226_0672 ⟨k.val-672,by omega⟩
  by_cases h8 : k.val<864
  · have eq : 768+(k.val-768)=k.val := by omega
    simpa only [eq] using windows8226_0768 ⟨k.val-768,by omega⟩
  by_cases h9 : k.val<960
  · have eq : 864+(k.val-864)=k.val := by omega
    simpa only [eq] using windows8226_0864 ⟨k.val-864,by omega⟩
  by_cases h10 : k.val<1056
  · have eq : 960+(k.val-960)=k.val := by omega
    simpa only [eq] using windows8226_0960 ⟨k.val-960,by omega⟩
  have eq : 1056+(k.val-1056)=k.val := by omega
  simpa only [eq] using windows8226_1056 ⟨k.val-1056,by omega⟩

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows8227_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8227) PriceData.ledger8227 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8227) PriceData.ledger8227 10 2 ClassNumbers.base8227 ClassNumbers.cap8227
    ClassModels.verified8227.1 ClassModels.verified8227.2.1 ClassModels.verified8227.2.2.1 ClassModels.verified8227.2.2.2 96 0 96 IntegerChecks.batch8227_0000 k

private theorem windows8227_0096 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8227) PriceData.ledger8227 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8227) PriceData.ledger8227 10 2 ClassNumbers.base8227 ClassNumbers.cap8227
    ClassModels.verified8227.1 ClassModels.verified8227.2.1 ClassModels.verified8227.2.2.1 ClassModels.verified8227.2.2.2 96 96 96 IntegerChecks.batch8227_0096 k

private theorem windows8227_0192 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8227) PriceData.ledger8227 96 (192+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8227) PriceData.ledger8227 10 2 ClassNumbers.base8227 ClassNumbers.cap8227
    ClassModels.verified8227.1 ClassModels.verified8227.2.1 ClassModels.verified8227.2.2.1 ClassModels.verified8227.2.2.2 96 192 96 IntegerChecks.batch8227_0192 k

private theorem windows8227_0288 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8227) PriceData.ledger8227 96 (288+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8227) PriceData.ledger8227 10 2 ClassNumbers.base8227 ClassNumbers.cap8227
    ClassModels.verified8227.1 ClassModels.verified8227.2.1 ClassModels.verified8227.2.2.1 ClassModels.verified8227.2.2.2 96 288 96 IntegerChecks.batch8227_0288 k

private theorem windows8227_0384 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8227) PriceData.ledger8227 96 (384+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8227) PriceData.ledger8227 10 2 ClassNumbers.base8227 ClassNumbers.cap8227
    ClassModels.verified8227.1 ClassModels.verified8227.2.1 ClassModels.verified8227.2.2.1 ClassModels.verified8227.2.2.2 96 384 96 IntegerChecks.batch8227_0384 k

private theorem windows8227_0480 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8227) PriceData.ledger8227 96 (480+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8227) PriceData.ledger8227 10 2 ClassNumbers.base8227 ClassNumbers.cap8227
    ClassModels.verified8227.1 ClassModels.verified8227.2.1 ClassModels.verified8227.2.2.1 ClassModels.verified8227.2.2.2 96 480 96 IntegerChecks.batch8227_0480 k

private theorem windows8227_0576 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8227) PriceData.ledger8227 96 (576+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8227) PriceData.ledger8227 10 2 ClassNumbers.base8227 ClassNumbers.cap8227
    ClassModels.verified8227.1 ClassModels.verified8227.2.1 ClassModels.verified8227.2.2.1 ClassModels.verified8227.2.2.2 96 576 96 IntegerChecks.batch8227_0576 k

private theorem windows8227_0672 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8227) PriceData.ledger8227 96 (672+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8227) PriceData.ledger8227 10 2 ClassNumbers.base8227 ClassNumbers.cap8227
    ClassModels.verified8227.1 ClassModels.verified8227.2.1 ClassModels.verified8227.2.2.1 ClassModels.verified8227.2.2.2 96 672 96 IntegerChecks.batch8227_0672 k

private theorem windows8227_0768 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8227) PriceData.ledger8227 96 (768+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8227) PriceData.ledger8227 10 2 ClassNumbers.base8227 ClassNumbers.cap8227
    ClassModels.verified8227.1 ClassModels.verified8227.2.1 ClassModels.verified8227.2.2.1 ClassModels.verified8227.2.2.2 96 768 96 IntegerChecks.batch8227_0768 k

private theorem windows8227_0864 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8227) PriceData.ledger8227 96 (864+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8227) PriceData.ledger8227 10 2 ClassNumbers.base8227 ClassNumbers.cap8227
    ClassModels.verified8227.1 ClassModels.verified8227.2.1 ClassModels.verified8227.2.2.1 ClassModels.verified8227.2.2.2 96 864 96 IntegerChecks.batch8227_0864 k

private theorem windows8227_0960 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8227) PriceData.ledger8227 96 (960+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8227) PriceData.ledger8227 10 2 ClassNumbers.base8227 ClassNumbers.cap8227
    ClassModels.verified8227.1 ClassModels.verified8227.2.1 ClassModels.verified8227.2.2.1 ClassModels.verified8227.2.2.2 96 960 96 IntegerChecks.batch8227_0960 k

private theorem windows8227_1056 (k : Fin 84) :
    Arithmetic.paidWindow (catalogue 8227) PriceData.ledger8227 96 (1056+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8227) PriceData.ledger8227 10 2 ClassNumbers.base8227 ClassNumbers.cap8227
    ClassModels.verified8227.1 ClassModels.verified8227.2.1 ClassModels.verified8227.2.2.1 ClassModels.verified8227.2.2.2 96 1056 84 IntegerChecks.batch8227_1056 k

theorem numeric8227 (i : Fin PriceData.ledger8227.ticketCount) :
    Supported (catalogue 8227) (PriceData.ledger8227.ticket i).terms
      (PriceData.ledger8227.ticket i).price (PriceData.ledger8227.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 1140 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows8227_0000 ⟨k.val-0,by omega⟩
  by_cases h1 : k.val<192
  · have eq : 96+(k.val-96)=k.val := by omega
    simpa only [eq] using windows8227_0096 ⟨k.val-96,by omega⟩
  by_cases h2 : k.val<288
  · have eq : 192+(k.val-192)=k.val := by omega
    simpa only [eq] using windows8227_0192 ⟨k.val-192,by omega⟩
  by_cases h3 : k.val<384
  · have eq : 288+(k.val-288)=k.val := by omega
    simpa only [eq] using windows8227_0288 ⟨k.val-288,by omega⟩
  by_cases h4 : k.val<480
  · have eq : 384+(k.val-384)=k.val := by omega
    simpa only [eq] using windows8227_0384 ⟨k.val-384,by omega⟩
  by_cases h5 : k.val<576
  · have eq : 480+(k.val-480)=k.val := by omega
    simpa only [eq] using windows8227_0480 ⟨k.val-480,by omega⟩
  by_cases h6 : k.val<672
  · have eq : 576+(k.val-576)=k.val := by omega
    simpa only [eq] using windows8227_0576 ⟨k.val-576,by omega⟩
  by_cases h7 : k.val<768
  · have eq : 672+(k.val-672)=k.val := by omega
    simpa only [eq] using windows8227_0672 ⟨k.val-672,by omega⟩
  by_cases h8 : k.val<864
  · have eq : 768+(k.val-768)=k.val := by omega
    simpa only [eq] using windows8227_0768 ⟨k.val-768,by omega⟩
  by_cases h9 : k.val<960
  · have eq : 864+(k.val-864)=k.val := by omega
    simpa only [eq] using windows8227_0864 ⟨k.val-864,by omega⟩
  by_cases h10 : k.val<1056
  · have eq : 960+(k.val-960)=k.val := by omega
    simpa only [eq] using windows8227_0960 ⟨k.val-960,by omega⟩
  have eq : 1056+(k.val-1056)=k.val := by omega
  simpa only [eq] using windows8227_1056 ⟨k.val-1056,by omega⟩

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows8228_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8228) PriceData.ledger8228 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8228) PriceData.ledger8228 9 2 ClassNumbers.base8228 ClassNumbers.cap8228
    ClassModels.verified8228.1 ClassModels.verified8228.2.1 ClassModels.verified8228.2.2.1 ClassModels.verified8228.2.2.2 96 0 96 IntegerChecks.batch8228_0000 k

private theorem windows8228_0096 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8228) PriceData.ledger8228 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8228) PriceData.ledger8228 9 2 ClassNumbers.base8228 ClassNumbers.cap8228
    ClassModels.verified8228.1 ClassModels.verified8228.2.1 ClassModels.verified8228.2.2.1 ClassModels.verified8228.2.2.2 96 96 96 IntegerChecks.batch8228_0096 k

private theorem windows8228_0192 (k : Fin 54) :
    Arithmetic.paidWindow (catalogue 8228) PriceData.ledger8228 96 (192+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8228) PriceData.ledger8228 9 2 ClassNumbers.base8228 ClassNumbers.cap8228
    ClassModels.verified8228.1 ClassModels.verified8228.2.1 ClassModels.verified8228.2.2.1 ClassModels.verified8228.2.2.2 96 192 54 IntegerChecks.batch8228_0192 k

theorem numeric8228 (i : Fin PriceData.ledger8228.ticketCount) :
    Supported (catalogue 8228) (PriceData.ledger8228.ticket i).terms
      (PriceData.ledger8228.ticket i).price (PriceData.ledger8228.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 246 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows8228_0000 ⟨k.val-0,by omega⟩
  by_cases h1 : k.val<192
  · have eq : 96+(k.val-96)=k.val := by omega
    simpa only [eq] using windows8228_0096 ⟨k.val-96,by omega⟩
  have eq : 192+(k.val-192)=k.val := by omega
  simpa only [eq] using windows8228_0192 ⟨k.val-192,by omega⟩

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows8229_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8229) PriceData.ledger8229 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8229) PriceData.ledger8229 9 2 ClassNumbers.base8229 ClassNumbers.cap8229
    ClassModels.verified8229.1 ClassModels.verified8229.2.1 ClassModels.verified8229.2.2.1 ClassModels.verified8229.2.2.2 96 0 96 IntegerChecks.batch8229_0000 k

private theorem windows8229_0096 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8229) PriceData.ledger8229 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8229) PriceData.ledger8229 9 2 ClassNumbers.base8229 ClassNumbers.cap8229
    ClassModels.verified8229.1 ClassModels.verified8229.2.1 ClassModels.verified8229.2.2.1 ClassModels.verified8229.2.2.2 96 96 96 IntegerChecks.batch8229_0096 k

private theorem windows8229_0192 (k : Fin 50) :
    Arithmetic.paidWindow (catalogue 8229) PriceData.ledger8229 96 (192+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8229) PriceData.ledger8229 9 2 ClassNumbers.base8229 ClassNumbers.cap8229
    ClassModels.verified8229.1 ClassModels.verified8229.2.1 ClassModels.verified8229.2.2.1 ClassModels.verified8229.2.2.2 96 192 50 IntegerChecks.batch8229_0192 k

theorem numeric8229 (i : Fin PriceData.ledger8229.ticketCount) :
    Supported (catalogue 8229) (PriceData.ledger8229.ticket i).terms
      (PriceData.ledger8229.ticket i).price (PriceData.ledger8229.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 242 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows8229_0000 ⟨k.val-0,by omega⟩
  by_cases h1 : k.val<192
  · have eq : 96+(k.val-96)=k.val := by omega
    simpa only [eq] using windows8229_0096 ⟨k.val-96,by omega⟩
  have eq : 192+(k.val-192)=k.val := by omega
  simpa only [eq] using windows8229_0192 ⟨k.val-192,by omega⟩

end Levine.BookPair.PriceArithmetic
