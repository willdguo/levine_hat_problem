import Levine.BookPairPriceData.Part085
import Levine.BookPairPriceRankData.Part085
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8351 : ledger8351.sortedSlot ranks8351 0=true :=
  by decide +kernel

private theorem ordered_1_8351 : ledger8351.sortedSlot ranks8351 1=true :=
  by decide +kernel

private theorem ordered_2_8351 : ledger8351.sortedSlot ranks8351 2=true :=
  by decide +kernel

private theorem ordered_3_8351 : ledger8351.sortedSlot ranks8351 3=true :=
  by decide +kernel

private theorem ordered_4_8351 : ledger8351.sortedSlot ranks8351 4=true :=
  by decide +kernel

private theorem ordered_5_8351 : ledger8351.sortedSlot ranks8351 5=true :=
  by decide +kernel

private theorem ordered_6_8351 : ledger8351.sortedSlot ranks8351 6=true :=
  by decide +kernel

private theorem ordered_7_8351 : ledger8351.sortedSlot ranks8351 7=true :=
  by decide +kernel

private theorem names_0_8351 : ledger8351.coveredSlot ranks8351 0=true :=
  by decide +kernel

private theorem names_1_8351 : ledger8351.coveredSlot ranks8351 1=true :=
  by decide +kernel

private theorem names_2_8351 : ledger8351.coveredSlot ranks8351 2=true :=
  by decide +kernel

private theorem names_3_8351 : ledger8351.coveredSlot ranks8351 3=true :=
  by decide +kernel

private theorem names_4_8351 : ledger8351.coveredSlot ranks8351 4=true :=
  by decide +kernel

private theorem names_5_8351 : ledger8351.coveredSlot ranks8351 5=true :=
  by decide +kernel

private theorem names_6_8351 : ledger8351.coveredSlot ranks8351 6=true :=
  by decide +kernel

private theorem names_7_8351 : ledger8351.coveredSlot ranks8351 7=true :=
  by decide +kernel

private theorem checkedSlots8351 : ledger8351.slotChecks ranks8351=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8351.sortedSlot ranks8351 u && ledger8351.coveredSlot ranks8351 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8351,names_0_8351⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8351,names_1_8351⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8351,names_2_8351⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8351,names_3_8351⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8351,names_4_8351⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8351,names_5_8351⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8351,names_6_8351⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8351,names_7_8351⟩)

private theorem pair0_2_8351 : ledger8351.rawTestPair ranks8351 0 2=true :=
  by decide +kernel

private theorem pair0_4_8351 : ledger8351.rawTestPair ranks8351 0 4=true :=
  by decide +kernel

private theorem pair0_6_8351 : ledger8351.rawTestPair ranks8351 0 6=true :=
  by decide +kernel

private theorem pairs0_8351 : (List.finRange 8).all (ledger8351.rawTestPair ranks8351 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8351.rawTestPair ranks8351 0)
    (by decide +kernel) (by decide +kernel) pair0_2_8351 (by decide +kernel) pair0_4_8351 (by decide +kernel) pair0_6_8351 (by decide +kernel)

private theorem pairs1_8351 : (List.finRange 8).all (ledger8351.rawTestPair ranks8351 1)=true :=
  by decide +kernel

private theorem pairs2_8351 : (List.finRange 8).all (ledger8351.rawTestPair ranks8351 2)=true :=
  by decide +kernel

private theorem pairs3_8351 : (List.finRange 8).all (ledger8351.rawTestPair ranks8351 3)=true :=
  by decide +kernel

private theorem pairs4_8351 : (List.finRange 8).all (ledger8351.rawTestPair ranks8351 4)=true :=
  by decide +kernel

private theorem pairs5_8351 : (List.finRange 8).all (ledger8351.rawTestPair ranks8351 5)=true :=
  by decide +kernel

private theorem pairs6_8351 : (List.finRange 8).all (ledger8351.rawTestPair ranks8351 6)=true :=
  by decide +kernel

private theorem pairs7_8351 : (List.finRange 8).all (ledger8351.rawTestPair ranks8351 7)=true :=
  by decide +kernel

private theorem tail_0_8351 : ledger8351.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8351 : ledger8351.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8351 : ledger8351.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8351 : ledger8351.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8351 : ledger8351.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8351 : ledger8351.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8351 : ledger8351.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8351 : ledger8351.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8351 : ledger8351.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8351 : ledger8351.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8351 : ledger8351.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8351 : ledger8351.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8351 : ledger8351.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8351 : ledger8351.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8351 : ledger8351.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8351 : ledger8351.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8351 : ledger8351.searchHeader ranks8351=true :=
  ledger8351.header_of_parts ranks8351 checkedSlots8351
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8351.rawTestPair ranks8351 u)) pairs0_8351 pairs1_8351 pairs2_8351 pairs3_8351 pairs4_8351 pairs5_8351 pairs6_8351 pairs7_8351)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8351.tailWindow) tail_0_8351 tail_1_8351 tail_2_8351 tail_3_8351 tail_4_8351 tail_5_8351 tail_6_8351 tail_7_8351 tail_8_8351 tail_9_8351 tail_10_8351 tail_11_8351 tail_12_8351 tail_13_8351 tail_14_8351 tail_15_8351)

theorem covered8351 : ledger8351.Certificate :=
  ledger8351.certificate_search ranks8351 checkedHeader8351 (by decide +kernel)

private theorem ordered_0_8367 : ledger8367.sortedSlot ranks8367 0=true :=
  by decide +kernel

private theorem ordered_1_8367 : ledger8367.sortedSlot ranks8367 1=true :=
  by decide +kernel

private theorem ordered_2_8367 : ledger8367.sortedSlot ranks8367 2=true :=
  by decide +kernel

private theorem ordered_3_8367 : ledger8367.sortedSlot ranks8367 3=true :=
  by decide +kernel

private theorem ordered_4_8367 : ledger8367.sortedSlot ranks8367 4=true :=
  by decide +kernel

private theorem ordered_5_8367 : ledger8367.sortedSlot ranks8367 5=true :=
  by decide +kernel

private theorem ordered_6_8367 : ledger8367.sortedSlot ranks8367 6=true :=
  by decide +kernel

private theorem ordered_7_8367 : ledger8367.sortedSlot ranks8367 7=true :=
  by decide +kernel

private theorem names_0_8367 : ledger8367.coveredSlot ranks8367 0=true :=
  by decide +kernel

private theorem names_1_8367 : ledger8367.coveredSlot ranks8367 1=true :=
  by decide +kernel

private theorem names_2_8367 : ledger8367.coveredSlot ranks8367 2=true :=
  by decide +kernel

private theorem names_3_8367 : ledger8367.coveredSlot ranks8367 3=true :=
  by decide +kernel

private theorem names_4_8367 : ledger8367.coveredSlot ranks8367 4=true :=
  by decide +kernel

private theorem names_5_8367 : ledger8367.coveredSlot ranks8367 5=true :=
  by decide +kernel

private theorem names_6_8367 : ledger8367.coveredSlot ranks8367 6=true :=
  by decide +kernel

private theorem names_7_8367 : ledger8367.coveredSlot ranks8367 7=true :=
  by decide +kernel

private theorem checkedSlots8367 : ledger8367.slotChecks ranks8367=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8367.sortedSlot ranks8367 u && ledger8367.coveredSlot ranks8367 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8367,names_0_8367⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8367,names_1_8367⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8367,names_2_8367⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8367,names_3_8367⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8367,names_4_8367⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8367,names_5_8367⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8367,names_6_8367⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8367,names_7_8367⟩)

private theorem pair0_1_8367 : ledger8367.rawTestPair ranks8367 0 1=true :=
  by decide +kernel

private theorem pair0_2_8367 : ledger8367.rawTestPair ranks8367 0 2=true :=
  by decide +kernel

private theorem pair0_3_8367 : ledger8367.rawTestPair ranks8367 0 3=true :=
  by decide +kernel

private theorem pair0_4_8367 : ledger8367.rawTestPair ranks8367 0 4=true :=
  by decide +kernel

private theorem pair0_5_8367 : ledger8367.rawTestPair ranks8367 0 5=true :=
  by decide +kernel

private theorem pair0_6_8367 : ledger8367.rawTestPair ranks8367 0 6=true :=
  by decide +kernel

private theorem pair0_7_8367 : ledger8367.rawTestPair ranks8367 0 7=true :=
  by decide +kernel

private theorem pairs0_8367 : (List.finRange 8).all (ledger8367.rawTestPair ranks8367 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8367.rawTestPair ranks8367 0)
    (by decide +kernel) pair0_1_8367 pair0_2_8367 pair0_3_8367 pair0_4_8367 pair0_5_8367 pair0_6_8367 pair0_7_8367

private theorem pairs1_8367 : (List.finRange 8).all (ledger8367.rawTestPair ranks8367 1)=true :=
  by decide +kernel

private theorem pairs2_8367 : (List.finRange 8).all (ledger8367.rawTestPair ranks8367 2)=true :=
  by decide +kernel

private theorem pairs3_8367 : (List.finRange 8).all (ledger8367.rawTestPair ranks8367 3)=true :=
  by decide +kernel

private theorem pairs4_8367 : (List.finRange 8).all (ledger8367.rawTestPair ranks8367 4)=true :=
  by decide +kernel

private theorem pairs5_8367 : (List.finRange 8).all (ledger8367.rawTestPair ranks8367 5)=true :=
  by decide +kernel

private theorem pairs6_8367 : (List.finRange 8).all (ledger8367.rawTestPair ranks8367 6)=true :=
  by decide +kernel

private theorem pairs7_8367 : (List.finRange 8).all (ledger8367.rawTestPair ranks8367 7)=true :=
  by decide +kernel

private theorem tail_0_8367 : ledger8367.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8367 : ledger8367.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8367 : ledger8367.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8367 : ledger8367.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8367 : ledger8367.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8367 : ledger8367.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8367 : ledger8367.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8367 : ledger8367.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8367 : ledger8367.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8367 : ledger8367.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8367 : ledger8367.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8367 : ledger8367.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8367 : ledger8367.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8367 : ledger8367.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8367 : ledger8367.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8367 : ledger8367.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8367 : ledger8367.searchHeader ranks8367=true :=
  ledger8367.header_of_parts ranks8367 checkedSlots8367
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8367.rawTestPair ranks8367 u)) pairs0_8367 pairs1_8367 pairs2_8367 pairs3_8367 pairs4_8367 pairs5_8367 pairs6_8367 pairs7_8367)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8367.tailWindow) tail_0_8367 tail_1_8367 tail_2_8367 tail_3_8367 tail_4_8367 tail_5_8367 tail_6_8367 tail_7_8367 tail_8_8367 tail_9_8367 tail_10_8367 tail_11_8367 tail_12_8367 tail_13_8367 tail_14_8367 tail_15_8367)

theorem covered8367 : ledger8367.Certificate :=
  ledger8367.certificate_search ranks8367 checkedHeader8367 (by decide +kernel)

private theorem ordered_0_8353 : ledger8353.sortedSlot ranks8353 0=true :=
  by decide +kernel

private theorem ordered_1_8353 : ledger8353.sortedSlot ranks8353 1=true :=
  by decide +kernel

private theorem ordered_2_8353 : ledger8353.sortedSlot ranks8353 2=true :=
  by decide +kernel

private theorem ordered_3_8353 : ledger8353.sortedSlot ranks8353 3=true :=
  by decide +kernel

private theorem ordered_4_8353 : ledger8353.sortedSlot ranks8353 4=true :=
  by decide +kernel

private theorem ordered_5_8353 : ledger8353.sortedSlot ranks8353 5=true :=
  by decide +kernel

private theorem ordered_6_8353 : ledger8353.sortedSlot ranks8353 6=true :=
  by decide +kernel

private theorem ordered_7_8353 : ledger8353.sortedSlot ranks8353 7=true :=
  by decide +kernel

private theorem names_0_8353 : ledger8353.coveredSlot ranks8353 0=true :=
  by decide +kernel

private theorem names_1_8353 : ledger8353.coveredSlot ranks8353 1=true :=
  by decide +kernel

private theorem names_2_8353 : ledger8353.coveredSlot ranks8353 2=true :=
  by decide +kernel

private theorem names_3_8353 : ledger8353.coveredSlot ranks8353 3=true :=
  by decide +kernel

private theorem names_4_8353 : ledger8353.coveredSlot ranks8353 4=true :=
  by decide +kernel

private theorem names_5_8353 : ledger8353.coveredSlot ranks8353 5=true :=
  by decide +kernel

private theorem names_6_8353 : ledger8353.coveredSlot ranks8353 6=true :=
  by decide +kernel

private theorem names_7_8353 : ledger8353.coveredSlot ranks8353 7=true :=
  by decide +kernel

private theorem checkedSlots8353 : ledger8353.slotChecks ranks8353=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8353.sortedSlot ranks8353 u && ledger8353.coveredSlot ranks8353 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8353,names_0_8353⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8353,names_1_8353⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8353,names_2_8353⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8353,names_3_8353⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8353,names_4_8353⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8353,names_5_8353⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8353,names_6_8353⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8353,names_7_8353⟩)

private theorem pair0_1_8353 : ledger8353.rawTestPair ranks8353 0 1=true :=
  by decide +kernel

private theorem pair0_2_8353 : ledger8353.rawTestPair ranks8353 0 2=true :=
  by decide +kernel

private theorem pair0_3_8353 : ledger8353.rawTestPair ranks8353 0 3=true :=
  by decide +kernel

private theorem pair0_4_8353 : ledger8353.rawTestPair ranks8353 0 4=true :=
  by decide +kernel

private theorem pair0_5_8353 : ledger8353.rawTestPair ranks8353 0 5=true :=
  by decide +kernel

private theorem pair0_6_8353 : ledger8353.rawTestPair ranks8353 0 6=true :=
  by decide +kernel

private theorem pair0_7_8353 : ledger8353.rawTestPair ranks8353 0 7=true :=
  by decide +kernel

private theorem pairs0_8353 : (List.finRange 8).all (ledger8353.rawTestPair ranks8353 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8353.rawTestPair ranks8353 0)
    (by decide +kernel) pair0_1_8353 pair0_2_8353 pair0_3_8353 pair0_4_8353 pair0_5_8353 pair0_6_8353 pair0_7_8353

private theorem pairs1_8353 : (List.finRange 8).all (ledger8353.rawTestPair ranks8353 1)=true :=
  by decide +kernel

private theorem pairs2_8353 : (List.finRange 8).all (ledger8353.rawTestPair ranks8353 2)=true :=
  by decide +kernel

private theorem pairs3_8353 : (List.finRange 8).all (ledger8353.rawTestPair ranks8353 3)=true :=
  by decide +kernel

private theorem pairs4_8353 : (List.finRange 8).all (ledger8353.rawTestPair ranks8353 4)=true :=
  by decide +kernel

private theorem pairs5_8353 : (List.finRange 8).all (ledger8353.rawTestPair ranks8353 5)=true :=
  by decide +kernel

private theorem pairs6_8353 : (List.finRange 8).all (ledger8353.rawTestPair ranks8353 6)=true :=
  by decide +kernel

private theorem pairs7_8353 : (List.finRange 8).all (ledger8353.rawTestPair ranks8353 7)=true :=
  by decide +kernel

private theorem tail_0_8353 : ledger8353.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8353 : ledger8353.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8353 : ledger8353.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8353 : ledger8353.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8353 : ledger8353.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8353 : ledger8353.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8353 : ledger8353.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8353 : ledger8353.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8353 : ledger8353.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8353 : ledger8353.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8353 : ledger8353.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8353 : ledger8353.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8353 : ledger8353.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8353 : ledger8353.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8353 : ledger8353.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8353 : ledger8353.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8353 : ledger8353.searchHeader ranks8353=true :=
  ledger8353.header_of_parts ranks8353 checkedSlots8353
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8353.rawTestPair ranks8353 u)) pairs0_8353 pairs1_8353 pairs2_8353 pairs3_8353 pairs4_8353 pairs5_8353 pairs6_8353 pairs7_8353)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8353.tailWindow) tail_0_8353 tail_1_8353 tail_2_8353 tail_3_8353 tail_4_8353 tail_5_8353 tail_6_8353 tail_7_8353 tail_8_8353 tail_9_8353 tail_10_8353 tail_11_8353 tail_12_8353 tail_13_8353 tail_14_8353 tail_15_8353)

theorem covered8353 : ledger8353.Certificate :=
  ledger8353.certificate_search ranks8353 checkedHeader8353 (by decide +kernel)

private theorem ordered_0_8366 : ledger8366.sortedSlot ranks8366 0=true :=
  by decide +kernel

private theorem ordered_1_8366 : ledger8366.sortedSlot ranks8366 1=true :=
  by decide +kernel

private theorem ordered_2_8366 : ledger8366.sortedSlot ranks8366 2=true :=
  by decide +kernel

private theorem ordered_3_8366 : ledger8366.sortedSlot ranks8366 3=true :=
  by decide +kernel

private theorem ordered_4_8366 : ledger8366.sortedSlot ranks8366 4=true :=
  by decide +kernel

private theorem ordered_5_8366 : ledger8366.sortedSlot ranks8366 5=true :=
  by decide +kernel

private theorem ordered_6_8366 : ledger8366.sortedSlot ranks8366 6=true :=
  by decide +kernel

private theorem ordered_7_8366 : ledger8366.sortedSlot ranks8366 7=true :=
  by decide +kernel

private theorem names_0_8366 : ledger8366.coveredSlot ranks8366 0=true :=
  by decide +kernel

private theorem names_1_8366 : ledger8366.coveredSlot ranks8366 1=true :=
  by decide +kernel

private theorem names_2_8366 : ledger8366.coveredSlot ranks8366 2=true :=
  by decide +kernel

private theorem names_3_8366 : ledger8366.coveredSlot ranks8366 3=true :=
  by decide +kernel

private theorem names_4_8366 : ledger8366.coveredSlot ranks8366 4=true :=
  by decide +kernel

private theorem names_5_8366 : ledger8366.coveredSlot ranks8366 5=true :=
  by decide +kernel

private theorem names_6_8366 : ledger8366.coveredSlot ranks8366 6=true :=
  by decide +kernel

private theorem names_7_8366 : ledger8366.coveredSlot ranks8366 7=true :=
  by decide +kernel

private theorem checkedSlots8366 : ledger8366.slotChecks ranks8366=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8366.sortedSlot ranks8366 u && ledger8366.coveredSlot ranks8366 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8366,names_0_8366⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8366,names_1_8366⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8366,names_2_8366⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8366,names_3_8366⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8366,names_4_8366⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8366,names_5_8366⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8366,names_6_8366⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8366,names_7_8366⟩)

private theorem pair0_2_8366 : ledger8366.rawTestPair ranks8366 0 2=true :=
  by decide +kernel

private theorem pair0_3_8366 : ledger8366.rawTestPair ranks8366 0 3=true :=
  by decide +kernel

private theorem pair0_4_8366 : ledger8366.rawTestPair ranks8366 0 4=true :=
  by decide +kernel

private theorem pair0_5_8366 : ledger8366.rawTestPair ranks8366 0 5=true :=
  by decide +kernel

private theorem pair0_6_8366 : ledger8366.rawTestPair ranks8366 0 6=true :=
  by decide +kernel

private theorem pair0_7_8366 : ledger8366.rawTestPair ranks8366 0 7=true :=
  by decide +kernel

private theorem pairs0_8366 : (List.finRange 8).all (ledger8366.rawTestPair ranks8366 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8366.rawTestPair ranks8366 0)
    (by decide +kernel) (by decide +kernel) pair0_2_8366 pair0_3_8366 pair0_4_8366 pair0_5_8366 pair0_6_8366 pair0_7_8366

private theorem pairs1_8366 : (List.finRange 8).all (ledger8366.rawTestPair ranks8366 1)=true :=
  by decide +kernel

private theorem pairs2_8366 : (List.finRange 8).all (ledger8366.rawTestPair ranks8366 2)=true :=
  by decide +kernel

private theorem pairs3_8366 : (List.finRange 8).all (ledger8366.rawTestPair ranks8366 3)=true :=
  by decide +kernel

private theorem pairs4_8366 : (List.finRange 8).all (ledger8366.rawTestPair ranks8366 4)=true :=
  by decide +kernel

private theorem pairs5_8366 : (List.finRange 8).all (ledger8366.rawTestPair ranks8366 5)=true :=
  by decide +kernel

private theorem pairs6_8366 : (List.finRange 8).all (ledger8366.rawTestPair ranks8366 6)=true :=
  by decide +kernel

private theorem pairs7_8366 : (List.finRange 8).all (ledger8366.rawTestPair ranks8366 7)=true :=
  by decide +kernel

private theorem tail_0_8366 : ledger8366.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8366 : ledger8366.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8366 : ledger8366.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8366 : ledger8366.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8366 : ledger8366.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8366 : ledger8366.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8366 : ledger8366.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8366 : ledger8366.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8366 : ledger8366.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8366 : ledger8366.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8366 : ledger8366.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8366 : ledger8366.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8366 : ledger8366.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8366 : ledger8366.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8366 : ledger8366.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8366 : ledger8366.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8366 : ledger8366.searchHeader ranks8366=true :=
  ledger8366.header_of_parts ranks8366 checkedSlots8366
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8366.rawTestPair ranks8366 u)) pairs0_8366 pairs1_8366 pairs2_8366 pairs3_8366 pairs4_8366 pairs5_8366 pairs6_8366 pairs7_8366)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8366.tailWindow) tail_0_8366 tail_1_8366 tail_2_8366 tail_3_8366 tail_4_8366 tail_5_8366 tail_6_8366 tail_7_8366 tail_8_8366 tail_9_8366 tail_10_8366 tail_11_8366 tail_12_8366 tail_13_8366 tail_14_8366 tail_15_8366)

theorem covered8366 : ledger8366.Certificate :=
  ledger8366.certificate_search ranks8366 checkedHeader8366 (by decide +kernel)

private theorem ordered_0_8369 : ledger8369.sortedSlot ranks8369 0=true :=
  by decide +kernel

private theorem ordered_1_8369 : ledger8369.sortedSlot ranks8369 1=true :=
  by decide +kernel

private theorem ordered_2_8369 : ledger8369.sortedSlot ranks8369 2=true :=
  by decide +kernel

private theorem ordered_3_8369 : ledger8369.sortedSlot ranks8369 3=true :=
  by decide +kernel

private theorem ordered_4_8369 : ledger8369.sortedSlot ranks8369 4=true :=
  by decide +kernel

private theorem ordered_5_8369 : ledger8369.sortedSlot ranks8369 5=true :=
  by decide +kernel

private theorem ordered_6_8369 : ledger8369.sortedSlot ranks8369 6=true :=
  by decide +kernel

private theorem ordered_7_8369 : ledger8369.sortedSlot ranks8369 7=true :=
  by decide +kernel

private theorem names_0_8369 : ledger8369.coveredSlot ranks8369 0=true :=
  by decide +kernel

private theorem names_1_8369 : ledger8369.coveredSlot ranks8369 1=true :=
  by decide +kernel

private theorem names_2_8369 : ledger8369.coveredSlot ranks8369 2=true :=
  by decide +kernel

private theorem names_3_8369 : ledger8369.coveredSlot ranks8369 3=true :=
  by decide +kernel

private theorem names_4_8369 : ledger8369.coveredSlot ranks8369 4=true :=
  by decide +kernel

private theorem names_5_8369 : ledger8369.coveredSlot ranks8369 5=true :=
  by decide +kernel

private theorem names_6_8369 : ledger8369.coveredSlot ranks8369 6=true :=
  by decide +kernel

private theorem names_7_8369 : ledger8369.coveredSlot ranks8369 7=true :=
  by decide +kernel

private theorem checkedSlots8369 : ledger8369.slotChecks ranks8369=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8369.sortedSlot ranks8369 u && ledger8369.coveredSlot ranks8369 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8369,names_0_8369⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8369,names_1_8369⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8369,names_2_8369⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8369,names_3_8369⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8369,names_4_8369⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8369,names_5_8369⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8369,names_6_8369⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8369,names_7_8369⟩)

private theorem pair0_1_8369 : ledger8369.rawTestPair ranks8369 0 1=true :=
  by decide +kernel

private theorem pair0_2_8369 : ledger8369.rawTestPair ranks8369 0 2=true :=
  by decide +kernel

private theorem pair0_3_8369 : ledger8369.rawTestPair ranks8369 0 3=true :=
  by decide +kernel

private theorem pair0_4_8369 : ledger8369.rawTestPair ranks8369 0 4=true :=
  by decide +kernel

private theorem pair0_5_8369 : ledger8369.rawTestPair ranks8369 0 5=true :=
  by decide +kernel

private theorem pair0_6_8369 : ledger8369.rawTestPair ranks8369 0 6=true :=
  by decide +kernel

private theorem pair0_7_8369 : ledger8369.rawTestPair ranks8369 0 7=true :=
  by decide +kernel

private theorem pairs0_8369 : (List.finRange 8).all (ledger8369.rawTestPair ranks8369 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8369.rawTestPair ranks8369 0)
    (by decide +kernel) pair0_1_8369 pair0_2_8369 pair0_3_8369 pair0_4_8369 pair0_5_8369 pair0_6_8369 pair0_7_8369

private theorem pairs1_8369 : (List.finRange 8).all (ledger8369.rawTestPair ranks8369 1)=true :=
  by decide +kernel

private theorem pairs2_8369 : (List.finRange 8).all (ledger8369.rawTestPair ranks8369 2)=true :=
  by decide +kernel

private theorem pairs3_8369 : (List.finRange 8).all (ledger8369.rawTestPair ranks8369 3)=true :=
  by decide +kernel

private theorem pairs4_8369 : (List.finRange 8).all (ledger8369.rawTestPair ranks8369 4)=true :=
  by decide +kernel

private theorem pairs5_8369 : (List.finRange 8).all (ledger8369.rawTestPair ranks8369 5)=true :=
  by decide +kernel

private theorem pairs6_8369 : (List.finRange 8).all (ledger8369.rawTestPair ranks8369 6)=true :=
  by decide +kernel

private theorem pairs7_8369 : (List.finRange 8).all (ledger8369.rawTestPair ranks8369 7)=true :=
  by decide +kernel

private theorem tail_0_8369 : ledger8369.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8369 : ledger8369.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8369 : ledger8369.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8369 : ledger8369.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8369 : ledger8369.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8369 : ledger8369.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8369 : ledger8369.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8369 : ledger8369.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8369 : ledger8369.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8369 : ledger8369.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8369 : ledger8369.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8369 : ledger8369.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8369 : ledger8369.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8369 : ledger8369.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8369 : ledger8369.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8369 : ledger8369.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8369 : ledger8369.searchHeader ranks8369=true :=
  ledger8369.header_of_parts ranks8369 checkedSlots8369
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8369.rawTestPair ranks8369 u)) pairs0_8369 pairs1_8369 pairs2_8369 pairs3_8369 pairs4_8369 pairs5_8369 pairs6_8369 pairs7_8369)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8369.tailWindow) tail_0_8369 tail_1_8369 tail_2_8369 tail_3_8369 tail_4_8369 tail_5_8369 tail_6_8369 tail_7_8369 tail_8_8369 tail_9_8369 tail_10_8369 tail_11_8369 tail_12_8369 tail_13_8369 tail_14_8369 tail_15_8369)

theorem covered8369 : ledger8369.Certificate :=
  ledger8369.certificate_search ranks8369 checkedHeader8369 (by decide +kernel)

private theorem ordered_0_8363 : ledger8363.sortedSlot ranks8363 0=true :=
  by decide +kernel

private theorem ordered_1_8363 : ledger8363.sortedSlot ranks8363 1=true :=
  by decide +kernel

private theorem ordered_2_8363 : ledger8363.sortedSlot ranks8363 2=true :=
  by decide +kernel

private theorem ordered_3_8363 : ledger8363.sortedSlot ranks8363 3=true :=
  by decide +kernel

private theorem ordered_4_8363 : ledger8363.sortedSlot ranks8363 4=true :=
  by decide +kernel

private theorem ordered_5_8363 : ledger8363.sortedSlot ranks8363 5=true :=
  by decide +kernel

private theorem ordered_6_8363 : ledger8363.sortedSlot ranks8363 6=true :=
  by decide +kernel

private theorem ordered_7_8363 : ledger8363.sortedSlot ranks8363 7=true :=
  by decide +kernel

private theorem names_0_8363 : ledger8363.coveredSlot ranks8363 0=true :=
  by decide +kernel

private theorem names_1_8363 : ledger8363.coveredSlot ranks8363 1=true :=
  by decide +kernel

private theorem names_2_8363 : ledger8363.coveredSlot ranks8363 2=true :=
  by decide +kernel

private theorem names_3_8363 : ledger8363.coveredSlot ranks8363 3=true :=
  by decide +kernel

private theorem names_4_8363 : ledger8363.coveredSlot ranks8363 4=true :=
  by decide +kernel

private theorem names_5_8363 : ledger8363.coveredSlot ranks8363 5=true :=
  by decide +kernel

private theorem names_6_8363 : ledger8363.coveredSlot ranks8363 6=true :=
  by decide +kernel

private theorem names_7_8363 : ledger8363.coveredSlot ranks8363 7=true :=
  by decide +kernel

private theorem checkedSlots8363 : ledger8363.slotChecks ranks8363=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8363.sortedSlot ranks8363 u && ledger8363.coveredSlot ranks8363 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8363,names_0_8363⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8363,names_1_8363⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8363,names_2_8363⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8363,names_3_8363⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8363,names_4_8363⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8363,names_5_8363⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8363,names_6_8363⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8363,names_7_8363⟩)

private theorem pair0_1_8363 : ledger8363.rawTestPair ranks8363 0 1=true :=
  by decide +kernel

private theorem pair0_2_8363 : ledger8363.rawTestPair ranks8363 0 2=true :=
  by decide +kernel

private theorem pair0_3_8363 : ledger8363.rawTestPair ranks8363 0 3=true :=
  by decide +kernel

private theorem pair0_4_8363 : ledger8363.rawTestPair ranks8363 0 4=true :=
  by decide +kernel

private theorem pair0_5_8363 : ledger8363.rawTestPair ranks8363 0 5=true :=
  by decide +kernel

private theorem pair0_6_8363 : ledger8363.rawTestPair ranks8363 0 6=true :=
  by decide +kernel

private theorem pair0_7_8363 : ledger8363.rawTestPair ranks8363 0 7=true :=
  by decide +kernel

private theorem pairs0_8363 : (List.finRange 8).all (ledger8363.rawTestPair ranks8363 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8363.rawTestPair ranks8363 0)
    (by decide +kernel) pair0_1_8363 pair0_2_8363 pair0_3_8363 pair0_4_8363 pair0_5_8363 pair0_6_8363 pair0_7_8363

private theorem pairs1_8363 : (List.finRange 8).all (ledger8363.rawTestPair ranks8363 1)=true :=
  by decide +kernel

private theorem pairs2_8363 : (List.finRange 8).all (ledger8363.rawTestPair ranks8363 2)=true :=
  by decide +kernel

private theorem pairs3_8363 : (List.finRange 8).all (ledger8363.rawTestPair ranks8363 3)=true :=
  by decide +kernel

private theorem pairs4_8363 : (List.finRange 8).all (ledger8363.rawTestPair ranks8363 4)=true :=
  by decide +kernel

private theorem pairs5_8363 : (List.finRange 8).all (ledger8363.rawTestPair ranks8363 5)=true :=
  by decide +kernel

private theorem pairs6_8363 : (List.finRange 8).all (ledger8363.rawTestPair ranks8363 6)=true :=
  by decide +kernel

private theorem pairs7_8363 : (List.finRange 8).all (ledger8363.rawTestPair ranks8363 7)=true :=
  by decide +kernel

private theorem tail_0_8363 : ledger8363.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8363 : ledger8363.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8363 : ledger8363.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8363 : ledger8363.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8363 : ledger8363.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8363 : ledger8363.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8363 : ledger8363.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8363 : ledger8363.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8363 : ledger8363.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8363 : ledger8363.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8363 : ledger8363.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8363 : ledger8363.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8363 : ledger8363.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8363 : ledger8363.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8363 : ledger8363.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8363 : ledger8363.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8363 : ledger8363.searchHeader ranks8363=true :=
  ledger8363.header_of_parts ranks8363 checkedSlots8363
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8363.rawTestPair ranks8363 u)) pairs0_8363 pairs1_8363 pairs2_8363 pairs3_8363 pairs4_8363 pairs5_8363 pairs6_8363 pairs7_8363)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8363.tailWindow) tail_0_8363 tail_1_8363 tail_2_8363 tail_3_8363 tail_4_8363 tail_5_8363 tail_6_8363 tail_7_8363 tail_8_8363 tail_9_8363 tail_10_8363 tail_11_8363 tail_12_8363 tail_13_8363 tail_14_8363 tail_15_8363)

private def state8363_0000 : PriceSearch.SearchPosition := ledger8363.rootPosition

private theorem verified8363_0000 : state8363_0000.Tested ledger8363 ranks8363 :=
  by decide +kernel

theorem covered8363 : ledger8363.Certificate :=
  ledger8363.certificate_search ranks8363 checkedHeader8363 verified8363_0000

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8359 : ledger8359.sortedSlot ranks8359 0=true :=
  by decide +kernel

private theorem ordered_1_8359 : ledger8359.sortedSlot ranks8359 1=true :=
  by decide +kernel

private theorem ordered_2_8359 : ledger8359.sortedSlot ranks8359 2=true :=
  by decide +kernel

private theorem ordered_3_8359 : ledger8359.sortedSlot ranks8359 3=true :=
  by decide +kernel

private theorem ordered_4_8359 : ledger8359.sortedSlot ranks8359 4=true :=
  by decide +kernel

private theorem ordered_5_8359 : ledger8359.sortedSlot ranks8359 5=true :=
  by decide +kernel

private theorem ordered_6_8359 : ledger8359.sortedSlot ranks8359 6=true :=
  by decide +kernel

private theorem ordered_7_8359 : ledger8359.sortedSlot ranks8359 7=true :=
  by decide +kernel

private theorem names_0_8359 : ledger8359.coveredSlot ranks8359 0=true :=
  by decide +kernel

private theorem names_1_8359 : ledger8359.coveredSlot ranks8359 1=true :=
  by decide +kernel

private theorem names_2_8359 : ledger8359.coveredSlot ranks8359 2=true :=
  by decide +kernel

private theorem names_3_8359 : ledger8359.coveredSlot ranks8359 3=true :=
  by decide +kernel

private theorem names_4_8359 : ledger8359.coveredSlot ranks8359 4=true :=
  by decide +kernel

private theorem names_5_8359 : ledger8359.coveredSlot ranks8359 5=true :=
  by decide +kernel

private theorem names_6_8359 : ledger8359.coveredSlot ranks8359 6=true :=
  by decide +kernel

private theorem names_7_8359 : ledger8359.coveredSlot ranks8359 7=true :=
  by decide +kernel

private theorem checkedSlots8359 : ledger8359.slotChecks ranks8359=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8359.sortedSlot ranks8359 u && ledger8359.coveredSlot ranks8359 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8359,names_0_8359⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8359,names_1_8359⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8359,names_2_8359⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8359,names_3_8359⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8359,names_4_8359⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8359,names_5_8359⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8359,names_6_8359⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8359,names_7_8359⟩)

private theorem pair0_1_8359 : ledger8359.rawTestPair ranks8359 0 1=true :=
  by decide +kernel

private theorem pair0_2_8359 : ledger8359.rawTestPair ranks8359 0 2=true :=
  by decide +kernel

private theorem pair0_3_8359 : ledger8359.rawTestPair ranks8359 0 3=true :=
  by decide +kernel

private theorem pair0_4_8359 : ledger8359.rawTestPair ranks8359 0 4=true :=
  by decide +kernel

private theorem pair0_5_8359 : ledger8359.rawTestPair ranks8359 0 5=true :=
  by decide +kernel

private theorem pair0_6_8359 : ledger8359.rawTestPair ranks8359 0 6=true :=
  by decide +kernel

private theorem pair0_7_8359 : ledger8359.rawTestPair ranks8359 0 7=true :=
  by decide +kernel

private theorem pairs0_8359 : (List.finRange 8).all (ledger8359.rawTestPair ranks8359 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8359.rawTestPair ranks8359 0)
    (by decide +kernel) pair0_1_8359 pair0_2_8359 pair0_3_8359 pair0_4_8359 pair0_5_8359 pair0_6_8359 pair0_7_8359

private theorem pairs1_8359 : (List.finRange 8).all (ledger8359.rawTestPair ranks8359 1)=true :=
  by decide +kernel

private theorem pairs2_8359 : (List.finRange 8).all (ledger8359.rawTestPair ranks8359 2)=true :=
  by decide +kernel

private theorem pairs3_8359 : (List.finRange 8).all (ledger8359.rawTestPair ranks8359 3)=true :=
  by decide +kernel

private theorem pairs4_8359 : (List.finRange 8).all (ledger8359.rawTestPair ranks8359 4)=true :=
  by decide +kernel

private theorem pairs5_8359 : (List.finRange 8).all (ledger8359.rawTestPair ranks8359 5)=true :=
  by decide +kernel

private theorem pairs6_8359 : (List.finRange 8).all (ledger8359.rawTestPair ranks8359 6)=true :=
  by decide +kernel

private theorem pairs7_8359 : (List.finRange 8).all (ledger8359.rawTestPair ranks8359 7)=true :=
  by decide +kernel

private theorem tail_0_8359 : ledger8359.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8359 : ledger8359.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8359 : ledger8359.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8359 : ledger8359.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8359 : ledger8359.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8359 : ledger8359.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8359 : ledger8359.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8359 : ledger8359.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8359 : ledger8359.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8359 : ledger8359.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8359 : ledger8359.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8359 : ledger8359.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8359 : ledger8359.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8359 : ledger8359.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8359 : ledger8359.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8359 : ledger8359.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8359 : ledger8359.searchHeader ranks8359=true :=
  ledger8359.header_of_parts ranks8359 checkedSlots8359
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8359.rawTestPair ranks8359 u)) pairs0_8359 pairs1_8359 pairs2_8359 pairs3_8359 pairs4_8359 pairs5_8359 pairs6_8359 pairs7_8359)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8359.tailWindow) tail_0_8359 tail_1_8359 tail_2_8359 tail_3_8359 tail_4_8359 tail_5_8359 tail_6_8359 tail_7_8359 tail_8_8359 tail_9_8359 tail_10_8359 tail_11_8359 tail_12_8359 tail_13_8359 tail_14_8359 tail_15_8359)

private def state8359_0000 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,0,3)],[0,1,3,4,6,7],484319232⟩

private theorem verified8359_0000 : state8359_0000.Tested ledger8359 ranks8359 :=
  by decide +kernel

private def state8359_0001 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,3)],[0,1,3,4,5,6,7],243965952⟩

private def saved8359_0001 : PriceSearch.Saved ledger8359 ranks8359 :=
  PriceSearch.Saved.insert state8359_0000 verified8359_0000 (
    PriceSearch.Saved.empty ledger8359 ranks8359)

private theorem verified8359_0001 : state8359_0001.Tested ledger8359 ranks8359 :=
  saved8359_0001.completes state8359_0001 (by decide +kernel)

private def state8359_0002 : PriceSearch.SearchPosition := ⟨7,10,[(2,1,9)],[0,1,3,4,5,6,7],212508672⟩

private theorem verified8359_0002 : state8359_0002.Tested ledger8359 ranks8359 :=
  by decide +kernel

private def state8359_0003 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,0)],[0,1,3,4,5,6,7],215789568⟩

private theorem verified8359_0003 : state8359_0003.Tested ledger8359 ranks8359 :=
  by decide +kernel

private def state8359_0004 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,2)],[0,1,3,4,5,6,7],207716352⟩

private theorem verified8359_0004 : state8359_0004.Tested ledger8359 ranks8359 :=
  by decide +kernel

private def state8359_0005 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,6)],[0,1,3,4,5,6,7],208945152⟩

private theorem verified8359_0005 : state8359_0005.Tested ledger8359 ranks8359 :=
  by decide +kernel

private def state8359_0006 : PriceSearch.SearchPosition := ledger8359.rootPosition

private def saved8359_0006 : PriceSearch.Saved ledger8359 ranks8359 :=
  PriceSearch.Saved.insert state8359_0001 verified8359_0001 (
    PriceSearch.Saved.insert state8359_0002 verified8359_0002 (
    PriceSearch.Saved.insert state8359_0003 verified8359_0003 (
    PriceSearch.Saved.insert state8359_0004 verified8359_0004 (
    PriceSearch.Saved.insert state8359_0005 verified8359_0005 (
    PriceSearch.Saved.empty ledger8359 ranks8359)))))

private theorem verified8359_0006 : state8359_0006.Tested ledger8359 ranks8359 :=
  saved8359_0006.completes state8359_0006 (by decide +kernel)

theorem covered8359 : ledger8359.Certificate :=
  ledger8359.certificate_search ranks8359 checkedHeader8359 verified8359_0006

end Levine.BookPair.PriceChecks
