import Levine.BookPairPriceData.Part053
import Levine.BookPairPriceData.Part058
import Levine.BookPairPriceRankData.Part053
import Levine.BookPairPriceRankData.Part058
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1788 : ledger1788.sortedSlot ranks1788 0=true :=
  by decide +kernel

private theorem ordered_1_1788 : ledger1788.sortedSlot ranks1788 1=true :=
  by decide +kernel

private theorem ordered_2_1788 : ledger1788.sortedSlot ranks1788 2=true :=
  by decide +kernel

private theorem ordered_3_1788 : ledger1788.sortedSlot ranks1788 3=true :=
  by decide +kernel

private theorem ordered_4_1788 : ledger1788.sortedSlot ranks1788 4=true :=
  by decide +kernel

private theorem ordered_5_1788 : ledger1788.sortedSlot ranks1788 5=true :=
  by decide +kernel

private theorem ordered_6_1788 : ledger1788.sortedSlot ranks1788 6=true :=
  by decide +kernel

private theorem ordered_7_1788 : ledger1788.sortedSlot ranks1788 7=true :=
  by decide +kernel

private theorem names_0_1788 : ledger1788.coveredSlot ranks1788 0=true :=
  by decide +kernel

private theorem names_1_1788 : ledger1788.coveredSlot ranks1788 1=true :=
  by decide +kernel

private theorem names_2_1788 : ledger1788.coveredSlot ranks1788 2=true :=
  by decide +kernel

private theorem names_3_1788 : ledger1788.coveredSlot ranks1788 3=true :=
  by decide +kernel

private theorem names_4_1788 : ledger1788.coveredSlot ranks1788 4=true :=
  by decide +kernel

private theorem names_5_1788 : ledger1788.coveredSlot ranks1788 5=true :=
  by decide +kernel

private theorem names_6_1788 : ledger1788.coveredSlot ranks1788 6=true :=
  by decide +kernel

private theorem names_7_1788 : ledger1788.coveredSlot ranks1788 7=true :=
  by decide +kernel

private theorem checkedSlots1788 : ledger1788.slotChecks ranks1788=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1788.sortedSlot ranks1788 u && ledger1788.coveredSlot ranks1788 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1788,names_0_1788⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1788,names_1_1788⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1788,names_2_1788⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1788,names_3_1788⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1788,names_4_1788⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1788,names_5_1788⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1788,names_6_1788⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1788,names_7_1788⟩)

private theorem pairs0_1788 : (List.finRange 8).all (ledger1788.rawTestPair ranks1788 0)=true :=
  by decide +kernel

private theorem pairs1_1788 : (List.finRange 8).all (ledger1788.rawTestPair ranks1788 1)=true :=
  by decide +kernel

private theorem pairs2_1788 : (List.finRange 8).all (ledger1788.rawTestPair ranks1788 2)=true :=
  by decide +kernel

private theorem pairs3_1788 : (List.finRange 8).all (ledger1788.rawTestPair ranks1788 3)=true :=
  by decide +kernel

private theorem pairs4_1788 : (List.finRange 8).all (ledger1788.rawTestPair ranks1788 4)=true :=
  by decide +kernel

private theorem pairs5_1788 : (List.finRange 8).all (ledger1788.rawTestPair ranks1788 5)=true :=
  by decide +kernel

private theorem pairs6_1788 : (List.finRange 8).all (ledger1788.rawTestPair ranks1788 6)=true :=
  by decide +kernel

private theorem pairs7_1788 : (List.finRange 8).all (ledger1788.rawTestPair ranks1788 7)=true :=
  by decide +kernel

private theorem tail_0_1788 : ledger1788.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1788 : ledger1788.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1788 : ledger1788.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1788 : ledger1788.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1788 : ledger1788.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1788 : ledger1788.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1788 : ledger1788.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1788 : ledger1788.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1788 : ledger1788.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1788 : ledger1788.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1788 : ledger1788.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1788 : ledger1788.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1788 : ledger1788.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1788 : ledger1788.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1788 : ledger1788.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1788 : ledger1788.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1788 : ledger1788.searchHeader ranks1788=true :=
  ledger1788.header_of_parts ranks1788 checkedSlots1788
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1788.rawTestPair ranks1788 u)) pairs0_1788 pairs1_1788 pairs2_1788 pairs3_1788 pairs4_1788 pairs5_1788 pairs6_1788 pairs7_1788)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1788.tailWindow) tail_0_1788 tail_1_1788 tail_2_1788 tail_3_1788 tail_4_1788 tail_5_1788 tail_6_1788 tail_7_1788 tail_8_1788 tail_9_1788 tail_10_1788 tail_11_1788 tail_12_1788 tail_13_1788 tail_14_1788 tail_15_1788)

theorem covered1788 : ledger1788.Certificate :=
  ledger1788.certificate_search ranks1788 checkedHeader1788 (by decide +kernel)

private theorem ordered_0_2038 : ledger2038.sortedSlot ranks2038 0=true :=
  by decide +kernel

private theorem ordered_1_2038 : ledger2038.sortedSlot ranks2038 1=true :=
  by decide +kernel

private theorem ordered_2_2038 : ledger2038.sortedSlot ranks2038 2=true :=
  by decide +kernel

private theorem ordered_3_2038 : ledger2038.sortedSlot ranks2038 3=true :=
  by decide +kernel

private theorem ordered_4_2038 : ledger2038.sortedSlot ranks2038 4=true :=
  by decide +kernel

private theorem ordered_5_2038 : ledger2038.sortedSlot ranks2038 5=true :=
  by decide +kernel

private theorem ordered_6_2038 : ledger2038.sortedSlot ranks2038 6=true :=
  by decide +kernel

private theorem ordered_7_2038 : ledger2038.sortedSlot ranks2038 7=true :=
  by decide +kernel

private theorem names_0_2038 : ledger2038.coveredSlot ranks2038 0=true :=
  by decide +kernel

private theorem names_1_2038 : ledger2038.coveredSlot ranks2038 1=true :=
  by decide +kernel

private theorem names_2_2038 : ledger2038.coveredSlot ranks2038 2=true :=
  by decide +kernel

private theorem names_3_2038 : ledger2038.coveredSlot ranks2038 3=true :=
  by decide +kernel

private theorem names_4_2038 : ledger2038.coveredSlot ranks2038 4=true :=
  by decide +kernel

private theorem names_5_2038 : ledger2038.coveredSlot ranks2038 5=true :=
  by decide +kernel

private theorem names_6_2038 : ledger2038.coveredSlot ranks2038 6=true :=
  by decide +kernel

private theorem names_7_2038 : ledger2038.coveredSlot ranks2038 7=true :=
  by decide +kernel

private theorem checkedSlots2038 : ledger2038.slotChecks ranks2038=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2038.sortedSlot ranks2038 u && ledger2038.coveredSlot ranks2038 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2038,names_0_2038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2038,names_1_2038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2038,names_2_2038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2038,names_3_2038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2038,names_4_2038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2038,names_5_2038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2038,names_6_2038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2038,names_7_2038⟩)

private theorem pair0_1_2038 : ledger2038.rawTestPair ranks2038 0 1=true :=
  by decide +kernel

private theorem pair0_2_2038 : ledger2038.rawTestPair ranks2038 0 2=true :=
  by decide +kernel

private theorem pair0_4_2038 : ledger2038.rawTestPair ranks2038 0 4=true :=
  by decide +kernel

private theorem pair0_5_2038 : ledger2038.rawTestPair ranks2038 0 5=true :=
  by decide +kernel

private theorem pair0_6_2038 : ledger2038.rawTestPair ranks2038 0 6=true :=
  by decide +kernel

private theorem pair0_7_2038 : ledger2038.rawTestPair ranks2038 0 7=true :=
  by decide +kernel

private theorem pairs0_2038 : (List.finRange 8).all (ledger2038.rawTestPair ranks2038 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger2038.rawTestPair ranks2038 0)
    (by decide +kernel) pair0_1_2038 pair0_2_2038 (by decide +kernel) pair0_4_2038 pair0_5_2038 pair0_6_2038 pair0_7_2038

private theorem pairs1_2038 : (List.finRange 8).all (ledger2038.rawTestPair ranks2038 1)=true :=
  by decide +kernel

private theorem pairs2_2038 : (List.finRange 8).all (ledger2038.rawTestPair ranks2038 2)=true :=
  by decide +kernel

private theorem pairs3_2038 : (List.finRange 8).all (ledger2038.rawTestPair ranks2038 3)=true :=
  by decide +kernel

private theorem pairs4_2038 : (List.finRange 8).all (ledger2038.rawTestPair ranks2038 4)=true :=
  by decide +kernel

private theorem pairs5_2038 : (List.finRange 8).all (ledger2038.rawTestPair ranks2038 5)=true :=
  by decide +kernel

private theorem pairs6_2038 : (List.finRange 8).all (ledger2038.rawTestPair ranks2038 6)=true :=
  by decide +kernel

private theorem pairs7_2038 : (List.finRange 8).all (ledger2038.rawTestPair ranks2038 7)=true :=
  by decide +kernel

private theorem tail_0_2038 : ledger2038.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_2038 : ledger2038.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_2038 : ledger2038.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_2038 : ledger2038.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_2038 : ledger2038.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_2038 : ledger2038.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_2038 : ledger2038.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_2038 : ledger2038.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_2038 : ledger2038.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_2038 : ledger2038.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_2038 : ledger2038.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_2038 : ledger2038.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_2038 : ledger2038.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_2038 : ledger2038.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_2038 : ledger2038.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_2038 : ledger2038.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader2038 : ledger2038.searchHeader ranks2038=true :=
  ledger2038.header_of_parts ranks2038 checkedSlots2038
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger2038.rawTestPair ranks2038 u)) pairs0_2038 pairs1_2038 pairs2_2038 pairs3_2038 pairs4_2038 pairs5_2038 pairs6_2038 pairs7_2038)
    (PriceSearch.PriceLedger.sixteen (p:=ledger2038.tailWindow) tail_0_2038 tail_1_2038 tail_2_2038 tail_3_2038 tail_4_2038 tail_5_2038 tail_6_2038 tail_7_2038 tail_8_2038 tail_9_2038 tail_10_2038 tail_11_2038 tail_12_2038 tail_13_2038 tail_14_2038 tail_15_2038)

theorem covered2038 : ledger2038.Certificate :=
  ledger2038.certificate_search ranks2038 checkedHeader2038 (by decide +kernel)

private theorem ordered_0_2037 : ledger2037.sortedSlot ranks2037 0=true :=
  by decide +kernel

private theorem ordered_1_2037 : ledger2037.sortedSlot ranks2037 1=true :=
  by decide +kernel

private theorem ordered_2_2037 : ledger2037.sortedSlot ranks2037 2=true :=
  by decide +kernel

private theorem ordered_3_2037 : ledger2037.sortedSlot ranks2037 3=true :=
  by decide +kernel

private theorem ordered_4_2037 : ledger2037.sortedSlot ranks2037 4=true :=
  by decide +kernel

private theorem ordered_5_2037 : ledger2037.sortedSlot ranks2037 5=true :=
  by decide +kernel

private theorem ordered_6_2037 : ledger2037.sortedSlot ranks2037 6=true :=
  by decide +kernel

private theorem ordered_7_2037 : ledger2037.sortedSlot ranks2037 7=true :=
  by decide +kernel

private theorem names_0_2037 : ledger2037.coveredSlot ranks2037 0=true :=
  by decide +kernel

private theorem names_1_2037 : ledger2037.coveredSlot ranks2037 1=true :=
  by decide +kernel

private theorem names_2_2037 : ledger2037.coveredSlot ranks2037 2=true :=
  by decide +kernel

private theorem names_3_2037 : ledger2037.coveredSlot ranks2037 3=true :=
  by decide +kernel

private theorem names_4_2037 : ledger2037.coveredSlot ranks2037 4=true :=
  by decide +kernel

private theorem names_5_2037 : ledger2037.coveredSlot ranks2037 5=true :=
  by decide +kernel

private theorem names_6_2037 : ledger2037.coveredSlot ranks2037 6=true :=
  by decide +kernel

private theorem names_7_2037 : ledger2037.coveredSlot ranks2037 7=true :=
  by decide +kernel

private theorem checkedSlots2037 : ledger2037.slotChecks ranks2037=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2037.sortedSlot ranks2037 u && ledger2037.coveredSlot ranks2037 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2037,names_0_2037⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2037,names_1_2037⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2037,names_2_2037⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2037,names_3_2037⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2037,names_4_2037⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2037,names_5_2037⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2037,names_6_2037⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2037,names_7_2037⟩)

private theorem pair0_1_2037 : ledger2037.rawTestPair ranks2037 0 1=true :=
  by decide +kernel

private theorem pair0_2_2037 : ledger2037.rawTestPair ranks2037 0 2=true :=
  by decide +kernel

private theorem pair0_4_2037 : ledger2037.rawTestPair ranks2037 0 4=true :=
  by decide +kernel

private theorem pair0_5_2037 : ledger2037.rawTestPair ranks2037 0 5=true :=
  by decide +kernel

private theorem pair0_6_2037 : ledger2037.rawTestPair ranks2037 0 6=true :=
  by decide +kernel

private theorem pair0_7_2037 : ledger2037.rawTestPair ranks2037 0 7=true :=
  by decide +kernel

private theorem pairs0_2037 : (List.finRange 8).all (ledger2037.rawTestPair ranks2037 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger2037.rawTestPair ranks2037 0)
    (by decide +kernel) pair0_1_2037 pair0_2_2037 (by decide +kernel) pair0_4_2037 pair0_5_2037 pair0_6_2037 pair0_7_2037

private theorem pairs1_2037 : (List.finRange 8).all (ledger2037.rawTestPair ranks2037 1)=true :=
  by decide +kernel

private theorem pairs2_2037 : (List.finRange 8).all (ledger2037.rawTestPair ranks2037 2)=true :=
  by decide +kernel

private theorem pairs3_2037 : (List.finRange 8).all (ledger2037.rawTestPair ranks2037 3)=true :=
  by decide +kernel

private theorem pairs4_2037 : (List.finRange 8).all (ledger2037.rawTestPair ranks2037 4)=true :=
  by decide +kernel

private theorem pairs5_2037 : (List.finRange 8).all (ledger2037.rawTestPair ranks2037 5)=true :=
  by decide +kernel

private theorem pairs6_2037 : (List.finRange 8).all (ledger2037.rawTestPair ranks2037 6)=true :=
  by decide +kernel

private theorem pairs7_2037 : (List.finRange 8).all (ledger2037.rawTestPair ranks2037 7)=true :=
  by decide +kernel

private theorem tail_0_2037 : ledger2037.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_2037 : ledger2037.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_2037 : ledger2037.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_2037 : ledger2037.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_2037 : ledger2037.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_2037 : ledger2037.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_2037 : ledger2037.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_2037 : ledger2037.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_2037 : ledger2037.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_2037 : ledger2037.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_2037 : ledger2037.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_2037 : ledger2037.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_2037 : ledger2037.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_2037 : ledger2037.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_2037 : ledger2037.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_2037 : ledger2037.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader2037 : ledger2037.searchHeader ranks2037=true :=
  ledger2037.header_of_parts ranks2037 checkedSlots2037
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger2037.rawTestPair ranks2037 u)) pairs0_2037 pairs1_2037 pairs2_2037 pairs3_2037 pairs4_2037 pairs5_2037 pairs6_2037 pairs7_2037)
    (PriceSearch.PriceLedger.sixteen (p:=ledger2037.tailWindow) tail_0_2037 tail_1_2037 tail_2_2037 tail_3_2037 tail_4_2037 tail_5_2037 tail_6_2037 tail_7_2037 tail_8_2037 tail_9_2037 tail_10_2037 tail_11_2037 tail_12_2037 tail_13_2037 tail_14_2037 tail_15_2037)

theorem covered2037 : ledger2037.Certificate :=
  ledger2037.certificate_search ranks2037 checkedHeader2037 (by decide +kernel)

private theorem ordered_0_1824 : ledger1824.sortedSlot ranks1824 0=true :=
  by decide +kernel

private theorem ordered_1_1824 : ledger1824.sortedSlot ranks1824 1=true :=
  by decide +kernel

private theorem ordered_2_1824 : ledger1824.sortedSlot ranks1824 2=true :=
  by decide +kernel

private theorem ordered_3_1824 : ledger1824.sortedSlot ranks1824 3=true :=
  by decide +kernel

private theorem ordered_4_1824 : ledger1824.sortedSlot ranks1824 4=true :=
  by decide +kernel

private theorem ordered_5_1824 : ledger1824.sortedSlot ranks1824 5=true :=
  by decide +kernel

private theorem ordered_6_1824 : ledger1824.sortedSlot ranks1824 6=true :=
  by decide +kernel

private theorem ordered_7_1824 : ledger1824.sortedSlot ranks1824 7=true :=
  by decide +kernel

private theorem names_0_1824 : ledger1824.coveredSlot ranks1824 0=true :=
  by decide +kernel

private theorem names_1_1824 : ledger1824.coveredSlot ranks1824 1=true :=
  by decide +kernel

private theorem names_2_1824 : ledger1824.coveredSlot ranks1824 2=true :=
  by decide +kernel

private theorem names_3_1824 : ledger1824.coveredSlot ranks1824 3=true :=
  by decide +kernel

private theorem names_4_1824 : ledger1824.coveredSlot ranks1824 4=true :=
  by decide +kernel

private theorem names_5_1824 : ledger1824.coveredSlot ranks1824 5=true :=
  by decide +kernel

private theorem names_6_1824 : ledger1824.coveredSlot ranks1824 6=true :=
  by decide +kernel

private theorem names_7_1824 : ledger1824.coveredSlot ranks1824 7=true :=
  by decide +kernel

private theorem checkedSlots1824 : ledger1824.slotChecks ranks1824=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1824.sortedSlot ranks1824 u && ledger1824.coveredSlot ranks1824 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1824,names_0_1824⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1824,names_1_1824⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1824,names_2_1824⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1824,names_3_1824⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1824,names_4_1824⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1824,names_5_1824⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1824,names_6_1824⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1824,names_7_1824⟩)

private theorem pairs0_1824 : (List.finRange 8).all (ledger1824.rawTestPair ranks1824 0)=true :=
  by decide +kernel

private theorem pairs1_1824 : (List.finRange 8).all (ledger1824.rawTestPair ranks1824 1)=true :=
  by decide +kernel

private theorem pairs2_1824 : (List.finRange 8).all (ledger1824.rawTestPair ranks1824 2)=true :=
  by decide +kernel

private theorem pairs3_1824 : (List.finRange 8).all (ledger1824.rawTestPair ranks1824 3)=true :=
  by decide +kernel

private theorem pairs4_1824 : (List.finRange 8).all (ledger1824.rawTestPair ranks1824 4)=true :=
  by decide +kernel

private theorem pairs5_1824 : (List.finRange 8).all (ledger1824.rawTestPair ranks1824 5)=true :=
  by decide +kernel

private theorem pairs6_1824 : (List.finRange 8).all (ledger1824.rawTestPair ranks1824 6)=true :=
  by decide +kernel

private theorem pairs7_1824 : (List.finRange 8).all (ledger1824.rawTestPair ranks1824 7)=true :=
  by decide +kernel

private theorem tail_0_1824 : ledger1824.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1824 : ledger1824.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1824 : ledger1824.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1824 : ledger1824.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1824 : ledger1824.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1824 : ledger1824.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1824 : ledger1824.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1824 : ledger1824.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1824 : ledger1824.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1824 : ledger1824.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1824 : ledger1824.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1824 : ledger1824.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1824 : ledger1824.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1824 : ledger1824.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1824 : ledger1824.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1824 : ledger1824.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1824 : ledger1824.searchHeader ranks1824=true :=
  ledger1824.header_of_parts ranks1824 checkedSlots1824
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1824.rawTestPair ranks1824 u)) pairs0_1824 pairs1_1824 pairs2_1824 pairs3_1824 pairs4_1824 pairs5_1824 pairs6_1824 pairs7_1824)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1824.tailWindow) tail_0_1824 tail_1_1824 tail_2_1824 tail_3_1824 tail_4_1824 tail_5_1824 tail_6_1824 tail_7_1824 tail_8_1824 tail_9_1824 tail_10_1824 tail_11_1824 tail_12_1824 tail_13_1824 tail_14_1824 tail_15_1824)

theorem covered1824 : ledger1824.Certificate :=
  ledger1824.certificate_search ranks1824 checkedHeader1824 (by decide +kernel)

private theorem ordered_0_1865 : ledger1865.sortedSlot ranks1865 0=true :=
  by decide +kernel

private theorem ordered_1_1865 : ledger1865.sortedSlot ranks1865 1=true :=
  by decide +kernel

private theorem ordered_2_1865 : ledger1865.sortedSlot ranks1865 2=true :=
  by decide +kernel

private theorem ordered_3_1865 : ledger1865.sortedSlot ranks1865 3=true :=
  by decide +kernel

private theorem ordered_4_1865 : ledger1865.sortedSlot ranks1865 4=true :=
  by decide +kernel

private theorem ordered_5_1865 : ledger1865.sortedSlot ranks1865 5=true :=
  by decide +kernel

private theorem ordered_6_1865 : ledger1865.sortedSlot ranks1865 6=true :=
  by decide +kernel

private theorem ordered_7_1865 : ledger1865.sortedSlot ranks1865 7=true :=
  by decide +kernel

private theorem names_0_1865 : ledger1865.coveredSlot ranks1865 0=true :=
  by decide +kernel

private theorem names_1_1865 : ledger1865.coveredSlot ranks1865 1=true :=
  by decide +kernel

private theorem names_2_1865 : ledger1865.coveredSlot ranks1865 2=true :=
  by decide +kernel

private theorem names_3_1865 : ledger1865.coveredSlot ranks1865 3=true :=
  by decide +kernel

private theorem names_4_1865 : ledger1865.coveredSlot ranks1865 4=true :=
  by decide +kernel

private theorem names_5_1865 : ledger1865.coveredSlot ranks1865 5=true :=
  by decide +kernel

private theorem names_6_1865 : ledger1865.coveredSlot ranks1865 6=true :=
  by decide +kernel

private theorem names_7_1865 : ledger1865.coveredSlot ranks1865 7=true :=
  by decide +kernel

private theorem checkedSlots1865 : ledger1865.slotChecks ranks1865=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1865.sortedSlot ranks1865 u && ledger1865.coveredSlot ranks1865 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1865,names_0_1865⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1865,names_1_1865⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1865,names_2_1865⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1865,names_3_1865⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1865,names_4_1865⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1865,names_5_1865⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1865,names_6_1865⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1865,names_7_1865⟩)

private theorem pairs0_1865 : (List.finRange 8).all (ledger1865.rawTestPair ranks1865 0)=true :=
  by decide +kernel

private theorem pairs1_1865 : (List.finRange 8).all (ledger1865.rawTestPair ranks1865 1)=true :=
  by decide +kernel

private theorem pairs2_1865 : (List.finRange 8).all (ledger1865.rawTestPair ranks1865 2)=true :=
  by decide +kernel

private theorem pairs3_1865 : (List.finRange 8).all (ledger1865.rawTestPair ranks1865 3)=true :=
  by decide +kernel

private theorem pairs4_1865 : (List.finRange 8).all (ledger1865.rawTestPair ranks1865 4)=true :=
  by decide +kernel

private theorem pairs5_1865 : (List.finRange 8).all (ledger1865.rawTestPair ranks1865 5)=true :=
  by decide +kernel

private theorem pairs6_1865 : (List.finRange 8).all (ledger1865.rawTestPair ranks1865 6)=true :=
  by decide +kernel

private theorem pairs7_1865 : (List.finRange 8).all (ledger1865.rawTestPair ranks1865 7)=true :=
  by decide +kernel

private theorem tail_0_1865 : ledger1865.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1865 : ledger1865.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1865 : ledger1865.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1865 : ledger1865.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1865 : ledger1865.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1865 : ledger1865.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1865 : ledger1865.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1865 : ledger1865.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1865 : ledger1865.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1865 : ledger1865.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1865 : ledger1865.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1865 : ledger1865.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1865 : ledger1865.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1865 : ledger1865.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1865 : ledger1865.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1865 : ledger1865.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1865 : ledger1865.searchHeader ranks1865=true :=
  ledger1865.header_of_parts ranks1865 checkedSlots1865
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1865.rawTestPair ranks1865 u)) pairs0_1865 pairs1_1865 pairs2_1865 pairs3_1865 pairs4_1865 pairs5_1865 pairs6_1865 pairs7_1865)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1865.tailWindow) tail_0_1865 tail_1_1865 tail_2_1865 tail_3_1865 tail_4_1865 tail_5_1865 tail_6_1865 tail_7_1865 tail_8_1865 tail_9_1865 tail_10_1865 tail_11_1865 tail_12_1865 tail_13_1865 tail_14_1865 tail_15_1865)

theorem covered1865 : ledger1865.Certificate :=
  ledger1865.certificate_search ranks1865 checkedHeader1865 (by decide +kernel)

private theorem ordered_0_2058 : ledger2058.sortedSlot ranks2058 0=true :=
  by decide +kernel

private theorem ordered_1_2058 : ledger2058.sortedSlot ranks2058 1=true :=
  by decide +kernel

private theorem ordered_2_2058 : ledger2058.sortedSlot ranks2058 2=true :=
  by decide +kernel

private theorem ordered_3_2058 : ledger2058.sortedSlot ranks2058 3=true :=
  by decide +kernel

private theorem ordered_4_2058 : ledger2058.sortedSlot ranks2058 4=true :=
  by decide +kernel

private theorem ordered_5_2058 : ledger2058.sortedSlot ranks2058 5=true :=
  by decide +kernel

private theorem ordered_6_2058 : ledger2058.sortedSlot ranks2058 6=true :=
  by decide +kernel

private theorem ordered_7_2058 : ledger2058.sortedSlot ranks2058 7=true :=
  by decide +kernel

private theorem names_0_2058 : ledger2058.coveredSlot ranks2058 0=true :=
  by decide +kernel

private theorem names_1_2058 : ledger2058.coveredSlot ranks2058 1=true :=
  by decide +kernel

private theorem names_2_2058 : ledger2058.coveredSlot ranks2058 2=true :=
  by decide +kernel

private theorem names_3_2058 : ledger2058.coveredSlot ranks2058 3=true :=
  by decide +kernel

private theorem names_4_2058 : ledger2058.coveredSlot ranks2058 4=true :=
  by decide +kernel

private theorem names_5_2058 : ledger2058.coveredSlot ranks2058 5=true :=
  by decide +kernel

private theorem names_6_2058 : ledger2058.coveredSlot ranks2058 6=true :=
  by decide +kernel

private theorem names_7_2058 : ledger2058.coveredSlot ranks2058 7=true :=
  by decide +kernel

private theorem checkedSlots2058 : ledger2058.slotChecks ranks2058=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2058.sortedSlot ranks2058 u && ledger2058.coveredSlot ranks2058 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2058,names_0_2058⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2058,names_1_2058⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2058,names_2_2058⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2058,names_3_2058⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2058,names_4_2058⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2058,names_5_2058⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2058,names_6_2058⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2058,names_7_2058⟩)

private theorem pair0_1_2058 : ledger2058.rawTestPair ranks2058 0 1=true :=
  by decide +kernel

private theorem pair0_2_2058 : ledger2058.rawTestPair ranks2058 0 2=true :=
  by decide +kernel

private theorem pair0_3_2058 : ledger2058.rawTestPair ranks2058 0 3=true :=
  by decide +kernel

private theorem pair0_4_2058 : ledger2058.rawTestPair ranks2058 0 4=true :=
  by decide +kernel

private theorem pair0_5_2058 : ledger2058.rawTestPair ranks2058 0 5=true :=
  by decide +kernel

private theorem pair0_6_2058 : ledger2058.rawTestPair ranks2058 0 6=true :=
  by decide +kernel

private theorem pair0_7_2058 : ledger2058.rawTestPair ranks2058 0 7=true :=
  by decide +kernel

private theorem pairs0_2058 : (List.finRange 8).all (ledger2058.rawTestPair ranks2058 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger2058.rawTestPair ranks2058 0)
    (by decide +kernel) pair0_1_2058 pair0_2_2058 pair0_3_2058 pair0_4_2058 pair0_5_2058 pair0_6_2058 pair0_7_2058

private theorem pairs1_2058 : (List.finRange 8).all (ledger2058.rawTestPair ranks2058 1)=true :=
  by decide +kernel

private theorem pairs2_2058 : (List.finRange 8).all (ledger2058.rawTestPair ranks2058 2)=true :=
  by decide +kernel

private theorem pairs3_2058 : (List.finRange 8).all (ledger2058.rawTestPair ranks2058 3)=true :=
  by decide +kernel

private theorem pairs4_2058 : (List.finRange 8).all (ledger2058.rawTestPair ranks2058 4)=true :=
  by decide +kernel

private theorem pairs5_2058 : (List.finRange 8).all (ledger2058.rawTestPair ranks2058 5)=true :=
  by decide +kernel

private theorem pairs6_2058 : (List.finRange 8).all (ledger2058.rawTestPair ranks2058 6)=true :=
  by decide +kernel

private theorem pairs7_2058 : (List.finRange 8).all (ledger2058.rawTestPair ranks2058 7)=true :=
  by decide +kernel

private theorem tail_0_2058 : ledger2058.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_2058 : ledger2058.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_2058 : ledger2058.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_2058 : ledger2058.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_2058 : ledger2058.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_2058 : ledger2058.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_2058 : ledger2058.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_2058 : ledger2058.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_2058 : ledger2058.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_2058 : ledger2058.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_2058 : ledger2058.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_2058 : ledger2058.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_2058 : ledger2058.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_2058 : ledger2058.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_2058 : ledger2058.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_2058 : ledger2058.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader2058 : ledger2058.searchHeader ranks2058=true :=
  ledger2058.header_of_parts ranks2058 checkedSlots2058
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger2058.rawTestPair ranks2058 u)) pairs0_2058 pairs1_2058 pairs2_2058 pairs3_2058 pairs4_2058 pairs5_2058 pairs6_2058 pairs7_2058)
    (PriceSearch.PriceLedger.sixteen (p:=ledger2058.tailWindow) tail_0_2058 tail_1_2058 tail_2_2058 tail_3_2058 tail_4_2058 tail_5_2058 tail_6_2058 tail_7_2058 tail_8_2058 tail_9_2058 tail_10_2058 tail_11_2058 tail_12_2058 tail_13_2058 tail_14_2058 tail_15_2058)

theorem covered2058 : ledger2058.Certificate :=
  ledger2058.certificate_search ranks2058 checkedHeader2058 (by decide +kernel)

private theorem ordered_0_2052 : ledger2052.sortedSlot ranks2052 0=true :=
  by decide +kernel

private theorem ordered_1_2052 : ledger2052.sortedSlot ranks2052 1=true :=
  by decide +kernel

private theorem ordered_2_2052 : ledger2052.sortedSlot ranks2052 2=true :=
  by decide +kernel

private theorem ordered_3_2052 : ledger2052.sortedSlot ranks2052 3=true :=
  by decide +kernel

private theorem ordered_4_2052 : ledger2052.sortedSlot ranks2052 4=true :=
  by decide +kernel

private theorem ordered_5_2052 : ledger2052.sortedSlot ranks2052 5=true :=
  by decide +kernel

private theorem ordered_6_2052 : ledger2052.sortedSlot ranks2052 6=true :=
  by decide +kernel

private theorem ordered_7_2052 : ledger2052.sortedSlot ranks2052 7=true :=
  by decide +kernel

private theorem names_0_2052 : ledger2052.coveredSlot ranks2052 0=true :=
  by decide +kernel

private theorem names_1_2052 : ledger2052.coveredSlot ranks2052 1=true :=
  by decide +kernel

private theorem names_2_2052 : ledger2052.coveredSlot ranks2052 2=true :=
  by decide +kernel

private theorem names_3_2052 : ledger2052.coveredSlot ranks2052 3=true :=
  by decide +kernel

private theorem names_4_2052 : ledger2052.coveredSlot ranks2052 4=true :=
  by decide +kernel

private theorem names_5_2052 : ledger2052.coveredSlot ranks2052 5=true :=
  by decide +kernel

private theorem names_6_2052 : ledger2052.coveredSlot ranks2052 6=true :=
  by decide +kernel

private theorem names_7_2052 : ledger2052.coveredSlot ranks2052 7=true :=
  by decide +kernel

private theorem checkedSlots2052 : ledger2052.slotChecks ranks2052=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2052.sortedSlot ranks2052 u && ledger2052.coveredSlot ranks2052 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2052,names_0_2052⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2052,names_1_2052⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2052,names_2_2052⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2052,names_3_2052⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2052,names_4_2052⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2052,names_5_2052⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2052,names_6_2052⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2052,names_7_2052⟩)

private theorem pair0_1_2052 : ledger2052.rawTestPair ranks2052 0 1=true :=
  by decide +kernel

private theorem pair0_2_2052 : ledger2052.rawTestPair ranks2052 0 2=true :=
  by decide +kernel

private theorem pair0_3_2052 : ledger2052.rawTestPair ranks2052 0 3=true :=
  by decide +kernel

private theorem pair0_4_2052 : ledger2052.rawTestPair ranks2052 0 4=true :=
  by decide +kernel

private theorem pair0_5_2052 : ledger2052.rawTestPair ranks2052 0 5=true :=
  by decide +kernel

private theorem pair0_6_2052 : ledger2052.rawTestPair ranks2052 0 6=true :=
  by decide +kernel

private theorem pair0_7_2052 : ledger2052.rawTestPair ranks2052 0 7=true :=
  by decide +kernel

private theorem pairs0_2052 : (List.finRange 8).all (ledger2052.rawTestPair ranks2052 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger2052.rawTestPair ranks2052 0)
    (by decide +kernel) pair0_1_2052 pair0_2_2052 pair0_3_2052 pair0_4_2052 pair0_5_2052 pair0_6_2052 pair0_7_2052

private theorem pairs1_2052 : (List.finRange 8).all (ledger2052.rawTestPair ranks2052 1)=true :=
  by decide +kernel

private theorem pairs2_2052 : (List.finRange 8).all (ledger2052.rawTestPair ranks2052 2)=true :=
  by decide +kernel

private theorem pairs3_2052 : (List.finRange 8).all (ledger2052.rawTestPair ranks2052 3)=true :=
  by decide +kernel

private theorem pairs4_2052 : (List.finRange 8).all (ledger2052.rawTestPair ranks2052 4)=true :=
  by decide +kernel

private theorem pairs5_2052 : (List.finRange 8).all (ledger2052.rawTestPair ranks2052 5)=true :=
  by decide +kernel

private theorem pairs6_2052 : (List.finRange 8).all (ledger2052.rawTestPair ranks2052 6)=true :=
  by decide +kernel

private theorem pairs7_2052 : (List.finRange 8).all (ledger2052.rawTestPair ranks2052 7)=true :=
  by decide +kernel

private theorem tail_0_2052 : ledger2052.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_2052 : ledger2052.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_2052 : ledger2052.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_2052 : ledger2052.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_2052 : ledger2052.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_2052 : ledger2052.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_2052 : ledger2052.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_2052 : ledger2052.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_2052 : ledger2052.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_2052 : ledger2052.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_2052 : ledger2052.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_2052 : ledger2052.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_2052 : ledger2052.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_2052 : ledger2052.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_2052 : ledger2052.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_2052 : ledger2052.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader2052 : ledger2052.searchHeader ranks2052=true :=
  ledger2052.header_of_parts ranks2052 checkedSlots2052
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger2052.rawTestPair ranks2052 u)) pairs0_2052 pairs1_2052 pairs2_2052 pairs3_2052 pairs4_2052 pairs5_2052 pairs6_2052 pairs7_2052)
    (PriceSearch.PriceLedger.sixteen (p:=ledger2052.tailWindow) tail_0_2052 tail_1_2052 tail_2_2052 tail_3_2052 tail_4_2052 tail_5_2052 tail_6_2052 tail_7_2052 tail_8_2052 tail_9_2052 tail_10_2052 tail_11_2052 tail_12_2052 tail_13_2052 tail_14_2052 tail_15_2052)

theorem covered2052 : ledger2052.Certificate :=
  ledger2052.certificate_search ranks2052 checkedHeader2052 (by decide +kernel)

private theorem ordered_0_1965 : ledger1965.sortedSlot ranks1965 0=true :=
  by decide +kernel

private theorem ordered_1_1965 : ledger1965.sortedSlot ranks1965 1=true :=
  by decide +kernel

private theorem ordered_2_1965 : ledger1965.sortedSlot ranks1965 2=true :=
  by decide +kernel

private theorem ordered_3_1965 : ledger1965.sortedSlot ranks1965 3=true :=
  by decide +kernel

private theorem ordered_4_1965 : ledger1965.sortedSlot ranks1965 4=true :=
  by decide +kernel

private theorem ordered_5_1965 : ledger1965.sortedSlot ranks1965 5=true :=
  by decide +kernel

private theorem ordered_6_1965 : ledger1965.sortedSlot ranks1965 6=true :=
  by decide +kernel

private theorem ordered_7_1965 : ledger1965.sortedSlot ranks1965 7=true :=
  by decide +kernel

private theorem names_0_1965 : ledger1965.coveredSlot ranks1965 0=true :=
  by decide +kernel

private theorem names_1_1965 : ledger1965.coveredSlot ranks1965 1=true :=
  by decide +kernel

private theorem names_2_1965 : ledger1965.coveredSlot ranks1965 2=true :=
  by decide +kernel

private theorem names_3_1965 : ledger1965.coveredSlot ranks1965 3=true :=
  by decide +kernel

private theorem names_4_1965 : ledger1965.coveredSlot ranks1965 4=true :=
  by decide +kernel

private theorem names_5_1965 : ledger1965.coveredSlot ranks1965 5=true :=
  by decide +kernel

private theorem names_6_1965 : ledger1965.coveredSlot ranks1965 6=true :=
  by decide +kernel

private theorem names_7_1965 : ledger1965.coveredSlot ranks1965 7=true :=
  by decide +kernel

private theorem checkedSlots1965 : ledger1965.slotChecks ranks1965=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1965.sortedSlot ranks1965 u && ledger1965.coveredSlot ranks1965 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1965,names_0_1965⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1965,names_1_1965⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1965,names_2_1965⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1965,names_3_1965⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1965,names_4_1965⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1965,names_5_1965⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1965,names_6_1965⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1965,names_7_1965⟩)

private theorem pair0_1_1965 : ledger1965.rawTestPair ranks1965 0 1=true :=
  by decide +kernel

private theorem pair0_2_1965 : ledger1965.rawTestPair ranks1965 0 2=true :=
  by decide +kernel

private theorem pair0_3_1965 : ledger1965.rawTestPair ranks1965 0 3=true :=
  by decide +kernel

private theorem pair0_4_1965 : ledger1965.rawTestPair ranks1965 0 4=true :=
  by decide +kernel

private theorem pair0_5_1965 : ledger1965.rawTestPair ranks1965 0 5=true :=
  by decide +kernel

private theorem pair0_6_1965 : ledger1965.rawTestPair ranks1965 0 6=true :=
  by decide +kernel

private theorem pair0_7_1965 : ledger1965.rawTestPair ranks1965 0 7=true :=
  by decide +kernel

private theorem pairs0_1965 : (List.finRange 8).all (ledger1965.rawTestPair ranks1965 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1965.rawTestPair ranks1965 0)
    (by decide +kernel) pair0_1_1965 pair0_2_1965 pair0_3_1965 pair0_4_1965 pair0_5_1965 pair0_6_1965 pair0_7_1965

private theorem pairs1_1965 : (List.finRange 8).all (ledger1965.rawTestPair ranks1965 1)=true :=
  by decide +kernel

private theorem pairs2_1965 : (List.finRange 8).all (ledger1965.rawTestPair ranks1965 2)=true :=
  by decide +kernel

private theorem pairs3_1965 : (List.finRange 8).all (ledger1965.rawTestPair ranks1965 3)=true :=
  by decide +kernel

private theorem pairs4_1965 : (List.finRange 8).all (ledger1965.rawTestPair ranks1965 4)=true :=
  by decide +kernel

private theorem pairs5_1965 : (List.finRange 8).all (ledger1965.rawTestPair ranks1965 5)=true :=
  by decide +kernel

private theorem pairs6_1965 : (List.finRange 8).all (ledger1965.rawTestPair ranks1965 6)=true :=
  by decide +kernel

private theorem pairs7_1965 : (List.finRange 8).all (ledger1965.rawTestPair ranks1965 7)=true :=
  by decide +kernel

private theorem tail_0_1965 : ledger1965.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1965 : ledger1965.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1965 : ledger1965.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1965 : ledger1965.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1965 : ledger1965.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1965 : ledger1965.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1965 : ledger1965.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1965 : ledger1965.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1965 : ledger1965.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1965 : ledger1965.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1965 : ledger1965.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1965 : ledger1965.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1965 : ledger1965.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1965 : ledger1965.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1965 : ledger1965.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1965 : ledger1965.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1965 : ledger1965.searchHeader ranks1965=true :=
  ledger1965.header_of_parts ranks1965 checkedSlots1965
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1965.rawTestPair ranks1965 u)) pairs0_1965 pairs1_1965 pairs2_1965 pairs3_1965 pairs4_1965 pairs5_1965 pairs6_1965 pairs7_1965)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1965.tailWindow) tail_0_1965 tail_1_1965 tail_2_1965 tail_3_1965 tail_4_1965 tail_5_1965 tail_6_1965 tail_7_1965 tail_8_1965 tail_9_1965 tail_10_1965 tail_11_1965 tail_12_1965 tail_13_1965 tail_14_1965 tail_15_1965)

theorem covered1965 : ledger1965.Certificate :=
  ledger1965.certificate_search ranks1965 checkedHeader1965 (by decide +kernel)

private theorem ordered_0_1964 : ledger1964.sortedSlot ranks1964 0=true :=
  by decide +kernel

private theorem ordered_1_1964 : ledger1964.sortedSlot ranks1964 1=true :=
  by decide +kernel

private theorem ordered_2_1964 : ledger1964.sortedSlot ranks1964 2=true :=
  by decide +kernel

private theorem ordered_3_1964 : ledger1964.sortedSlot ranks1964 3=true :=
  by decide +kernel

private theorem ordered_4_1964 : ledger1964.sortedSlot ranks1964 4=true :=
  by decide +kernel

private theorem ordered_5_1964 : ledger1964.sortedSlot ranks1964 5=true :=
  by decide +kernel

private theorem ordered_6_1964 : ledger1964.sortedSlot ranks1964 6=true :=
  by decide +kernel

private theorem ordered_7_1964 : ledger1964.sortedSlot ranks1964 7=true :=
  by decide +kernel

private theorem names_0_1964 : ledger1964.coveredSlot ranks1964 0=true :=
  by decide +kernel

private theorem names_1_1964 : ledger1964.coveredSlot ranks1964 1=true :=
  by decide +kernel

private theorem names_2_1964 : ledger1964.coveredSlot ranks1964 2=true :=
  by decide +kernel

private theorem names_3_1964 : ledger1964.coveredSlot ranks1964 3=true :=
  by decide +kernel

private theorem names_4_1964 : ledger1964.coveredSlot ranks1964 4=true :=
  by decide +kernel

private theorem names_5_1964 : ledger1964.coveredSlot ranks1964 5=true :=
  by decide +kernel

private theorem names_6_1964 : ledger1964.coveredSlot ranks1964 6=true :=
  by decide +kernel

private theorem names_7_1964 : ledger1964.coveredSlot ranks1964 7=true :=
  by decide +kernel

private theorem checkedSlots1964 : ledger1964.slotChecks ranks1964=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1964.sortedSlot ranks1964 u && ledger1964.coveredSlot ranks1964 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1964,names_0_1964⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1964,names_1_1964⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1964,names_2_1964⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1964,names_3_1964⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1964,names_4_1964⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1964,names_5_1964⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1964,names_6_1964⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1964,names_7_1964⟩)

private theorem pair0_1_1964 : ledger1964.rawTestPair ranks1964 0 1=true :=
  by decide +kernel

private theorem pair0_2_1964 : ledger1964.rawTestPair ranks1964 0 2=true :=
  by decide +kernel

private theorem pair0_3_1964 : ledger1964.rawTestPair ranks1964 0 3=true :=
  by decide +kernel

private theorem pair0_4_1964 : ledger1964.rawTestPair ranks1964 0 4=true :=
  by decide +kernel

private theorem pair0_5_1964 : ledger1964.rawTestPair ranks1964 0 5=true :=
  by decide +kernel

private theorem pair0_6_1964 : ledger1964.rawTestPair ranks1964 0 6=true :=
  by decide +kernel

private theorem pair0_7_1964 : ledger1964.rawTestPair ranks1964 0 7=true :=
  by decide +kernel

private theorem pairs0_1964 : (List.finRange 8).all (ledger1964.rawTestPair ranks1964 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1964.rawTestPair ranks1964 0)
    (by decide +kernel) pair0_1_1964 pair0_2_1964 pair0_3_1964 pair0_4_1964 pair0_5_1964 pair0_6_1964 pair0_7_1964

private theorem pairs1_1964 : (List.finRange 8).all (ledger1964.rawTestPair ranks1964 1)=true :=
  by decide +kernel

private theorem pairs2_1964 : (List.finRange 8).all (ledger1964.rawTestPair ranks1964 2)=true :=
  by decide +kernel

private theorem pairs3_1964 : (List.finRange 8).all (ledger1964.rawTestPair ranks1964 3)=true :=
  by decide +kernel

private theorem pairs4_1964 : (List.finRange 8).all (ledger1964.rawTestPair ranks1964 4)=true :=
  by decide +kernel

private theorem pairs5_1964 : (List.finRange 8).all (ledger1964.rawTestPair ranks1964 5)=true :=
  by decide +kernel

private theorem pairs6_1964 : (List.finRange 8).all (ledger1964.rawTestPair ranks1964 6)=true :=
  by decide +kernel

private theorem pairs7_1964 : (List.finRange 8).all (ledger1964.rawTestPair ranks1964 7)=true :=
  by decide +kernel

private theorem tail_0_1964 : ledger1964.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1964 : ledger1964.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1964 : ledger1964.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1964 : ledger1964.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1964 : ledger1964.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1964 : ledger1964.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1964 : ledger1964.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1964 : ledger1964.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1964 : ledger1964.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1964 : ledger1964.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1964 : ledger1964.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1964 : ledger1964.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1964 : ledger1964.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1964 : ledger1964.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1964 : ledger1964.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1964 : ledger1964.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1964 : ledger1964.searchHeader ranks1964=true :=
  ledger1964.header_of_parts ranks1964 checkedSlots1964
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1964.rawTestPair ranks1964 u)) pairs0_1964 pairs1_1964 pairs2_1964 pairs3_1964 pairs4_1964 pairs5_1964 pairs6_1964 pairs7_1964)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1964.tailWindow) tail_0_1964 tail_1_1964 tail_2_1964 tail_3_1964 tail_4_1964 tail_5_1964 tail_6_1964 tail_7_1964 tail_8_1964 tail_9_1964 tail_10_1964 tail_11_1964 tail_12_1964 tail_13_1964 tail_14_1964 tail_15_1964)

theorem covered1964 : ledger1964.Certificate :=
  ledger1964.certificate_search ranks1964 checkedHeader1964 (by decide +kernel)

private theorem ordered_0_2043 : ledger2043.sortedSlot ranks2043 0=true :=
  by decide +kernel

private theorem ordered_1_2043 : ledger2043.sortedSlot ranks2043 1=true :=
  by decide +kernel

private theorem ordered_2_2043 : ledger2043.sortedSlot ranks2043 2=true :=
  by decide +kernel

private theorem ordered_3_2043 : ledger2043.sortedSlot ranks2043 3=true :=
  by decide +kernel

private theorem ordered_4_2043 : ledger2043.sortedSlot ranks2043 4=true :=
  by decide +kernel

private theorem ordered_5_2043 : ledger2043.sortedSlot ranks2043 5=true :=
  by decide +kernel

private theorem ordered_6_2043 : ledger2043.sortedSlot ranks2043 6=true :=
  by decide +kernel

private theorem ordered_7_2043 : ledger2043.sortedSlot ranks2043 7=true :=
  by decide +kernel

private theorem names_0_2043 : ledger2043.coveredSlot ranks2043 0=true :=
  by decide +kernel

private theorem names_1_2043 : ledger2043.coveredSlot ranks2043 1=true :=
  by decide +kernel

private theorem names_2_2043 : ledger2043.coveredSlot ranks2043 2=true :=
  by decide +kernel

private theorem names_3_2043 : ledger2043.coveredSlot ranks2043 3=true :=
  by decide +kernel

private theorem names_4_2043 : ledger2043.coveredSlot ranks2043 4=true :=
  by decide +kernel

private theorem names_5_2043 : ledger2043.coveredSlot ranks2043 5=true :=
  by decide +kernel

private theorem names_6_2043 : ledger2043.coveredSlot ranks2043 6=true :=
  by decide +kernel

private theorem names_7_2043 : ledger2043.coveredSlot ranks2043 7=true :=
  by decide +kernel

private theorem checkedSlots2043 : ledger2043.slotChecks ranks2043=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2043.sortedSlot ranks2043 u && ledger2043.coveredSlot ranks2043 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2043,names_0_2043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2043,names_1_2043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2043,names_2_2043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2043,names_3_2043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2043,names_4_2043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2043,names_5_2043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2043,names_6_2043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2043,names_7_2043⟩)

private theorem pair0_1_2043 : ledger2043.rawTestPair ranks2043 0 1=true :=
  by decide +kernel

private theorem pair0_2_2043 : ledger2043.rawTestPair ranks2043 0 2=true :=
  by decide +kernel

private theorem pair0_3_2043 : ledger2043.rawTestPair ranks2043 0 3=true :=
  by decide +kernel

private theorem pair0_4_2043 : ledger2043.rawTestPair ranks2043 0 4=true :=
  by decide +kernel

private theorem pair0_5_2043 : ledger2043.rawTestPair ranks2043 0 5=true :=
  by decide +kernel

private theorem pair0_6_2043 : ledger2043.rawTestPair ranks2043 0 6=true :=
  by decide +kernel

private theorem pair0_7_2043 : ledger2043.rawTestPair ranks2043 0 7=true :=
  by decide +kernel

private theorem pairs0_2043 : (List.finRange 8).all (ledger2043.rawTestPair ranks2043 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger2043.rawTestPair ranks2043 0)
    (by decide +kernel) pair0_1_2043 pair0_2_2043 pair0_3_2043 pair0_4_2043 pair0_5_2043 pair0_6_2043 pair0_7_2043

private theorem pairs1_2043 : (List.finRange 8).all (ledger2043.rawTestPair ranks2043 1)=true :=
  by decide +kernel

private theorem pairs2_2043 : (List.finRange 8).all (ledger2043.rawTestPair ranks2043 2)=true :=
  by decide +kernel

private theorem pairs3_2043 : (List.finRange 8).all (ledger2043.rawTestPair ranks2043 3)=true :=
  by decide +kernel

private theorem pairs4_2043 : (List.finRange 8).all (ledger2043.rawTestPair ranks2043 4)=true :=
  by decide +kernel

private theorem pairs5_2043 : (List.finRange 8).all (ledger2043.rawTestPair ranks2043 5)=true :=
  by decide +kernel

private theorem pairs6_2043 : (List.finRange 8).all (ledger2043.rawTestPair ranks2043 6)=true :=
  by decide +kernel

private theorem pairs7_2043 : (List.finRange 8).all (ledger2043.rawTestPair ranks2043 7)=true :=
  by decide +kernel

private theorem tail_0_2043 : ledger2043.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_2043 : ledger2043.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_2043 : ledger2043.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_2043 : ledger2043.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_2043 : ledger2043.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_2043 : ledger2043.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_2043 : ledger2043.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_2043 : ledger2043.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_2043 : ledger2043.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_2043 : ledger2043.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_2043 : ledger2043.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_2043 : ledger2043.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_2043 : ledger2043.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_2043 : ledger2043.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_2043 : ledger2043.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_2043 : ledger2043.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader2043 : ledger2043.searchHeader ranks2043=true :=
  ledger2043.header_of_parts ranks2043 checkedSlots2043
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger2043.rawTestPair ranks2043 u)) pairs0_2043 pairs1_2043 pairs2_2043 pairs3_2043 pairs4_2043 pairs5_2043 pairs6_2043 pairs7_2043)
    (PriceSearch.PriceLedger.sixteen (p:=ledger2043.tailWindow) tail_0_2043 tail_1_2043 tail_2_2043 tail_3_2043 tail_4_2043 tail_5_2043 tail_6_2043 tail_7_2043 tail_8_2043 tail_9_2043 tail_10_2043 tail_11_2043 tail_12_2043 tail_13_2043 tail_14_2043 tail_15_2043)

theorem covered2043 : ledger2043.Certificate :=
  ledger2043.certificate_search ranks2043 checkedHeader2043 (by decide +kernel)

private theorem ordered_0_2048 : ledger2048.sortedSlot ranks2048 0=true :=
  by decide +kernel

private theorem ordered_1_2048 : ledger2048.sortedSlot ranks2048 1=true :=
  by decide +kernel

private theorem ordered_2_2048 : ledger2048.sortedSlot ranks2048 2=true :=
  by decide +kernel

private theorem ordered_3_2048 : ledger2048.sortedSlot ranks2048 3=true :=
  by decide +kernel

private theorem ordered_4_2048 : ledger2048.sortedSlot ranks2048 4=true :=
  by decide +kernel

private theorem ordered_5_2048 : ledger2048.sortedSlot ranks2048 5=true :=
  by decide +kernel

private theorem ordered_6_2048 : ledger2048.sortedSlot ranks2048 6=true :=
  by decide +kernel

private theorem ordered_7_2048 : ledger2048.sortedSlot ranks2048 7=true :=
  by decide +kernel

private theorem names_0_2048 : ledger2048.coveredSlot ranks2048 0=true :=
  by decide +kernel

private theorem names_1_2048 : ledger2048.coveredSlot ranks2048 1=true :=
  by decide +kernel

private theorem names_2_2048 : ledger2048.coveredSlot ranks2048 2=true :=
  by decide +kernel

private theorem names_3_2048 : ledger2048.coveredSlot ranks2048 3=true :=
  by decide +kernel

private theorem names_4_2048 : ledger2048.coveredSlot ranks2048 4=true :=
  by decide +kernel

private theorem names_5_2048 : ledger2048.coveredSlot ranks2048 5=true :=
  by decide +kernel

private theorem names_6_2048 : ledger2048.coveredSlot ranks2048 6=true :=
  by decide +kernel

private theorem names_7_2048 : ledger2048.coveredSlot ranks2048 7=true :=
  by decide +kernel

private theorem checkedSlots2048 : ledger2048.slotChecks ranks2048=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2048.sortedSlot ranks2048 u && ledger2048.coveredSlot ranks2048 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2048,names_0_2048⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2048,names_1_2048⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2048,names_2_2048⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2048,names_3_2048⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2048,names_4_2048⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2048,names_5_2048⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2048,names_6_2048⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2048,names_7_2048⟩)

private theorem pair0_1_2048 : ledger2048.rawTestPair ranks2048 0 1=true :=
  by decide +kernel

private theorem pair0_2_2048 : ledger2048.rawTestPair ranks2048 0 2=true :=
  by decide +kernel

private theorem pair0_3_2048 : ledger2048.rawTestPair ranks2048 0 3=true :=
  by decide +kernel

private theorem pair0_4_2048 : ledger2048.rawTestPair ranks2048 0 4=true :=
  by decide +kernel

private theorem pair0_5_2048 : ledger2048.rawTestPair ranks2048 0 5=true :=
  by decide +kernel

private theorem pair0_6_2048 : ledger2048.rawTestPair ranks2048 0 6=true :=
  by decide +kernel

private theorem pair0_7_2048 : ledger2048.rawTestPair ranks2048 0 7=true :=
  by decide +kernel

private theorem pairs0_2048 : (List.finRange 8).all (ledger2048.rawTestPair ranks2048 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger2048.rawTestPair ranks2048 0)
    (by decide +kernel) pair0_1_2048 pair0_2_2048 pair0_3_2048 pair0_4_2048 pair0_5_2048 pair0_6_2048 pair0_7_2048

private theorem pairs1_2048 : (List.finRange 8).all (ledger2048.rawTestPair ranks2048 1)=true :=
  by decide +kernel

private theorem pairs2_2048 : (List.finRange 8).all (ledger2048.rawTestPair ranks2048 2)=true :=
  by decide +kernel

private theorem pairs3_2048 : (List.finRange 8).all (ledger2048.rawTestPair ranks2048 3)=true :=
  by decide +kernel

private theorem pairs4_2048 : (List.finRange 8).all (ledger2048.rawTestPair ranks2048 4)=true :=
  by decide +kernel

private theorem pairs5_2048 : (List.finRange 8).all (ledger2048.rawTestPair ranks2048 5)=true :=
  by decide +kernel

private theorem pairs6_2048 : (List.finRange 8).all (ledger2048.rawTestPair ranks2048 6)=true :=
  by decide +kernel

private theorem pairs7_2048 : (List.finRange 8).all (ledger2048.rawTestPair ranks2048 7)=true :=
  by decide +kernel

private theorem tail_0_2048 : ledger2048.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_2048 : ledger2048.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_2048 : ledger2048.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_2048 : ledger2048.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_2048 : ledger2048.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_2048 : ledger2048.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_2048 : ledger2048.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_2048 : ledger2048.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_2048 : ledger2048.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_2048 : ledger2048.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_2048 : ledger2048.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_2048 : ledger2048.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_2048 : ledger2048.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_2048 : ledger2048.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_2048 : ledger2048.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_2048 : ledger2048.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader2048 : ledger2048.searchHeader ranks2048=true :=
  ledger2048.header_of_parts ranks2048 checkedSlots2048
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger2048.rawTestPair ranks2048 u)) pairs0_2048 pairs1_2048 pairs2_2048 pairs3_2048 pairs4_2048 pairs5_2048 pairs6_2048 pairs7_2048)
    (PriceSearch.PriceLedger.sixteen (p:=ledger2048.tailWindow) tail_0_2048 tail_1_2048 tail_2_2048 tail_3_2048 tail_4_2048 tail_5_2048 tail_6_2048 tail_7_2048 tail_8_2048 tail_9_2048 tail_10_2048 tail_11_2048 tail_12_2048 tail_13_2048 tail_14_2048 tail_15_2048)

theorem covered2048 : ledger2048.Certificate :=
  ledger2048.certificate_search ranks2048 checkedHeader2048 (by decide +kernel)

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_2953 : ledger2953.sortedSlot ranks2953 0=true :=
  by decide +kernel

private theorem ordered_1_2953 : ledger2953.sortedSlot ranks2953 1=true :=
  by decide +kernel

private theorem ordered_2_2953 : ledger2953.sortedSlot ranks2953 2=true :=
  by decide +kernel

private theorem ordered_3_2953 : ledger2953.sortedSlot ranks2953 3=true :=
  by decide +kernel

private theorem ordered_4_2953 : ledger2953.sortedSlot ranks2953 4=true :=
  by decide +kernel

private theorem ordered_5_2953 : ledger2953.sortedSlot ranks2953 5=true :=
  by decide +kernel

private theorem ordered_6_2953 : ledger2953.sortedSlot ranks2953 6=true :=
  by decide +kernel

private theorem ordered_7_2953 : ledger2953.sortedSlot ranks2953 7=true :=
  by decide +kernel

private theorem names_0_2953 : ledger2953.coveredSlot ranks2953 0=true :=
  by decide +kernel

private theorem names_1_2953 : ledger2953.coveredSlot ranks2953 1=true :=
  by decide +kernel

private theorem names_2_2953 : ledger2953.coveredSlot ranks2953 2=true :=
  by decide +kernel

private theorem names_3_2953 : ledger2953.coveredSlot ranks2953 3=true :=
  by decide +kernel

private theorem names_4_2953 : ledger2953.coveredSlot ranks2953 4=true :=
  by decide +kernel

private theorem names_5_2953 : ledger2953.coveredSlot ranks2953 5=true :=
  by decide +kernel

private theorem names_6_2953 : ledger2953.coveredSlot ranks2953 6=true :=
  by decide +kernel

private theorem names_7_2953 : ledger2953.coveredSlot ranks2953 7=true :=
  by decide +kernel

private theorem checkedSlots2953 : ledger2953.slotChecks ranks2953=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2953.sortedSlot ranks2953 u && ledger2953.coveredSlot ranks2953 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2953,names_0_2953⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2953,names_1_2953⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2953,names_2_2953⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2953,names_3_2953⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2953,names_4_2953⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2953,names_5_2953⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2953,names_6_2953⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2953,names_7_2953⟩)

private theorem pairs0_2953 : (List.finRange 8).all (ledger2953.rawTestPair ranks2953 0)=true :=
  by decide +kernel

private theorem pairs1_2953 : (List.finRange 8).all (ledger2953.rawTestPair ranks2953 1)=true :=
  by decide +kernel

private theorem pair2_3_2953 : ledger2953.rawTestPair ranks2953 2 3=true :=
  by decide +kernel

private theorem pair2_4_2953 : ledger2953.rawTestPair ranks2953 2 4=true :=
  by decide +kernel

private theorem pair2_5_2953 : ledger2953.rawTestPair ranks2953 2 5=true :=
  by decide +kernel

private theorem pair2_6_2953 : ledger2953.rawTestPair ranks2953 2 6=true :=
  by decide +kernel

private theorem pair2_7_2953 : ledger2953.rawTestPair ranks2953 2 7=true :=
  by decide +kernel

private theorem pairs2_2953 : (List.finRange 8).all (ledger2953.rawTestPair ranks2953 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger2953.rawTestPair ranks2953 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_2953 pair2_4_2953 pair2_5_2953 pair2_6_2953 pair2_7_2953

private theorem pairs3_2953 : (List.finRange 8).all (ledger2953.rawTestPair ranks2953 3)=true :=
  by decide +kernel

private theorem pairs4_2953 : (List.finRange 8).all (ledger2953.rawTestPair ranks2953 4)=true :=
  by decide +kernel

private theorem pairs5_2953 : (List.finRange 8).all (ledger2953.rawTestPair ranks2953 5)=true :=
  by decide +kernel

private theorem pairs6_2953 : (List.finRange 8).all (ledger2953.rawTestPair ranks2953 6)=true :=
  by decide +kernel

private theorem pairs7_2953 : (List.finRange 8).all (ledger2953.rawTestPair ranks2953 7)=true :=
  by decide +kernel

private theorem tail_0_2953 : ledger2953.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_2953 : ledger2953.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_2953 : ledger2953.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_2953 : ledger2953.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_2953 : ledger2953.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_2953 : ledger2953.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_2953 : ledger2953.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_2953 : ledger2953.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_2953 : ledger2953.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_2953 : ledger2953.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_2953 : ledger2953.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_2953 : ledger2953.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_2953 : ledger2953.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_2953 : ledger2953.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_2953 : ledger2953.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_2953 : ledger2953.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader2953 : ledger2953.searchHeader ranks2953=true :=
  ledger2953.header_of_parts ranks2953 checkedSlots2953
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger2953.rawTestPair ranks2953 u)) pairs0_2953 pairs1_2953 pairs2_2953 pairs3_2953 pairs4_2953 pairs5_2953 pairs6_2953 pairs7_2953)
    (PriceSearch.PriceLedger.sixteen (p:=ledger2953.tailWindow) tail_0_2953 tail_1_2953 tail_2_2953 tail_3_2953 tail_4_2953 tail_5_2953 tail_6_2953 tail_7_2953 tail_8_2953 tail_9_2953 tail_10_2953 tail_11_2953 tail_12_2953 tail_13_2953 tail_14_2953 tail_15_2953)

private def state2953_0000 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,5),(1,0,1),(3,0,2)],[0,2,4,5,6],695353344⟩

private theorem verified2953_0000 : state2953_0000.Tested ledger2953 ranks2953 :=
  by decide +kernel

private def state2953_0001 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,5),(1,0,1)],[0,2,3,4,5,6],462618624⟩

private def saved2953_0001 : PriceSearch.Saved ledger2953 ranks2953 :=
  PriceSearch.Saved.insert state2953_0000 verified2953_0000 (
    PriceSearch.Saved.empty ledger2953 ranks2953)

private theorem verified2953_0001 : state2953_0001.Tested ledger2953 ranks2953 :=
  saved2953_0001.completes state2953_0001 (by decide +kernel)

private def state2953_0002 : PriceSearch.SearchPosition := ⟨4,10,[(7,0,4),(1,0,1),(0,1,2),(5,0,3)],[2,3,4,6],916045824⟩

private theorem verified2953_0002 : state2953_0002.Tested ledger2953 ranks2953 :=
  by decide +kernel

private def state2953_0003 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,4),(1,0,1),(0,1,2)],[2,3,4,5,6],714866688⟩

private def saved2953_0003 : PriceSearch.Saved ledger2953 ranks2953 :=
  PriceSearch.Saved.insert state2953_0002 verified2953_0002 (
    PriceSearch.Saved.empty ledger2953 ranks2953)

private theorem verified2953_0003 : state2953_0003.Tested ledger2953 ranks2953 :=
  saved2953_0003.completes state2953_0003 (by decide +kernel)

private def state2953_0004 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,4),(1,0,1),(0,1,8)],[2,3,4,5,6],662175744⟩

private theorem verified2953_0004 : state2953_0004.Tested ledger2953 ranks2953 :=
  by decide +kernel

private def state2953_0005 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,4),(1,0,1),(0,1,7)],[2,3,4,5,6],659226624⟩

private theorem verified2953_0005 : state2953_0005.Tested ledger2953 ranks2953 :=
  by decide +kernel

private def state2953_0006 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,4),(1,0,1),(0,1,6)],[2,3,4,5,6],657260544⟩

private theorem verified2953_0006 : state2953_0006.Tested ledger2953 ranks2953 :=
  by decide +kernel

private def state2953_0007 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,4),(1,0,1),(0,1,3)],[2,3,4,5,6],652836864⟩

private theorem verified2953_0007 : state2953_0007.Tested ledger2953 ranks2953 :=
  by decide +kernel

private def state2953_0008 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,4),(1,0,1)],[0,2,3,4,5,6],483852288⟩

private def saved2953_0008 : PriceSearch.Saved ledger2953 ranks2953 :=
  PriceSearch.Saved.insert state2953_0003 verified2953_0003 (
    PriceSearch.Saved.insert state2953_0004 verified2953_0004 (
    PriceSearch.Saved.insert state2953_0005 verified2953_0005 (
    PriceSearch.Saved.insert state2953_0006 verified2953_0006 (
    PriceSearch.Saved.insert state2953_0007 verified2953_0007 (
    PriceSearch.Saved.empty ledger2953 ranks2953)))))

private theorem verified2953_0008 : state2953_0008.Tested ledger2953 ranks2953 :=
  saved2953_0008.completes state2953_0008 (by decide +kernel)

private def state2953_0009 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,5)],[0,1,2,3,4,5,6],246423552⟩

private def saved2953_0009 : PriceSearch.Saved ledger2953 ranks2953 :=
  PriceSearch.Saved.insert state2953_0001 verified2953_0001 (
    PriceSearch.Saved.empty ledger2953 ranks2953)

private theorem verified2953_0009 : state2953_0009.Tested ledger2953 ranks2953 :=
  saved2953_0009.completes state2953_0009 (by decide +kernel)

private def state2953_0010 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,7)],[0,1,2,3,4,5,6],221011968⟩

private theorem verified2953_0010 : state2953_0010.Tested ledger2953 ranks2953 :=
  by decide +kernel

private def state2953_0011 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,4)],[0,1,2,3,4,5,6],234774528⟩

private def saved2953_0011 : PriceSearch.Saved ledger2953 ranks2953 :=
  PriceSearch.Saved.insert state2953_0008 verified2953_0008 (
    PriceSearch.Saved.empty ledger2953 ranks2953)

private theorem verified2953_0011 : state2953_0011.Tested ledger2953 ranks2953 :=
  saved2953_0011.completes state2953_0011 (by decide +kernel)

private def state2953_0012 : PriceSearch.SearchPosition := ⟨7,11,[(7,0,10)],[0,1,2,3,4,5,6],214315008⟩

private theorem verified2953_0012 : state2953_0012.Tested ledger2953 ranks2953 :=
  by decide +kernel

private def state2953_0013 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,2)],[0,1,2,3,4,5,6],212840448⟩

private theorem verified2953_0013 : state2953_0013.Tested ledger2953 ranks2953 :=
  by decide +kernel

private def state2953_0014 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,3)],[0,1,2,3,4,5,6],212840448⟩

private theorem verified2953_0014 : state2953_0014.Tested ledger2953 ranks2953 :=
  by decide +kernel

private def state2953_0015 : PriceSearch.SearchPosition := ledger2953.rootPosition

private def saved2953_0015 : PriceSearch.Saved ledger2953 ranks2953 :=
  PriceSearch.Saved.insert state2953_0009 verified2953_0009 (
    PriceSearch.Saved.insert state2953_0010 verified2953_0010 (
    PriceSearch.Saved.insert state2953_0011 verified2953_0011 (
    PriceSearch.Saved.insert state2953_0012 verified2953_0012 (
    PriceSearch.Saved.insert state2953_0013 verified2953_0013 (
    PriceSearch.Saved.insert state2953_0014 verified2953_0014 (
    PriceSearch.Saved.empty ledger2953 ranks2953))))))

private theorem verified2953_0015 : state2953_0015.Tested ledger2953 ranks2953 :=
  saved2953_0015.completes state2953_0015 (by decide +kernel)

theorem covered2953 : ledger2953.Certificate :=
  ledger2953.certificate_search ranks2953 checkedHeader2953 verified2953_0015

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_2965 : ledger2965.sortedSlot ranks2965 0=true :=
  by decide +kernel

private theorem ordered_1_2965 : ledger2965.sortedSlot ranks2965 1=true :=
  by decide +kernel

private theorem ordered_2_2965 : ledger2965.sortedSlot ranks2965 2=true :=
  by decide +kernel

private theorem ordered_3_2965 : ledger2965.sortedSlot ranks2965 3=true :=
  by decide +kernel

private theorem ordered_4_2965 : ledger2965.sortedSlot ranks2965 4=true :=
  by decide +kernel

private theorem ordered_5_2965 : ledger2965.sortedSlot ranks2965 5=true :=
  by decide +kernel

private theorem ordered_6_2965 : ledger2965.sortedSlot ranks2965 6=true :=
  by decide +kernel

private theorem ordered_7_2965 : ledger2965.sortedSlot ranks2965 7=true :=
  by decide +kernel

private theorem names_0_2965 : ledger2965.coveredSlot ranks2965 0=true :=
  by decide +kernel

private theorem names_1_2965 : ledger2965.coveredSlot ranks2965 1=true :=
  by decide +kernel

private theorem names_2_2965 : ledger2965.coveredSlot ranks2965 2=true :=
  by decide +kernel

private theorem names_3_2965 : ledger2965.coveredSlot ranks2965 3=true :=
  by decide +kernel

private theorem names_4_2965 : ledger2965.coveredSlot ranks2965 4=true :=
  by decide +kernel

private theorem names_5_2965 : ledger2965.coveredSlot ranks2965 5=true :=
  by decide +kernel

private theorem names_6_2965 : ledger2965.coveredSlot ranks2965 6=true :=
  by decide +kernel

private theorem names_7_2965 : ledger2965.coveredSlot ranks2965 7=true :=
  by decide +kernel

private theorem checkedSlots2965 : ledger2965.slotChecks ranks2965=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2965.sortedSlot ranks2965 u && ledger2965.coveredSlot ranks2965 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2965,names_0_2965⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2965,names_1_2965⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2965,names_2_2965⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2965,names_3_2965⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2965,names_4_2965⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2965,names_5_2965⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2965,names_6_2965⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2965,names_7_2965⟩)

private theorem pair0_1_2965 : ledger2965.rawTestPair ranks2965 0 1=true :=
  by decide +kernel

private theorem pair0_2_2965 : ledger2965.rawTestPair ranks2965 0 2=true :=
  by decide +kernel

private theorem pair0_4_2965 : ledger2965.rawTestPair ranks2965 0 4=true :=
  by decide +kernel

private theorem pair0_5_2965 : ledger2965.rawTestPair ranks2965 0 5=true :=
  by decide +kernel

private theorem pair0_6_2965 : ledger2965.rawTestPair ranks2965 0 6=true :=
  by decide +kernel

private theorem pair0_7_2965 : ledger2965.rawTestPair ranks2965 0 7=true :=
  by decide +kernel

private theorem pairs0_2965 : (List.finRange 8).all (ledger2965.rawTestPair ranks2965 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger2965.rawTestPair ranks2965 0)
    (by decide +kernel) pair0_1_2965 pair0_2_2965 (by decide +kernel) pair0_4_2965 pair0_5_2965 pair0_6_2965 pair0_7_2965

private theorem pairs1_2965 : (List.finRange 8).all (ledger2965.rawTestPair ranks2965 1)=true :=
  by decide +kernel

private theorem pairs2_2965 : (List.finRange 8).all (ledger2965.rawTestPair ranks2965 2)=true :=
  by decide +kernel

private theorem pairs3_2965 : (List.finRange 8).all (ledger2965.rawTestPair ranks2965 3)=true :=
  by decide +kernel

private theorem pairs4_2965 : (List.finRange 8).all (ledger2965.rawTestPair ranks2965 4)=true :=
  by decide +kernel

private theorem pairs5_2965 : (List.finRange 8).all (ledger2965.rawTestPair ranks2965 5)=true :=
  by decide +kernel

private theorem pairs6_2965 : (List.finRange 8).all (ledger2965.rawTestPair ranks2965 6)=true :=
  by decide +kernel

private theorem pairs7_2965 : (List.finRange 8).all (ledger2965.rawTestPair ranks2965 7)=true :=
  by decide +kernel

private theorem tail_0_2965 : ledger2965.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_2965 : ledger2965.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_2965 : ledger2965.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_2965 : ledger2965.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_2965 : ledger2965.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_2965 : ledger2965.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_2965 : ledger2965.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_2965 : ledger2965.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_2965 : ledger2965.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_2965 : ledger2965.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_2965 : ledger2965.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_2965 : ledger2965.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_2965 : ledger2965.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_2965 : ledger2965.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_2965 : ledger2965.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_2965 : ledger2965.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader2965 : ledger2965.searchHeader ranks2965=true :=
  ledger2965.header_of_parts ranks2965 checkedSlots2965
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger2965.rawTestPair ranks2965 u)) pairs0_2965 pairs1_2965 pairs2_2965 pairs3_2965 pairs4_2965 pairs5_2965 pairs6_2965 pairs7_2965)
    (PriceSearch.PriceLedger.sixteen (p:=ledger2965.tailWindow) tail_0_2965 tail_1_2965 tail_2_2965 tail_3_2965 tail_4_2965 tail_5_2965 tail_6_2965 tail_7_2965 tail_8_2965 tail_9_2965 tail_10_2965 tail_11_2965 tail_12_2965 tail_13_2965 tail_14_2965 tail_15_2965)

private def state2965_0000 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(2,1,2),(5,0,5)],[0,1,4,6,7],710049792⟩

private theorem verified2965_0000 : state2965_0000.Tested ledger2965 ranks2965 :=
  by decide +kernel

private def state2965_0001 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(2,1,3),(1,0,3),(4,1,4)],[0,5,6,7],930029568⟩

private theorem verified2965_0001 : state2965_0001.Tested ledger2965 ranks2965 :=
  by decide +kernel

private def state2965_0002 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(2,1,3),(1,0,3),(4,1,9)],[0,5,6,7],879341568⟩

private theorem verified2965_0002 : state2965_0002.Tested ledger2965 ranks2965 :=
  by decide +kernel

private def state2965_0003 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(2,1,3),(1,0,2),(5,0,5),(4,1,4)],[0,6,7],1125285888⟩

private theorem verified2965_0003 : state2965_0003.Tested ledger2965 ranks2965 :=
  by decide +kernel

private def state2965_0004 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(2,1,3),(1,0,2),(5,0,5)],[0,4,6,7],934182912⟩

private def saved2965_0004 : PriceSearch.Saved ledger2965 ranks2965 :=
  PriceSearch.Saved.insert state2965_0003 verified2965_0003 (
    PriceSearch.Saved.empty ledger2965 ranks2965)

private theorem verified2965_0004 : state2965_0004.Tested ledger2965 ranks2965 :=
  saved2965_0004.completes state2965_0004 (by decide +kernel)

private def state2965_0005 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(2,1,3),(1,0,2),(5,0,9)],[0,4,6,7],883826688⟩

private theorem verified2965_0005 : state2965_0005.Tested ledger2965 ranks2965 :=
  by decide +kernel

private def state2965_0006 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(2,1,3),(1,0,2)],[0,4,5,6,7],700612608⟩

private def saved2965_0006 : PriceSearch.Saved ledger2965 ranks2965 :=
  PriceSearch.Saved.insert state2965_0004 verified2965_0004 (
    PriceSearch.Saved.insert state2965_0005 verified2965_0005 (
    PriceSearch.Saved.empty ledger2965 ranks2965))

private theorem verified2965_0006 : state2965_0006.Tested ledger2965 ranks2965 :=
  saved2965_0006.completes state2965_0006 (by decide +kernel)

private def state2965_0007 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(2,1,3),(1,0,3)],[0,4,5,6,7],694714368⟩

private def saved2965_0007 : PriceSearch.Saved ledger2965 ranks2965 :=
  PriceSearch.Saved.insert state2965_0001 verified2965_0001 (
    PriceSearch.Saved.insert state2965_0002 verified2965_0002 (
    PriceSearch.Saved.empty ledger2965 ranks2965))

private theorem verified2965_0007 : state2965_0007.Tested ledger2965 ranks2965 :=
  saved2965_0007.completes state2965_0007 (by decide +kernel)

private def state2965_0008 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,3),(1,0,9)],[0,4,5,6,7],661291008⟩

private theorem verified2965_0008 : state2965_0008.Tested ledger2965 ranks2965 :=
  by decide +kernel

private def state2965_0009 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(2,1,3),(1,0,6)],[0,4,5,6,7],663257088⟩

private theorem verified2965_0009 : state2965_0009.Tested ledger2965 ranks2965 :=
  by decide +kernel

private def state2965_0010 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(2,1,3),(1,0,7)],[0,4,5,6,7],655392768⟩

private theorem verified2965_0010 : state2965_0010.Tested ledger2965 ranks2965 :=
  by decide +kernel

private def state2965_0011 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(2,1,3),(1,0,8)],[0,4,5,6,7],655392768⟩

private theorem verified2965_0011 : state2965_0011.Tested ledger2965 ranks2965 :=
  by decide +kernel

private def state2965_0012 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(2,1,3),(1,0,4)],[0,4,5,6,7],657358848⟩

private theorem verified2965_0012 : state2965_0012.Tested ledger2965 ranks2965 :=
  by decide +kernel

private def state2965_0013 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,9),(1,0,2)],[0,4,5,6,7],659324928⟩

private theorem verified2965_0013 : state2965_0013.Tested ledger2965 ranks2965 :=
  by decide +kernel

private def state2965_0014 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,9),(1,0,3)],[0,4,5,6,7],657211392⟩

private theorem verified2965_0014 : state2965_0014.Tested ledger2965 ranks2965 :=
  by decide +kernel

private def state2965_0015 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(2,1,4),(1,0,2)],[0,4,5,6,7],655392768⟩

private theorem verified2965_0015 : state2965_0015.Tested ledger2965 ranks2965 :=
  by decide +kernel

private def state2965_0016 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(2,1,5),(1,0,2)],[0,4,5,6,7],655392768⟩

private theorem verified2965_0016 : state2965_0016.Tested ledger2965 ranks2965 :=
  by decide +kernel

private def state2965_0017 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(2,1,7),(1,0,3)],[0,4,5,6,7],651460608⟩

private theorem verified2965_0017 : state2965_0017.Tested ledger2965 ranks2965 :=
  by decide +kernel

private def state2965_0018 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(2,1,8),(1,0,3)],[0,4,5,6,7],651460608⟩

private theorem verified2965_0018 : state2965_0018.Tested ledger2965 ranks2965 :=
  by decide +kernel

private def state2965_0019 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(2,1,4)],[0,1,4,5,6,7],439123968⟩

private def saved2965_0019 : PriceSearch.Saved ledger2965 ranks2965 :=
  PriceSearch.Saved.insert state2965_0015 verified2965_0015 (
    PriceSearch.Saved.empty ledger2965 ranks2965)

private theorem verified2965_0019 : state2965_0019.Tested ledger2965 ranks2965 :=
  saved2965_0019.completes state2965_0019 (by decide +kernel)

private def state2965_0020 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(2,1,8)],[0,1,4,5,6,7],437157888⟩

private def saved2965_0020 : PriceSearch.Saved ledger2965 ranks2965 :=
  PriceSearch.Saved.insert state2965_0018 verified2965_0018 (
    PriceSearch.Saved.empty ledger2965 ranks2965)

private theorem verified2965_0020 : state2965_0020.Tested ledger2965 ranks2965 :=
  saved2965_0020.completes state2965_0020 (by decide +kernel)

private def state2965_0021 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(2,1,7)],[0,1,4,5,6,7],437157888⟩

private def saved2965_0021 : PriceSearch.Saved ledger2965 ranks2965 :=
  PriceSearch.Saved.insert state2965_0017 verified2965_0017 (
    PriceSearch.Saved.empty ledger2965 ranks2965)

private theorem verified2965_0021 : state2965_0021.Tested ledger2965 ranks2965 :=
  saved2965_0021.completes state2965_0021 (by decide +kernel)

private def state2965_0022 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(2,1,5)],[0,1,4,5,6,7],439123968⟩

private def saved2965_0022 : PriceSearch.Saved ledger2965 ranks2965 :=
  PriceSearch.Saved.insert state2965_0016 verified2965_0016 (
    PriceSearch.Saved.empty ledger2965 ranks2965)

private theorem verified2965_0022 : state2965_0022.Tested ledger2965 ranks2965 :=
  saved2965_0022.completes state2965_0022 (by decide +kernel)

private def state2965_0023 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(2,1,3)],[0,1,4,5,6,7],482967552⟩

private def saved2965_0023 : PriceSearch.Saved ledger2965 ranks2965 :=
  PriceSearch.Saved.insert state2965_0006 verified2965_0006 (
    PriceSearch.Saved.insert state2965_0007 verified2965_0007 (
    PriceSearch.Saved.insert state2965_0008 verified2965_0008 (
    PriceSearch.Saved.insert state2965_0009 verified2965_0009 (
    PriceSearch.Saved.insert state2965_0010 verified2965_0010 (
    PriceSearch.Saved.insert state2965_0011 verified2965_0011 (
    PriceSearch.Saved.insert state2965_0012 verified2965_0012 (
    PriceSearch.Saved.empty ledger2965 ranks2965)))))))

private theorem verified2965_0023 : state2965_0023.Tested ledger2965 ranks2965 :=
  saved2965_0023.completes state2965_0023 (by decide +kernel)

private def state2965_0024 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,9)],[0,1,4,5,6,7],443056128⟩

private def saved2965_0024 : PriceSearch.Saved ledger2965 ranks2965 :=
  PriceSearch.Saved.insert state2965_0013 verified2965_0013 (
    PriceSearch.Saved.insert state2965_0014 verified2965_0014 (
    PriceSearch.Saved.empty ledger2965 ranks2965))

private theorem verified2965_0024 : state2965_0024.Tested ledger2965 ranks2965 :=
  saved2965_0024.completes state2965_0024 (by decide +kernel)

private def state2965_0025 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(2,1,6)],[0,1,4,5,6,7],445022208⟩

private theorem verified2965_0025 : state2965_0025.Tested ledger2965 ranks2965 :=
  by decide +kernel

private def state2965_0026 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(2,1,2)],[0,1,4,5,6,7],473628672⟩

private def saved2965_0026 : PriceSearch.Saved ledger2965 ranks2965 :=
  PriceSearch.Saved.insert state2965_0000 verified2965_0000 (
    PriceSearch.Saved.empty ledger2965 ranks2965)

private theorem verified2965_0026 : state2965_0026.Tested ledger2965 ranks2965 :=
  saved2965_0026.completes state2965_0026 (by decide +kernel)

private def state2965_0027 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],261292032⟩

private def saved2965_0027 : PriceSearch.Saved ledger2965 ranks2965 :=
  PriceSearch.Saved.insert state2965_0019 verified2965_0019 (
    PriceSearch.Saved.insert state2965_0020 verified2965_0020 (
    PriceSearch.Saved.insert state2965_0021 verified2965_0021 (
    PriceSearch.Saved.insert state2965_0022 verified2965_0022 (
    PriceSearch.Saved.insert state2965_0023 verified2965_0023 (
    PriceSearch.Saved.insert state2965_0024 verified2965_0024 (
    PriceSearch.Saved.insert state2965_0025 verified2965_0025 (
    PriceSearch.Saved.insert state2965_0026 verified2965_0026 (
    PriceSearch.Saved.empty ledger2965 ranks2965))))))))

private theorem verified2965_0027 : state2965_0027.Tested ledger2965 ranks2965 :=
  saved2965_0027.completes state2965_0027 (by decide +kernel)

private def state2965_0028 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,6)],[0,1,2,4,5,6,7],179601408⟩

private theorem verified2965_0028 : state2965_0028.Tested ledger2965 ranks2965 :=
  by decide +kernel

private def state2965_0029 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,3)],[0,1,2,4,5,6,7],177635328⟩

private theorem verified2965_0029 : state2965_0029.Tested ledger2965 ranks2965 :=
  by decide +kernel

private def state2965_0030 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,2)],[0,1,2,4,5,6,7],175669248⟩

private theorem verified2965_0030 : state2965_0030.Tested ledger2965 ranks2965 :=
  by decide +kernel

private def state2965_0031 : PriceSearch.SearchPosition := ledger2965.rootPosition

private def saved2965_0031 : PriceSearch.Saved ledger2965 ranks2965 :=
  PriceSearch.Saved.insert state2965_0027 verified2965_0027 (
    PriceSearch.Saved.insert state2965_0028 verified2965_0028 (
    PriceSearch.Saved.insert state2965_0029 verified2965_0029 (
    PriceSearch.Saved.insert state2965_0030 verified2965_0030 (
    PriceSearch.Saved.empty ledger2965 ranks2965))))

private theorem verified2965_0031 : state2965_0031.Tested ledger2965 ranks2965 :=
  saved2965_0031.completes state2965_0031 (by decide +kernel)

theorem covered2965 : ledger2965.Certificate :=
  ledger2965.certificate_search ranks2965 checkedHeader2965 verified2965_0031

end Levine.BookPair.PriceChecks
