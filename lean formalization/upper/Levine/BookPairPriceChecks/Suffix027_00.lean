import Levine.BookPairPriceData.Part027
import Levine.BookPairPriceSlotChecks
import Levine.BookPairPriceRankData.Part027

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0203 : ledger0203.sortedSlot ranks0203 0=true :=
  by decide +kernel

private theorem ordered_1_0203 : ledger0203.sortedSlot ranks0203 1=true :=
  by decide +kernel

private theorem ordered_2_0203 : ledger0203.sortedSlot ranks0203 2=true :=
  by decide +kernel

private theorem ordered_3_0203 : ledger0203.sortedSlot ranks0203 3=true :=
  by decide +kernel

private theorem ordered_4_0203 : ledger0203.sortedSlot ranks0203 4=true :=
  by decide +kernel

private theorem ordered_5_0203 : ledger0203.sortedSlot ranks0203 5=true :=
  by decide +kernel

private theorem ordered_6_0203 : ledger0203.sortedSlot ranks0203 6=true :=
  by decide +kernel

private theorem ordered_7_0203 : ledger0203.sortedSlot ranks0203 7=true :=
  by decide +kernel

private theorem names_0_0203 : ledger0203.coveredSlot ranks0203 0=true :=
  by decide +kernel

private theorem names_1_0203 : ledger0203.coveredSlot ranks0203 1=true :=
  by decide +kernel

private theorem names_2_0203 : ledger0203.coveredSlot ranks0203 2=true :=
  by decide +kernel

private theorem names_3_0203 : ledger0203.coveredSlot ranks0203 3=true :=
  by decide +kernel

private theorem names_4_0203 : ledger0203.coveredSlot ranks0203 4=true :=
  by decide +kernel

private theorem names_5_0203 : ledger0203.coveredSlot ranks0203 5=true :=
  by decide +kernel

private theorem names_6_0203 : ledger0203.coveredSlot ranks0203 6=true :=
  by decide +kernel

private theorem names_7_0203 : ledger0203.coveredSlot ranks0203 7=true :=
  by decide +kernel

private theorem checkedSlots0203 : ledger0203.slotChecks ranks0203=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0203.sortedSlot ranks0203 u && ledger0203.coveredSlot ranks0203 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0203,names_0_0203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0203,names_1_0203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0203,names_2_0203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0203,names_3_0203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0203,names_4_0203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0203,names_5_0203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0203,names_6_0203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0203,names_7_0203⟩)

theorem covered0203 : ledger0203.Certificate :=
  ledger0203.certificate_fixed ranks0203 checkedSlots0203 (by decide +kernel)

private theorem ordered_0_0201 : ledger0201.sortedSlot ranks0201 0=true :=
  by decide +kernel

private theorem ordered_1_0201 : ledger0201.sortedSlot ranks0201 1=true :=
  by decide +kernel

private theorem ordered_2_0201 : ledger0201.sortedSlot ranks0201 2=true :=
  by decide +kernel

private theorem ordered_3_0201 : ledger0201.sortedSlot ranks0201 3=true :=
  by decide +kernel

private theorem ordered_4_0201 : ledger0201.sortedSlot ranks0201 4=true :=
  by decide +kernel

private theorem ordered_5_0201 : ledger0201.sortedSlot ranks0201 5=true :=
  by decide +kernel

private theorem ordered_6_0201 : ledger0201.sortedSlot ranks0201 6=true :=
  by decide +kernel

private theorem ordered_7_0201 : ledger0201.sortedSlot ranks0201 7=true :=
  by decide +kernel

private theorem names_0_0201 : ledger0201.coveredSlot ranks0201 0=true :=
  by decide +kernel

private theorem names_1_0201 : ledger0201.coveredSlot ranks0201 1=true :=
  by decide +kernel

private theorem names_2_0201 : ledger0201.coveredSlot ranks0201 2=true :=
  by decide +kernel

private theorem names_3_0201 : ledger0201.coveredSlot ranks0201 3=true :=
  by decide +kernel

private theorem names_4_0201 : ledger0201.coveredSlot ranks0201 4=true :=
  by decide +kernel

private theorem names_5_0201 : ledger0201.coveredSlot ranks0201 5=true :=
  by decide +kernel

private theorem names_6_0201 : ledger0201.coveredSlot ranks0201 6=true :=
  by decide +kernel

private theorem names_7_0201 : ledger0201.coveredSlot ranks0201 7=true :=
  by decide +kernel

private theorem checkedSlots0201 : ledger0201.slotChecks ranks0201=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0201.sortedSlot ranks0201 u && ledger0201.coveredSlot ranks0201 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0201,names_0_0201⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0201,names_1_0201⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0201,names_2_0201⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0201,names_3_0201⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0201,names_4_0201⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0201,names_5_0201⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0201,names_6_0201⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0201,names_7_0201⟩)

theorem covered0201 : ledger0201.Certificate :=
  ledger0201.certificate_fixed ranks0201 checkedSlots0201 (by decide +kernel)

end Levine.BookPair.PriceChecks
