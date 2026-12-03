import Levine.BookPairPriceData.Part039
import Levine.BookPairPriceRankData.Part039
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0906 : ledger0906.sortedSlot ranks0906 0=true :=
  by decide +kernel

private theorem ordered_1_0906 : ledger0906.sortedSlot ranks0906 1=true :=
  by decide +kernel

private theorem ordered_2_0906 : ledger0906.sortedSlot ranks0906 2=true :=
  by decide +kernel

private theorem ordered_3_0906 : ledger0906.sortedSlot ranks0906 3=true :=
  by decide +kernel

private theorem ordered_4_0906 : ledger0906.sortedSlot ranks0906 4=true :=
  by decide +kernel

private theorem ordered_5_0906 : ledger0906.sortedSlot ranks0906 5=true :=
  by decide +kernel

private theorem ordered_6_0906 : ledger0906.sortedSlot ranks0906 6=true :=
  by decide +kernel

private theorem ordered_7_0906 : ledger0906.sortedSlot ranks0906 7=true :=
  by decide +kernel

private theorem names_0_0906 : ledger0906.coveredSlot ranks0906 0=true :=
  by decide +kernel

private theorem names_1_0906 : ledger0906.coveredSlot ranks0906 1=true :=
  by decide +kernel

private theorem names_2_0906 : ledger0906.coveredSlot ranks0906 2=true :=
  by decide +kernel

private theorem names_3_0906 : ledger0906.coveredSlot ranks0906 3=true :=
  by decide +kernel

private theorem names_4_0906 : ledger0906.coveredSlot ranks0906 4=true :=
  by decide +kernel

private theorem names_5_0906 : ledger0906.coveredSlot ranks0906 5=true :=
  by decide +kernel

private theorem names_6_0906 : ledger0906.coveredSlot ranks0906 6=true :=
  by decide +kernel

private theorem names_7_0906 : ledger0906.coveredSlot ranks0906 7=true :=
  by decide +kernel

private theorem checkedSlots0906 : ledger0906.slotChecks ranks0906=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0906.sortedSlot ranks0906 u && ledger0906.coveredSlot ranks0906 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0906,names_0_0906⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0906,names_1_0906⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0906,names_2_0906⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0906,names_3_0906⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0906,names_4_0906⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0906,names_5_0906⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0906,names_6_0906⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0906,names_7_0906⟩)

private theorem pairs0_0906 : (List.finRange 8).all (ledger0906.rawTestPair ranks0906 0)=true :=
  by decide +kernel

private theorem pairs1_0906 : (List.finRange 8).all (ledger0906.rawTestPair ranks0906 1)=true :=
  by decide +kernel

private theorem pairs2_0906 : (List.finRange 8).all (ledger0906.rawTestPair ranks0906 2)=true :=
  by decide +kernel

private theorem pairs3_0906 : (List.finRange 8).all (ledger0906.rawTestPair ranks0906 3)=true :=
  by decide +kernel

private theorem pairs4_0906 : (List.finRange 8).all (ledger0906.rawTestPair ranks0906 4)=true :=
  by decide +kernel

private theorem pairs5_0906 : (List.finRange 8).all (ledger0906.rawTestPair ranks0906 5)=true :=
  by decide +kernel

private theorem pairs6_0906 : (List.finRange 8).all (ledger0906.rawTestPair ranks0906 6)=true :=
  by decide +kernel

private theorem pairs7_0906 : (List.finRange 8).all (ledger0906.rawTestPair ranks0906 7)=true :=
  by decide +kernel

private theorem tail_0_0906 : ledger0906.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0906 : ledger0906.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0906 : ledger0906.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0906 : ledger0906.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0906 : ledger0906.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0906 : ledger0906.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0906 : ledger0906.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0906 : ledger0906.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0906 : ledger0906.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0906 : ledger0906.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0906 : ledger0906.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0906 : ledger0906.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0906 : ledger0906.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0906 : ledger0906.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0906 : ledger0906.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0906 : ledger0906.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0906 : ledger0906.searchHeader ranks0906=true :=
  ledger0906.header_of_parts ranks0906 checkedSlots0906
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0906.rawTestPair ranks0906 u)) pairs0_0906 pairs1_0906 pairs2_0906 pairs3_0906 pairs4_0906 pairs5_0906 pairs6_0906 pairs7_0906)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0906.tailWindow) tail_0_0906 tail_1_0906 tail_2_0906 tail_3_0906 tail_4_0906 tail_5_0906 tail_6_0906 tail_7_0906 tail_8_0906 tail_9_0906 tail_10_0906 tail_11_0906 tail_12_0906 tail_13_0906 tail_14_0906 tail_15_0906)

theorem covered0906 : ledger0906.Certificate :=
  ledger0906.certificate_search ranks0906 checkedHeader0906 (by decide +kernel)

private theorem ordered_0_0914 : ledger0914.sortedSlot ranks0914 0=true :=
  by decide +kernel

private theorem ordered_1_0914 : ledger0914.sortedSlot ranks0914 1=true :=
  by decide +kernel

private theorem ordered_2_0914 : ledger0914.sortedSlot ranks0914 2=true :=
  by decide +kernel

private theorem ordered_3_0914 : ledger0914.sortedSlot ranks0914 3=true :=
  by decide +kernel

private theorem ordered_4_0914 : ledger0914.sortedSlot ranks0914 4=true :=
  by decide +kernel

private theorem ordered_5_0914 : ledger0914.sortedSlot ranks0914 5=true :=
  by decide +kernel

private theorem ordered_6_0914 : ledger0914.sortedSlot ranks0914 6=true :=
  by decide +kernel

private theorem ordered_7_0914 : ledger0914.sortedSlot ranks0914 7=true :=
  by decide +kernel

private theorem names_0_0914 : ledger0914.coveredSlot ranks0914 0=true :=
  by decide +kernel

private theorem names_1_0914 : ledger0914.coveredSlot ranks0914 1=true :=
  by decide +kernel

private theorem names_2_0914 : ledger0914.coveredSlot ranks0914 2=true :=
  by decide +kernel

private theorem names_3_0914 : ledger0914.coveredSlot ranks0914 3=true :=
  by decide +kernel

private theorem names_4_0914 : ledger0914.coveredSlot ranks0914 4=true :=
  by decide +kernel

private theorem names_5_0914 : ledger0914.coveredSlot ranks0914 5=true :=
  by decide +kernel

private theorem names_6_0914 : ledger0914.coveredSlot ranks0914 6=true :=
  by decide +kernel

private theorem names_7_0914 : ledger0914.coveredSlot ranks0914 7=true :=
  by decide +kernel

private theorem checkedSlots0914 : ledger0914.slotChecks ranks0914=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0914.sortedSlot ranks0914 u && ledger0914.coveredSlot ranks0914 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0914,names_0_0914⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0914,names_1_0914⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0914,names_2_0914⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0914,names_3_0914⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0914,names_4_0914⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0914,names_5_0914⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0914,names_6_0914⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0914,names_7_0914⟩)

private theorem pairs0_0914 : (List.finRange 8).all (ledger0914.rawTestPair ranks0914 0)=true :=
  by decide +kernel

private theorem pairs1_0914 : (List.finRange 8).all (ledger0914.rawTestPair ranks0914 1)=true :=
  by decide +kernel

private theorem pair2_3_0914 : ledger0914.rawTestPair ranks0914 2 3=true :=
  by decide +kernel

private theorem pair2_4_0914 : ledger0914.rawTestPair ranks0914 2 4=true :=
  by decide +kernel

private theorem pair2_5_0914 : ledger0914.rawTestPair ranks0914 2 5=true :=
  by decide +kernel

private theorem pair2_6_0914 : ledger0914.rawTestPair ranks0914 2 6=true :=
  by decide +kernel

private theorem pair2_7_0914 : ledger0914.rawTestPair ranks0914 2 7=true :=
  by decide +kernel

private theorem pairs2_0914 : (List.finRange 8).all (ledger0914.rawTestPair ranks0914 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0914.rawTestPair ranks0914 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0914 pair2_4_0914 pair2_5_0914 pair2_6_0914 pair2_7_0914

private theorem pairs3_0914 : (List.finRange 8).all (ledger0914.rawTestPair ranks0914 3)=true :=
  by decide +kernel

private theorem pairs4_0914 : (List.finRange 8).all (ledger0914.rawTestPair ranks0914 4)=true :=
  by decide +kernel

private theorem pairs5_0914 : (List.finRange 8).all (ledger0914.rawTestPair ranks0914 5)=true :=
  by decide +kernel

private theorem pairs6_0914 : (List.finRange 8).all (ledger0914.rawTestPair ranks0914 6)=true :=
  by decide +kernel

private theorem pairs7_0914 : (List.finRange 8).all (ledger0914.rawTestPair ranks0914 7)=true :=
  by decide +kernel

private theorem tail_0_0914 : ledger0914.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0914 : ledger0914.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0914 : ledger0914.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0914 : ledger0914.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0914 : ledger0914.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0914 : ledger0914.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0914 : ledger0914.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0914 : ledger0914.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0914 : ledger0914.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0914 : ledger0914.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0914 : ledger0914.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0914 : ledger0914.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0914 : ledger0914.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0914 : ledger0914.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0914 : ledger0914.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0914 : ledger0914.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0914 : ledger0914.searchHeader ranks0914=true :=
  ledger0914.header_of_parts ranks0914 checkedSlots0914
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0914.rawTestPair ranks0914 u)) pairs0_0914 pairs1_0914 pairs2_0914 pairs3_0914 pairs4_0914 pairs5_0914 pairs6_0914 pairs7_0914)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0914.tailWindow) tail_0_0914 tail_1_0914 tail_2_0914 tail_3_0914 tail_4_0914 tail_5_0914 tail_6_0914 tail_7_0914 tail_8_0914 tail_9_0914 tail_10_0914 tail_11_0914 tail_12_0914 tail_13_0914 tail_14_0914 tail_15_0914)

theorem covered0914 : ledger0914.Certificate :=
  ledger0914.certificate_search ranks0914 checkedHeader0914 (by decide +kernel)

private theorem ordered_0_0944 : ledger0944.sortedSlot ranks0944 0=true :=
  by decide +kernel

private theorem ordered_1_0944 : ledger0944.sortedSlot ranks0944 1=true :=
  by decide +kernel

private theorem ordered_2_0944 : ledger0944.sortedSlot ranks0944 2=true :=
  by decide +kernel

private theorem ordered_3_0944 : ledger0944.sortedSlot ranks0944 3=true :=
  by decide +kernel

private theorem ordered_4_0944 : ledger0944.sortedSlot ranks0944 4=true :=
  by decide +kernel

private theorem ordered_5_0944 : ledger0944.sortedSlot ranks0944 5=true :=
  by decide +kernel

private theorem ordered_6_0944 : ledger0944.sortedSlot ranks0944 6=true :=
  by decide +kernel

private theorem ordered_7_0944 : ledger0944.sortedSlot ranks0944 7=true :=
  by decide +kernel

private theorem names_0_0944 : ledger0944.coveredSlot ranks0944 0=true :=
  by decide +kernel

private theorem names_1_0944 : ledger0944.coveredSlot ranks0944 1=true :=
  by decide +kernel

private theorem names_2_0944 : ledger0944.coveredSlot ranks0944 2=true :=
  by decide +kernel

private theorem names_3_0944 : ledger0944.coveredSlot ranks0944 3=true :=
  by decide +kernel

private theorem names_4_0944 : ledger0944.coveredSlot ranks0944 4=true :=
  by decide +kernel

private theorem names_5_0944 : ledger0944.coveredSlot ranks0944 5=true :=
  by decide +kernel

private theorem names_6_0944 : ledger0944.coveredSlot ranks0944 6=true :=
  by decide +kernel

private theorem names_7_0944 : ledger0944.coveredSlot ranks0944 7=true :=
  by decide +kernel

private theorem checkedSlots0944 : ledger0944.slotChecks ranks0944=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0944.sortedSlot ranks0944 u && ledger0944.coveredSlot ranks0944 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0944,names_0_0944⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0944,names_1_0944⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0944,names_2_0944⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0944,names_3_0944⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0944,names_4_0944⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0944,names_5_0944⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0944,names_6_0944⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0944,names_7_0944⟩)

private theorem pairs0_0944 : (List.finRange 8).all (ledger0944.rawTestPair ranks0944 0)=true :=
  by decide +kernel

private theorem pairs1_0944 : (List.finRange 8).all (ledger0944.rawTestPair ranks0944 1)=true :=
  by decide +kernel

private theorem pairs2_0944 : (List.finRange 8).all (ledger0944.rawTestPair ranks0944 2)=true :=
  by decide +kernel

private theorem pairs3_0944 : (List.finRange 8).all (ledger0944.rawTestPair ranks0944 3)=true :=
  by decide +kernel

private theorem pairs4_0944 : (List.finRange 8).all (ledger0944.rawTestPair ranks0944 4)=true :=
  by decide +kernel

private theorem pairs5_0944 : (List.finRange 8).all (ledger0944.rawTestPair ranks0944 5)=true :=
  by decide +kernel

private theorem pairs6_0944 : (List.finRange 8).all (ledger0944.rawTestPair ranks0944 6)=true :=
  by decide +kernel

private theorem pairs7_0944 : (List.finRange 8).all (ledger0944.rawTestPair ranks0944 7)=true :=
  by decide +kernel

private theorem tail_0_0944 : ledger0944.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0944 : ledger0944.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0944 : ledger0944.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0944 : ledger0944.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0944 : ledger0944.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0944 : ledger0944.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0944 : ledger0944.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0944 : ledger0944.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0944 : ledger0944.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0944 : ledger0944.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0944 : ledger0944.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0944 : ledger0944.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0944 : ledger0944.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0944 : ledger0944.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0944 : ledger0944.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0944 : ledger0944.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0944 : ledger0944.searchHeader ranks0944=true :=
  ledger0944.header_of_parts ranks0944 checkedSlots0944
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0944.rawTestPair ranks0944 u)) pairs0_0944 pairs1_0944 pairs2_0944 pairs3_0944 pairs4_0944 pairs5_0944 pairs6_0944 pairs7_0944)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0944.tailWindow) tail_0_0944 tail_1_0944 tail_2_0944 tail_3_0944 tail_4_0944 tail_5_0944 tail_6_0944 tail_7_0944 tail_8_0944 tail_9_0944 tail_10_0944 tail_11_0944 tail_12_0944 tail_13_0944 tail_14_0944 tail_15_0944)

theorem covered0944 : ledger0944.Certificate :=
  ledger0944.certificate_search ranks0944 checkedHeader0944 (by decide +kernel)

private theorem ordered_0_0924 : ledger0924.sortedSlot ranks0924 0=true :=
  by decide +kernel

private theorem ordered_1_0924 : ledger0924.sortedSlot ranks0924 1=true :=
  by decide +kernel

private theorem ordered_2_0924 : ledger0924.sortedSlot ranks0924 2=true :=
  by decide +kernel

private theorem ordered_3_0924 : ledger0924.sortedSlot ranks0924 3=true :=
  by decide +kernel

private theorem ordered_4_0924 : ledger0924.sortedSlot ranks0924 4=true :=
  by decide +kernel

private theorem ordered_5_0924 : ledger0924.sortedSlot ranks0924 5=true :=
  by decide +kernel

private theorem ordered_6_0924 : ledger0924.sortedSlot ranks0924 6=true :=
  by decide +kernel

private theorem ordered_7_0924 : ledger0924.sortedSlot ranks0924 7=true :=
  by decide +kernel

private theorem names_0_0924 : ledger0924.coveredSlot ranks0924 0=true :=
  by decide +kernel

private theorem names_1_0924 : ledger0924.coveredSlot ranks0924 1=true :=
  by decide +kernel

private theorem names_2_0924 : ledger0924.coveredSlot ranks0924 2=true :=
  by decide +kernel

private theorem names_3_0924 : ledger0924.coveredSlot ranks0924 3=true :=
  by decide +kernel

private theorem names_4_0924 : ledger0924.coveredSlot ranks0924 4=true :=
  by decide +kernel

private theorem names_5_0924 : ledger0924.coveredSlot ranks0924 5=true :=
  by decide +kernel

private theorem names_6_0924 : ledger0924.coveredSlot ranks0924 6=true :=
  by decide +kernel

private theorem names_7_0924 : ledger0924.coveredSlot ranks0924 7=true :=
  by decide +kernel

private theorem checkedSlots0924 : ledger0924.slotChecks ranks0924=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0924.sortedSlot ranks0924 u && ledger0924.coveredSlot ranks0924 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0924,names_0_0924⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0924,names_1_0924⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0924,names_2_0924⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0924,names_3_0924⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0924,names_4_0924⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0924,names_5_0924⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0924,names_6_0924⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0924,names_7_0924⟩)

private theorem pair0_1_0924 : ledger0924.rawTestPair ranks0924 0 1=true :=
  by decide +kernel

private theorem pair0_2_0924 : ledger0924.rawTestPair ranks0924 0 2=true :=
  by decide +kernel

private theorem pair0_3_0924 : ledger0924.rawTestPair ranks0924 0 3=true :=
  by decide +kernel

private theorem pair0_4_0924 : ledger0924.rawTestPair ranks0924 0 4=true :=
  by decide +kernel

private theorem pair0_5_0924 : ledger0924.rawTestPair ranks0924 0 5=true :=
  by decide +kernel

private theorem pair0_6_0924 : ledger0924.rawTestPair ranks0924 0 6=true :=
  by decide +kernel

private theorem pair0_7_0924 : ledger0924.rawTestPair ranks0924 0 7=true :=
  by decide +kernel

private theorem pairs0_0924 : (List.finRange 8).all (ledger0924.rawTestPair ranks0924 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0924.rawTestPair ranks0924 0)
    (by decide +kernel) pair0_1_0924 pair0_2_0924 pair0_3_0924 pair0_4_0924 pair0_5_0924 pair0_6_0924 pair0_7_0924

private theorem pairs1_0924 : (List.finRange 8).all (ledger0924.rawTestPair ranks0924 1)=true :=
  by decide +kernel

private theorem pairs2_0924 : (List.finRange 8).all (ledger0924.rawTestPair ranks0924 2)=true :=
  by decide +kernel

private theorem pairs3_0924 : (List.finRange 8).all (ledger0924.rawTestPair ranks0924 3)=true :=
  by decide +kernel

private theorem pairs4_0924 : (List.finRange 8).all (ledger0924.rawTestPair ranks0924 4)=true :=
  by decide +kernel

private theorem pairs5_0924 : (List.finRange 8).all (ledger0924.rawTestPair ranks0924 5)=true :=
  by decide +kernel

private theorem pairs6_0924 : (List.finRange 8).all (ledger0924.rawTestPair ranks0924 6)=true :=
  by decide +kernel

private theorem pairs7_0924 : (List.finRange 8).all (ledger0924.rawTestPair ranks0924 7)=true :=
  by decide +kernel

private theorem tail_0_0924 : ledger0924.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0924 : ledger0924.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0924 : ledger0924.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0924 : ledger0924.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0924 : ledger0924.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0924 : ledger0924.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0924 : ledger0924.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0924 : ledger0924.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0924 : ledger0924.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0924 : ledger0924.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0924 : ledger0924.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0924 : ledger0924.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0924 : ledger0924.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0924 : ledger0924.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0924 : ledger0924.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0924 : ledger0924.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0924 : ledger0924.searchHeader ranks0924=true :=
  ledger0924.header_of_parts ranks0924 checkedSlots0924
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0924.rawTestPair ranks0924 u)) pairs0_0924 pairs1_0924 pairs2_0924 pairs3_0924 pairs4_0924 pairs5_0924 pairs6_0924 pairs7_0924)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0924.tailWindow) tail_0_0924 tail_1_0924 tail_2_0924 tail_3_0924 tail_4_0924 tail_5_0924 tail_6_0924 tail_7_0924 tail_8_0924 tail_9_0924 tail_10_0924 tail_11_0924 tail_12_0924 tail_13_0924 tail_14_0924 tail_15_0924)

theorem covered0924 : ledger0924.Certificate :=
  ledger0924.certificate_search ranks0924 checkedHeader0924 (by decide +kernel)

private theorem ordered_0_0929 : ledger0929.sortedSlot ranks0929 0=true :=
  by decide +kernel

private theorem ordered_1_0929 : ledger0929.sortedSlot ranks0929 1=true :=
  by decide +kernel

private theorem ordered_2_0929 : ledger0929.sortedSlot ranks0929 2=true :=
  by decide +kernel

private theorem ordered_3_0929 : ledger0929.sortedSlot ranks0929 3=true :=
  by decide +kernel

private theorem ordered_4_0929 : ledger0929.sortedSlot ranks0929 4=true :=
  by decide +kernel

private theorem ordered_5_0929 : ledger0929.sortedSlot ranks0929 5=true :=
  by decide +kernel

private theorem ordered_6_0929 : ledger0929.sortedSlot ranks0929 6=true :=
  by decide +kernel

private theorem ordered_7_0929 : ledger0929.sortedSlot ranks0929 7=true :=
  by decide +kernel

private theorem names_0_0929 : ledger0929.coveredSlot ranks0929 0=true :=
  by decide +kernel

private theorem names_1_0929 : ledger0929.coveredSlot ranks0929 1=true :=
  by decide +kernel

private theorem names_2_0929 : ledger0929.coveredSlot ranks0929 2=true :=
  by decide +kernel

private theorem names_3_0929 : ledger0929.coveredSlot ranks0929 3=true :=
  by decide +kernel

private theorem names_4_0929 : ledger0929.coveredSlot ranks0929 4=true :=
  by decide +kernel

private theorem names_5_0929 : ledger0929.coveredSlot ranks0929 5=true :=
  by decide +kernel

private theorem names_6_0929 : ledger0929.coveredSlot ranks0929 6=true :=
  by decide +kernel

private theorem names_7_0929 : ledger0929.coveredSlot ranks0929 7=true :=
  by decide +kernel

private theorem checkedSlots0929 : ledger0929.slotChecks ranks0929=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0929.sortedSlot ranks0929 u && ledger0929.coveredSlot ranks0929 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0929,names_0_0929⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0929,names_1_0929⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0929,names_2_0929⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0929,names_3_0929⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0929,names_4_0929⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0929,names_5_0929⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0929,names_6_0929⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0929,names_7_0929⟩)

private theorem pairs0_0929 : (List.finRange 8).all (ledger0929.rawTestPair ranks0929 0)=true :=
  by decide +kernel

private theorem pairs1_0929 : (List.finRange 8).all (ledger0929.rawTestPair ranks0929 1)=true :=
  by decide +kernel

private theorem pairs2_0929 : (List.finRange 8).all (ledger0929.rawTestPair ranks0929 2)=true :=
  by decide +kernel

private theorem pairs3_0929 : (List.finRange 8).all (ledger0929.rawTestPair ranks0929 3)=true :=
  by decide +kernel

private theorem pair4_5_0929 : ledger0929.rawTestPair ranks0929 4 5=true :=
  by decide +kernel

private theorem pair4_6_0929 : ledger0929.rawTestPair ranks0929 4 6=true :=
  by decide +kernel

private theorem pair4_7_0929 : ledger0929.rawTestPair ranks0929 4 7=true :=
  by decide +kernel

private theorem pairs4_0929 : (List.finRange 8).all (ledger0929.rawTestPair ranks0929 4)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0929.rawTestPair ranks0929 4)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair4_5_0929 pair4_6_0929 pair4_7_0929

private theorem pairs5_0929 : (List.finRange 8).all (ledger0929.rawTestPair ranks0929 5)=true :=
  by decide +kernel

private theorem pairs6_0929 : (List.finRange 8).all (ledger0929.rawTestPair ranks0929 6)=true :=
  by decide +kernel

private theorem pairs7_0929 : (List.finRange 8).all (ledger0929.rawTestPair ranks0929 7)=true :=
  by decide +kernel

private theorem tail_0_0929 : ledger0929.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0929 : ledger0929.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0929 : ledger0929.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0929 : ledger0929.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0929 : ledger0929.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0929 : ledger0929.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0929 : ledger0929.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0929 : ledger0929.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0929 : ledger0929.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0929 : ledger0929.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0929 : ledger0929.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0929 : ledger0929.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0929 : ledger0929.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0929 : ledger0929.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0929 : ledger0929.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0929 : ledger0929.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0929 : ledger0929.searchHeader ranks0929=true :=
  ledger0929.header_of_parts ranks0929 checkedSlots0929
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0929.rawTestPair ranks0929 u)) pairs0_0929 pairs1_0929 pairs2_0929 pairs3_0929 pairs4_0929 pairs5_0929 pairs6_0929 pairs7_0929)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0929.tailWindow) tail_0_0929 tail_1_0929 tail_2_0929 tail_3_0929 tail_4_0929 tail_5_0929 tail_6_0929 tail_7_0929 tail_8_0929 tail_9_0929 tail_10_0929 tail_11_0929 tail_12_0929 tail_13_0929 tail_14_0929 tail_15_0929)

theorem covered0929 : ledger0929.Certificate :=
  ledger0929.certificate_search ranks0929 checkedHeader0929 (by decide +kernel)

private theorem ordered_0_0953 : ledger0953.sortedSlot ranks0953 0=true :=
  by decide +kernel

private theorem ordered_1_0953 : ledger0953.sortedSlot ranks0953 1=true :=
  by decide +kernel

private theorem ordered_2_0953 : ledger0953.sortedSlot ranks0953 2=true :=
  by decide +kernel

private theorem ordered_3_0953 : ledger0953.sortedSlot ranks0953 3=true :=
  by decide +kernel

private theorem ordered_4_0953 : ledger0953.sortedSlot ranks0953 4=true :=
  by decide +kernel

private theorem ordered_5_0953 : ledger0953.sortedSlot ranks0953 5=true :=
  by decide +kernel

private theorem ordered_6_0953 : ledger0953.sortedSlot ranks0953 6=true :=
  by decide +kernel

private theorem ordered_7_0953 : ledger0953.sortedSlot ranks0953 7=true :=
  by decide +kernel

private theorem names_0_0953 : ledger0953.coveredSlot ranks0953 0=true :=
  by decide +kernel

private theorem names_1_0953 : ledger0953.coveredSlot ranks0953 1=true :=
  by decide +kernel

private theorem names_2_0953 : ledger0953.coveredSlot ranks0953 2=true :=
  by decide +kernel

private theorem names_3_0953 : ledger0953.coveredSlot ranks0953 3=true :=
  by decide +kernel

private theorem names_4_0953 : ledger0953.coveredSlot ranks0953 4=true :=
  by decide +kernel

private theorem names_5_0953 : ledger0953.coveredSlot ranks0953 5=true :=
  by decide +kernel

private theorem names_6_0953 : ledger0953.coveredSlot ranks0953 6=true :=
  by decide +kernel

private theorem names_7_0953 : ledger0953.coveredSlot ranks0953 7=true :=
  by decide +kernel

private theorem checkedSlots0953 : ledger0953.slotChecks ranks0953=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0953.sortedSlot ranks0953 u && ledger0953.coveredSlot ranks0953 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0953,names_0_0953⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0953,names_1_0953⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0953,names_2_0953⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0953,names_3_0953⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0953,names_4_0953⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0953,names_5_0953⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0953,names_6_0953⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0953,names_7_0953⟩)

private theorem pair0_1_0953 : ledger0953.rawTestPair ranks0953 0 1=true :=
  by decide +kernel

private theorem pair0_2_0953 : ledger0953.rawTestPair ranks0953 0 2=true :=
  by decide +kernel

private theorem pair0_3_0953 : ledger0953.rawTestPair ranks0953 0 3=true :=
  by decide +kernel

private theorem pair0_4_0953 : ledger0953.rawTestPair ranks0953 0 4=true :=
  by decide +kernel

private theorem pair0_5_0953 : ledger0953.rawTestPair ranks0953 0 5=true :=
  by decide +kernel

private theorem pair0_7_0953 : ledger0953.rawTestPair ranks0953 0 7=true :=
  by decide +kernel

private theorem pairs0_0953 : (List.finRange 8).all (ledger0953.rawTestPair ranks0953 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0953.rawTestPair ranks0953 0)
    (by decide +kernel) pair0_1_0953 pair0_2_0953 pair0_3_0953 pair0_4_0953 pair0_5_0953 (by decide +kernel) pair0_7_0953

private theorem pairs1_0953 : (List.finRange 8).all (ledger0953.rawTestPair ranks0953 1)=true :=
  by decide +kernel

private theorem pairs2_0953 : (List.finRange 8).all (ledger0953.rawTestPair ranks0953 2)=true :=
  by decide +kernel

private theorem pairs3_0953 : (List.finRange 8).all (ledger0953.rawTestPair ranks0953 3)=true :=
  by decide +kernel

private theorem pairs4_0953 : (List.finRange 8).all (ledger0953.rawTestPair ranks0953 4)=true :=
  by decide +kernel

private theorem pairs5_0953 : (List.finRange 8).all (ledger0953.rawTestPair ranks0953 5)=true :=
  by decide +kernel

private theorem pairs6_0953 : (List.finRange 8).all (ledger0953.rawTestPair ranks0953 6)=true :=
  by decide +kernel

private theorem pairs7_0953 : (List.finRange 8).all (ledger0953.rawTestPair ranks0953 7)=true :=
  by decide +kernel

private theorem tail_0_0953 : ledger0953.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0953 : ledger0953.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0953 : ledger0953.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0953 : ledger0953.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0953 : ledger0953.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0953 : ledger0953.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0953 : ledger0953.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0953 : ledger0953.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0953 : ledger0953.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0953 : ledger0953.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0953 : ledger0953.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0953 : ledger0953.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0953 : ledger0953.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0953 : ledger0953.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0953 : ledger0953.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0953 : ledger0953.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0953 : ledger0953.searchHeader ranks0953=true :=
  ledger0953.header_of_parts ranks0953 checkedSlots0953
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0953.rawTestPair ranks0953 u)) pairs0_0953 pairs1_0953 pairs2_0953 pairs3_0953 pairs4_0953 pairs5_0953 pairs6_0953 pairs7_0953)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0953.tailWindow) tail_0_0953 tail_1_0953 tail_2_0953 tail_3_0953 tail_4_0953 tail_5_0953 tail_6_0953 tail_7_0953 tail_8_0953 tail_9_0953 tail_10_0953 tail_11_0953 tail_12_0953 tail_13_0953 tail_14_0953 tail_15_0953)

theorem covered0953 : ledger0953.Certificate :=
  ledger0953.certificate_search ranks0953 checkedHeader0953 (by decide +kernel)

private theorem ordered_0_0900 : ledger0900.sortedSlot ranks0900 0=true :=
  by decide +kernel

private theorem ordered_1_0900 : ledger0900.sortedSlot ranks0900 1=true :=
  by decide +kernel

private theorem ordered_2_0900 : ledger0900.sortedSlot ranks0900 2=true :=
  by decide +kernel

private theorem ordered_3_0900 : ledger0900.sortedSlot ranks0900 3=true :=
  by decide +kernel

private theorem ordered_4_0900 : ledger0900.sortedSlot ranks0900 4=true :=
  by decide +kernel

private theorem ordered_5_0900 : ledger0900.sortedSlot ranks0900 5=true :=
  by decide +kernel

private theorem ordered_6_0900 : ledger0900.sortedSlot ranks0900 6=true :=
  by decide +kernel

private theorem ordered_7_0900 : ledger0900.sortedSlot ranks0900 7=true :=
  by decide +kernel

private theorem names_0_0900 : ledger0900.coveredSlot ranks0900 0=true :=
  by decide +kernel

private theorem names_1_0900 : ledger0900.coveredSlot ranks0900 1=true :=
  by decide +kernel

private theorem names_2_0900 : ledger0900.coveredSlot ranks0900 2=true :=
  by decide +kernel

private theorem names_3_0900 : ledger0900.coveredSlot ranks0900 3=true :=
  by decide +kernel

private theorem names_4_0900 : ledger0900.coveredSlot ranks0900 4=true :=
  by decide +kernel

private theorem names_5_0900 : ledger0900.coveredSlot ranks0900 5=true :=
  by decide +kernel

private theorem names_6_0900 : ledger0900.coveredSlot ranks0900 6=true :=
  by decide +kernel

private theorem names_7_0900 : ledger0900.coveredSlot ranks0900 7=true :=
  by decide +kernel

private theorem checkedSlots0900 : ledger0900.slotChecks ranks0900=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0900.sortedSlot ranks0900 u && ledger0900.coveredSlot ranks0900 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0900,names_0_0900⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0900,names_1_0900⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0900,names_2_0900⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0900,names_3_0900⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0900,names_4_0900⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0900,names_5_0900⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0900,names_6_0900⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0900,names_7_0900⟩)

private theorem pairs0_0900 : (List.finRange 8).all (ledger0900.rawTestPair ranks0900 0)=true :=
  by decide +kernel

private theorem pairs1_0900 : (List.finRange 8).all (ledger0900.rawTestPair ranks0900 1)=true :=
  by decide +kernel

private theorem pair2_3_0900 : ledger0900.rawTestPair ranks0900 2 3=true :=
  by decide +kernel

private theorem pair2_4_0900 : ledger0900.rawTestPair ranks0900 2 4=true :=
  by decide +kernel

private theorem pair2_5_0900 : ledger0900.rawTestPair ranks0900 2 5=true :=
  by decide +kernel

private theorem pair2_6_0900 : ledger0900.rawTestPair ranks0900 2 6=true :=
  by decide +kernel

private theorem pair2_7_0900 : ledger0900.rawTestPair ranks0900 2 7=true :=
  by decide +kernel

private theorem pairs2_0900 : (List.finRange 8).all (ledger0900.rawTestPair ranks0900 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0900.rawTestPair ranks0900 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0900 pair2_4_0900 pair2_5_0900 pair2_6_0900 pair2_7_0900

private theorem pairs3_0900 : (List.finRange 8).all (ledger0900.rawTestPair ranks0900 3)=true :=
  by decide +kernel

private theorem pairs4_0900 : (List.finRange 8).all (ledger0900.rawTestPair ranks0900 4)=true :=
  by decide +kernel

private theorem pairs5_0900 : (List.finRange 8).all (ledger0900.rawTestPair ranks0900 5)=true :=
  by decide +kernel

private theorem pairs6_0900 : (List.finRange 8).all (ledger0900.rawTestPair ranks0900 6)=true :=
  by decide +kernel

private theorem pairs7_0900 : (List.finRange 8).all (ledger0900.rawTestPair ranks0900 7)=true :=
  by decide +kernel

private theorem tail_0_0900 : ledger0900.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0900 : ledger0900.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0900 : ledger0900.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0900 : ledger0900.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0900 : ledger0900.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0900 : ledger0900.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0900 : ledger0900.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0900 : ledger0900.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0900 : ledger0900.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0900 : ledger0900.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0900 : ledger0900.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0900 : ledger0900.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0900 : ledger0900.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0900 : ledger0900.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0900 : ledger0900.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0900 : ledger0900.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0900 : ledger0900.searchHeader ranks0900=true :=
  ledger0900.header_of_parts ranks0900 checkedSlots0900
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0900.rawTestPair ranks0900 u)) pairs0_0900 pairs1_0900 pairs2_0900 pairs3_0900 pairs4_0900 pairs5_0900 pairs6_0900 pairs7_0900)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0900.tailWindow) tail_0_0900 tail_1_0900 tail_2_0900 tail_3_0900 tail_4_0900 tail_5_0900 tail_6_0900 tail_7_0900 tail_8_0900 tail_9_0900 tail_10_0900 tail_11_0900 tail_12_0900 tail_13_0900 tail_14_0900 tail_15_0900)

theorem covered0900 : ledger0900.Certificate :=
  ledger0900.certificate_search ranks0900 checkedHeader0900 (by decide +kernel)

private theorem ordered_0_0945 : ledger0945.sortedSlot ranks0945 0=true :=
  by decide +kernel

private theorem ordered_1_0945 : ledger0945.sortedSlot ranks0945 1=true :=
  by decide +kernel

private theorem ordered_2_0945 : ledger0945.sortedSlot ranks0945 2=true :=
  by decide +kernel

private theorem ordered_3_0945 : ledger0945.sortedSlot ranks0945 3=true :=
  by decide +kernel

private theorem ordered_4_0945 : ledger0945.sortedSlot ranks0945 4=true :=
  by decide +kernel

private theorem ordered_5_0945 : ledger0945.sortedSlot ranks0945 5=true :=
  by decide +kernel

private theorem ordered_6_0945 : ledger0945.sortedSlot ranks0945 6=true :=
  by decide +kernel

private theorem ordered_7_0945 : ledger0945.sortedSlot ranks0945 7=true :=
  by decide +kernel

private theorem names_0_0945 : ledger0945.coveredSlot ranks0945 0=true :=
  by decide +kernel

private theorem names_1_0945 : ledger0945.coveredSlot ranks0945 1=true :=
  by decide +kernel

private theorem names_2_0945 : ledger0945.coveredSlot ranks0945 2=true :=
  by decide +kernel

private theorem names_3_0945 : ledger0945.coveredSlot ranks0945 3=true :=
  by decide +kernel

private theorem names_4_0945 : ledger0945.coveredSlot ranks0945 4=true :=
  by decide +kernel

private theorem names_5_0945 : ledger0945.coveredSlot ranks0945 5=true :=
  by decide +kernel

private theorem names_6_0945 : ledger0945.coveredSlot ranks0945 6=true :=
  by decide +kernel

private theorem names_7_0945 : ledger0945.coveredSlot ranks0945 7=true :=
  by decide +kernel

private theorem checkedSlots0945 : ledger0945.slotChecks ranks0945=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0945.sortedSlot ranks0945 u && ledger0945.coveredSlot ranks0945 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0945,names_0_0945⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0945,names_1_0945⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0945,names_2_0945⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0945,names_3_0945⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0945,names_4_0945⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0945,names_5_0945⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0945,names_6_0945⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0945,names_7_0945⟩)

private theorem pair0_1_0945 : ledger0945.rawTestPair ranks0945 0 1=true :=
  by decide +kernel

private theorem pair0_2_0945 : ledger0945.rawTestPair ranks0945 0 2=true :=
  by decide +kernel

private theorem pair0_3_0945 : ledger0945.rawTestPair ranks0945 0 3=true :=
  by decide +kernel

private theorem pair0_4_0945 : ledger0945.rawTestPair ranks0945 0 4=true :=
  by decide +kernel

private theorem pair0_5_0945 : ledger0945.rawTestPair ranks0945 0 5=true :=
  by decide +kernel

private theorem pair0_7_0945 : ledger0945.rawTestPair ranks0945 0 7=true :=
  by decide +kernel

private theorem pairs0_0945 : (List.finRange 8).all (ledger0945.rawTestPair ranks0945 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0945.rawTestPair ranks0945 0)
    (by decide +kernel) pair0_1_0945 pair0_2_0945 pair0_3_0945 pair0_4_0945 pair0_5_0945 (by decide +kernel) pair0_7_0945

private theorem pairs1_0945 : (List.finRange 8).all (ledger0945.rawTestPair ranks0945 1)=true :=
  by decide +kernel

private theorem pairs2_0945 : (List.finRange 8).all (ledger0945.rawTestPair ranks0945 2)=true :=
  by decide +kernel

private theorem pairs3_0945 : (List.finRange 8).all (ledger0945.rawTestPair ranks0945 3)=true :=
  by decide +kernel

private theorem pairs4_0945 : (List.finRange 8).all (ledger0945.rawTestPair ranks0945 4)=true :=
  by decide +kernel

private theorem pairs5_0945 : (List.finRange 8).all (ledger0945.rawTestPair ranks0945 5)=true :=
  by decide +kernel

private theorem pairs6_0945 : (List.finRange 8).all (ledger0945.rawTestPair ranks0945 6)=true :=
  by decide +kernel

private theorem pairs7_0945 : (List.finRange 8).all (ledger0945.rawTestPair ranks0945 7)=true :=
  by decide +kernel

private theorem tail_0_0945 : ledger0945.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0945 : ledger0945.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0945 : ledger0945.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0945 : ledger0945.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0945 : ledger0945.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0945 : ledger0945.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0945 : ledger0945.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0945 : ledger0945.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0945 : ledger0945.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0945 : ledger0945.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0945 : ledger0945.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0945 : ledger0945.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0945 : ledger0945.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0945 : ledger0945.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0945 : ledger0945.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0945 : ledger0945.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0945 : ledger0945.searchHeader ranks0945=true :=
  ledger0945.header_of_parts ranks0945 checkedSlots0945
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0945.rawTestPair ranks0945 u)) pairs0_0945 pairs1_0945 pairs2_0945 pairs3_0945 pairs4_0945 pairs5_0945 pairs6_0945 pairs7_0945)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0945.tailWindow) tail_0_0945 tail_1_0945 tail_2_0945 tail_3_0945 tail_4_0945 tail_5_0945 tail_6_0945 tail_7_0945 tail_8_0945 tail_9_0945 tail_10_0945 tail_11_0945 tail_12_0945 tail_13_0945 tail_14_0945 tail_15_0945)

theorem covered0945 : ledger0945.Certificate :=
  ledger0945.certificate_search ranks0945 checkedHeader0945 (by decide +kernel)

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0888 : ledger0888.sortedSlot ranks0888 0=true :=
  by decide +kernel

private theorem ordered_1_0888 : ledger0888.sortedSlot ranks0888 1=true :=
  by decide +kernel

private theorem ordered_2_0888 : ledger0888.sortedSlot ranks0888 2=true :=
  by decide +kernel

private theorem ordered_3_0888 : ledger0888.sortedSlot ranks0888 3=true :=
  by decide +kernel

private theorem ordered_4_0888 : ledger0888.sortedSlot ranks0888 4=true :=
  by decide +kernel

private theorem ordered_5_0888 : ledger0888.sortedSlot ranks0888 5=true :=
  by decide +kernel

private theorem ordered_6_0888 : ledger0888.sortedSlot ranks0888 6=true :=
  by decide +kernel

private theorem ordered_7_0888 : ledger0888.sortedSlot ranks0888 7=true :=
  by decide +kernel

private theorem names_0_0888 : ledger0888.coveredSlot ranks0888 0=true :=
  by decide +kernel

private theorem names_1_0888 : ledger0888.coveredSlot ranks0888 1=true :=
  by decide +kernel

private theorem names_2_0888 : ledger0888.coveredSlot ranks0888 2=true :=
  by decide +kernel

private theorem names_3_0888 : ledger0888.coveredSlot ranks0888 3=true :=
  by decide +kernel

private theorem names_4_0888 : ledger0888.coveredSlot ranks0888 4=true :=
  by decide +kernel

private theorem names_5_0888 : ledger0888.coveredSlot ranks0888 5=true :=
  by decide +kernel

private theorem names_6_0888 : ledger0888.coveredSlot ranks0888 6=true :=
  by decide +kernel

private theorem names_7_0888 : ledger0888.coveredSlot ranks0888 7=true :=
  by decide +kernel

private theorem checkedSlots0888 : ledger0888.slotChecks ranks0888=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0888.sortedSlot ranks0888 u && ledger0888.coveredSlot ranks0888 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0888,names_0_0888⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0888,names_1_0888⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0888,names_2_0888⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0888,names_3_0888⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0888,names_4_0888⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0888,names_5_0888⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0888,names_6_0888⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0888,names_7_0888⟩)

private theorem pair0_1_0888 : ledger0888.rawTestPair ranks0888 0 1=true :=
  by decide +kernel

private theorem pair0_2_0888 : ledger0888.rawTestPair ranks0888 0 2=true :=
  by decide +kernel

private theorem pair0_3_0888 : ledger0888.rawTestPair ranks0888 0 3=true :=
  by decide +kernel

private theorem pair0_4_0888 : ledger0888.rawTestPair ranks0888 0 4=true :=
  by decide +kernel

private theorem pair0_5_0888 : ledger0888.rawTestPair ranks0888 0 5=true :=
  by decide +kernel

private theorem pair0_6_0888 : ledger0888.rawTestPair ranks0888 0 6=true :=
  by decide +kernel

private theorem pair0_7_0888 : ledger0888.rawTestPair ranks0888 0 7=true :=
  by decide +kernel

private theorem pairs0_0888 : (List.finRange 8).all (ledger0888.rawTestPair ranks0888 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0888.rawTestPair ranks0888 0)
    (by decide +kernel) pair0_1_0888 pair0_2_0888 pair0_3_0888 pair0_4_0888 pair0_5_0888 pair0_6_0888 pair0_7_0888

private theorem pairs1_0888 : (List.finRange 8).all (ledger0888.rawTestPair ranks0888 1)=true :=
  by decide +kernel

private theorem pairs2_0888 : (List.finRange 8).all (ledger0888.rawTestPair ranks0888 2)=true :=
  by decide +kernel

private theorem pairs3_0888 : (List.finRange 8).all (ledger0888.rawTestPair ranks0888 3)=true :=
  by decide +kernel

private theorem pairs4_0888 : (List.finRange 8).all (ledger0888.rawTestPair ranks0888 4)=true :=
  by decide +kernel

private theorem pairs5_0888 : (List.finRange 8).all (ledger0888.rawTestPair ranks0888 5)=true :=
  by decide +kernel

private theorem pairs6_0888 : (List.finRange 8).all (ledger0888.rawTestPair ranks0888 6)=true :=
  by decide +kernel

private theorem pairs7_0888 : (List.finRange 8).all (ledger0888.rawTestPair ranks0888 7)=true :=
  by decide +kernel

private theorem tail_0_0888 : ledger0888.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0888 : ledger0888.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0888 : ledger0888.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0888 : ledger0888.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0888 : ledger0888.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0888 : ledger0888.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0888 : ledger0888.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0888 : ledger0888.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0888 : ledger0888.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0888 : ledger0888.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0888 : ledger0888.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0888 : ledger0888.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0888 : ledger0888.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0888 : ledger0888.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0888 : ledger0888.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0888 : ledger0888.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0888 : ledger0888.searchHeader ranks0888=true :=
  ledger0888.header_of_parts ranks0888 checkedSlots0888
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0888.rawTestPair ranks0888 u)) pairs0_0888 pairs1_0888 pairs2_0888 pairs3_0888 pairs4_0888 pairs5_0888 pairs6_0888 pairs7_0888)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0888.tailWindow) tail_0_0888 tail_1_0888 tail_2_0888 tail_3_0888 tail_4_0888 tail_5_0888 tail_6_0888 tail_7_0888 tail_8_0888 tail_9_0888 tail_10_0888 tail_11_0888 tail_12_0888 tail_13_0888 tail_14_0888 tail_15_0888)

private def state0888_0000 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(7,0,3),(5,0,4)],[0,6],1365868544⟩

private theorem verified0888_0000 : state0888_0000.Tested ledger0888 ranks0888 :=
  by decide +kernel

private def state0888_0001 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(7,0,3)],[0,5,6],1176961024⟩

private def saved0888_0001 : PriceSearch.Saved ledger0888 ranks0888 :=
  PriceSearch.Saved.insert state0888_0000 verified0888_0000 (
    PriceSearch.Saved.empty ledger0888 ranks0888)

private theorem verified0888_0001 : state0888_0001.Tested ledger0888 ranks0888 :=
  saved0888_0001.completes state0888_0001 (by decide +kernel)

private def state0888_0002 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],947421184⟩

private def saved0888_0002 : PriceSearch.Saved ledger0888 ranks0888 :=
  PriceSearch.Saved.insert state0888_0001 verified0888_0001 (
    PriceSearch.Saved.empty ledger0888 ranks0888)

private theorem verified0888_0002 : state0888_0002.Tested ledger0888 ranks0888 :=
  saved0888_0002.completes state0888_0002 (by decide +kernel)

private def state0888_0003 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,2)],[0,4,5,6,7],720502784⟩

private def saved0888_0003 : PriceSearch.Saved ledger0888 ranks0888 :=
  PriceSearch.Saved.insert state0888_0002 verified0888_0002 (
    PriceSearch.Saved.empty ledger0888 ranks0888)

private theorem verified0888_0003 : state0888_0003.Tested ledger0888 ranks0888 :=
  saved0888_0003.completes state0888_0003 (by decide +kernel)

private def state0888_0004 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],491159552⟩

private def saved0888_0004 : PriceSearch.Saved ledger0888 ranks0888 :=
  PriceSearch.Saved.insert state0888_0003 verified0888_0003 (
    PriceSearch.Saved.empty ledger0888 ranks0888)

private theorem verified0888_0004 : state0888_0004.Tested ledger0888 ranks0888 :=
  saved0888_0004.completes state0888_0004 (by decide +kernel)

private def state0888_0005 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],435806208⟩

private theorem verified0888_0005 : state0888_0005.Tested ledger0888 ranks0888 :=
  by decide +kernel

private def state0888_0006 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],435437568⟩

private theorem verified0888_0006 : state0888_0006.Tested ledger0888 ranks0888 :=
  by decide +kernel

private def state0888_0007 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],258670592⟩

private def saved0888_0007 : PriceSearch.Saved ledger0888 ranks0888 :=
  PriceSearch.Saved.insert state0888_0004 verified0888_0004 (
    PriceSearch.Saved.insert state0888_0005 verified0888_0005 (
    PriceSearch.Saved.insert state0888_0006 verified0888_0006 (
    PriceSearch.Saved.empty ledger0888 ranks0888)))

private theorem verified0888_0007 : state0888_0007.Tested ledger0888 ranks0888 :=
  saved0888_0007.completes state0888_0007 (by decide +kernel)

private def state0888_0008 : PriceSearch.SearchPosition := ledger0888.rootPosition

private def saved0888_0008 : PriceSearch.Saved ledger0888 ranks0888 :=
  PriceSearch.Saved.insert state0888_0007 verified0888_0007 (
    PriceSearch.Saved.empty ledger0888 ranks0888)

private theorem verified0888_0008 : state0888_0008.Tested ledger0888 ranks0888 :=
  saved0888_0008.completes state0888_0008 (by decide +kernel)

theorem covered0888 : ledger0888.Certificate :=
  ledger0888.certificate_search ranks0888 checkedHeader0888 verified0888_0008

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0941 : ledger0941.sortedSlot ranks0941 0=true :=
  by decide +kernel

private theorem ordered_1_0941 : ledger0941.sortedSlot ranks0941 1=true :=
  by decide +kernel

private theorem ordered_2_0941 : ledger0941.sortedSlot ranks0941 2=true :=
  by decide +kernel

private theorem ordered_3_0941 : ledger0941.sortedSlot ranks0941 3=true :=
  by decide +kernel

private theorem ordered_4_0941 : ledger0941.sortedSlot ranks0941 4=true :=
  by decide +kernel

private theorem ordered_5_0941 : ledger0941.sortedSlot ranks0941 5=true :=
  by decide +kernel

private theorem ordered_6_0941 : ledger0941.sortedSlot ranks0941 6=true :=
  by decide +kernel

private theorem ordered_7_0941 : ledger0941.sortedSlot ranks0941 7=true :=
  by decide +kernel

private theorem names_0_0941 : ledger0941.coveredSlot ranks0941 0=true :=
  by decide +kernel

private theorem names_1_0941 : ledger0941.coveredSlot ranks0941 1=true :=
  by decide +kernel

private theorem names_2_0941 : ledger0941.coveredSlot ranks0941 2=true :=
  by decide +kernel

private theorem names_3_0941 : ledger0941.coveredSlot ranks0941 3=true :=
  by decide +kernel

private theorem names_4_0941 : ledger0941.coveredSlot ranks0941 4=true :=
  by decide +kernel

private theorem names_5_0941 : ledger0941.coveredSlot ranks0941 5=true :=
  by decide +kernel

private theorem names_6_0941 : ledger0941.coveredSlot ranks0941 6=true :=
  by decide +kernel

private theorem names_7_0941 : ledger0941.coveredSlot ranks0941 7=true :=
  by decide +kernel

private theorem checkedSlots0941 : ledger0941.slotChecks ranks0941=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0941.sortedSlot ranks0941 u && ledger0941.coveredSlot ranks0941 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0941,names_0_0941⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0941,names_1_0941⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0941,names_2_0941⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0941,names_3_0941⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0941,names_4_0941⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0941,names_5_0941⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0941,names_6_0941⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0941,names_7_0941⟩)

private theorem pair0_1_0941 : ledger0941.rawTestPair ranks0941 0 1=true :=
  by decide +kernel

private theorem pair0_2_0941 : ledger0941.rawTestPair ranks0941 0 2=true :=
  by decide +kernel

private theorem pair0_3_0941 : ledger0941.rawTestPair ranks0941 0 3=true :=
  by decide +kernel

private theorem pair0_4_0941 : ledger0941.rawTestPair ranks0941 0 4=true :=
  by decide +kernel

private theorem pair0_5_0941 : ledger0941.rawTestPair ranks0941 0 5=true :=
  by decide +kernel

private theorem pair0_6_0941 : ledger0941.rawTestPair ranks0941 0 6=true :=
  by decide +kernel

private theorem pair0_7_0941 : ledger0941.rawTestPair ranks0941 0 7=true :=
  by decide +kernel

private theorem pairs0_0941 : (List.finRange 8).all (ledger0941.rawTestPair ranks0941 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0941.rawTestPair ranks0941 0)
    (by decide +kernel) pair0_1_0941 pair0_2_0941 pair0_3_0941 pair0_4_0941 pair0_5_0941 pair0_6_0941 pair0_7_0941

private theorem pairs1_0941 : (List.finRange 8).all (ledger0941.rawTestPair ranks0941 1)=true :=
  by decide +kernel

private theorem pairs2_0941 : (List.finRange 8).all (ledger0941.rawTestPair ranks0941 2)=true :=
  by decide +kernel

private theorem pairs3_0941 : (List.finRange 8).all (ledger0941.rawTestPair ranks0941 3)=true :=
  by decide +kernel

private theorem pairs4_0941 : (List.finRange 8).all (ledger0941.rawTestPair ranks0941 4)=true :=
  by decide +kernel

private theorem pairs5_0941 : (List.finRange 8).all (ledger0941.rawTestPair ranks0941 5)=true :=
  by decide +kernel

private theorem pairs6_0941 : (List.finRange 8).all (ledger0941.rawTestPair ranks0941 6)=true :=
  by decide +kernel

private theorem pairs7_0941 : (List.finRange 8).all (ledger0941.rawTestPair ranks0941 7)=true :=
  by decide +kernel

private theorem tail_0_0941 : ledger0941.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0941 : ledger0941.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0941 : ledger0941.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0941 : ledger0941.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0941 : ledger0941.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0941 : ledger0941.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0941 : ledger0941.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0941 : ledger0941.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0941 : ledger0941.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0941 : ledger0941.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0941 : ledger0941.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0941 : ledger0941.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0941 : ledger0941.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0941 : ledger0941.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0941 : ledger0941.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0941 : ledger0941.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0941 : ledger0941.searchHeader ranks0941=true :=
  ledger0941.header_of_parts ranks0941 checkedSlots0941
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0941.rawTestPair ranks0941 u)) pairs0_0941 pairs1_0941 pairs2_0941 pairs3_0941 pairs4_0941 pairs5_0941 pairs6_0941 pairs7_0941)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0941.tailWindow) tail_0_0941 tail_1_0941 tail_2_0941 tail_3_0941 tail_4_0941 tail_5_0941 tail_6_0941 tail_7_0941 tail_8_0941 tail_9_0941 tail_10_0941 tail_11_0941 tail_12_0941 tail_13_0941 tail_14_0941 tail_15_0941)

private def state0941_0000 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(5,0,3),(6,1,3),(1,0,2)],[0,2,4,7],972029952⟩

private theorem verified0941_0000 : state0941_0000.Tested ledger0941 ranks0941 :=
  by decide +kernel

private def state0941_0001 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(5,0,3),(6,1,3),(1,0,3)],[0,2,4,7],916979712⟩

private theorem verified0941_0001 : state0941_0001.Tested ledger0941 ranks0941 :=
  by decide +kernel

private def state0941_0002 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,3),(6,1,3),(1,0,8)],[0,2,4,7],926810112⟩

private theorem verified0941_0002 : state0941_0002.Tested ledger0941 ranks0941 :=
  by decide +kernel

private def state0941_0003 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(5,0,3),(6,1,3)],[0,1,2,4,7],736100352⟩

private def saved0941_0003 : PriceSearch.Saved ledger0941 ranks0941 :=
  PriceSearch.Saved.insert state0941_0000 verified0941_0000 (
    PriceSearch.Saved.insert state0941_0001 verified0941_0001 (
    PriceSearch.Saved.insert state0941_0002 verified0941_0002 (
    PriceSearch.Saved.empty ledger0941 ranks0941)))

private theorem verified0941_0003 : state0941_0003.Tested ledger0941 ranks0941 :=
  saved0941_0003.completes state0941_0003 (by decide +kernel)

private def state0941_0004 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,3),(6,1,8)],[0,1,2,4,7],653524992⟩

private theorem verified0941_0004 : state0941_0004.Tested ledger0941 ranks0941 :=
  by decide +kernel

private def state0941_0005 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(5,0,3),(6,1,4)],[0,1,2,4,7],645660672⟩

private theorem verified0941_0005 : state0941_0005.Tested ledger0941 ranks0941 :=
  by decide +kernel

private def state0941_0006 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(5,0,3),(6,1,5)],[0,1,2,4,7],645660672⟩

private theorem verified0941_0006 : state0941_0006.Tested ledger0941 ranks0941 :=
  by decide +kernel

private def state0941_0007 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(5,0,3)],[0,1,2,4,6,7],511967232⟩

private def saved0941_0007 : PriceSearch.Saved ledger0941 ranks0941 :=
  PriceSearch.Saved.insert state0941_0003 verified0941_0003 (
    PriceSearch.Saved.insert state0941_0004 verified0941_0004 (
    PriceSearch.Saved.insert state0941_0005 verified0941_0005 (
    PriceSearch.Saved.insert state0941_0006 verified0941_0006 (
    PriceSearch.Saved.empty ledger0941 ranks0941))))

private theorem verified0941_0007 : state0941_0007.Tested ledger0941 ranks0941 :=
  saved0941_0007.completes state0941_0007 (by decide +kernel)

private def state0941_0008 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(5,0,1)],[0,1,2,4,6,7],492306432⟩

private theorem verified0941_0008 : state0941_0008.Tested ledger0941 ranks0941 :=
  by decide +kernel

private def state0941_0009 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,0,8)],[0,1,2,4,6,7],468713472⟩

private theorem verified0941_0009 : state0941_0009.Tested ledger0941 ranks0941 :=
  by decide +kernel

private def state0941_0010 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(5,0,2)],[0,1,2,4,6,7],460849152⟩

private theorem verified0941_0010 : state0941_0010.Tested ledger0941 ranks0941 :=
  by decide +kernel

private def state0941_0011 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(5,0,4)],[0,1,2,4,6,7],460849152⟩

private theorem verified0941_0011 : state0941_0011.Tested ledger0941 ranks0941 :=
  by decide +kernel

private def state0941_0012 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(5,0,5)],[0,1,2,4,6,7],460849152⟩

private theorem verified0941_0012 : state0941_0012.Tested ledger0941 ranks0941 :=
  by decide +kernel

private def state0941_0013 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(5,0,6)],[0,1,2,4,6,7],460849152⟩

private theorem verified0941_0013 : state0941_0013.Tested ledger0941 ranks0941 :=
  by decide +kernel

private def state0941_0014 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(5,0,7)],[0,1,2,4,6,7],460849152⟩

private theorem verified0941_0014 : state0941_0014.Tested ledger0941 ranks0941 :=
  by decide +kernel

private def state0941_0015 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,1)],[0,1,2,4,5,6,7],272105472⟩

private def saved0941_0015 : PriceSearch.Saved ledger0941 ranks0941 :=
  PriceSearch.Saved.insert state0941_0007 verified0941_0007 (
    PriceSearch.Saved.insert state0941_0008 verified0941_0008 (
    PriceSearch.Saved.insert state0941_0009 verified0941_0009 (
    PriceSearch.Saved.insert state0941_0010 verified0941_0010 (
    PriceSearch.Saved.insert state0941_0011 verified0941_0011 (
    PriceSearch.Saved.insert state0941_0012 verified0941_0012 (
    PriceSearch.Saved.insert state0941_0013 verified0941_0013 (
    PriceSearch.Saved.insert state0941_0014 verified0941_0014 (
    PriceSearch.Saved.empty ledger0941 ranks0941))))))))

private theorem verified0941_0015 : state0941_0015.Tested ledger0941 ranks0941 :=
  saved0941_0015.completes state0941_0015 (by decide +kernel)

private def state0941_0016 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,2)],[0,1,2,4,5,6,7],177733632⟩

private theorem verified0941_0016 : state0941_0016.Tested ledger0941 ranks0941 :=
  by decide +kernel

private def state0941_0017 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,8)],[0,1,2,4,5,6,7],169869312⟩

private theorem verified0941_0017 : state0941_0017.Tested ledger0941 ranks0941 :=
  by decide +kernel

private def state0941_0018 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,4)],[0,1,2,4,5,6,7],165937152⟩

private theorem verified0941_0018 : state0941_0018.Tested ledger0941 ranks0941 :=
  by decide +kernel

private def state0941_0019 : PriceSearch.SearchPosition := ledger0941.rootPosition

private def saved0941_0019 : PriceSearch.Saved ledger0941 ranks0941 :=
  PriceSearch.Saved.insert state0941_0015 verified0941_0015 (
    PriceSearch.Saved.insert state0941_0016 verified0941_0016 (
    PriceSearch.Saved.insert state0941_0017 verified0941_0017 (
    PriceSearch.Saved.insert state0941_0018 verified0941_0018 (
    PriceSearch.Saved.empty ledger0941 ranks0941))))

private theorem verified0941_0019 : state0941_0019.Tested ledger0941 ranks0941 :=
  saved0941_0019.completes state0941_0019 (by decide +kernel)

theorem covered0941 : ledger0941.Certificate :=
  ledger0941.certificate_search ranks0941 checkedHeader0941 verified0941_0019

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0899 : ledger0899.sortedSlot ranks0899 0=true :=
  by decide +kernel

private theorem ordered_1_0899 : ledger0899.sortedSlot ranks0899 1=true :=
  by decide +kernel

private theorem ordered_2_0899 : ledger0899.sortedSlot ranks0899 2=true :=
  by decide +kernel

private theorem ordered_3_0899 : ledger0899.sortedSlot ranks0899 3=true :=
  by decide +kernel

private theorem ordered_4_0899 : ledger0899.sortedSlot ranks0899 4=true :=
  by decide +kernel

private theorem ordered_5_0899 : ledger0899.sortedSlot ranks0899 5=true :=
  by decide +kernel

private theorem ordered_6_0899 : ledger0899.sortedSlot ranks0899 6=true :=
  by decide +kernel

private theorem ordered_7_0899 : ledger0899.sortedSlot ranks0899 7=true :=
  by decide +kernel

private theorem names_0_0899 : ledger0899.coveredSlot ranks0899 0=true :=
  by decide +kernel

private theorem names_1_0899 : ledger0899.coveredSlot ranks0899 1=true :=
  by decide +kernel

private theorem names_2_0899 : ledger0899.coveredSlot ranks0899 2=true :=
  by decide +kernel

private theorem names_3_0899 : ledger0899.coveredSlot ranks0899 3=true :=
  by decide +kernel

private theorem names_4_0899 : ledger0899.coveredSlot ranks0899 4=true :=
  by decide +kernel

private theorem names_5_0899 : ledger0899.coveredSlot ranks0899 5=true :=
  by decide +kernel

private theorem names_6_0899 : ledger0899.coveredSlot ranks0899 6=true :=
  by decide +kernel

private theorem names_7_0899 : ledger0899.coveredSlot ranks0899 7=true :=
  by decide +kernel

private theorem checkedSlots0899 : ledger0899.slotChecks ranks0899=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0899.sortedSlot ranks0899 u && ledger0899.coveredSlot ranks0899 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0899,names_0_0899⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0899,names_1_0899⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0899,names_2_0899⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0899,names_3_0899⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0899,names_4_0899⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0899,names_5_0899⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0899,names_6_0899⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0899,names_7_0899⟩)

private theorem pairs0_0899 : (List.finRange 8).all (ledger0899.rawTestPair ranks0899 0)=true :=
  by decide +kernel

private theorem pairs1_0899 : (List.finRange 8).all (ledger0899.rawTestPair ranks0899 1)=true :=
  by decide +kernel

private theorem pair2_3_0899 : ledger0899.rawTestPair ranks0899 2 3=true :=
  by decide +kernel

private theorem pair2_4_0899 : ledger0899.rawTestPair ranks0899 2 4=true :=
  by decide +kernel

private theorem pair2_5_0899 : ledger0899.rawTestPair ranks0899 2 5=true :=
  by decide +kernel

private theorem pair2_6_0899 : ledger0899.rawTestPair ranks0899 2 6=true :=
  by decide +kernel

private theorem pair2_7_0899 : ledger0899.rawTestPair ranks0899 2 7=true :=
  by decide +kernel

private theorem pairs2_0899 : (List.finRange 8).all (ledger0899.rawTestPair ranks0899 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0899.rawTestPair ranks0899 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0899 pair2_4_0899 pair2_5_0899 pair2_6_0899 pair2_7_0899

private theorem pairs3_0899 : (List.finRange 8).all (ledger0899.rawTestPair ranks0899 3)=true :=
  by decide +kernel

private theorem pairs4_0899 : (List.finRange 8).all (ledger0899.rawTestPair ranks0899 4)=true :=
  by decide +kernel

private theorem pairs5_0899 : (List.finRange 8).all (ledger0899.rawTestPair ranks0899 5)=true :=
  by decide +kernel

private theorem pairs6_0899 : (List.finRange 8).all (ledger0899.rawTestPair ranks0899 6)=true :=
  by decide +kernel

private theorem pairs7_0899 : (List.finRange 8).all (ledger0899.rawTestPair ranks0899 7)=true :=
  by decide +kernel

private theorem tail_0_0899 : ledger0899.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0899 : ledger0899.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0899 : ledger0899.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0899 : ledger0899.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0899 : ledger0899.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0899 : ledger0899.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0899 : ledger0899.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0899 : ledger0899.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0899 : ledger0899.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0899 : ledger0899.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0899 : ledger0899.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0899 : ledger0899.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0899 : ledger0899.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0899 : ledger0899.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0899 : ledger0899.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0899 : ledger0899.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0899 : ledger0899.searchHeader ranks0899=true :=
  ledger0899.header_of_parts ranks0899 checkedSlots0899
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0899.rawTestPair ranks0899 u)) pairs0_0899 pairs1_0899 pairs2_0899 pairs3_0899 pairs4_0899 pairs5_0899 pairs6_0899 pairs7_0899)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0899.tailWindow) tail_0_0899 tail_1_0899 tail_2_0899 tail_3_0899 tail_4_0899 tail_5_0899 tail_6_0899 tail_7_0899 tail_8_0899 tail_9_0899 tail_10_0899 tail_11_0899 tail_12_0899 tail_13_0899 tail_14_0899 tail_15_0899)

private def state0899_0000 : PriceSearch.SearchPosition := ⟨2,8,[(1,0,1),(5,0,3),(6,1,3),(0,1,2),(7,0,4),(4,1,4)],[2,3],1388183552⟩

private theorem verified0899_0000 : state0899_0000.Tested ledger0899 ranks0899 :=
  by decide +kernel

private def state0899_0001 : PriceSearch.SearchPosition := ⟨3,8,[(1,0,1),(5,0,3),(6,1,3),(0,1,2),(7,0,4)],[2,3,4],1169129472⟩

private def saved0899_0001 : PriceSearch.Saved ledger0899 ranks0899 :=
  PriceSearch.Saved.insert state0899_0000 verified0899_0000 (
    PriceSearch.Saved.empty ledger0899 ranks0899)

private theorem verified0899_0001 : state0899_0001.Tested ledger0899 ranks0899 :=
  saved0899_0001.completes state0899_0001 (by decide +kernel)

private def state0899_0002 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(5,0,3),(6,1,3),(0,1,2),(7,0,8)],[2,3,4],1126391808⟩

private theorem verified0899_0002 : state0899_0002.Tested ledger0899 ranks0899 :=
  by decide +kernel

private def state0899_0003 : PriceSearch.SearchPosition := ⟨4,8,[(1,0,1),(5,0,3),(6,1,3),(0,1,2)],[2,3,4,7],969736192⟩

private def saved0899_0003 : PriceSearch.Saved ledger0899 ranks0899 :=
  PriceSearch.Saved.insert state0899_0001 verified0899_0001 (
    PriceSearch.Saved.insert state0899_0002 verified0899_0002 (
    PriceSearch.Saved.empty ledger0899 ranks0899))

private theorem verified0899_0003 : state0899_0003.Tested ledger0899 ranks0899 :=
  saved0899_0003.completes state0899_0003 (by decide +kernel)

private def state0899_0004 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(5,0,3),(6,1,3),(0,1,8)],[2,3,4,7],911351808⟩

private theorem verified0899_0004 : state0899_0004.Tested ledger0899 ranks0899 :=
  by decide +kernel

private def state0899_0005 : PriceSearch.SearchPosition := ⟨4,8,[(1,0,1),(5,0,3),(6,1,3),(0,1,5)],[2,3,4,7],909508608⟩

private theorem verified0899_0005 : state0899_0005.Tested ledger0899 ranks0899 :=
  by decide +kernel

private def state0899_0006 : PriceSearch.SearchPosition := ⟨4,8,[(1,0,1),(5,0,3),(6,1,3),(0,1,7)],[2,3,4,7],908279808⟩

private theorem verified0899_0006 : state0899_0006.Tested ledger0899 ranks0899 :=
  by decide +kernel

private def state0899_0007 : PriceSearch.SearchPosition := ⟨4,8,[(1,0,1),(5,0,3),(6,1,3),(0,1,6)],[2,3,4,7],900907008⟩

private theorem verified0899_0007 : state0899_0007.Tested ledger0899 ranks0899 :=
  by decide +kernel

private def state0899_0008 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,3),(6,1,3)],[0,2,3,4,7],737738752⟩

private def saved0899_0008 : PriceSearch.Saved ledger0899 ranks0899 :=
  PriceSearch.Saved.insert state0899_0003 verified0899_0003 (
    PriceSearch.Saved.insert state0899_0004 verified0899_0004 (
    PriceSearch.Saved.insert state0899_0005 verified0899_0005 (
    PriceSearch.Saved.insert state0899_0006 verified0899_0006 (
    PriceSearch.Saved.insert state0899_0007 verified0899_0007 (
    PriceSearch.Saved.empty ledger0899 ranks0899)))))

private theorem verified0899_0008 : state0899_0008.Tested ledger0899 ranks0899 :=
  saved0899_0008.completes state0899_0008 (by decide +kernel)

private def state0899_0009 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(5,0,3),(6,1,8)],[0,2,3,4,7],664485888⟩

private theorem verified0899_0009 : state0899_0009.Tested ledger0899 ranks0899 :=
  by decide +kernel

private def state0899_0010 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,3),(6,1,7)],[0,2,3,4,7],661291008⟩

private theorem verified0899_0010 : state0899_0010.Tested ledger0899 ranks0899 :=
  by decide +kernel

private def state0899_0011 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,3),(6,1,5)],[0,2,3,4,7],660307968⟩

private theorem verified0899_0011 : state0899_0011.Tested ledger0899 ranks0899 :=
  by decide +kernel

private def state0899_0012 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,3),(6,1,2)],[0,2,3,4,7],663748608⟩

private theorem verified0899_0012 : state0899_0012.Tested ledger0899 ranks0899 :=
  by decide +kernel

private def state0899_0013 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,3),(6,1,4)],[0,2,3,4,7],667189248⟩

private theorem verified0899_0013 : state0899_0013.Tested ledger0899 ranks0899 :=
  by decide +kernel

private def state0899_0014 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(5,0,3)],[0,2,3,4,6,7],501972992⟩

private def saved0899_0014 : PriceSearch.Saved ledger0899 ranks0899 :=
  PriceSearch.Saved.insert state0899_0008 verified0899_0008 (
    PriceSearch.Saved.insert state0899_0009 verified0899_0009 (
    PriceSearch.Saved.insert state0899_0010 verified0899_0010 (
    PriceSearch.Saved.insert state0899_0011 verified0899_0011 (
    PriceSearch.Saved.insert state0899_0012 verified0899_0012 (
    PriceSearch.Saved.insert state0899_0013 verified0899_0013 (
    PriceSearch.Saved.empty ledger0899 ranks0899))))))

private theorem verified0899_0014 : state0899_0014.Tested ledger0899 ranks0899 :=
  saved0899_0014.completes state0899_0014 (by decide +kernel)

private def state0899_0015 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(5,0,8)],[0,2,3,4,6,7],445390848⟩

private theorem verified0899_0015 : state0899_0015.Tested ledger0899 ranks0899 :=
  by decide +kernel

private def state0899_0016 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(5,0,4)],[0,2,3,4,6,7],446251008⟩

private theorem verified0899_0016 : state0899_0016.Tested ledger0899 ranks0899 :=
  by decide +kernel

private def state0899_0017 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(5,0,5)],[0,2,3,4,6,7],436174848⟩

private theorem verified0899_0017 : state0899_0017.Tested ledger0899 ranks0899 :=
  by decide +kernel

private def state0899_0018 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(5,0,7)],[0,2,3,4,6,7],440598528⟩

private theorem verified0899_0018 : state0899_0018.Tested ledger0899 ranks0899 :=
  by decide +kernel

private def state0899_0019 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(5,0,2)],[0,2,3,4,6,7],438386688⟩

private theorem verified0899_0019 : state0899_0019.Tested ledger0899 ranks0899 :=
  by decide +kernel

private def state0899_0020 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(5,0,1)],[0,2,3,4,6,7],432734208⟩

private theorem verified0899_0020 : state0899_0020.Tested ledger0899 ranks0899 :=
  by decide +kernel

private def state0899_0021 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,1)],[0,2,3,4,5,6,7],265551872⟩

private def saved0899_0021 : PriceSearch.Saved ledger0899 ranks0899 :=
  PriceSearch.Saved.insert state0899_0014 verified0899_0014 (
    PriceSearch.Saved.insert state0899_0015 verified0899_0015 (
    PriceSearch.Saved.insert state0899_0016 verified0899_0016 (
    PriceSearch.Saved.insert state0899_0017 verified0899_0017 (
    PriceSearch.Saved.insert state0899_0018 verified0899_0018 (
    PriceSearch.Saved.insert state0899_0019 verified0899_0019 (
    PriceSearch.Saved.insert state0899_0020 verified0899_0020 (
    PriceSearch.Saved.empty ledger0899 ranks0899)))))))

private theorem verified0899_0021 : state0899_0021.Tested ledger0899 ranks0899 :=
  saved0899_0021.completes state0899_0021 (by decide +kernel)

private def state0899_0022 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,2)],[0,2,3,4,5,6,7],190169088⟩

private theorem verified0899_0022 : state0899_0022.Tested ledger0899 ranks0899 :=
  by decide +kernel

private def state0899_0023 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,3)],[0,2,3,4,5,6,7],198033408⟩

private theorem verified0899_0023 : state0899_0023.Tested ledger0899 ranks0899 :=
  by decide +kernel

private def state0899_0024 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,8)],[0,2,3,4,5,6,7],191152128⟩

private theorem verified0899_0024 : state0899_0024.Tested ledger0899 ranks0899 :=
  by decide +kernel

private def state0899_0025 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,5)],[0,2,3,4,5,6,7],190906368⟩

private theorem verified0899_0025 : state0899_0025.Tested ledger0899 ranks0899 :=
  by decide +kernel

private def state0899_0026 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,6)],[0,2,3,4,5,6,7],182157312⟩

private theorem verified0899_0026 : state0899_0026.Tested ledger0899 ranks0899 :=
  by decide +kernel

private def state0899_0027 : PriceSearch.SearchPosition := ledger0899.rootPosition

private def saved0899_0027 : PriceSearch.Saved ledger0899 ranks0899 :=
  PriceSearch.Saved.insert state0899_0021 verified0899_0021 (
    PriceSearch.Saved.insert state0899_0022 verified0899_0022 (
    PriceSearch.Saved.insert state0899_0023 verified0899_0023 (
    PriceSearch.Saved.insert state0899_0024 verified0899_0024 (
    PriceSearch.Saved.insert state0899_0025 verified0899_0025 (
    PriceSearch.Saved.insert state0899_0026 verified0899_0026 (
    PriceSearch.Saved.empty ledger0899 ranks0899))))))

private theorem verified0899_0027 : state0899_0027.Tested ledger0899 ranks0899 :=
  saved0899_0027.completes state0899_0027 (by decide +kernel)

theorem covered0899 : ledger0899.Certificate :=
  ledger0899.certificate_search ranks0899 checkedHeader0899 verified0899_0027

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0942 : ledger0942.sortedSlot ranks0942 0=true :=
  by decide +kernel

private theorem ordered_1_0942 : ledger0942.sortedSlot ranks0942 1=true :=
  by decide +kernel

private theorem ordered_2_0942 : ledger0942.sortedSlot ranks0942 2=true :=
  by decide +kernel

private theorem ordered_3_0942 : ledger0942.sortedSlot ranks0942 3=true :=
  by decide +kernel

private theorem ordered_4_0942 : ledger0942.sortedSlot ranks0942 4=true :=
  by decide +kernel

private theorem ordered_5_0942 : ledger0942.sortedSlot ranks0942 5=true :=
  by decide +kernel

private theorem ordered_6_0942 : ledger0942.sortedSlot ranks0942 6=true :=
  by decide +kernel

private theorem ordered_7_0942 : ledger0942.sortedSlot ranks0942 7=true :=
  by decide +kernel

private theorem names_0_0942 : ledger0942.coveredSlot ranks0942 0=true :=
  by decide +kernel

private theorem names_1_0942 : ledger0942.coveredSlot ranks0942 1=true :=
  by decide +kernel

private theorem names_2_0942 : ledger0942.coveredSlot ranks0942 2=true :=
  by decide +kernel

private theorem names_3_0942 : ledger0942.coveredSlot ranks0942 3=true :=
  by decide +kernel

private theorem names_4_0942 : ledger0942.coveredSlot ranks0942 4=true :=
  by decide +kernel

private theorem names_5_0942 : ledger0942.coveredSlot ranks0942 5=true :=
  by decide +kernel

private theorem names_6_0942 : ledger0942.coveredSlot ranks0942 6=true :=
  by decide +kernel

private theorem names_7_0942 : ledger0942.coveredSlot ranks0942 7=true :=
  by decide +kernel

private theorem checkedSlots0942 : ledger0942.slotChecks ranks0942=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0942.sortedSlot ranks0942 u && ledger0942.coveredSlot ranks0942 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0942,names_0_0942⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0942,names_1_0942⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0942,names_2_0942⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0942,names_3_0942⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0942,names_4_0942⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0942,names_5_0942⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0942,names_6_0942⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0942,names_7_0942⟩)

private theorem pair0_1_0942 : ledger0942.rawTestPair ranks0942 0 1=true :=
  by decide +kernel

private theorem pair0_2_0942 : ledger0942.rawTestPair ranks0942 0 2=true :=
  by decide +kernel

private theorem pair0_3_0942 : ledger0942.rawTestPair ranks0942 0 3=true :=
  by decide +kernel

private theorem pair0_4_0942 : ledger0942.rawTestPair ranks0942 0 4=true :=
  by decide +kernel

private theorem pair0_5_0942 : ledger0942.rawTestPair ranks0942 0 5=true :=
  by decide +kernel

private theorem pair0_7_0942 : ledger0942.rawTestPair ranks0942 0 7=true :=
  by decide +kernel

private theorem pairs0_0942 : (List.finRange 8).all (ledger0942.rawTestPair ranks0942 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0942.rawTestPair ranks0942 0)
    (by decide +kernel) pair0_1_0942 pair0_2_0942 pair0_3_0942 pair0_4_0942 pair0_5_0942 (by decide +kernel) pair0_7_0942

private theorem pairs1_0942 : (List.finRange 8).all (ledger0942.rawTestPair ranks0942 1)=true :=
  by decide +kernel

private theorem pairs2_0942 : (List.finRange 8).all (ledger0942.rawTestPair ranks0942 2)=true :=
  by decide +kernel

private theorem pairs3_0942 : (List.finRange 8).all (ledger0942.rawTestPair ranks0942 3)=true :=
  by decide +kernel

private theorem pairs4_0942 : (List.finRange 8).all (ledger0942.rawTestPair ranks0942 4)=true :=
  by decide +kernel

private theorem pairs5_0942 : (List.finRange 8).all (ledger0942.rawTestPair ranks0942 5)=true :=
  by decide +kernel

private theorem pairs6_0942 : (List.finRange 8).all (ledger0942.rawTestPair ranks0942 6)=true :=
  by decide +kernel

private theorem pairs7_0942 : (List.finRange 8).all (ledger0942.rawTestPair ranks0942 7)=true :=
  by decide +kernel

private theorem tail_0_0942 : ledger0942.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0942 : ledger0942.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0942 : ledger0942.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0942 : ledger0942.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0942 : ledger0942.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0942 : ledger0942.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0942 : ledger0942.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0942 : ledger0942.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0942 : ledger0942.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0942 : ledger0942.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0942 : ledger0942.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0942 : ledger0942.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0942 : ledger0942.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0942 : ledger0942.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0942 : ledger0942.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0942 : ledger0942.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0942 : ledger0942.searchHeader ranks0942=true :=
  ledger0942.header_of_parts ranks0942 checkedSlots0942
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0942.rawTestPair ranks0942 u)) pairs0_0942 pairs1_0942 pairs2_0942 pairs3_0942 pairs4_0942 pairs5_0942 pairs6_0942 pairs7_0942)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0942.tailWindow) tail_0_0942 tail_1_0942 tail_2_0942 tail_3_0942 tail_4_0942 tail_5_0942 tail_6_0942 tail_7_0942 tail_8_0942 tail_9_0942 tail_10_0942 tail_11_0942 tail_12_0942 tail_13_0942 tail_14_0942 tail_15_0942)

private def state0942_0000 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,3),(2,1,2),(1,0,2)],[0,4,6,7],970063872⟩

private theorem verified0942_0000 : state0942_0000.Tested ledger0942 ranks0942 :=
  by decide +kernel

private def state0942_0001 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,3),(2,1,2),(1,0,9)],[0,4,6,7],901251072⟩

private theorem verified0942_0001 : state0942_0001.Tested ledger0942 ranks0942 :=
  by decide +kernel

private def state0942_0002 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,3),(2,1,2)],[0,1,4,6,7],734134272⟩

private def saved0942_0002 : PriceSearch.Saved ledger0942 ranks0942 :=
  PriceSearch.Saved.insert state0942_0000 verified0942_0000 (
    PriceSearch.Saved.insert state0942_0001 verified0942_0001 (
    PriceSearch.Saved.empty ledger0942 ranks0942))

private theorem verified0942_0002 : state0942_0002.Tested ledger0942 ranks0942 :=
  saved0942_0002.completes state0942_0002 (by decide +kernel)

private def state0942_0003 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,3),(2,1,3)],[0,1,4,6,7],696778752⟩

private theorem verified0942_0003 : state0942_0003.Tested ledger0942 ranks0942 :=
  by decide +kernel

private def state0942_0004 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,3),(2,1,9)],[0,1,4,6,7],681050112⟩

private theorem verified0942_0004 : state0942_0004.Tested ledger0942 ranks0942 :=
  by decide +kernel

private def state0942_0005 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,3),(2,1,7)],[0,1,4,6,7],677117952⟩

private theorem verified0942_0005 : state0942_0005.Tested ledger0942 ranks0942 :=
  by decide +kernel

private def state0942_0006 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,3),(2,1,8)],[0,1,4,6,7],677117952⟩

private theorem verified0942_0006 : state0942_0006.Tested ledger0942 ranks0942 :=
  by decide +kernel

private def state0942_0007 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,3),(2,1,4)],[0,1,4,6,7],675151872⟩

private theorem verified0942_0007 : state0942_0007.Tested ledger0942 ranks0942 :=
  by decide +kernel

private def state0942_0008 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,3),(2,1,5)],[0,1,4,6,7],675151872⟩

private theorem verified0942_0008 : state0942_0008.Tested ledger0942 ranks0942 :=
  by decide +kernel

private def state0942_0009 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,3),(2,1,6)],[0,1,4,6,7],671219712⟩

private theorem verified0942_0009 : state0942_0009.Tested ledger0942 ranks0942 :=
  by decide +kernel

private def state0942_0010 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,1),(2,1,2),(1,0,2)],[0,4,6,7],953155584⟩

private theorem verified0942_0010 : state0942_0010.Tested ledger0942 ranks0942 :=
  by decide +kernel

private def state0942_0011 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,1),(2,1,2)],[0,1,4,6,7],712507392⟩

private def saved0942_0011 : PriceSearch.Saved ledger0942 ranks0942 :=
  PriceSearch.Saved.insert state0942_0010 verified0942_0010 (
    PriceSearch.Saved.empty ledger0942 ranks0942)

private theorem verified0942_0011 : state0942_0011.Tested ledger0942 ranks0942 :=
  saved0942_0011.completes state0942_0011 (by decide +kernel)

private def state0942_0012 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,0,3)],[0,1,2,4,6,7],506068992⟩

private def saved0942_0012 : PriceSearch.Saved ledger0942 ranks0942 :=
  PriceSearch.Saved.insert state0942_0002 verified0942_0002 (
    PriceSearch.Saved.insert state0942_0003 verified0942_0003 (
    PriceSearch.Saved.insert state0942_0004 verified0942_0004 (
    PriceSearch.Saved.insert state0942_0005 verified0942_0005 (
    PriceSearch.Saved.insert state0942_0006 verified0942_0006 (
    PriceSearch.Saved.insert state0942_0007 verified0942_0007 (
    PriceSearch.Saved.insert state0942_0008 verified0942_0008 (
    PriceSearch.Saved.insert state0942_0009 verified0942_0009 (
    PriceSearch.Saved.empty ledger0942 ranks0942))))))))

private theorem verified0942_0012 : state0942_0012.Tested ledger0942 ranks0942 :=
  saved0942_0012.completes state0942_0012 (by decide +kernel)

private def state0942_0013 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,0,1)],[0,1,2,4,6,7],476577792⟩

private def saved0942_0013 : PriceSearch.Saved ledger0942 ranks0942 :=
  PriceSearch.Saved.insert state0942_0011 verified0942_0011 (
    PriceSearch.Saved.empty ledger0942 ranks0942)

private theorem verified0942_0013 : state0942_0013.Tested ledger0942 ranks0942 :=
  saved0942_0013.completes state0942_0013 (by decide +kernel)

private def state0942_0014 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,0,9)],[0,1,2,4,6,7],460849152⟩

private theorem verified0942_0014 : state0942_0014.Tested ledger0942 ranks0942 :=
  by decide +kernel

private def state0942_0015 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,0,7)],[0,1,2,4,6,7],456916992⟩

private theorem verified0942_0015 : state0942_0015.Tested ledger0942 ranks0942 :=
  by decide +kernel

private def state0942_0016 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,0,8)],[0,1,2,4,6,7],456916992⟩

private theorem verified0942_0016 : state0942_0016.Tested ledger0942 ranks0942 :=
  by decide +kernel

private def state0942_0017 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,0,6)],[0,1,2,4,6,7],452984832⟩

private theorem verified0942_0017 : state0942_0017.Tested ledger0942 ranks0942 :=
  by decide +kernel

private def state0942_0018 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,0,5)],[0,1,2,4,6,7],452984832⟩

private theorem verified0942_0018 : state0942_0018.Tested ledger0942 ranks0942 :=
  by decide +kernel

private def state0942_0019 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,0,4)],[0,1,2,4,6,7],449052672⟩

private theorem verified0942_0019 : state0942_0019.Tested ledger0942 ranks0942 :=
  by decide +kernel

private def state0942_0020 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,0,2)],[0,1,2,4,6,7],460849152⟩

private theorem verified0942_0020 : state0942_0020.Tested ledger0942 ranks0942 :=
  by decide +kernel

private def state0942_0021 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],272105472⟩

private def saved0942_0021 : PriceSearch.Saved ledger0942 ranks0942 :=
  PriceSearch.Saved.insert state0942_0012 verified0942_0012 (
    PriceSearch.Saved.insert state0942_0013 verified0942_0013 (
    PriceSearch.Saved.insert state0942_0014 verified0942_0014 (
    PriceSearch.Saved.insert state0942_0015 verified0942_0015 (
    PriceSearch.Saved.insert state0942_0016 verified0942_0016 (
    PriceSearch.Saved.insert state0942_0017 verified0942_0017 (
    PriceSearch.Saved.insert state0942_0018 verified0942_0018 (
    PriceSearch.Saved.insert state0942_0019 verified0942_0019 (
    PriceSearch.Saved.insert state0942_0020 verified0942_0020 (
    PriceSearch.Saved.empty ledger0942 ranks0942)))))))))

private theorem verified0942_0021 : state0942_0021.Tested ledger0942 ranks0942 :=
  saved0942_0021.completes state0942_0021 (by decide +kernel)

private def state0942_0022 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],181665792⟩

private theorem verified0942_0022 : state0942_0022.Tested ledger0942 ranks0942 :=
  by decide +kernel

private def state0942_0023 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,3)],[0,1,2,4,5,6,7],175767552⟩

private theorem verified0942_0023 : state0942_0023.Tested ledger0942 ranks0942 :=
  by decide +kernel

private def state0942_0024 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,2)],[0,1,2,4,5,6,7],193462272⟩

private theorem verified0942_0024 : state0942_0024.Tested ledger0942 ranks0942 :=
  by decide +kernel

private def state0942_0025 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,7)],[0,1,2,4,5,6,7],179699712⟩

private theorem verified0942_0025 : state0942_0025.Tested ledger0942 ranks0942 :=
  by decide +kernel

private def state0942_0026 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,8)],[0,1,2,4,5,6,7],179699712⟩

private theorem verified0942_0026 : state0942_0026.Tested ledger0942 ranks0942 :=
  by decide +kernel

private def state0942_0027 : PriceSearch.SearchPosition := ledger0942.rootPosition

private def saved0942_0027 : PriceSearch.Saved ledger0942 ranks0942 :=
  PriceSearch.Saved.insert state0942_0021 verified0942_0021 (
    PriceSearch.Saved.insert state0942_0022 verified0942_0022 (
    PriceSearch.Saved.insert state0942_0023 verified0942_0023 (
    PriceSearch.Saved.insert state0942_0024 verified0942_0024 (
    PriceSearch.Saved.insert state0942_0025 verified0942_0025 (
    PriceSearch.Saved.insert state0942_0026 verified0942_0026 (
    PriceSearch.Saved.empty ledger0942 ranks0942))))))

private theorem verified0942_0027 : state0942_0027.Tested ledger0942 ranks0942 :=
  saved0942_0027.completes state0942_0027 (by decide +kernel)

theorem covered0942 : ledger0942.Certificate :=
  ledger0942.certificate_search ranks0942 checkedHeader0942 verified0942_0027

end Levine.BookPair.PriceChecks
