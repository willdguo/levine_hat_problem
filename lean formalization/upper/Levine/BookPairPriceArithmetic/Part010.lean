import Levine.BookPairPriceArithmetic.ReadyPart010
import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part0
import Levine.BookPairInteger.Part005B00
import Levine.BookPairInteger.Part005B01
import Levine.BookPairInteger.Part005B02
import Levine.BookPairInteger.Part008B00
import Levine.BookPairInteger.Part009B00
import Levine.BookPairInteger.Part009B01
import Levine.BookPairInteger.Slice0008_0000
import Levine.BookPairInteger.Slice0008_0096
import Levine.BookPairInteger.Slice0015_0000
import Levine.BookPairInteger.Slice0015_0096
import Levine.BookPairInteger.Slice0015_0192
import Levine.BookPairInteger.Slice0015_0288
import Levine.BookPairInteger.Slice0015_0384
import Levine.BookPairInteger.Slice0015_0480
import Levine.BookPairInteger.Slice0016_0000
import Levine.BookPairInteger.Slice0016_0096
import Levine.BookPairInteger.Slice0018_0000
import Levine.BookPairInteger.Slice0018_0096
import Levine.BookPairInteger.Slice0024_0000
import Levine.BookPairInteger.Slice0024_0096
import Levine.BookPairInteger.Slice0024_0192
import Levine.BookPairInteger.Slice0024_0288
import Levine.BookPairInteger.Slice0024_0384
import Levine.BookPairInteger.Slice0024_0480
import Levine.BookPairMachineSound
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows0008_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8) PriceData.ledger0008 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8) PriceData.ledger0008 12 0 ClassNumbers.base0008 ClassNumbers.cap0008
    ClassModels.verified0008.1 ClassModels.verified0008.2.1 ClassModels.verified0008.2.2.1 ClassModels.verified0008.2.2.2 96 0 96 IntegerChecks.batch0008_0000 k

private theorem windows0008_0096 (k : Fin 15) :
    Arithmetic.paidWindow (catalogue 8) PriceData.ledger0008 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 8) PriceData.ledger0008 12 0 ClassNumbers.base0008 ClassNumbers.cap0008
    ClassModels.verified0008.1 ClassModels.verified0008.2.1 ClassModels.verified0008.2.2.1 ClassModels.verified0008.2.2.2 96 96 15 IntegerChecks.batch0008_0096 k

theorem numeric0008 (i : Fin PriceData.ledger0008.ticketCount) :
    Supported (catalogue 8) (PriceData.ledger0008.ticket i).terms
      (PriceData.ledger0008.ticket i).price (PriceData.ledger0008.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 111 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0008_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows0008_0096 ⟨k.val-96,by omega⟩

private theorem windows0015_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 15) PriceData.ledger0015 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 15) PriceData.ledger0015 9 0 ClassNumbers.base0015 ClassNumbers.cap0015
    ClassModels.verified0015.1 ClassModels.verified0015.2.1 ClassModels.verified0015.2.2.1 ClassModels.verified0015.2.2.2 96 0 96 IntegerChecks.batch0015_0000 k

private theorem windows0015_0096 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 15) PriceData.ledger0015 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 15) PriceData.ledger0015 9 0 ClassNumbers.base0015 ClassNumbers.cap0015
    ClassModels.verified0015.1 ClassModels.verified0015.2.1 ClassModels.verified0015.2.2.1 ClassModels.verified0015.2.2.2 96 96 96 IntegerChecks.batch0015_0096 k

private theorem windows0015_0192 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 15) PriceData.ledger0015 96 (192+k.val) :=
  Projected.paidWindow_of_batch (catalogue 15) PriceData.ledger0015 9 0 ClassNumbers.base0015 ClassNumbers.cap0015
    ClassModels.verified0015.1 ClassModels.verified0015.2.1 ClassModels.verified0015.2.2.1 ClassModels.verified0015.2.2.2 96 192 96 IntegerChecks.batch0015_0192 k

private theorem windows0015_0288 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 15) PriceData.ledger0015 96 (288+k.val) :=
  Projected.paidWindow_of_batch (catalogue 15) PriceData.ledger0015 9 0 ClassNumbers.base0015 ClassNumbers.cap0015
    ClassModels.verified0015.1 ClassModels.verified0015.2.1 ClassModels.verified0015.2.2.1 ClassModels.verified0015.2.2.2 96 288 96 IntegerChecks.batch0015_0288 k

private theorem windows0015_0384 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 15) PriceData.ledger0015 96 (384+k.val) :=
  Projected.paidWindow_of_batch (catalogue 15) PriceData.ledger0015 9 0 ClassNumbers.base0015 ClassNumbers.cap0015
    ClassModels.verified0015.1 ClassModels.verified0015.2.1 ClassModels.verified0015.2.2.1 ClassModels.verified0015.2.2.2 96 384 96 IntegerChecks.batch0015_0384 k

private theorem windows0015_0480 (k : Fin 75) :
    Arithmetic.paidWindow (catalogue 15) PriceData.ledger0015 96 (480+k.val) :=
  Projected.paidWindow_of_batch (catalogue 15) PriceData.ledger0015 9 0 ClassNumbers.base0015 ClassNumbers.cap0015
    ClassModels.verified0015.1 ClassModels.verified0015.2.1 ClassModels.verified0015.2.2.1 ClassModels.verified0015.2.2.2 96 480 75 IntegerChecks.batch0015_0480 k

theorem numeric0015 (i : Fin PriceData.ledger0015.ticketCount) :
    Supported (catalogue 15) (PriceData.ledger0015.ticket i).terms
      (PriceData.ledger0015.ticket i).price (PriceData.ledger0015.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 555 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0015_0000 ⟨k.val-0,by omega⟩
  by_cases h1 : k.val<192
  · have eq : 96+(k.val-96)=k.val := by omega
    simpa only [eq] using windows0015_0096 ⟨k.val-96,by omega⟩
  by_cases h2 : k.val<288
  · have eq : 192+(k.val-192)=k.val := by omega
    simpa only [eq] using windows0015_0192 ⟨k.val-192,by omega⟩
  by_cases h3 : k.val<384
  · have eq : 288+(k.val-288)=k.val := by omega
    simpa only [eq] using windows0015_0288 ⟨k.val-288,by omega⟩
  by_cases h4 : k.val<480
  · have eq : 384+(k.val-384)=k.val := by omega
    simpa only [eq] using windows0015_0384 ⟨k.val-384,by omega⟩
  have eq : 480+(k.val-480)=k.val := by omega
  simpa only [eq] using windows0015_0480 ⟨k.val-480,by omega⟩

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows0016_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 16) PriceData.ledger0016 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 16) PriceData.ledger0016 10 0 ClassNumbers.base0016 ClassNumbers.cap0016
    ClassModels.verified0016.1 ClassModels.verified0016.2.1 ClassModels.verified0016.2.2.1 ClassModels.verified0016.2.2.2 96 0 96 IntegerChecks.batch0016_0000 k

private theorem windows0016_0096 (k : Fin 14) :
    Arithmetic.paidWindow (catalogue 16) PriceData.ledger0016 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 16) PriceData.ledger0016 10 0 ClassNumbers.base0016 ClassNumbers.cap0016
    ClassModels.verified0016.1 ClassModels.verified0016.2.1 ClassModels.verified0016.2.2.1 ClassModels.verified0016.2.2.2 96 96 14 IntegerChecks.batch0016_0096 k

theorem numeric0016 (i : Fin PriceData.ledger0016.ticketCount) :
    Supported (catalogue 16) (PriceData.ledger0016.ticket i).terms
      (PriceData.ledger0016.ticket i).price (PriceData.ledger0016.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 110 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0016_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows0016_0096 ⟨k.val-96,by omega⟩

private theorem windows0018_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 18) PriceData.ledger0018 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 18) PriceData.ledger0018 10 0 ClassNumbers.base0018 ClassNumbers.cap0018
    ClassModels.verified0018.1 ClassModels.verified0018.2.1 ClassModels.verified0018.2.2.1 ClassModels.verified0018.2.2.2 96 0 96 IntegerChecks.batch0018_0000 k

private theorem windows0018_0096 (k : Fin 5) :
    Arithmetic.paidWindow (catalogue 18) PriceData.ledger0018 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 18) PriceData.ledger0018 10 0 ClassNumbers.base0018 ClassNumbers.cap0018
    ClassModels.verified0018.1 ClassModels.verified0018.2.1 ClassModels.verified0018.2.2.1 ClassModels.verified0018.2.2.2 96 96 5 IntegerChecks.batch0018_0096 k

theorem numeric0018 (i : Fin PriceData.ledger0018.ticketCount) :
    Supported (catalogue 18) (PriceData.ledger0018.ticket i).terms
      (PriceData.ledger0018.ticket i).price (PriceData.ledger0018.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 101 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0018_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows0018_0096 ⟨k.val-96,by omega⟩

private theorem windows0024_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 24) PriceData.ledger0024 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 24) PriceData.ledger0024 9 0 ClassNumbers.base0024 ClassNumbers.cap0024
    ClassModels.verified0024.1 ClassModels.verified0024.2.1 ClassModels.verified0024.2.2.1 ClassModels.verified0024.2.2.2 96 0 96 IntegerChecks.batch0024_0000 k

private theorem windows0024_0096 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 24) PriceData.ledger0024 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 24) PriceData.ledger0024 9 0 ClassNumbers.base0024 ClassNumbers.cap0024
    ClassModels.verified0024.1 ClassModels.verified0024.2.1 ClassModels.verified0024.2.2.1 ClassModels.verified0024.2.2.2 96 96 96 IntegerChecks.batch0024_0096 k

private theorem windows0024_0192 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 24) PriceData.ledger0024 96 (192+k.val) :=
  Projected.paidWindow_of_batch (catalogue 24) PriceData.ledger0024 9 0 ClassNumbers.base0024 ClassNumbers.cap0024
    ClassModels.verified0024.1 ClassModels.verified0024.2.1 ClassModels.verified0024.2.2.1 ClassModels.verified0024.2.2.2 96 192 96 IntegerChecks.batch0024_0192 k

private theorem windows0024_0288 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 24) PriceData.ledger0024 96 (288+k.val) :=
  Projected.paidWindow_of_batch (catalogue 24) PriceData.ledger0024 9 0 ClassNumbers.base0024 ClassNumbers.cap0024
    ClassModels.verified0024.1 ClassModels.verified0024.2.1 ClassModels.verified0024.2.2.1 ClassModels.verified0024.2.2.2 96 288 96 IntegerChecks.batch0024_0288 k

private theorem windows0024_0384 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 24) PriceData.ledger0024 96 (384+k.val) :=
  Projected.paidWindow_of_batch (catalogue 24) PriceData.ledger0024 9 0 ClassNumbers.base0024 ClassNumbers.cap0024
    ClassModels.verified0024.1 ClassModels.verified0024.2.1 ClassModels.verified0024.2.2.1 ClassModels.verified0024.2.2.2 96 384 96 IntegerChecks.batch0024_0384 k

private theorem windows0024_0480 (k : Fin 25) :
    Arithmetic.paidWindow (catalogue 24) PriceData.ledger0024 96 (480+k.val) :=
  Projected.paidWindow_of_batch (catalogue 24) PriceData.ledger0024 9 0 ClassNumbers.base0024 ClassNumbers.cap0024
    ClassModels.verified0024.1 ClassModels.verified0024.2.1 ClassModels.verified0024.2.2.1 ClassModels.verified0024.2.2.2 96 480 25 IntegerChecks.batch0024_0480 k

theorem numeric0024 (i : Fin PriceData.ledger0024.ticketCount) :
    Supported (catalogue 24) (PriceData.ledger0024.ticket i).terms
      (PriceData.ledger0024.ticket i).price (PriceData.ledger0024.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 505 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0024_0000 ⟨k.val-0,by omega⟩
  by_cases h1 : k.val<192
  · have eq : 96+(k.val-96)=k.val := by omega
    simpa only [eq] using windows0024_0096 ⟨k.val-96,by omega⟩
  by_cases h2 : k.val<288
  · have eq : 192+(k.val-192)=k.val := by omega
    simpa only [eq] using windows0024_0192 ⟨k.val-192,by omega⟩
  by_cases h3 : k.val<384
  · have eq : 288+(k.val-288)=k.val := by omega
    simpa only [eq] using windows0024_0288 ⟨k.val-288,by omega⟩
  by_cases h4 : k.val<480
  · have eq : 384+(k.val-384)=k.val := by omega
    simpa only [eq] using windows0024_0384 ⟨k.val-384,by omega⟩
  have eq : 480+(k.val-480)=k.val := by omega
  simpa only [eq] using windows0024_0480 ⟨k.val-480,by omega⟩

end Levine.BookPair.PriceArithmetic
