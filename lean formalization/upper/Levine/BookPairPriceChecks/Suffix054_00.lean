import Levine.BookPairPriceData.Part054
import Levine.BookPairPriceSlotChecks
import Levine.BookPairPriceRankData.Part054

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_2307 : ledger2307.sortedSlot ranks2307 0=true :=
  by decide +kernel

private theorem ordered_1_2307 : ledger2307.sortedSlot ranks2307 1=true :=
  by decide +kernel

private theorem ordered_2_2307 : ledger2307.sortedSlot ranks2307 2=true :=
  by decide +kernel

private theorem ordered_3_2307 : ledger2307.sortedSlot ranks2307 3=true :=
  by decide +kernel

private theorem ordered_4_2307 : ledger2307.sortedSlot ranks2307 4=true :=
  by decide +kernel

private theorem ordered_5_2307 : ledger2307.sortedSlot ranks2307 5=true :=
  by decide +kernel

private theorem ordered_6_2307 : ledger2307.sortedSlot ranks2307 6=true :=
  by decide +kernel

private theorem ordered_7_2307 : ledger2307.sortedSlot ranks2307 7=true :=
  by decide +kernel

private theorem names_0_2307 : ledger2307.coveredSlot ranks2307 0=true :=
  by decide +kernel

private theorem names_1_2307 : ledger2307.coveredSlot ranks2307 1=true :=
  by decide +kernel

private theorem names_2_2307 : ledger2307.coveredSlot ranks2307 2=true :=
  by decide +kernel

private theorem names_3_2307 : ledger2307.coveredSlot ranks2307 3=true :=
  by decide +kernel

private theorem names_4_2307 : ledger2307.coveredSlot ranks2307 4=true :=
  by decide +kernel

private theorem names_5_2307 : ledger2307.coveredSlot ranks2307 5=true :=
  by decide +kernel

private theorem names_6_2307 : ledger2307.coveredSlot ranks2307 6=true :=
  by decide +kernel

private theorem names_7_2307 : ledger2307.coveredSlot ranks2307 7=true :=
  by decide +kernel

private theorem checkedSlots2307 : ledger2307.slotChecks ranks2307=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2307.sortedSlot ranks2307 u && ledger2307.coveredSlot ranks2307 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2307,names_0_2307⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2307,names_1_2307⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2307,names_2_2307⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2307,names_3_2307⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2307,names_4_2307⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2307,names_5_2307⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2307,names_6_2307⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2307,names_7_2307⟩)

theorem covered2307 : ledger2307.Certificate :=
  ledger2307.certificate_fixed ranks2307 checkedSlots2307 (by decide +kernel)

end Levine.BookPair.PriceChecks
