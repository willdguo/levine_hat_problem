import Levine.BookPairPriceData.Part047
import Levine.BookPairPriceSlotChecks
import Levine.BookPairPriceRankData.Part047

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1252 : ledger1252.sortedSlot ranks1252 0=true :=
  by decide +kernel

private theorem ordered_1_1252 : ledger1252.sortedSlot ranks1252 1=true :=
  by decide +kernel

private theorem ordered_2_1252 : ledger1252.sortedSlot ranks1252 2=true :=
  by decide +kernel

private theorem ordered_3_1252 : ledger1252.sortedSlot ranks1252 3=true :=
  by decide +kernel

private theorem ordered_4_1252 : ledger1252.sortedSlot ranks1252 4=true :=
  by decide +kernel

private theorem ordered_5_1252 : ledger1252.sortedSlot ranks1252 5=true :=
  by decide +kernel

private theorem ordered_6_1252 : ledger1252.sortedSlot ranks1252 6=true :=
  by decide +kernel

private theorem ordered_7_1252 : ledger1252.sortedSlot ranks1252 7=true :=
  by decide +kernel

private theorem names_0_1252 : ledger1252.coveredSlot ranks1252 0=true :=
  by decide +kernel

private theorem names_1_1252 : ledger1252.coveredSlot ranks1252 1=true :=
  by decide +kernel

private theorem names_2_1252 : ledger1252.coveredSlot ranks1252 2=true :=
  by decide +kernel

private theorem names_3_1252 : ledger1252.coveredSlot ranks1252 3=true :=
  by decide +kernel

private theorem names_4_1252 : ledger1252.coveredSlot ranks1252 4=true :=
  by decide +kernel

private theorem names_5_1252 : ledger1252.coveredSlot ranks1252 5=true :=
  by decide +kernel

private theorem names_6_1252 : ledger1252.coveredSlot ranks1252 6=true :=
  by decide +kernel

private theorem names_7_1252 : ledger1252.coveredSlot ranks1252 7=true :=
  by decide +kernel

private theorem checkedSlots1252 : ledger1252.slotChecks ranks1252=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1252.sortedSlot ranks1252 u && ledger1252.coveredSlot ranks1252 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1252,names_0_1252⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1252,names_1_1252⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1252,names_2_1252⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1252,names_3_1252⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1252,names_4_1252⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1252,names_5_1252⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1252,names_6_1252⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1252,names_7_1252⟩)

theorem covered1252 : ledger1252.Certificate :=
  ledger1252.certificate_fixed ranks1252 checkedSlots1252 (by decide +kernel)

end Levine.BookPair.PriceChecks
