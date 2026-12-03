import Levine.BookPairPriceData.Part049
import Levine.BookPairPriceSlotChecks
import Levine.BookPairPriceRankData.Part049

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1392 : ledger1392.sortedSlot ranks1392 0=true :=
  by decide +kernel

private theorem ordered_1_1392 : ledger1392.sortedSlot ranks1392 1=true :=
  by decide +kernel

private theorem ordered_2_1392 : ledger1392.sortedSlot ranks1392 2=true :=
  by decide +kernel

private theorem ordered_3_1392 : ledger1392.sortedSlot ranks1392 3=true :=
  by decide +kernel

private theorem ordered_4_1392 : ledger1392.sortedSlot ranks1392 4=true :=
  by decide +kernel

private theorem ordered_5_1392 : ledger1392.sortedSlot ranks1392 5=true :=
  by decide +kernel

private theorem ordered_6_1392 : ledger1392.sortedSlot ranks1392 6=true :=
  by decide +kernel

private theorem ordered_7_1392 : ledger1392.sortedSlot ranks1392 7=true :=
  by decide +kernel

private theorem names_0_1392 : ledger1392.coveredSlot ranks1392 0=true :=
  by decide +kernel

private theorem names_1_1392 : ledger1392.coveredSlot ranks1392 1=true :=
  by decide +kernel

private theorem names_2_1392 : ledger1392.coveredSlot ranks1392 2=true :=
  by decide +kernel

private theorem names_3_1392 : ledger1392.coveredSlot ranks1392 3=true :=
  by decide +kernel

private theorem names_4_1392 : ledger1392.coveredSlot ranks1392 4=true :=
  by decide +kernel

private theorem names_5_1392 : ledger1392.coveredSlot ranks1392 5=true :=
  by decide +kernel

private theorem names_6_1392 : ledger1392.coveredSlot ranks1392 6=true :=
  by decide +kernel

private theorem names_7_1392 : ledger1392.coveredSlot ranks1392 7=true :=
  by decide +kernel

private theorem checkedSlots1392 : ledger1392.slotChecks ranks1392=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1392.sortedSlot ranks1392 u && ledger1392.coveredSlot ranks1392 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1392,names_0_1392⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1392,names_1_1392⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1392,names_2_1392⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1392,names_3_1392⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1392,names_4_1392⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1392,names_5_1392⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1392,names_6_1392⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1392,names_7_1392⟩)

theorem covered1392 : ledger1392.Certificate :=
  ledger1392.certificate_fixed ranks1392 checkedSlots1392 (by decide +kernel)

private theorem ordered_0_1394 : ledger1394.sortedSlot ranks1394 0=true :=
  by decide +kernel

private theorem ordered_1_1394 : ledger1394.sortedSlot ranks1394 1=true :=
  by decide +kernel

private theorem ordered_2_1394 : ledger1394.sortedSlot ranks1394 2=true :=
  by decide +kernel

private theorem ordered_3_1394 : ledger1394.sortedSlot ranks1394 3=true :=
  by decide +kernel

private theorem ordered_4_1394 : ledger1394.sortedSlot ranks1394 4=true :=
  by decide +kernel

private theorem ordered_5_1394 : ledger1394.sortedSlot ranks1394 5=true :=
  by decide +kernel

private theorem ordered_6_1394 : ledger1394.sortedSlot ranks1394 6=true :=
  by decide +kernel

private theorem ordered_7_1394 : ledger1394.sortedSlot ranks1394 7=true :=
  by decide +kernel

private theorem names_0_1394 : ledger1394.coveredSlot ranks1394 0=true :=
  by decide +kernel

private theorem names_1_1394 : ledger1394.coveredSlot ranks1394 1=true :=
  by decide +kernel

private theorem names_2_1394 : ledger1394.coveredSlot ranks1394 2=true :=
  by decide +kernel

private theorem names_3_1394 : ledger1394.coveredSlot ranks1394 3=true :=
  by decide +kernel

private theorem names_4_1394 : ledger1394.coveredSlot ranks1394 4=true :=
  by decide +kernel

private theorem names_5_1394 : ledger1394.coveredSlot ranks1394 5=true :=
  by decide +kernel

private theorem names_6_1394 : ledger1394.coveredSlot ranks1394 6=true :=
  by decide +kernel

private theorem names_7_1394 : ledger1394.coveredSlot ranks1394 7=true :=
  by decide +kernel

private theorem checkedSlots1394 : ledger1394.slotChecks ranks1394=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1394.sortedSlot ranks1394 u && ledger1394.coveredSlot ranks1394 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1394,names_0_1394⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1394,names_1_1394⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1394,names_2_1394⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1394,names_3_1394⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1394,names_4_1394⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1394,names_5_1394⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1394,names_6_1394⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1394,names_7_1394⟩)

theorem covered1394 : ledger1394.Certificate :=
  ledger1394.certificate_fixed ranks1394 checkedSlots1394 (by decide +kernel)

end Levine.BookPair.PriceChecks
