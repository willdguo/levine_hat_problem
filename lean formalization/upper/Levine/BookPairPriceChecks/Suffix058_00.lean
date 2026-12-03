import Levine.BookPairPriceData.Part058
import Levine.BookPairPriceSlotChecks
import Levine.BookPairPriceRankData.Part058

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_3720 : ledger3720.sortedSlot ranks3720 0=true :=
  by decide +kernel

private theorem ordered_1_3720 : ledger3720.sortedSlot ranks3720 1=true :=
  by decide +kernel

private theorem ordered_2_3720 : ledger3720.sortedSlot ranks3720 2=true :=
  by decide +kernel

private theorem ordered_3_3720 : ledger3720.sortedSlot ranks3720 3=true :=
  by decide +kernel

private theorem ordered_4_3720 : ledger3720.sortedSlot ranks3720 4=true :=
  by decide +kernel

private theorem ordered_5_3720 : ledger3720.sortedSlot ranks3720 5=true :=
  by decide +kernel

private theorem ordered_6_3720 : ledger3720.sortedSlot ranks3720 6=true :=
  by decide +kernel

private theorem ordered_7_3720 : ledger3720.sortedSlot ranks3720 7=true :=
  by decide +kernel

private theorem names_0_3720 : ledger3720.coveredSlot ranks3720 0=true :=
  by decide +kernel

private theorem names_1_3720 : ledger3720.coveredSlot ranks3720 1=true :=
  by decide +kernel

private theorem names_2_3720 : ledger3720.coveredSlot ranks3720 2=true :=
  by decide +kernel

private theorem names_3_3720 : ledger3720.coveredSlot ranks3720 3=true :=
  by decide +kernel

private theorem names_4_3720 : ledger3720.coveredSlot ranks3720 4=true :=
  by decide +kernel

private theorem names_5_3720 : ledger3720.coveredSlot ranks3720 5=true :=
  by decide +kernel

private theorem names_6_3720 : ledger3720.coveredSlot ranks3720 6=true :=
  by decide +kernel

private theorem names_7_3720 : ledger3720.coveredSlot ranks3720 7=true :=
  by decide +kernel

private theorem checkedSlots3720 : ledger3720.slotChecks ranks3720=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger3720.sortedSlot ranks3720 u && ledger3720.coveredSlot ranks3720 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_3720,names_0_3720⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_3720,names_1_3720⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_3720,names_2_3720⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_3720,names_3_3720⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_3720,names_4_3720⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_3720,names_5_3720⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_3720,names_6_3720⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_3720,names_7_3720⟩)

theorem covered3720 : ledger3720.Certificate :=
  ledger3720.certificate_fixed ranks3720 checkedSlots3720 (by decide +kernel)

private theorem ordered_0_3337 : ledger3337.sortedSlot ranks3337 0=true :=
  by decide +kernel

private theorem ordered_1_3337 : ledger3337.sortedSlot ranks3337 1=true :=
  by decide +kernel

private theorem ordered_2_3337 : ledger3337.sortedSlot ranks3337 2=true :=
  by decide +kernel

private theorem ordered_3_3337 : ledger3337.sortedSlot ranks3337 3=true :=
  by decide +kernel

private theorem ordered_4_3337 : ledger3337.sortedSlot ranks3337 4=true :=
  by decide +kernel

private theorem ordered_5_3337 : ledger3337.sortedSlot ranks3337 5=true :=
  by decide +kernel

private theorem ordered_6_3337 : ledger3337.sortedSlot ranks3337 6=true :=
  by decide +kernel

private theorem ordered_7_3337 : ledger3337.sortedSlot ranks3337 7=true :=
  by decide +kernel

private theorem names_0_3337 : ledger3337.coveredSlot ranks3337 0=true :=
  by decide +kernel

private theorem names_1_3337 : ledger3337.coveredSlot ranks3337 1=true :=
  by decide +kernel

private theorem names_2_3337 : ledger3337.coveredSlot ranks3337 2=true :=
  by decide +kernel

private theorem names_3_3337 : ledger3337.coveredSlot ranks3337 3=true :=
  by decide +kernel

private theorem names_4_3337 : ledger3337.coveredSlot ranks3337 4=true :=
  by decide +kernel

private theorem names_5_3337 : ledger3337.coveredSlot ranks3337 5=true :=
  by decide +kernel

private theorem names_6_3337 : ledger3337.coveredSlot ranks3337 6=true :=
  by decide +kernel

private theorem names_7_3337 : ledger3337.coveredSlot ranks3337 7=true :=
  by decide +kernel

private theorem checkedSlots3337 : ledger3337.slotChecks ranks3337=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger3337.sortedSlot ranks3337 u && ledger3337.coveredSlot ranks3337 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_3337,names_0_3337⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_3337,names_1_3337⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_3337,names_2_3337⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_3337,names_3_3337⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_3337,names_4_3337⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_3337,names_5_3337⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_3337,names_6_3337⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_3337,names_7_3337⟩)

theorem covered3337 : ledger3337.Certificate :=
  ledger3337.certificate_fixed ranks3337 checkedSlots3337 (by decide +kernel)

private theorem ordered_0_3164 : ledger3164.sortedSlot ranks3164 0=true :=
  by decide +kernel

private theorem ordered_1_3164 : ledger3164.sortedSlot ranks3164 1=true :=
  by decide +kernel

private theorem ordered_2_3164 : ledger3164.sortedSlot ranks3164 2=true :=
  by decide +kernel

private theorem ordered_3_3164 : ledger3164.sortedSlot ranks3164 3=true :=
  by decide +kernel

private theorem ordered_4_3164 : ledger3164.sortedSlot ranks3164 4=true :=
  by decide +kernel

private theorem ordered_5_3164 : ledger3164.sortedSlot ranks3164 5=true :=
  by decide +kernel

private theorem ordered_6_3164 : ledger3164.sortedSlot ranks3164 6=true :=
  by decide +kernel

private theorem ordered_7_3164 : ledger3164.sortedSlot ranks3164 7=true :=
  by decide +kernel

private theorem names_0_3164 : ledger3164.coveredSlot ranks3164 0=true :=
  by decide +kernel

private theorem names_1_3164 : ledger3164.coveredSlot ranks3164 1=true :=
  by decide +kernel

private theorem names_2_3164 : ledger3164.coveredSlot ranks3164 2=true :=
  by decide +kernel

private theorem names_3_3164 : ledger3164.coveredSlot ranks3164 3=true :=
  by decide +kernel

private theorem names_4_3164 : ledger3164.coveredSlot ranks3164 4=true :=
  by decide +kernel

private theorem names_5_3164 : ledger3164.coveredSlot ranks3164 5=true :=
  by decide +kernel

private theorem names_6_3164 : ledger3164.coveredSlot ranks3164 6=true :=
  by decide +kernel

private theorem names_7_3164 : ledger3164.coveredSlot ranks3164 7=true :=
  by decide +kernel

private theorem checkedSlots3164 : ledger3164.slotChecks ranks3164=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger3164.sortedSlot ranks3164 u && ledger3164.coveredSlot ranks3164 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_3164,names_0_3164⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_3164,names_1_3164⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_3164,names_2_3164⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_3164,names_3_3164⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_3164,names_4_3164⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_3164,names_5_3164⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_3164,names_6_3164⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_3164,names_7_3164⟩)

theorem covered3164 : ledger3164.Certificate :=
  ledger3164.certificate_fixed ranks3164 checkedSlots3164 (by decide +kernel)

private theorem ordered_0_3210 : ledger3210.sortedSlot ranks3210 0=true :=
  by decide +kernel

private theorem ordered_1_3210 : ledger3210.sortedSlot ranks3210 1=true :=
  by decide +kernel

private theorem ordered_2_3210 : ledger3210.sortedSlot ranks3210 2=true :=
  by decide +kernel

private theorem ordered_3_3210 : ledger3210.sortedSlot ranks3210 3=true :=
  by decide +kernel

private theorem ordered_4_3210 : ledger3210.sortedSlot ranks3210 4=true :=
  by decide +kernel

private theorem ordered_5_3210 : ledger3210.sortedSlot ranks3210 5=true :=
  by decide +kernel

private theorem ordered_6_3210 : ledger3210.sortedSlot ranks3210 6=true :=
  by decide +kernel

private theorem ordered_7_3210 : ledger3210.sortedSlot ranks3210 7=true :=
  by decide +kernel

private theorem names_0_3210 : ledger3210.coveredSlot ranks3210 0=true :=
  by decide +kernel

private theorem names_1_3210 : ledger3210.coveredSlot ranks3210 1=true :=
  by decide +kernel

private theorem names_2_3210 : ledger3210.coveredSlot ranks3210 2=true :=
  by decide +kernel

private theorem names_3_3210 : ledger3210.coveredSlot ranks3210 3=true :=
  by decide +kernel

private theorem names_4_3210 : ledger3210.coveredSlot ranks3210 4=true :=
  by decide +kernel

private theorem names_5_3210 : ledger3210.coveredSlot ranks3210 5=true :=
  by decide +kernel

private theorem names_6_3210 : ledger3210.coveredSlot ranks3210 6=true :=
  by decide +kernel

private theorem names_7_3210 : ledger3210.coveredSlot ranks3210 7=true :=
  by decide +kernel

private theorem checkedSlots3210 : ledger3210.slotChecks ranks3210=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger3210.sortedSlot ranks3210 u && ledger3210.coveredSlot ranks3210 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_3210,names_0_3210⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_3210,names_1_3210⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_3210,names_2_3210⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_3210,names_3_3210⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_3210,names_4_3210⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_3210,names_5_3210⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_3210,names_6_3210⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_3210,names_7_3210⟩)

theorem covered3210 : ledger3210.Certificate :=
  ledger3210.certificate_fixed ranks3210 checkedSlots3210 (by decide +kernel)

private theorem ordered_0_3357 : ledger3357.sortedSlot ranks3357 0=true :=
  by decide +kernel

private theorem ordered_1_3357 : ledger3357.sortedSlot ranks3357 1=true :=
  by decide +kernel

private theorem ordered_2_3357 : ledger3357.sortedSlot ranks3357 2=true :=
  by decide +kernel

private theorem ordered_3_3357 : ledger3357.sortedSlot ranks3357 3=true :=
  by decide +kernel

private theorem ordered_4_3357 : ledger3357.sortedSlot ranks3357 4=true :=
  by decide +kernel

private theorem ordered_5_3357 : ledger3357.sortedSlot ranks3357 5=true :=
  by decide +kernel

private theorem ordered_6_3357 : ledger3357.sortedSlot ranks3357 6=true :=
  by decide +kernel

private theorem ordered_7_3357 : ledger3357.sortedSlot ranks3357 7=true :=
  by decide +kernel

private theorem names_0_3357 : ledger3357.coveredSlot ranks3357 0=true :=
  by decide +kernel

private theorem names_1_3357 : ledger3357.coveredSlot ranks3357 1=true :=
  by decide +kernel

private theorem names_2_3357 : ledger3357.coveredSlot ranks3357 2=true :=
  by decide +kernel

private theorem names_3_3357 : ledger3357.coveredSlot ranks3357 3=true :=
  by decide +kernel

private theorem names_4_3357 : ledger3357.coveredSlot ranks3357 4=true :=
  by decide +kernel

private theorem names_5_3357 : ledger3357.coveredSlot ranks3357 5=true :=
  by decide +kernel

private theorem names_6_3357 : ledger3357.coveredSlot ranks3357 6=true :=
  by decide +kernel

private theorem names_7_3357 : ledger3357.coveredSlot ranks3357 7=true :=
  by decide +kernel

private theorem checkedSlots3357 : ledger3357.slotChecks ranks3357=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger3357.sortedSlot ranks3357 u && ledger3357.coveredSlot ranks3357 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_3357,names_0_3357⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_3357,names_1_3357⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_3357,names_2_3357⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_3357,names_3_3357⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_3357,names_4_3357⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_3357,names_5_3357⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_3357,names_6_3357⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_3357,names_7_3357⟩)

theorem covered3357 : ledger3357.Certificate :=
  ledger3357.certificate_fixed ranks3357 checkedSlots3357 (by decide +kernel)

private theorem ordered_0_3067 : ledger3067.sortedSlot ranks3067 0=true :=
  by decide +kernel

private theorem ordered_1_3067 : ledger3067.sortedSlot ranks3067 1=true :=
  by decide +kernel

private theorem ordered_2_3067 : ledger3067.sortedSlot ranks3067 2=true :=
  by decide +kernel

private theorem ordered_3_3067 : ledger3067.sortedSlot ranks3067 3=true :=
  by decide +kernel

private theorem ordered_4_3067 : ledger3067.sortedSlot ranks3067 4=true :=
  by decide +kernel

private theorem ordered_5_3067 : ledger3067.sortedSlot ranks3067 5=true :=
  by decide +kernel

private theorem ordered_6_3067 : ledger3067.sortedSlot ranks3067 6=true :=
  by decide +kernel

private theorem ordered_7_3067 : ledger3067.sortedSlot ranks3067 7=true :=
  by decide +kernel

private theorem names_0_3067 : ledger3067.coveredSlot ranks3067 0=true :=
  by decide +kernel

private theorem names_1_3067 : ledger3067.coveredSlot ranks3067 1=true :=
  by decide +kernel

private theorem names_2_3067 : ledger3067.coveredSlot ranks3067 2=true :=
  by decide +kernel

private theorem names_3_3067 : ledger3067.coveredSlot ranks3067 3=true :=
  by decide +kernel

private theorem names_4_3067 : ledger3067.coveredSlot ranks3067 4=true :=
  by decide +kernel

private theorem names_5_3067 : ledger3067.coveredSlot ranks3067 5=true :=
  by decide +kernel

private theorem names_6_3067 : ledger3067.coveredSlot ranks3067 6=true :=
  by decide +kernel

private theorem names_7_3067 : ledger3067.coveredSlot ranks3067 7=true :=
  by decide +kernel

private theorem checkedSlots3067 : ledger3067.slotChecks ranks3067=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger3067.sortedSlot ranks3067 u && ledger3067.coveredSlot ranks3067 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_3067,names_0_3067⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_3067,names_1_3067⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_3067,names_2_3067⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_3067,names_3_3067⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_3067,names_4_3067⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_3067,names_5_3067⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_3067,names_6_3067⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_3067,names_7_3067⟩)

theorem covered3067 : ledger3067.Certificate :=
  ledger3067.certificate_fixed ranks3067 checkedSlots3067 (by decide +kernel)

private theorem ordered_0_3364 : ledger3364.sortedSlot ranks3364 0=true :=
  by decide +kernel

private theorem ordered_1_3364 : ledger3364.sortedSlot ranks3364 1=true :=
  by decide +kernel

private theorem ordered_2_3364 : ledger3364.sortedSlot ranks3364 2=true :=
  by decide +kernel

private theorem ordered_3_3364 : ledger3364.sortedSlot ranks3364 3=true :=
  by decide +kernel

private theorem ordered_4_3364 : ledger3364.sortedSlot ranks3364 4=true :=
  by decide +kernel

private theorem ordered_5_3364 : ledger3364.sortedSlot ranks3364 5=true :=
  by decide +kernel

private theorem ordered_6_3364 : ledger3364.sortedSlot ranks3364 6=true :=
  by decide +kernel

private theorem ordered_7_3364 : ledger3364.sortedSlot ranks3364 7=true :=
  by decide +kernel

private theorem names_0_3364 : ledger3364.coveredSlot ranks3364 0=true :=
  by decide +kernel

private theorem names_1_3364 : ledger3364.coveredSlot ranks3364 1=true :=
  by decide +kernel

private theorem names_2_3364 : ledger3364.coveredSlot ranks3364 2=true :=
  by decide +kernel

private theorem names_3_3364 : ledger3364.coveredSlot ranks3364 3=true :=
  by decide +kernel

private theorem names_4_3364 : ledger3364.coveredSlot ranks3364 4=true :=
  by decide +kernel

private theorem names_5_3364 : ledger3364.coveredSlot ranks3364 5=true :=
  by decide +kernel

private theorem names_6_3364 : ledger3364.coveredSlot ranks3364 6=true :=
  by decide +kernel

private theorem names_7_3364 : ledger3364.coveredSlot ranks3364 7=true :=
  by decide +kernel

private theorem checkedSlots3364 : ledger3364.slotChecks ranks3364=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger3364.sortedSlot ranks3364 u && ledger3364.coveredSlot ranks3364 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_3364,names_0_3364⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_3364,names_1_3364⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_3364,names_2_3364⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_3364,names_3_3364⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_3364,names_4_3364⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_3364,names_5_3364⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_3364,names_6_3364⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_3364,names_7_3364⟩)

theorem covered3364 : ledger3364.Certificate :=
  ledger3364.certificate_fixed ranks3364 checkedSlots3364 (by decide +kernel)

private theorem ordered_0_3371 : ledger3371.sortedSlot ranks3371 0=true :=
  by decide +kernel

private theorem ordered_1_3371 : ledger3371.sortedSlot ranks3371 1=true :=
  by decide +kernel

private theorem ordered_2_3371 : ledger3371.sortedSlot ranks3371 2=true :=
  by decide +kernel

private theorem ordered_3_3371 : ledger3371.sortedSlot ranks3371 3=true :=
  by decide +kernel

private theorem ordered_4_3371 : ledger3371.sortedSlot ranks3371 4=true :=
  by decide +kernel

private theorem ordered_5_3371 : ledger3371.sortedSlot ranks3371 5=true :=
  by decide +kernel

private theorem ordered_6_3371 : ledger3371.sortedSlot ranks3371 6=true :=
  by decide +kernel

private theorem ordered_7_3371 : ledger3371.sortedSlot ranks3371 7=true :=
  by decide +kernel

private theorem names_0_3371 : ledger3371.coveredSlot ranks3371 0=true :=
  by decide +kernel

private theorem names_1_3371 : ledger3371.coveredSlot ranks3371 1=true :=
  by decide +kernel

private theorem names_2_3371 : ledger3371.coveredSlot ranks3371 2=true :=
  by decide +kernel

private theorem names_3_3371 : ledger3371.coveredSlot ranks3371 3=true :=
  by decide +kernel

private theorem names_4_3371 : ledger3371.coveredSlot ranks3371 4=true :=
  by decide +kernel

private theorem names_5_3371 : ledger3371.coveredSlot ranks3371 5=true :=
  by decide +kernel

private theorem names_6_3371 : ledger3371.coveredSlot ranks3371 6=true :=
  by decide +kernel

private theorem names_7_3371 : ledger3371.coveredSlot ranks3371 7=true :=
  by decide +kernel

private theorem checkedSlots3371 : ledger3371.slotChecks ranks3371=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger3371.sortedSlot ranks3371 u && ledger3371.coveredSlot ranks3371 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_3371,names_0_3371⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_3371,names_1_3371⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_3371,names_2_3371⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_3371,names_3_3371⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_3371,names_4_3371⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_3371,names_5_3371⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_3371,names_6_3371⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_3371,names_7_3371⟩)

theorem covered3371 : ledger3371.Certificate :=
  ledger3371.certificate_fixed ranks3371 checkedSlots3371 (by decide +kernel)

end Levine.BookPair.PriceChecks
