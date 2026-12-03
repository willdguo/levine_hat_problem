import Levine.BookPairPriceData.Part085
import Levine.BookPairPriceSlotChecks
import Levine.BookPairPriceRankData.Part085

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8357 : ledger8357.sortedSlot ranks8357 0=true :=
  by decide +kernel

private theorem ordered_1_8357 : ledger8357.sortedSlot ranks8357 1=true :=
  by decide +kernel

private theorem ordered_2_8357 : ledger8357.sortedSlot ranks8357 2=true :=
  by decide +kernel

private theorem ordered_3_8357 : ledger8357.sortedSlot ranks8357 3=true :=
  by decide +kernel

private theorem ordered_4_8357 : ledger8357.sortedSlot ranks8357 4=true :=
  by decide +kernel

private theorem ordered_5_8357 : ledger8357.sortedSlot ranks8357 5=true :=
  by decide +kernel

private theorem ordered_6_8357 : ledger8357.sortedSlot ranks8357 6=true :=
  by decide +kernel

private theorem ordered_7_8357 : ledger8357.sortedSlot ranks8357 7=true :=
  by decide +kernel

private theorem names_0_8357 : ledger8357.coveredSlot ranks8357 0=true :=
  by decide +kernel

private theorem names_1_8357 : ledger8357.coveredSlot ranks8357 1=true :=
  by decide +kernel

private theorem names_2_8357 : ledger8357.coveredSlot ranks8357 2=true :=
  by decide +kernel

private theorem names_3_8357 : ledger8357.coveredSlot ranks8357 3=true :=
  by decide +kernel

private theorem names_4_8357 : ledger8357.coveredSlot ranks8357 4=true :=
  by decide +kernel

private theorem names_5_8357 : ledger8357.coveredSlot ranks8357 5=true :=
  by decide +kernel

private theorem names_6_8357 : ledger8357.coveredSlot ranks8357 6=true :=
  by decide +kernel

private theorem names_7_8357 : ledger8357.coveredSlot ranks8357 7=true :=
  by decide +kernel

private theorem checkedSlots8357 : ledger8357.slotChecks ranks8357=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8357.sortedSlot ranks8357 u && ledger8357.coveredSlot ranks8357 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8357,names_0_8357⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8357,names_1_8357⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8357,names_2_8357⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8357,names_3_8357⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8357,names_4_8357⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8357,names_5_8357⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8357,names_6_8357⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8357,names_7_8357⟩)

theorem covered8357 : ledger8357.Certificate :=
  ledger8357.certificate_fixed ranks8357 checkedSlots8357 (by decide +kernel)

private theorem ordered_0_8361 : ledger8361.sortedSlot ranks8361 0=true :=
  by decide +kernel

private theorem ordered_1_8361 : ledger8361.sortedSlot ranks8361 1=true :=
  by decide +kernel

private theorem ordered_2_8361 : ledger8361.sortedSlot ranks8361 2=true :=
  by decide +kernel

private theorem ordered_3_8361 : ledger8361.sortedSlot ranks8361 3=true :=
  by decide +kernel

private theorem ordered_4_8361 : ledger8361.sortedSlot ranks8361 4=true :=
  by decide +kernel

private theorem ordered_5_8361 : ledger8361.sortedSlot ranks8361 5=true :=
  by decide +kernel

private theorem ordered_6_8361 : ledger8361.sortedSlot ranks8361 6=true :=
  by decide +kernel

private theorem ordered_7_8361 : ledger8361.sortedSlot ranks8361 7=true :=
  by decide +kernel

private theorem names_0_8361 : ledger8361.coveredSlot ranks8361 0=true :=
  by decide +kernel

private theorem names_1_8361 : ledger8361.coveredSlot ranks8361 1=true :=
  by decide +kernel

private theorem names_2_8361 : ledger8361.coveredSlot ranks8361 2=true :=
  by decide +kernel

private theorem names_3_8361 : ledger8361.coveredSlot ranks8361 3=true :=
  by decide +kernel

private theorem names_4_8361 : ledger8361.coveredSlot ranks8361 4=true :=
  by decide +kernel

private theorem names_5_8361 : ledger8361.coveredSlot ranks8361 5=true :=
  by decide +kernel

private theorem names_6_8361 : ledger8361.coveredSlot ranks8361 6=true :=
  by decide +kernel

private theorem names_7_8361 : ledger8361.coveredSlot ranks8361 7=true :=
  by decide +kernel

private theorem checkedSlots8361 : ledger8361.slotChecks ranks8361=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8361.sortedSlot ranks8361 u && ledger8361.coveredSlot ranks8361 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8361,names_0_8361⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8361,names_1_8361⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8361,names_2_8361⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8361,names_3_8361⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8361,names_4_8361⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8361,names_5_8361⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8361,names_6_8361⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8361,names_7_8361⟩)

theorem covered8361 : ledger8361.Certificate :=
  ledger8361.certificate_fixed ranks8361 checkedSlots8361 (by decide +kernel)

private theorem ordered_0_8352 : ledger8352.sortedSlot ranks8352 0=true :=
  by decide +kernel

private theorem ordered_1_8352 : ledger8352.sortedSlot ranks8352 1=true :=
  by decide +kernel

private theorem ordered_2_8352 : ledger8352.sortedSlot ranks8352 2=true :=
  by decide +kernel

private theorem ordered_3_8352 : ledger8352.sortedSlot ranks8352 3=true :=
  by decide +kernel

private theorem ordered_4_8352 : ledger8352.sortedSlot ranks8352 4=true :=
  by decide +kernel

private theorem ordered_5_8352 : ledger8352.sortedSlot ranks8352 5=true :=
  by decide +kernel

private theorem ordered_6_8352 : ledger8352.sortedSlot ranks8352 6=true :=
  by decide +kernel

private theorem ordered_7_8352 : ledger8352.sortedSlot ranks8352 7=true :=
  by decide +kernel

private theorem names_0_8352 : ledger8352.coveredSlot ranks8352 0=true :=
  by decide +kernel

private theorem names_1_8352 : ledger8352.coveredSlot ranks8352 1=true :=
  by decide +kernel

private theorem names_2_8352 : ledger8352.coveredSlot ranks8352 2=true :=
  by decide +kernel

private theorem names_3_8352 : ledger8352.coveredSlot ranks8352 3=true :=
  by decide +kernel

private theorem names_4_8352 : ledger8352.coveredSlot ranks8352 4=true :=
  by decide +kernel

private theorem names_5_8352 : ledger8352.coveredSlot ranks8352 5=true :=
  by decide +kernel

private theorem names_6_8352 : ledger8352.coveredSlot ranks8352 6=true :=
  by decide +kernel

private theorem names_7_8352 : ledger8352.coveredSlot ranks8352 7=true :=
  by decide +kernel

private theorem checkedSlots8352 : ledger8352.slotChecks ranks8352=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8352.sortedSlot ranks8352 u && ledger8352.coveredSlot ranks8352 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8352,names_0_8352⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8352,names_1_8352⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8352,names_2_8352⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8352,names_3_8352⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8352,names_4_8352⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8352,names_5_8352⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8352,names_6_8352⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8352,names_7_8352⟩)

theorem covered8352 : ledger8352.Certificate :=
  ledger8352.certificate_fixed ranks8352 checkedSlots8352 (by decide +kernel)

end Levine.BookPair.PriceChecks
