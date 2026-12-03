import Levine.BookPairPriceData.Part039
import Levine.BookPairPriceSlotChecks
import Levine.BookPairPriceRankData.Part039

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0872 : ledger0872.sortedSlot ranks0872 0=true :=
  by decide +kernel

private theorem ordered_1_0872 : ledger0872.sortedSlot ranks0872 1=true :=
  by decide +kernel

private theorem ordered_2_0872 : ledger0872.sortedSlot ranks0872 2=true :=
  by decide +kernel

private theorem ordered_3_0872 : ledger0872.sortedSlot ranks0872 3=true :=
  by decide +kernel

private theorem ordered_4_0872 : ledger0872.sortedSlot ranks0872 4=true :=
  by decide +kernel

private theorem ordered_5_0872 : ledger0872.sortedSlot ranks0872 5=true :=
  by decide +kernel

private theorem ordered_6_0872 : ledger0872.sortedSlot ranks0872 6=true :=
  by decide +kernel

private theorem ordered_7_0872 : ledger0872.sortedSlot ranks0872 7=true :=
  by decide +kernel

private theorem names_0_0872 : ledger0872.coveredSlot ranks0872 0=true :=
  by decide +kernel

private theorem names_1_0872 : ledger0872.coveredSlot ranks0872 1=true :=
  by decide +kernel

private theorem names_2_0872 : ledger0872.coveredSlot ranks0872 2=true :=
  by decide +kernel

private theorem names_3_0872 : ledger0872.coveredSlot ranks0872 3=true :=
  by decide +kernel

private theorem names_4_0872 : ledger0872.coveredSlot ranks0872 4=true :=
  by decide +kernel

private theorem names_5_0872 : ledger0872.coveredSlot ranks0872 5=true :=
  by decide +kernel

private theorem names_6_0872 : ledger0872.coveredSlot ranks0872 6=true :=
  by decide +kernel

private theorem names_7_0872 : ledger0872.coveredSlot ranks0872 7=true :=
  by decide +kernel

private theorem checkedSlots0872 : ledger0872.slotChecks ranks0872=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0872.sortedSlot ranks0872 u && ledger0872.coveredSlot ranks0872 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0872,names_0_0872⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0872,names_1_0872⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0872,names_2_0872⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0872,names_3_0872⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0872,names_4_0872⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0872,names_5_0872⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0872,names_6_0872⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0872,names_7_0872⟩)

theorem covered0872 : ledger0872.Certificate :=
  ledger0872.certificate_fixed ranks0872 checkedSlots0872 (by decide +kernel)

private theorem ordered_0_0927 : ledger0927.sortedSlot ranks0927 0=true :=
  by decide +kernel

private theorem ordered_1_0927 : ledger0927.sortedSlot ranks0927 1=true :=
  by decide +kernel

private theorem ordered_2_0927 : ledger0927.sortedSlot ranks0927 2=true :=
  by decide +kernel

private theorem ordered_3_0927 : ledger0927.sortedSlot ranks0927 3=true :=
  by decide +kernel

private theorem ordered_4_0927 : ledger0927.sortedSlot ranks0927 4=true :=
  by decide +kernel

private theorem ordered_5_0927 : ledger0927.sortedSlot ranks0927 5=true :=
  by decide +kernel

private theorem ordered_6_0927 : ledger0927.sortedSlot ranks0927 6=true :=
  by decide +kernel

private theorem ordered_7_0927 : ledger0927.sortedSlot ranks0927 7=true :=
  by decide +kernel

private theorem names_0_0927 : ledger0927.coveredSlot ranks0927 0=true :=
  by decide +kernel

private theorem names_1_0927 : ledger0927.coveredSlot ranks0927 1=true :=
  by decide +kernel

private theorem names_2_0927 : ledger0927.coveredSlot ranks0927 2=true :=
  by decide +kernel

private theorem names_3_0927 : ledger0927.coveredSlot ranks0927 3=true :=
  by decide +kernel

private theorem names_4_0927 : ledger0927.coveredSlot ranks0927 4=true :=
  by decide +kernel

private theorem names_5_0927 : ledger0927.coveredSlot ranks0927 5=true :=
  by decide +kernel

private theorem names_6_0927 : ledger0927.coveredSlot ranks0927 6=true :=
  by decide +kernel

private theorem names_7_0927 : ledger0927.coveredSlot ranks0927 7=true :=
  by decide +kernel

private theorem checkedSlots0927 : ledger0927.slotChecks ranks0927=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0927.sortedSlot ranks0927 u && ledger0927.coveredSlot ranks0927 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0927,names_0_0927⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0927,names_1_0927⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0927,names_2_0927⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0927,names_3_0927⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0927,names_4_0927⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0927,names_5_0927⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0927,names_6_0927⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0927,names_7_0927⟩)

theorem covered0927 : ledger0927.Certificate :=
  ledger0927.certificate_fixed ranks0927 checkedSlots0927 (by decide +kernel)

end Levine.BookPair.PriceChecks
