import Levine.BookPairPriceArithmetic.ReadyPart004
import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part0
import Levine.BookPairInteger.Part002B00
import Levine.BookPairInteger.Part004B00
import Levine.BookPairInteger.Slice0000_0000
import Levine.BookPairInteger.Slice0000_0096
import Levine.BookPairInteger.Slice0000_0192
import Levine.BookPairInteger.Slice0000_0288
import Levine.BookPairInteger.Slice0000_0384
import Levine.BookPairInteger.Slice0000_0480
import Levine.BookPairInteger.Slice0000_0576
import Levine.BookPairInteger.Slice0000_0672
import Levine.BookPairInteger.Slice0000_0768
import Levine.BookPairInteger.Slice0000_0864
import Levine.BookPairInteger.Slice0000_0960
import Levine.BookPairInteger.Slice0001_0000
import Levine.BookPairInteger.Slice0001_0096
import Levine.BookPairInteger.Slice0001_0192
import Levine.BookPairInteger.Slice0001_0288
import Levine.BookPairInteger.Slice0001_0384
import Levine.BookPairInteger.Slice0001_0480
import Levine.BookPairInteger.Slice0001_0576
import Levine.BookPairInteger.Slice0001_0672
import Levine.BookPairInteger.Slice0001_0768
import Levine.BookPairInteger.Slice0001_0864
import Levine.BookPairInteger.Slice0001_0960
import Levine.BookPairInteger.Slice0001_1056
import Levine.BookPairInteger.Slice0001_1152
import Levine.BookPairInteger.Slice0001_1248
import Levine.BookPairInteger.Slice0001_1344
import Levine.BookPairInteger.Slice0001_1440
import Levine.BookPairInteger.Slice0001_1536
import Levine.BookPairInteger.Slice0001_1632
import Levine.BookPairInteger.Slice0001_1728
import Levine.BookPairInteger.Slice0001_1824
import Levine.BookPairInteger.Slice0001_1920
import Levine.BookPairInteger.Slice0001_2016
import Levine.BookPairInteger.Slice0003_0000
import Levine.BookPairInteger.Slice0003_0096
import Levine.BookPairInteger.Slice0003_0192
import Levine.BookPairInteger.Slice0004_0000
import Levine.BookPairInteger.Slice0004_0096
import Levine.BookPairInteger.Slice0004_0192
import Levine.BookPairInteger.Slice0004_0288
import Levine.BookPairInteger.Slice0004_0384
import Levine.BookPairInteger.Slice0004_0480
import Levine.BookPairInteger.Slice0004_0576
import Levine.BookPairInteger.Slice0004_0672
import Levine.BookPairInteger.Slice0006_0000
import Levine.BookPairInteger.Slice0006_0096
import Levine.BookPairMachineSound
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows0000_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 0) PriceData.ledger0000 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 0) PriceData.ledger0000 9 0 ClassNumbers.base0000 ClassNumbers.cap0000
    ClassModels.verified0000.1 ClassModels.verified0000.2.1 ClassModels.verified0000.2.2.1 ClassModels.verified0000.2.2.2 96 0 96 IntegerChecks.batch0000_0000 k

private theorem windows0000_0096 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 0) PriceData.ledger0000 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 0) PriceData.ledger0000 9 0 ClassNumbers.base0000 ClassNumbers.cap0000
    ClassModels.verified0000.1 ClassModels.verified0000.2.1 ClassModels.verified0000.2.2.1 ClassModels.verified0000.2.2.2 96 96 96 IntegerChecks.batch0000_0096 k

private theorem windows0000_0192 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 0) PriceData.ledger0000 96 (192+k.val) :=
  Projected.paidWindow_of_batch (catalogue 0) PriceData.ledger0000 9 0 ClassNumbers.base0000 ClassNumbers.cap0000
    ClassModels.verified0000.1 ClassModels.verified0000.2.1 ClassModels.verified0000.2.2.1 ClassModels.verified0000.2.2.2 96 192 96 IntegerChecks.batch0000_0192 k

private theorem windows0000_0288 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 0) PriceData.ledger0000 96 (288+k.val) :=
  Projected.paidWindow_of_batch (catalogue 0) PriceData.ledger0000 9 0 ClassNumbers.base0000 ClassNumbers.cap0000
    ClassModels.verified0000.1 ClassModels.verified0000.2.1 ClassModels.verified0000.2.2.1 ClassModels.verified0000.2.2.2 96 288 96 IntegerChecks.batch0000_0288 k

private theorem windows0000_0384 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 0) PriceData.ledger0000 96 (384+k.val) :=
  Projected.paidWindow_of_batch (catalogue 0) PriceData.ledger0000 9 0 ClassNumbers.base0000 ClassNumbers.cap0000
    ClassModels.verified0000.1 ClassModels.verified0000.2.1 ClassModels.verified0000.2.2.1 ClassModels.verified0000.2.2.2 96 384 96 IntegerChecks.batch0000_0384 k

private theorem windows0000_0480 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 0) PriceData.ledger0000 96 (480+k.val) :=
  Projected.paidWindow_of_batch (catalogue 0) PriceData.ledger0000 9 0 ClassNumbers.base0000 ClassNumbers.cap0000
    ClassModels.verified0000.1 ClassModels.verified0000.2.1 ClassModels.verified0000.2.2.1 ClassModels.verified0000.2.2.2 96 480 96 IntegerChecks.batch0000_0480 k

private theorem windows0000_0576 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 0) PriceData.ledger0000 96 (576+k.val) :=
  Projected.paidWindow_of_batch (catalogue 0) PriceData.ledger0000 9 0 ClassNumbers.base0000 ClassNumbers.cap0000
    ClassModels.verified0000.1 ClassModels.verified0000.2.1 ClassModels.verified0000.2.2.1 ClassModels.verified0000.2.2.2 96 576 96 IntegerChecks.batch0000_0576 k

private theorem windows0000_0672 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 0) PriceData.ledger0000 96 (672+k.val) :=
  Projected.paidWindow_of_batch (catalogue 0) PriceData.ledger0000 9 0 ClassNumbers.base0000 ClassNumbers.cap0000
    ClassModels.verified0000.1 ClassModels.verified0000.2.1 ClassModels.verified0000.2.2.1 ClassModels.verified0000.2.2.2 96 672 96 IntegerChecks.batch0000_0672 k

private theorem windows0000_0768 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 0) PriceData.ledger0000 96 (768+k.val) :=
  Projected.paidWindow_of_batch (catalogue 0) PriceData.ledger0000 9 0 ClassNumbers.base0000 ClassNumbers.cap0000
    ClassModels.verified0000.1 ClassModels.verified0000.2.1 ClassModels.verified0000.2.2.1 ClassModels.verified0000.2.2.2 96 768 96 IntegerChecks.batch0000_0768 k

private theorem windows0000_0864 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 0) PriceData.ledger0000 96 (864+k.val) :=
  Projected.paidWindow_of_batch (catalogue 0) PriceData.ledger0000 9 0 ClassNumbers.base0000 ClassNumbers.cap0000
    ClassModels.verified0000.1 ClassModels.verified0000.2.1 ClassModels.verified0000.2.2.1 ClassModels.verified0000.2.2.2 96 864 96 IntegerChecks.batch0000_0864 k

private theorem windows0000_0960 (k : Fin 29) :
    Arithmetic.paidWindow (catalogue 0) PriceData.ledger0000 96 (960+k.val) :=
  Projected.paidWindow_of_batch (catalogue 0) PriceData.ledger0000 9 0 ClassNumbers.base0000 ClassNumbers.cap0000
    ClassModels.verified0000.1 ClassModels.verified0000.2.1 ClassModels.verified0000.2.2.1 ClassModels.verified0000.2.2.2 96 960 29 IntegerChecks.batch0000_0960 k

theorem numeric0000 (i : Fin PriceData.ledger0000.ticketCount) :
    Supported (catalogue 0) (PriceData.ledger0000.ticket i).terms
      (PriceData.ledger0000.ticket i).price (PriceData.ledger0000.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 989 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0000_0000 ⟨k.val-0,by omega⟩
  by_cases h1 : k.val<192
  · have eq : 96+(k.val-96)=k.val := by omega
    simpa only [eq] using windows0000_0096 ⟨k.val-96,by omega⟩
  by_cases h2 : k.val<288
  · have eq : 192+(k.val-192)=k.val := by omega
    simpa only [eq] using windows0000_0192 ⟨k.val-192,by omega⟩
  by_cases h3 : k.val<384
  · have eq : 288+(k.val-288)=k.val := by omega
    simpa only [eq] using windows0000_0288 ⟨k.val-288,by omega⟩
  by_cases h4 : k.val<480
  · have eq : 384+(k.val-384)=k.val := by omega
    simpa only [eq] using windows0000_0384 ⟨k.val-384,by omega⟩
  by_cases h5 : k.val<576
  · have eq : 480+(k.val-480)=k.val := by omega
    simpa only [eq] using windows0000_0480 ⟨k.val-480,by omega⟩
  by_cases h6 : k.val<672
  · have eq : 576+(k.val-576)=k.val := by omega
    simpa only [eq] using windows0000_0576 ⟨k.val-576,by omega⟩
  by_cases h7 : k.val<768
  · have eq : 672+(k.val-672)=k.val := by omega
    simpa only [eq] using windows0000_0672 ⟨k.val-672,by omega⟩
  by_cases h8 : k.val<864
  · have eq : 768+(k.val-768)=k.val := by omega
    simpa only [eq] using windows0000_0768 ⟨k.val-768,by omega⟩
  by_cases h9 : k.val<960
  · have eq : 864+(k.val-864)=k.val := by omega
    simpa only [eq] using windows0000_0864 ⟨k.val-864,by omega⟩
  have eq : 960+(k.val-960)=k.val := by omega
  simpa only [eq] using windows0000_0960 ⟨k.val-960,by omega⟩

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows0001_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 1) PriceData.ledger0001 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
    ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 0 96 IntegerChecks.batch0001_0000 k

private theorem windows0001_0096 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 1) PriceData.ledger0001 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
    ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 96 96 IntegerChecks.batch0001_0096 k

private theorem windows0001_0192 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 1) PriceData.ledger0001 96 (192+k.val) :=
  Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
    ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 192 96 IntegerChecks.batch0001_0192 k

private theorem windows0001_0288 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 1) PriceData.ledger0001 96 (288+k.val) :=
  Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
    ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 288 96 IntegerChecks.batch0001_0288 k

private theorem windows0001_0384 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 1) PriceData.ledger0001 96 (384+k.val) :=
  Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
    ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 384 96 IntegerChecks.batch0001_0384 k

private theorem windows0001_0480 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 1) PriceData.ledger0001 96 (480+k.val) :=
  Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
    ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 480 96 IntegerChecks.batch0001_0480 k

private theorem windows0001_0576 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 1) PriceData.ledger0001 96 (576+k.val) :=
  Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
    ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 576 96 IntegerChecks.batch0001_0576 k

private theorem windows0001_0672 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 1) PriceData.ledger0001 96 (672+k.val) :=
  Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
    ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 672 96 IntegerChecks.batch0001_0672 k

private theorem windows0001_0768 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 1) PriceData.ledger0001 96 (768+k.val) :=
  IntegerChecks.batch0001_0768 k

private theorem windows0001_0864 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 1) PriceData.ledger0001 96 (864+k.val) :=
  Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
    ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 864 96 IntegerChecks.batch0001_0864 k

private theorem windows0001_0960 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 1) PriceData.ledger0001 96 (960+k.val) :=
  Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
    ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 960 96 IntegerChecks.batch0001_0960 k

private theorem windows0001_1056 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 1) PriceData.ledger0001 96 (1056+k.val) :=
  Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
    ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 1056 96 IntegerChecks.batch0001_1056 k

private theorem windows0001_1152 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 1) PriceData.ledger0001 96 (1152+k.val) :=
  Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
    ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 1152 96 IntegerChecks.batch0001_1152 k

private theorem windows0001_1248 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 1) PriceData.ledger0001 96 (1248+k.val) :=
  Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
    ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 1248 96 IntegerChecks.batch0001_1248 k

private theorem windows0001_1344 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 1) PriceData.ledger0001 96 (1344+k.val) :=
  Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
    ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 1344 96 IntegerChecks.batch0001_1344 k

private theorem windows0001_1440 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 1) PriceData.ledger0001 96 (1440+k.val) :=
  Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
    ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 1440 96 IntegerChecks.batch0001_1440 k

private theorem windows0001_1536 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 1) PriceData.ledger0001 96 (1536+k.val) :=
  Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
    ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 1536 96 IntegerChecks.batch0001_1536 k

private theorem windows0001_1632 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 1) PriceData.ledger0001 96 (1632+k.val) :=
  Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
    ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 1632 96 IntegerChecks.batch0001_1632 k

private theorem windows0001_1728 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 1) PriceData.ledger0001 96 (1728+k.val) :=
  Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
    ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 1728 96 IntegerChecks.batch0001_1728 k

private theorem windows0001_1824 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 1) PriceData.ledger0001 96 (1824+k.val) :=
  Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
    ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 1824 96 IntegerChecks.batch0001_1824 k

private theorem windows0001_1920 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 1) PriceData.ledger0001 96 (1920+k.val) :=
  Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
    ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 1920 96 IntegerChecks.batch0001_1920 k

private theorem windows0001_2016 (k : Fin 77) :
    Arithmetic.paidWindow (catalogue 1) PriceData.ledger0001 96 (2016+k.val) :=
  Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
    ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 2016 77 IntegerChecks.batch0001_2016 k

theorem numeric0001 (i : Fin PriceData.ledger0001.ticketCount) :
    Supported (catalogue 1) (PriceData.ledger0001.ticket i).terms
      (PriceData.ledger0001.ticket i).price (PriceData.ledger0001.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 2093 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0001_0000 ⟨k.val-0,by omega⟩
  by_cases h1 : k.val<192
  · have eq : 96+(k.val-96)=k.val := by omega
    simpa only [eq] using windows0001_0096 ⟨k.val-96,by omega⟩
  by_cases h2 : k.val<288
  · have eq : 192+(k.val-192)=k.val := by omega
    simpa only [eq] using windows0001_0192 ⟨k.val-192,by omega⟩
  by_cases h3 : k.val<384
  · have eq : 288+(k.val-288)=k.val := by omega
    simpa only [eq] using windows0001_0288 ⟨k.val-288,by omega⟩
  by_cases h4 : k.val<480
  · have eq : 384+(k.val-384)=k.val := by omega
    simpa only [eq] using windows0001_0384 ⟨k.val-384,by omega⟩
  by_cases h5 : k.val<576
  · have eq : 480+(k.val-480)=k.val := by omega
    simpa only [eq] using windows0001_0480 ⟨k.val-480,by omega⟩
  by_cases h6 : k.val<672
  · have eq : 576+(k.val-576)=k.val := by omega
    simpa only [eq] using windows0001_0576 ⟨k.val-576,by omega⟩
  by_cases h7 : k.val<768
  · have eq : 672+(k.val-672)=k.val := by omega
    simpa only [eq] using windows0001_0672 ⟨k.val-672,by omega⟩
  by_cases h8 : k.val<864
  · have eq : 768+(k.val-768)=k.val := by omega
    simpa only [eq] using windows0001_0768 ⟨k.val-768,by omega⟩
  by_cases h9 : k.val<960
  · have eq : 864+(k.val-864)=k.val := by omega
    simpa only [eq] using windows0001_0864 ⟨k.val-864,by omega⟩
  by_cases h10 : k.val<1056
  · have eq : 960+(k.val-960)=k.val := by omega
    simpa only [eq] using windows0001_0960 ⟨k.val-960,by omega⟩
  by_cases h11 : k.val<1152
  · have eq : 1056+(k.val-1056)=k.val := by omega
    simpa only [eq] using windows0001_1056 ⟨k.val-1056,by omega⟩
  by_cases h12 : k.val<1248
  · have eq : 1152+(k.val-1152)=k.val := by omega
    simpa only [eq] using windows0001_1152 ⟨k.val-1152,by omega⟩
  by_cases h13 : k.val<1344
  · have eq : 1248+(k.val-1248)=k.val := by omega
    simpa only [eq] using windows0001_1248 ⟨k.val-1248,by omega⟩
  by_cases h14 : k.val<1440
  · have eq : 1344+(k.val-1344)=k.val := by omega
    simpa only [eq] using windows0001_1344 ⟨k.val-1344,by omega⟩
  by_cases h15 : k.val<1536
  · have eq : 1440+(k.val-1440)=k.val := by omega
    simpa only [eq] using windows0001_1440 ⟨k.val-1440,by omega⟩
  by_cases h16 : k.val<1632
  · have eq : 1536+(k.val-1536)=k.val := by omega
    simpa only [eq] using windows0001_1536 ⟨k.val-1536,by omega⟩
  by_cases h17 : k.val<1728
  · have eq : 1632+(k.val-1632)=k.val := by omega
    simpa only [eq] using windows0001_1632 ⟨k.val-1632,by omega⟩
  by_cases h18 : k.val<1824
  · have eq : 1728+(k.val-1728)=k.val := by omega
    simpa only [eq] using windows0001_1728 ⟨k.val-1728,by omega⟩
  by_cases h19 : k.val<1920
  · have eq : 1824+(k.val-1824)=k.val := by omega
    simpa only [eq] using windows0001_1824 ⟨k.val-1824,by omega⟩
  by_cases h20 : k.val<2016
  · have eq : 1920+(k.val-1920)=k.val := by omega
    simpa only [eq] using windows0001_1920 ⟨k.val-1920,by omega⟩
  have eq : 2016+(k.val-2016)=k.val := by omega
  simpa only [eq] using windows0001_2016 ⟨k.val-2016,by omega⟩

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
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

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows0004_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 4) PriceData.ledger0004 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 4) PriceData.ledger0004 11 0 ClassNumbers.base0004 ClassNumbers.cap0004
    ClassModels.verified0004.1 ClassModels.verified0004.2.1 ClassModels.verified0004.2.2.1 ClassModels.verified0004.2.2.2 96 0 96 IntegerChecks.batch0004_0000 k

private theorem windows0004_0096 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 4) PriceData.ledger0004 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 4) PriceData.ledger0004 11 0 ClassNumbers.base0004 ClassNumbers.cap0004
    ClassModels.verified0004.1 ClassModels.verified0004.2.1 ClassModels.verified0004.2.2.1 ClassModels.verified0004.2.2.2 96 96 96 IntegerChecks.batch0004_0096 k

private theorem windows0004_0192 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 4) PriceData.ledger0004 96 (192+k.val) :=
  Projected.paidWindow_of_batch (catalogue 4) PriceData.ledger0004 11 0 ClassNumbers.base0004 ClassNumbers.cap0004
    ClassModels.verified0004.1 ClassModels.verified0004.2.1 ClassModels.verified0004.2.2.1 ClassModels.verified0004.2.2.2 96 192 96 IntegerChecks.batch0004_0192 k

private theorem windows0004_0288 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 4) PriceData.ledger0004 96 (288+k.val) :=
  Projected.paidWindow_of_batch (catalogue 4) PriceData.ledger0004 11 0 ClassNumbers.base0004 ClassNumbers.cap0004
    ClassModels.verified0004.1 ClassModels.verified0004.2.1 ClassModels.verified0004.2.2.1 ClassModels.verified0004.2.2.2 96 288 96 IntegerChecks.batch0004_0288 k

private theorem windows0004_0384 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 4) PriceData.ledger0004 96 (384+k.val) :=
  Projected.paidWindow_of_batch (catalogue 4) PriceData.ledger0004 11 0 ClassNumbers.base0004 ClassNumbers.cap0004
    ClassModels.verified0004.1 ClassModels.verified0004.2.1 ClassModels.verified0004.2.2.1 ClassModels.verified0004.2.2.2 96 384 96 IntegerChecks.batch0004_0384 k

private theorem windows0004_0480 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 4) PriceData.ledger0004 96 (480+k.val) :=
  Projected.paidWindow_of_batch (catalogue 4) PriceData.ledger0004 11 0 ClassNumbers.base0004 ClassNumbers.cap0004
    ClassModels.verified0004.1 ClassModels.verified0004.2.1 ClassModels.verified0004.2.2.1 ClassModels.verified0004.2.2.2 96 480 96 IntegerChecks.batch0004_0480 k

private theorem windows0004_0576 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 4) PriceData.ledger0004 96 (576+k.val) :=
  Projected.paidWindow_of_batch (catalogue 4) PriceData.ledger0004 11 0 ClassNumbers.base0004 ClassNumbers.cap0004
    ClassModels.verified0004.1 ClassModels.verified0004.2.1 ClassModels.verified0004.2.2.1 ClassModels.verified0004.2.2.2 96 576 96 IntegerChecks.batch0004_0576 k

private theorem windows0004_0672 (k : Fin 32) :
    Arithmetic.paidWindow (catalogue 4) PriceData.ledger0004 96 (672+k.val) :=
  Projected.paidWindow_of_batch (catalogue 4) PriceData.ledger0004 11 0 ClassNumbers.base0004 ClassNumbers.cap0004
    ClassModels.verified0004.1 ClassModels.verified0004.2.1 ClassModels.verified0004.2.2.1 ClassModels.verified0004.2.2.2 96 672 32 IntegerChecks.batch0004_0672 k

theorem numeric0004 (i : Fin PriceData.ledger0004.ticketCount) :
    Supported (catalogue 4) (PriceData.ledger0004.ticket i).terms
      (PriceData.ledger0004.ticket i).price (PriceData.ledger0004.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 704 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0004_0000 ⟨k.val-0,by omega⟩
  by_cases h1 : k.val<192
  · have eq : 96+(k.val-96)=k.val := by omega
    simpa only [eq] using windows0004_0096 ⟨k.val-96,by omega⟩
  by_cases h2 : k.val<288
  · have eq : 192+(k.val-192)=k.val := by omega
    simpa only [eq] using windows0004_0192 ⟨k.val-192,by omega⟩
  by_cases h3 : k.val<384
  · have eq : 288+(k.val-288)=k.val := by omega
    simpa only [eq] using windows0004_0288 ⟨k.val-288,by omega⟩
  by_cases h4 : k.val<480
  · have eq : 384+(k.val-384)=k.val := by omega
    simpa only [eq] using windows0004_0384 ⟨k.val-384,by omega⟩
  by_cases h5 : k.val<576
  · have eq : 480+(k.val-480)=k.val := by omega
    simpa only [eq] using windows0004_0480 ⟨k.val-480,by omega⟩
  by_cases h6 : k.val<672
  · have eq : 576+(k.val-576)=k.val := by omega
    simpa only [eq] using windows0004_0576 ⟨k.val-576,by omega⟩
  have eq : 672+(k.val-672)=k.val := by omega
  simpa only [eq] using windows0004_0672 ⟨k.val-672,by omega⟩

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows0006_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 6) PriceData.ledger0006 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 6) PriceData.ledger0006 10 0 ClassNumbers.base0006 ClassNumbers.cap0006
    ClassModels.verified0006.1 ClassModels.verified0006.2.1 ClassModels.verified0006.2.2.1 ClassModels.verified0006.2.2.2 96 0 96 IntegerChecks.batch0006_0000 k

private theorem windows0006_0096 (k : Fin 44) :
    Arithmetic.paidWindow (catalogue 6) PriceData.ledger0006 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 6) PriceData.ledger0006 10 0 ClassNumbers.base0006 ClassNumbers.cap0006
    ClassModels.verified0006.1 ClassModels.verified0006.2.1 ClassModels.verified0006.2.2.1 ClassModels.verified0006.2.2.2 96 96 44 IntegerChecks.batch0006_0096 k

theorem numeric0006 (i : Fin PriceData.ledger0006.ticketCount) :
    Supported (catalogue 6) (PriceData.ledger0006.ticket i).terms
      (PriceData.ledger0006.ticket i).price (PriceData.ledger0006.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 140 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0006_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows0006_0096 ⟨k.val-96,by omega⟩

end Levine.BookPair.PriceArithmetic
