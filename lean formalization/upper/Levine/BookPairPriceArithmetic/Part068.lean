import Levine.BookPairPriceArithmetic.SelectedPart068
import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part2
import Levine.BookPairClassModels.Part3
import Levine.BookPairInteger.Part061B00
import Levine.BookPairInteger.Part061B01
import Levine.BookPairInteger.Part061B02
import Levine.BookPairInteger.Part061B03
import Levine.BookPairInteger.Part063B00
import Levine.BookPairInteger.Part063B01
import Levine.BookPairInteger.Part063B02
import Levine.BookPairInteger.Part068B00
import Levine.BookPairInteger.Slice8131_0000
import Levine.BookPairInteger.Slice8131_0096
import Levine.BookPairInteger.Slice8131_0192
import Levine.BookPairInteger.Slice8131_0288
import Levine.BookPairInteger.Slice8131_0384
import Levine.BookPairInteger.Slice8131_0480
import Levine.BookPairInteger.Slice8131_0576
import Levine.BookPairInteger.Slice8131_0672
import Levine.BookPairInteger.Slice8131_0768
import Levine.BookPairInteger.Slice8131_0864
import Levine.BookPairInteger.Slice8131_0960
import Levine.BookPairInteger.Slice8133_0000
import Levine.BookPairInteger.Slice8133_0096
import Levine.BookPairInteger.Slice8133_0192
import Levine.BookPairInteger.Slice8133_0288
import Levine.BookPairInteger.Slice8133_0384
import Levine.BookPairInteger.Slice8133_0480
import Levine.BookPairInteger.Slice8133_0576
import Levine.BookPairInteger.Slice8133_0672
import Levine.BookPairInteger.Slice8133_0768
import Levine.BookPairInteger.Slice8133_0864
import Levine.BookPairInteger.Slice8133_0960
import Levine.BookPairInteger.Slice8136_0000
import Levine.BookPairInteger.Slice8136_0096
import Levine.BookPairInteger.Slice8136_0192
import Levine.BookPairMachineSound
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows8131_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8131) PriceData.ledger8131 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8131) PriceData.ledger8131 9 1 ClassNumbers.base8131 ClassNumbers.cap8131
    ClassModels.verified8131.1 ClassModels.verified8131.2.1 ClassModels.verified8131.2.2.1 ClassModels.verified8131.2.2.2 96 0 96 IntegerChecks.batch8131_0000 k

private theorem windows8131_0096 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8131) PriceData.ledger8131 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8131) PriceData.ledger8131 9 1 ClassNumbers.base8131 ClassNumbers.cap8131
    ClassModels.verified8131.1 ClassModels.verified8131.2.1 ClassModels.verified8131.2.2.1 ClassModels.verified8131.2.2.2 96 96 96 IntegerChecks.batch8131_0096 k

private theorem windows8131_0192 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8131) PriceData.ledger8131 96 (192+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8131) PriceData.ledger8131 9 1 ClassNumbers.base8131 ClassNumbers.cap8131
    ClassModels.verified8131.1 ClassModels.verified8131.2.1 ClassModels.verified8131.2.2.1 ClassModels.verified8131.2.2.2 96 192 96 IntegerChecks.batch8131_0192 k

private theorem windows8131_0288 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8131) PriceData.ledger8131 96 (288+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8131) PriceData.ledger8131 9 1 ClassNumbers.base8131 ClassNumbers.cap8131
    ClassModels.verified8131.1 ClassModels.verified8131.2.1 ClassModels.verified8131.2.2.1 ClassModels.verified8131.2.2.2 96 288 96 IntegerChecks.batch8131_0288 k

private theorem windows8131_0384 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8131) PriceData.ledger8131 96 (384+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8131) PriceData.ledger8131 9 1 ClassNumbers.base8131 ClassNumbers.cap8131
    ClassModels.verified8131.1 ClassModels.verified8131.2.1 ClassModels.verified8131.2.2.1 ClassModels.verified8131.2.2.2 96 384 96 IntegerChecks.batch8131_0384 k

private theorem windows8131_0480 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8131) PriceData.ledger8131 96 (480+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8131) PriceData.ledger8131 9 1 ClassNumbers.base8131 ClassNumbers.cap8131
    ClassModels.verified8131.1 ClassModels.verified8131.2.1 ClassModels.verified8131.2.2.1 ClassModels.verified8131.2.2.2 96 480 96 IntegerChecks.batch8131_0480 k

private theorem windows8131_0576 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8131) PriceData.ledger8131 96 (576+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8131) PriceData.ledger8131 9 1 ClassNumbers.base8131 ClassNumbers.cap8131
    ClassModels.verified8131.1 ClassModels.verified8131.2.1 ClassModels.verified8131.2.2.1 ClassModels.verified8131.2.2.2 96 576 96 IntegerChecks.batch8131_0576 k

private theorem windows8131_0672 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8131) PriceData.ledger8131 96 (672+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8131) PriceData.ledger8131 9 1 ClassNumbers.base8131 ClassNumbers.cap8131
    ClassModels.verified8131.1 ClassModels.verified8131.2.1 ClassModels.verified8131.2.2.1 ClassModels.verified8131.2.2.2 96 672 96 IntegerChecks.batch8131_0672 k

private theorem windows8131_0768 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8131) PriceData.ledger8131 96 (768+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8131) PriceData.ledger8131 9 1 ClassNumbers.base8131 ClassNumbers.cap8131
    ClassModels.verified8131.1 ClassModels.verified8131.2.1 ClassModels.verified8131.2.2.1 ClassModels.verified8131.2.2.2 96 768 96 IntegerChecks.batch8131_0768 k

private theorem windows8131_0864 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8131) PriceData.ledger8131 96 (864+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8131) PriceData.ledger8131 9 1 ClassNumbers.base8131 ClassNumbers.cap8131
    ClassModels.verified8131.1 ClassModels.verified8131.2.1 ClassModels.verified8131.2.2.1 ClassModels.verified8131.2.2.2 96 864 96 IntegerChecks.batch8131_0864 k

private theorem windows8131_0960 (k : Fin 26) :
    Arithmetic.paidWindow (catalogue 8131) PriceData.ledger8131 96 (960+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8131) PriceData.ledger8131 9 1 ClassNumbers.base8131 ClassNumbers.cap8131
    ClassModels.verified8131.1 ClassModels.verified8131.2.1 ClassModels.verified8131.2.2.1 ClassModels.verified8131.2.2.2 96 960 26 IntegerChecks.batch8131_0960 k

theorem numeric8131 (i : Fin PriceData.ledger8131.ticketCount) :
    Supported (catalogue 8131) (PriceData.ledger8131.ticket i).terms
      (PriceData.ledger8131.ticket i).price (PriceData.ledger8131.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 986 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows8131_0000 ⟨k.val-0,by omega⟩
  by_cases h1 : k.val<192
  · have eq : 96+(k.val-96)=k.val := by omega
    simpa only [eq] using windows8131_0096 ⟨k.val-96,by omega⟩
  by_cases h2 : k.val<288
  · have eq : 192+(k.val-192)=k.val := by omega
    simpa only [eq] using windows8131_0192 ⟨k.val-192,by omega⟩
  by_cases h3 : k.val<384
  · have eq : 288+(k.val-288)=k.val := by omega
    simpa only [eq] using windows8131_0288 ⟨k.val-288,by omega⟩
  by_cases h4 : k.val<480
  · have eq : 384+(k.val-384)=k.val := by omega
    simpa only [eq] using windows8131_0384 ⟨k.val-384,by omega⟩
  by_cases h5 : k.val<576
  · have eq : 480+(k.val-480)=k.val := by omega
    simpa only [eq] using windows8131_0480 ⟨k.val-480,by omega⟩
  by_cases h6 : k.val<672
  · have eq : 576+(k.val-576)=k.val := by omega
    simpa only [eq] using windows8131_0576 ⟨k.val-576,by omega⟩
  by_cases h7 : k.val<768
  · have eq : 672+(k.val-672)=k.val := by omega
    simpa only [eq] using windows8131_0672 ⟨k.val-672,by omega⟩
  by_cases h8 : k.val<864
  · have eq : 768+(k.val-768)=k.val := by omega
    simpa only [eq] using windows8131_0768 ⟨k.val-768,by omega⟩
  by_cases h9 : k.val<960
  · have eq : 864+(k.val-864)=k.val := by omega
    simpa only [eq] using windows8131_0864 ⟨k.val-864,by omega⟩
  have eq : 960+(k.val-960)=k.val := by omega
  simpa only [eq] using windows8131_0960 ⟨k.val-960,by omega⟩

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows8133_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8133) PriceData.ledger8133 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8133) PriceData.ledger8133 10 1 ClassNumbers.base8133 ClassNumbers.cap8133
    ClassModels.verified8133.1 ClassModels.verified8133.2.1 ClassModels.verified8133.2.2.1 ClassModels.verified8133.2.2.2 96 0 96 IntegerChecks.batch8133_0000 k

private theorem windows8133_0096 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8133) PriceData.ledger8133 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8133) PriceData.ledger8133 10 1 ClassNumbers.base8133 ClassNumbers.cap8133
    ClassModels.verified8133.1 ClassModels.verified8133.2.1 ClassModels.verified8133.2.2.1 ClassModels.verified8133.2.2.2 96 96 96 IntegerChecks.batch8133_0096 k

private theorem windows8133_0192 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8133) PriceData.ledger8133 96 (192+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8133) PriceData.ledger8133 10 1 ClassNumbers.base8133 ClassNumbers.cap8133
    ClassModels.verified8133.1 ClassModels.verified8133.2.1 ClassModels.verified8133.2.2.1 ClassModels.verified8133.2.2.2 96 192 96 IntegerChecks.batch8133_0192 k

private theorem windows8133_0288 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8133) PriceData.ledger8133 96 (288+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8133) PriceData.ledger8133 10 1 ClassNumbers.base8133 ClassNumbers.cap8133
    ClassModels.verified8133.1 ClassModels.verified8133.2.1 ClassModels.verified8133.2.2.1 ClassModels.verified8133.2.2.2 96 288 96 IntegerChecks.batch8133_0288 k

private theorem windows8133_0384 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8133) PriceData.ledger8133 96 (384+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8133) PriceData.ledger8133 10 1 ClassNumbers.base8133 ClassNumbers.cap8133
    ClassModels.verified8133.1 ClassModels.verified8133.2.1 ClassModels.verified8133.2.2.1 ClassModels.verified8133.2.2.2 96 384 96 IntegerChecks.batch8133_0384 k

private theorem windows8133_0480 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8133) PriceData.ledger8133 96 (480+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8133) PriceData.ledger8133 10 1 ClassNumbers.base8133 ClassNumbers.cap8133
    ClassModels.verified8133.1 ClassModels.verified8133.2.1 ClassModels.verified8133.2.2.1 ClassModels.verified8133.2.2.2 96 480 96 IntegerChecks.batch8133_0480 k

private theorem windows8133_0576 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8133) PriceData.ledger8133 96 (576+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8133) PriceData.ledger8133 10 1 ClassNumbers.base8133 ClassNumbers.cap8133
    ClassModels.verified8133.1 ClassModels.verified8133.2.1 ClassModels.verified8133.2.2.1 ClassModels.verified8133.2.2.2 96 576 96 IntegerChecks.batch8133_0576 k

private theorem windows8133_0672 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8133) PriceData.ledger8133 96 (672+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8133) PriceData.ledger8133 10 1 ClassNumbers.base8133 ClassNumbers.cap8133
    ClassModels.verified8133.1 ClassModels.verified8133.2.1 ClassModels.verified8133.2.2.1 ClassModels.verified8133.2.2.2 96 672 96 IntegerChecks.batch8133_0672 k

private theorem windows8133_0768 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8133) PriceData.ledger8133 96 (768+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8133) PriceData.ledger8133 10 1 ClassNumbers.base8133 ClassNumbers.cap8133
    ClassModels.verified8133.1 ClassModels.verified8133.2.1 ClassModels.verified8133.2.2.1 ClassModels.verified8133.2.2.2 96 768 96 IntegerChecks.batch8133_0768 k

private theorem windows8133_0864 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8133) PriceData.ledger8133 96 (864+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8133) PriceData.ledger8133 10 1 ClassNumbers.base8133 ClassNumbers.cap8133
    ClassModels.verified8133.1 ClassModels.verified8133.2.1 ClassModels.verified8133.2.2.1 ClassModels.verified8133.2.2.2 96 864 96 IntegerChecks.batch8133_0864 k

private theorem windows8133_0960 (k : Fin 84) :
    Arithmetic.paidWindow (catalogue 8133) PriceData.ledger8133 96 (960+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8133) PriceData.ledger8133 10 1 ClassNumbers.base8133 ClassNumbers.cap8133
    ClassModels.verified8133.1 ClassModels.verified8133.2.1 ClassModels.verified8133.2.2.1 ClassModels.verified8133.2.2.2 96 960 84 IntegerChecks.batch8133_0960 k

theorem numeric8133 (i : Fin PriceData.ledger8133.ticketCount) :
    Supported (catalogue 8133) (PriceData.ledger8133.ticket i).terms
      (PriceData.ledger8133.ticket i).price (PriceData.ledger8133.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 1044 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows8133_0000 ⟨k.val-0,by omega⟩
  by_cases h1 : k.val<192
  · have eq : 96+(k.val-96)=k.val := by omega
    simpa only [eq] using windows8133_0096 ⟨k.val-96,by omega⟩
  by_cases h2 : k.val<288
  · have eq : 192+(k.val-192)=k.val := by omega
    simpa only [eq] using windows8133_0192 ⟨k.val-192,by omega⟩
  by_cases h3 : k.val<384
  · have eq : 288+(k.val-288)=k.val := by omega
    simpa only [eq] using windows8133_0288 ⟨k.val-288,by omega⟩
  by_cases h4 : k.val<480
  · have eq : 384+(k.val-384)=k.val := by omega
    simpa only [eq] using windows8133_0384 ⟨k.val-384,by omega⟩
  by_cases h5 : k.val<576
  · have eq : 480+(k.val-480)=k.val := by omega
    simpa only [eq] using windows8133_0480 ⟨k.val-480,by omega⟩
  by_cases h6 : k.val<672
  · have eq : 576+(k.val-576)=k.val := by omega
    simpa only [eq] using windows8133_0576 ⟨k.val-576,by omega⟩
  by_cases h7 : k.val<768
  · have eq : 672+(k.val-672)=k.val := by omega
    simpa only [eq] using windows8133_0672 ⟨k.val-672,by omega⟩
  by_cases h8 : k.val<864
  · have eq : 768+(k.val-768)=k.val := by omega
    simpa only [eq] using windows8133_0768 ⟨k.val-768,by omega⟩
  by_cases h9 : k.val<960
  · have eq : 864+(k.val-864)=k.val := by omega
    simpa only [eq] using windows8133_0864 ⟨k.val-864,by omega⟩
  have eq : 960+(k.val-960)=k.val := by omega
  simpa only [eq] using windows8133_0960 ⟨k.val-960,by omega⟩

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows8136_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8136) PriceData.ledger8136 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8136) PriceData.ledger8136 9 1 ClassNumbers.base8136 ClassNumbers.cap8136
    ClassModels.verified8136.1 ClassModels.verified8136.2.1 ClassModels.verified8136.2.2.1 ClassModels.verified8136.2.2.2 96 0 96 IntegerChecks.batch8136_0000 k

private theorem windows8136_0096 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8136) PriceData.ledger8136 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8136) PriceData.ledger8136 9 1 ClassNumbers.base8136 ClassNumbers.cap8136
    ClassModels.verified8136.1 ClassModels.verified8136.2.1 ClassModels.verified8136.2.2.1 ClassModels.verified8136.2.2.2 96 96 96 IntegerChecks.batch8136_0096 k

private theorem windows8136_0192 (k : Fin 61) :
    Arithmetic.paidWindow (catalogue 8136) PriceData.ledger8136 96 (192+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8136) PriceData.ledger8136 9 1 ClassNumbers.base8136 ClassNumbers.cap8136
    ClassModels.verified8136.1 ClassModels.verified8136.2.1 ClassModels.verified8136.2.2.1 ClassModels.verified8136.2.2.2 96 192 61 IntegerChecks.batch8136_0192 k

theorem numeric8136 (i : Fin PriceData.ledger8136.ticketCount) :
    Supported (catalogue 8136) (PriceData.ledger8136.ticket i).terms
      (PriceData.ledger8136.ticket i).price (PriceData.ledger8136.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 253 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows8136_0000 ⟨k.val-0,by omega⟩
  by_cases h1 : k.val<192
  · have eq : 96+(k.val-96)=k.val := by omega
    simpa only [eq] using windows8136_0096 ⟨k.val-96,by omega⟩
  have eq : 192+(k.val-192)=k.val := by omega
  simpa only [eq] using windows8136_0192 ⟨k.val-192,by omega⟩

end Levine.BookPair.PriceArithmetic
