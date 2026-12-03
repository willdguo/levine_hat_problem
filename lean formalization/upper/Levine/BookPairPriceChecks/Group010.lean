import Levine.BookPairPriceData.Part021
import Levine.BookPairPriceData.Part023
import Levine.BookPairPriceRankData.Part021
import Levine.BookPairPriceRankData.Part023
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0110 : ledger0110.sortedSlot ranks0110 0=true :=
  by decide +kernel

private theorem ordered_1_0110 : ledger0110.sortedSlot ranks0110 1=true :=
  by decide +kernel

private theorem ordered_2_0110 : ledger0110.sortedSlot ranks0110 2=true :=
  by decide +kernel

private theorem ordered_3_0110 : ledger0110.sortedSlot ranks0110 3=true :=
  by decide +kernel

private theorem ordered_4_0110 : ledger0110.sortedSlot ranks0110 4=true :=
  by decide +kernel

private theorem ordered_5_0110 : ledger0110.sortedSlot ranks0110 5=true :=
  by decide +kernel

private theorem ordered_6_0110 : ledger0110.sortedSlot ranks0110 6=true :=
  by decide +kernel

private theorem ordered_7_0110 : ledger0110.sortedSlot ranks0110 7=true :=
  by decide +kernel

private theorem names_0_0110 : ledger0110.coveredSlot ranks0110 0=true :=
  by decide +kernel

private theorem names_1_0110 : ledger0110.coveredSlot ranks0110 1=true :=
  by decide +kernel

private theorem names_2_0110 : ledger0110.coveredSlot ranks0110 2=true :=
  by decide +kernel

private theorem names_3_0110 : ledger0110.coveredSlot ranks0110 3=true :=
  by decide +kernel

private theorem names_4_0110 : ledger0110.coveredSlot ranks0110 4=true :=
  by decide +kernel

private theorem names_5_0110 : ledger0110.coveredSlot ranks0110 5=true :=
  by decide +kernel

private theorem names_6_0110 : ledger0110.coveredSlot ranks0110 6=true :=
  by decide +kernel

private theorem names_7_0110 : ledger0110.coveredSlot ranks0110 7=true :=
  by decide +kernel

private theorem checkedSlots0110 : ledger0110.slotChecks ranks0110=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0110.sortedSlot ranks0110 u && ledger0110.coveredSlot ranks0110 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0110,names_0_0110⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0110,names_1_0110⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0110,names_2_0110⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0110,names_3_0110⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0110,names_4_0110⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0110,names_5_0110⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0110,names_6_0110⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0110,names_7_0110⟩)

private theorem pairs0_0110 : (List.finRange 8).all (ledger0110.rawTestPair ranks0110 0)=true :=
  by decide +kernel

private theorem pairs1_0110 : (List.finRange 8).all (ledger0110.rawTestPair ranks0110 1)=true :=
  by decide +kernel

private theorem pair2_3_0110 : ledger0110.rawTestPair ranks0110 2 3=true :=
  by decide +kernel

private theorem pair2_4_0110 : ledger0110.rawTestPair ranks0110 2 4=true :=
  by decide +kernel

private theorem pair2_6_0110 : ledger0110.rawTestPair ranks0110 2 6=true :=
  by decide +kernel

private theorem pair2_7_0110 : ledger0110.rawTestPair ranks0110 2 7=true :=
  by decide +kernel

private theorem pairs2_0110 : (List.finRange 8).all (ledger0110.rawTestPair ranks0110 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0110.rawTestPair ranks0110 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0110 pair2_4_0110 (by decide +kernel) pair2_6_0110 pair2_7_0110

private theorem pairs3_0110 : (List.finRange 8).all (ledger0110.rawTestPair ranks0110 3)=true :=
  by decide +kernel

private theorem pairs4_0110 : (List.finRange 8).all (ledger0110.rawTestPair ranks0110 4)=true :=
  by decide +kernel

private theorem pairs5_0110 : (List.finRange 8).all (ledger0110.rawTestPair ranks0110 5)=true :=
  by decide +kernel

private theorem pairs6_0110 : (List.finRange 8).all (ledger0110.rawTestPair ranks0110 6)=true :=
  by decide +kernel

private theorem pairs7_0110 : (List.finRange 8).all (ledger0110.rawTestPair ranks0110 7)=true :=
  by decide +kernel

private theorem tail_0_0110 : ledger0110.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0110 : ledger0110.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0110 : ledger0110.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0110 : ledger0110.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0110 : ledger0110.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0110 : ledger0110.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0110 : ledger0110.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0110 : ledger0110.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0110 : ledger0110.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0110 : ledger0110.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0110 : ledger0110.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0110 : ledger0110.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0110 : ledger0110.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0110 : ledger0110.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0110 : ledger0110.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0110 : ledger0110.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0110 : ledger0110.searchHeader ranks0110=true :=
  ledger0110.header_of_parts ranks0110 checkedSlots0110
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0110.rawTestPair ranks0110 u)) pairs0_0110 pairs1_0110 pairs2_0110 pairs3_0110 pairs4_0110 pairs5_0110 pairs6_0110 pairs7_0110)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0110.tailWindow) tail_0_0110 tail_1_0110 tail_2_0110 tail_3_0110 tail_4_0110 tail_5_0110 tail_6_0110 tail_7_0110 tail_8_0110 tail_9_0110 tail_10_0110 tail_11_0110 tail_12_0110 tail_13_0110 tail_14_0110 tail_15_0110)

theorem covered0110 : ledger0110.Certificate :=
  ledger0110.certificate_search ranks0110 checkedHeader0110 (by decide +kernel)

private theorem ordered_0_0106 : ledger0106.sortedSlot ranks0106 0=true :=
  by decide +kernel

private theorem ordered_1_0106 : ledger0106.sortedSlot ranks0106 1=true :=
  by decide +kernel

private theorem ordered_2_0106 : ledger0106.sortedSlot ranks0106 2=true :=
  by decide +kernel

private theorem ordered_3_0106 : ledger0106.sortedSlot ranks0106 3=true :=
  by decide +kernel

private theorem ordered_4_0106 : ledger0106.sortedSlot ranks0106 4=true :=
  by decide +kernel

private theorem ordered_5_0106 : ledger0106.sortedSlot ranks0106 5=true :=
  by decide +kernel

private theorem ordered_6_0106 : ledger0106.sortedSlot ranks0106 6=true :=
  by decide +kernel

private theorem ordered_7_0106 : ledger0106.sortedSlot ranks0106 7=true :=
  by decide +kernel

private theorem names_0_0106 : ledger0106.coveredSlot ranks0106 0=true :=
  by decide +kernel

private theorem names_1_0106 : ledger0106.coveredSlot ranks0106 1=true :=
  by decide +kernel

private theorem names_2_0106 : ledger0106.coveredSlot ranks0106 2=true :=
  by decide +kernel

private theorem names_3_0106 : ledger0106.coveredSlot ranks0106 3=true :=
  by decide +kernel

private theorem names_4_0106 : ledger0106.coveredSlot ranks0106 4=true :=
  by decide +kernel

private theorem names_5_0106 : ledger0106.coveredSlot ranks0106 5=true :=
  by decide +kernel

private theorem names_6_0106 : ledger0106.coveredSlot ranks0106 6=true :=
  by decide +kernel

private theorem names_7_0106 : ledger0106.coveredSlot ranks0106 7=true :=
  by decide +kernel

private theorem checkedSlots0106 : ledger0106.slotChecks ranks0106=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0106.sortedSlot ranks0106 u && ledger0106.coveredSlot ranks0106 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0106,names_0_0106⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0106,names_1_0106⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0106,names_2_0106⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0106,names_3_0106⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0106,names_4_0106⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0106,names_5_0106⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0106,names_6_0106⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0106,names_7_0106⟩)

private theorem pairs0_0106 : (List.finRange 8).all (ledger0106.rawTestPair ranks0106 0)=true :=
  by decide +kernel

private theorem pairs1_0106 : (List.finRange 8).all (ledger0106.rawTestPair ranks0106 1)=true :=
  by decide +kernel

private theorem pair2_3_0106 : ledger0106.rawTestPair ranks0106 2 3=true :=
  by decide +kernel

private theorem pair2_4_0106 : ledger0106.rawTestPair ranks0106 2 4=true :=
  by decide +kernel

private theorem pair2_5_0106 : ledger0106.rawTestPair ranks0106 2 5=true :=
  by decide +kernel

private theorem pair2_6_0106 : ledger0106.rawTestPair ranks0106 2 6=true :=
  by decide +kernel

private theorem pair2_7_0106 : ledger0106.rawTestPair ranks0106 2 7=true :=
  by decide +kernel

private theorem pairs2_0106 : (List.finRange 8).all (ledger0106.rawTestPair ranks0106 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0106.rawTestPair ranks0106 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0106 pair2_4_0106 pair2_5_0106 pair2_6_0106 pair2_7_0106

private theorem pairs3_0106 : (List.finRange 8).all (ledger0106.rawTestPair ranks0106 3)=true :=
  by decide +kernel

private theorem pairs4_0106 : (List.finRange 8).all (ledger0106.rawTestPair ranks0106 4)=true :=
  by decide +kernel

private theorem pairs5_0106 : (List.finRange 8).all (ledger0106.rawTestPair ranks0106 5)=true :=
  by decide +kernel

private theorem pairs6_0106 : (List.finRange 8).all (ledger0106.rawTestPair ranks0106 6)=true :=
  by decide +kernel

private theorem pairs7_0106 : (List.finRange 8).all (ledger0106.rawTestPair ranks0106 7)=true :=
  by decide +kernel

private theorem tail_0_0106 : ledger0106.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0106 : ledger0106.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0106 : ledger0106.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0106 : ledger0106.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0106 : ledger0106.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0106 : ledger0106.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0106 : ledger0106.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0106 : ledger0106.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0106 : ledger0106.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0106 : ledger0106.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0106 : ledger0106.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0106 : ledger0106.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0106 : ledger0106.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0106 : ledger0106.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0106 : ledger0106.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0106 : ledger0106.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0106 : ledger0106.searchHeader ranks0106=true :=
  ledger0106.header_of_parts ranks0106 checkedSlots0106
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0106.rawTestPair ranks0106 u)) pairs0_0106 pairs1_0106 pairs2_0106 pairs3_0106 pairs4_0106 pairs5_0106 pairs6_0106 pairs7_0106)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0106.tailWindow) tail_0_0106 tail_1_0106 tail_2_0106 tail_3_0106 tail_4_0106 tail_5_0106 tail_6_0106 tail_7_0106 tail_8_0106 tail_9_0106 tail_10_0106 tail_11_0106 tail_12_0106 tail_13_0106 tail_14_0106 tail_15_0106)

theorem covered0106 : ledger0106.Certificate :=
  ledger0106.certificate_search ranks0106 checkedHeader0106 (by decide +kernel)

private theorem ordered_0_0116 : ledger0116.sortedSlot ranks0116 0=true :=
  by decide +kernel

private theorem ordered_1_0116 : ledger0116.sortedSlot ranks0116 1=true :=
  by decide +kernel

private theorem ordered_2_0116 : ledger0116.sortedSlot ranks0116 2=true :=
  by decide +kernel

private theorem ordered_3_0116 : ledger0116.sortedSlot ranks0116 3=true :=
  by decide +kernel

private theorem ordered_4_0116 : ledger0116.sortedSlot ranks0116 4=true :=
  by decide +kernel

private theorem ordered_5_0116 : ledger0116.sortedSlot ranks0116 5=true :=
  by decide +kernel

private theorem ordered_6_0116 : ledger0116.sortedSlot ranks0116 6=true :=
  by decide +kernel

private theorem ordered_7_0116 : ledger0116.sortedSlot ranks0116 7=true :=
  by decide +kernel

private theorem names_0_0116 : ledger0116.coveredSlot ranks0116 0=true :=
  by decide +kernel

private theorem names_1_0116 : ledger0116.coveredSlot ranks0116 1=true :=
  by decide +kernel

private theorem names_2_0116 : ledger0116.coveredSlot ranks0116 2=true :=
  by decide +kernel

private theorem names_3_0116 : ledger0116.coveredSlot ranks0116 3=true :=
  by decide +kernel

private theorem names_4_0116 : ledger0116.coveredSlot ranks0116 4=true :=
  by decide +kernel

private theorem names_5_0116 : ledger0116.coveredSlot ranks0116 5=true :=
  by decide +kernel

private theorem names_6_0116 : ledger0116.coveredSlot ranks0116 6=true :=
  by decide +kernel

private theorem names_7_0116 : ledger0116.coveredSlot ranks0116 7=true :=
  by decide +kernel

private theorem checkedSlots0116 : ledger0116.slotChecks ranks0116=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0116.sortedSlot ranks0116 u && ledger0116.coveredSlot ranks0116 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0116,names_0_0116⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0116,names_1_0116⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0116,names_2_0116⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0116,names_3_0116⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0116,names_4_0116⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0116,names_5_0116⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0116,names_6_0116⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0116,names_7_0116⟩)

private theorem pair0_2_0116 : ledger0116.rawTestPair ranks0116 0 2=true :=
  by decide +kernel

private theorem pairs0_0116 : (List.finRange 8).all (ledger0116.rawTestPair ranks0116 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0116.rawTestPair ranks0116 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0116 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0116 : (List.finRange 8).all (ledger0116.rawTestPair ranks0116 1)=true :=
  by decide +kernel

private theorem pairs2_0116 : (List.finRange 8).all (ledger0116.rawTestPair ranks0116 2)=true :=
  by decide +kernel

private theorem pairs3_0116 : (List.finRange 8).all (ledger0116.rawTestPair ranks0116 3)=true :=
  by decide +kernel

private theorem pairs4_0116 : (List.finRange 8).all (ledger0116.rawTestPair ranks0116 4)=true :=
  by decide +kernel

private theorem pairs5_0116 : (List.finRange 8).all (ledger0116.rawTestPair ranks0116 5)=true :=
  by decide +kernel

private theorem pairs6_0116 : (List.finRange 8).all (ledger0116.rawTestPair ranks0116 6)=true :=
  by decide +kernel

private theorem pairs7_0116 : (List.finRange 8).all (ledger0116.rawTestPair ranks0116 7)=true :=
  by decide +kernel

private theorem tail_0_0116 : ledger0116.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0116 : ledger0116.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0116 : ledger0116.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0116 : ledger0116.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0116 : ledger0116.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0116 : ledger0116.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0116 : ledger0116.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0116 : ledger0116.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0116 : ledger0116.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0116 : ledger0116.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0116 : ledger0116.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0116 : ledger0116.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0116 : ledger0116.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0116 : ledger0116.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0116 : ledger0116.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0116 : ledger0116.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0116 : ledger0116.searchHeader ranks0116=true :=
  ledger0116.header_of_parts ranks0116 checkedSlots0116
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0116.rawTestPair ranks0116 u)) pairs0_0116 pairs1_0116 pairs2_0116 pairs3_0116 pairs4_0116 pairs5_0116 pairs6_0116 pairs7_0116)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0116.tailWindow) tail_0_0116 tail_1_0116 tail_2_0116 tail_3_0116 tail_4_0116 tail_5_0116 tail_6_0116 tail_7_0116 tail_8_0116 tail_9_0116 tail_10_0116 tail_11_0116 tail_12_0116 tail_13_0116 tail_14_0116 tail_15_0116)

theorem covered0116 : ledger0116.Certificate :=
  ledger0116.certificate_search ranks0116 checkedHeader0116 (by decide +kernel)

private theorem ordered_0_0114 : ledger0114.sortedSlot ranks0114 0=true :=
  by decide +kernel

private theorem ordered_1_0114 : ledger0114.sortedSlot ranks0114 1=true :=
  by decide +kernel

private theorem ordered_2_0114 : ledger0114.sortedSlot ranks0114 2=true :=
  by decide +kernel

private theorem ordered_3_0114 : ledger0114.sortedSlot ranks0114 3=true :=
  by decide +kernel

private theorem ordered_4_0114 : ledger0114.sortedSlot ranks0114 4=true :=
  by decide +kernel

private theorem ordered_5_0114 : ledger0114.sortedSlot ranks0114 5=true :=
  by decide +kernel

private theorem ordered_6_0114 : ledger0114.sortedSlot ranks0114 6=true :=
  by decide +kernel

private theorem ordered_7_0114 : ledger0114.sortedSlot ranks0114 7=true :=
  by decide +kernel

private theorem names_0_0114 : ledger0114.coveredSlot ranks0114 0=true :=
  by decide +kernel

private theorem names_1_0114 : ledger0114.coveredSlot ranks0114 1=true :=
  by decide +kernel

private theorem names_2_0114 : ledger0114.coveredSlot ranks0114 2=true :=
  by decide +kernel

private theorem names_3_0114 : ledger0114.coveredSlot ranks0114 3=true :=
  by decide +kernel

private theorem names_4_0114 : ledger0114.coveredSlot ranks0114 4=true :=
  by decide +kernel

private theorem names_5_0114 : ledger0114.coveredSlot ranks0114 5=true :=
  by decide +kernel

private theorem names_6_0114 : ledger0114.coveredSlot ranks0114 6=true :=
  by decide +kernel

private theorem names_7_0114 : ledger0114.coveredSlot ranks0114 7=true :=
  by decide +kernel

private theorem checkedSlots0114 : ledger0114.slotChecks ranks0114=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0114.sortedSlot ranks0114 u && ledger0114.coveredSlot ranks0114 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0114,names_0_0114⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0114,names_1_0114⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0114,names_2_0114⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0114,names_3_0114⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0114,names_4_0114⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0114,names_5_0114⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0114,names_6_0114⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0114,names_7_0114⟩)

private theorem pair0_2_0114 : ledger0114.rawTestPair ranks0114 0 2=true :=
  by decide +kernel

private theorem pair0_3_0114 : ledger0114.rawTestPair ranks0114 0 3=true :=
  by decide +kernel

private theorem pair0_4_0114 : ledger0114.rawTestPair ranks0114 0 4=true :=
  by decide +kernel

private theorem pair0_5_0114 : ledger0114.rawTestPair ranks0114 0 5=true :=
  by decide +kernel

private theorem pair0_6_0114 : ledger0114.rawTestPair ranks0114 0 6=true :=
  by decide +kernel

private theorem pair0_7_0114 : ledger0114.rawTestPair ranks0114 0 7=true :=
  by decide +kernel

private theorem pairs0_0114 : (List.finRange 8).all (ledger0114.rawTestPair ranks0114 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0114.rawTestPair ranks0114 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0114 pair0_3_0114 pair0_4_0114 pair0_5_0114 pair0_6_0114 pair0_7_0114

private theorem pairs1_0114 : (List.finRange 8).all (ledger0114.rawTestPair ranks0114 1)=true :=
  by decide +kernel

private theorem pairs2_0114 : (List.finRange 8).all (ledger0114.rawTestPair ranks0114 2)=true :=
  by decide +kernel

private theorem pairs3_0114 : (List.finRange 8).all (ledger0114.rawTestPair ranks0114 3)=true :=
  by decide +kernel

private theorem pairs4_0114 : (List.finRange 8).all (ledger0114.rawTestPair ranks0114 4)=true :=
  by decide +kernel

private theorem pairs5_0114 : (List.finRange 8).all (ledger0114.rawTestPair ranks0114 5)=true :=
  by decide +kernel

private theorem pairs6_0114 : (List.finRange 8).all (ledger0114.rawTestPair ranks0114 6)=true :=
  by decide +kernel

private theorem pairs7_0114 : (List.finRange 8).all (ledger0114.rawTestPair ranks0114 7)=true :=
  by decide +kernel

private theorem tail_0_0114 : ledger0114.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0114 : ledger0114.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0114 : ledger0114.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0114 : ledger0114.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0114 : ledger0114.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0114 : ledger0114.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0114 : ledger0114.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0114 : ledger0114.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0114 : ledger0114.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0114 : ledger0114.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0114 : ledger0114.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0114 : ledger0114.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0114 : ledger0114.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0114 : ledger0114.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0114 : ledger0114.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0114 : ledger0114.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0114 : ledger0114.searchHeader ranks0114=true :=
  ledger0114.header_of_parts ranks0114 checkedSlots0114
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0114.rawTestPair ranks0114 u)) pairs0_0114 pairs1_0114 pairs2_0114 pairs3_0114 pairs4_0114 pairs5_0114 pairs6_0114 pairs7_0114)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0114.tailWindow) tail_0_0114 tail_1_0114 tail_2_0114 tail_3_0114 tail_4_0114 tail_5_0114 tail_6_0114 tail_7_0114 tail_8_0114 tail_9_0114 tail_10_0114 tail_11_0114 tail_12_0114 tail_13_0114 tail_14_0114 tail_15_0114)

theorem covered0114 : ledger0114.Certificate :=
  ledger0114.certificate_search ranks0114 checkedHeader0114 (by decide +kernel)

private theorem ordered_0_0120 : ledger0120.sortedSlot ranks0120 0=true :=
  by decide +kernel

private theorem ordered_1_0120 : ledger0120.sortedSlot ranks0120 1=true :=
  by decide +kernel

private theorem ordered_2_0120 : ledger0120.sortedSlot ranks0120 2=true :=
  by decide +kernel

private theorem ordered_3_0120 : ledger0120.sortedSlot ranks0120 3=true :=
  by decide +kernel

private theorem ordered_4_0120 : ledger0120.sortedSlot ranks0120 4=true :=
  by decide +kernel

private theorem ordered_5_0120 : ledger0120.sortedSlot ranks0120 5=true :=
  by decide +kernel

private theorem ordered_6_0120 : ledger0120.sortedSlot ranks0120 6=true :=
  by decide +kernel

private theorem ordered_7_0120 : ledger0120.sortedSlot ranks0120 7=true :=
  by decide +kernel

private theorem names_0_0120 : ledger0120.coveredSlot ranks0120 0=true :=
  by decide +kernel

private theorem names_1_0120 : ledger0120.coveredSlot ranks0120 1=true :=
  by decide +kernel

private theorem names_2_0120 : ledger0120.coveredSlot ranks0120 2=true :=
  by decide +kernel

private theorem names_3_0120 : ledger0120.coveredSlot ranks0120 3=true :=
  by decide +kernel

private theorem names_4_0120 : ledger0120.coveredSlot ranks0120 4=true :=
  by decide +kernel

private theorem names_5_0120 : ledger0120.coveredSlot ranks0120 5=true :=
  by decide +kernel

private theorem names_6_0120 : ledger0120.coveredSlot ranks0120 6=true :=
  by decide +kernel

private theorem names_7_0120 : ledger0120.coveredSlot ranks0120 7=true :=
  by decide +kernel

private theorem checkedSlots0120 : ledger0120.slotChecks ranks0120=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0120.sortedSlot ranks0120 u && ledger0120.coveredSlot ranks0120 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0120,names_0_0120⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0120,names_1_0120⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0120,names_2_0120⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0120,names_3_0120⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0120,names_4_0120⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0120,names_5_0120⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0120,names_6_0120⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0120,names_7_0120⟩)

private theorem pair0_1_0120 : ledger0120.rawTestPair ranks0120 0 1=true :=
  by decide +kernel

private theorem pair0_2_0120 : ledger0120.rawTestPair ranks0120 0 2=true :=
  by decide +kernel

private theorem pair0_3_0120 : ledger0120.rawTestPair ranks0120 0 3=true :=
  by decide +kernel

private theorem pair0_4_0120 : ledger0120.rawTestPair ranks0120 0 4=true :=
  by decide +kernel

private theorem pair0_5_0120 : ledger0120.rawTestPair ranks0120 0 5=true :=
  by decide +kernel

private theorem pair0_6_0120 : ledger0120.rawTestPair ranks0120 0 6=true :=
  by decide +kernel

private theorem pair0_7_0120 : ledger0120.rawTestPair ranks0120 0 7=true :=
  by decide +kernel

private theorem pairs0_0120 : (List.finRange 8).all (ledger0120.rawTestPair ranks0120 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0120.rawTestPair ranks0120 0)
    (by decide +kernel) pair0_1_0120 pair0_2_0120 pair0_3_0120 pair0_4_0120 pair0_5_0120 pair0_6_0120 pair0_7_0120

private theorem pairs1_0120 : (List.finRange 8).all (ledger0120.rawTestPair ranks0120 1)=true :=
  by decide +kernel

private theorem pairs2_0120 : (List.finRange 8).all (ledger0120.rawTestPair ranks0120 2)=true :=
  by decide +kernel

private theorem pairs3_0120 : (List.finRange 8).all (ledger0120.rawTestPair ranks0120 3)=true :=
  by decide +kernel

private theorem pairs4_0120 : (List.finRange 8).all (ledger0120.rawTestPair ranks0120 4)=true :=
  by decide +kernel

private theorem pairs5_0120 : (List.finRange 8).all (ledger0120.rawTestPair ranks0120 5)=true :=
  by decide +kernel

private theorem pairs6_0120 : (List.finRange 8).all (ledger0120.rawTestPair ranks0120 6)=true :=
  by decide +kernel

private theorem pairs7_0120 : (List.finRange 8).all (ledger0120.rawTestPair ranks0120 7)=true :=
  by decide +kernel

private theorem tail_0_0120 : ledger0120.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0120 : ledger0120.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0120 : ledger0120.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0120 : ledger0120.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0120 : ledger0120.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0120 : ledger0120.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0120 : ledger0120.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0120 : ledger0120.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0120 : ledger0120.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0120 : ledger0120.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0120 : ledger0120.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0120 : ledger0120.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0120 : ledger0120.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0120 : ledger0120.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0120 : ledger0120.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0120 : ledger0120.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0120 : ledger0120.searchHeader ranks0120=true :=
  ledger0120.header_of_parts ranks0120 checkedSlots0120
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0120.rawTestPair ranks0120 u)) pairs0_0120 pairs1_0120 pairs2_0120 pairs3_0120 pairs4_0120 pairs5_0120 pairs6_0120 pairs7_0120)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0120.tailWindow) tail_0_0120 tail_1_0120 tail_2_0120 tail_3_0120 tail_4_0120 tail_5_0120 tail_6_0120 tail_7_0120 tail_8_0120 tail_9_0120 tail_10_0120 tail_11_0120 tail_12_0120 tail_13_0120 tail_14_0120 tail_15_0120)

theorem covered0120 : ledger0120.Certificate :=
  ledger0120.certificate_search ranks0120 checkedHeader0120 (by decide +kernel)

private theorem ordered_0_0124 : ledger0124.sortedSlot ranks0124 0=true :=
  by decide +kernel

private theorem ordered_1_0124 : ledger0124.sortedSlot ranks0124 1=true :=
  by decide +kernel

private theorem ordered_2_0124 : ledger0124.sortedSlot ranks0124 2=true :=
  by decide +kernel

private theorem ordered_3_0124 : ledger0124.sortedSlot ranks0124 3=true :=
  by decide +kernel

private theorem ordered_4_0124 : ledger0124.sortedSlot ranks0124 4=true :=
  by decide +kernel

private theorem ordered_5_0124 : ledger0124.sortedSlot ranks0124 5=true :=
  by decide +kernel

private theorem ordered_6_0124 : ledger0124.sortedSlot ranks0124 6=true :=
  by decide +kernel

private theorem ordered_7_0124 : ledger0124.sortedSlot ranks0124 7=true :=
  by decide +kernel

private theorem names_0_0124 : ledger0124.coveredSlot ranks0124 0=true :=
  by decide +kernel

private theorem names_1_0124 : ledger0124.coveredSlot ranks0124 1=true :=
  by decide +kernel

private theorem names_2_0124 : ledger0124.coveredSlot ranks0124 2=true :=
  by decide +kernel

private theorem names_3_0124 : ledger0124.coveredSlot ranks0124 3=true :=
  by decide +kernel

private theorem names_4_0124 : ledger0124.coveredSlot ranks0124 4=true :=
  by decide +kernel

private theorem names_5_0124 : ledger0124.coveredSlot ranks0124 5=true :=
  by decide +kernel

private theorem names_6_0124 : ledger0124.coveredSlot ranks0124 6=true :=
  by decide +kernel

private theorem names_7_0124 : ledger0124.coveredSlot ranks0124 7=true :=
  by decide +kernel

private theorem checkedSlots0124 : ledger0124.slotChecks ranks0124=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0124.sortedSlot ranks0124 u && ledger0124.coveredSlot ranks0124 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0124,names_0_0124⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0124,names_1_0124⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0124,names_2_0124⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0124,names_3_0124⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0124,names_4_0124⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0124,names_5_0124⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0124,names_6_0124⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0124,names_7_0124⟩)

private theorem pair0_1_0124 : ledger0124.rawTestPair ranks0124 0 1=true :=
  by decide +kernel

private theorem pair0_2_0124 : ledger0124.rawTestPair ranks0124 0 2=true :=
  by decide +kernel

private theorem pair0_3_0124 : ledger0124.rawTestPair ranks0124 0 3=true :=
  by decide +kernel

private theorem pair0_4_0124 : ledger0124.rawTestPair ranks0124 0 4=true :=
  by decide +kernel

private theorem pair0_5_0124 : ledger0124.rawTestPair ranks0124 0 5=true :=
  by decide +kernel

private theorem pair0_6_0124 : ledger0124.rawTestPair ranks0124 0 6=true :=
  by decide +kernel

private theorem pair0_7_0124 : ledger0124.rawTestPair ranks0124 0 7=true :=
  by decide +kernel

private theorem pairs0_0124 : (List.finRange 8).all (ledger0124.rawTestPair ranks0124 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0124.rawTestPair ranks0124 0)
    (by decide +kernel) pair0_1_0124 pair0_2_0124 pair0_3_0124 pair0_4_0124 pair0_5_0124 pair0_6_0124 pair0_7_0124

private theorem pairs1_0124 : (List.finRange 8).all (ledger0124.rawTestPair ranks0124 1)=true :=
  by decide +kernel

private theorem pairs2_0124 : (List.finRange 8).all (ledger0124.rawTestPair ranks0124 2)=true :=
  by decide +kernel

private theorem pairs3_0124 : (List.finRange 8).all (ledger0124.rawTestPair ranks0124 3)=true :=
  by decide +kernel

private theorem pairs4_0124 : (List.finRange 8).all (ledger0124.rawTestPair ranks0124 4)=true :=
  by decide +kernel

private theorem pairs5_0124 : (List.finRange 8).all (ledger0124.rawTestPair ranks0124 5)=true :=
  by decide +kernel

private theorem pairs6_0124 : (List.finRange 8).all (ledger0124.rawTestPair ranks0124 6)=true :=
  by decide +kernel

private theorem pairs7_0124 : (List.finRange 8).all (ledger0124.rawTestPair ranks0124 7)=true :=
  by decide +kernel

private theorem tail_0_0124 : ledger0124.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0124 : ledger0124.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0124 : ledger0124.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0124 : ledger0124.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0124 : ledger0124.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0124 : ledger0124.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0124 : ledger0124.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0124 : ledger0124.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0124 : ledger0124.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0124 : ledger0124.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0124 : ledger0124.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0124 : ledger0124.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0124 : ledger0124.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0124 : ledger0124.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0124 : ledger0124.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0124 : ledger0124.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0124 : ledger0124.searchHeader ranks0124=true :=
  ledger0124.header_of_parts ranks0124 checkedSlots0124
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0124.rawTestPair ranks0124 u)) pairs0_0124 pairs1_0124 pairs2_0124 pairs3_0124 pairs4_0124 pairs5_0124 pairs6_0124 pairs7_0124)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0124.tailWindow) tail_0_0124 tail_1_0124 tail_2_0124 tail_3_0124 tail_4_0124 tail_5_0124 tail_6_0124 tail_7_0124 tail_8_0124 tail_9_0124 tail_10_0124 tail_11_0124 tail_12_0124 tail_13_0124 tail_14_0124 tail_15_0124)

theorem covered0124 : ledger0124.Certificate :=
  ledger0124.certificate_search ranks0124 checkedHeader0124 (by decide +kernel)

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0113 : ledger0113.sortedSlot ranks0113 0=true :=
  by decide +kernel

private theorem ordered_1_0113 : ledger0113.sortedSlot ranks0113 1=true :=
  by decide +kernel

private theorem ordered_2_0113 : ledger0113.sortedSlot ranks0113 2=true :=
  by decide +kernel

private theorem ordered_3_0113 : ledger0113.sortedSlot ranks0113 3=true :=
  by decide +kernel

private theorem ordered_4_0113 : ledger0113.sortedSlot ranks0113 4=true :=
  by decide +kernel

private theorem ordered_5_0113 : ledger0113.sortedSlot ranks0113 5=true :=
  by decide +kernel

private theorem ordered_6_0113 : ledger0113.sortedSlot ranks0113 6=true :=
  by decide +kernel

private theorem ordered_7_0113 : ledger0113.sortedSlot ranks0113 7=true :=
  by decide +kernel

private theorem names_0_0113 : ledger0113.coveredSlot ranks0113 0=true :=
  by decide +kernel

private theorem names_1_0113 : ledger0113.coveredSlot ranks0113 1=true :=
  by decide +kernel

private theorem names_2_0113 : ledger0113.coveredSlot ranks0113 2=true :=
  by decide +kernel

private theorem names_3_0113 : ledger0113.coveredSlot ranks0113 3=true :=
  by decide +kernel

private theorem names_4_0113 : ledger0113.coveredSlot ranks0113 4=true :=
  by decide +kernel

private theorem names_5_0113 : ledger0113.coveredSlot ranks0113 5=true :=
  by decide +kernel

private theorem names_6_0113 : ledger0113.coveredSlot ranks0113 6=true :=
  by decide +kernel

private theorem names_7_0113 : ledger0113.coveredSlot ranks0113 7=true :=
  by decide +kernel

private theorem checkedSlots0113 : ledger0113.slotChecks ranks0113=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0113.sortedSlot ranks0113 u && ledger0113.coveredSlot ranks0113 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0113,names_0_0113⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0113,names_1_0113⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0113,names_2_0113⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0113,names_3_0113⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0113,names_4_0113⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0113,names_5_0113⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0113,names_6_0113⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0113,names_7_0113⟩)

private theorem pair0_1_0113 : ledger0113.rawTestPair ranks0113 0 1=true :=
  by decide +kernel

private theorem pair0_2_0113 : ledger0113.rawTestPair ranks0113 0 2=true :=
  by decide +kernel

private theorem pair0_3_0113 : ledger0113.rawTestPair ranks0113 0 3=true :=
  by decide +kernel

private theorem pair0_4_0113 : ledger0113.rawTestPair ranks0113 0 4=true :=
  by decide +kernel

private theorem pair0_5_0113 : ledger0113.rawTestPair ranks0113 0 5=true :=
  by decide +kernel

private theorem pair0_6_0113 : ledger0113.rawTestPair ranks0113 0 6=true :=
  by decide +kernel

private theorem pair0_7_0113 : ledger0113.rawTestPair ranks0113 0 7=true :=
  by decide +kernel

private theorem pairs0_0113 : (List.finRange 8).all (ledger0113.rawTestPair ranks0113 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0113.rawTestPair ranks0113 0)
    (by decide +kernel) pair0_1_0113 pair0_2_0113 pair0_3_0113 pair0_4_0113 pair0_5_0113 pair0_6_0113 pair0_7_0113

private theorem pairs1_0113 : (List.finRange 8).all (ledger0113.rawTestPair ranks0113 1)=true :=
  by decide +kernel

private theorem pairs2_0113 : (List.finRange 8).all (ledger0113.rawTestPair ranks0113 2)=true :=
  by decide +kernel

private theorem pairs3_0113 : (List.finRange 8).all (ledger0113.rawTestPair ranks0113 3)=true :=
  by decide +kernel

private theorem pairs4_0113 : (List.finRange 8).all (ledger0113.rawTestPair ranks0113 4)=true :=
  by decide +kernel

private theorem pairs5_0113 : (List.finRange 8).all (ledger0113.rawTestPair ranks0113 5)=true :=
  by decide +kernel

private theorem pairs6_0113 : (List.finRange 8).all (ledger0113.rawTestPair ranks0113 6)=true :=
  by decide +kernel

private theorem pairs7_0113 : (List.finRange 8).all (ledger0113.rawTestPair ranks0113 7)=true :=
  by decide +kernel

private theorem tail_0_0113 : ledger0113.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0113 : ledger0113.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0113 : ledger0113.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0113 : ledger0113.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0113 : ledger0113.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0113 : ledger0113.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0113 : ledger0113.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0113 : ledger0113.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0113 : ledger0113.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0113 : ledger0113.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0113 : ledger0113.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0113 : ledger0113.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0113 : ledger0113.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0113 : ledger0113.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0113 : ledger0113.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0113 : ledger0113.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0113 : ledger0113.searchHeader ranks0113=true :=
  ledger0113.header_of_parts ranks0113 checkedSlots0113
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0113.rawTestPair ranks0113 u)) pairs0_0113 pairs1_0113 pairs2_0113 pairs3_0113 pairs4_0113 pairs5_0113 pairs6_0113 pairs7_0113)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0113.tailWindow) tail_0_0113 tail_1_0113 tail_2_0113 tail_3_0113 tail_4_0113 tail_5_0113 tail_6_0113 tail_7_0113 tail_8_0113 tail_9_0113 tail_10_0113 tail_11_0113 tail_12_0113 tail_13_0113 tail_14_0113 tail_15_0113)

private def state0113_0000 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(4,1,3),(6,1,4),(1,0,2)],[0,2,5,7],924278784⟩

private theorem verified0113_0000 : state0113_0000.Tested ledger0113 ranks0113 :=
  by decide +kernel

private def state0113_0001 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,3),(6,1,4)],[0,1,2,5,7],716611584⟩

private def saved0113_0001 : PriceSearch.Saved ledger0113 ranks0113 :=
  PriceSearch.Saved.insert state0113_0000 verified0113_0000 (
    PriceSearch.Saved.empty ledger0113 ranks0113)

private theorem verified0113_0001 : state0113_0001.Tested ledger0113 ranks0113 :=
  saved0113_0001.completes state0113_0001 (by decide +kernel)

private def state0113_0002 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(6,1,10)],[0,1,2,5,7],657260544⟩

private theorem verified0113_0002 : state0113_0002.Tested ledger0113 ranks0113 :=
  by decide +kernel

private def state0113_0003 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,3),(6,1,6)],[0,1,2,5,7],657383424⟩

private theorem verified0113_0003 : state0113_0003.Tested ledger0113 ranks0113 :=
  by decide +kernel

private def state0113_0004 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,3),(6,1,9)],[0,1,2,5,7],654802944⟩

private theorem verified0113_0004 : state0113_0004.Tested ledger0113 ranks0113 :=
  by decide +kernel

private def state0113_0005 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,1,3)],[0,1,2,5,6,7],488620032⟩

private def saved0113_0005 : PriceSearch.Saved ledger0113 ranks0113 :=
  PriceSearch.Saved.insert state0113_0001 verified0113_0001 (
    PriceSearch.Saved.insert state0113_0002 verified0113_0002 (
    PriceSearch.Saved.insert state0113_0003 verified0113_0003 (
    PriceSearch.Saved.insert state0113_0004 verified0113_0004 (
    PriceSearch.Saved.empty ledger0113 ranks0113))))

private theorem verified0113_0005 : state0113_0005.Tested ledger0113 ranks0113 :=
  saved0113_0005.completes state0113_0005 (by decide +kernel)

private def state0113_0006 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,1,10)],[0,1,2,5,6,7],439461888⟩

private theorem verified0113_0006 : state0113_0006.Tested ledger0113 ranks0113 :=
  by decide +kernel

private def state0113_0007 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,1,6)],[0,1,2,5,6,7],437987328⟩

private theorem verified0113_0007 : state0113_0007.Tested ledger0113 ranks0113 :=
  by decide +kernel

private def state0113_0008 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,1,9)],[0,1,2,5,6,7],436758528⟩

private theorem verified0113_0008 : state0113_0008.Tested ledger0113 ranks0113 :=
  by decide +kernel

private def state0113_0009 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,1,4)],[0,1,2,5,6,7],446312448⟩

private theorem verified0113_0009 : state0113_0009.Tested ledger0113 ranks0113 :=
  by decide +kernel

private def state0113_0010 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,1,2)],[0,1,2,5,6,7],443056128⟩

private theorem verified0113_0010 : state0113_0010.Tested ledger0113 ranks0113 :=
  by decide +kernel

private def state0113_0011 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,1,7)],[0,1,2,5,6,7],436267008⟩

private theorem verified0113_0011 : state0113_0011.Tested ledger0113 ranks0113 :=
  by decide +kernel

private def state0113_0012 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,1,0)],[0,1,2,5,6,7],420839424⟩

private theorem verified0113_0012 : state0113_0012.Tested ledger0113 ranks0113 :=
  by decide +kernel

private def state0113_0013 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],257605632⟩

private def saved0113_0013 : PriceSearch.Saved ledger0113 ranks0113 :=
  PriceSearch.Saved.insert state0113_0005 verified0113_0005 (
    PriceSearch.Saved.insert state0113_0006 verified0113_0006 (
    PriceSearch.Saved.insert state0113_0007 verified0113_0007 (
    PriceSearch.Saved.insert state0113_0008 verified0113_0008 (
    PriceSearch.Saved.insert state0113_0009 verified0113_0009 (
    PriceSearch.Saved.insert state0113_0010 verified0113_0010 (
    PriceSearch.Saved.insert state0113_0011 verified0113_0011 (
    PriceSearch.Saved.insert state0113_0012 verified0113_0012 (
    PriceSearch.Saved.empty ledger0113 ranks0113))))))))

private theorem verified0113_0013 : state0113_0013.Tested ledger0113 ranks0113 :=
  saved0113_0013.completes state0113_0013 (by decide +kernel)

private def state0113_0014 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,4)],[0,1,2,4,5,6,7],194961408⟩

private theorem verified0113_0014 : state0113_0014.Tested ledger0113 ranks0113 :=
  by decide +kernel

private def state0113_0015 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,3)],[0,1,2,4,5,6,7],194961408⟩

private theorem verified0113_0015 : state0113_0015.Tested ledger0113 ranks0113 :=
  by decide +kernel

private def state0113_0016 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],192258048⟩

private theorem verified0113_0016 : state0113_0016.Tested ledger0113 ranks0113 :=
  by decide +kernel

private def state0113_0017 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],189677568⟩

private theorem verified0113_0017 : state0113_0017.Tested ledger0113 ranks0113 :=
  by decide +kernel

private def state0113_0018 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,5)],[0,1,2,4,5,6,7],189063168⟩

private theorem verified0113_0018 : state0113_0018.Tested ledger0113 ranks0113 :=
  by decide +kernel

private def state0113_0019 : PriceSearch.SearchPosition := ledger0113.rootPosition

private def saved0113_0019 : PriceSearch.Saved ledger0113 ranks0113 :=
  PriceSearch.Saved.insert state0113_0013 verified0113_0013 (
    PriceSearch.Saved.insert state0113_0014 verified0113_0014 (
    PriceSearch.Saved.insert state0113_0015 verified0113_0015 (
    PriceSearch.Saved.insert state0113_0016 verified0113_0016 (
    PriceSearch.Saved.insert state0113_0017 verified0113_0017 (
    PriceSearch.Saved.insert state0113_0018 verified0113_0018 (
    PriceSearch.Saved.empty ledger0113 ranks0113))))))

private theorem verified0113_0019 : state0113_0019.Tested ledger0113 ranks0113 :=
  saved0113_0019.completes state0113_0019 (by decide +kernel)

theorem covered0113 : ledger0113.Certificate :=
  ledger0113.certificate_search ranks0113 checkedHeader0113 verified0113_0019

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0115 : ledger0115.sortedSlot ranks0115 0=true :=
  by decide +kernel

private theorem ordered_1_0115 : ledger0115.sortedSlot ranks0115 1=true :=
  by decide +kernel

private theorem ordered_2_0115 : ledger0115.sortedSlot ranks0115 2=true :=
  by decide +kernel

private theorem ordered_3_0115 : ledger0115.sortedSlot ranks0115 3=true :=
  by decide +kernel

private theorem ordered_4_0115 : ledger0115.sortedSlot ranks0115 4=true :=
  by decide +kernel

private theorem ordered_5_0115 : ledger0115.sortedSlot ranks0115 5=true :=
  by decide +kernel

private theorem ordered_6_0115 : ledger0115.sortedSlot ranks0115 6=true :=
  by decide +kernel

private theorem ordered_7_0115 : ledger0115.sortedSlot ranks0115 7=true :=
  by decide +kernel

private theorem names_0_0115 : ledger0115.coveredSlot ranks0115 0=true :=
  by decide +kernel

private theorem names_1_0115 : ledger0115.coveredSlot ranks0115 1=true :=
  by decide +kernel

private theorem names_2_0115 : ledger0115.coveredSlot ranks0115 2=true :=
  by decide +kernel

private theorem names_3_0115 : ledger0115.coveredSlot ranks0115 3=true :=
  by decide +kernel

private theorem names_4_0115 : ledger0115.coveredSlot ranks0115 4=true :=
  by decide +kernel

private theorem names_5_0115 : ledger0115.coveredSlot ranks0115 5=true :=
  by decide +kernel

private theorem names_6_0115 : ledger0115.coveredSlot ranks0115 6=true :=
  by decide +kernel

private theorem names_7_0115 : ledger0115.coveredSlot ranks0115 7=true :=
  by decide +kernel

private theorem checkedSlots0115 : ledger0115.slotChecks ranks0115=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0115.sortedSlot ranks0115 u && ledger0115.coveredSlot ranks0115 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0115,names_0_0115⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0115,names_1_0115⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0115,names_2_0115⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0115,names_3_0115⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0115,names_4_0115⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0115,names_5_0115⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0115,names_6_0115⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0115,names_7_0115⟩)

private theorem pair0_2_0115 : ledger0115.rawTestPair ranks0115 0 2=true :=
  by decide +kernel

private theorem pairs0_0115 : (List.finRange 8).all (ledger0115.rawTestPair ranks0115 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0115.rawTestPair ranks0115 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0115 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0115 : (List.finRange 8).all (ledger0115.rawTestPair ranks0115 1)=true :=
  by decide +kernel

private theorem pair2_3_0115 : ledger0115.rawTestPair ranks0115 2 3=true :=
  by decide +kernel

private theorem pair2_4_0115 : ledger0115.rawTestPair ranks0115 2 4=true :=
  by decide +kernel

private theorem pair2_5_0115 : ledger0115.rawTestPair ranks0115 2 5=true :=
  by decide +kernel

private theorem pair2_6_0115 : ledger0115.rawTestPair ranks0115 2 6=true :=
  by decide +kernel

private theorem pair2_7_0115 : ledger0115.rawTestPair ranks0115 2 7=true :=
  by decide +kernel

private theorem pairs2_0115 : (List.finRange 8).all (ledger0115.rawTestPair ranks0115 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0115.rawTestPair ranks0115 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0115 pair2_4_0115 pair2_5_0115 pair2_6_0115 pair2_7_0115

private theorem pairs3_0115 : (List.finRange 8).all (ledger0115.rawTestPair ranks0115 3)=true :=
  by decide +kernel

private theorem pairs4_0115 : (List.finRange 8).all (ledger0115.rawTestPair ranks0115 4)=true :=
  by decide +kernel

private theorem pairs5_0115 : (List.finRange 8).all (ledger0115.rawTestPair ranks0115 5)=true :=
  by decide +kernel

private theorem pairs6_0115 : (List.finRange 8).all (ledger0115.rawTestPair ranks0115 6)=true :=
  by decide +kernel

private theorem pairs7_0115 : (List.finRange 8).all (ledger0115.rawTestPair ranks0115 7)=true :=
  by decide +kernel

private theorem tail_0_0115 : ledger0115.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0115 : ledger0115.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0115 : ledger0115.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0115 : ledger0115.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0115 : ledger0115.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0115 : ledger0115.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0115 : ledger0115.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0115 : ledger0115.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0115 : ledger0115.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0115 : ledger0115.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0115 : ledger0115.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0115 : ledger0115.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0115 : ledger0115.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0115 : ledger0115.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0115 : ledger0115.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0115 : ledger0115.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0115 : ledger0115.searchHeader ranks0115=true :=
  ledger0115.header_of_parts ranks0115 checkedSlots0115
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0115.rawTestPair ranks0115 u)) pairs0_0115 pairs1_0115 pairs2_0115 pairs3_0115 pairs4_0115 pairs5_0115 pairs6_0115 pairs7_0115)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0115.tailWindow) tail_0_0115 tail_1_0115 tail_2_0115 tail_3_0115 tail_4_0115 tail_5_0115 tail_6_0115 tail_7_0115 tail_8_0115 tail_9_0115 tail_10_0115 tail_11_0115 tail_12_0115 tail_13_0115 tail_14_0115 tail_15_0115)

private def state0115_0000 : PriceSearch.SearchPosition := ⟨2,10,[(1,0,1),(3,0,2),(4,1,4),(5,0,3),(6,1,3),(7,0,4)],[0,2],1368244224⟩

private theorem verified0115_0000 : state0115_0000.Tested ledger0115 ranks0115 :=
  by decide +kernel

private def state0115_0001 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(4,1,4),(5,0,3)],[0,2,6,7],923578368⟩

private def saved0115_0001 : PriceSearch.Saved ledger0115 ranks0115 :=
  PriceSearch.Saved.insert state0115_0000 verified0115_0000 (
    PriceSearch.Saved.empty ledger0115 ranks0115)

private theorem verified0115_0001 : state0115_0001.Tested ledger0115 ranks0115 :=
  saved0115_0001.completes state0115_0001 (by decide +kernel)

private def state0115_0002 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(3,0,2),(4,1,4),(5,0,10)],[0,2,6,7],871686144⟩

private theorem verified0115_0002 : state0115_0002.Tested ledger0115 ranks0115 :=
  by decide +kernel

private def state0115_0003 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(4,1,4),(5,0,6)],[0,2,6,7],870703104⟩

private theorem verified0115_0003 : state0115_0003.Tested ledger0115 ranks0115 :=
  by decide +kernel

private def state0115_0004 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(4,1,4),(5,0,9)],[0,2,6,7],868368384⟩

private theorem verified0115_0004 : state0115_0004.Tested ledger0115 ranks0115 :=
  by decide +kernel

private def state0115_0005 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(3,0,2),(4,1,4)],[0,2,5,6,7],716709888⟩

private def saved0115_0005 : PriceSearch.Saved ledger0115 ranks0115 :=
  PriceSearch.Saved.insert state0115_0001 verified0115_0001 (
    PriceSearch.Saved.insert state0115_0002 verified0115_0002 (
    PriceSearch.Saved.insert state0115_0003 verified0115_0003 (
    PriceSearch.Saved.insert state0115_0004 verified0115_0004 (
    PriceSearch.Saved.empty ledger0115 ranks0115))))

private theorem verified0115_0005 : state0115_0005.Tested ledger0115 ranks0115 :=
  saved0115_0005.completes state0115_0005 (by decide +kernel)

private def state0115_0006 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(3,0,2),(4,1,2)],[0,2,5,6,7],652591104⟩

private theorem verified0115_0006 : state0115_0006.Tested ledger0115 ranks0115 :=
  by decide +kernel

private def state0115_0007 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(3,0,2),(4,1,9)],[0,2,5,6,7],655540224⟩

private theorem verified0115_0007 : state0115_0007.Tested ledger0115 ranks0115 :=
  by decide +kernel

private def state0115_0008 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(3,0,2),(4,1,7)],[0,2,5,6,7],651730944⟩

private theorem verified0115_0008 : state0115_0008.Tested ledger0115 ranks0115 :=
  by decide +kernel

private def state0115_0009 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(3,0,2),(4,1,10)],[0,2,5,6,7],657506304⟩

private theorem verified0115_0009 : state0115_0009.Tested ledger0115 ranks0115 :=
  by decide +kernel

private def state0115_0010 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(3,0,2),(4,1,5)],[0,2,5,6,7],647921664⟩

private theorem verified0115_0010 : state0115_0010.Tested ledger0115 ranks0115 :=
  by decide +kernel

private def state0115_0011 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(3,0,2),(4,1,6)],[0,2,5,6,7],658243584⟩

private theorem verified0115_0011 : state0115_0011.Tested ledger0115 ranks0115 :=
  by decide +kernel

private def state0115_0012 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,0,2)],[0,2,4,5,6,7],487022592⟩

private def saved0115_0012 : PriceSearch.Saved ledger0115 ranks0115 :=
  PriceSearch.Saved.insert state0115_0005 verified0115_0005 (
    PriceSearch.Saved.insert state0115_0006 verified0115_0006 (
    PriceSearch.Saved.insert state0115_0007 verified0115_0007 (
    PriceSearch.Saved.insert state0115_0008 verified0115_0008 (
    PriceSearch.Saved.insert state0115_0009 verified0115_0009 (
    PriceSearch.Saved.insert state0115_0010 verified0115_0010 (
    PriceSearch.Saved.insert state0115_0011 verified0115_0011 (
    PriceSearch.Saved.empty ledger0115 ranks0115)))))))

private theorem verified0115_0012 : state0115_0012.Tested ledger0115 ranks0115 :=
  saved0115_0012.completes state0115_0012 (by decide +kernel)

private def state0115_0013 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(3,0,10)],[0,2,4,5,6,7],436297728⟩

private theorem verified0115_0013 : state0115_0013.Tested ledger0115 ranks0115 :=
  by decide +kernel

private def state0115_0014 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,0,4)],[0,2,4,5,6,7],438632448⟩

private theorem verified0115_0014 : state0115_0014.Tested ledger0115 ranks0115 :=
  by decide +kernel

private def state0115_0015 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,0,1)],[0,2,4,5,6,7],437219328⟩

private theorem verified0115_0015 : state0115_0015.Tested ledger0115 ranks0115 :=
  by decide +kernel

private def state0115_0016 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,0,8)],[0,2,4,5,6,7],430768128⟩

private theorem verified0115_0016 : state0115_0016.Tested ledger0115 ranks0115 :=
  by decide +kernel

private def state0115_0017 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,0,7)],[0,2,4,5,6,7],430768128⟩

private theorem verified0115_0017 : state0115_0017.Tested ledger0115 ranks0115 :=
  by decide +kernel

private def state0115_0018 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,0,9)],[0,2,4,5,6,7],431136768⟩

private theorem verified0115_0018 : state0115_0018.Tested ledger0115 ranks0115 :=
  by decide +kernel

private def state0115_0019 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,0,5)],[0,2,4,5,6,7],427548672⟩

private theorem verified0115_0019 : state0115_0019.Tested ledger0115 ranks0115 :=
  by decide +kernel

private def state0115_0020 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,1)],[0,2,3,4,5,6,7],261906432⟩

private def saved0115_0020 : PriceSearch.Saved ledger0115 ranks0115 :=
  PriceSearch.Saved.insert state0115_0012 verified0115_0012 (
    PriceSearch.Saved.insert state0115_0013 verified0115_0013 (
    PriceSearch.Saved.insert state0115_0014 verified0115_0014 (
    PriceSearch.Saved.insert state0115_0015 verified0115_0015 (
    PriceSearch.Saved.insert state0115_0016 verified0115_0016 (
    PriceSearch.Saved.insert state0115_0017 verified0115_0017 (
    PriceSearch.Saved.insert state0115_0018 verified0115_0018 (
    PriceSearch.Saved.insert state0115_0019 verified0115_0019 (
    PriceSearch.Saved.empty ledger0115 ranks0115))))))))

private theorem verified0115_0020 : state0115_0020.Tested ledger0115 ranks0115 :=
  saved0115_0020.completes state0115_0020 (by decide +kernel)

private def state0115_0021 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,3)],[0,2,3,4,5,6,7],202924032⟩

private theorem verified0115_0021 : state0115_0021.Tested ledger0115 ranks0115 :=
  by decide +kernel

private def state0115_0022 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,4)],[0,2,3,4,5,6,7],202924032⟩

private theorem verified0115_0022 : state0115_0022.Tested ledger0115 ranks0115 :=
  by decide +kernel

private def state0115_0023 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,9)],[0,2,3,4,5,6,7],202186752⟩

private theorem verified0115_0023 : state0115_0023.Tested ledger0115 ranks0115 :=
  by decide +kernel

private def state0115_0024 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,6)],[0,2,3,4,5,6,7],202186752⟩

private theorem verified0115_0024 : state0115_0024.Tested ledger0115 ranks0115 :=
  by decide +kernel

private def state0115_0025 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,10)],[0,2,3,4,5,6,7],197578752⟩

private theorem verified0115_0025 : state0115_0025.Tested ledger0115 ranks0115 :=
  by decide +kernel

private def state0115_0026 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,5)],[0,2,3,4,5,6,7],180191232⟩

private theorem verified0115_0026 : state0115_0026.Tested ledger0115 ranks0115 :=
  by decide +kernel

private def state0115_0027 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,8)],[0,2,3,4,5,6,7],192602112⟩

private theorem verified0115_0027 : state0115_0027.Tested ledger0115 ranks0115 :=
  by decide +kernel

private def state0115_0028 : PriceSearch.SearchPosition := ledger0115.rootPosition

private def saved0115_0028 : PriceSearch.Saved ledger0115 ranks0115 :=
  PriceSearch.Saved.insert state0115_0020 verified0115_0020 (
    PriceSearch.Saved.insert state0115_0021 verified0115_0021 (
    PriceSearch.Saved.insert state0115_0022 verified0115_0022 (
    PriceSearch.Saved.insert state0115_0023 verified0115_0023 (
    PriceSearch.Saved.insert state0115_0024 verified0115_0024 (
    PriceSearch.Saved.insert state0115_0025 verified0115_0025 (
    PriceSearch.Saved.insert state0115_0026 verified0115_0026 (
    PriceSearch.Saved.insert state0115_0027 verified0115_0027 (
    PriceSearch.Saved.empty ledger0115 ranks0115))))))))

private theorem verified0115_0028 : state0115_0028.Tested ledger0115 ranks0115 :=
  saved0115_0028.completes state0115_0028 (by decide +kernel)

theorem covered0115 : ledger0115.Certificate :=
  ledger0115.certificate_search ranks0115 checkedHeader0115 verified0115_0028

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0118 : ledger0118.sortedSlot ranks0118 0=true :=
  by decide +kernel

private theorem ordered_1_0118 : ledger0118.sortedSlot ranks0118 1=true :=
  by decide +kernel

private theorem ordered_2_0118 : ledger0118.sortedSlot ranks0118 2=true :=
  by decide +kernel

private theorem ordered_3_0118 : ledger0118.sortedSlot ranks0118 3=true :=
  by decide +kernel

private theorem ordered_4_0118 : ledger0118.sortedSlot ranks0118 4=true :=
  by decide +kernel

private theorem ordered_5_0118 : ledger0118.sortedSlot ranks0118 5=true :=
  by decide +kernel

private theorem ordered_6_0118 : ledger0118.sortedSlot ranks0118 6=true :=
  by decide +kernel

private theorem ordered_7_0118 : ledger0118.sortedSlot ranks0118 7=true :=
  by decide +kernel

private theorem names_0_0118 : ledger0118.coveredSlot ranks0118 0=true :=
  by decide +kernel

private theorem names_1_0118 : ledger0118.coveredSlot ranks0118 1=true :=
  by decide +kernel

private theorem names_2_0118 : ledger0118.coveredSlot ranks0118 2=true :=
  by decide +kernel

private theorem names_3_0118 : ledger0118.coveredSlot ranks0118 3=true :=
  by decide +kernel

private theorem names_4_0118 : ledger0118.coveredSlot ranks0118 4=true :=
  by decide +kernel

private theorem names_5_0118 : ledger0118.coveredSlot ranks0118 5=true :=
  by decide +kernel

private theorem names_6_0118 : ledger0118.coveredSlot ranks0118 6=true :=
  by decide +kernel

private theorem names_7_0118 : ledger0118.coveredSlot ranks0118 7=true :=
  by decide +kernel

private theorem checkedSlots0118 : ledger0118.slotChecks ranks0118=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0118.sortedSlot ranks0118 u && ledger0118.coveredSlot ranks0118 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0118,names_0_0118⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0118,names_1_0118⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0118,names_2_0118⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0118,names_3_0118⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0118,names_4_0118⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0118,names_5_0118⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0118,names_6_0118⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0118,names_7_0118⟩)

private theorem pair0_1_0118 : ledger0118.rawTestPair ranks0118 0 1=true :=
  by decide +kernel

private theorem pair0_2_0118 : ledger0118.rawTestPair ranks0118 0 2=true :=
  by decide +kernel

private theorem pair0_3_0118 : ledger0118.rawTestPair ranks0118 0 3=true :=
  by decide +kernel

private theorem pair0_4_0118 : ledger0118.rawTestPair ranks0118 0 4=true :=
  by decide +kernel

private theorem pair0_5_0118 : ledger0118.rawTestPair ranks0118 0 5=true :=
  by decide +kernel

private theorem pair0_6_0118 : ledger0118.rawTestPair ranks0118 0 6=true :=
  by decide +kernel

private theorem pair0_7_0118 : ledger0118.rawTestPair ranks0118 0 7=true :=
  by decide +kernel

private theorem pairs0_0118 : (List.finRange 8).all (ledger0118.rawTestPair ranks0118 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0118.rawTestPair ranks0118 0)
    (by decide +kernel) pair0_1_0118 pair0_2_0118 pair0_3_0118 pair0_4_0118 pair0_5_0118 pair0_6_0118 pair0_7_0118

private theorem pairs1_0118 : (List.finRange 8).all (ledger0118.rawTestPair ranks0118 1)=true :=
  by decide +kernel

private theorem pairs2_0118 : (List.finRange 8).all (ledger0118.rawTestPair ranks0118 2)=true :=
  by decide +kernel

private theorem pairs3_0118 : (List.finRange 8).all (ledger0118.rawTestPair ranks0118 3)=true :=
  by decide +kernel

private theorem pairs4_0118 : (List.finRange 8).all (ledger0118.rawTestPair ranks0118 4)=true :=
  by decide +kernel

private theorem pairs5_0118 : (List.finRange 8).all (ledger0118.rawTestPair ranks0118 5)=true :=
  by decide +kernel

private theorem pairs6_0118 : (List.finRange 8).all (ledger0118.rawTestPair ranks0118 6)=true :=
  by decide +kernel

private theorem pairs7_0118 : (List.finRange 8).all (ledger0118.rawTestPair ranks0118 7)=true :=
  by decide +kernel

private theorem tail_0_0118 : ledger0118.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0118 : ledger0118.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0118 : ledger0118.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0118 : ledger0118.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0118 : ledger0118.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0118 : ledger0118.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0118 : ledger0118.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0118 : ledger0118.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0118 : ledger0118.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0118 : ledger0118.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0118 : ledger0118.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0118 : ledger0118.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0118 : ledger0118.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0118 : ledger0118.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0118 : ledger0118.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0118 : ledger0118.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0118 : ledger0118.searchHeader ranks0118=true :=
  ledger0118.header_of_parts ranks0118 checkedSlots0118
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0118.rawTestPair ranks0118 u)) pairs0_0118 pairs1_0118 pairs2_0118 pairs3_0118 pairs4_0118 pairs5_0118 pairs6_0118 pairs7_0118)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0118.tailWindow) tail_0_0118 tail_1_0118 tail_2_0118 tail_3_0118 tail_4_0118 tail_5_0118 tail_6_0118 tail_7_0118 tail_8_0118 tail_9_0118 tail_10_0118 tail_11_0118 tail_12_0118 tail_13_0118 tail_14_0118 tail_15_0118)

private def state0118_0000 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,3),(4,1,3)],[0,6],1366523904⟩

private theorem verified0118_0000 : state0118_0000.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0001 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,3)],[0,4,6],1148657664⟩

private def saved0118_0001 : PriceSearch.Saved ledger0118 ranks0118 :=
  PriceSearch.Saved.insert state0118_0000 verified0118_0000 (
    PriceSearch.Saved.empty ledger0118 ranks0118)

private theorem verified0118_0001 : state0118_0001.Tested ledger0118 ranks0118 :=
  saved0118_0001.completes state0118_0001 (by decide +kernel)

private def state0118_0002 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,10)],[0,4,6],1098153984⟩

private theorem verified0118_0002 : state0118_0002.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0003 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,2)],[0,4,6],1092132864⟩

private theorem verified0118_0003 : state0118_0003.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0004 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,8)],[0,4,6],1096433664⟩

private theorem verified0118_0004 : state0118_0004.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0005 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,2)],[0,4,6,7],947503104⟩

private def saved0118_0005 : PriceSearch.Saved ledger0118 ranks0118 :=
  PriceSearch.Saved.insert state0118_0001 verified0118_0001 (
    PriceSearch.Saved.insert state0118_0002 verified0118_0002 (
    PriceSearch.Saved.insert state0118_0003 verified0118_0003 (
    PriceSearch.Saved.insert state0118_0004 verified0118_0004 (
    PriceSearch.Saved.empty ledger0118 ranks0118))))

private theorem verified0118_0005 : state0118_0005.Tested ledger0118 ranks0118 :=
  saved0118_0005.completes state0118_0005 (by decide +kernel)

private def state0118_0006 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(2,1,2),(5,0,4),(1,0,10)],[0,4,6,7],872054784⟩

private theorem verified0118_0006 : state0118_0006.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0007 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,5)],[0,4,6,7],867385344⟩

private theorem verified0118_0007 : state0118_0007.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0008 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,0,4)],[0,1,4,6,7],717815808⟩

private def saved0118_0008 : PriceSearch.Saved ledger0118 ranks0118 :=
  PriceSearch.Saved.insert state0118_0005 verified0118_0005 (
    PriceSearch.Saved.insert state0118_0006 verified0118_0006 (
    PriceSearch.Saved.insert state0118_0007 verified0118_0007 (
    PriceSearch.Saved.empty ledger0118 ranks0118)))

private theorem verified0118_0008 : state0118_0008.Tested ledger0118 ranks0118 :=
  saved0118_0008.completes state0118_0008 (by decide +kernel)

private def state0118_0009 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(2,1,2),(5,0,10)],[0,1,4,6,7],659171328⟩

private theorem verified0118_0009 : state0118_0009.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0010 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,0,2)],[0,1,4,6,7],656252928⟩

private theorem verified0118_0010 : state0118_0010.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0011 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,0,1)],[0,1,4,6,7],652345344⟩

private theorem verified0118_0011 : state0118_0011.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0012 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,0,8)],[0,1,4,6,7],654624768⟩

private theorem verified0118_0012 : state0118_0012.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0013 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,0,7)],[0,1,4,6,7],655853568⟩

private theorem verified0118_0013 : state0118_0013.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0014 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,0,5)],[0,1,4,6,7],652959744⟩

private theorem verified0118_0014 : state0118_0014.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0015 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,0,9)],[0,1,4,6,7],651368448⟩

private theorem verified0118_0015 : state0118_0015.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0016 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,2)],[0,1,4,5,6,7],492306432⟩

private def saved0118_0016 : PriceSearch.Saved ledger0118 ranks0118 :=
  PriceSearch.Saved.insert state0118_0008 verified0118_0008 (
    PriceSearch.Saved.insert state0118_0009 verified0118_0009 (
    PriceSearch.Saved.insert state0118_0010 verified0118_0010 (
    PriceSearch.Saved.insert state0118_0011 verified0118_0011 (
    PriceSearch.Saved.insert state0118_0012 verified0118_0012 (
    PriceSearch.Saved.insert state0118_0013 verified0118_0013 (
    PriceSearch.Saved.insert state0118_0014 verified0118_0014 (
    PriceSearch.Saved.insert state0118_0015 verified0118_0015 (
    PriceSearch.Saved.empty ledger0118 ranks0118))))))))

private theorem verified0118_0016 : state0118_0016.Tested ledger0118 ranks0118 :=
  saved0118_0016.completes state0118_0016 (by decide +kernel)

private def state0118_0017 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(2,1,10)],[0,1,4,5,6,7],437772288⟩

private theorem verified0118_0017 : state0118_0017.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0018 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,4)],[0,1,4,5,6,7],442195968⟩

private theorem verified0118_0018 : state0118_0018.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0019 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,3)],[0,1,4,5,6,7],442195968⟩

private theorem verified0118_0019 : state0118_0019.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0020 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,5)],[0,1,4,5,6,7],433348608⟩

private theorem verified0118_0020 : state0118_0020.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0021 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,6)],[0,1,4,5,6,7],433348608⟩

private theorem verified0118_0021 : state0118_0021.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0022 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,7)],[0,1,4,5,6,7],430006272⟩

private theorem verified0118_0022 : state0118_0022.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0023 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,9)],[0,1,4,5,6,7],431505408⟩

private theorem verified0118_0023 : state0118_0023.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0024 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,8)],[0,1,4,5,6,7],428163072⟩

private theorem verified0118_0024 : state0118_0024.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0025 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],263626752⟩

private def saved0118_0025 : PriceSearch.Saved ledger0118 ranks0118 :=
  PriceSearch.Saved.insert state0118_0016 verified0118_0016 (
    PriceSearch.Saved.insert state0118_0017 verified0118_0017 (
    PriceSearch.Saved.insert state0118_0018 verified0118_0018 (
    PriceSearch.Saved.insert state0118_0019 verified0118_0019 (
    PriceSearch.Saved.insert state0118_0020 verified0118_0020 (
    PriceSearch.Saved.insert state0118_0021 verified0118_0021 (
    PriceSearch.Saved.insert state0118_0022 verified0118_0022 (
    PriceSearch.Saved.insert state0118_0023 verified0118_0023 (
    PriceSearch.Saved.insert state0118_0024 verified0118_0024 (
    PriceSearch.Saved.empty ledger0118 ranks0118)))))))))

private theorem verified0118_0025 : state0118_0025.Tested ledger0118 ranks0118 :=
  saved0118_0025.completes state0118_0025 (by decide +kernel)

private def state0118_0026 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,3)],[0,1,2,4,5,6,7],203661312⟩

private theorem verified0118_0026 : state0118_0026.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0027 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,4)],[0,1,2,4,5,6,7],203661312⟩

private theorem verified0118_0027 : state0118_0027.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0028 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],196042752⟩

private theorem verified0118_0028 : state0118_0028.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0029 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],194875392⟩

private theorem verified0118_0029 : state0118_0029.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0030 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,8)],[0,1,2,4,5,6,7],197025792⟩

private theorem verified0118_0030 : state0118_0030.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0031 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,5)],[0,1,2,4,5,6,7],191127552⟩

private theorem verified0118_0031 : state0118_0031.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0032 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,6)],[0,1,2,4,5,6,7],191127552⟩

private theorem verified0118_0032 : state0118_0032.Tested ledger0118 ranks0118 :=
  by decide +kernel

private def state0118_0033 : PriceSearch.SearchPosition := ledger0118.rootPosition

private def saved0118_0033 : PriceSearch.Saved ledger0118 ranks0118 :=
  PriceSearch.Saved.insert state0118_0025 verified0118_0025 (
    PriceSearch.Saved.insert state0118_0026 verified0118_0026 (
    PriceSearch.Saved.insert state0118_0027 verified0118_0027 (
    PriceSearch.Saved.insert state0118_0028 verified0118_0028 (
    PriceSearch.Saved.insert state0118_0029 verified0118_0029 (
    PriceSearch.Saved.insert state0118_0030 verified0118_0030 (
    PriceSearch.Saved.insert state0118_0031 verified0118_0031 (
    PriceSearch.Saved.insert state0118_0032 verified0118_0032 (
    PriceSearch.Saved.empty ledger0118 ranks0118))))))))

private theorem verified0118_0033 : state0118_0033.Tested ledger0118 ranks0118 :=
  saved0118_0033.completes state0118_0033 (by decide +kernel)

theorem covered0118 : ledger0118.Certificate :=
  ledger0118.certificate_search ranks0118 checkedHeader0118 verified0118_0033

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0111 : ledger0111.sortedSlot ranks0111 0=true :=
  by decide +kernel

private theorem ordered_1_0111 : ledger0111.sortedSlot ranks0111 1=true :=
  by decide +kernel

private theorem ordered_2_0111 : ledger0111.sortedSlot ranks0111 2=true :=
  by decide +kernel

private theorem ordered_3_0111 : ledger0111.sortedSlot ranks0111 3=true :=
  by decide +kernel

private theorem ordered_4_0111 : ledger0111.sortedSlot ranks0111 4=true :=
  by decide +kernel

private theorem ordered_5_0111 : ledger0111.sortedSlot ranks0111 5=true :=
  by decide +kernel

private theorem ordered_6_0111 : ledger0111.sortedSlot ranks0111 6=true :=
  by decide +kernel

private theorem ordered_7_0111 : ledger0111.sortedSlot ranks0111 7=true :=
  by decide +kernel

private theorem names_0_0111 : ledger0111.coveredSlot ranks0111 0=true :=
  by decide +kernel

private theorem names_1_0111 : ledger0111.coveredSlot ranks0111 1=true :=
  by decide +kernel

private theorem names_2_0111 : ledger0111.coveredSlot ranks0111 2=true :=
  by decide +kernel

private theorem names_3_0111 : ledger0111.coveredSlot ranks0111 3=true :=
  by decide +kernel

private theorem names_4_0111 : ledger0111.coveredSlot ranks0111 4=true :=
  by decide +kernel

private theorem names_5_0111 : ledger0111.coveredSlot ranks0111 5=true :=
  by decide +kernel

private theorem names_6_0111 : ledger0111.coveredSlot ranks0111 6=true :=
  by decide +kernel

private theorem names_7_0111 : ledger0111.coveredSlot ranks0111 7=true :=
  by decide +kernel

private theorem checkedSlots0111 : ledger0111.slotChecks ranks0111=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0111.sortedSlot ranks0111 u && ledger0111.coveredSlot ranks0111 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0111,names_0_0111⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0111,names_1_0111⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0111,names_2_0111⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0111,names_3_0111⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0111,names_4_0111⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0111,names_5_0111⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0111,names_6_0111⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0111,names_7_0111⟩)

theorem covered0111 : ledger0111.Certificate :=
  ledger0111.certificate_fixed ranks0111 checkedSlots0111 (by decide +kernel)

private theorem ordered_0_0108 : ledger0108.sortedSlot ranks0108 0=true :=
  by decide +kernel

private theorem ordered_1_0108 : ledger0108.sortedSlot ranks0108 1=true :=
  by decide +kernel

private theorem ordered_2_0108 : ledger0108.sortedSlot ranks0108 2=true :=
  by decide +kernel

private theorem ordered_3_0108 : ledger0108.sortedSlot ranks0108 3=true :=
  by decide +kernel

private theorem ordered_4_0108 : ledger0108.sortedSlot ranks0108 4=true :=
  by decide +kernel

private theorem ordered_5_0108 : ledger0108.sortedSlot ranks0108 5=true :=
  by decide +kernel

private theorem ordered_6_0108 : ledger0108.sortedSlot ranks0108 6=true :=
  by decide +kernel

private theorem ordered_7_0108 : ledger0108.sortedSlot ranks0108 7=true :=
  by decide +kernel

private theorem names_0_0108 : ledger0108.coveredSlot ranks0108 0=true :=
  by decide +kernel

private theorem names_1_0108 : ledger0108.coveredSlot ranks0108 1=true :=
  by decide +kernel

private theorem names_2_0108 : ledger0108.coveredSlot ranks0108 2=true :=
  by decide +kernel

private theorem names_3_0108 : ledger0108.coveredSlot ranks0108 3=true :=
  by decide +kernel

private theorem names_4_0108 : ledger0108.coveredSlot ranks0108 4=true :=
  by decide +kernel

private theorem names_5_0108 : ledger0108.coveredSlot ranks0108 5=true :=
  by decide +kernel

private theorem names_6_0108 : ledger0108.coveredSlot ranks0108 6=true :=
  by decide +kernel

private theorem names_7_0108 : ledger0108.coveredSlot ranks0108 7=true :=
  by decide +kernel

private theorem checkedSlots0108 : ledger0108.slotChecks ranks0108=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0108.sortedSlot ranks0108 u && ledger0108.coveredSlot ranks0108 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0108,names_0_0108⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0108,names_1_0108⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0108,names_2_0108⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0108,names_3_0108⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0108,names_4_0108⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0108,names_5_0108⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0108,names_6_0108⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0108,names_7_0108⟩)

theorem covered0108 : ledger0108.Certificate :=
  ledger0108.certificate_fixed ranks0108 checkedSlots0108 (by decide +kernel)

private theorem ordered_0_0121 : ledger0121.sortedSlot ranks0121 0=true :=
  by decide +kernel

private theorem ordered_1_0121 : ledger0121.sortedSlot ranks0121 1=true :=
  by decide +kernel

private theorem ordered_2_0121 : ledger0121.sortedSlot ranks0121 2=true :=
  by decide +kernel

private theorem ordered_3_0121 : ledger0121.sortedSlot ranks0121 3=true :=
  by decide +kernel

private theorem ordered_4_0121 : ledger0121.sortedSlot ranks0121 4=true :=
  by decide +kernel

private theorem ordered_5_0121 : ledger0121.sortedSlot ranks0121 5=true :=
  by decide +kernel

private theorem ordered_6_0121 : ledger0121.sortedSlot ranks0121 6=true :=
  by decide +kernel

private theorem ordered_7_0121 : ledger0121.sortedSlot ranks0121 7=true :=
  by decide +kernel

private theorem names_0_0121 : ledger0121.coveredSlot ranks0121 0=true :=
  by decide +kernel

private theorem names_1_0121 : ledger0121.coveredSlot ranks0121 1=true :=
  by decide +kernel

private theorem names_2_0121 : ledger0121.coveredSlot ranks0121 2=true :=
  by decide +kernel

private theorem names_3_0121 : ledger0121.coveredSlot ranks0121 3=true :=
  by decide +kernel

private theorem names_4_0121 : ledger0121.coveredSlot ranks0121 4=true :=
  by decide +kernel

private theorem names_5_0121 : ledger0121.coveredSlot ranks0121 5=true :=
  by decide +kernel

private theorem names_6_0121 : ledger0121.coveredSlot ranks0121 6=true :=
  by decide +kernel

private theorem names_7_0121 : ledger0121.coveredSlot ranks0121 7=true :=
  by decide +kernel

private theorem checkedSlots0121 : ledger0121.slotChecks ranks0121=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0121.sortedSlot ranks0121 u && ledger0121.coveredSlot ranks0121 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0121,names_0_0121⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0121,names_1_0121⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0121,names_2_0121⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0121,names_3_0121⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0121,names_4_0121⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0121,names_5_0121⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0121,names_6_0121⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0121,names_7_0121⟩)

theorem covered0121 : ledger0121.Certificate :=
  ledger0121.certificate_fixed ranks0121 checkedSlots0121 (by decide +kernel)

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0136 : ledger0136.sortedSlot ranks0136 0=true :=
  by decide +kernel

private theorem ordered_1_0136 : ledger0136.sortedSlot ranks0136 1=true :=
  by decide +kernel

private theorem ordered_2_0136 : ledger0136.sortedSlot ranks0136 2=true :=
  by decide +kernel

private theorem ordered_3_0136 : ledger0136.sortedSlot ranks0136 3=true :=
  by decide +kernel

private theorem ordered_4_0136 : ledger0136.sortedSlot ranks0136 4=true :=
  by decide +kernel

private theorem ordered_5_0136 : ledger0136.sortedSlot ranks0136 5=true :=
  by decide +kernel

private theorem ordered_6_0136 : ledger0136.sortedSlot ranks0136 6=true :=
  by decide +kernel

private theorem ordered_7_0136 : ledger0136.sortedSlot ranks0136 7=true :=
  by decide +kernel

private theorem names_0_0136 : ledger0136.coveredSlot ranks0136 0=true :=
  by decide +kernel

private theorem names_1_0136 : ledger0136.coveredSlot ranks0136 1=true :=
  by decide +kernel

private theorem names_2_0136 : ledger0136.coveredSlot ranks0136 2=true :=
  by decide +kernel

private theorem names_3_0136 : ledger0136.coveredSlot ranks0136 3=true :=
  by decide +kernel

private theorem names_4_0136 : ledger0136.coveredSlot ranks0136 4=true :=
  by decide +kernel

private theorem names_5_0136 : ledger0136.coveredSlot ranks0136 5=true :=
  by decide +kernel

private theorem names_6_0136 : ledger0136.coveredSlot ranks0136 6=true :=
  by decide +kernel

private theorem names_7_0136 : ledger0136.coveredSlot ranks0136 7=true :=
  by decide +kernel

private theorem checkedSlots0136 : ledger0136.slotChecks ranks0136=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0136.sortedSlot ranks0136 u && ledger0136.coveredSlot ranks0136 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0136,names_0_0136⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0136,names_1_0136⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0136,names_2_0136⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0136,names_3_0136⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0136,names_4_0136⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0136,names_5_0136⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0136,names_6_0136⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0136,names_7_0136⟩)

theorem covered0136 : ledger0136.Certificate :=
  ledger0136.certificate_fixed ranks0136 checkedSlots0136 (by decide +kernel)

private theorem ordered_0_0146 : ledger0146.sortedSlot ranks0146 0=true :=
  by decide +kernel

private theorem ordered_1_0146 : ledger0146.sortedSlot ranks0146 1=true :=
  by decide +kernel

private theorem ordered_2_0146 : ledger0146.sortedSlot ranks0146 2=true :=
  by decide +kernel

private theorem ordered_3_0146 : ledger0146.sortedSlot ranks0146 3=true :=
  by decide +kernel

private theorem ordered_4_0146 : ledger0146.sortedSlot ranks0146 4=true :=
  by decide +kernel

private theorem ordered_5_0146 : ledger0146.sortedSlot ranks0146 5=true :=
  by decide +kernel

private theorem ordered_6_0146 : ledger0146.sortedSlot ranks0146 6=true :=
  by decide +kernel

private theorem ordered_7_0146 : ledger0146.sortedSlot ranks0146 7=true :=
  by decide +kernel

private theorem names_0_0146 : ledger0146.coveredSlot ranks0146 0=true :=
  by decide +kernel

private theorem names_1_0146 : ledger0146.coveredSlot ranks0146 1=true :=
  by decide +kernel

private theorem names_2_0146 : ledger0146.coveredSlot ranks0146 2=true :=
  by decide +kernel

private theorem names_3_0146 : ledger0146.coveredSlot ranks0146 3=true :=
  by decide +kernel

private theorem names_4_0146 : ledger0146.coveredSlot ranks0146 4=true :=
  by decide +kernel

private theorem names_5_0146 : ledger0146.coveredSlot ranks0146 5=true :=
  by decide +kernel

private theorem names_6_0146 : ledger0146.coveredSlot ranks0146 6=true :=
  by decide +kernel

private theorem names_7_0146 : ledger0146.coveredSlot ranks0146 7=true :=
  by decide +kernel

private theorem checkedSlots0146 : ledger0146.slotChecks ranks0146=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0146.sortedSlot ranks0146 u && ledger0146.coveredSlot ranks0146 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0146,names_0_0146⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0146,names_1_0146⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0146,names_2_0146⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0146,names_3_0146⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0146,names_4_0146⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0146,names_5_0146⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0146,names_6_0146⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0146,names_7_0146⟩)

theorem covered0146 : ledger0146.Certificate :=
  ledger0146.certificate_fixed ranks0146 checkedSlots0146 (by decide +kernel)

private theorem ordered_0_0143 : ledger0143.sortedSlot ranks0143 0=true :=
  by decide +kernel

private theorem ordered_1_0143 : ledger0143.sortedSlot ranks0143 1=true :=
  by decide +kernel

private theorem ordered_2_0143 : ledger0143.sortedSlot ranks0143 2=true :=
  by decide +kernel

private theorem ordered_3_0143 : ledger0143.sortedSlot ranks0143 3=true :=
  by decide +kernel

private theorem ordered_4_0143 : ledger0143.sortedSlot ranks0143 4=true :=
  by decide +kernel

private theorem ordered_5_0143 : ledger0143.sortedSlot ranks0143 5=true :=
  by decide +kernel

private theorem ordered_6_0143 : ledger0143.sortedSlot ranks0143 6=true :=
  by decide +kernel

private theorem ordered_7_0143 : ledger0143.sortedSlot ranks0143 7=true :=
  by decide +kernel

private theorem names_0_0143 : ledger0143.coveredSlot ranks0143 0=true :=
  by decide +kernel

private theorem names_1_0143 : ledger0143.coveredSlot ranks0143 1=true :=
  by decide +kernel

private theorem names_2_0143 : ledger0143.coveredSlot ranks0143 2=true :=
  by decide +kernel

private theorem names_3_0143 : ledger0143.coveredSlot ranks0143 3=true :=
  by decide +kernel

private theorem names_4_0143 : ledger0143.coveredSlot ranks0143 4=true :=
  by decide +kernel

private theorem names_5_0143 : ledger0143.coveredSlot ranks0143 5=true :=
  by decide +kernel

private theorem names_6_0143 : ledger0143.coveredSlot ranks0143 6=true :=
  by decide +kernel

private theorem names_7_0143 : ledger0143.coveredSlot ranks0143 7=true :=
  by decide +kernel

private theorem checkedSlots0143 : ledger0143.slotChecks ranks0143=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0143.sortedSlot ranks0143 u && ledger0143.coveredSlot ranks0143 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0143,names_0_0143⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0143,names_1_0143⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0143,names_2_0143⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0143,names_3_0143⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0143,names_4_0143⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0143,names_5_0143⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0143,names_6_0143⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0143,names_7_0143⟩)

theorem covered0143 : ledger0143.Certificate :=
  ledger0143.certificate_fixed ranks0143 checkedSlots0143 (by decide +kernel)

private theorem ordered_0_0140 : ledger0140.sortedSlot ranks0140 0=true :=
  by decide +kernel

private theorem ordered_1_0140 : ledger0140.sortedSlot ranks0140 1=true :=
  by decide +kernel

private theorem ordered_2_0140 : ledger0140.sortedSlot ranks0140 2=true :=
  by decide +kernel

private theorem ordered_3_0140 : ledger0140.sortedSlot ranks0140 3=true :=
  by decide +kernel

private theorem ordered_4_0140 : ledger0140.sortedSlot ranks0140 4=true :=
  by decide +kernel

private theorem ordered_5_0140 : ledger0140.sortedSlot ranks0140 5=true :=
  by decide +kernel

private theorem ordered_6_0140 : ledger0140.sortedSlot ranks0140 6=true :=
  by decide +kernel

private theorem ordered_7_0140 : ledger0140.sortedSlot ranks0140 7=true :=
  by decide +kernel

private theorem names_0_0140 : ledger0140.coveredSlot ranks0140 0=true :=
  by decide +kernel

private theorem names_1_0140 : ledger0140.coveredSlot ranks0140 1=true :=
  by decide +kernel

private theorem names_2_0140 : ledger0140.coveredSlot ranks0140 2=true :=
  by decide +kernel

private theorem names_3_0140 : ledger0140.coveredSlot ranks0140 3=true :=
  by decide +kernel

private theorem names_4_0140 : ledger0140.coveredSlot ranks0140 4=true :=
  by decide +kernel

private theorem names_5_0140 : ledger0140.coveredSlot ranks0140 5=true :=
  by decide +kernel

private theorem names_6_0140 : ledger0140.coveredSlot ranks0140 6=true :=
  by decide +kernel

private theorem names_7_0140 : ledger0140.coveredSlot ranks0140 7=true :=
  by decide +kernel

private theorem checkedSlots0140 : ledger0140.slotChecks ranks0140=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0140.sortedSlot ranks0140 u && ledger0140.coveredSlot ranks0140 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0140,names_0_0140⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0140,names_1_0140⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0140,names_2_0140⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0140,names_3_0140⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0140,names_4_0140⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0140,names_5_0140⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0140,names_6_0140⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0140,names_7_0140⟩)

theorem covered0140 : ledger0140.Certificate :=
  ledger0140.certificate_fixed ranks0140 checkedSlots0140 (by decide +kernel)

end Levine.BookPair.PriceChecks
