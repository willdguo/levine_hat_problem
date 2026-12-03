import Levine.BookPairPriceArithmetic.SelectedPart029
import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part1
import Levine.BookPairClassModels.Part2
import Levine.BookPairInteger.Part024B00
import Levine.BookPairInteger.Part024B01
import Levine.BookPairInteger.Part025B00
import Levine.BookPairInteger.Part025B01
import Levine.BookPairInteger.Part025B02
import Levine.BookPairInteger.Part025B03
import Levine.BookPairInteger.Part025B04
import Levine.BookPairInteger.Part027B00
import Levine.BookPairInteger.Part027B01
import Levine.BookPairInteger.Part028B00
import Levine.BookPairInteger.Part028B01
import Levine.BookPairInteger.Part029B00
import Levine.BookPairInteger.Slice0150_0000
import Levine.BookPairInteger.Slice0150_0096
import Levine.BookPairInteger.Slice0199_0000
import Levine.BookPairInteger.Slice0199_0096
import Levine.BookPairInteger.Slice0211_0000
import Levine.BookPairInteger.Slice0211_0096
import Levine.BookPairInteger.Slice0218_0000
import Levine.BookPairInteger.Slice0218_0096
import Levine.BookPairMachineSound
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows0150_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 150) PriceData.ledger0150 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 150) PriceData.ledger0150 9 0 ClassNumbers.base0150 ClassNumbers.cap0150
    ClassModels.verified0150.1 ClassModels.verified0150.2.1 ClassModels.verified0150.2.2.1 ClassModels.verified0150.2.2.2 96 0 96 IntegerChecks.batch0150_0000 k

private theorem windows0150_0096 (k : Fin 85) :
    Arithmetic.paidWindow (catalogue 150) PriceData.ledger0150 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 150) PriceData.ledger0150 9 0 ClassNumbers.base0150 ClassNumbers.cap0150
    ClassModels.verified0150.1 ClassModels.verified0150.2.1 ClassModels.verified0150.2.2.1 ClassModels.verified0150.2.2.2 96 96 85 IntegerChecks.batch0150_0096 k

theorem numeric0150 (i : Fin PriceData.ledger0150.ticketCount) :
    Supported (catalogue 150) (PriceData.ledger0150.ticket i).terms
      (PriceData.ledger0150.ticket i).price (PriceData.ledger0150.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 181 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0150_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows0150_0096 ⟨k.val-96,by omega⟩

private theorem windows0199_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 199) PriceData.ledger0199 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 199) PriceData.ledger0199 9 0 ClassNumbers.base0199 ClassNumbers.cap0199
    ClassModels.verified0199.1 ClassModels.verified0199.2.1 ClassModels.verified0199.2.2.1 ClassModels.verified0199.2.2.2 96 0 96 IntegerChecks.batch0199_0000 k

private theorem windows0199_0096 (k : Fin 95) :
    Arithmetic.paidWindow (catalogue 199) PriceData.ledger0199 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 199) PriceData.ledger0199 9 0 ClassNumbers.base0199 ClassNumbers.cap0199
    ClassModels.verified0199.1 ClassModels.verified0199.2.1 ClassModels.verified0199.2.2.1 ClassModels.verified0199.2.2.2 96 96 95 IntegerChecks.batch0199_0096 k

theorem numeric0199 (i : Fin PriceData.ledger0199.ticketCount) :
    Supported (catalogue 199) (PriceData.ledger0199.ticket i).terms
      (PriceData.ledger0199.ticket i).price (PriceData.ledger0199.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 191 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0199_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows0199_0096 ⟨k.val-96,by omega⟩

private theorem windows0211_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 211) PriceData.ledger0211 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 211) PriceData.ledger0211 9 0 ClassNumbers.base0211 ClassNumbers.cap0211
    ClassModels.verified0211.1 ClassModels.verified0211.2.1 ClassModels.verified0211.2.2.1 ClassModels.verified0211.2.2.2 96 0 96 IntegerChecks.batch0211_0000 k

private theorem windows0211_0096 (k : Fin 93) :
    Arithmetic.paidWindow (catalogue 211) PriceData.ledger0211 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 211) PriceData.ledger0211 9 0 ClassNumbers.base0211 ClassNumbers.cap0211
    ClassModels.verified0211.1 ClassModels.verified0211.2.1 ClassModels.verified0211.2.2.1 ClassModels.verified0211.2.2.2 96 96 93 IntegerChecks.batch0211_0096 k

theorem numeric0211 (i : Fin PriceData.ledger0211.ticketCount) :
    Supported (catalogue 211) (PriceData.ledger0211.ticket i).terms
      (PriceData.ledger0211.ticket i).price (PriceData.ledger0211.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 189 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0211_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows0211_0096 ⟨k.val-96,by omega⟩

private theorem windows0218_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 218) PriceData.ledger0218 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 218) PriceData.ledger0218 8 0 ClassNumbers.base0218 ClassNumbers.cap0218
    ClassModels.verified0218.1 ClassModels.verified0218.2.1 ClassModels.verified0218.2.2.1 ClassModels.verified0218.2.2.2 96 0 96 IntegerChecks.batch0218_0000 k

private theorem windows0218_0096 (k : Fin 15) :
    Arithmetic.paidWindow (catalogue 218) PriceData.ledger0218 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 218) PriceData.ledger0218 8 0 ClassNumbers.base0218 ClassNumbers.cap0218
    ClassModels.verified0218.1 ClassModels.verified0218.2.1 ClassModels.verified0218.2.2.1 ClassModels.verified0218.2.2.2 96 96 15 IntegerChecks.batch0218_0096 k

theorem numeric0218 (i : Fin PriceData.ledger0218.ticketCount) :
    Supported (catalogue 218) (PriceData.ledger0218.ticket i).terms
      (PriceData.ledger0218.ticket i).price (PriceData.ledger0218.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 111 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0218_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows0218_0096 ⟨k.val-96,by omega⟩

end Levine.BookPair.PriceArithmetic
