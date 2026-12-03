import Levine.BookPairPriceData.Part011
import Levine.BookPairPriceSlotChecks
import Levine.BookPairPriceRankData.Part011

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0030 : ledger0030.sortedSlot ranks0030 0=true :=
  by decide +kernel

private theorem ordered_1_0030 : ledger0030.sortedSlot ranks0030 1=true :=
  by decide +kernel

private theorem ordered_2_0030 : ledger0030.sortedSlot ranks0030 2=true :=
  by decide +kernel

private theorem ordered_3_0030 : ledger0030.sortedSlot ranks0030 3=true :=
  by decide +kernel

private theorem ordered_4_0030 : ledger0030.sortedSlot ranks0030 4=true :=
  by decide +kernel

private theorem ordered_5_0030 : ledger0030.sortedSlot ranks0030 5=true :=
  by decide +kernel

private theorem ordered_6_0030 : ledger0030.sortedSlot ranks0030 6=true :=
  by decide +kernel

private theorem ordered_7_0030 : ledger0030.sortedSlot ranks0030 7=true :=
  by decide +kernel

private theorem names_0_0030 : ledger0030.coveredSlot ranks0030 0=true :=
  by decide +kernel

private theorem names_1_0030 : ledger0030.coveredSlot ranks0030 1=true :=
  by decide +kernel

private theorem names_2_0030 : ledger0030.coveredSlot ranks0030 2=true :=
  by decide +kernel

private theorem names_3_0030 : ledger0030.coveredSlot ranks0030 3=true :=
  by decide +kernel

private theorem names_4_0030 : ledger0030.coveredSlot ranks0030 4=true :=
  by decide +kernel

private theorem names_5_0030 : ledger0030.coveredSlot ranks0030 5=true :=
  by decide +kernel

private theorem names_6_0030 : ledger0030.coveredSlot ranks0030 6=true :=
  by decide +kernel

private theorem names_7_0030 : ledger0030.coveredSlot ranks0030 7=true :=
  by decide +kernel

private theorem checkedSlots0030 : ledger0030.slotChecks ranks0030=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0030.sortedSlot ranks0030 u && ledger0030.coveredSlot ranks0030 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0030,names_0_0030⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0030,names_1_0030⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0030,names_2_0030⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0030,names_3_0030⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0030,names_4_0030⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0030,names_5_0030⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0030,names_6_0030⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0030,names_7_0030⟩)

theorem covered0030 : ledger0030.Certificate :=
  ledger0030.certificate_fixed ranks0030 checkedSlots0030 (by decide +kernel)

end Levine.BookPair.PriceChecks
