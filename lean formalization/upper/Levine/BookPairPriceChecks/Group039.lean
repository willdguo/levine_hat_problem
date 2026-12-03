import Levine.BookPairPriceData.Part061
import Levine.BookPairPriceData.Part063
import Levine.BookPairPriceRankData.Part061
import Levine.BookPairPriceRankData.Part063
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_6127 : ledger6127.sortedSlot ranks6127 0=true :=
  by decide +kernel

private theorem ordered_1_6127 : ledger6127.sortedSlot ranks6127 1=true :=
  by decide +kernel

private theorem ordered_2_6127 : ledger6127.sortedSlot ranks6127 2=true :=
  by decide +kernel

private theorem ordered_3_6127 : ledger6127.sortedSlot ranks6127 3=true :=
  by decide +kernel

private theorem ordered_4_6127 : ledger6127.sortedSlot ranks6127 4=true :=
  by decide +kernel

private theorem ordered_5_6127 : ledger6127.sortedSlot ranks6127 5=true :=
  by decide +kernel

private theorem ordered_6_6127 : ledger6127.sortedSlot ranks6127 6=true :=
  by decide +kernel

private theorem ordered_7_6127 : ledger6127.sortedSlot ranks6127 7=true :=
  by decide +kernel

private theorem names_0_6127 : ledger6127.coveredSlot ranks6127 0=true :=
  by decide +kernel

private theorem names_1_6127 : ledger6127.coveredSlot ranks6127 1=true :=
  by decide +kernel

private theorem names_2_6127 : ledger6127.coveredSlot ranks6127 2=true :=
  by decide +kernel

private theorem names_3_6127 : ledger6127.coveredSlot ranks6127 3=true :=
  by decide +kernel

private theorem names_4_6127 : ledger6127.coveredSlot ranks6127 4=true :=
  by decide +kernel

private theorem names_5_6127 : ledger6127.coveredSlot ranks6127 5=true :=
  by decide +kernel

private theorem names_6_6127 : ledger6127.coveredSlot ranks6127 6=true :=
  by decide +kernel

private theorem names_7_6127 : ledger6127.coveredSlot ranks6127 7=true :=
  by decide +kernel

private theorem checkedSlots6127 : ledger6127.slotChecks ranks6127=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger6127.sortedSlot ranks6127 u && ledger6127.coveredSlot ranks6127 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_6127,names_0_6127⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_6127,names_1_6127⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_6127,names_2_6127⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_6127,names_3_6127⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_6127,names_4_6127⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_6127,names_5_6127⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_6127,names_6_6127⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_6127,names_7_6127⟩)

private theorem pair0_1_6127 : ledger6127.rawTestPair ranks6127 0 1=true :=
  by decide +kernel

private theorem pair0_2_6127 : ledger6127.rawTestPair ranks6127 0 2=true :=
  by decide +kernel

private theorem pair0_3_6127 : ledger6127.rawTestPair ranks6127 0 3=true :=
  by decide +kernel

private theorem pair0_4_6127 : ledger6127.rawTestPair ranks6127 0 4=true :=
  by decide +kernel

private theorem pair0_5_6127 : ledger6127.rawTestPair ranks6127 0 5=true :=
  by decide +kernel

private theorem pair0_6_6127 : ledger6127.rawTestPair ranks6127 0 6=true :=
  by decide +kernel

private theorem pair0_7_6127 : ledger6127.rawTestPair ranks6127 0 7=true :=
  by decide +kernel

private theorem pairs0_6127 : (List.finRange 8).all (ledger6127.rawTestPair ranks6127 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger6127.rawTestPair ranks6127 0)
    (by decide +kernel) pair0_1_6127 pair0_2_6127 pair0_3_6127 pair0_4_6127 pair0_5_6127 pair0_6_6127 pair0_7_6127

private theorem pairs1_6127 : (List.finRange 8).all (ledger6127.rawTestPair ranks6127 1)=true :=
  by decide +kernel

private theorem pairs2_6127 : (List.finRange 8).all (ledger6127.rawTestPair ranks6127 2)=true :=
  by decide +kernel

private theorem pairs3_6127 : (List.finRange 8).all (ledger6127.rawTestPair ranks6127 3)=true :=
  by decide +kernel

private theorem pairs4_6127 : (List.finRange 8).all (ledger6127.rawTestPair ranks6127 4)=true :=
  by decide +kernel

private theorem pairs5_6127 : (List.finRange 8).all (ledger6127.rawTestPair ranks6127 5)=true :=
  by decide +kernel

private theorem pairs6_6127 : (List.finRange 8).all (ledger6127.rawTestPair ranks6127 6)=true :=
  by decide +kernel

private theorem pairs7_6127 : (List.finRange 8).all (ledger6127.rawTestPair ranks6127 7)=true :=
  by decide +kernel

private theorem tail_0_6127 : ledger6127.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_6127 : ledger6127.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_6127 : ledger6127.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_6127 : ledger6127.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_6127 : ledger6127.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_6127 : ledger6127.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_6127 : ledger6127.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_6127 : ledger6127.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_6127 : ledger6127.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_6127 : ledger6127.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_6127 : ledger6127.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_6127 : ledger6127.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_6127 : ledger6127.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_6127 : ledger6127.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_6127 : ledger6127.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_6127 : ledger6127.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader6127 : ledger6127.searchHeader ranks6127=true :=
  ledger6127.header_of_parts ranks6127 checkedSlots6127
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger6127.rawTestPair ranks6127 u)) pairs0_6127 pairs1_6127 pairs2_6127 pairs3_6127 pairs4_6127 pairs5_6127 pairs6_6127 pairs7_6127)
    (PriceSearch.PriceLedger.sixteen (p:=ledger6127.tailWindow) tail_0_6127 tail_1_6127 tail_2_6127 tail_3_6127 tail_4_6127 tail_5_6127 tail_6_6127 tail_7_6127 tail_8_6127 tail_9_6127 tail_10_6127 tail_11_6127 tail_12_6127 tail_13_6127 tail_14_6127 tail_15_6127)

theorem covered6127 : ledger6127.Certificate :=
  ledger6127.certificate_search ranks6127 checkedHeader6127 (by decide +kernel)

private theorem ordered_0_6113 : ledger6113.sortedSlot ranks6113 0=true :=
  by decide +kernel

private theorem ordered_1_6113 : ledger6113.sortedSlot ranks6113 1=true :=
  by decide +kernel

private theorem ordered_2_6113 : ledger6113.sortedSlot ranks6113 2=true :=
  by decide +kernel

private theorem ordered_3_6113 : ledger6113.sortedSlot ranks6113 3=true :=
  by decide +kernel

private theorem ordered_4_6113 : ledger6113.sortedSlot ranks6113 4=true :=
  by decide +kernel

private theorem ordered_5_6113 : ledger6113.sortedSlot ranks6113 5=true :=
  by decide +kernel

private theorem ordered_6_6113 : ledger6113.sortedSlot ranks6113 6=true :=
  by decide +kernel

private theorem ordered_7_6113 : ledger6113.sortedSlot ranks6113 7=true :=
  by decide +kernel

private theorem names_0_6113 : ledger6113.coveredSlot ranks6113 0=true :=
  by decide +kernel

private theorem names_1_6113 : ledger6113.coveredSlot ranks6113 1=true :=
  by decide +kernel

private theorem names_2_6113 : ledger6113.coveredSlot ranks6113 2=true :=
  by decide +kernel

private theorem names_3_6113 : ledger6113.coveredSlot ranks6113 3=true :=
  by decide +kernel

private theorem names_4_6113 : ledger6113.coveredSlot ranks6113 4=true :=
  by decide +kernel

private theorem names_5_6113 : ledger6113.coveredSlot ranks6113 5=true :=
  by decide +kernel

private theorem names_6_6113 : ledger6113.coveredSlot ranks6113 6=true :=
  by decide +kernel

private theorem names_7_6113 : ledger6113.coveredSlot ranks6113 7=true :=
  by decide +kernel

private theorem checkedSlots6113 : ledger6113.slotChecks ranks6113=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger6113.sortedSlot ranks6113 u && ledger6113.coveredSlot ranks6113 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_6113,names_0_6113⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_6113,names_1_6113⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_6113,names_2_6113⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_6113,names_3_6113⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_6113,names_4_6113⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_6113,names_5_6113⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_6113,names_6_6113⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_6113,names_7_6113⟩)

private theorem pair0_1_6113 : ledger6113.rawTestPair ranks6113 0 1=true :=
  by decide +kernel

private theorem pair0_2_6113 : ledger6113.rawTestPair ranks6113 0 2=true :=
  by decide +kernel

private theorem pair0_3_6113 : ledger6113.rawTestPair ranks6113 0 3=true :=
  by decide +kernel

private theorem pair0_4_6113 : ledger6113.rawTestPair ranks6113 0 4=true :=
  by decide +kernel

private theorem pair0_5_6113 : ledger6113.rawTestPair ranks6113 0 5=true :=
  by decide +kernel

private theorem pair0_6_6113 : ledger6113.rawTestPair ranks6113 0 6=true :=
  by decide +kernel

private theorem pair0_7_6113 : ledger6113.rawTestPair ranks6113 0 7=true :=
  by decide +kernel

private theorem pairs0_6113 : (List.finRange 8).all (ledger6113.rawTestPair ranks6113 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger6113.rawTestPair ranks6113 0)
    (by decide +kernel) pair0_1_6113 pair0_2_6113 pair0_3_6113 pair0_4_6113 pair0_5_6113 pair0_6_6113 pair0_7_6113

private theorem pairs1_6113 : (List.finRange 8).all (ledger6113.rawTestPair ranks6113 1)=true :=
  by decide +kernel

private theorem pairs2_6113 : (List.finRange 8).all (ledger6113.rawTestPair ranks6113 2)=true :=
  by decide +kernel

private theorem pairs3_6113 : (List.finRange 8).all (ledger6113.rawTestPair ranks6113 3)=true :=
  by decide +kernel

private theorem pairs4_6113 : (List.finRange 8).all (ledger6113.rawTestPair ranks6113 4)=true :=
  by decide +kernel

private theorem pairs5_6113 : (List.finRange 8).all (ledger6113.rawTestPair ranks6113 5)=true :=
  by decide +kernel

private theorem pairs6_6113 : (List.finRange 8).all (ledger6113.rawTestPair ranks6113 6)=true :=
  by decide +kernel

private theorem pairs7_6113 : (List.finRange 8).all (ledger6113.rawTestPair ranks6113 7)=true :=
  by decide +kernel

private theorem tail_0_6113 : ledger6113.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_6113 : ledger6113.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_6113 : ledger6113.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_6113 : ledger6113.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_6113 : ledger6113.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_6113 : ledger6113.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_6113 : ledger6113.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_6113 : ledger6113.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_6113 : ledger6113.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_6113 : ledger6113.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_6113 : ledger6113.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_6113 : ledger6113.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_6113 : ledger6113.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_6113 : ledger6113.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_6113 : ledger6113.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_6113 : ledger6113.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader6113 : ledger6113.searchHeader ranks6113=true :=
  ledger6113.header_of_parts ranks6113 checkedSlots6113
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger6113.rawTestPair ranks6113 u)) pairs0_6113 pairs1_6113 pairs2_6113 pairs3_6113 pairs4_6113 pairs5_6113 pairs6_6113 pairs7_6113)
    (PriceSearch.PriceLedger.sixteen (p:=ledger6113.tailWindow) tail_0_6113 tail_1_6113 tail_2_6113 tail_3_6113 tail_4_6113 tail_5_6113 tail_6_6113 tail_7_6113 tail_8_6113 tail_9_6113 tail_10_6113 tail_11_6113 tail_12_6113 tail_13_6113 tail_14_6113 tail_15_6113)

theorem covered6113 : ledger6113.Certificate :=
  ledger6113.certificate_search ranks6113 checkedHeader6113 (by decide +kernel)

private theorem ordered_0_5838 : ledger5838.sortedSlot ranks5838 0=true :=
  by decide +kernel

private theorem ordered_1_5838 : ledger5838.sortedSlot ranks5838 1=true :=
  by decide +kernel

private theorem ordered_2_5838 : ledger5838.sortedSlot ranks5838 2=true :=
  by decide +kernel

private theorem ordered_3_5838 : ledger5838.sortedSlot ranks5838 3=true :=
  by decide +kernel

private theorem ordered_4_5838 : ledger5838.sortedSlot ranks5838 4=true :=
  by decide +kernel

private theorem ordered_5_5838 : ledger5838.sortedSlot ranks5838 5=true :=
  by decide +kernel

private theorem ordered_6_5838 : ledger5838.sortedSlot ranks5838 6=true :=
  by decide +kernel

private theorem ordered_7_5838 : ledger5838.sortedSlot ranks5838 7=true :=
  by decide +kernel

private theorem names_0_5838 : ledger5838.coveredSlot ranks5838 0=true :=
  by decide +kernel

private theorem names_1_5838 : ledger5838.coveredSlot ranks5838 1=true :=
  by decide +kernel

private theorem names_2_5838 : ledger5838.coveredSlot ranks5838 2=true :=
  by decide +kernel

private theorem names_3_5838 : ledger5838.coveredSlot ranks5838 3=true :=
  by decide +kernel

private theorem names_4_5838 : ledger5838.coveredSlot ranks5838 4=true :=
  by decide +kernel

private theorem names_5_5838 : ledger5838.coveredSlot ranks5838 5=true :=
  by decide +kernel

private theorem names_6_5838 : ledger5838.coveredSlot ranks5838 6=true :=
  by decide +kernel

private theorem names_7_5838 : ledger5838.coveredSlot ranks5838 7=true :=
  by decide +kernel

private theorem checkedSlots5838 : ledger5838.slotChecks ranks5838=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger5838.sortedSlot ranks5838 u && ledger5838.coveredSlot ranks5838 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_5838,names_0_5838⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_5838,names_1_5838⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_5838,names_2_5838⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_5838,names_3_5838⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_5838,names_4_5838⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_5838,names_5_5838⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_5838,names_6_5838⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_5838,names_7_5838⟩)

private theorem pair0_2_5838 : ledger5838.rawTestPair ranks5838 0 2=true :=
  by decide +kernel

private theorem pairs0_5838 : (List.finRange 8).all (ledger5838.rawTestPair ranks5838 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger5838.rawTestPair ranks5838 0)
    (by decide +kernel) (by decide +kernel) pair0_2_5838 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_5838 : (List.finRange 8).all (ledger5838.rawTestPair ranks5838 1)=true :=
  by decide +kernel

private theorem pair2_3_5838 : ledger5838.rawTestPair ranks5838 2 3=true :=
  by decide +kernel

private theorem pair2_4_5838 : ledger5838.rawTestPair ranks5838 2 4=true :=
  by decide +kernel

private theorem pair2_5_5838 : ledger5838.rawTestPair ranks5838 2 5=true :=
  by decide +kernel

private theorem pair2_6_5838 : ledger5838.rawTestPair ranks5838 2 6=true :=
  by decide +kernel

private theorem pair2_7_5838 : ledger5838.rawTestPair ranks5838 2 7=true :=
  by decide +kernel

private theorem pairs2_5838 : (List.finRange 8).all (ledger5838.rawTestPair ranks5838 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger5838.rawTestPair ranks5838 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_5838 pair2_4_5838 pair2_5_5838 pair2_6_5838 pair2_7_5838

private theorem pairs3_5838 : (List.finRange 8).all (ledger5838.rawTestPair ranks5838 3)=true :=
  by decide +kernel

private theorem pairs4_5838 : (List.finRange 8).all (ledger5838.rawTestPair ranks5838 4)=true :=
  by decide +kernel

private theorem pairs5_5838 : (List.finRange 8).all (ledger5838.rawTestPair ranks5838 5)=true :=
  by decide +kernel

private theorem pairs6_5838 : (List.finRange 8).all (ledger5838.rawTestPair ranks5838 6)=true :=
  by decide +kernel

private theorem pairs7_5838 : (List.finRange 8).all (ledger5838.rawTestPair ranks5838 7)=true :=
  by decide +kernel

private theorem tail_0_5838 : ledger5838.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_5838 : ledger5838.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_5838 : ledger5838.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_5838 : ledger5838.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_5838 : ledger5838.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_5838 : ledger5838.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_5838 : ledger5838.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_5838 : ledger5838.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_5838 : ledger5838.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_5838 : ledger5838.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_5838 : ledger5838.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_5838 : ledger5838.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_5838 : ledger5838.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_5838 : ledger5838.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_5838 : ledger5838.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_5838 : ledger5838.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader5838 : ledger5838.searchHeader ranks5838=true :=
  ledger5838.header_of_parts ranks5838 checkedSlots5838
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger5838.rawTestPair ranks5838 u)) pairs0_5838 pairs1_5838 pairs2_5838 pairs3_5838 pairs4_5838 pairs5_5838 pairs6_5838 pairs7_5838)
    (PriceSearch.PriceLedger.sixteen (p:=ledger5838.tailWindow) tail_0_5838 tail_1_5838 tail_2_5838 tail_3_5838 tail_4_5838 tail_5_5838 tail_6_5838 tail_7_5838 tail_8_5838 tail_9_5838 tail_10_5838 tail_11_5838 tail_12_5838 tail_13_5838 tail_14_5838 tail_15_5838)

theorem covered5838 : ledger5838.Certificate :=
  ledger5838.certificate_search ranks5838 checkedHeader5838 (by decide +kernel)

private theorem ordered_0_5952 : ledger5952.sortedSlot ranks5952 0=true :=
  by decide +kernel

private theorem ordered_1_5952 : ledger5952.sortedSlot ranks5952 1=true :=
  by decide +kernel

private theorem ordered_2_5952 : ledger5952.sortedSlot ranks5952 2=true :=
  by decide +kernel

private theorem ordered_3_5952 : ledger5952.sortedSlot ranks5952 3=true :=
  by decide +kernel

private theorem ordered_4_5952 : ledger5952.sortedSlot ranks5952 4=true :=
  by decide +kernel

private theorem ordered_5_5952 : ledger5952.sortedSlot ranks5952 5=true :=
  by decide +kernel

private theorem ordered_6_5952 : ledger5952.sortedSlot ranks5952 6=true :=
  by decide +kernel

private theorem ordered_7_5952 : ledger5952.sortedSlot ranks5952 7=true :=
  by decide +kernel

private theorem names_0_5952 : ledger5952.coveredSlot ranks5952 0=true :=
  by decide +kernel

private theorem names_1_5952 : ledger5952.coveredSlot ranks5952 1=true :=
  by decide +kernel

private theorem names_2_5952 : ledger5952.coveredSlot ranks5952 2=true :=
  by decide +kernel

private theorem names_3_5952 : ledger5952.coveredSlot ranks5952 3=true :=
  by decide +kernel

private theorem names_4_5952 : ledger5952.coveredSlot ranks5952 4=true :=
  by decide +kernel

private theorem names_5_5952 : ledger5952.coveredSlot ranks5952 5=true :=
  by decide +kernel

private theorem names_6_5952 : ledger5952.coveredSlot ranks5952 6=true :=
  by decide +kernel

private theorem names_7_5952 : ledger5952.coveredSlot ranks5952 7=true :=
  by decide +kernel

private theorem checkedSlots5952 : ledger5952.slotChecks ranks5952=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger5952.sortedSlot ranks5952 u && ledger5952.coveredSlot ranks5952 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_5952,names_0_5952⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_5952,names_1_5952⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_5952,names_2_5952⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_5952,names_3_5952⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_5952,names_4_5952⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_5952,names_5_5952⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_5952,names_6_5952⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_5952,names_7_5952⟩)

private theorem pair0_2_5952 : ledger5952.rawTestPair ranks5952 0 2=true :=
  by decide +kernel

private theorem pairs0_5952 : (List.finRange 8).all (ledger5952.rawTestPair ranks5952 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger5952.rawTestPair ranks5952 0)
    (by decide +kernel) (by decide +kernel) pair0_2_5952 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_5952 : (List.finRange 8).all (ledger5952.rawTestPair ranks5952 1)=true :=
  by decide +kernel

private theorem pair2_3_5952 : ledger5952.rawTestPair ranks5952 2 3=true :=
  by decide +kernel

private theorem pair2_4_5952 : ledger5952.rawTestPair ranks5952 2 4=true :=
  by decide +kernel

private theorem pair2_5_5952 : ledger5952.rawTestPair ranks5952 2 5=true :=
  by decide +kernel

private theorem pair2_6_5952 : ledger5952.rawTestPair ranks5952 2 6=true :=
  by decide +kernel

private theorem pair2_7_5952 : ledger5952.rawTestPair ranks5952 2 7=true :=
  by decide +kernel

private theorem pairs2_5952 : (List.finRange 8).all (ledger5952.rawTestPair ranks5952 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger5952.rawTestPair ranks5952 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_5952 pair2_4_5952 pair2_5_5952 pair2_6_5952 pair2_7_5952

private theorem pairs3_5952 : (List.finRange 8).all (ledger5952.rawTestPair ranks5952 3)=true :=
  by decide +kernel

private theorem pairs4_5952 : (List.finRange 8).all (ledger5952.rawTestPair ranks5952 4)=true :=
  by decide +kernel

private theorem pairs5_5952 : (List.finRange 8).all (ledger5952.rawTestPair ranks5952 5)=true :=
  by decide +kernel

private theorem pairs6_5952 : (List.finRange 8).all (ledger5952.rawTestPair ranks5952 6)=true :=
  by decide +kernel

private theorem pairs7_5952 : (List.finRange 8).all (ledger5952.rawTestPair ranks5952 7)=true :=
  by decide +kernel

private theorem tail_0_5952 : ledger5952.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_5952 : ledger5952.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_5952 : ledger5952.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_5952 : ledger5952.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_5952 : ledger5952.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_5952 : ledger5952.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_5952 : ledger5952.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_5952 : ledger5952.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_5952 : ledger5952.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_5952 : ledger5952.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_5952 : ledger5952.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_5952 : ledger5952.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_5952 : ledger5952.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_5952 : ledger5952.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_5952 : ledger5952.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_5952 : ledger5952.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader5952 : ledger5952.searchHeader ranks5952=true :=
  ledger5952.header_of_parts ranks5952 checkedSlots5952
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger5952.rawTestPair ranks5952 u)) pairs0_5952 pairs1_5952 pairs2_5952 pairs3_5952 pairs4_5952 pairs5_5952 pairs6_5952 pairs7_5952)
    (PriceSearch.PriceLedger.sixteen (p:=ledger5952.tailWindow) tail_0_5952 tail_1_5952 tail_2_5952 tail_3_5952 tail_4_5952 tail_5_5952 tail_6_5952 tail_7_5952 tail_8_5952 tail_9_5952 tail_10_5952 tail_11_5952 tail_12_5952 tail_13_5952 tail_14_5952 tail_15_5952)

theorem covered5952 : ledger5952.Certificate :=
  ledger5952.certificate_search ranks5952 checkedHeader5952 (by decide +kernel)

private theorem ordered_0_6112 : ledger6112.sortedSlot ranks6112 0=true :=
  by decide +kernel

private theorem ordered_1_6112 : ledger6112.sortedSlot ranks6112 1=true :=
  by decide +kernel

private theorem ordered_2_6112 : ledger6112.sortedSlot ranks6112 2=true :=
  by decide +kernel

private theorem ordered_3_6112 : ledger6112.sortedSlot ranks6112 3=true :=
  by decide +kernel

private theorem ordered_4_6112 : ledger6112.sortedSlot ranks6112 4=true :=
  by decide +kernel

private theorem ordered_5_6112 : ledger6112.sortedSlot ranks6112 5=true :=
  by decide +kernel

private theorem ordered_6_6112 : ledger6112.sortedSlot ranks6112 6=true :=
  by decide +kernel

private theorem ordered_7_6112 : ledger6112.sortedSlot ranks6112 7=true :=
  by decide +kernel

private theorem names_0_6112 : ledger6112.coveredSlot ranks6112 0=true :=
  by decide +kernel

private theorem names_1_6112 : ledger6112.coveredSlot ranks6112 1=true :=
  by decide +kernel

private theorem names_2_6112 : ledger6112.coveredSlot ranks6112 2=true :=
  by decide +kernel

private theorem names_3_6112 : ledger6112.coveredSlot ranks6112 3=true :=
  by decide +kernel

private theorem names_4_6112 : ledger6112.coveredSlot ranks6112 4=true :=
  by decide +kernel

private theorem names_5_6112 : ledger6112.coveredSlot ranks6112 5=true :=
  by decide +kernel

private theorem names_6_6112 : ledger6112.coveredSlot ranks6112 6=true :=
  by decide +kernel

private theorem names_7_6112 : ledger6112.coveredSlot ranks6112 7=true :=
  by decide +kernel

private theorem checkedSlots6112 : ledger6112.slotChecks ranks6112=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger6112.sortedSlot ranks6112 u && ledger6112.coveredSlot ranks6112 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_6112,names_0_6112⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_6112,names_1_6112⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_6112,names_2_6112⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_6112,names_3_6112⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_6112,names_4_6112⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_6112,names_5_6112⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_6112,names_6_6112⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_6112,names_7_6112⟩)

private theorem pair0_1_6112 : ledger6112.rawTestPair ranks6112 0 1=true :=
  by decide +kernel

private theorem pair0_2_6112 : ledger6112.rawTestPair ranks6112 0 2=true :=
  by decide +kernel

private theorem pair0_3_6112 : ledger6112.rawTestPair ranks6112 0 3=true :=
  by decide +kernel

private theorem pair0_4_6112 : ledger6112.rawTestPair ranks6112 0 4=true :=
  by decide +kernel

private theorem pair0_5_6112 : ledger6112.rawTestPair ranks6112 0 5=true :=
  by decide +kernel

private theorem pair0_6_6112 : ledger6112.rawTestPair ranks6112 0 6=true :=
  by decide +kernel

private theorem pair0_7_6112 : ledger6112.rawTestPair ranks6112 0 7=true :=
  by decide +kernel

private theorem pairs0_6112 : (List.finRange 8).all (ledger6112.rawTestPair ranks6112 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger6112.rawTestPair ranks6112 0)
    (by decide +kernel) pair0_1_6112 pair0_2_6112 pair0_3_6112 pair0_4_6112 pair0_5_6112 pair0_6_6112 pair0_7_6112

private theorem pairs1_6112 : (List.finRange 8).all (ledger6112.rawTestPair ranks6112 1)=true :=
  by decide +kernel

private theorem pairs2_6112 : (List.finRange 8).all (ledger6112.rawTestPair ranks6112 2)=true :=
  by decide +kernel

private theorem pairs3_6112 : (List.finRange 8).all (ledger6112.rawTestPair ranks6112 3)=true :=
  by decide +kernel

private theorem pairs4_6112 : (List.finRange 8).all (ledger6112.rawTestPair ranks6112 4)=true :=
  by decide +kernel

private theorem pairs5_6112 : (List.finRange 8).all (ledger6112.rawTestPair ranks6112 5)=true :=
  by decide +kernel

private theorem pairs6_6112 : (List.finRange 8).all (ledger6112.rawTestPair ranks6112 6)=true :=
  by decide +kernel

private theorem pairs7_6112 : (List.finRange 8).all (ledger6112.rawTestPair ranks6112 7)=true :=
  by decide +kernel

private theorem tail_0_6112 : ledger6112.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_6112 : ledger6112.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_6112 : ledger6112.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_6112 : ledger6112.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_6112 : ledger6112.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_6112 : ledger6112.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_6112 : ledger6112.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_6112 : ledger6112.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_6112 : ledger6112.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_6112 : ledger6112.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_6112 : ledger6112.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_6112 : ledger6112.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_6112 : ledger6112.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_6112 : ledger6112.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_6112 : ledger6112.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_6112 : ledger6112.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader6112 : ledger6112.searchHeader ranks6112=true :=
  ledger6112.header_of_parts ranks6112 checkedSlots6112
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger6112.rawTestPair ranks6112 u)) pairs0_6112 pairs1_6112 pairs2_6112 pairs3_6112 pairs4_6112 pairs5_6112 pairs6_6112 pairs7_6112)
    (PriceSearch.PriceLedger.sixteen (p:=ledger6112.tailWindow) tail_0_6112 tail_1_6112 tail_2_6112 tail_3_6112 tail_4_6112 tail_5_6112 tail_6_6112 tail_7_6112 tail_8_6112 tail_9_6112 tail_10_6112 tail_11_6112 tail_12_6112 tail_13_6112 tail_14_6112 tail_15_6112)

private def state6112_0000 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],487391232⟩

private theorem verified6112_0000 : state6112_0000.Tested ledger6112 ranks6112 :=
  by decide +kernel

private def state6112_0001 : PriceSearch.SearchPosition := ledger6112.rootPosition

private def saved6112_0001 : PriceSearch.Saved ledger6112 ranks6112 :=
  PriceSearch.Saved.insert state6112_0000 verified6112_0000 (
    PriceSearch.Saved.empty ledger6112 ranks6112)

private theorem verified6112_0001 : state6112_0001.Tested ledger6112 ranks6112 :=
  saved6112_0001.completes state6112_0001 (by decide +kernel)

theorem covered6112 : ledger6112.Certificate :=
  ledger6112.certificate_search ranks6112 checkedHeader6112 verified6112_0001

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_6061 : ledger6061.sortedSlot ranks6061 0=true :=
  by decide +kernel

private theorem ordered_1_6061 : ledger6061.sortedSlot ranks6061 1=true :=
  by decide +kernel

private theorem ordered_2_6061 : ledger6061.sortedSlot ranks6061 2=true :=
  by decide +kernel

private theorem ordered_3_6061 : ledger6061.sortedSlot ranks6061 3=true :=
  by decide +kernel

private theorem ordered_4_6061 : ledger6061.sortedSlot ranks6061 4=true :=
  by decide +kernel

private theorem ordered_5_6061 : ledger6061.sortedSlot ranks6061 5=true :=
  by decide +kernel

private theorem ordered_6_6061 : ledger6061.sortedSlot ranks6061 6=true :=
  by decide +kernel

private theorem ordered_7_6061 : ledger6061.sortedSlot ranks6061 7=true :=
  by decide +kernel

private theorem names_0_6061 : ledger6061.coveredSlot ranks6061 0=true :=
  by decide +kernel

private theorem names_1_6061 : ledger6061.coveredSlot ranks6061 1=true :=
  by decide +kernel

private theorem names_2_6061 : ledger6061.coveredSlot ranks6061 2=true :=
  by decide +kernel

private theorem names_3_6061 : ledger6061.coveredSlot ranks6061 3=true :=
  by decide +kernel

private theorem names_4_6061 : ledger6061.coveredSlot ranks6061 4=true :=
  by decide +kernel

private theorem names_5_6061 : ledger6061.coveredSlot ranks6061 5=true :=
  by decide +kernel

private theorem names_6_6061 : ledger6061.coveredSlot ranks6061 6=true :=
  by decide +kernel

private theorem names_7_6061 : ledger6061.coveredSlot ranks6061 7=true :=
  by decide +kernel

private theorem checkedSlots6061 : ledger6061.slotChecks ranks6061=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger6061.sortedSlot ranks6061 u && ledger6061.coveredSlot ranks6061 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_6061,names_0_6061⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_6061,names_1_6061⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_6061,names_2_6061⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_6061,names_3_6061⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_6061,names_4_6061⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_6061,names_5_6061⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_6061,names_6_6061⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_6061,names_7_6061⟩)

private theorem pair0_2_6061 : ledger6061.rawTestPair ranks6061 0 2=true :=
  by decide +kernel

private theorem pair0_4_6061 : ledger6061.rawTestPair ranks6061 0 4=true :=
  by decide +kernel

private theorem pair0_7_6061 : ledger6061.rawTestPair ranks6061 0 7=true :=
  by decide +kernel

private theorem pairs0_6061 : (List.finRange 8).all (ledger6061.rawTestPair ranks6061 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger6061.rawTestPair ranks6061 0)
    (by decide +kernel) (by decide +kernel) pair0_2_6061 (by decide +kernel) pair0_4_6061 (by decide +kernel) (by decide +kernel) pair0_7_6061

private theorem pairs1_6061 : (List.finRange 8).all (ledger6061.rawTestPair ranks6061 1)=true :=
  by decide +kernel

private theorem pairs2_6061 : (List.finRange 8).all (ledger6061.rawTestPair ranks6061 2)=true :=
  by decide +kernel

private theorem pairs3_6061 : (List.finRange 8).all (ledger6061.rawTestPair ranks6061 3)=true :=
  by decide +kernel

private theorem pairs4_6061 : (List.finRange 8).all (ledger6061.rawTestPair ranks6061 4)=true :=
  by decide +kernel

private theorem pairs5_6061 : (List.finRange 8).all (ledger6061.rawTestPair ranks6061 5)=true :=
  by decide +kernel

private theorem pairs6_6061 : (List.finRange 8).all (ledger6061.rawTestPair ranks6061 6)=true :=
  by decide +kernel

private theorem pairs7_6061 : (List.finRange 8).all (ledger6061.rawTestPair ranks6061 7)=true :=
  by decide +kernel

private theorem tail_0_6061 : ledger6061.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_6061 : ledger6061.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_6061 : ledger6061.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_6061 : ledger6061.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_6061 : ledger6061.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_6061 : ledger6061.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_6061 : ledger6061.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_6061 : ledger6061.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_6061 : ledger6061.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_6061 : ledger6061.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_6061 : ledger6061.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_6061 : ledger6061.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_6061 : ledger6061.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_6061 : ledger6061.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_6061 : ledger6061.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_6061 : ledger6061.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader6061 : ledger6061.searchHeader ranks6061=true :=
  ledger6061.header_of_parts ranks6061 checkedSlots6061
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger6061.rawTestPair ranks6061 u)) pairs0_6061 pairs1_6061 pairs2_6061 pairs3_6061 pairs4_6061 pairs5_6061 pairs6_6061 pairs7_6061)
    (PriceSearch.PriceLedger.sixteen (p:=ledger6061.tailWindow) tail_0_6061 tail_1_6061 tail_2_6061 tail_3_6061 tail_4_6061 tail_5_6061 tail_6_6061 tail_7_6061 tail_8_6061 tail_9_6061 tail_10_6061 tail_11_6061 tail_12_6061 tail_13_6061 tail_14_6061 tail_15_6061)

private def state6061_0000 : PriceSearch.SearchPosition := ⟨5,9,[(7,0,3),(3,0,1),(4,1,3)],[0,1,2,5,6],694714368⟩

private theorem verified6061_0000 : state6061_0000.Tested ledger6061 ranks6061 :=
  by decide +kernel

private def state6061_0001 : PriceSearch.SearchPosition := ⟨5,9,[(7,0,3),(3,0,1),(4,1,2)],[0,1,2,5,6],688914432⟩

private theorem verified6061_0001 : state6061_0001.Tested ledger6061 ranks6061 :=
  by decide +kernel

private def state6061_0002 : PriceSearch.SearchPosition := ⟨4,9,[(7,0,2),(3,0,1),(5,0,4),(4,1,2)],[0,1,2,6],931381248⟩

private theorem verified6061_0002 : state6061_0002.Tested ledger6061 ranks6061 :=
  by decide +kernel

private def state6061_0003 : PriceSearch.SearchPosition := ⟨5,9,[(7,0,2),(3,0,1),(5,0,4)],[0,1,2,4,6],722829312⟩

private def saved6061_0003 : PriceSearch.Saved ledger6061 ranks6061 :=
  PriceSearch.Saved.insert state6061_0002 verified6061_0002 (
    PriceSearch.Saved.empty ledger6061 ranks6061)

private theorem verified6061_0003 : state6061_0003.Tested ledger6061 ranks6061 :=
  saved6061_0003.completes state6061_0003 (by decide +kernel)

private def state6061_0004 : PriceSearch.SearchPosition := ⟨7,9,[(7,0,3)],[0,1,2,3,4,5,6],252444672⟩

private def saved6061_0004 : PriceSearch.Saved ledger6061 ranks6061 :=
  PriceSearch.Saved.insert state6061_0000 verified6061_0000 (
    PriceSearch.Saved.insert state6061_0001 verified6061_0001 (
    PriceSearch.Saved.empty ledger6061 ranks6061))

private theorem verified6061_0004 : state6061_0004.Tested ledger6061 ranks6061 :=
  saved6061_0004.completes state6061_0004 (by decide +kernel)

private def state6061_0005 : PriceSearch.SearchPosition := ⟨7,9,[(7,0,2)],[0,1,2,3,4,5,6],229343232⟩

private def saved6061_0005 : PriceSearch.Saved ledger6061 ranks6061 :=
  PriceSearch.Saved.insert state6061_0003 verified6061_0003 (
    PriceSearch.Saved.empty ledger6061 ranks6061)

private theorem verified6061_0005 : state6061_0005.Tested ledger6061 ranks6061 :=
  saved6061_0005.completes state6061_0005 (by decide +kernel)

private def state6061_0006 : PriceSearch.SearchPosition := ledger6061.rootPosition

private def saved6061_0006 : PriceSearch.Saved ledger6061 ranks6061 :=
  PriceSearch.Saved.insert state6061_0004 verified6061_0004 (
    PriceSearch.Saved.insert state6061_0005 verified6061_0005 (
    PriceSearch.Saved.empty ledger6061 ranks6061))

private theorem verified6061_0006 : state6061_0006.Tested ledger6061 ranks6061 :=
  saved6061_0006.completes state6061_0006 (by decide +kernel)

theorem covered6061 : ledger6061.Certificate :=
  ledger6061.certificate_search ranks6061 checkedHeader6061 verified6061_0006

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_6084 : ledger6084.sortedSlot ranks6084 0=true :=
  by decide +kernel

private theorem ordered_1_6084 : ledger6084.sortedSlot ranks6084 1=true :=
  by decide +kernel

private theorem ordered_2_6084 : ledger6084.sortedSlot ranks6084 2=true :=
  by decide +kernel

private theorem ordered_3_6084 : ledger6084.sortedSlot ranks6084 3=true :=
  by decide +kernel

private theorem ordered_4_6084 : ledger6084.sortedSlot ranks6084 4=true :=
  by decide +kernel

private theorem ordered_5_6084 : ledger6084.sortedSlot ranks6084 5=true :=
  by decide +kernel

private theorem ordered_6_6084 : ledger6084.sortedSlot ranks6084 6=true :=
  by decide +kernel

private theorem ordered_7_6084 : ledger6084.sortedSlot ranks6084 7=true :=
  by decide +kernel

private theorem names_0_6084 : ledger6084.coveredSlot ranks6084 0=true :=
  by decide +kernel

private theorem names_1_6084 : ledger6084.coveredSlot ranks6084 1=true :=
  by decide +kernel

private theorem names_2_6084 : ledger6084.coveredSlot ranks6084 2=true :=
  by decide +kernel

private theorem names_3_6084 : ledger6084.coveredSlot ranks6084 3=true :=
  by decide +kernel

private theorem names_4_6084 : ledger6084.coveredSlot ranks6084 4=true :=
  by decide +kernel

private theorem names_5_6084 : ledger6084.coveredSlot ranks6084 5=true :=
  by decide +kernel

private theorem names_6_6084 : ledger6084.coveredSlot ranks6084 6=true :=
  by decide +kernel

private theorem names_7_6084 : ledger6084.coveredSlot ranks6084 7=true :=
  by decide +kernel

private theorem checkedSlots6084 : ledger6084.slotChecks ranks6084=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger6084.sortedSlot ranks6084 u && ledger6084.coveredSlot ranks6084 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_6084,names_0_6084⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_6084,names_1_6084⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_6084,names_2_6084⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_6084,names_3_6084⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_6084,names_4_6084⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_6084,names_5_6084⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_6084,names_6_6084⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_6084,names_7_6084⟩)

private theorem pair0_1_6084 : ledger6084.rawTestPair ranks6084 0 1=true :=
  by decide +kernel

private theorem pair0_2_6084 : ledger6084.rawTestPair ranks6084 0 2=true :=
  by decide +kernel

private theorem pairs0_6084 : (List.finRange 8).all (ledger6084.rawTestPair ranks6084 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger6084.rawTestPair ranks6084 0)
    (by decide +kernel) pair0_1_6084 pair0_2_6084 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_6084 : (List.finRange 8).all (ledger6084.rawTestPair ranks6084 1)=true :=
  by decide +kernel

private theorem pairs2_6084 : (List.finRange 8).all (ledger6084.rawTestPair ranks6084 2)=true :=
  by decide +kernel

private theorem pairs3_6084 : (List.finRange 8).all (ledger6084.rawTestPair ranks6084 3)=true :=
  by decide +kernel

private theorem pairs4_6084 : (List.finRange 8).all (ledger6084.rawTestPair ranks6084 4)=true :=
  by decide +kernel

private theorem pairs5_6084 : (List.finRange 8).all (ledger6084.rawTestPair ranks6084 5)=true :=
  by decide +kernel

private theorem pairs6_6084 : (List.finRange 8).all (ledger6084.rawTestPair ranks6084 6)=true :=
  by decide +kernel

private theorem pairs7_6084 : (List.finRange 8).all (ledger6084.rawTestPair ranks6084 7)=true :=
  by decide +kernel

private theorem tail_0_6084 : ledger6084.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_6084 : ledger6084.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_6084 : ledger6084.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_6084 : ledger6084.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_6084 : ledger6084.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_6084 : ledger6084.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_6084 : ledger6084.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_6084 : ledger6084.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_6084 : ledger6084.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_6084 : ledger6084.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_6084 : ledger6084.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_6084 : ledger6084.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_6084 : ledger6084.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_6084 : ledger6084.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_6084 : ledger6084.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_6084 : ledger6084.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader6084 : ledger6084.searchHeader ranks6084=true :=
  ledger6084.header_of_parts ranks6084 checkedSlots6084
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger6084.rawTestPair ranks6084 u)) pairs0_6084 pairs1_6084 pairs2_6084 pairs3_6084 pairs4_6084 pairs5_6084 pairs6_6084 pairs7_6084)
    (PriceSearch.PriceLedger.sixteen (p:=ledger6084.tailWindow) tail_0_6084 tail_1_6084 tail_2_6084 tail_3_6084 tail_4_6084 tail_5_6084 tail_6_6084 tail_7_6084 tail_8_6084 tail_9_6084 tail_10_6084 tail_11_6084 tail_12_6084 tail_13_6084 tail_14_6084 tail_15_6084)

private def state6084_0000 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(2,1,2),(5,0,5),(7,0,4)],[0,1,4,6],914030592⟩

private theorem verified6084_0000 : state6084_0000.Tested ledger6084 ranks6084 :=
  by decide +kernel

private def state6084_0001 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(2,1,2),(5,0,5)],[0,1,4,6,7],712015872⟩

private def saved6084_0001 : PriceSearch.Saved ledger6084 ranks6084 :=
  PriceSearch.Saved.insert state6084_0000 verified6084_0000 (
    PriceSearch.Saved.empty ledger6084 ranks6084)

private theorem verified6084_0001 : state6084_0001.Tested ledger6084 ranks6084 :=
  saved6084_0001.completes state6084_0001 (by decide +kernel)

private def state6084_0002 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(2,1,3),(1,0,3),(5,0,5),(4,1,4)],[0,6,7],1127989248⟩

private theorem verified6084_0002 : state6084_0002.Tested ledger6084 ranks6084 :=
  by decide +kernel

private def state6084_0003 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(2,1,3),(1,0,3),(5,0,5)],[0,4,6,7],926097408⟩

private def saved6084_0003 : PriceSearch.Saved ledger6084 ranks6084 :=
  PriceSearch.Saved.insert state6084_0002 verified6084_0002 (
    PriceSearch.Saved.empty ledger6084 ranks6084)

private theorem verified6084_0003 : state6084_0003.Tested ledger6084 ranks6084 :=
  saved6084_0003.completes state6084_0003 (by decide +kernel)

private def state6084_0004 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(2,1,3),(1,0,3),(5,0,7)],[0,4,6,7],882868224⟩

private theorem verified6084_0004 : state6084_0004.Tested ledger6084 ranks6084 :=
  by decide +kernel

private def state6084_0005 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(2,1,3),(1,0,2),(5,0,5)],[0,4,6,7],934182912⟩

private theorem verified6084_0005 : state6084_0005.Tested ledger6084 ranks6084 :=
  by decide +kernel

private def state6084_0006 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(2,1,3),(1,0,2),(5,0,9)],[0,4,6,7],883826688⟩

private theorem verified6084_0006 : state6084_0006.Tested ledger6084 ranks6084 :=
  by decide +kernel

private def state6084_0007 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(2,1,3),(1,0,2),(5,0,7)],[0,4,6,7],888127488⟩

private theorem verified6084_0007 : state6084_0007.Tested ledger6084 ranks6084 :=
  by decide +kernel

private def state6084_0008 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(2,1,3),(1,0,2)],[0,4,5,6,7],700612608⟩

private def saved6084_0008 : PriceSearch.Saved ledger6084 ranks6084 :=
  PriceSearch.Saved.insert state6084_0005 verified6084_0005 (
    PriceSearch.Saved.insert state6084_0006 verified6084_0006 (
    PriceSearch.Saved.insert state6084_0007 verified6084_0007 (
    PriceSearch.Saved.empty ledger6084 ranks6084)))

private theorem verified6084_0008 : state6084_0008.Tested ledger6084 ranks6084 :=
  saved6084_0008.completes state6084_0008 (by decide +kernel)

private def state6084_0009 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(2,1,3),(1,0,3)],[0,4,5,6,7],690782208⟩

private def saved6084_0009 : PriceSearch.Saved ledger6084 ranks6084 :=
  PriceSearch.Saved.insert state6084_0003 verified6084_0003 (
    PriceSearch.Saved.insert state6084_0004 verified6084_0004 (
    PriceSearch.Saved.empty ledger6084 ranks6084))

private theorem verified6084_0009 : state6084_0009.Tested ledger6084 ranks6084 :=
  saved6084_0009.completes state6084_0009 (by decide +kernel)

private def state6084_0010 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,3),(1,0,9)],[0,4,5,6,7],659324928⟩

private theorem verified6084_0010 : state6084_0010.Tested ledger6084 ranks6084 :=
  by decide +kernel

private def state6084_0011 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(2,1,3),(1,0,6)],[0,4,5,6,7],661291008⟩

private theorem verified6084_0011 : state6084_0011.Tested ledger6084 ranks6084 :=
  by decide +kernel

private def state6084_0012 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(2,1,3),(1,0,5)],[0,4,5,6,7],655392768⟩

private theorem verified6084_0012 : state6084_0012.Tested ledger6084 ranks6084 :=
  by decide +kernel

private def state6084_0013 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(2,1,3),(1,0,7)],[0,4,5,6,7],653426688⟩

private theorem verified6084_0013 : state6084_0013.Tested ledger6084 ranks6084 :=
  by decide +kernel

private def state6084_0014 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(2,1,3),(1,0,4)],[0,4,5,6,7],655392768⟩

private theorem verified6084_0014 : state6084_0014.Tested ledger6084 ranks6084 :=
  by decide +kernel

private def state6084_0015 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,9),(5,0,5)],[0,1,4,6,7],677695488⟩

private theorem verified6084_0015 : state6084_0015.Tested ledger6084 ranks6084 :=
  by decide +kernel

private def state6084_0016 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(2,1,4),(1,0,2)],[0,4,5,6,7],657358848⟩

private theorem verified6084_0016 : state6084_0016.Tested ledger6084 ranks6084 :=
  by decide +kernel

private def state6084_0017 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(2,1,4),(1,0,3)],[0,4,5,6,7],651460608⟩

private theorem verified6084_0017 : state6084_0017.Tested ledger6084 ranks6084 :=
  by decide +kernel

private def state6084_0018 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(2,1,5),(1,0,3)],[0,4,5,6,7],651460608⟩

private theorem verified6084_0018 : state6084_0018.Tested ledger6084 ranks6084 :=
  by decide +kernel

private def state6084_0019 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(2,1,7),(1,0,2)],[0,4,5,6,7],655392768⟩

private theorem verified6084_0019 : state6084_0019.Tested ledger6084 ranks6084 :=
  by decide +kernel

private def state6084_0020 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(2,1,8),(1,0,2)],[0,4,5,6,7],655392768⟩

private theorem verified6084_0020 : state6084_0020.Tested ledger6084 ranks6084 :=
  by decide +kernel

private def state6084_0021 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(2,1,7)],[0,1,4,5,6,7],437157888⟩

private def saved6084_0021 : PriceSearch.Saved ledger6084 ranks6084 :=
  PriceSearch.Saved.insert state6084_0019 verified6084_0019 (
    PriceSearch.Saved.empty ledger6084 ranks6084)

private theorem verified6084_0021 : state6084_0021.Tested ledger6084 ranks6084 :=
  saved6084_0021.completes state6084_0021 (by decide +kernel)

private def state6084_0022 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(2,1,2)],[0,1,4,5,6,7],475594752⟩

private def saved6084_0022 : PriceSearch.Saved ledger6084 ranks6084 :=
  PriceSearch.Saved.insert state6084_0001 verified6084_0001 (
    PriceSearch.Saved.empty ledger6084 ranks6084)

private theorem verified6084_0022 : state6084_0022.Tested ledger6084 ranks6084 :=
  saved6084_0022.completes state6084_0022 (by decide +kernel)

private def state6084_0023 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(2,1,5)],[0,1,4,5,6,7],439123968⟩

private def saved6084_0023 : PriceSearch.Saved ledger6084 ranks6084 :=
  PriceSearch.Saved.insert state6084_0018 verified6084_0018 (
    PriceSearch.Saved.empty ledger6084 ranks6084)

private theorem verified6084_0023 : state6084_0023.Tested ledger6084 ranks6084 :=
  saved6084_0023.completes state6084_0023 (by decide +kernel)

private def state6084_0024 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(2,1,8)],[0,1,4,5,6,7],437157888⟩

private def saved6084_0024 : PriceSearch.Saved ledger6084 ranks6084 :=
  PriceSearch.Saved.insert state6084_0020 verified6084_0020 (
    PriceSearch.Saved.empty ledger6084 ranks6084)

private theorem verified6084_0024 : state6084_0024.Tested ledger6084 ranks6084 :=
  saved6084_0024.completes state6084_0024 (by decide +kernel)

private def state6084_0025 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(2,1,3)],[0,1,4,5,6,7],481001472⟩

private def saved6084_0025 : PriceSearch.Saved ledger6084 ranks6084 :=
  PriceSearch.Saved.insert state6084_0008 verified6084_0008 (
    PriceSearch.Saved.insert state6084_0009 verified6084_0009 (
    PriceSearch.Saved.insert state6084_0010 verified6084_0010 (
    PriceSearch.Saved.insert state6084_0011 verified6084_0011 (
    PriceSearch.Saved.insert state6084_0012 verified6084_0012 (
    PriceSearch.Saved.insert state6084_0013 verified6084_0013 (
    PriceSearch.Saved.insert state6084_0014 verified6084_0014 (
    PriceSearch.Saved.empty ledger6084 ranks6084)))))))

private theorem verified6084_0025 : state6084_0025.Tested ledger6084 ranks6084 :=
  saved6084_0025.completes state6084_0025 (by decide +kernel)

private def state6084_0026 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(2,1,6)],[0,1,4,5,6,7],445022208⟩

private theorem verified6084_0026 : state6084_0026.Tested ledger6084 ranks6084 :=
  by decide +kernel

private def state6084_0027 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(2,1,4)],[0,1,4,5,6,7],439123968⟩

private def saved6084_0027 : PriceSearch.Saved ledger6084 ranks6084 :=
  PriceSearch.Saved.insert state6084_0016 verified6084_0016 (
    PriceSearch.Saved.insert state6084_0017 verified6084_0017 (
    PriceSearch.Saved.empty ledger6084 ranks6084))

private theorem verified6084_0027 : state6084_0027.Tested ledger6084 ranks6084 :=
  saved6084_0027.completes state6084_0027 (by decide +kernel)

private def state6084_0028 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],261292032⟩

private def saved6084_0028 : PriceSearch.Saved ledger6084 ranks6084 :=
  PriceSearch.Saved.insert state6084_0021 verified6084_0021 (
    PriceSearch.Saved.insert state6084_0022 verified6084_0022 (
    PriceSearch.Saved.insert state6084_0023 verified6084_0023 (
    PriceSearch.Saved.insert state6084_0024 verified6084_0024 (
    PriceSearch.Saved.insert state6084_0025 verified6084_0025 (
    PriceSearch.Saved.insert state6084_0026 verified6084_0026 (
    PriceSearch.Saved.insert state6084_0027 verified6084_0027 (
    PriceSearch.Saved.insert state6084_0015 verified6084_0015 (
    PriceSearch.Saved.empty ledger6084 ranks6084))))))))

private theorem verified6084_0028 : state6084_0028.Tested ledger6084 ranks6084 :=
  saved6084_0028.completes state6084_0028 (by decide +kernel)

private def state6084_0029 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,2)],[0,1,2,4,5,6,7],177635328⟩

private theorem verified6084_0029 : state6084_0029.Tested ledger6084 ranks6084 :=
  by decide +kernel

private def state6084_0030 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,6)],[0,1,2,4,5,6,7],179601408⟩

private theorem verified6084_0030 : state6084_0030.Tested ledger6084 ranks6084 :=
  by decide +kernel

private def state6084_0031 : PriceSearch.SearchPosition := ledger6084.rootPosition

private def saved6084_0031 : PriceSearch.Saved ledger6084 ranks6084 :=
  PriceSearch.Saved.insert state6084_0028 verified6084_0028 (
    PriceSearch.Saved.insert state6084_0029 verified6084_0029 (
    PriceSearch.Saved.insert state6084_0030 verified6084_0030 (
    PriceSearch.Saved.empty ledger6084 ranks6084)))

private theorem verified6084_0031 : state6084_0031.Tested ledger6084 ranks6084 :=
  saved6084_0031.completes state6084_0031 (by decide +kernel)

theorem covered6084 : ledger6084.Certificate :=
  ledger6084.certificate_search ranks6084 checkedHeader6084 verified6084_0031

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_7755 : ledger7755.sortedSlot ranks7755 0=true :=
  by decide +kernel

private theorem ordered_1_7755 : ledger7755.sortedSlot ranks7755 1=true :=
  by decide +kernel

private theorem ordered_2_7755 : ledger7755.sortedSlot ranks7755 2=true :=
  by decide +kernel

private theorem ordered_3_7755 : ledger7755.sortedSlot ranks7755 3=true :=
  by decide +kernel

private theorem ordered_4_7755 : ledger7755.sortedSlot ranks7755 4=true :=
  by decide +kernel

private theorem ordered_5_7755 : ledger7755.sortedSlot ranks7755 5=true :=
  by decide +kernel

private theorem ordered_6_7755 : ledger7755.sortedSlot ranks7755 6=true :=
  by decide +kernel

private theorem ordered_7_7755 : ledger7755.sortedSlot ranks7755 7=true :=
  by decide +kernel

private theorem names_0_7755 : ledger7755.coveredSlot ranks7755 0=true :=
  by decide +kernel

private theorem names_1_7755 : ledger7755.coveredSlot ranks7755 1=true :=
  by decide +kernel

private theorem names_2_7755 : ledger7755.coveredSlot ranks7755 2=true :=
  by decide +kernel

private theorem names_3_7755 : ledger7755.coveredSlot ranks7755 3=true :=
  by decide +kernel

private theorem names_4_7755 : ledger7755.coveredSlot ranks7755 4=true :=
  by decide +kernel

private theorem names_5_7755 : ledger7755.coveredSlot ranks7755 5=true :=
  by decide +kernel

private theorem names_6_7755 : ledger7755.coveredSlot ranks7755 6=true :=
  by decide +kernel

private theorem names_7_7755 : ledger7755.coveredSlot ranks7755 7=true :=
  by decide +kernel

private theorem checkedSlots7755 : ledger7755.slotChecks ranks7755=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger7755.sortedSlot ranks7755 u && ledger7755.coveredSlot ranks7755 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_7755,names_0_7755⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_7755,names_1_7755⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_7755,names_2_7755⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_7755,names_3_7755⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_7755,names_4_7755⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_7755,names_5_7755⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_7755,names_6_7755⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_7755,names_7_7755⟩)

private theorem pair0_2_7755 : ledger7755.rawTestPair ranks7755 0 2=true :=
  by decide +kernel

private theorem pairs0_7755 : (List.finRange 8).all (ledger7755.rawTestPair ranks7755 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger7755.rawTestPair ranks7755 0)
    (by decide +kernel) (by decide +kernel) pair0_2_7755 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_7755 : (List.finRange 8).all (ledger7755.rawTestPair ranks7755 1)=true :=
  by decide +kernel

private theorem pairs2_7755 : (List.finRange 8).all (ledger7755.rawTestPair ranks7755 2)=true :=
  by decide +kernel

private theorem pairs3_7755 : (List.finRange 8).all (ledger7755.rawTestPair ranks7755 3)=true :=
  by decide +kernel

private theorem pairs4_7755 : (List.finRange 8).all (ledger7755.rawTestPair ranks7755 4)=true :=
  by decide +kernel

private theorem pairs5_7755 : (List.finRange 8).all (ledger7755.rawTestPair ranks7755 5)=true :=
  by decide +kernel

private theorem pairs6_7755 : (List.finRange 8).all (ledger7755.rawTestPair ranks7755 6)=true :=
  by decide +kernel

private theorem pairs7_7755 : (List.finRange 8).all (ledger7755.rawTestPair ranks7755 7)=true :=
  by decide +kernel

private theorem tail_0_7755 : ledger7755.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_7755 : ledger7755.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_7755 : ledger7755.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_7755 : ledger7755.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_7755 : ledger7755.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_7755 : ledger7755.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_7755 : ledger7755.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_7755 : ledger7755.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_7755 : ledger7755.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_7755 : ledger7755.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_7755 : ledger7755.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_7755 : ledger7755.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_7755 : ledger7755.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_7755 : ledger7755.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_7755 : ledger7755.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_7755 : ledger7755.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader7755 : ledger7755.searchHeader ranks7755=true :=
  ledger7755.header_of_parts ranks7755 checkedSlots7755
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger7755.rawTestPair ranks7755 u)) pairs0_7755 pairs1_7755 pairs2_7755 pairs3_7755 pairs4_7755 pairs5_7755 pairs6_7755 pairs7_7755)
    (PriceSearch.PriceLedger.sixteen (p:=ledger7755.tailWindow) tail_0_7755 tail_1_7755 tail_2_7755 tail_3_7755 tail_4_7755 tail_5_7755 tail_6_7755 tail_7_7755 tail_8_7755 tail_9_7755 tail_10_7755 tail_11_7755 tail_12_7755 tail_13_7755 tail_14_7755 tail_15_7755)

theorem covered7755 : ledger7755.Certificate :=
  ledger7755.certificate_search ranks7755 checkedHeader7755 (by decide +kernel)

private theorem ordered_0_7887 : ledger7887.sortedSlot ranks7887 0=true :=
  by decide +kernel

private theorem ordered_1_7887 : ledger7887.sortedSlot ranks7887 1=true :=
  by decide +kernel

private theorem ordered_2_7887 : ledger7887.sortedSlot ranks7887 2=true :=
  by decide +kernel

private theorem ordered_3_7887 : ledger7887.sortedSlot ranks7887 3=true :=
  by decide +kernel

private theorem ordered_4_7887 : ledger7887.sortedSlot ranks7887 4=true :=
  by decide +kernel

private theorem ordered_5_7887 : ledger7887.sortedSlot ranks7887 5=true :=
  by decide +kernel

private theorem ordered_6_7887 : ledger7887.sortedSlot ranks7887 6=true :=
  by decide +kernel

private theorem ordered_7_7887 : ledger7887.sortedSlot ranks7887 7=true :=
  by decide +kernel

private theorem names_0_7887 : ledger7887.coveredSlot ranks7887 0=true :=
  by decide +kernel

private theorem names_1_7887 : ledger7887.coveredSlot ranks7887 1=true :=
  by decide +kernel

private theorem names_2_7887 : ledger7887.coveredSlot ranks7887 2=true :=
  by decide +kernel

private theorem names_3_7887 : ledger7887.coveredSlot ranks7887 3=true :=
  by decide +kernel

private theorem names_4_7887 : ledger7887.coveredSlot ranks7887 4=true :=
  by decide +kernel

private theorem names_5_7887 : ledger7887.coveredSlot ranks7887 5=true :=
  by decide +kernel

private theorem names_6_7887 : ledger7887.coveredSlot ranks7887 6=true :=
  by decide +kernel

private theorem names_7_7887 : ledger7887.coveredSlot ranks7887 7=true :=
  by decide +kernel

private theorem checkedSlots7887 : ledger7887.slotChecks ranks7887=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger7887.sortedSlot ranks7887 u && ledger7887.coveredSlot ranks7887 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_7887,names_0_7887⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_7887,names_1_7887⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_7887,names_2_7887⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_7887,names_3_7887⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_7887,names_4_7887⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_7887,names_5_7887⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_7887,names_6_7887⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_7887,names_7_7887⟩)

private theorem pair0_1_7887 : ledger7887.rawTestPair ranks7887 0 1=true :=
  by decide +kernel

private theorem pair0_2_7887 : ledger7887.rawTestPair ranks7887 0 2=true :=
  by decide +kernel

private theorem pair0_3_7887 : ledger7887.rawTestPair ranks7887 0 3=true :=
  by decide +kernel

private theorem pair0_4_7887 : ledger7887.rawTestPair ranks7887 0 4=true :=
  by decide +kernel

private theorem pair0_5_7887 : ledger7887.rawTestPair ranks7887 0 5=true :=
  by decide +kernel

private theorem pair0_6_7887 : ledger7887.rawTestPair ranks7887 0 6=true :=
  by decide +kernel

private theorem pair0_7_7887 : ledger7887.rawTestPair ranks7887 0 7=true :=
  by decide +kernel

private theorem pairs0_7887 : (List.finRange 8).all (ledger7887.rawTestPair ranks7887 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger7887.rawTestPair ranks7887 0)
    (by decide +kernel) pair0_1_7887 pair0_2_7887 pair0_3_7887 pair0_4_7887 pair0_5_7887 pair0_6_7887 pair0_7_7887

private theorem pairs1_7887 : (List.finRange 8).all (ledger7887.rawTestPair ranks7887 1)=true :=
  by decide +kernel

private theorem pairs2_7887 : (List.finRange 8).all (ledger7887.rawTestPair ranks7887 2)=true :=
  by decide +kernel

private theorem pairs3_7887 : (List.finRange 8).all (ledger7887.rawTestPair ranks7887 3)=true :=
  by decide +kernel

private theorem pairs4_7887 : (List.finRange 8).all (ledger7887.rawTestPair ranks7887 4)=true :=
  by decide +kernel

private theorem pairs5_7887 : (List.finRange 8).all (ledger7887.rawTestPair ranks7887 5)=true :=
  by decide +kernel

private theorem pairs6_7887 : (List.finRange 8).all (ledger7887.rawTestPair ranks7887 6)=true :=
  by decide +kernel

private theorem pairs7_7887 : (List.finRange 8).all (ledger7887.rawTestPair ranks7887 7)=true :=
  by decide +kernel

private theorem tail_0_7887 : ledger7887.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_7887 : ledger7887.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_7887 : ledger7887.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_7887 : ledger7887.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_7887 : ledger7887.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_7887 : ledger7887.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_7887 : ledger7887.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_7887 : ledger7887.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_7887 : ledger7887.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_7887 : ledger7887.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_7887 : ledger7887.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_7887 : ledger7887.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_7887 : ledger7887.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_7887 : ledger7887.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_7887 : ledger7887.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_7887 : ledger7887.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader7887 : ledger7887.searchHeader ranks7887=true :=
  ledger7887.header_of_parts ranks7887 checkedSlots7887
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger7887.rawTestPair ranks7887 u)) pairs0_7887 pairs1_7887 pairs2_7887 pairs3_7887 pairs4_7887 pairs5_7887 pairs6_7887 pairs7_7887)
    (PriceSearch.PriceLedger.sixteen (p:=ledger7887.tailWindow) tail_0_7887 tail_1_7887 tail_2_7887 tail_3_7887 tail_4_7887 tail_5_7887 tail_6_7887 tail_7_7887 tail_8_7887 tail_9_7887 tail_10_7887 tail_11_7887 tail_12_7887 tail_13_7887 tail_14_7887 tail_15_7887)

theorem covered7887 : ledger7887.Certificate :=
  ledger7887.certificate_search ranks7887 checkedHeader7887 (by decide +kernel)

private theorem ordered_0_7919 : ledger7919.sortedSlot ranks7919 0=true :=
  by decide +kernel

private theorem ordered_1_7919 : ledger7919.sortedSlot ranks7919 1=true :=
  by decide +kernel

private theorem ordered_2_7919 : ledger7919.sortedSlot ranks7919 2=true :=
  by decide +kernel

private theorem ordered_3_7919 : ledger7919.sortedSlot ranks7919 3=true :=
  by decide +kernel

private theorem ordered_4_7919 : ledger7919.sortedSlot ranks7919 4=true :=
  by decide +kernel

private theorem ordered_5_7919 : ledger7919.sortedSlot ranks7919 5=true :=
  by decide +kernel

private theorem ordered_6_7919 : ledger7919.sortedSlot ranks7919 6=true :=
  by decide +kernel

private theorem ordered_7_7919 : ledger7919.sortedSlot ranks7919 7=true :=
  by decide +kernel

private theorem names_0_7919 : ledger7919.coveredSlot ranks7919 0=true :=
  by decide +kernel

private theorem names_1_7919 : ledger7919.coveredSlot ranks7919 1=true :=
  by decide +kernel

private theorem names_2_7919 : ledger7919.coveredSlot ranks7919 2=true :=
  by decide +kernel

private theorem names_3_7919 : ledger7919.coveredSlot ranks7919 3=true :=
  by decide +kernel

private theorem names_4_7919 : ledger7919.coveredSlot ranks7919 4=true :=
  by decide +kernel

private theorem names_5_7919 : ledger7919.coveredSlot ranks7919 5=true :=
  by decide +kernel

private theorem names_6_7919 : ledger7919.coveredSlot ranks7919 6=true :=
  by decide +kernel

private theorem names_7_7919 : ledger7919.coveredSlot ranks7919 7=true :=
  by decide +kernel

private theorem checkedSlots7919 : ledger7919.slotChecks ranks7919=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger7919.sortedSlot ranks7919 u && ledger7919.coveredSlot ranks7919 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_7919,names_0_7919⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_7919,names_1_7919⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_7919,names_2_7919⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_7919,names_3_7919⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_7919,names_4_7919⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_7919,names_5_7919⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_7919,names_6_7919⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_7919,names_7_7919⟩)

private theorem pair0_1_7919 : ledger7919.rawTestPair ranks7919 0 1=true :=
  by decide +kernel

private theorem pair0_2_7919 : ledger7919.rawTestPair ranks7919 0 2=true :=
  by decide +kernel

private theorem pair0_3_7919 : ledger7919.rawTestPair ranks7919 0 3=true :=
  by decide +kernel

private theorem pair0_4_7919 : ledger7919.rawTestPair ranks7919 0 4=true :=
  by decide +kernel

private theorem pair0_5_7919 : ledger7919.rawTestPair ranks7919 0 5=true :=
  by decide +kernel

private theorem pair0_6_7919 : ledger7919.rawTestPair ranks7919 0 6=true :=
  by decide +kernel

private theorem pair0_7_7919 : ledger7919.rawTestPair ranks7919 0 7=true :=
  by decide +kernel

private theorem pairs0_7919 : (List.finRange 8).all (ledger7919.rawTestPair ranks7919 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger7919.rawTestPair ranks7919 0)
    (by decide +kernel) pair0_1_7919 pair0_2_7919 pair0_3_7919 pair0_4_7919 pair0_5_7919 pair0_6_7919 pair0_7_7919

private theorem pairs1_7919 : (List.finRange 8).all (ledger7919.rawTestPair ranks7919 1)=true :=
  by decide +kernel

private theorem pairs2_7919 : (List.finRange 8).all (ledger7919.rawTestPair ranks7919 2)=true :=
  by decide +kernel

private theorem pairs3_7919 : (List.finRange 8).all (ledger7919.rawTestPair ranks7919 3)=true :=
  by decide +kernel

private theorem pairs4_7919 : (List.finRange 8).all (ledger7919.rawTestPair ranks7919 4)=true :=
  by decide +kernel

private theorem pairs5_7919 : (List.finRange 8).all (ledger7919.rawTestPair ranks7919 5)=true :=
  by decide +kernel

private theorem pairs6_7919 : (List.finRange 8).all (ledger7919.rawTestPair ranks7919 6)=true :=
  by decide +kernel

private theorem pairs7_7919 : (List.finRange 8).all (ledger7919.rawTestPair ranks7919 7)=true :=
  by decide +kernel

private theorem tail_0_7919 : ledger7919.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_7919 : ledger7919.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_7919 : ledger7919.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_7919 : ledger7919.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_7919 : ledger7919.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_7919 : ledger7919.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_7919 : ledger7919.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_7919 : ledger7919.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_7919 : ledger7919.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_7919 : ledger7919.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_7919 : ledger7919.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_7919 : ledger7919.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_7919 : ledger7919.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_7919 : ledger7919.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_7919 : ledger7919.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_7919 : ledger7919.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader7919 : ledger7919.searchHeader ranks7919=true :=
  ledger7919.header_of_parts ranks7919 checkedSlots7919
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger7919.rawTestPair ranks7919 u)) pairs0_7919 pairs1_7919 pairs2_7919 pairs3_7919 pairs4_7919 pairs5_7919 pairs6_7919 pairs7_7919)
    (PriceSearch.PriceLedger.sixteen (p:=ledger7919.tailWindow) tail_0_7919 tail_1_7919 tail_2_7919 tail_3_7919 tail_4_7919 tail_5_7919 tail_6_7919 tail_7_7919 tail_8_7919 tail_9_7919 tail_10_7919 tail_11_7919 tail_12_7919 tail_13_7919 tail_14_7919 tail_15_7919)

theorem covered7919 : ledger7919.Certificate :=
  ledger7919.certificate_search ranks7919 checkedHeader7919 (by decide +kernel)

private theorem ordered_0_7892 : ledger7892.sortedSlot ranks7892 0=true :=
  by decide +kernel

private theorem ordered_1_7892 : ledger7892.sortedSlot ranks7892 1=true :=
  by decide +kernel

private theorem ordered_2_7892 : ledger7892.sortedSlot ranks7892 2=true :=
  by decide +kernel

private theorem ordered_3_7892 : ledger7892.sortedSlot ranks7892 3=true :=
  by decide +kernel

private theorem ordered_4_7892 : ledger7892.sortedSlot ranks7892 4=true :=
  by decide +kernel

private theorem ordered_5_7892 : ledger7892.sortedSlot ranks7892 5=true :=
  by decide +kernel

private theorem ordered_6_7892 : ledger7892.sortedSlot ranks7892 6=true :=
  by decide +kernel

private theorem ordered_7_7892 : ledger7892.sortedSlot ranks7892 7=true :=
  by decide +kernel

private theorem names_0_7892 : ledger7892.coveredSlot ranks7892 0=true :=
  by decide +kernel

private theorem names_1_7892 : ledger7892.coveredSlot ranks7892 1=true :=
  by decide +kernel

private theorem names_2_7892 : ledger7892.coveredSlot ranks7892 2=true :=
  by decide +kernel

private theorem names_3_7892 : ledger7892.coveredSlot ranks7892 3=true :=
  by decide +kernel

private theorem names_4_7892 : ledger7892.coveredSlot ranks7892 4=true :=
  by decide +kernel

private theorem names_5_7892 : ledger7892.coveredSlot ranks7892 5=true :=
  by decide +kernel

private theorem names_6_7892 : ledger7892.coveredSlot ranks7892 6=true :=
  by decide +kernel

private theorem names_7_7892 : ledger7892.coveredSlot ranks7892 7=true :=
  by decide +kernel

private theorem checkedSlots7892 : ledger7892.slotChecks ranks7892=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger7892.sortedSlot ranks7892 u && ledger7892.coveredSlot ranks7892 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_7892,names_0_7892⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_7892,names_1_7892⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_7892,names_2_7892⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_7892,names_3_7892⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_7892,names_4_7892⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_7892,names_5_7892⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_7892,names_6_7892⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_7892,names_7_7892⟩)

private theorem pair0_1_7892 : ledger7892.rawTestPair ranks7892 0 1=true :=
  by decide +kernel

private theorem pair0_2_7892 : ledger7892.rawTestPair ranks7892 0 2=true :=
  by decide +kernel

private theorem pair0_3_7892 : ledger7892.rawTestPair ranks7892 0 3=true :=
  by decide +kernel

private theorem pair0_4_7892 : ledger7892.rawTestPair ranks7892 0 4=true :=
  by decide +kernel

private theorem pair0_5_7892 : ledger7892.rawTestPair ranks7892 0 5=true :=
  by decide +kernel

private theorem pair0_6_7892 : ledger7892.rawTestPair ranks7892 0 6=true :=
  by decide +kernel

private theorem pair0_7_7892 : ledger7892.rawTestPair ranks7892 0 7=true :=
  by decide +kernel

private theorem pairs0_7892 : (List.finRange 8).all (ledger7892.rawTestPair ranks7892 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger7892.rawTestPair ranks7892 0)
    (by decide +kernel) pair0_1_7892 pair0_2_7892 pair0_3_7892 pair0_4_7892 pair0_5_7892 pair0_6_7892 pair0_7_7892

private theorem pairs1_7892 : (List.finRange 8).all (ledger7892.rawTestPair ranks7892 1)=true :=
  by decide +kernel

private theorem pairs2_7892 : (List.finRange 8).all (ledger7892.rawTestPair ranks7892 2)=true :=
  by decide +kernel

private theorem pairs3_7892 : (List.finRange 8).all (ledger7892.rawTestPair ranks7892 3)=true :=
  by decide +kernel

private theorem pairs4_7892 : (List.finRange 8).all (ledger7892.rawTestPair ranks7892 4)=true :=
  by decide +kernel

private theorem pairs5_7892 : (List.finRange 8).all (ledger7892.rawTestPair ranks7892 5)=true :=
  by decide +kernel

private theorem pairs6_7892 : (List.finRange 8).all (ledger7892.rawTestPair ranks7892 6)=true :=
  by decide +kernel

private theorem pairs7_7892 : (List.finRange 8).all (ledger7892.rawTestPair ranks7892 7)=true :=
  by decide +kernel

private theorem tail_0_7892 : ledger7892.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_7892 : ledger7892.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_7892 : ledger7892.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_7892 : ledger7892.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_7892 : ledger7892.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_7892 : ledger7892.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_7892 : ledger7892.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_7892 : ledger7892.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_7892 : ledger7892.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_7892 : ledger7892.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_7892 : ledger7892.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_7892 : ledger7892.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_7892 : ledger7892.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_7892 : ledger7892.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_7892 : ledger7892.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_7892 : ledger7892.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader7892 : ledger7892.searchHeader ranks7892=true :=
  ledger7892.header_of_parts ranks7892 checkedSlots7892
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger7892.rawTestPair ranks7892 u)) pairs0_7892 pairs1_7892 pairs2_7892 pairs3_7892 pairs4_7892 pairs5_7892 pairs6_7892 pairs7_7892)
    (PriceSearch.PriceLedger.sixteen (p:=ledger7892.tailWindow) tail_0_7892 tail_1_7892 tail_2_7892 tail_3_7892 tail_4_7892 tail_5_7892 tail_6_7892 tail_7_7892 tail_8_7892 tail_9_7892 tail_10_7892 tail_11_7892 tail_12_7892 tail_13_7892 tail_14_7892 tail_15_7892)

private def state7892_0000 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],502792192⟩

private theorem verified7892_0000 : state7892_0000.Tested ledger7892 ranks7892 :=
  by decide +kernel

private def state7892_0001 : PriceSearch.SearchPosition := ledger7892.rootPosition

private def saved7892_0001 : PriceSearch.Saved ledger7892 ranks7892 :=
  PriceSearch.Saved.insert state7892_0000 verified7892_0000 (
    PriceSearch.Saved.empty ledger7892 ranks7892)

private theorem verified7892_0001 : state7892_0001.Tested ledger7892 ranks7892 :=
  saved7892_0001.completes state7892_0001 (by decide +kernel)

theorem covered7892 : ledger7892.Certificate :=
  ledger7892.certificate_search ranks7892 checkedHeader7892 verified7892_0001

private theorem ordered_0_7946 : ledger7946.sortedSlot ranks7946 0=true :=
  by decide +kernel

private theorem ordered_1_7946 : ledger7946.sortedSlot ranks7946 1=true :=
  by decide +kernel

private theorem ordered_2_7946 : ledger7946.sortedSlot ranks7946 2=true :=
  by decide +kernel

private theorem ordered_3_7946 : ledger7946.sortedSlot ranks7946 3=true :=
  by decide +kernel

private theorem ordered_4_7946 : ledger7946.sortedSlot ranks7946 4=true :=
  by decide +kernel

private theorem ordered_5_7946 : ledger7946.sortedSlot ranks7946 5=true :=
  by decide +kernel

private theorem ordered_6_7946 : ledger7946.sortedSlot ranks7946 6=true :=
  by decide +kernel

private theorem ordered_7_7946 : ledger7946.sortedSlot ranks7946 7=true :=
  by decide +kernel

private theorem names_0_7946 : ledger7946.coveredSlot ranks7946 0=true :=
  by decide +kernel

private theorem names_1_7946 : ledger7946.coveredSlot ranks7946 1=true :=
  by decide +kernel

private theorem names_2_7946 : ledger7946.coveredSlot ranks7946 2=true :=
  by decide +kernel

private theorem names_3_7946 : ledger7946.coveredSlot ranks7946 3=true :=
  by decide +kernel

private theorem names_4_7946 : ledger7946.coveredSlot ranks7946 4=true :=
  by decide +kernel

private theorem names_5_7946 : ledger7946.coveredSlot ranks7946 5=true :=
  by decide +kernel

private theorem names_6_7946 : ledger7946.coveredSlot ranks7946 6=true :=
  by decide +kernel

private theorem names_7_7946 : ledger7946.coveredSlot ranks7946 7=true :=
  by decide +kernel

private theorem checkedSlots7946 : ledger7946.slotChecks ranks7946=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger7946.sortedSlot ranks7946 u && ledger7946.coveredSlot ranks7946 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_7946,names_0_7946⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_7946,names_1_7946⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_7946,names_2_7946⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_7946,names_3_7946⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_7946,names_4_7946⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_7946,names_5_7946⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_7946,names_6_7946⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_7946,names_7_7946⟩)

private theorem pair0_1_7946 : ledger7946.rawTestPair ranks7946 0 1=true :=
  by decide +kernel

private theorem pair0_2_7946 : ledger7946.rawTestPair ranks7946 0 2=true :=
  by decide +kernel

private theorem pair0_3_7946 : ledger7946.rawTestPair ranks7946 0 3=true :=
  by decide +kernel

private theorem pair0_4_7946 : ledger7946.rawTestPair ranks7946 0 4=true :=
  by decide +kernel

private theorem pair0_5_7946 : ledger7946.rawTestPair ranks7946 0 5=true :=
  by decide +kernel

private theorem pair0_6_7946 : ledger7946.rawTestPair ranks7946 0 6=true :=
  by decide +kernel

private theorem pair0_7_7946 : ledger7946.rawTestPair ranks7946 0 7=true :=
  by decide +kernel

private theorem pairs0_7946 : (List.finRange 8).all (ledger7946.rawTestPair ranks7946 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger7946.rawTestPair ranks7946 0)
    (by decide +kernel) pair0_1_7946 pair0_2_7946 pair0_3_7946 pair0_4_7946 pair0_5_7946 pair0_6_7946 pair0_7_7946

private theorem pairs1_7946 : (List.finRange 8).all (ledger7946.rawTestPair ranks7946 1)=true :=
  by decide +kernel

private theorem pairs2_7946 : (List.finRange 8).all (ledger7946.rawTestPair ranks7946 2)=true :=
  by decide +kernel

private theorem pairs3_7946 : (List.finRange 8).all (ledger7946.rawTestPair ranks7946 3)=true :=
  by decide +kernel

private theorem pairs4_7946 : (List.finRange 8).all (ledger7946.rawTestPair ranks7946 4)=true :=
  by decide +kernel

private theorem pairs5_7946 : (List.finRange 8).all (ledger7946.rawTestPair ranks7946 5)=true :=
  by decide +kernel

private theorem pairs6_7946 : (List.finRange 8).all (ledger7946.rawTestPair ranks7946 6)=true :=
  by decide +kernel

private theorem pairs7_7946 : (List.finRange 8).all (ledger7946.rawTestPair ranks7946 7)=true :=
  by decide +kernel

private theorem tail_0_7946 : ledger7946.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_7946 : ledger7946.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_7946 : ledger7946.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_7946 : ledger7946.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_7946 : ledger7946.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_7946 : ledger7946.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_7946 : ledger7946.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_7946 : ledger7946.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_7946 : ledger7946.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_7946 : ledger7946.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_7946 : ledger7946.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_7946 : ledger7946.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_7946 : ledger7946.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_7946 : ledger7946.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_7946 : ledger7946.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_7946 : ledger7946.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader7946 : ledger7946.searchHeader ranks7946=true :=
  ledger7946.header_of_parts ranks7946 checkedSlots7946
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger7946.rawTestPair ranks7946 u)) pairs0_7946 pairs1_7946 pairs2_7946 pairs3_7946 pairs4_7946 pairs5_7946 pairs6_7946 pairs7_7946)
    (PriceSearch.PriceLedger.sixteen (p:=ledger7946.tailWindow) tail_0_7946 tail_1_7946 tail_2_7946 tail_3_7946 tail_4_7946 tail_5_7946 tail_6_7946 tail_7_7946 tail_8_7946 tail_9_7946 tail_10_7946 tail_11_7946 tail_12_7946 tail_13_7946 tail_14_7946 tail_15_7946)

private def state7946_0000 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],967507968⟩

private theorem verified7946_0000 : state7946_0000.Tested ledger7946 ranks7946 :=
  by decide +kernel

private def state7946_0001 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],502792192⟩

private def saved7946_0001 : PriceSearch.Saved ledger7946 ranks7946 :=
  PriceSearch.Saved.insert state7946_0000 verified7946_0000 (
    PriceSearch.Saved.empty ledger7946 ranks7946)

private theorem verified7946_0001 : state7946_0001.Tested ledger7946 ranks7946 :=
  saved7946_0001.completes state7946_0001 (by decide +kernel)

private def state7946_0002 : PriceSearch.SearchPosition := ledger7946.rootPosition

private def saved7946_0002 : PriceSearch.Saved ledger7946 ranks7946 :=
  PriceSearch.Saved.insert state7946_0001 verified7946_0001 (
    PriceSearch.Saved.empty ledger7946 ranks7946)

private theorem verified7946_0002 : state7946_0002.Tested ledger7946 ranks7946 :=
  saved7946_0002.completes state7946_0002 (by decide +kernel)

theorem covered7946 : ledger7946.Certificate :=
  ledger7946.certificate_search ranks7946 checkedHeader7946 verified7946_0002

end Levine.BookPair.PriceChecks
