import Levine.BookPairPriceData.Part029
import Levine.BookPairPriceSlotChecks
import Levine.BookPairPriceRankData.Part029

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0215 : ledger0215.sortedSlot ranks0215 0=true :=
  by decide +kernel

private theorem ordered_1_0215 : ledger0215.sortedSlot ranks0215 1=true :=
  by decide +kernel

private theorem ordered_2_0215 : ledger0215.sortedSlot ranks0215 2=true :=
  by decide +kernel

private theorem ordered_3_0215 : ledger0215.sortedSlot ranks0215 3=true :=
  by decide +kernel

private theorem ordered_4_0215 : ledger0215.sortedSlot ranks0215 4=true :=
  by decide +kernel

private theorem ordered_5_0215 : ledger0215.sortedSlot ranks0215 5=true :=
  by decide +kernel

private theorem ordered_6_0215 : ledger0215.sortedSlot ranks0215 6=true :=
  by decide +kernel

private theorem ordered_7_0215 : ledger0215.sortedSlot ranks0215 7=true :=
  by decide +kernel

private theorem names_0_0215 : ledger0215.coveredSlot ranks0215 0=true :=
  by decide +kernel

private theorem names_1_0215 : ledger0215.coveredSlot ranks0215 1=true :=
  by decide +kernel

private theorem names_2_0215 : ledger0215.coveredSlot ranks0215 2=true :=
  by decide +kernel

private theorem names_3_0215 : ledger0215.coveredSlot ranks0215 3=true :=
  by decide +kernel

private theorem names_4_0215 : ledger0215.coveredSlot ranks0215 4=true :=
  by decide +kernel

private theorem names_5_0215 : ledger0215.coveredSlot ranks0215 5=true :=
  by decide +kernel

private theorem names_6_0215 : ledger0215.coveredSlot ranks0215 6=true :=
  by decide +kernel

private theorem names_7_0215 : ledger0215.coveredSlot ranks0215 7=true :=
  by decide +kernel

private theorem checkedSlots0215 : ledger0215.slotChecks ranks0215=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0215.sortedSlot ranks0215 u && ledger0215.coveredSlot ranks0215 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0215,names_0_0215⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0215,names_1_0215⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0215,names_2_0215⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0215,names_3_0215⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0215,names_4_0215⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0215,names_5_0215⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0215,names_6_0215⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0215,names_7_0215⟩)

theorem covered0215 : ledger0215.Certificate :=
  ledger0215.certificate_fixed ranks0215 checkedSlots0215 (by decide +kernel)

private theorem ordered_0_0213 : ledger0213.sortedSlot ranks0213 0=true :=
  by decide +kernel

private theorem ordered_1_0213 : ledger0213.sortedSlot ranks0213 1=true :=
  by decide +kernel

private theorem ordered_2_0213 : ledger0213.sortedSlot ranks0213 2=true :=
  by decide +kernel

private theorem ordered_3_0213 : ledger0213.sortedSlot ranks0213 3=true :=
  by decide +kernel

private theorem ordered_4_0213 : ledger0213.sortedSlot ranks0213 4=true :=
  by decide +kernel

private theorem ordered_5_0213 : ledger0213.sortedSlot ranks0213 5=true :=
  by decide +kernel

private theorem ordered_6_0213 : ledger0213.sortedSlot ranks0213 6=true :=
  by decide +kernel

private theorem ordered_7_0213 : ledger0213.sortedSlot ranks0213 7=true :=
  by decide +kernel

private theorem names_0_0213 : ledger0213.coveredSlot ranks0213 0=true :=
  by decide +kernel

private theorem names_1_0213 : ledger0213.coveredSlot ranks0213 1=true :=
  by decide +kernel

private theorem names_2_0213 : ledger0213.coveredSlot ranks0213 2=true :=
  by decide +kernel

private theorem names_3_0213 : ledger0213.coveredSlot ranks0213 3=true :=
  by decide +kernel

private theorem names_4_0213 : ledger0213.coveredSlot ranks0213 4=true :=
  by decide +kernel

private theorem names_5_0213 : ledger0213.coveredSlot ranks0213 5=true :=
  by decide +kernel

private theorem names_6_0213 : ledger0213.coveredSlot ranks0213 6=true :=
  by decide +kernel

private theorem names_7_0213 : ledger0213.coveredSlot ranks0213 7=true :=
  by decide +kernel

private theorem checkedSlots0213 : ledger0213.slotChecks ranks0213=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0213.sortedSlot ranks0213 u && ledger0213.coveredSlot ranks0213 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0213,names_0_0213⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0213,names_1_0213⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0213,names_2_0213⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0213,names_3_0213⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0213,names_4_0213⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0213,names_5_0213⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0213,names_6_0213⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0213,names_7_0213⟩)

theorem covered0213 : ledger0213.Certificate :=
  ledger0213.certificate_fixed ranks0213 checkedSlots0213 (by decide +kernel)

end Levine.BookPair.PriceChecks
