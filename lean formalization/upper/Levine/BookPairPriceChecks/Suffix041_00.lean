import Levine.BookPairPriceData.Part041
import Levine.BookPairPriceSlotChecks
import Levine.BookPairPriceRankData.Part041

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0975 : ledger0975.sortedSlot ranks0975 0=true :=
  by decide +kernel

private theorem ordered_1_0975 : ledger0975.sortedSlot ranks0975 1=true :=
  by decide +kernel

private theorem ordered_2_0975 : ledger0975.sortedSlot ranks0975 2=true :=
  by decide +kernel

private theorem ordered_3_0975 : ledger0975.sortedSlot ranks0975 3=true :=
  by decide +kernel

private theorem ordered_4_0975 : ledger0975.sortedSlot ranks0975 4=true :=
  by decide +kernel

private theorem ordered_5_0975 : ledger0975.sortedSlot ranks0975 5=true :=
  by decide +kernel

private theorem ordered_6_0975 : ledger0975.sortedSlot ranks0975 6=true :=
  by decide +kernel

private theorem ordered_7_0975 : ledger0975.sortedSlot ranks0975 7=true :=
  by decide +kernel

private theorem names_0_0975 : ledger0975.coveredSlot ranks0975 0=true :=
  by decide +kernel

private theorem names_1_0975 : ledger0975.coveredSlot ranks0975 1=true :=
  by decide +kernel

private theorem names_2_0975 : ledger0975.coveredSlot ranks0975 2=true :=
  by decide +kernel

private theorem names_3_0975 : ledger0975.coveredSlot ranks0975 3=true :=
  by decide +kernel

private theorem names_4_0975 : ledger0975.coveredSlot ranks0975 4=true :=
  by decide +kernel

private theorem names_5_0975 : ledger0975.coveredSlot ranks0975 5=true :=
  by decide +kernel

private theorem names_6_0975 : ledger0975.coveredSlot ranks0975 6=true :=
  by decide +kernel

private theorem names_7_0975 : ledger0975.coveredSlot ranks0975 7=true :=
  by decide +kernel

private theorem checkedSlots0975 : ledger0975.slotChecks ranks0975=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0975.sortedSlot ranks0975 u && ledger0975.coveredSlot ranks0975 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0975,names_0_0975⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0975,names_1_0975⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0975,names_2_0975⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0975,names_3_0975⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0975,names_4_0975⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0975,names_5_0975⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0975,names_6_0975⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0975,names_7_0975⟩)

theorem covered0975 : ledger0975.Certificate :=
  ledger0975.certificate_fixed ranks0975 checkedSlots0975 (by decide +kernel)

end Levine.BookPair.PriceChecks
