import Levine.BookPairPriceData.Part038
import Levine.BookPairPriceSlotChecks
import Levine.BookPairPriceRankData.Part038

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0839 : ledger0839.sortedSlot ranks0839 0=true :=
  by decide +kernel

private theorem ordered_1_0839 : ledger0839.sortedSlot ranks0839 1=true :=
  by decide +kernel

private theorem ordered_2_0839 : ledger0839.sortedSlot ranks0839 2=true :=
  by decide +kernel

private theorem ordered_3_0839 : ledger0839.sortedSlot ranks0839 3=true :=
  by decide +kernel

private theorem ordered_4_0839 : ledger0839.sortedSlot ranks0839 4=true :=
  by decide +kernel

private theorem ordered_5_0839 : ledger0839.sortedSlot ranks0839 5=true :=
  by decide +kernel

private theorem ordered_6_0839 : ledger0839.sortedSlot ranks0839 6=true :=
  by decide +kernel

private theorem ordered_7_0839 : ledger0839.sortedSlot ranks0839 7=true :=
  by decide +kernel

private theorem names_0_0839 : ledger0839.coveredSlot ranks0839 0=true :=
  by decide +kernel

private theorem names_1_0839 : ledger0839.coveredSlot ranks0839 1=true :=
  by decide +kernel

private theorem names_2_0839 : ledger0839.coveredSlot ranks0839 2=true :=
  by decide +kernel

private theorem names_3_0839 : ledger0839.coveredSlot ranks0839 3=true :=
  by decide +kernel

private theorem names_4_0839 : ledger0839.coveredSlot ranks0839 4=true :=
  by decide +kernel

private theorem names_5_0839 : ledger0839.coveredSlot ranks0839 5=true :=
  by decide +kernel

private theorem names_6_0839 : ledger0839.coveredSlot ranks0839 6=true :=
  by decide +kernel

private theorem names_7_0839 : ledger0839.coveredSlot ranks0839 7=true :=
  by decide +kernel

private theorem checkedSlots0839 : ledger0839.slotChecks ranks0839=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0839.sortedSlot ranks0839 u && ledger0839.coveredSlot ranks0839 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0839,names_0_0839⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0839,names_1_0839⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0839,names_2_0839⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0839,names_3_0839⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0839,names_4_0839⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0839,names_5_0839⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0839,names_6_0839⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0839,names_7_0839⟩)

theorem covered0839 : ledger0839.Certificate :=
  ledger0839.certificate_fixed ranks0839 checkedSlots0839 (by decide +kernel)

end Levine.BookPair.PriceChecks
