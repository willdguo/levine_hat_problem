import Levine.BookPairPriceData.Part036
import Levine.BookPairPriceSlotChecks
import Levine.BookPairPriceRankData.Part036

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0360 : ledger0360.sortedSlot ranks0360 0=true :=
  by decide +kernel

private theorem ordered_1_0360 : ledger0360.sortedSlot ranks0360 1=true :=
  by decide +kernel

private theorem ordered_2_0360 : ledger0360.sortedSlot ranks0360 2=true :=
  by decide +kernel

private theorem ordered_3_0360 : ledger0360.sortedSlot ranks0360 3=true :=
  by decide +kernel

private theorem ordered_4_0360 : ledger0360.sortedSlot ranks0360 4=true :=
  by decide +kernel

private theorem ordered_5_0360 : ledger0360.sortedSlot ranks0360 5=true :=
  by decide +kernel

private theorem ordered_6_0360 : ledger0360.sortedSlot ranks0360 6=true :=
  by decide +kernel

private theorem ordered_7_0360 : ledger0360.sortedSlot ranks0360 7=true :=
  by decide +kernel

private theorem names_0_0360 : ledger0360.coveredSlot ranks0360 0=true :=
  by decide +kernel

private theorem names_1_0360 : ledger0360.coveredSlot ranks0360 1=true :=
  by decide +kernel

private theorem names_2_0360 : ledger0360.coveredSlot ranks0360 2=true :=
  by decide +kernel

private theorem names_3_0360 : ledger0360.coveredSlot ranks0360 3=true :=
  by decide +kernel

private theorem names_4_0360 : ledger0360.coveredSlot ranks0360 4=true :=
  by decide +kernel

private theorem names_5_0360 : ledger0360.coveredSlot ranks0360 5=true :=
  by decide +kernel

private theorem names_6_0360 : ledger0360.coveredSlot ranks0360 6=true :=
  by decide +kernel

private theorem names_7_0360 : ledger0360.coveredSlot ranks0360 7=true :=
  by decide +kernel

private theorem checkedSlots0360 : ledger0360.slotChecks ranks0360=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0360.sortedSlot ranks0360 u && ledger0360.coveredSlot ranks0360 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0360,names_0_0360⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0360,names_1_0360⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0360,names_2_0360⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0360,names_3_0360⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0360,names_4_0360⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0360,names_5_0360⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0360,names_6_0360⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0360,names_7_0360⟩)

theorem covered0360 : ledger0360.Certificate :=
  ledger0360.certificate_fixed ranks0360 checkedSlots0360 (by decide +kernel)

private theorem ordered_0_0382 : ledger0382.sortedSlot ranks0382 0=true :=
  by decide +kernel

private theorem ordered_1_0382 : ledger0382.sortedSlot ranks0382 1=true :=
  by decide +kernel

private theorem ordered_2_0382 : ledger0382.sortedSlot ranks0382 2=true :=
  by decide +kernel

private theorem ordered_3_0382 : ledger0382.sortedSlot ranks0382 3=true :=
  by decide +kernel

private theorem ordered_4_0382 : ledger0382.sortedSlot ranks0382 4=true :=
  by decide +kernel

private theorem ordered_5_0382 : ledger0382.sortedSlot ranks0382 5=true :=
  by decide +kernel

private theorem ordered_6_0382 : ledger0382.sortedSlot ranks0382 6=true :=
  by decide +kernel

private theorem ordered_7_0382 : ledger0382.sortedSlot ranks0382 7=true :=
  by decide +kernel

private theorem names_0_0382 : ledger0382.coveredSlot ranks0382 0=true :=
  by decide +kernel

private theorem names_1_0382 : ledger0382.coveredSlot ranks0382 1=true :=
  by decide +kernel

private theorem names_2_0382 : ledger0382.coveredSlot ranks0382 2=true :=
  by decide +kernel

private theorem names_3_0382 : ledger0382.coveredSlot ranks0382 3=true :=
  by decide +kernel

private theorem names_4_0382 : ledger0382.coveredSlot ranks0382 4=true :=
  by decide +kernel

private theorem names_5_0382 : ledger0382.coveredSlot ranks0382 5=true :=
  by decide +kernel

private theorem names_6_0382 : ledger0382.coveredSlot ranks0382 6=true :=
  by decide +kernel

private theorem names_7_0382 : ledger0382.coveredSlot ranks0382 7=true :=
  by decide +kernel

private theorem checkedSlots0382 : ledger0382.slotChecks ranks0382=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0382.sortedSlot ranks0382 u && ledger0382.coveredSlot ranks0382 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0382,names_0_0382⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0382,names_1_0382⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0382,names_2_0382⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0382,names_3_0382⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0382,names_4_0382⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0382,names_5_0382⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0382,names_6_0382⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0382,names_7_0382⟩)

theorem covered0382 : ledger0382.Certificate :=
  ledger0382.certificate_fixed ranks0382 checkedSlots0382 (by decide +kernel)

end Levine.BookPair.PriceChecks
