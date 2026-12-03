import Levine.BookPairPriceData.Part052
import Levine.BookPairPriceSlotChecks
import Levine.BookPairPriceRankData.Part052

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1612 : ledger1612.sortedSlot ranks1612 0=true :=
  by decide +kernel

private theorem ordered_1_1612 : ledger1612.sortedSlot ranks1612 1=true :=
  by decide +kernel

private theorem ordered_2_1612 : ledger1612.sortedSlot ranks1612 2=true :=
  by decide +kernel

private theorem ordered_3_1612 : ledger1612.sortedSlot ranks1612 3=true :=
  by decide +kernel

private theorem ordered_4_1612 : ledger1612.sortedSlot ranks1612 4=true :=
  by decide +kernel

private theorem ordered_5_1612 : ledger1612.sortedSlot ranks1612 5=true :=
  by decide +kernel

private theorem ordered_6_1612 : ledger1612.sortedSlot ranks1612 6=true :=
  by decide +kernel

private theorem ordered_7_1612 : ledger1612.sortedSlot ranks1612 7=true :=
  by decide +kernel

private theorem names_0_1612 : ledger1612.coveredSlot ranks1612 0=true :=
  by decide +kernel

private theorem names_1_1612 : ledger1612.coveredSlot ranks1612 1=true :=
  by decide +kernel

private theorem names_2_1612 : ledger1612.coveredSlot ranks1612 2=true :=
  by decide +kernel

private theorem names_3_1612 : ledger1612.coveredSlot ranks1612 3=true :=
  by decide +kernel

private theorem names_4_1612 : ledger1612.coveredSlot ranks1612 4=true :=
  by decide +kernel

private theorem names_5_1612 : ledger1612.coveredSlot ranks1612 5=true :=
  by decide +kernel

private theorem names_6_1612 : ledger1612.coveredSlot ranks1612 6=true :=
  by decide +kernel

private theorem names_7_1612 : ledger1612.coveredSlot ranks1612 7=true :=
  by decide +kernel

private theorem checkedSlots1612 : ledger1612.slotChecks ranks1612=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1612.sortedSlot ranks1612 u && ledger1612.coveredSlot ranks1612 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1612,names_0_1612⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1612,names_1_1612⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1612,names_2_1612⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1612,names_3_1612⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1612,names_4_1612⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1612,names_5_1612⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1612,names_6_1612⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1612,names_7_1612⟩)

theorem covered1612 : ledger1612.Certificate :=
  ledger1612.certificate_fixed ranks1612 checkedSlots1612 (by decide +kernel)

private theorem ordered_0_1613 : ledger1613.sortedSlot ranks1613 0=true :=
  by decide +kernel

private theorem ordered_1_1613 : ledger1613.sortedSlot ranks1613 1=true :=
  by decide +kernel

private theorem ordered_2_1613 : ledger1613.sortedSlot ranks1613 2=true :=
  by decide +kernel

private theorem ordered_3_1613 : ledger1613.sortedSlot ranks1613 3=true :=
  by decide +kernel

private theorem ordered_4_1613 : ledger1613.sortedSlot ranks1613 4=true :=
  by decide +kernel

private theorem ordered_5_1613 : ledger1613.sortedSlot ranks1613 5=true :=
  by decide +kernel

private theorem ordered_6_1613 : ledger1613.sortedSlot ranks1613 6=true :=
  by decide +kernel

private theorem ordered_7_1613 : ledger1613.sortedSlot ranks1613 7=true :=
  by decide +kernel

private theorem names_0_1613 : ledger1613.coveredSlot ranks1613 0=true :=
  by decide +kernel

private theorem names_1_1613 : ledger1613.coveredSlot ranks1613 1=true :=
  by decide +kernel

private theorem names_2_1613 : ledger1613.coveredSlot ranks1613 2=true :=
  by decide +kernel

private theorem names_3_1613 : ledger1613.coveredSlot ranks1613 3=true :=
  by decide +kernel

private theorem names_4_1613 : ledger1613.coveredSlot ranks1613 4=true :=
  by decide +kernel

private theorem names_5_1613 : ledger1613.coveredSlot ranks1613 5=true :=
  by decide +kernel

private theorem names_6_1613 : ledger1613.coveredSlot ranks1613 6=true :=
  by decide +kernel

private theorem names_7_1613 : ledger1613.coveredSlot ranks1613 7=true :=
  by decide +kernel

private theorem checkedSlots1613 : ledger1613.slotChecks ranks1613=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1613.sortedSlot ranks1613 u && ledger1613.coveredSlot ranks1613 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1613,names_0_1613⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1613,names_1_1613⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1613,names_2_1613⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1613,names_3_1613⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1613,names_4_1613⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1613,names_5_1613⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1613,names_6_1613⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1613,names_7_1613⟩)

theorem covered1613 : ledger1613.Certificate :=
  ledger1613.certificate_fixed ranks1613 checkedSlots1613 (by decide +kernel)

private theorem ordered_0_1519 : ledger1519.sortedSlot ranks1519 0=true :=
  by decide +kernel

private theorem ordered_1_1519 : ledger1519.sortedSlot ranks1519 1=true :=
  by decide +kernel

private theorem ordered_2_1519 : ledger1519.sortedSlot ranks1519 2=true :=
  by decide +kernel

private theorem ordered_3_1519 : ledger1519.sortedSlot ranks1519 3=true :=
  by decide +kernel

private theorem ordered_4_1519 : ledger1519.sortedSlot ranks1519 4=true :=
  by decide +kernel

private theorem ordered_5_1519 : ledger1519.sortedSlot ranks1519 5=true :=
  by decide +kernel

private theorem ordered_6_1519 : ledger1519.sortedSlot ranks1519 6=true :=
  by decide +kernel

private theorem ordered_7_1519 : ledger1519.sortedSlot ranks1519 7=true :=
  by decide +kernel

private theorem names_0_1519 : ledger1519.coveredSlot ranks1519 0=true :=
  by decide +kernel

private theorem names_1_1519 : ledger1519.coveredSlot ranks1519 1=true :=
  by decide +kernel

private theorem names_2_1519 : ledger1519.coveredSlot ranks1519 2=true :=
  by decide +kernel

private theorem names_3_1519 : ledger1519.coveredSlot ranks1519 3=true :=
  by decide +kernel

private theorem names_4_1519 : ledger1519.coveredSlot ranks1519 4=true :=
  by decide +kernel

private theorem names_5_1519 : ledger1519.coveredSlot ranks1519 5=true :=
  by decide +kernel

private theorem names_6_1519 : ledger1519.coveredSlot ranks1519 6=true :=
  by decide +kernel

private theorem names_7_1519 : ledger1519.coveredSlot ranks1519 7=true :=
  by decide +kernel

private theorem checkedSlots1519 : ledger1519.slotChecks ranks1519=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1519.sortedSlot ranks1519 u && ledger1519.coveredSlot ranks1519 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1519,names_0_1519⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1519,names_1_1519⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1519,names_2_1519⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1519,names_3_1519⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1519,names_4_1519⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1519,names_5_1519⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1519,names_6_1519⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1519,names_7_1519⟩)

theorem covered1519 : ledger1519.Certificate :=
  ledger1519.certificate_fixed ranks1519 checkedSlots1519 (by decide +kernel)

private theorem ordered_0_1546 : ledger1546.sortedSlot ranks1546 0=true :=
  by decide +kernel

private theorem ordered_1_1546 : ledger1546.sortedSlot ranks1546 1=true :=
  by decide +kernel

private theorem ordered_2_1546 : ledger1546.sortedSlot ranks1546 2=true :=
  by decide +kernel

private theorem ordered_3_1546 : ledger1546.sortedSlot ranks1546 3=true :=
  by decide +kernel

private theorem ordered_4_1546 : ledger1546.sortedSlot ranks1546 4=true :=
  by decide +kernel

private theorem ordered_5_1546 : ledger1546.sortedSlot ranks1546 5=true :=
  by decide +kernel

private theorem ordered_6_1546 : ledger1546.sortedSlot ranks1546 6=true :=
  by decide +kernel

private theorem ordered_7_1546 : ledger1546.sortedSlot ranks1546 7=true :=
  by decide +kernel

private theorem names_0_1546 : ledger1546.coveredSlot ranks1546 0=true :=
  by decide +kernel

private theorem names_1_1546 : ledger1546.coveredSlot ranks1546 1=true :=
  by decide +kernel

private theorem names_2_1546 : ledger1546.coveredSlot ranks1546 2=true :=
  by decide +kernel

private theorem names_3_1546 : ledger1546.coveredSlot ranks1546 3=true :=
  by decide +kernel

private theorem names_4_1546 : ledger1546.coveredSlot ranks1546 4=true :=
  by decide +kernel

private theorem names_5_1546 : ledger1546.coveredSlot ranks1546 5=true :=
  by decide +kernel

private theorem names_6_1546 : ledger1546.coveredSlot ranks1546 6=true :=
  by decide +kernel

private theorem names_7_1546 : ledger1546.coveredSlot ranks1546 7=true :=
  by decide +kernel

private theorem checkedSlots1546 : ledger1546.slotChecks ranks1546=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1546.sortedSlot ranks1546 u && ledger1546.coveredSlot ranks1546 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1546,names_0_1546⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1546,names_1_1546⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1546,names_2_1546⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1546,names_3_1546⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1546,names_4_1546⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1546,names_5_1546⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1546,names_6_1546⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1546,names_7_1546⟩)

theorem covered1546 : ledger1546.Certificate :=
  ledger1546.certificate_fixed ranks1546 checkedSlots1546 (by decide +kernel)

private theorem ordered_0_1627 : ledger1627.sortedSlot ranks1627 0=true :=
  by decide +kernel

private theorem ordered_1_1627 : ledger1627.sortedSlot ranks1627 1=true :=
  by decide +kernel

private theorem ordered_2_1627 : ledger1627.sortedSlot ranks1627 2=true :=
  by decide +kernel

private theorem ordered_3_1627 : ledger1627.sortedSlot ranks1627 3=true :=
  by decide +kernel

private theorem ordered_4_1627 : ledger1627.sortedSlot ranks1627 4=true :=
  by decide +kernel

private theorem ordered_5_1627 : ledger1627.sortedSlot ranks1627 5=true :=
  by decide +kernel

private theorem ordered_6_1627 : ledger1627.sortedSlot ranks1627 6=true :=
  by decide +kernel

private theorem ordered_7_1627 : ledger1627.sortedSlot ranks1627 7=true :=
  by decide +kernel

private theorem names_0_1627 : ledger1627.coveredSlot ranks1627 0=true :=
  by decide +kernel

private theorem names_1_1627 : ledger1627.coveredSlot ranks1627 1=true :=
  by decide +kernel

private theorem names_2_1627 : ledger1627.coveredSlot ranks1627 2=true :=
  by decide +kernel

private theorem names_3_1627 : ledger1627.coveredSlot ranks1627 3=true :=
  by decide +kernel

private theorem names_4_1627 : ledger1627.coveredSlot ranks1627 4=true :=
  by decide +kernel

private theorem names_5_1627 : ledger1627.coveredSlot ranks1627 5=true :=
  by decide +kernel

private theorem names_6_1627 : ledger1627.coveredSlot ranks1627 6=true :=
  by decide +kernel

private theorem names_7_1627 : ledger1627.coveredSlot ranks1627 7=true :=
  by decide +kernel

private theorem checkedSlots1627 : ledger1627.slotChecks ranks1627=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1627.sortedSlot ranks1627 u && ledger1627.coveredSlot ranks1627 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1627,names_0_1627⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1627,names_1_1627⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1627,names_2_1627⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1627,names_3_1627⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1627,names_4_1627⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1627,names_5_1627⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1627,names_6_1627⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1627,names_7_1627⟩)

theorem covered1627 : ledger1627.Certificate :=
  ledger1627.certificate_fixed ranks1627 checkedSlots1627 (by decide +kernel)

private theorem ordered_0_1780 : ledger1780.sortedSlot ranks1780 0=true :=
  by decide +kernel

private theorem ordered_1_1780 : ledger1780.sortedSlot ranks1780 1=true :=
  by decide +kernel

private theorem ordered_2_1780 : ledger1780.sortedSlot ranks1780 2=true :=
  by decide +kernel

private theorem ordered_3_1780 : ledger1780.sortedSlot ranks1780 3=true :=
  by decide +kernel

private theorem ordered_4_1780 : ledger1780.sortedSlot ranks1780 4=true :=
  by decide +kernel

private theorem ordered_5_1780 : ledger1780.sortedSlot ranks1780 5=true :=
  by decide +kernel

private theorem ordered_6_1780 : ledger1780.sortedSlot ranks1780 6=true :=
  by decide +kernel

private theorem ordered_7_1780 : ledger1780.sortedSlot ranks1780 7=true :=
  by decide +kernel

private theorem names_0_1780 : ledger1780.coveredSlot ranks1780 0=true :=
  by decide +kernel

private theorem names_1_1780 : ledger1780.coveredSlot ranks1780 1=true :=
  by decide +kernel

private theorem names_2_1780 : ledger1780.coveredSlot ranks1780 2=true :=
  by decide +kernel

private theorem names_3_1780 : ledger1780.coveredSlot ranks1780 3=true :=
  by decide +kernel

private theorem names_4_1780 : ledger1780.coveredSlot ranks1780 4=true :=
  by decide +kernel

private theorem names_5_1780 : ledger1780.coveredSlot ranks1780 5=true :=
  by decide +kernel

private theorem names_6_1780 : ledger1780.coveredSlot ranks1780 6=true :=
  by decide +kernel

private theorem names_7_1780 : ledger1780.coveredSlot ranks1780 7=true :=
  by decide +kernel

private theorem checkedSlots1780 : ledger1780.slotChecks ranks1780=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1780.sortedSlot ranks1780 u && ledger1780.coveredSlot ranks1780 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1780,names_0_1780⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1780,names_1_1780⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1780,names_2_1780⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1780,names_3_1780⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1780,names_4_1780⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1780,names_5_1780⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1780,names_6_1780⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1780,names_7_1780⟩)

theorem covered1780 : ledger1780.Certificate :=
  ledger1780.certificate_fixed ranks1780 checkedSlots1780 (by decide +kernel)

end Levine.BookPair.PriceChecks
