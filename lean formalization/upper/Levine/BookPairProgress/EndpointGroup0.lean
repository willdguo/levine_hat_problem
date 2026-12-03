import Levine.BookPairPriceArithmetic.Part082
import Levine.BookPairPriceData.Part072
import Levine.BookPairPriceData.Part082
import Levine.BookPairPriceProgramSound
import Levine.BookPairPriceRankData.Part072
import Levine.BookPairPriceRankData.Part082
import Levine.BookPairPriceSlotChecks
import Levine.BookPairProgress.Lists
import Levine.Quotient.CensusBoolean

namespace Levine.BookPair.Verified.EndpointGroup0
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8277 : ledger8277.sortedSlot ranks8277 0=true :=
  by kernel_check_true

private theorem ordered_1_8277 : ledger8277.sortedSlot ranks8277 1=true :=
  by kernel_check_true

private theorem ordered_2_8277 : ledger8277.sortedSlot ranks8277 2=true :=
  by kernel_check_true

private theorem ordered_3_8277 : ledger8277.sortedSlot ranks8277 3=true :=
  by kernel_check_true

private theorem ordered_4_8277 : ledger8277.sortedSlot ranks8277 4=true :=
  by kernel_check_true

private theorem ordered_5_8277 : ledger8277.sortedSlot ranks8277 5=true :=
  by kernel_check_true

private theorem ordered_6_8277 : ledger8277.sortedSlot ranks8277 6=true :=
  by kernel_check_true

private theorem ordered_7_8277 : ledger8277.sortedSlot ranks8277 7=true :=
  by kernel_check_true

private theorem names_0_8277 : ledger8277.coveredSlot ranks8277 0=true :=
  by kernel_check_true

private theorem names_1_8277 : ledger8277.coveredSlot ranks8277 1=true :=
  by kernel_check_true

private theorem names_2_8277 : ledger8277.coveredSlot ranks8277 2=true :=
  by kernel_check_true

private theorem names_3_8277 : ledger8277.coveredSlot ranks8277 3=true :=
  by kernel_check_true

private theorem names_4_8277 : ledger8277.coveredSlot ranks8277 4=true :=
  by kernel_check_true

private theorem names_5_8277 : ledger8277.coveredSlot ranks8277 5=true :=
  by kernel_check_true

private theorem names_6_8277 : ledger8277.coveredSlot ranks8277 6=true :=
  by kernel_check_true

private theorem names_7_8277 : ledger8277.coveredSlot ranks8277 7=true :=
  by kernel_check_true

private theorem checkedSlots8277 : ledger8277.slotChecks ranks8277=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8277.sortedSlot ranks8277 u && ledger8277.coveredSlot ranks8277 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8277,names_0_8277⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8277,names_1_8277⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8277,names_2_8277⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8277,names_3_8277⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8277,names_4_8277⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8277,names_5_8277⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8277,names_6_8277⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8277,names_7_8277⟩)

private theorem covered8277 : ledger8277.Certificate :=
  ledger8277.certificate_fixed ranks8277 checkedSlots8277 (by decide +kernel)

private theorem ordered_0_8287 : ledger8287.sortedSlot ranks8287 0=true :=
  by kernel_check_true

private theorem ordered_1_8287 : ledger8287.sortedSlot ranks8287 1=true :=
  by kernel_check_true

private theorem ordered_2_8287 : ledger8287.sortedSlot ranks8287 2=true :=
  by kernel_check_true

private theorem ordered_3_8287 : ledger8287.sortedSlot ranks8287 3=true :=
  by kernel_check_true

private theorem ordered_4_8287 : ledger8287.sortedSlot ranks8287 4=true :=
  by kernel_check_true

private theorem ordered_5_8287 : ledger8287.sortedSlot ranks8287 5=true :=
  by kernel_check_true

private theorem ordered_6_8287 : ledger8287.sortedSlot ranks8287 6=true :=
  by kernel_check_true

private theorem ordered_7_8287 : ledger8287.sortedSlot ranks8287 7=true :=
  by kernel_check_true

private theorem names_0_8287 : ledger8287.coveredSlot ranks8287 0=true :=
  by kernel_check_true

private theorem names_1_8287 : ledger8287.coveredSlot ranks8287 1=true :=
  by kernel_check_true

private theorem names_2_8287 : ledger8287.coveredSlot ranks8287 2=true :=
  by kernel_check_true

private theorem names_3_8287 : ledger8287.coveredSlot ranks8287 3=true :=
  by kernel_check_true

private theorem names_4_8287 : ledger8287.coveredSlot ranks8287 4=true :=
  by kernel_check_true

private theorem names_5_8287 : ledger8287.coveredSlot ranks8287 5=true :=
  by kernel_check_true

private theorem names_6_8287 : ledger8287.coveredSlot ranks8287 6=true :=
  by kernel_check_true

private theorem names_7_8287 : ledger8287.coveredSlot ranks8287 7=true :=
  by kernel_check_true

private theorem checkedSlots8287 : ledger8287.slotChecks ranks8287=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8287.sortedSlot ranks8287 u && ledger8287.coveredSlot ranks8287 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8287,names_0_8287⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8287,names_1_8287⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8287,names_2_8287⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8287,names_3_8287⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8287,names_4_8287⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8287,names_5_8287⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8287,names_6_8287⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8287,names_7_8287⟩)

private theorem covered8287 : ledger8287.Certificate :=
  ledger8287.certificate_fixed ranks8287 checkedSlots8287 (by decide +kernel)

def rows : List (Fin 8371) := [8277,8287]

theorem prices : AllPriced rows :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate ledger8277 (catalogue 8277) (by decide +kernel) covered8277 PriceArithmetic.numeric8277,
    PriceSearch.PriceLedger.priced_of_certificate ledger8287 (catalogue 8287) (by decide +kernel) covered8287 PriceArithmetic.numeric8287,
    True.intro⟩

end Levine.BookPair.Verified.EndpointGroup0
