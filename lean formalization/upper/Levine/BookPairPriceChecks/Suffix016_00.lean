import Levine.BookPairPriceData.Part016
import Levine.BookPairPriceSlotChecks
import Levine.BookPairPriceRankData.Part016

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0061 : ledger0061.sortedSlot ranks0061 0=true :=
  by decide +kernel

private theorem ordered_1_0061 : ledger0061.sortedSlot ranks0061 1=true :=
  by decide +kernel

private theorem ordered_2_0061 : ledger0061.sortedSlot ranks0061 2=true :=
  by decide +kernel

private theorem ordered_3_0061 : ledger0061.sortedSlot ranks0061 3=true :=
  by decide +kernel

private theorem ordered_4_0061 : ledger0061.sortedSlot ranks0061 4=true :=
  by decide +kernel

private theorem ordered_5_0061 : ledger0061.sortedSlot ranks0061 5=true :=
  by decide +kernel

private theorem ordered_6_0061 : ledger0061.sortedSlot ranks0061 6=true :=
  by decide +kernel

private theorem ordered_7_0061 : ledger0061.sortedSlot ranks0061 7=true :=
  by decide +kernel

private theorem names_0_0061 : ledger0061.coveredSlot ranks0061 0=true :=
  by decide +kernel

private theorem names_1_0061 : ledger0061.coveredSlot ranks0061 1=true :=
  by decide +kernel

private theorem names_2_0061 : ledger0061.coveredSlot ranks0061 2=true :=
  by decide +kernel

private theorem names_3_0061 : ledger0061.coveredSlot ranks0061 3=true :=
  by decide +kernel

private theorem names_4_0061 : ledger0061.coveredSlot ranks0061 4=true :=
  by decide +kernel

private theorem names_5_0061 : ledger0061.coveredSlot ranks0061 5=true :=
  by decide +kernel

private theorem names_6_0061 : ledger0061.coveredSlot ranks0061 6=true :=
  by decide +kernel

private theorem names_7_0061 : ledger0061.coveredSlot ranks0061 7=true :=
  by decide +kernel

private theorem checkedSlots0061 : ledger0061.slotChecks ranks0061=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0061.sortedSlot ranks0061 u && ledger0061.coveredSlot ranks0061 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0061,names_0_0061⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0061,names_1_0061⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0061,names_2_0061⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0061,names_3_0061⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0061,names_4_0061⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0061,names_5_0061⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0061,names_6_0061⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0061,names_7_0061⟩)

theorem covered0061 : ledger0061.Certificate :=
  ledger0061.certificate_fixed ranks0061 checkedSlots0061 (by decide +kernel)

private theorem ordered_0_0052 : ledger0052.sortedSlot ranks0052 0=true :=
  by decide +kernel

private theorem ordered_1_0052 : ledger0052.sortedSlot ranks0052 1=true :=
  by decide +kernel

private theorem ordered_2_0052 : ledger0052.sortedSlot ranks0052 2=true :=
  by decide +kernel

private theorem ordered_3_0052 : ledger0052.sortedSlot ranks0052 3=true :=
  by decide +kernel

private theorem ordered_4_0052 : ledger0052.sortedSlot ranks0052 4=true :=
  by decide +kernel

private theorem ordered_5_0052 : ledger0052.sortedSlot ranks0052 5=true :=
  by decide +kernel

private theorem ordered_6_0052 : ledger0052.sortedSlot ranks0052 6=true :=
  by decide +kernel

private theorem ordered_7_0052 : ledger0052.sortedSlot ranks0052 7=true :=
  by decide +kernel

private theorem names_0_0052 : ledger0052.coveredSlot ranks0052 0=true :=
  by decide +kernel

private theorem names_1_0052 : ledger0052.coveredSlot ranks0052 1=true :=
  by decide +kernel

private theorem names_2_0052 : ledger0052.coveredSlot ranks0052 2=true :=
  by decide +kernel

private theorem names_3_0052 : ledger0052.coveredSlot ranks0052 3=true :=
  by decide +kernel

private theorem names_4_0052 : ledger0052.coveredSlot ranks0052 4=true :=
  by decide +kernel

private theorem names_5_0052 : ledger0052.coveredSlot ranks0052 5=true :=
  by decide +kernel

private theorem names_6_0052 : ledger0052.coveredSlot ranks0052 6=true :=
  by decide +kernel

private theorem names_7_0052 : ledger0052.coveredSlot ranks0052 7=true :=
  by decide +kernel

private theorem checkedSlots0052 : ledger0052.slotChecks ranks0052=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0052.sortedSlot ranks0052 u && ledger0052.coveredSlot ranks0052 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0052,names_0_0052⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0052,names_1_0052⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0052,names_2_0052⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0052,names_3_0052⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0052,names_4_0052⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0052,names_5_0052⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0052,names_6_0052⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0052,names_7_0052⟩)

theorem covered0052 : ledger0052.Certificate :=
  ledger0052.certificate_fixed ranks0052 checkedSlots0052 (by decide +kernel)

private theorem ordered_0_0058 : ledger0058.sortedSlot ranks0058 0=true :=
  by decide +kernel

private theorem ordered_1_0058 : ledger0058.sortedSlot ranks0058 1=true :=
  by decide +kernel

private theorem ordered_2_0058 : ledger0058.sortedSlot ranks0058 2=true :=
  by decide +kernel

private theorem ordered_3_0058 : ledger0058.sortedSlot ranks0058 3=true :=
  by decide +kernel

private theorem ordered_4_0058 : ledger0058.sortedSlot ranks0058 4=true :=
  by decide +kernel

private theorem ordered_5_0058 : ledger0058.sortedSlot ranks0058 5=true :=
  by decide +kernel

private theorem ordered_6_0058 : ledger0058.sortedSlot ranks0058 6=true :=
  by decide +kernel

private theorem ordered_7_0058 : ledger0058.sortedSlot ranks0058 7=true :=
  by decide +kernel

private theorem names_0_0058 : ledger0058.coveredSlot ranks0058 0=true :=
  by decide +kernel

private theorem names_1_0058 : ledger0058.coveredSlot ranks0058 1=true :=
  by decide +kernel

private theorem names_2_0058 : ledger0058.coveredSlot ranks0058 2=true :=
  by decide +kernel

private theorem names_3_0058 : ledger0058.coveredSlot ranks0058 3=true :=
  by decide +kernel

private theorem names_4_0058 : ledger0058.coveredSlot ranks0058 4=true :=
  by decide +kernel

private theorem names_5_0058 : ledger0058.coveredSlot ranks0058 5=true :=
  by decide +kernel

private theorem names_6_0058 : ledger0058.coveredSlot ranks0058 6=true :=
  by decide +kernel

private theorem names_7_0058 : ledger0058.coveredSlot ranks0058 7=true :=
  by decide +kernel

private theorem checkedSlots0058 : ledger0058.slotChecks ranks0058=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0058.sortedSlot ranks0058 u && ledger0058.coveredSlot ranks0058 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0058,names_0_0058⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0058,names_1_0058⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0058,names_2_0058⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0058,names_3_0058⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0058,names_4_0058⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0058,names_5_0058⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0058,names_6_0058⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0058,names_7_0058⟩)

theorem covered0058 : ledger0058.Certificate :=
  ledger0058.certificate_fixed ranks0058 checkedSlots0058 (by decide +kernel)

private theorem ordered_0_0060 : ledger0060.sortedSlot ranks0060 0=true :=
  by decide +kernel

private theorem ordered_1_0060 : ledger0060.sortedSlot ranks0060 1=true :=
  by decide +kernel

private theorem ordered_2_0060 : ledger0060.sortedSlot ranks0060 2=true :=
  by decide +kernel

private theorem ordered_3_0060 : ledger0060.sortedSlot ranks0060 3=true :=
  by decide +kernel

private theorem ordered_4_0060 : ledger0060.sortedSlot ranks0060 4=true :=
  by decide +kernel

private theorem ordered_5_0060 : ledger0060.sortedSlot ranks0060 5=true :=
  by decide +kernel

private theorem ordered_6_0060 : ledger0060.sortedSlot ranks0060 6=true :=
  by decide +kernel

private theorem ordered_7_0060 : ledger0060.sortedSlot ranks0060 7=true :=
  by decide +kernel

private theorem names_0_0060 : ledger0060.coveredSlot ranks0060 0=true :=
  by decide +kernel

private theorem names_1_0060 : ledger0060.coveredSlot ranks0060 1=true :=
  by decide +kernel

private theorem names_2_0060 : ledger0060.coveredSlot ranks0060 2=true :=
  by decide +kernel

private theorem names_3_0060 : ledger0060.coveredSlot ranks0060 3=true :=
  by decide +kernel

private theorem names_4_0060 : ledger0060.coveredSlot ranks0060 4=true :=
  by decide +kernel

private theorem names_5_0060 : ledger0060.coveredSlot ranks0060 5=true :=
  by decide +kernel

private theorem names_6_0060 : ledger0060.coveredSlot ranks0060 6=true :=
  by decide +kernel

private theorem names_7_0060 : ledger0060.coveredSlot ranks0060 7=true :=
  by decide +kernel

private theorem checkedSlots0060 : ledger0060.slotChecks ranks0060=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0060.sortedSlot ranks0060 u && ledger0060.coveredSlot ranks0060 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0060,names_0_0060⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0060,names_1_0060⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0060,names_2_0060⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0060,names_3_0060⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0060,names_4_0060⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0060,names_5_0060⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0060,names_6_0060⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0060,names_7_0060⟩)

theorem covered0060 : ledger0060.Certificate :=
  ledger0060.certificate_fixed ranks0060 checkedSlots0060 (by decide +kernel)

private theorem ordered_0_0056 : ledger0056.sortedSlot ranks0056 0=true :=
  by decide +kernel

private theorem ordered_1_0056 : ledger0056.sortedSlot ranks0056 1=true :=
  by decide +kernel

private theorem ordered_2_0056 : ledger0056.sortedSlot ranks0056 2=true :=
  by decide +kernel

private theorem ordered_3_0056 : ledger0056.sortedSlot ranks0056 3=true :=
  by decide +kernel

private theorem ordered_4_0056 : ledger0056.sortedSlot ranks0056 4=true :=
  by decide +kernel

private theorem ordered_5_0056 : ledger0056.sortedSlot ranks0056 5=true :=
  by decide +kernel

private theorem ordered_6_0056 : ledger0056.sortedSlot ranks0056 6=true :=
  by decide +kernel

private theorem ordered_7_0056 : ledger0056.sortedSlot ranks0056 7=true :=
  by decide +kernel

private theorem names_0_0056 : ledger0056.coveredSlot ranks0056 0=true :=
  by decide +kernel

private theorem names_1_0056 : ledger0056.coveredSlot ranks0056 1=true :=
  by decide +kernel

private theorem names_2_0056 : ledger0056.coveredSlot ranks0056 2=true :=
  by decide +kernel

private theorem names_3_0056 : ledger0056.coveredSlot ranks0056 3=true :=
  by decide +kernel

private theorem names_4_0056 : ledger0056.coveredSlot ranks0056 4=true :=
  by decide +kernel

private theorem names_5_0056 : ledger0056.coveredSlot ranks0056 5=true :=
  by decide +kernel

private theorem names_6_0056 : ledger0056.coveredSlot ranks0056 6=true :=
  by decide +kernel

private theorem names_7_0056 : ledger0056.coveredSlot ranks0056 7=true :=
  by decide +kernel

private theorem checkedSlots0056 : ledger0056.slotChecks ranks0056=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0056.sortedSlot ranks0056 u && ledger0056.coveredSlot ranks0056 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0056,names_0_0056⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0056,names_1_0056⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0056,names_2_0056⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0056,names_3_0056⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0056,names_4_0056⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0056,names_5_0056⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0056,names_6_0056⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0056,names_7_0056⟩)

theorem covered0056 : ledger0056.Certificate :=
  ledger0056.certificate_fixed ranks0056 checkedSlots0056 (by decide +kernel)

end Levine.BookPair.PriceChecks
