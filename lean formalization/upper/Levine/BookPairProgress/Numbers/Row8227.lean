import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part3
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
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part074
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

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

end Levine.BookPair.Verified.Numeric
