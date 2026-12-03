import Levine.BookPairPriceData.Part034
import Levine.BookPairPriceSlotChecks
import Levine.BookPairPriceRankData.Part034

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0304 : ledger0304.sortedSlot ranks0304 0=true :=
  by decide +kernel

private theorem ordered_1_0304 : ledger0304.sortedSlot ranks0304 1=true :=
  by decide +kernel

private theorem ordered_2_0304 : ledger0304.sortedSlot ranks0304 2=true :=
  by decide +kernel

private theorem ordered_3_0304 : ledger0304.sortedSlot ranks0304 3=true :=
  by decide +kernel

private theorem ordered_4_0304 : ledger0304.sortedSlot ranks0304 4=true :=
  by decide +kernel

private theorem ordered_5_0304 : ledger0304.sortedSlot ranks0304 5=true :=
  by decide +kernel

private theorem ordered_6_0304 : ledger0304.sortedSlot ranks0304 6=true :=
  by decide +kernel

private theorem ordered_7_0304 : ledger0304.sortedSlot ranks0304 7=true :=
  by decide +kernel

private theorem names_0_0304 : ledger0304.coveredSlot ranks0304 0=true :=
  by decide +kernel

private theorem names_1_0304 : ledger0304.coveredSlot ranks0304 1=true :=
  by decide +kernel

private theorem names_2_0304 : ledger0304.coveredSlot ranks0304 2=true :=
  by decide +kernel

private theorem names_3_0304 : ledger0304.coveredSlot ranks0304 3=true :=
  by decide +kernel

private theorem names_4_0304 : ledger0304.coveredSlot ranks0304 4=true :=
  by decide +kernel

private theorem names_5_0304 : ledger0304.coveredSlot ranks0304 5=true :=
  by decide +kernel

private theorem names_6_0304 : ledger0304.coveredSlot ranks0304 6=true :=
  by decide +kernel

private theorem names_7_0304 : ledger0304.coveredSlot ranks0304 7=true :=
  by decide +kernel

private theorem checkedSlots0304 : ledger0304.slotChecks ranks0304=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0304.sortedSlot ranks0304 u && ledger0304.coveredSlot ranks0304 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0304,names_0_0304⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0304,names_1_0304⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0304,names_2_0304⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0304,names_3_0304⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0304,names_4_0304⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0304,names_5_0304⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0304,names_6_0304⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0304,names_7_0304⟩)

theorem covered0304 : ledger0304.Certificate :=
  ledger0304.certificate_fixed ranks0304 checkedSlots0304 (by decide +kernel)

private theorem ordered_0_0303 : ledger0303.sortedSlot ranks0303 0=true :=
  by decide +kernel

private theorem ordered_1_0303 : ledger0303.sortedSlot ranks0303 1=true :=
  by decide +kernel

private theorem ordered_2_0303 : ledger0303.sortedSlot ranks0303 2=true :=
  by decide +kernel

private theorem ordered_3_0303 : ledger0303.sortedSlot ranks0303 3=true :=
  by decide +kernel

private theorem ordered_4_0303 : ledger0303.sortedSlot ranks0303 4=true :=
  by decide +kernel

private theorem ordered_5_0303 : ledger0303.sortedSlot ranks0303 5=true :=
  by decide +kernel

private theorem ordered_6_0303 : ledger0303.sortedSlot ranks0303 6=true :=
  by decide +kernel

private theorem ordered_7_0303 : ledger0303.sortedSlot ranks0303 7=true :=
  by decide +kernel

private theorem names_0_0303 : ledger0303.coveredSlot ranks0303 0=true :=
  by decide +kernel

private theorem names_1_0303 : ledger0303.coveredSlot ranks0303 1=true :=
  by decide +kernel

private theorem names_2_0303 : ledger0303.coveredSlot ranks0303 2=true :=
  by decide +kernel

private theorem names_3_0303 : ledger0303.coveredSlot ranks0303 3=true :=
  by decide +kernel

private theorem names_4_0303 : ledger0303.coveredSlot ranks0303 4=true :=
  by decide +kernel

private theorem names_5_0303 : ledger0303.coveredSlot ranks0303 5=true :=
  by decide +kernel

private theorem names_6_0303 : ledger0303.coveredSlot ranks0303 6=true :=
  by decide +kernel

private theorem names_7_0303 : ledger0303.coveredSlot ranks0303 7=true :=
  by decide +kernel

private theorem checkedSlots0303 : ledger0303.slotChecks ranks0303=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0303.sortedSlot ranks0303 u && ledger0303.coveredSlot ranks0303 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0303,names_0_0303⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0303,names_1_0303⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0303,names_2_0303⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0303,names_3_0303⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0303,names_4_0303⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0303,names_5_0303⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0303,names_6_0303⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0303,names_7_0303⟩)

theorem covered0303 : ledger0303.Certificate :=
  ledger0303.certificate_fixed ranks0303 checkedSlots0303 (by decide +kernel)

private theorem ordered_0_0318 : ledger0318.sortedSlot ranks0318 0=true :=
  by decide +kernel

private theorem ordered_1_0318 : ledger0318.sortedSlot ranks0318 1=true :=
  by decide +kernel

private theorem ordered_2_0318 : ledger0318.sortedSlot ranks0318 2=true :=
  by decide +kernel

private theorem ordered_3_0318 : ledger0318.sortedSlot ranks0318 3=true :=
  by decide +kernel

private theorem ordered_4_0318 : ledger0318.sortedSlot ranks0318 4=true :=
  by decide +kernel

private theorem ordered_5_0318 : ledger0318.sortedSlot ranks0318 5=true :=
  by decide +kernel

private theorem ordered_6_0318 : ledger0318.sortedSlot ranks0318 6=true :=
  by decide +kernel

private theorem ordered_7_0318 : ledger0318.sortedSlot ranks0318 7=true :=
  by decide +kernel

private theorem names_0_0318 : ledger0318.coveredSlot ranks0318 0=true :=
  by decide +kernel

private theorem names_1_0318 : ledger0318.coveredSlot ranks0318 1=true :=
  by decide +kernel

private theorem names_2_0318 : ledger0318.coveredSlot ranks0318 2=true :=
  by decide +kernel

private theorem names_3_0318 : ledger0318.coveredSlot ranks0318 3=true :=
  by decide +kernel

private theorem names_4_0318 : ledger0318.coveredSlot ranks0318 4=true :=
  by decide +kernel

private theorem names_5_0318 : ledger0318.coveredSlot ranks0318 5=true :=
  by decide +kernel

private theorem names_6_0318 : ledger0318.coveredSlot ranks0318 6=true :=
  by decide +kernel

private theorem names_7_0318 : ledger0318.coveredSlot ranks0318 7=true :=
  by decide +kernel

private theorem checkedSlots0318 : ledger0318.slotChecks ranks0318=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0318.sortedSlot ranks0318 u && ledger0318.coveredSlot ranks0318 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0318,names_0_0318⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0318,names_1_0318⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0318,names_2_0318⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0318,names_3_0318⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0318,names_4_0318⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0318,names_5_0318⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0318,names_6_0318⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0318,names_7_0318⟩)

theorem covered0318 : ledger0318.Certificate :=
  ledger0318.certificate_fixed ranks0318 checkedSlots0318 (by decide +kernel)

private theorem ordered_0_0319 : ledger0319.sortedSlot ranks0319 0=true :=
  by decide +kernel

private theorem ordered_1_0319 : ledger0319.sortedSlot ranks0319 1=true :=
  by decide +kernel

private theorem ordered_2_0319 : ledger0319.sortedSlot ranks0319 2=true :=
  by decide +kernel

private theorem ordered_3_0319 : ledger0319.sortedSlot ranks0319 3=true :=
  by decide +kernel

private theorem ordered_4_0319 : ledger0319.sortedSlot ranks0319 4=true :=
  by decide +kernel

private theorem ordered_5_0319 : ledger0319.sortedSlot ranks0319 5=true :=
  by decide +kernel

private theorem ordered_6_0319 : ledger0319.sortedSlot ranks0319 6=true :=
  by decide +kernel

private theorem ordered_7_0319 : ledger0319.sortedSlot ranks0319 7=true :=
  by decide +kernel

private theorem names_0_0319 : ledger0319.coveredSlot ranks0319 0=true :=
  by decide +kernel

private theorem names_1_0319 : ledger0319.coveredSlot ranks0319 1=true :=
  by decide +kernel

private theorem names_2_0319 : ledger0319.coveredSlot ranks0319 2=true :=
  by decide +kernel

private theorem names_3_0319 : ledger0319.coveredSlot ranks0319 3=true :=
  by decide +kernel

private theorem names_4_0319 : ledger0319.coveredSlot ranks0319 4=true :=
  by decide +kernel

private theorem names_5_0319 : ledger0319.coveredSlot ranks0319 5=true :=
  by decide +kernel

private theorem names_6_0319 : ledger0319.coveredSlot ranks0319 6=true :=
  by decide +kernel

private theorem names_7_0319 : ledger0319.coveredSlot ranks0319 7=true :=
  by decide +kernel

private theorem checkedSlots0319 : ledger0319.slotChecks ranks0319=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0319.sortedSlot ranks0319 u && ledger0319.coveredSlot ranks0319 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0319,names_0_0319⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0319,names_1_0319⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0319,names_2_0319⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0319,names_3_0319⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0319,names_4_0319⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0319,names_5_0319⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0319,names_6_0319⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0319,names_7_0319⟩)

theorem covered0319 : ledger0319.Certificate :=
  ledger0319.certificate_fixed ranks0319 checkedSlots0319 (by decide +kernel)

private theorem ordered_0_0286 : ledger0286.sortedSlot ranks0286 0=true :=
  by decide +kernel

private theorem ordered_1_0286 : ledger0286.sortedSlot ranks0286 1=true :=
  by decide +kernel

private theorem ordered_2_0286 : ledger0286.sortedSlot ranks0286 2=true :=
  by decide +kernel

private theorem ordered_3_0286 : ledger0286.sortedSlot ranks0286 3=true :=
  by decide +kernel

private theorem ordered_4_0286 : ledger0286.sortedSlot ranks0286 4=true :=
  by decide +kernel

private theorem ordered_5_0286 : ledger0286.sortedSlot ranks0286 5=true :=
  by decide +kernel

private theorem ordered_6_0286 : ledger0286.sortedSlot ranks0286 6=true :=
  by decide +kernel

private theorem ordered_7_0286 : ledger0286.sortedSlot ranks0286 7=true :=
  by decide +kernel

private theorem names_0_0286 : ledger0286.coveredSlot ranks0286 0=true :=
  by decide +kernel

private theorem names_1_0286 : ledger0286.coveredSlot ranks0286 1=true :=
  by decide +kernel

private theorem names_2_0286 : ledger0286.coveredSlot ranks0286 2=true :=
  by decide +kernel

private theorem names_3_0286 : ledger0286.coveredSlot ranks0286 3=true :=
  by decide +kernel

private theorem names_4_0286 : ledger0286.coveredSlot ranks0286 4=true :=
  by decide +kernel

private theorem names_5_0286 : ledger0286.coveredSlot ranks0286 5=true :=
  by decide +kernel

private theorem names_6_0286 : ledger0286.coveredSlot ranks0286 6=true :=
  by decide +kernel

private theorem names_7_0286 : ledger0286.coveredSlot ranks0286 7=true :=
  by decide +kernel

private theorem checkedSlots0286 : ledger0286.slotChecks ranks0286=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0286.sortedSlot ranks0286 u && ledger0286.coveredSlot ranks0286 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0286,names_0_0286⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0286,names_1_0286⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0286,names_2_0286⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0286,names_3_0286⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0286,names_4_0286⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0286,names_5_0286⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0286,names_6_0286⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0286,names_7_0286⟩)

theorem covered0286 : ledger0286.Certificate :=
  ledger0286.certificate_fixed ranks0286 checkedSlots0286 (by decide +kernel)

end Levine.BookPair.PriceChecks
