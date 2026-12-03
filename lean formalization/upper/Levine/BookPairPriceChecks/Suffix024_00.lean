import Levine.BookPairPriceData.Part024
import Levine.BookPairPriceSlotChecks
import Levine.BookPairPriceRankData.Part024

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0153 : ledger0153.sortedSlot ranks0153 0=true :=
  by decide +kernel

private theorem ordered_1_0153 : ledger0153.sortedSlot ranks0153 1=true :=
  by decide +kernel

private theorem ordered_2_0153 : ledger0153.sortedSlot ranks0153 2=true :=
  by decide +kernel

private theorem ordered_3_0153 : ledger0153.sortedSlot ranks0153 3=true :=
  by decide +kernel

private theorem ordered_4_0153 : ledger0153.sortedSlot ranks0153 4=true :=
  by decide +kernel

private theorem ordered_5_0153 : ledger0153.sortedSlot ranks0153 5=true :=
  by decide +kernel

private theorem ordered_6_0153 : ledger0153.sortedSlot ranks0153 6=true :=
  by decide +kernel

private theorem ordered_7_0153 : ledger0153.sortedSlot ranks0153 7=true :=
  by decide +kernel

private theorem names_0_0153 : ledger0153.coveredSlot ranks0153 0=true :=
  by decide +kernel

private theorem names_1_0153 : ledger0153.coveredSlot ranks0153 1=true :=
  by decide +kernel

private theorem names_2_0153 : ledger0153.coveredSlot ranks0153 2=true :=
  by decide +kernel

private theorem names_3_0153 : ledger0153.coveredSlot ranks0153 3=true :=
  by decide +kernel

private theorem names_4_0153 : ledger0153.coveredSlot ranks0153 4=true :=
  by decide +kernel

private theorem names_5_0153 : ledger0153.coveredSlot ranks0153 5=true :=
  by decide +kernel

private theorem names_6_0153 : ledger0153.coveredSlot ranks0153 6=true :=
  by decide +kernel

private theorem names_7_0153 : ledger0153.coveredSlot ranks0153 7=true :=
  by decide +kernel

private theorem checkedSlots0153 : ledger0153.slotChecks ranks0153=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0153.sortedSlot ranks0153 u && ledger0153.coveredSlot ranks0153 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0153,names_0_0153⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0153,names_1_0153⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0153,names_2_0153⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0153,names_3_0153⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0153,names_4_0153⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0153,names_5_0153⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0153,names_6_0153⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0153,names_7_0153⟩)

theorem covered0153 : ledger0153.Certificate :=
  ledger0153.certificate_fixed ranks0153 checkedSlots0153 (by decide +kernel)

end Levine.BookPair.PriceChecks
