import Levine.BookPairPriceData.Part047
import Levine.BookPairPriceRankData.Part047
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1271 : ledger1271.sortedSlot ranks1271 0=true :=
  by decide +kernel

private theorem ordered_1_1271 : ledger1271.sortedSlot ranks1271 1=true :=
  by decide +kernel

private theorem ordered_2_1271 : ledger1271.sortedSlot ranks1271 2=true :=
  by decide +kernel

private theorem ordered_3_1271 : ledger1271.sortedSlot ranks1271 3=true :=
  by decide +kernel

private theorem ordered_4_1271 : ledger1271.sortedSlot ranks1271 4=true :=
  by decide +kernel

private theorem ordered_5_1271 : ledger1271.sortedSlot ranks1271 5=true :=
  by decide +kernel

private theorem ordered_6_1271 : ledger1271.sortedSlot ranks1271 6=true :=
  by decide +kernel

private theorem ordered_7_1271 : ledger1271.sortedSlot ranks1271 7=true :=
  by decide +kernel

private theorem names_0_1271 : ledger1271.coveredSlot ranks1271 0=true :=
  by decide +kernel

private theorem names_1_1271 : ledger1271.coveredSlot ranks1271 1=true :=
  by decide +kernel

private theorem names_2_1271 : ledger1271.coveredSlot ranks1271 2=true :=
  by decide +kernel

private theorem names_3_1271 : ledger1271.coveredSlot ranks1271 3=true :=
  by decide +kernel

private theorem names_4_1271 : ledger1271.coveredSlot ranks1271 4=true :=
  by decide +kernel

private theorem names_5_1271 : ledger1271.coveredSlot ranks1271 5=true :=
  by decide +kernel

private theorem names_6_1271 : ledger1271.coveredSlot ranks1271 6=true :=
  by decide +kernel

private theorem names_7_1271 : ledger1271.coveredSlot ranks1271 7=true :=
  by decide +kernel

private theorem checkedSlots1271 : ledger1271.slotChecks ranks1271=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1271.sortedSlot ranks1271 u && ledger1271.coveredSlot ranks1271 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1271,names_0_1271⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1271,names_1_1271⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1271,names_2_1271⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1271,names_3_1271⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1271,names_4_1271⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1271,names_5_1271⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1271,names_6_1271⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1271,names_7_1271⟩)

private theorem pair0_1_1271 : ledger1271.rawTestPair ranks1271 0 1=true :=
  by decide +kernel

private theorem pair0_2_1271 : ledger1271.rawTestPair ranks1271 0 2=true :=
  by decide +kernel

private theorem pair0_3_1271 : ledger1271.rawTestPair ranks1271 0 3=true :=
  by decide +kernel

private theorem pair0_4_1271 : ledger1271.rawTestPair ranks1271 0 4=true :=
  by decide +kernel

private theorem pair0_5_1271 : ledger1271.rawTestPair ranks1271 0 5=true :=
  by decide +kernel

private theorem pair0_6_1271 : ledger1271.rawTestPair ranks1271 0 6=true :=
  by decide +kernel

private theorem pair0_7_1271 : ledger1271.rawTestPair ranks1271 0 7=true :=
  by decide +kernel

private theorem pairs0_1271 : (List.finRange 8).all (ledger1271.rawTestPair ranks1271 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1271.rawTestPair ranks1271 0)
    (by decide +kernel) pair0_1_1271 pair0_2_1271 pair0_3_1271 pair0_4_1271 pair0_5_1271 pair0_6_1271 pair0_7_1271

private theorem pairs1_1271 : (List.finRange 8).all (ledger1271.rawTestPair ranks1271 1)=true :=
  by decide +kernel

private theorem pairs2_1271 : (List.finRange 8).all (ledger1271.rawTestPair ranks1271 2)=true :=
  by decide +kernel

private theorem pairs3_1271 : (List.finRange 8).all (ledger1271.rawTestPair ranks1271 3)=true :=
  by decide +kernel

private theorem pairs4_1271 : (List.finRange 8).all (ledger1271.rawTestPair ranks1271 4)=true :=
  by decide +kernel

private theorem pairs5_1271 : (List.finRange 8).all (ledger1271.rawTestPair ranks1271 5)=true :=
  by decide +kernel

private theorem pairs6_1271 : (List.finRange 8).all (ledger1271.rawTestPair ranks1271 6)=true :=
  by decide +kernel

private theorem pairs7_1271 : (List.finRange 8).all (ledger1271.rawTestPair ranks1271 7)=true :=
  by decide +kernel

private theorem tail_0_1271 : ledger1271.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1271 : ledger1271.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1271 : ledger1271.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1271 : ledger1271.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1271 : ledger1271.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1271 : ledger1271.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1271 : ledger1271.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1271 : ledger1271.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1271 : ledger1271.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1271 : ledger1271.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1271 : ledger1271.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1271 : ledger1271.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1271 : ledger1271.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1271 : ledger1271.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1271 : ledger1271.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1271 : ledger1271.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1271 : ledger1271.searchHeader ranks1271=true :=
  ledger1271.header_of_parts ranks1271 checkedSlots1271
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1271.rawTestPair ranks1271 u)) pairs0_1271 pairs1_1271 pairs2_1271 pairs3_1271 pairs4_1271 pairs5_1271 pairs6_1271 pairs7_1271)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1271.tailWindow) tail_0_1271 tail_1_1271 tail_2_1271 tail_3_1271 tail_4_1271 tail_5_1271 tail_6_1271 tail_7_1271 tail_8_1271 tail_9_1271 tail_10_1271 tail_11_1271 tail_12_1271 tail_13_1271 tail_14_1271 tail_15_1271)

theorem covered1271 : ledger1271.Certificate :=
  ledger1271.certificate_search ranks1271 checkedHeader1271 (by decide +kernel)

private theorem ordered_0_1317 : ledger1317.sortedSlot ranks1317 0=true :=
  by decide +kernel

private theorem ordered_1_1317 : ledger1317.sortedSlot ranks1317 1=true :=
  by decide +kernel

private theorem ordered_2_1317 : ledger1317.sortedSlot ranks1317 2=true :=
  by decide +kernel

private theorem ordered_3_1317 : ledger1317.sortedSlot ranks1317 3=true :=
  by decide +kernel

private theorem ordered_4_1317 : ledger1317.sortedSlot ranks1317 4=true :=
  by decide +kernel

private theorem ordered_5_1317 : ledger1317.sortedSlot ranks1317 5=true :=
  by decide +kernel

private theorem ordered_6_1317 : ledger1317.sortedSlot ranks1317 6=true :=
  by decide +kernel

private theorem ordered_7_1317 : ledger1317.sortedSlot ranks1317 7=true :=
  by decide +kernel

private theorem names_0_1317 : ledger1317.coveredSlot ranks1317 0=true :=
  by decide +kernel

private theorem names_1_1317 : ledger1317.coveredSlot ranks1317 1=true :=
  by decide +kernel

private theorem names_2_1317 : ledger1317.coveredSlot ranks1317 2=true :=
  by decide +kernel

private theorem names_3_1317 : ledger1317.coveredSlot ranks1317 3=true :=
  by decide +kernel

private theorem names_4_1317 : ledger1317.coveredSlot ranks1317 4=true :=
  by decide +kernel

private theorem names_5_1317 : ledger1317.coveredSlot ranks1317 5=true :=
  by decide +kernel

private theorem names_6_1317 : ledger1317.coveredSlot ranks1317 6=true :=
  by decide +kernel

private theorem names_7_1317 : ledger1317.coveredSlot ranks1317 7=true :=
  by decide +kernel

private theorem checkedSlots1317 : ledger1317.slotChecks ranks1317=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1317.sortedSlot ranks1317 u && ledger1317.coveredSlot ranks1317 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1317,names_0_1317⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1317,names_1_1317⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1317,names_2_1317⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1317,names_3_1317⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1317,names_4_1317⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1317,names_5_1317⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1317,names_6_1317⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1317,names_7_1317⟩)

private theorem pairs0_1317 : (List.finRange 8).all (ledger1317.rawTestPair ranks1317 0)=true :=
  by decide +kernel

private theorem pairs1_1317 : (List.finRange 8).all (ledger1317.rawTestPair ranks1317 1)=true :=
  by decide +kernel

private theorem pairs2_1317 : (List.finRange 8).all (ledger1317.rawTestPair ranks1317 2)=true :=
  by decide +kernel

private theorem pairs3_1317 : (List.finRange 8).all (ledger1317.rawTestPair ranks1317 3)=true :=
  by decide +kernel

private theorem pairs4_1317 : (List.finRange 8).all (ledger1317.rawTestPair ranks1317 4)=true :=
  by decide +kernel

private theorem pairs5_1317 : (List.finRange 8).all (ledger1317.rawTestPair ranks1317 5)=true :=
  by decide +kernel

private theorem pairs6_1317 : (List.finRange 8).all (ledger1317.rawTestPair ranks1317 6)=true :=
  by decide +kernel

private theorem pairs7_1317 : (List.finRange 8).all (ledger1317.rawTestPair ranks1317 7)=true :=
  by decide +kernel

private theorem tail_0_1317 : ledger1317.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1317 : ledger1317.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1317 : ledger1317.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1317 : ledger1317.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1317 : ledger1317.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1317 : ledger1317.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1317 : ledger1317.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1317 : ledger1317.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1317 : ledger1317.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1317 : ledger1317.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1317 : ledger1317.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1317 : ledger1317.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1317 : ledger1317.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1317 : ledger1317.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1317 : ledger1317.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1317 : ledger1317.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1317 : ledger1317.searchHeader ranks1317=true :=
  ledger1317.header_of_parts ranks1317 checkedSlots1317
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1317.rawTestPair ranks1317 u)) pairs0_1317 pairs1_1317 pairs2_1317 pairs3_1317 pairs4_1317 pairs5_1317 pairs6_1317 pairs7_1317)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1317.tailWindow) tail_0_1317 tail_1_1317 tail_2_1317 tail_3_1317 tail_4_1317 tail_5_1317 tail_6_1317 tail_7_1317 tail_8_1317 tail_9_1317 tail_10_1317 tail_11_1317 tail_12_1317 tail_13_1317 tail_14_1317 tail_15_1317)

theorem covered1317 : ledger1317.Certificate :=
  ledger1317.certificate_search ranks1317 checkedHeader1317 (by decide +kernel)

private theorem ordered_0_1236 : ledger1236.sortedSlot ranks1236 0=true :=
  by decide +kernel

private theorem ordered_1_1236 : ledger1236.sortedSlot ranks1236 1=true :=
  by decide +kernel

private theorem ordered_2_1236 : ledger1236.sortedSlot ranks1236 2=true :=
  by decide +kernel

private theorem ordered_3_1236 : ledger1236.sortedSlot ranks1236 3=true :=
  by decide +kernel

private theorem ordered_4_1236 : ledger1236.sortedSlot ranks1236 4=true :=
  by decide +kernel

private theorem ordered_5_1236 : ledger1236.sortedSlot ranks1236 5=true :=
  by decide +kernel

private theorem ordered_6_1236 : ledger1236.sortedSlot ranks1236 6=true :=
  by decide +kernel

private theorem ordered_7_1236 : ledger1236.sortedSlot ranks1236 7=true :=
  by decide +kernel

private theorem names_0_1236 : ledger1236.coveredSlot ranks1236 0=true :=
  by decide +kernel

private theorem names_1_1236 : ledger1236.coveredSlot ranks1236 1=true :=
  by decide +kernel

private theorem names_2_1236 : ledger1236.coveredSlot ranks1236 2=true :=
  by decide +kernel

private theorem names_3_1236 : ledger1236.coveredSlot ranks1236 3=true :=
  by decide +kernel

private theorem names_4_1236 : ledger1236.coveredSlot ranks1236 4=true :=
  by decide +kernel

private theorem names_5_1236 : ledger1236.coveredSlot ranks1236 5=true :=
  by decide +kernel

private theorem names_6_1236 : ledger1236.coveredSlot ranks1236 6=true :=
  by decide +kernel

private theorem names_7_1236 : ledger1236.coveredSlot ranks1236 7=true :=
  by decide +kernel

private theorem checkedSlots1236 : ledger1236.slotChecks ranks1236=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1236.sortedSlot ranks1236 u && ledger1236.coveredSlot ranks1236 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1236,names_0_1236⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1236,names_1_1236⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1236,names_2_1236⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1236,names_3_1236⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1236,names_4_1236⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1236,names_5_1236⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1236,names_6_1236⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1236,names_7_1236⟩)

private theorem pair0_1_1236 : ledger1236.rawTestPair ranks1236 0 1=true :=
  by decide +kernel

private theorem pair0_2_1236 : ledger1236.rawTestPair ranks1236 0 2=true :=
  by decide +kernel

private theorem pair0_3_1236 : ledger1236.rawTestPair ranks1236 0 3=true :=
  by decide +kernel

private theorem pair0_4_1236 : ledger1236.rawTestPair ranks1236 0 4=true :=
  by decide +kernel

private theorem pair0_5_1236 : ledger1236.rawTestPair ranks1236 0 5=true :=
  by decide +kernel

private theorem pair0_6_1236 : ledger1236.rawTestPair ranks1236 0 6=true :=
  by decide +kernel

private theorem pair0_7_1236 : ledger1236.rawTestPair ranks1236 0 7=true :=
  by decide +kernel

private theorem pairs0_1236 : (List.finRange 8).all (ledger1236.rawTestPair ranks1236 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1236.rawTestPair ranks1236 0)
    (by decide +kernel) pair0_1_1236 pair0_2_1236 pair0_3_1236 pair0_4_1236 pair0_5_1236 pair0_6_1236 pair0_7_1236

private theorem pairs1_1236 : (List.finRange 8).all (ledger1236.rawTestPair ranks1236 1)=true :=
  by decide +kernel

private theorem pairs2_1236 : (List.finRange 8).all (ledger1236.rawTestPair ranks1236 2)=true :=
  by decide +kernel

private theorem pairs3_1236 : (List.finRange 8).all (ledger1236.rawTestPair ranks1236 3)=true :=
  by decide +kernel

private theorem pairs4_1236 : (List.finRange 8).all (ledger1236.rawTestPair ranks1236 4)=true :=
  by decide +kernel

private theorem pairs5_1236 : (List.finRange 8).all (ledger1236.rawTestPair ranks1236 5)=true :=
  by decide +kernel

private theorem pairs6_1236 : (List.finRange 8).all (ledger1236.rawTestPair ranks1236 6)=true :=
  by decide +kernel

private theorem pairs7_1236 : (List.finRange 8).all (ledger1236.rawTestPair ranks1236 7)=true :=
  by decide +kernel

private theorem tail_0_1236 : ledger1236.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1236 : ledger1236.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1236 : ledger1236.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1236 : ledger1236.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1236 : ledger1236.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1236 : ledger1236.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1236 : ledger1236.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1236 : ledger1236.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1236 : ledger1236.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1236 : ledger1236.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1236 : ledger1236.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1236 : ledger1236.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1236 : ledger1236.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1236 : ledger1236.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1236 : ledger1236.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1236 : ledger1236.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1236 : ledger1236.searchHeader ranks1236=true :=
  ledger1236.header_of_parts ranks1236 checkedSlots1236
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1236.rawTestPair ranks1236 u)) pairs0_1236 pairs1_1236 pairs2_1236 pairs3_1236 pairs4_1236 pairs5_1236 pairs6_1236 pairs7_1236)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1236.tailWindow) tail_0_1236 tail_1_1236 tail_2_1236 tail_3_1236 tail_4_1236 tail_5_1236 tail_6_1236 tail_7_1236 tail_8_1236 tail_9_1236 tail_10_1236 tail_11_1236 tail_12_1236 tail_13_1236 tail_14_1236 tail_15_1236)

theorem covered1236 : ledger1236.Certificate :=
  ledger1236.certificate_search ranks1236 checkedHeader1236 (by decide +kernel)

private theorem ordered_0_1244 : ledger1244.sortedSlot ranks1244 0=true :=
  by decide +kernel

private theorem ordered_1_1244 : ledger1244.sortedSlot ranks1244 1=true :=
  by decide +kernel

private theorem ordered_2_1244 : ledger1244.sortedSlot ranks1244 2=true :=
  by decide +kernel

private theorem ordered_3_1244 : ledger1244.sortedSlot ranks1244 3=true :=
  by decide +kernel

private theorem ordered_4_1244 : ledger1244.sortedSlot ranks1244 4=true :=
  by decide +kernel

private theorem ordered_5_1244 : ledger1244.sortedSlot ranks1244 5=true :=
  by decide +kernel

private theorem ordered_6_1244 : ledger1244.sortedSlot ranks1244 6=true :=
  by decide +kernel

private theorem ordered_7_1244 : ledger1244.sortedSlot ranks1244 7=true :=
  by decide +kernel

private theorem names_0_1244 : ledger1244.coveredSlot ranks1244 0=true :=
  by decide +kernel

private theorem names_1_1244 : ledger1244.coveredSlot ranks1244 1=true :=
  by decide +kernel

private theorem names_2_1244 : ledger1244.coveredSlot ranks1244 2=true :=
  by decide +kernel

private theorem names_3_1244 : ledger1244.coveredSlot ranks1244 3=true :=
  by decide +kernel

private theorem names_4_1244 : ledger1244.coveredSlot ranks1244 4=true :=
  by decide +kernel

private theorem names_5_1244 : ledger1244.coveredSlot ranks1244 5=true :=
  by decide +kernel

private theorem names_6_1244 : ledger1244.coveredSlot ranks1244 6=true :=
  by decide +kernel

private theorem names_7_1244 : ledger1244.coveredSlot ranks1244 7=true :=
  by decide +kernel

private theorem checkedSlots1244 : ledger1244.slotChecks ranks1244=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1244.sortedSlot ranks1244 u && ledger1244.coveredSlot ranks1244 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1244,names_0_1244⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1244,names_1_1244⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1244,names_2_1244⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1244,names_3_1244⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1244,names_4_1244⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1244,names_5_1244⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1244,names_6_1244⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1244,names_7_1244⟩)

private theorem pair0_1_1244 : ledger1244.rawTestPair ranks1244 0 1=true :=
  by decide +kernel

private theorem pair0_2_1244 : ledger1244.rawTestPair ranks1244 0 2=true :=
  by decide +kernel

private theorem pair0_3_1244 : ledger1244.rawTestPair ranks1244 0 3=true :=
  by decide +kernel

private theorem pair0_4_1244 : ledger1244.rawTestPair ranks1244 0 4=true :=
  by decide +kernel

private theorem pair0_5_1244 : ledger1244.rawTestPair ranks1244 0 5=true :=
  by decide +kernel

private theorem pair0_6_1244 : ledger1244.rawTestPair ranks1244 0 6=true :=
  by decide +kernel

private theorem pair0_7_1244 : ledger1244.rawTestPair ranks1244 0 7=true :=
  by decide +kernel

private theorem pairs0_1244 : (List.finRange 8).all (ledger1244.rawTestPair ranks1244 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1244.rawTestPair ranks1244 0)
    (by decide +kernel) pair0_1_1244 pair0_2_1244 pair0_3_1244 pair0_4_1244 pair0_5_1244 pair0_6_1244 pair0_7_1244

private theorem pairs1_1244 : (List.finRange 8).all (ledger1244.rawTestPair ranks1244 1)=true :=
  by decide +kernel

private theorem pairs2_1244 : (List.finRange 8).all (ledger1244.rawTestPair ranks1244 2)=true :=
  by decide +kernel

private theorem pairs3_1244 : (List.finRange 8).all (ledger1244.rawTestPair ranks1244 3)=true :=
  by decide +kernel

private theorem pairs4_1244 : (List.finRange 8).all (ledger1244.rawTestPair ranks1244 4)=true :=
  by decide +kernel

private theorem pairs5_1244 : (List.finRange 8).all (ledger1244.rawTestPair ranks1244 5)=true :=
  by decide +kernel

private theorem pairs6_1244 : (List.finRange 8).all (ledger1244.rawTestPair ranks1244 6)=true :=
  by decide +kernel

private theorem pairs7_1244 : (List.finRange 8).all (ledger1244.rawTestPair ranks1244 7)=true :=
  by decide +kernel

private theorem tail_0_1244 : ledger1244.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1244 : ledger1244.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1244 : ledger1244.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1244 : ledger1244.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1244 : ledger1244.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1244 : ledger1244.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1244 : ledger1244.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1244 : ledger1244.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1244 : ledger1244.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1244 : ledger1244.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1244 : ledger1244.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1244 : ledger1244.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1244 : ledger1244.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1244 : ledger1244.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1244 : ledger1244.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1244 : ledger1244.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1244 : ledger1244.searchHeader ranks1244=true :=
  ledger1244.header_of_parts ranks1244 checkedSlots1244
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1244.rawTestPair ranks1244 u)) pairs0_1244 pairs1_1244 pairs2_1244 pairs3_1244 pairs4_1244 pairs5_1244 pairs6_1244 pairs7_1244)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1244.tailWindow) tail_0_1244 tail_1_1244 tail_2_1244 tail_3_1244 tail_4_1244 tail_5_1244 tail_6_1244 tail_7_1244 tail_8_1244 tail_9_1244 tail_10_1244 tail_11_1244 tail_12_1244 tail_13_1244 tail_14_1244 tail_15_1244)

theorem covered1244 : ledger1244.Certificate :=
  ledger1244.certificate_search ranks1244 checkedHeader1244 (by decide +kernel)

private theorem ordered_0_1229 : ledger1229.sortedSlot ranks1229 0=true :=
  by decide +kernel

private theorem ordered_1_1229 : ledger1229.sortedSlot ranks1229 1=true :=
  by decide +kernel

private theorem ordered_2_1229 : ledger1229.sortedSlot ranks1229 2=true :=
  by decide +kernel

private theorem ordered_3_1229 : ledger1229.sortedSlot ranks1229 3=true :=
  by decide +kernel

private theorem ordered_4_1229 : ledger1229.sortedSlot ranks1229 4=true :=
  by decide +kernel

private theorem ordered_5_1229 : ledger1229.sortedSlot ranks1229 5=true :=
  by decide +kernel

private theorem ordered_6_1229 : ledger1229.sortedSlot ranks1229 6=true :=
  by decide +kernel

private theorem ordered_7_1229 : ledger1229.sortedSlot ranks1229 7=true :=
  by decide +kernel

private theorem names_0_1229 : ledger1229.coveredSlot ranks1229 0=true :=
  by decide +kernel

private theorem names_1_1229 : ledger1229.coveredSlot ranks1229 1=true :=
  by decide +kernel

private theorem names_2_1229 : ledger1229.coveredSlot ranks1229 2=true :=
  by decide +kernel

private theorem names_3_1229 : ledger1229.coveredSlot ranks1229 3=true :=
  by decide +kernel

private theorem names_4_1229 : ledger1229.coveredSlot ranks1229 4=true :=
  by decide +kernel

private theorem names_5_1229 : ledger1229.coveredSlot ranks1229 5=true :=
  by decide +kernel

private theorem names_6_1229 : ledger1229.coveredSlot ranks1229 6=true :=
  by decide +kernel

private theorem names_7_1229 : ledger1229.coveredSlot ranks1229 7=true :=
  by decide +kernel

private theorem checkedSlots1229 : ledger1229.slotChecks ranks1229=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1229.sortedSlot ranks1229 u && ledger1229.coveredSlot ranks1229 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1229,names_0_1229⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1229,names_1_1229⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1229,names_2_1229⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1229,names_3_1229⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1229,names_4_1229⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1229,names_5_1229⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1229,names_6_1229⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1229,names_7_1229⟩)

private theorem pair0_1_1229 : ledger1229.rawTestPair ranks1229 0 1=true :=
  by decide +kernel

private theorem pair0_2_1229 : ledger1229.rawTestPair ranks1229 0 2=true :=
  by decide +kernel

private theorem pair0_3_1229 : ledger1229.rawTestPair ranks1229 0 3=true :=
  by decide +kernel

private theorem pair0_4_1229 : ledger1229.rawTestPair ranks1229 0 4=true :=
  by decide +kernel

private theorem pair0_5_1229 : ledger1229.rawTestPair ranks1229 0 5=true :=
  by decide +kernel

private theorem pair0_6_1229 : ledger1229.rawTestPair ranks1229 0 6=true :=
  by decide +kernel

private theorem pair0_7_1229 : ledger1229.rawTestPair ranks1229 0 7=true :=
  by decide +kernel

private theorem pairs0_1229 : (List.finRange 8).all (ledger1229.rawTestPair ranks1229 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1229.rawTestPair ranks1229 0)
    (by decide +kernel) pair0_1_1229 pair0_2_1229 pair0_3_1229 pair0_4_1229 pair0_5_1229 pair0_6_1229 pair0_7_1229

private theorem pairs1_1229 : (List.finRange 8).all (ledger1229.rawTestPair ranks1229 1)=true :=
  by decide +kernel

private theorem pairs2_1229 : (List.finRange 8).all (ledger1229.rawTestPair ranks1229 2)=true :=
  by decide +kernel

private theorem pairs3_1229 : (List.finRange 8).all (ledger1229.rawTestPair ranks1229 3)=true :=
  by decide +kernel

private theorem pairs4_1229 : (List.finRange 8).all (ledger1229.rawTestPair ranks1229 4)=true :=
  by decide +kernel

private theorem pairs5_1229 : (List.finRange 8).all (ledger1229.rawTestPair ranks1229 5)=true :=
  by decide +kernel

private theorem pairs6_1229 : (List.finRange 8).all (ledger1229.rawTestPair ranks1229 6)=true :=
  by decide +kernel

private theorem pairs7_1229 : (List.finRange 8).all (ledger1229.rawTestPair ranks1229 7)=true :=
  by decide +kernel

private theorem tail_0_1229 : ledger1229.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1229 : ledger1229.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1229 : ledger1229.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1229 : ledger1229.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1229 : ledger1229.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1229 : ledger1229.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1229 : ledger1229.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1229 : ledger1229.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1229 : ledger1229.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1229 : ledger1229.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1229 : ledger1229.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1229 : ledger1229.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1229 : ledger1229.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1229 : ledger1229.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1229 : ledger1229.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1229 : ledger1229.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1229 : ledger1229.searchHeader ranks1229=true :=
  ledger1229.header_of_parts ranks1229 checkedSlots1229
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1229.rawTestPair ranks1229 u)) pairs0_1229 pairs1_1229 pairs2_1229 pairs3_1229 pairs4_1229 pairs5_1229 pairs6_1229 pairs7_1229)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1229.tailWindow) tail_0_1229 tail_1_1229 tail_2_1229 tail_3_1229 tail_4_1229 tail_5_1229 tail_6_1229 tail_7_1229 tail_8_1229 tail_9_1229 tail_10_1229 tail_11_1229 tail_12_1229 tail_13_1229 tail_14_1229 tail_15_1229)

theorem covered1229 : ledger1229.Certificate :=
  ledger1229.certificate_search ranks1229 checkedHeader1229 (by decide +kernel)

private theorem ordered_0_1242 : ledger1242.sortedSlot ranks1242 0=true :=
  by decide +kernel

private theorem ordered_1_1242 : ledger1242.sortedSlot ranks1242 1=true :=
  by decide +kernel

private theorem ordered_2_1242 : ledger1242.sortedSlot ranks1242 2=true :=
  by decide +kernel

private theorem ordered_3_1242 : ledger1242.sortedSlot ranks1242 3=true :=
  by decide +kernel

private theorem ordered_4_1242 : ledger1242.sortedSlot ranks1242 4=true :=
  by decide +kernel

private theorem ordered_5_1242 : ledger1242.sortedSlot ranks1242 5=true :=
  by decide +kernel

private theorem ordered_6_1242 : ledger1242.sortedSlot ranks1242 6=true :=
  by decide +kernel

private theorem ordered_7_1242 : ledger1242.sortedSlot ranks1242 7=true :=
  by decide +kernel

private theorem names_0_1242 : ledger1242.coveredSlot ranks1242 0=true :=
  by decide +kernel

private theorem names_1_1242 : ledger1242.coveredSlot ranks1242 1=true :=
  by decide +kernel

private theorem names_2_1242 : ledger1242.coveredSlot ranks1242 2=true :=
  by decide +kernel

private theorem names_3_1242 : ledger1242.coveredSlot ranks1242 3=true :=
  by decide +kernel

private theorem names_4_1242 : ledger1242.coveredSlot ranks1242 4=true :=
  by decide +kernel

private theorem names_5_1242 : ledger1242.coveredSlot ranks1242 5=true :=
  by decide +kernel

private theorem names_6_1242 : ledger1242.coveredSlot ranks1242 6=true :=
  by decide +kernel

private theorem names_7_1242 : ledger1242.coveredSlot ranks1242 7=true :=
  by decide +kernel

private theorem checkedSlots1242 : ledger1242.slotChecks ranks1242=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1242.sortedSlot ranks1242 u && ledger1242.coveredSlot ranks1242 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1242,names_0_1242⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1242,names_1_1242⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1242,names_2_1242⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1242,names_3_1242⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1242,names_4_1242⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1242,names_5_1242⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1242,names_6_1242⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1242,names_7_1242⟩)

private theorem pair0_1_1242 : ledger1242.rawTestPair ranks1242 0 1=true :=
  by decide +kernel

private theorem pair0_2_1242 : ledger1242.rawTestPair ranks1242 0 2=true :=
  by decide +kernel

private theorem pair0_3_1242 : ledger1242.rawTestPair ranks1242 0 3=true :=
  by decide +kernel

private theorem pair0_4_1242 : ledger1242.rawTestPair ranks1242 0 4=true :=
  by decide +kernel

private theorem pair0_5_1242 : ledger1242.rawTestPair ranks1242 0 5=true :=
  by decide +kernel

private theorem pair0_6_1242 : ledger1242.rawTestPair ranks1242 0 6=true :=
  by decide +kernel

private theorem pair0_7_1242 : ledger1242.rawTestPair ranks1242 0 7=true :=
  by decide +kernel

private theorem pairs0_1242 : (List.finRange 8).all (ledger1242.rawTestPair ranks1242 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1242.rawTestPair ranks1242 0)
    (by decide +kernel) pair0_1_1242 pair0_2_1242 pair0_3_1242 pair0_4_1242 pair0_5_1242 pair0_6_1242 pair0_7_1242

private theorem pairs1_1242 : (List.finRange 8).all (ledger1242.rawTestPair ranks1242 1)=true :=
  by decide +kernel

private theorem pairs2_1242 : (List.finRange 8).all (ledger1242.rawTestPair ranks1242 2)=true :=
  by decide +kernel

private theorem pairs3_1242 : (List.finRange 8).all (ledger1242.rawTestPair ranks1242 3)=true :=
  by decide +kernel

private theorem pairs4_1242 : (List.finRange 8).all (ledger1242.rawTestPair ranks1242 4)=true :=
  by decide +kernel

private theorem pairs5_1242 : (List.finRange 8).all (ledger1242.rawTestPair ranks1242 5)=true :=
  by decide +kernel

private theorem pairs6_1242 : (List.finRange 8).all (ledger1242.rawTestPair ranks1242 6)=true :=
  by decide +kernel

private theorem pairs7_1242 : (List.finRange 8).all (ledger1242.rawTestPair ranks1242 7)=true :=
  by decide +kernel

private theorem tail_0_1242 : ledger1242.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1242 : ledger1242.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1242 : ledger1242.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1242 : ledger1242.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1242 : ledger1242.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1242 : ledger1242.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1242 : ledger1242.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1242 : ledger1242.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1242 : ledger1242.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1242 : ledger1242.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1242 : ledger1242.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1242 : ledger1242.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1242 : ledger1242.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1242 : ledger1242.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1242 : ledger1242.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1242 : ledger1242.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1242 : ledger1242.searchHeader ranks1242=true :=
  ledger1242.header_of_parts ranks1242 checkedSlots1242
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1242.rawTestPair ranks1242 u)) pairs0_1242 pairs1_1242 pairs2_1242 pairs3_1242 pairs4_1242 pairs5_1242 pairs6_1242 pairs7_1242)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1242.tailWindow) tail_0_1242 tail_1_1242 tail_2_1242 tail_3_1242 tail_4_1242 tail_5_1242 tail_6_1242 tail_7_1242 tail_8_1242 tail_9_1242 tail_10_1242 tail_11_1242 tail_12_1242 tail_13_1242 tail_14_1242 tail_15_1242)

theorem covered1242 : ledger1242.Certificate :=
  ledger1242.certificate_search ranks1242 checkedHeader1242 (by decide +kernel)

private theorem ordered_0_1267 : ledger1267.sortedSlot ranks1267 0=true :=
  by decide +kernel

private theorem ordered_1_1267 : ledger1267.sortedSlot ranks1267 1=true :=
  by decide +kernel

private theorem ordered_2_1267 : ledger1267.sortedSlot ranks1267 2=true :=
  by decide +kernel

private theorem ordered_3_1267 : ledger1267.sortedSlot ranks1267 3=true :=
  by decide +kernel

private theorem ordered_4_1267 : ledger1267.sortedSlot ranks1267 4=true :=
  by decide +kernel

private theorem ordered_5_1267 : ledger1267.sortedSlot ranks1267 5=true :=
  by decide +kernel

private theorem ordered_6_1267 : ledger1267.sortedSlot ranks1267 6=true :=
  by decide +kernel

private theorem ordered_7_1267 : ledger1267.sortedSlot ranks1267 7=true :=
  by decide +kernel

private theorem names_0_1267 : ledger1267.coveredSlot ranks1267 0=true :=
  by decide +kernel

private theorem names_1_1267 : ledger1267.coveredSlot ranks1267 1=true :=
  by decide +kernel

private theorem names_2_1267 : ledger1267.coveredSlot ranks1267 2=true :=
  by decide +kernel

private theorem names_3_1267 : ledger1267.coveredSlot ranks1267 3=true :=
  by decide +kernel

private theorem names_4_1267 : ledger1267.coveredSlot ranks1267 4=true :=
  by decide +kernel

private theorem names_5_1267 : ledger1267.coveredSlot ranks1267 5=true :=
  by decide +kernel

private theorem names_6_1267 : ledger1267.coveredSlot ranks1267 6=true :=
  by decide +kernel

private theorem names_7_1267 : ledger1267.coveredSlot ranks1267 7=true :=
  by decide +kernel

private theorem checkedSlots1267 : ledger1267.slotChecks ranks1267=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1267.sortedSlot ranks1267 u && ledger1267.coveredSlot ranks1267 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1267,names_0_1267⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1267,names_1_1267⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1267,names_2_1267⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1267,names_3_1267⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1267,names_4_1267⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1267,names_5_1267⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1267,names_6_1267⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1267,names_7_1267⟩)

private theorem pair0_1_1267 : ledger1267.rawTestPair ranks1267 0 1=true :=
  by decide +kernel

private theorem pair0_2_1267 : ledger1267.rawTestPair ranks1267 0 2=true :=
  by decide +kernel

private theorem pair0_3_1267 : ledger1267.rawTestPair ranks1267 0 3=true :=
  by decide +kernel

private theorem pair0_4_1267 : ledger1267.rawTestPair ranks1267 0 4=true :=
  by decide +kernel

private theorem pair0_5_1267 : ledger1267.rawTestPair ranks1267 0 5=true :=
  by decide +kernel

private theorem pair0_6_1267 : ledger1267.rawTestPair ranks1267 0 6=true :=
  by decide +kernel

private theorem pair0_7_1267 : ledger1267.rawTestPair ranks1267 0 7=true :=
  by decide +kernel

private theorem pairs0_1267 : (List.finRange 8).all (ledger1267.rawTestPair ranks1267 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1267.rawTestPair ranks1267 0)
    (by decide +kernel) pair0_1_1267 pair0_2_1267 pair0_3_1267 pair0_4_1267 pair0_5_1267 pair0_6_1267 pair0_7_1267

private theorem pairs1_1267 : (List.finRange 8).all (ledger1267.rawTestPair ranks1267 1)=true :=
  by decide +kernel

private theorem pairs2_1267 : (List.finRange 8).all (ledger1267.rawTestPair ranks1267 2)=true :=
  by decide +kernel

private theorem pairs3_1267 : (List.finRange 8).all (ledger1267.rawTestPair ranks1267 3)=true :=
  by decide +kernel

private theorem pairs4_1267 : (List.finRange 8).all (ledger1267.rawTestPair ranks1267 4)=true :=
  by decide +kernel

private theorem pairs5_1267 : (List.finRange 8).all (ledger1267.rawTestPair ranks1267 5)=true :=
  by decide +kernel

private theorem pairs6_1267 : (List.finRange 8).all (ledger1267.rawTestPair ranks1267 6)=true :=
  by decide +kernel

private theorem pairs7_1267 : (List.finRange 8).all (ledger1267.rawTestPair ranks1267 7)=true :=
  by decide +kernel

private theorem tail_0_1267 : ledger1267.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1267 : ledger1267.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1267 : ledger1267.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1267 : ledger1267.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1267 : ledger1267.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1267 : ledger1267.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1267 : ledger1267.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1267 : ledger1267.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1267 : ledger1267.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1267 : ledger1267.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1267 : ledger1267.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1267 : ledger1267.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1267 : ledger1267.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1267 : ledger1267.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1267 : ledger1267.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1267 : ledger1267.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1267 : ledger1267.searchHeader ranks1267=true :=
  ledger1267.header_of_parts ranks1267 checkedSlots1267
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1267.rawTestPair ranks1267 u)) pairs0_1267 pairs1_1267 pairs2_1267 pairs3_1267 pairs4_1267 pairs5_1267 pairs6_1267 pairs7_1267)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1267.tailWindow) tail_0_1267 tail_1_1267 tail_2_1267 tail_3_1267 tail_4_1267 tail_5_1267 tail_6_1267 tail_7_1267 tail_8_1267 tail_9_1267 tail_10_1267 tail_11_1267 tail_12_1267 tail_13_1267 tail_14_1267 tail_15_1267)

theorem covered1267 : ledger1267.Certificate :=
  ledger1267.certificate_search ranks1267 checkedHeader1267 (by decide +kernel)

private theorem ordered_0_1234 : ledger1234.sortedSlot ranks1234 0=true :=
  by decide +kernel

private theorem ordered_1_1234 : ledger1234.sortedSlot ranks1234 1=true :=
  by decide +kernel

private theorem ordered_2_1234 : ledger1234.sortedSlot ranks1234 2=true :=
  by decide +kernel

private theorem ordered_3_1234 : ledger1234.sortedSlot ranks1234 3=true :=
  by decide +kernel

private theorem ordered_4_1234 : ledger1234.sortedSlot ranks1234 4=true :=
  by decide +kernel

private theorem ordered_5_1234 : ledger1234.sortedSlot ranks1234 5=true :=
  by decide +kernel

private theorem ordered_6_1234 : ledger1234.sortedSlot ranks1234 6=true :=
  by decide +kernel

private theorem ordered_7_1234 : ledger1234.sortedSlot ranks1234 7=true :=
  by decide +kernel

private theorem names_0_1234 : ledger1234.coveredSlot ranks1234 0=true :=
  by decide +kernel

private theorem names_1_1234 : ledger1234.coveredSlot ranks1234 1=true :=
  by decide +kernel

private theorem names_2_1234 : ledger1234.coveredSlot ranks1234 2=true :=
  by decide +kernel

private theorem names_3_1234 : ledger1234.coveredSlot ranks1234 3=true :=
  by decide +kernel

private theorem names_4_1234 : ledger1234.coveredSlot ranks1234 4=true :=
  by decide +kernel

private theorem names_5_1234 : ledger1234.coveredSlot ranks1234 5=true :=
  by decide +kernel

private theorem names_6_1234 : ledger1234.coveredSlot ranks1234 6=true :=
  by decide +kernel

private theorem names_7_1234 : ledger1234.coveredSlot ranks1234 7=true :=
  by decide +kernel

private theorem checkedSlots1234 : ledger1234.slotChecks ranks1234=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1234.sortedSlot ranks1234 u && ledger1234.coveredSlot ranks1234 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1234,names_0_1234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1234,names_1_1234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1234,names_2_1234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1234,names_3_1234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1234,names_4_1234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1234,names_5_1234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1234,names_6_1234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1234,names_7_1234⟩)

private theorem pair0_2_1234 : ledger1234.rawTestPair ranks1234 0 2=true :=
  by decide +kernel

private theorem pair0_3_1234 : ledger1234.rawTestPair ranks1234 0 3=true :=
  by decide +kernel

private theorem pairs0_1234 : (List.finRange 8).all (ledger1234.rawTestPair ranks1234 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1234.rawTestPair ranks1234 0)
    (by decide +kernel) (by decide +kernel) pair0_2_1234 pair0_3_1234 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_1234 : (List.finRange 8).all (ledger1234.rawTestPair ranks1234 1)=true :=
  by decide +kernel

private theorem pairs2_1234 : (List.finRange 8).all (ledger1234.rawTestPair ranks1234 2)=true :=
  by decide +kernel

private theorem pairs3_1234 : (List.finRange 8).all (ledger1234.rawTestPair ranks1234 3)=true :=
  by decide +kernel

private theorem pairs4_1234 : (List.finRange 8).all (ledger1234.rawTestPair ranks1234 4)=true :=
  by decide +kernel

private theorem pairs5_1234 : (List.finRange 8).all (ledger1234.rawTestPair ranks1234 5)=true :=
  by decide +kernel

private theorem pairs6_1234 : (List.finRange 8).all (ledger1234.rawTestPair ranks1234 6)=true :=
  by decide +kernel

private theorem pairs7_1234 : (List.finRange 8).all (ledger1234.rawTestPair ranks1234 7)=true :=
  by decide +kernel

private theorem tail_0_1234 : ledger1234.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1234 : ledger1234.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1234 : ledger1234.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1234 : ledger1234.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1234 : ledger1234.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1234 : ledger1234.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1234 : ledger1234.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1234 : ledger1234.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1234 : ledger1234.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1234 : ledger1234.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1234 : ledger1234.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1234 : ledger1234.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1234 : ledger1234.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1234 : ledger1234.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1234 : ledger1234.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1234 : ledger1234.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1234 : ledger1234.searchHeader ranks1234=true :=
  ledger1234.header_of_parts ranks1234 checkedSlots1234
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1234.rawTestPair ranks1234 u)) pairs0_1234 pairs1_1234 pairs2_1234 pairs3_1234 pairs4_1234 pairs5_1234 pairs6_1234 pairs7_1234)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1234.tailWindow) tail_0_1234 tail_1_1234 tail_2_1234 tail_3_1234 tail_4_1234 tail_5_1234 tail_6_1234 tail_7_1234 tail_8_1234 tail_9_1234 tail_10_1234 tail_11_1234 tail_12_1234 tail_13_1234 tail_14_1234 tail_15_1234)

private def state1234_0000 : PriceSearch.SearchPosition := ledger1234.rootPosition

private theorem verified1234_0000 : state1234_0000.Tested ledger1234 ranks1234 :=
  by decide +kernel

theorem covered1234 : ledger1234.Certificate :=
  ledger1234.certificate_search ranks1234 checkedHeader1234 verified1234_0000

private theorem ordered_0_1238 : ledger1238.sortedSlot ranks1238 0=true :=
  by decide +kernel

private theorem ordered_1_1238 : ledger1238.sortedSlot ranks1238 1=true :=
  by decide +kernel

private theorem ordered_2_1238 : ledger1238.sortedSlot ranks1238 2=true :=
  by decide +kernel

private theorem ordered_3_1238 : ledger1238.sortedSlot ranks1238 3=true :=
  by decide +kernel

private theorem ordered_4_1238 : ledger1238.sortedSlot ranks1238 4=true :=
  by decide +kernel

private theorem ordered_5_1238 : ledger1238.sortedSlot ranks1238 5=true :=
  by decide +kernel

private theorem ordered_6_1238 : ledger1238.sortedSlot ranks1238 6=true :=
  by decide +kernel

private theorem ordered_7_1238 : ledger1238.sortedSlot ranks1238 7=true :=
  by decide +kernel

private theorem names_0_1238 : ledger1238.coveredSlot ranks1238 0=true :=
  by decide +kernel

private theorem names_1_1238 : ledger1238.coveredSlot ranks1238 1=true :=
  by decide +kernel

private theorem names_2_1238 : ledger1238.coveredSlot ranks1238 2=true :=
  by decide +kernel

private theorem names_3_1238 : ledger1238.coveredSlot ranks1238 3=true :=
  by decide +kernel

private theorem names_4_1238 : ledger1238.coveredSlot ranks1238 4=true :=
  by decide +kernel

private theorem names_5_1238 : ledger1238.coveredSlot ranks1238 5=true :=
  by decide +kernel

private theorem names_6_1238 : ledger1238.coveredSlot ranks1238 6=true :=
  by decide +kernel

private theorem names_7_1238 : ledger1238.coveredSlot ranks1238 7=true :=
  by decide +kernel

private theorem checkedSlots1238 : ledger1238.slotChecks ranks1238=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1238.sortedSlot ranks1238 u && ledger1238.coveredSlot ranks1238 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1238,names_0_1238⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1238,names_1_1238⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1238,names_2_1238⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1238,names_3_1238⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1238,names_4_1238⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1238,names_5_1238⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1238,names_6_1238⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1238,names_7_1238⟩)

private theorem pair0_2_1238 : ledger1238.rawTestPair ranks1238 0 2=true :=
  by decide +kernel

private theorem pair0_3_1238 : ledger1238.rawTestPair ranks1238 0 3=true :=
  by decide +kernel

private theorem pair0_4_1238 : ledger1238.rawTestPair ranks1238 0 4=true :=
  by decide +kernel

private theorem pair0_5_1238 : ledger1238.rawTestPair ranks1238 0 5=true :=
  by decide +kernel

private theorem pair0_6_1238 : ledger1238.rawTestPair ranks1238 0 6=true :=
  by decide +kernel

private theorem pair0_7_1238 : ledger1238.rawTestPair ranks1238 0 7=true :=
  by decide +kernel

private theorem pairs0_1238 : (List.finRange 8).all (ledger1238.rawTestPair ranks1238 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1238.rawTestPair ranks1238 0)
    (by decide +kernel) (by decide +kernel) pair0_2_1238 pair0_3_1238 pair0_4_1238 pair0_5_1238 pair0_6_1238 pair0_7_1238

private theorem pairs1_1238 : (List.finRange 8).all (ledger1238.rawTestPair ranks1238 1)=true :=
  by decide +kernel

private theorem pairs2_1238 : (List.finRange 8).all (ledger1238.rawTestPair ranks1238 2)=true :=
  by decide +kernel

private theorem pairs3_1238 : (List.finRange 8).all (ledger1238.rawTestPair ranks1238 3)=true :=
  by decide +kernel

private theorem pairs4_1238 : (List.finRange 8).all (ledger1238.rawTestPair ranks1238 4)=true :=
  by decide +kernel

private theorem pairs5_1238 : (List.finRange 8).all (ledger1238.rawTestPair ranks1238 5)=true :=
  by decide +kernel

private theorem pairs6_1238 : (List.finRange 8).all (ledger1238.rawTestPair ranks1238 6)=true :=
  by decide +kernel

private theorem pairs7_1238 : (List.finRange 8).all (ledger1238.rawTestPair ranks1238 7)=true :=
  by decide +kernel

private theorem tail_0_1238 : ledger1238.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1238 : ledger1238.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1238 : ledger1238.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1238 : ledger1238.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1238 : ledger1238.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1238 : ledger1238.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1238 : ledger1238.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1238 : ledger1238.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1238 : ledger1238.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1238 : ledger1238.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1238 : ledger1238.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1238 : ledger1238.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1238 : ledger1238.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1238 : ledger1238.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1238 : ledger1238.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1238 : ledger1238.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1238 : ledger1238.searchHeader ranks1238=true :=
  ledger1238.header_of_parts ranks1238 checkedSlots1238
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1238.rawTestPair ranks1238 u)) pairs0_1238 pairs1_1238 pairs2_1238 pairs3_1238 pairs4_1238 pairs5_1238 pairs6_1238 pairs7_1238)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1238.tailWindow) tail_0_1238 tail_1_1238 tail_2_1238 tail_3_1238 tail_4_1238 tail_5_1238 tail_6_1238 tail_7_1238 tail_8_1238 tail_9_1238 tail_10_1238 tail_11_1238 tail_12_1238 tail_13_1238 tail_14_1238 tail_15_1238)

private def state1238_0000 : PriceSearch.SearchPosition := ledger1238.rootPosition

private theorem verified1238_0000 : state1238_0000.Tested ledger1238 ranks1238 :=
  by decide +kernel

theorem covered1238 : ledger1238.Certificate :=
  ledger1238.certificate_search ranks1238 checkedHeader1238 verified1238_0000

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1240 : ledger1240.sortedSlot ranks1240 0=true :=
  by decide +kernel

private theorem ordered_1_1240 : ledger1240.sortedSlot ranks1240 1=true :=
  by decide +kernel

private theorem ordered_2_1240 : ledger1240.sortedSlot ranks1240 2=true :=
  by decide +kernel

private theorem ordered_3_1240 : ledger1240.sortedSlot ranks1240 3=true :=
  by decide +kernel

private theorem ordered_4_1240 : ledger1240.sortedSlot ranks1240 4=true :=
  by decide +kernel

private theorem ordered_5_1240 : ledger1240.sortedSlot ranks1240 5=true :=
  by decide +kernel

private theorem ordered_6_1240 : ledger1240.sortedSlot ranks1240 6=true :=
  by decide +kernel

private theorem ordered_7_1240 : ledger1240.sortedSlot ranks1240 7=true :=
  by decide +kernel

private theorem names_0_1240 : ledger1240.coveredSlot ranks1240 0=true :=
  by decide +kernel

private theorem names_1_1240 : ledger1240.coveredSlot ranks1240 1=true :=
  by decide +kernel

private theorem names_2_1240 : ledger1240.coveredSlot ranks1240 2=true :=
  by decide +kernel

private theorem names_3_1240 : ledger1240.coveredSlot ranks1240 3=true :=
  by decide +kernel

private theorem names_4_1240 : ledger1240.coveredSlot ranks1240 4=true :=
  by decide +kernel

private theorem names_5_1240 : ledger1240.coveredSlot ranks1240 5=true :=
  by decide +kernel

private theorem names_6_1240 : ledger1240.coveredSlot ranks1240 6=true :=
  by decide +kernel

private theorem names_7_1240 : ledger1240.coveredSlot ranks1240 7=true :=
  by decide +kernel

private theorem checkedSlots1240 : ledger1240.slotChecks ranks1240=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1240.sortedSlot ranks1240 u && ledger1240.coveredSlot ranks1240 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1240,names_0_1240⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1240,names_1_1240⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1240,names_2_1240⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1240,names_3_1240⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1240,names_4_1240⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1240,names_5_1240⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1240,names_6_1240⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1240,names_7_1240⟩)

private theorem pair0_1_1240 : ledger1240.rawTestPair ranks1240 0 1=true :=
  by decide +kernel

private theorem pair0_2_1240 : ledger1240.rawTestPair ranks1240 0 2=true :=
  by decide +kernel

private theorem pair0_3_1240 : ledger1240.rawTestPair ranks1240 0 3=true :=
  by decide +kernel

private theorem pair0_4_1240 : ledger1240.rawTestPair ranks1240 0 4=true :=
  by decide +kernel

private theorem pair0_5_1240 : ledger1240.rawTestPair ranks1240 0 5=true :=
  by decide +kernel

private theorem pair0_6_1240 : ledger1240.rawTestPair ranks1240 0 6=true :=
  by decide +kernel

private theorem pair0_7_1240 : ledger1240.rawTestPair ranks1240 0 7=true :=
  by decide +kernel

private theorem pairs0_1240 : (List.finRange 8).all (ledger1240.rawTestPair ranks1240 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1240.rawTestPair ranks1240 0)
    (by decide +kernel) pair0_1_1240 pair0_2_1240 pair0_3_1240 pair0_4_1240 pair0_5_1240 pair0_6_1240 pair0_7_1240

private theorem pairs1_1240 : (List.finRange 8).all (ledger1240.rawTestPair ranks1240 1)=true :=
  by decide +kernel

private theorem pairs2_1240 : (List.finRange 8).all (ledger1240.rawTestPair ranks1240 2)=true :=
  by decide +kernel

private theorem pairs3_1240 : (List.finRange 8).all (ledger1240.rawTestPair ranks1240 3)=true :=
  by decide +kernel

private theorem pairs4_1240 : (List.finRange 8).all (ledger1240.rawTestPair ranks1240 4)=true :=
  by decide +kernel

private theorem pairs5_1240 : (List.finRange 8).all (ledger1240.rawTestPair ranks1240 5)=true :=
  by decide +kernel

private theorem pairs6_1240 : (List.finRange 8).all (ledger1240.rawTestPair ranks1240 6)=true :=
  by decide +kernel

private theorem pairs7_1240 : (List.finRange 8).all (ledger1240.rawTestPair ranks1240 7)=true :=
  by decide +kernel

private theorem tail_0_1240 : ledger1240.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1240 : ledger1240.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1240 : ledger1240.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1240 : ledger1240.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1240 : ledger1240.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1240 : ledger1240.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1240 : ledger1240.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1240 : ledger1240.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1240 : ledger1240.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1240 : ledger1240.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1240 : ledger1240.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1240 : ledger1240.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1240 : ledger1240.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1240 : ledger1240.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1240 : ledger1240.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1240 : ledger1240.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1240 : ledger1240.searchHeader ranks1240=true :=
  ledger1240.header_of_parts ranks1240 checkedSlots1240
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1240.rawTestPair ranks1240 u)) pairs0_1240 pairs1_1240 pairs2_1240 pairs3_1240 pairs4_1240 pairs5_1240 pairs6_1240 pairs7_1240)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1240.tailWindow) tail_0_1240 tail_1_1240 tail_2_1240 tail_3_1240 tail_4_1240 tail_5_1240 tail_6_1240 tail_7_1240 tail_8_1240 tail_9_1240 tail_10_1240 tail_11_1240 tail_12_1240 tail_13_1240 tail_14_1240 tail_15_1240)

private def state1240_0000 : PriceSearch.SearchPosition := ledger1240.rootPosition

private theorem verified1240_0000 : state1240_0000.Tested ledger1240 ranks1240 :=
  by decide +kernel

theorem covered1240 : ledger1240.Certificate :=
  ledger1240.certificate_search ranks1240 checkedHeader1240 verified1240_0000

private theorem ordered_0_1315 : ledger1315.sortedSlot ranks1315 0=true :=
  by decide +kernel

private theorem ordered_1_1315 : ledger1315.sortedSlot ranks1315 1=true :=
  by decide +kernel

private theorem ordered_2_1315 : ledger1315.sortedSlot ranks1315 2=true :=
  by decide +kernel

private theorem ordered_3_1315 : ledger1315.sortedSlot ranks1315 3=true :=
  by decide +kernel

private theorem ordered_4_1315 : ledger1315.sortedSlot ranks1315 4=true :=
  by decide +kernel

private theorem ordered_5_1315 : ledger1315.sortedSlot ranks1315 5=true :=
  by decide +kernel

private theorem ordered_6_1315 : ledger1315.sortedSlot ranks1315 6=true :=
  by decide +kernel

private theorem ordered_7_1315 : ledger1315.sortedSlot ranks1315 7=true :=
  by decide +kernel

private theorem names_0_1315 : ledger1315.coveredSlot ranks1315 0=true :=
  by decide +kernel

private theorem names_1_1315 : ledger1315.coveredSlot ranks1315 1=true :=
  by decide +kernel

private theorem names_2_1315 : ledger1315.coveredSlot ranks1315 2=true :=
  by decide +kernel

private theorem names_3_1315 : ledger1315.coveredSlot ranks1315 3=true :=
  by decide +kernel

private theorem names_4_1315 : ledger1315.coveredSlot ranks1315 4=true :=
  by decide +kernel

private theorem names_5_1315 : ledger1315.coveredSlot ranks1315 5=true :=
  by decide +kernel

private theorem names_6_1315 : ledger1315.coveredSlot ranks1315 6=true :=
  by decide +kernel

private theorem names_7_1315 : ledger1315.coveredSlot ranks1315 7=true :=
  by decide +kernel

private theorem checkedSlots1315 : ledger1315.slotChecks ranks1315=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1315.sortedSlot ranks1315 u && ledger1315.coveredSlot ranks1315 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1315,names_0_1315⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1315,names_1_1315⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1315,names_2_1315⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1315,names_3_1315⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1315,names_4_1315⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1315,names_5_1315⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1315,names_6_1315⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1315,names_7_1315⟩)

private theorem pair0_2_1315 : ledger1315.rawTestPair ranks1315 0 2=true :=
  by decide +kernel

private theorem pairs0_1315 : (List.finRange 8).all (ledger1315.rawTestPair ranks1315 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1315.rawTestPair ranks1315 0)
    (by decide +kernel) (by decide +kernel) pair0_2_1315 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_1315 : (List.finRange 8).all (ledger1315.rawTestPair ranks1315 1)=true :=
  by decide +kernel

private theorem pairs2_1315 : (List.finRange 8).all (ledger1315.rawTestPair ranks1315 2)=true :=
  by decide +kernel

private theorem pairs3_1315 : (List.finRange 8).all (ledger1315.rawTestPair ranks1315 3)=true :=
  by decide +kernel

private theorem pairs4_1315 : (List.finRange 8).all (ledger1315.rawTestPair ranks1315 4)=true :=
  by decide +kernel

private theorem pairs5_1315 : (List.finRange 8).all (ledger1315.rawTestPair ranks1315 5)=true :=
  by decide +kernel

private theorem pairs6_1315 : (List.finRange 8).all (ledger1315.rawTestPair ranks1315 6)=true :=
  by decide +kernel

private theorem pairs7_1315 : (List.finRange 8).all (ledger1315.rawTestPair ranks1315 7)=true :=
  by decide +kernel

private theorem tail_0_1315 : ledger1315.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1315 : ledger1315.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1315 : ledger1315.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1315 : ledger1315.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1315 : ledger1315.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1315 : ledger1315.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1315 : ledger1315.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1315 : ledger1315.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1315 : ledger1315.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1315 : ledger1315.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1315 : ledger1315.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1315 : ledger1315.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1315 : ledger1315.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1315 : ledger1315.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1315 : ledger1315.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1315 : ledger1315.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1315 : ledger1315.searchHeader ranks1315=true :=
  ledger1315.header_of_parts ranks1315 checkedSlots1315
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1315.rawTestPair ranks1315 u)) pairs0_1315 pairs1_1315 pairs2_1315 pairs3_1315 pairs4_1315 pairs5_1315 pairs6_1315 pairs7_1315)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1315.tailWindow) tail_0_1315 tail_1_1315 tail_2_1315 tail_3_1315 tail_4_1315 tail_5_1315 tail_6_1315 tail_7_1315 tail_8_1315 tail_9_1315 tail_10_1315 tail_11_1315 tail_12_1315 tail_13_1315 tail_14_1315 tail_15_1315)

private def state1315_0000 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,1,3)],[0,1,2,5,6,7],490610688⟩

private theorem verified1315_0000 : state1315_0000.Tested ledger1315 ranks1315 :=
  by decide +kernel

private def state1315_0001 : PriceSearch.SearchPosition := ledger1315.rootPosition

private def saved1315_0001 : PriceSearch.Saved ledger1315 ranks1315 :=
  PriceSearch.Saved.insert state1315_0000 verified1315_0000 (
    PriceSearch.Saved.empty ledger1315 ranks1315)

private theorem verified1315_0001 : state1315_0001.Tested ledger1315 ranks1315 :=
  saved1315_0001.completes state1315_0001 (by decide +kernel)

theorem covered1315 : ledger1315.Certificate :=
  ledger1315.certificate_search ranks1315 checkedHeader1315 verified1315_0001

private theorem ordered_0_1247 : ledger1247.sortedSlot ranks1247 0=true :=
  by decide +kernel

private theorem ordered_1_1247 : ledger1247.sortedSlot ranks1247 1=true :=
  by decide +kernel

private theorem ordered_2_1247 : ledger1247.sortedSlot ranks1247 2=true :=
  by decide +kernel

private theorem ordered_3_1247 : ledger1247.sortedSlot ranks1247 3=true :=
  by decide +kernel

private theorem ordered_4_1247 : ledger1247.sortedSlot ranks1247 4=true :=
  by decide +kernel

private theorem ordered_5_1247 : ledger1247.sortedSlot ranks1247 5=true :=
  by decide +kernel

private theorem ordered_6_1247 : ledger1247.sortedSlot ranks1247 6=true :=
  by decide +kernel

private theorem ordered_7_1247 : ledger1247.sortedSlot ranks1247 7=true :=
  by decide +kernel

private theorem names_0_1247 : ledger1247.coveredSlot ranks1247 0=true :=
  by decide +kernel

private theorem names_1_1247 : ledger1247.coveredSlot ranks1247 1=true :=
  by decide +kernel

private theorem names_2_1247 : ledger1247.coveredSlot ranks1247 2=true :=
  by decide +kernel

private theorem names_3_1247 : ledger1247.coveredSlot ranks1247 3=true :=
  by decide +kernel

private theorem names_4_1247 : ledger1247.coveredSlot ranks1247 4=true :=
  by decide +kernel

private theorem names_5_1247 : ledger1247.coveredSlot ranks1247 5=true :=
  by decide +kernel

private theorem names_6_1247 : ledger1247.coveredSlot ranks1247 6=true :=
  by decide +kernel

private theorem names_7_1247 : ledger1247.coveredSlot ranks1247 7=true :=
  by decide +kernel

private theorem checkedSlots1247 : ledger1247.slotChecks ranks1247=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1247.sortedSlot ranks1247 u && ledger1247.coveredSlot ranks1247 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1247,names_0_1247⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1247,names_1_1247⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1247,names_2_1247⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1247,names_3_1247⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1247,names_4_1247⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1247,names_5_1247⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1247,names_6_1247⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1247,names_7_1247⟩)

private theorem pair0_1_1247 : ledger1247.rawTestPair ranks1247 0 1=true :=
  by decide +kernel

private theorem pair0_2_1247 : ledger1247.rawTestPair ranks1247 0 2=true :=
  by decide +kernel

private theorem pair0_3_1247 : ledger1247.rawTestPair ranks1247 0 3=true :=
  by decide +kernel

private theorem pair0_4_1247 : ledger1247.rawTestPair ranks1247 0 4=true :=
  by decide +kernel

private theorem pair0_5_1247 : ledger1247.rawTestPair ranks1247 0 5=true :=
  by decide +kernel

private theorem pair0_6_1247 : ledger1247.rawTestPair ranks1247 0 6=true :=
  by decide +kernel

private theorem pair0_7_1247 : ledger1247.rawTestPair ranks1247 0 7=true :=
  by decide +kernel

private theorem pairs0_1247 : (List.finRange 8).all (ledger1247.rawTestPair ranks1247 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1247.rawTestPair ranks1247 0)
    (by decide +kernel) pair0_1_1247 pair0_2_1247 pair0_3_1247 pair0_4_1247 pair0_5_1247 pair0_6_1247 pair0_7_1247

private theorem pairs1_1247 : (List.finRange 8).all (ledger1247.rawTestPair ranks1247 1)=true :=
  by decide +kernel

private theorem pairs2_1247 : (List.finRange 8).all (ledger1247.rawTestPair ranks1247 2)=true :=
  by decide +kernel

private theorem pairs3_1247 : (List.finRange 8).all (ledger1247.rawTestPair ranks1247 3)=true :=
  by decide +kernel

private theorem pairs4_1247 : (List.finRange 8).all (ledger1247.rawTestPair ranks1247 4)=true :=
  by decide +kernel

private theorem pairs5_1247 : (List.finRange 8).all (ledger1247.rawTestPair ranks1247 5)=true :=
  by decide +kernel

private theorem pairs6_1247 : (List.finRange 8).all (ledger1247.rawTestPair ranks1247 6)=true :=
  by decide +kernel

private theorem pairs7_1247 : (List.finRange 8).all (ledger1247.rawTestPair ranks1247 7)=true :=
  by decide +kernel

private theorem tail_0_1247 : ledger1247.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1247 : ledger1247.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1247 : ledger1247.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1247 : ledger1247.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1247 : ledger1247.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1247 : ledger1247.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1247 : ledger1247.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1247 : ledger1247.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1247 : ledger1247.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1247 : ledger1247.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1247 : ledger1247.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1247 : ledger1247.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1247 : ledger1247.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1247 : ledger1247.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1247 : ledger1247.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1247 : ledger1247.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1247 : ledger1247.searchHeader ranks1247=true :=
  ledger1247.header_of_parts ranks1247 checkedSlots1247
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1247.rawTestPair ranks1247 u)) pairs0_1247 pairs1_1247 pairs2_1247 pairs3_1247 pairs4_1247 pairs5_1247 pairs6_1247 pairs7_1247)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1247.tailWindow) tail_0_1247 tail_1_1247 tail_2_1247 tail_3_1247 tail_4_1247 tail_5_1247 tail_6_1247 tail_7_1247 tail_8_1247 tail_9_1247 tail_10_1247 tail_11_1247 tail_12_1247 tail_13_1247 tail_14_1247 tail_15_1247)

private def state1247_0000 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],255516672⟩

private theorem verified1247_0000 : state1247_0000.Tested ledger1247 ranks1247 :=
  by decide +kernel

private def state1247_0001 : PriceSearch.SearchPosition := ledger1247.rootPosition

private def saved1247_0001 : PriceSearch.Saved ledger1247 ranks1247 :=
  PriceSearch.Saved.insert state1247_0000 verified1247_0000 (
    PriceSearch.Saved.empty ledger1247 ranks1247)

private theorem verified1247_0001 : state1247_0001.Tested ledger1247 ranks1247 :=
  saved1247_0001.completes state1247_0001 (by decide +kernel)

theorem covered1247 : ledger1247.Certificate :=
  ledger1247.certificate_search ranks1247 checkedHeader1247 verified1247_0001

private theorem ordered_0_1246 : ledger1246.sortedSlot ranks1246 0=true :=
  by decide +kernel

private theorem ordered_1_1246 : ledger1246.sortedSlot ranks1246 1=true :=
  by decide +kernel

private theorem ordered_2_1246 : ledger1246.sortedSlot ranks1246 2=true :=
  by decide +kernel

private theorem ordered_3_1246 : ledger1246.sortedSlot ranks1246 3=true :=
  by decide +kernel

private theorem ordered_4_1246 : ledger1246.sortedSlot ranks1246 4=true :=
  by decide +kernel

private theorem ordered_5_1246 : ledger1246.sortedSlot ranks1246 5=true :=
  by decide +kernel

private theorem ordered_6_1246 : ledger1246.sortedSlot ranks1246 6=true :=
  by decide +kernel

private theorem ordered_7_1246 : ledger1246.sortedSlot ranks1246 7=true :=
  by decide +kernel

private theorem names_0_1246 : ledger1246.coveredSlot ranks1246 0=true :=
  by decide +kernel

private theorem names_1_1246 : ledger1246.coveredSlot ranks1246 1=true :=
  by decide +kernel

private theorem names_2_1246 : ledger1246.coveredSlot ranks1246 2=true :=
  by decide +kernel

private theorem names_3_1246 : ledger1246.coveredSlot ranks1246 3=true :=
  by decide +kernel

private theorem names_4_1246 : ledger1246.coveredSlot ranks1246 4=true :=
  by decide +kernel

private theorem names_5_1246 : ledger1246.coveredSlot ranks1246 5=true :=
  by decide +kernel

private theorem names_6_1246 : ledger1246.coveredSlot ranks1246 6=true :=
  by decide +kernel

private theorem names_7_1246 : ledger1246.coveredSlot ranks1246 7=true :=
  by decide +kernel

private theorem checkedSlots1246 : ledger1246.slotChecks ranks1246=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1246.sortedSlot ranks1246 u && ledger1246.coveredSlot ranks1246 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1246,names_0_1246⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1246,names_1_1246⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1246,names_2_1246⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1246,names_3_1246⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1246,names_4_1246⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1246,names_5_1246⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1246,names_6_1246⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1246,names_7_1246⟩)

private theorem pair0_2_1246 : ledger1246.rawTestPair ranks1246 0 2=true :=
  by decide +kernel

private theorem pair0_3_1246 : ledger1246.rawTestPair ranks1246 0 3=true :=
  by decide +kernel

private theorem pair0_4_1246 : ledger1246.rawTestPair ranks1246 0 4=true :=
  by decide +kernel

private theorem pair0_7_1246 : ledger1246.rawTestPair ranks1246 0 7=true :=
  by decide +kernel

private theorem pairs0_1246 : (List.finRange 8).all (ledger1246.rawTestPair ranks1246 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1246.rawTestPair ranks1246 0)
    (by decide +kernel) (by decide +kernel) pair0_2_1246 pair0_3_1246 pair0_4_1246 (by decide +kernel) (by decide +kernel) pair0_7_1246

private theorem pairs1_1246 : (List.finRange 8).all (ledger1246.rawTestPair ranks1246 1)=true :=
  by decide +kernel

private theorem pairs2_1246 : (List.finRange 8).all (ledger1246.rawTestPair ranks1246 2)=true :=
  by decide +kernel

private theorem pairs3_1246 : (List.finRange 8).all (ledger1246.rawTestPair ranks1246 3)=true :=
  by decide +kernel

private theorem pairs4_1246 : (List.finRange 8).all (ledger1246.rawTestPair ranks1246 4)=true :=
  by decide +kernel

private theorem pairs5_1246 : (List.finRange 8).all (ledger1246.rawTestPair ranks1246 5)=true :=
  by decide +kernel

private theorem pairs6_1246 : (List.finRange 8).all (ledger1246.rawTestPair ranks1246 6)=true :=
  by decide +kernel

private theorem pairs7_1246 : (List.finRange 8).all (ledger1246.rawTestPair ranks1246 7)=true :=
  by decide +kernel

private theorem tail_0_1246 : ledger1246.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1246 : ledger1246.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1246 : ledger1246.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1246 : ledger1246.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1246 : ledger1246.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1246 : ledger1246.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1246 : ledger1246.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1246 : ledger1246.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1246 : ledger1246.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1246 : ledger1246.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1246 : ledger1246.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1246 : ledger1246.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1246 : ledger1246.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1246 : ledger1246.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1246 : ledger1246.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1246 : ledger1246.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1246 : ledger1246.searchHeader ranks1246=true :=
  ledger1246.header_of_parts ranks1246 checkedSlots1246
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1246.rawTestPair ranks1246 u)) pairs0_1246 pairs1_1246 pairs2_1246 pairs3_1246 pairs4_1246 pairs5_1246 pairs6_1246 pairs7_1246)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1246.tailWindow) tail_0_1246 tail_1_1246 tail_2_1246 tail_3_1246 tail_4_1246 tail_5_1246 tail_6_1246 tail_7_1246 tail_8_1246 tail_9_1246 tail_10_1246 tail_11_1246 tail_12_1246 tail_13_1246 tail_14_1246 tail_15_1246)

private def state1246_0000 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,1,3)],[0,1,2,5,6,7],479305728⟩

private theorem verified1246_0000 : state1246_0000.Tested ledger1246 ranks1246 :=
  by decide +kernel

private def state1246_0001 : PriceSearch.SearchPosition := ledger1246.rootPosition

private def saved1246_0001 : PriceSearch.Saved ledger1246 ranks1246 :=
  PriceSearch.Saved.insert state1246_0000 verified1246_0000 (
    PriceSearch.Saved.empty ledger1246 ranks1246)

private theorem verified1246_0001 : state1246_0001.Tested ledger1246 ranks1246 :=
  saved1246_0001.completes state1246_0001 (by decide +kernel)

theorem covered1246 : ledger1246.Certificate :=
  ledger1246.certificate_search ranks1246 checkedHeader1246 verified1246_0001

end Levine.BookPair.PriceChecks
