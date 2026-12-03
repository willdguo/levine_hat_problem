import Levine.BookPairPriceData.Part061
import Levine.BookPairPriceSlotChecks
import Levine.BookPairPriceRankData.Part061

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_6171 : ledger6171.sortedSlot ranks6171 0=true :=
  by decide +kernel

private theorem ordered_1_6171 : ledger6171.sortedSlot ranks6171 1=true :=
  by decide +kernel

private theorem ordered_2_6171 : ledger6171.sortedSlot ranks6171 2=true :=
  by decide +kernel

private theorem ordered_3_6171 : ledger6171.sortedSlot ranks6171 3=true :=
  by decide +kernel

private theorem ordered_4_6171 : ledger6171.sortedSlot ranks6171 4=true :=
  by decide +kernel

private theorem ordered_5_6171 : ledger6171.sortedSlot ranks6171 5=true :=
  by decide +kernel

private theorem ordered_6_6171 : ledger6171.sortedSlot ranks6171 6=true :=
  by decide +kernel

private theorem ordered_7_6171 : ledger6171.sortedSlot ranks6171 7=true :=
  by decide +kernel

private theorem names_0_6171 : ledger6171.coveredSlot ranks6171 0=true :=
  by decide +kernel

private theorem names_1_6171 : ledger6171.coveredSlot ranks6171 1=true :=
  by decide +kernel

private theorem names_2_6171 : ledger6171.coveredSlot ranks6171 2=true :=
  by decide +kernel

private theorem names_3_6171 : ledger6171.coveredSlot ranks6171 3=true :=
  by decide +kernel

private theorem names_4_6171 : ledger6171.coveredSlot ranks6171 4=true :=
  by decide +kernel

private theorem names_5_6171 : ledger6171.coveredSlot ranks6171 5=true :=
  by decide +kernel

private theorem names_6_6171 : ledger6171.coveredSlot ranks6171 6=true :=
  by decide +kernel

private theorem names_7_6171 : ledger6171.coveredSlot ranks6171 7=true :=
  by decide +kernel

private theorem checkedSlots6171 : ledger6171.slotChecks ranks6171=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger6171.sortedSlot ranks6171 u && ledger6171.coveredSlot ranks6171 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_6171,names_0_6171⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_6171,names_1_6171⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_6171,names_2_6171⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_6171,names_3_6171⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_6171,names_4_6171⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_6171,names_5_6171⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_6171,names_6_6171⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_6171,names_7_6171⟩)

theorem covered6171 : ledger6171.Certificate :=
  ledger6171.certificate_fixed ranks6171 checkedSlots6171 (by decide +kernel)

private theorem ordered_0_6178 : ledger6178.sortedSlot ranks6178 0=true :=
  by decide +kernel

private theorem ordered_1_6178 : ledger6178.sortedSlot ranks6178 1=true :=
  by decide +kernel

private theorem ordered_2_6178 : ledger6178.sortedSlot ranks6178 2=true :=
  by decide +kernel

private theorem ordered_3_6178 : ledger6178.sortedSlot ranks6178 3=true :=
  by decide +kernel

private theorem ordered_4_6178 : ledger6178.sortedSlot ranks6178 4=true :=
  by decide +kernel

private theorem ordered_5_6178 : ledger6178.sortedSlot ranks6178 5=true :=
  by decide +kernel

private theorem ordered_6_6178 : ledger6178.sortedSlot ranks6178 6=true :=
  by decide +kernel

private theorem ordered_7_6178 : ledger6178.sortedSlot ranks6178 7=true :=
  by decide +kernel

private theorem names_0_6178 : ledger6178.coveredSlot ranks6178 0=true :=
  by decide +kernel

private theorem names_1_6178 : ledger6178.coveredSlot ranks6178 1=true :=
  by decide +kernel

private theorem names_2_6178 : ledger6178.coveredSlot ranks6178 2=true :=
  by decide +kernel

private theorem names_3_6178 : ledger6178.coveredSlot ranks6178 3=true :=
  by decide +kernel

private theorem names_4_6178 : ledger6178.coveredSlot ranks6178 4=true :=
  by decide +kernel

private theorem names_5_6178 : ledger6178.coveredSlot ranks6178 5=true :=
  by decide +kernel

private theorem names_6_6178 : ledger6178.coveredSlot ranks6178 6=true :=
  by decide +kernel

private theorem names_7_6178 : ledger6178.coveredSlot ranks6178 7=true :=
  by decide +kernel

private theorem checkedSlots6178 : ledger6178.slotChecks ranks6178=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger6178.sortedSlot ranks6178 u && ledger6178.coveredSlot ranks6178 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_6178,names_0_6178⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_6178,names_1_6178⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_6178,names_2_6178⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_6178,names_3_6178⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_6178,names_4_6178⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_6178,names_5_6178⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_6178,names_6_6178⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_6178,names_7_6178⟩)

theorem covered6178 : ledger6178.Certificate :=
  ledger6178.certificate_fixed ranks6178 checkedSlots6178 (by decide +kernel)

private theorem ordered_0_5950 : ledger5950.sortedSlot ranks5950 0=true :=
  by decide +kernel

private theorem ordered_1_5950 : ledger5950.sortedSlot ranks5950 1=true :=
  by decide +kernel

private theorem ordered_2_5950 : ledger5950.sortedSlot ranks5950 2=true :=
  by decide +kernel

private theorem ordered_3_5950 : ledger5950.sortedSlot ranks5950 3=true :=
  by decide +kernel

private theorem ordered_4_5950 : ledger5950.sortedSlot ranks5950 4=true :=
  by decide +kernel

private theorem ordered_5_5950 : ledger5950.sortedSlot ranks5950 5=true :=
  by decide +kernel

private theorem ordered_6_5950 : ledger5950.sortedSlot ranks5950 6=true :=
  by decide +kernel

private theorem ordered_7_5950 : ledger5950.sortedSlot ranks5950 7=true :=
  by decide +kernel

private theorem names_0_5950 : ledger5950.coveredSlot ranks5950 0=true :=
  by decide +kernel

private theorem names_1_5950 : ledger5950.coveredSlot ranks5950 1=true :=
  by decide +kernel

private theorem names_2_5950 : ledger5950.coveredSlot ranks5950 2=true :=
  by decide +kernel

private theorem names_3_5950 : ledger5950.coveredSlot ranks5950 3=true :=
  by decide +kernel

private theorem names_4_5950 : ledger5950.coveredSlot ranks5950 4=true :=
  by decide +kernel

private theorem names_5_5950 : ledger5950.coveredSlot ranks5950 5=true :=
  by decide +kernel

private theorem names_6_5950 : ledger5950.coveredSlot ranks5950 6=true :=
  by decide +kernel

private theorem names_7_5950 : ledger5950.coveredSlot ranks5950 7=true :=
  by decide +kernel

private theorem checkedSlots5950 : ledger5950.slotChecks ranks5950=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger5950.sortedSlot ranks5950 u && ledger5950.coveredSlot ranks5950 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_5950,names_0_5950⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_5950,names_1_5950⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_5950,names_2_5950⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_5950,names_3_5950⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_5950,names_4_5950⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_5950,names_5_5950⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_5950,names_6_5950⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_5950,names_7_5950⟩)

theorem covered5950 : ledger5950.Certificate :=
  ledger5950.certificate_fixed ranks5950 checkedSlots5950 (by decide +kernel)

private theorem ordered_0_5852 : ledger5852.sortedSlot ranks5852 0=true :=
  by decide +kernel

private theorem ordered_1_5852 : ledger5852.sortedSlot ranks5852 1=true :=
  by decide +kernel

private theorem ordered_2_5852 : ledger5852.sortedSlot ranks5852 2=true :=
  by decide +kernel

private theorem ordered_3_5852 : ledger5852.sortedSlot ranks5852 3=true :=
  by decide +kernel

private theorem ordered_4_5852 : ledger5852.sortedSlot ranks5852 4=true :=
  by decide +kernel

private theorem ordered_5_5852 : ledger5852.sortedSlot ranks5852 5=true :=
  by decide +kernel

private theorem ordered_6_5852 : ledger5852.sortedSlot ranks5852 6=true :=
  by decide +kernel

private theorem ordered_7_5852 : ledger5852.sortedSlot ranks5852 7=true :=
  by decide +kernel

private theorem names_0_5852 : ledger5852.coveredSlot ranks5852 0=true :=
  by decide +kernel

private theorem names_1_5852 : ledger5852.coveredSlot ranks5852 1=true :=
  by decide +kernel

private theorem names_2_5852 : ledger5852.coveredSlot ranks5852 2=true :=
  by decide +kernel

private theorem names_3_5852 : ledger5852.coveredSlot ranks5852 3=true :=
  by decide +kernel

private theorem names_4_5852 : ledger5852.coveredSlot ranks5852 4=true :=
  by decide +kernel

private theorem names_5_5852 : ledger5852.coveredSlot ranks5852 5=true :=
  by decide +kernel

private theorem names_6_5852 : ledger5852.coveredSlot ranks5852 6=true :=
  by decide +kernel

private theorem names_7_5852 : ledger5852.coveredSlot ranks5852 7=true :=
  by decide +kernel

private theorem checkedSlots5852 : ledger5852.slotChecks ranks5852=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger5852.sortedSlot ranks5852 u && ledger5852.coveredSlot ranks5852 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_5852,names_0_5852⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_5852,names_1_5852⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_5852,names_2_5852⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_5852,names_3_5852⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_5852,names_4_5852⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_5852,names_5_5852⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_5852,names_6_5852⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_5852,names_7_5852⟩)

theorem covered5852 : ledger5852.Certificate :=
  ledger5852.certificate_fixed ranks5852 checkedSlots5852 (by decide +kernel)

private theorem ordered_0_5975 : ledger5975.sortedSlot ranks5975 0=true :=
  by decide +kernel

private theorem ordered_1_5975 : ledger5975.sortedSlot ranks5975 1=true :=
  by decide +kernel

private theorem ordered_2_5975 : ledger5975.sortedSlot ranks5975 2=true :=
  by decide +kernel

private theorem ordered_3_5975 : ledger5975.sortedSlot ranks5975 3=true :=
  by decide +kernel

private theorem ordered_4_5975 : ledger5975.sortedSlot ranks5975 4=true :=
  by decide +kernel

private theorem ordered_5_5975 : ledger5975.sortedSlot ranks5975 5=true :=
  by decide +kernel

private theorem ordered_6_5975 : ledger5975.sortedSlot ranks5975 6=true :=
  by decide +kernel

private theorem ordered_7_5975 : ledger5975.sortedSlot ranks5975 7=true :=
  by decide +kernel

private theorem names_0_5975 : ledger5975.coveredSlot ranks5975 0=true :=
  by decide +kernel

private theorem names_1_5975 : ledger5975.coveredSlot ranks5975 1=true :=
  by decide +kernel

private theorem names_2_5975 : ledger5975.coveredSlot ranks5975 2=true :=
  by decide +kernel

private theorem names_3_5975 : ledger5975.coveredSlot ranks5975 3=true :=
  by decide +kernel

private theorem names_4_5975 : ledger5975.coveredSlot ranks5975 4=true :=
  by decide +kernel

private theorem names_5_5975 : ledger5975.coveredSlot ranks5975 5=true :=
  by decide +kernel

private theorem names_6_5975 : ledger5975.coveredSlot ranks5975 6=true :=
  by decide +kernel

private theorem names_7_5975 : ledger5975.coveredSlot ranks5975 7=true :=
  by decide +kernel

private theorem checkedSlots5975 : ledger5975.slotChecks ranks5975=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger5975.sortedSlot ranks5975 u && ledger5975.coveredSlot ranks5975 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_5975,names_0_5975⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_5975,names_1_5975⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_5975,names_2_5975⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_5975,names_3_5975⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_5975,names_4_5975⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_5975,names_5_5975⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_5975,names_6_5975⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_5975,names_7_5975⟩)

theorem covered5975 : ledger5975.Certificate :=
  ledger5975.certificate_fixed ranks5975 checkedSlots5975 (by decide +kernel)

private theorem ordered_0_6183 : ledger6183.sortedSlot ranks6183 0=true :=
  by decide +kernel

private theorem ordered_1_6183 : ledger6183.sortedSlot ranks6183 1=true :=
  by decide +kernel

private theorem ordered_2_6183 : ledger6183.sortedSlot ranks6183 2=true :=
  by decide +kernel

private theorem ordered_3_6183 : ledger6183.sortedSlot ranks6183 3=true :=
  by decide +kernel

private theorem ordered_4_6183 : ledger6183.sortedSlot ranks6183 4=true :=
  by decide +kernel

private theorem ordered_5_6183 : ledger6183.sortedSlot ranks6183 5=true :=
  by decide +kernel

private theorem ordered_6_6183 : ledger6183.sortedSlot ranks6183 6=true :=
  by decide +kernel

private theorem ordered_7_6183 : ledger6183.sortedSlot ranks6183 7=true :=
  by decide +kernel

private theorem names_0_6183 : ledger6183.coveredSlot ranks6183 0=true :=
  by decide +kernel

private theorem names_1_6183 : ledger6183.coveredSlot ranks6183 1=true :=
  by decide +kernel

private theorem names_2_6183 : ledger6183.coveredSlot ranks6183 2=true :=
  by decide +kernel

private theorem names_3_6183 : ledger6183.coveredSlot ranks6183 3=true :=
  by decide +kernel

private theorem names_4_6183 : ledger6183.coveredSlot ranks6183 4=true :=
  by decide +kernel

private theorem names_5_6183 : ledger6183.coveredSlot ranks6183 5=true :=
  by decide +kernel

private theorem names_6_6183 : ledger6183.coveredSlot ranks6183 6=true :=
  by decide +kernel

private theorem names_7_6183 : ledger6183.coveredSlot ranks6183 7=true :=
  by decide +kernel

private theorem checkedSlots6183 : ledger6183.slotChecks ranks6183=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger6183.sortedSlot ranks6183 u && ledger6183.coveredSlot ranks6183 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_6183,names_0_6183⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_6183,names_1_6183⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_6183,names_2_6183⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_6183,names_3_6183⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_6183,names_4_6183⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_6183,names_5_6183⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_6183,names_6_6183⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_6183,names_7_6183⟩)

theorem covered6183 : ledger6183.Certificate :=
  ledger6183.certificate_fixed ranks6183 checkedSlots6183 (by decide +kernel)

private theorem ordered_0_5836 : ledger5836.sortedSlot ranks5836 0=true :=
  by decide +kernel

private theorem ordered_1_5836 : ledger5836.sortedSlot ranks5836 1=true :=
  by decide +kernel

private theorem ordered_2_5836 : ledger5836.sortedSlot ranks5836 2=true :=
  by decide +kernel

private theorem ordered_3_5836 : ledger5836.sortedSlot ranks5836 3=true :=
  by decide +kernel

private theorem ordered_4_5836 : ledger5836.sortedSlot ranks5836 4=true :=
  by decide +kernel

private theorem ordered_5_5836 : ledger5836.sortedSlot ranks5836 5=true :=
  by decide +kernel

private theorem ordered_6_5836 : ledger5836.sortedSlot ranks5836 6=true :=
  by decide +kernel

private theorem ordered_7_5836 : ledger5836.sortedSlot ranks5836 7=true :=
  by decide +kernel

private theorem names_0_5836 : ledger5836.coveredSlot ranks5836 0=true :=
  by decide +kernel

private theorem names_1_5836 : ledger5836.coveredSlot ranks5836 1=true :=
  by decide +kernel

private theorem names_2_5836 : ledger5836.coveredSlot ranks5836 2=true :=
  by decide +kernel

private theorem names_3_5836 : ledger5836.coveredSlot ranks5836 3=true :=
  by decide +kernel

private theorem names_4_5836 : ledger5836.coveredSlot ranks5836 4=true :=
  by decide +kernel

private theorem names_5_5836 : ledger5836.coveredSlot ranks5836 5=true :=
  by decide +kernel

private theorem names_6_5836 : ledger5836.coveredSlot ranks5836 6=true :=
  by decide +kernel

private theorem names_7_5836 : ledger5836.coveredSlot ranks5836 7=true :=
  by decide +kernel

private theorem checkedSlots5836 : ledger5836.slotChecks ranks5836=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger5836.sortedSlot ranks5836 u && ledger5836.coveredSlot ranks5836 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_5836,names_0_5836⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_5836,names_1_5836⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_5836,names_2_5836⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_5836,names_3_5836⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_5836,names_4_5836⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_5836,names_5_5836⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_5836,names_6_5836⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_5836,names_7_5836⟩)

theorem covered5836 : ledger5836.Certificate :=
  ledger5836.certificate_fixed ranks5836 checkedSlots5836 (by decide +kernel)

private theorem ordered_0_5904 : ledger5904.sortedSlot ranks5904 0=true :=
  by decide +kernel

private theorem ordered_1_5904 : ledger5904.sortedSlot ranks5904 1=true :=
  by decide +kernel

private theorem ordered_2_5904 : ledger5904.sortedSlot ranks5904 2=true :=
  by decide +kernel

private theorem ordered_3_5904 : ledger5904.sortedSlot ranks5904 3=true :=
  by decide +kernel

private theorem ordered_4_5904 : ledger5904.sortedSlot ranks5904 4=true :=
  by decide +kernel

private theorem ordered_5_5904 : ledger5904.sortedSlot ranks5904 5=true :=
  by decide +kernel

private theorem ordered_6_5904 : ledger5904.sortedSlot ranks5904 6=true :=
  by decide +kernel

private theorem ordered_7_5904 : ledger5904.sortedSlot ranks5904 7=true :=
  by decide +kernel

private theorem names_0_5904 : ledger5904.coveredSlot ranks5904 0=true :=
  by decide +kernel

private theorem names_1_5904 : ledger5904.coveredSlot ranks5904 1=true :=
  by decide +kernel

private theorem names_2_5904 : ledger5904.coveredSlot ranks5904 2=true :=
  by decide +kernel

private theorem names_3_5904 : ledger5904.coveredSlot ranks5904 3=true :=
  by decide +kernel

private theorem names_4_5904 : ledger5904.coveredSlot ranks5904 4=true :=
  by decide +kernel

private theorem names_5_5904 : ledger5904.coveredSlot ranks5904 5=true :=
  by decide +kernel

private theorem names_6_5904 : ledger5904.coveredSlot ranks5904 6=true :=
  by decide +kernel

private theorem names_7_5904 : ledger5904.coveredSlot ranks5904 7=true :=
  by decide +kernel

private theorem checkedSlots5904 : ledger5904.slotChecks ranks5904=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger5904.sortedSlot ranks5904 u && ledger5904.coveredSlot ranks5904 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_5904,names_0_5904⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_5904,names_1_5904⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_5904,names_2_5904⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_5904,names_3_5904⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_5904,names_4_5904⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_5904,names_5_5904⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_5904,names_6_5904⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_5904,names_7_5904⟩)

theorem covered5904 : ledger5904.Certificate :=
  ledger5904.certificate_fixed ranks5904 checkedSlots5904 (by decide +kernel)

private theorem ordered_0_6019 : ledger6019.sortedSlot ranks6019 0=true :=
  by decide +kernel

private theorem ordered_1_6019 : ledger6019.sortedSlot ranks6019 1=true :=
  by decide +kernel

private theorem ordered_2_6019 : ledger6019.sortedSlot ranks6019 2=true :=
  by decide +kernel

private theorem ordered_3_6019 : ledger6019.sortedSlot ranks6019 3=true :=
  by decide +kernel

private theorem ordered_4_6019 : ledger6019.sortedSlot ranks6019 4=true :=
  by decide +kernel

private theorem ordered_5_6019 : ledger6019.sortedSlot ranks6019 5=true :=
  by decide +kernel

private theorem ordered_6_6019 : ledger6019.sortedSlot ranks6019 6=true :=
  by decide +kernel

private theorem ordered_7_6019 : ledger6019.sortedSlot ranks6019 7=true :=
  by decide +kernel

private theorem names_0_6019 : ledger6019.coveredSlot ranks6019 0=true :=
  by decide +kernel

private theorem names_1_6019 : ledger6019.coveredSlot ranks6019 1=true :=
  by decide +kernel

private theorem names_2_6019 : ledger6019.coveredSlot ranks6019 2=true :=
  by decide +kernel

private theorem names_3_6019 : ledger6019.coveredSlot ranks6019 3=true :=
  by decide +kernel

private theorem names_4_6019 : ledger6019.coveredSlot ranks6019 4=true :=
  by decide +kernel

private theorem names_5_6019 : ledger6019.coveredSlot ranks6019 5=true :=
  by decide +kernel

private theorem names_6_6019 : ledger6019.coveredSlot ranks6019 6=true :=
  by decide +kernel

private theorem names_7_6019 : ledger6019.coveredSlot ranks6019 7=true :=
  by decide +kernel

private theorem checkedSlots6019 : ledger6019.slotChecks ranks6019=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger6019.sortedSlot ranks6019 u && ledger6019.coveredSlot ranks6019 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_6019,names_0_6019⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_6019,names_1_6019⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_6019,names_2_6019⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_6019,names_3_6019⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_6019,names_4_6019⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_6019,names_5_6019⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_6019,names_6_6019⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_6019,names_7_6019⟩)

theorem covered6019 : ledger6019.Certificate :=
  ledger6019.certificate_fixed ranks6019 checkedSlots6019 (by decide +kernel)

end Levine.BookPair.PriceChecks
