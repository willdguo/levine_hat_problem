import Levine.BookPairPriceData.Part081
import Levine.BookPairPriceSlotChecks
import Levine.BookPairPriceRankData.Part081

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8257 : ledger8257.sortedSlot ranks8257 0=true :=
  by decide +kernel

private theorem ordered_1_8257 : ledger8257.sortedSlot ranks8257 1=true :=
  by decide +kernel

private theorem ordered_2_8257 : ledger8257.sortedSlot ranks8257 2=true :=
  by decide +kernel

private theorem ordered_3_8257 : ledger8257.sortedSlot ranks8257 3=true :=
  by decide +kernel

private theorem ordered_4_8257 : ledger8257.sortedSlot ranks8257 4=true :=
  by decide +kernel

private theorem ordered_5_8257 : ledger8257.sortedSlot ranks8257 5=true :=
  by decide +kernel

private theorem ordered_6_8257 : ledger8257.sortedSlot ranks8257 6=true :=
  by decide +kernel

private theorem ordered_7_8257 : ledger8257.sortedSlot ranks8257 7=true :=
  by decide +kernel

private theorem names_0_8257 : ledger8257.coveredSlot ranks8257 0=true :=
  by decide +kernel

private theorem names_1_8257 : ledger8257.coveredSlot ranks8257 1=true :=
  by decide +kernel

private theorem names_2_8257 : ledger8257.coveredSlot ranks8257 2=true :=
  by decide +kernel

private theorem names_3_8257 : ledger8257.coveredSlot ranks8257 3=true :=
  by decide +kernel

private theorem names_4_8257 : ledger8257.coveredSlot ranks8257 4=true :=
  by decide +kernel

private theorem names_5_8257 : ledger8257.coveredSlot ranks8257 5=true :=
  by decide +kernel

private theorem names_6_8257 : ledger8257.coveredSlot ranks8257 6=true :=
  by decide +kernel

private theorem names_7_8257 : ledger8257.coveredSlot ranks8257 7=true :=
  by decide +kernel

private theorem checkedSlots8257 : ledger8257.slotChecks ranks8257=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8257.sortedSlot ranks8257 u && ledger8257.coveredSlot ranks8257 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8257,names_0_8257⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8257,names_1_8257⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8257,names_2_8257⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8257,names_3_8257⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8257,names_4_8257⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8257,names_5_8257⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8257,names_6_8257⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8257,names_7_8257⟩)

theorem covered8257 : ledger8257.Certificate :=
  ledger8257.certificate_fixed ranks8257 checkedSlots8257 (by decide +kernel)

private theorem ordered_0_8251 : ledger8251.sortedSlot ranks8251 0=true :=
  by decide +kernel

private theorem ordered_1_8251 : ledger8251.sortedSlot ranks8251 1=true :=
  by decide +kernel

private theorem ordered_2_8251 : ledger8251.sortedSlot ranks8251 2=true :=
  by decide +kernel

private theorem ordered_3_8251 : ledger8251.sortedSlot ranks8251 3=true :=
  by decide +kernel

private theorem ordered_4_8251 : ledger8251.sortedSlot ranks8251 4=true :=
  by decide +kernel

private theorem ordered_5_8251 : ledger8251.sortedSlot ranks8251 5=true :=
  by decide +kernel

private theorem ordered_6_8251 : ledger8251.sortedSlot ranks8251 6=true :=
  by decide +kernel

private theorem ordered_7_8251 : ledger8251.sortedSlot ranks8251 7=true :=
  by decide +kernel

private theorem names_0_8251 : ledger8251.coveredSlot ranks8251 0=true :=
  by decide +kernel

private theorem names_1_8251 : ledger8251.coveredSlot ranks8251 1=true :=
  by decide +kernel

private theorem names_2_8251 : ledger8251.coveredSlot ranks8251 2=true :=
  by decide +kernel

private theorem names_3_8251 : ledger8251.coveredSlot ranks8251 3=true :=
  by decide +kernel

private theorem names_4_8251 : ledger8251.coveredSlot ranks8251 4=true :=
  by decide +kernel

private theorem names_5_8251 : ledger8251.coveredSlot ranks8251 5=true :=
  by decide +kernel

private theorem names_6_8251 : ledger8251.coveredSlot ranks8251 6=true :=
  by decide +kernel

private theorem names_7_8251 : ledger8251.coveredSlot ranks8251 7=true :=
  by decide +kernel

private theorem checkedSlots8251 : ledger8251.slotChecks ranks8251=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8251.sortedSlot ranks8251 u && ledger8251.coveredSlot ranks8251 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8251,names_0_8251⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8251,names_1_8251⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8251,names_2_8251⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8251,names_3_8251⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8251,names_4_8251⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8251,names_5_8251⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8251,names_6_8251⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8251,names_7_8251⟩)

theorem covered8251 : ledger8251.Certificate :=
  ledger8251.certificate_fixed ranks8251 checkedSlots8251 (by decide +kernel)

end Levine.BookPair.PriceChecks
