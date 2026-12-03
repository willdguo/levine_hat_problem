import Levine.BookPairPriceData.Part051
import Levine.BookPairPriceSlotChecks
import Levine.BookPairPriceRankData.Part051

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1468 : ledger1468.sortedSlot ranks1468 0=true :=
  by decide +kernel

private theorem ordered_1_1468 : ledger1468.sortedSlot ranks1468 1=true :=
  by decide +kernel

private theorem ordered_2_1468 : ledger1468.sortedSlot ranks1468 2=true :=
  by decide +kernel

private theorem ordered_3_1468 : ledger1468.sortedSlot ranks1468 3=true :=
  by decide +kernel

private theorem ordered_4_1468 : ledger1468.sortedSlot ranks1468 4=true :=
  by decide +kernel

private theorem ordered_5_1468 : ledger1468.sortedSlot ranks1468 5=true :=
  by decide +kernel

private theorem ordered_6_1468 : ledger1468.sortedSlot ranks1468 6=true :=
  by decide +kernel

private theorem ordered_7_1468 : ledger1468.sortedSlot ranks1468 7=true :=
  by decide +kernel

private theorem names_0_1468 : ledger1468.coveredSlot ranks1468 0=true :=
  by decide +kernel

private theorem names_1_1468 : ledger1468.coveredSlot ranks1468 1=true :=
  by decide +kernel

private theorem names_2_1468 : ledger1468.coveredSlot ranks1468 2=true :=
  by decide +kernel

private theorem names_3_1468 : ledger1468.coveredSlot ranks1468 3=true :=
  by decide +kernel

private theorem names_4_1468 : ledger1468.coveredSlot ranks1468 4=true :=
  by decide +kernel

private theorem names_5_1468 : ledger1468.coveredSlot ranks1468 5=true :=
  by decide +kernel

private theorem names_6_1468 : ledger1468.coveredSlot ranks1468 6=true :=
  by decide +kernel

private theorem names_7_1468 : ledger1468.coveredSlot ranks1468 7=true :=
  by decide +kernel

private theorem checkedSlots1468 : ledger1468.slotChecks ranks1468=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1468.sortedSlot ranks1468 u && ledger1468.coveredSlot ranks1468 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1468,names_0_1468⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1468,names_1_1468⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1468,names_2_1468⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1468,names_3_1468⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1468,names_4_1468⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1468,names_5_1468⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1468,names_6_1468⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1468,names_7_1468⟩)

theorem covered1468 : ledger1468.Certificate :=
  ledger1468.certificate_fixed ranks1468 checkedSlots1468 (by decide +kernel)

private theorem ordered_0_1469 : ledger1469.sortedSlot ranks1469 0=true :=
  by decide +kernel

private theorem ordered_1_1469 : ledger1469.sortedSlot ranks1469 1=true :=
  by decide +kernel

private theorem ordered_2_1469 : ledger1469.sortedSlot ranks1469 2=true :=
  by decide +kernel

private theorem ordered_3_1469 : ledger1469.sortedSlot ranks1469 3=true :=
  by decide +kernel

private theorem ordered_4_1469 : ledger1469.sortedSlot ranks1469 4=true :=
  by decide +kernel

private theorem ordered_5_1469 : ledger1469.sortedSlot ranks1469 5=true :=
  by decide +kernel

private theorem ordered_6_1469 : ledger1469.sortedSlot ranks1469 6=true :=
  by decide +kernel

private theorem ordered_7_1469 : ledger1469.sortedSlot ranks1469 7=true :=
  by decide +kernel

private theorem names_0_1469 : ledger1469.coveredSlot ranks1469 0=true :=
  by decide +kernel

private theorem names_1_1469 : ledger1469.coveredSlot ranks1469 1=true :=
  by decide +kernel

private theorem names_2_1469 : ledger1469.coveredSlot ranks1469 2=true :=
  by decide +kernel

private theorem names_3_1469 : ledger1469.coveredSlot ranks1469 3=true :=
  by decide +kernel

private theorem names_4_1469 : ledger1469.coveredSlot ranks1469 4=true :=
  by decide +kernel

private theorem names_5_1469 : ledger1469.coveredSlot ranks1469 5=true :=
  by decide +kernel

private theorem names_6_1469 : ledger1469.coveredSlot ranks1469 6=true :=
  by decide +kernel

private theorem names_7_1469 : ledger1469.coveredSlot ranks1469 7=true :=
  by decide +kernel

private theorem checkedSlots1469 : ledger1469.slotChecks ranks1469=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1469.sortedSlot ranks1469 u && ledger1469.coveredSlot ranks1469 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1469,names_0_1469⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1469,names_1_1469⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1469,names_2_1469⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1469,names_3_1469⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1469,names_4_1469⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1469,names_5_1469⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1469,names_6_1469⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1469,names_7_1469⟩)

theorem covered1469 : ledger1469.Certificate :=
  ledger1469.certificate_fixed ranks1469 checkedSlots1469 (by decide +kernel)

private theorem ordered_0_1438 : ledger1438.sortedSlot ranks1438 0=true :=
  by decide +kernel

private theorem ordered_1_1438 : ledger1438.sortedSlot ranks1438 1=true :=
  by decide +kernel

private theorem ordered_2_1438 : ledger1438.sortedSlot ranks1438 2=true :=
  by decide +kernel

private theorem ordered_3_1438 : ledger1438.sortedSlot ranks1438 3=true :=
  by decide +kernel

private theorem ordered_4_1438 : ledger1438.sortedSlot ranks1438 4=true :=
  by decide +kernel

private theorem ordered_5_1438 : ledger1438.sortedSlot ranks1438 5=true :=
  by decide +kernel

private theorem ordered_6_1438 : ledger1438.sortedSlot ranks1438 6=true :=
  by decide +kernel

private theorem ordered_7_1438 : ledger1438.sortedSlot ranks1438 7=true :=
  by decide +kernel

private theorem names_0_1438 : ledger1438.coveredSlot ranks1438 0=true :=
  by decide +kernel

private theorem names_1_1438 : ledger1438.coveredSlot ranks1438 1=true :=
  by decide +kernel

private theorem names_2_1438 : ledger1438.coveredSlot ranks1438 2=true :=
  by decide +kernel

private theorem names_3_1438 : ledger1438.coveredSlot ranks1438 3=true :=
  by decide +kernel

private theorem names_4_1438 : ledger1438.coveredSlot ranks1438 4=true :=
  by decide +kernel

private theorem names_5_1438 : ledger1438.coveredSlot ranks1438 5=true :=
  by decide +kernel

private theorem names_6_1438 : ledger1438.coveredSlot ranks1438 6=true :=
  by decide +kernel

private theorem names_7_1438 : ledger1438.coveredSlot ranks1438 7=true :=
  by decide +kernel

private theorem checkedSlots1438 : ledger1438.slotChecks ranks1438=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1438.sortedSlot ranks1438 u && ledger1438.coveredSlot ranks1438 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1438,names_0_1438⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1438,names_1_1438⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1438,names_2_1438⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1438,names_3_1438⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1438,names_4_1438⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1438,names_5_1438⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1438,names_6_1438⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1438,names_7_1438⟩)

theorem covered1438 : ledger1438.Certificate :=
  ledger1438.certificate_fixed ranks1438 checkedSlots1438 (by decide +kernel)

private theorem ordered_0_1459 : ledger1459.sortedSlot ranks1459 0=true :=
  by decide +kernel

private theorem ordered_1_1459 : ledger1459.sortedSlot ranks1459 1=true :=
  by decide +kernel

private theorem ordered_2_1459 : ledger1459.sortedSlot ranks1459 2=true :=
  by decide +kernel

private theorem ordered_3_1459 : ledger1459.sortedSlot ranks1459 3=true :=
  by decide +kernel

private theorem ordered_4_1459 : ledger1459.sortedSlot ranks1459 4=true :=
  by decide +kernel

private theorem ordered_5_1459 : ledger1459.sortedSlot ranks1459 5=true :=
  by decide +kernel

private theorem ordered_6_1459 : ledger1459.sortedSlot ranks1459 6=true :=
  by decide +kernel

private theorem ordered_7_1459 : ledger1459.sortedSlot ranks1459 7=true :=
  by decide +kernel

private theorem names_0_1459 : ledger1459.coveredSlot ranks1459 0=true :=
  by decide +kernel

private theorem names_1_1459 : ledger1459.coveredSlot ranks1459 1=true :=
  by decide +kernel

private theorem names_2_1459 : ledger1459.coveredSlot ranks1459 2=true :=
  by decide +kernel

private theorem names_3_1459 : ledger1459.coveredSlot ranks1459 3=true :=
  by decide +kernel

private theorem names_4_1459 : ledger1459.coveredSlot ranks1459 4=true :=
  by decide +kernel

private theorem names_5_1459 : ledger1459.coveredSlot ranks1459 5=true :=
  by decide +kernel

private theorem names_6_1459 : ledger1459.coveredSlot ranks1459 6=true :=
  by decide +kernel

private theorem names_7_1459 : ledger1459.coveredSlot ranks1459 7=true :=
  by decide +kernel

private theorem checkedSlots1459 : ledger1459.slotChecks ranks1459=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1459.sortedSlot ranks1459 u && ledger1459.coveredSlot ranks1459 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1459,names_0_1459⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1459,names_1_1459⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1459,names_2_1459⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1459,names_3_1459⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1459,names_4_1459⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1459,names_5_1459⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1459,names_6_1459⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1459,names_7_1459⟩)

theorem covered1459 : ledger1459.Certificate :=
  ledger1459.certificate_fixed ranks1459 checkedSlots1459 (by decide +kernel)

end Levine.BookPair.PriceChecks
