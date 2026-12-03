import Levine.BookPairPriceData.Part038
import Levine.BookPairPriceRankData.Part038
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0862 : ledger0862.sortedSlot ranks0862 0=true :=
  by decide +kernel

private theorem ordered_1_0862 : ledger0862.sortedSlot ranks0862 1=true :=
  by decide +kernel

private theorem ordered_2_0862 : ledger0862.sortedSlot ranks0862 2=true :=
  by decide +kernel

private theorem ordered_3_0862 : ledger0862.sortedSlot ranks0862 3=true :=
  by decide +kernel

private theorem ordered_4_0862 : ledger0862.sortedSlot ranks0862 4=true :=
  by decide +kernel

private theorem ordered_5_0862 : ledger0862.sortedSlot ranks0862 5=true :=
  by decide +kernel

private theorem ordered_6_0862 : ledger0862.sortedSlot ranks0862 6=true :=
  by decide +kernel

private theorem ordered_7_0862 : ledger0862.sortedSlot ranks0862 7=true :=
  by decide +kernel

private theorem names_0_0862 : ledger0862.coveredSlot ranks0862 0=true :=
  by decide +kernel

private theorem names_1_0862 : ledger0862.coveredSlot ranks0862 1=true :=
  by decide +kernel

private theorem names_2_0862 : ledger0862.coveredSlot ranks0862 2=true :=
  by decide +kernel

private theorem names_3_0862 : ledger0862.coveredSlot ranks0862 3=true :=
  by decide +kernel

private theorem names_4_0862 : ledger0862.coveredSlot ranks0862 4=true :=
  by decide +kernel

private theorem names_5_0862 : ledger0862.coveredSlot ranks0862 5=true :=
  by decide +kernel

private theorem names_6_0862 : ledger0862.coveredSlot ranks0862 6=true :=
  by decide +kernel

private theorem names_7_0862 : ledger0862.coveredSlot ranks0862 7=true :=
  by decide +kernel

private theorem checkedSlots0862 : ledger0862.slotChecks ranks0862=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0862.sortedSlot ranks0862 u && ledger0862.coveredSlot ranks0862 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0862,names_0_0862⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0862,names_1_0862⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0862,names_2_0862⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0862,names_3_0862⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0862,names_4_0862⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0862,names_5_0862⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0862,names_6_0862⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0862,names_7_0862⟩)

private theorem pairs0_0862 : (List.finRange 8).all (ledger0862.rawTestPair ranks0862 0)=true :=
  by decide +kernel

private theorem pairs1_0862 : (List.finRange 8).all (ledger0862.rawTestPair ranks0862 1)=true :=
  by decide +kernel

private theorem pairs2_0862 : (List.finRange 8).all (ledger0862.rawTestPair ranks0862 2)=true :=
  by decide +kernel

private theorem pairs3_0862 : (List.finRange 8).all (ledger0862.rawTestPair ranks0862 3)=true :=
  by decide +kernel

private theorem pairs4_0862 : (List.finRange 8).all (ledger0862.rawTestPair ranks0862 4)=true :=
  by decide +kernel

private theorem pairs5_0862 : (List.finRange 8).all (ledger0862.rawTestPair ranks0862 5)=true :=
  by decide +kernel

private theorem pairs6_0862 : (List.finRange 8).all (ledger0862.rawTestPair ranks0862 6)=true :=
  by decide +kernel

private theorem pairs7_0862 : (List.finRange 8).all (ledger0862.rawTestPair ranks0862 7)=true :=
  by decide +kernel

private theorem tail_0_0862 : ledger0862.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0862 : ledger0862.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0862 : ledger0862.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0862 : ledger0862.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0862 : ledger0862.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0862 : ledger0862.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0862 : ledger0862.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0862 : ledger0862.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0862 : ledger0862.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0862 : ledger0862.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0862 : ledger0862.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0862 : ledger0862.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0862 : ledger0862.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0862 : ledger0862.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0862 : ledger0862.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0862 : ledger0862.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0862 : ledger0862.searchHeader ranks0862=true :=
  ledger0862.header_of_parts ranks0862 checkedSlots0862
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0862.rawTestPair ranks0862 u)) pairs0_0862 pairs1_0862 pairs2_0862 pairs3_0862 pairs4_0862 pairs5_0862 pairs6_0862 pairs7_0862)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0862.tailWindow) tail_0_0862 tail_1_0862 tail_2_0862 tail_3_0862 tail_4_0862 tail_5_0862 tail_6_0862 tail_7_0862 tail_8_0862 tail_9_0862 tail_10_0862 tail_11_0862 tail_12_0862 tail_13_0862 tail_14_0862 tail_15_0862)

theorem covered0862 : ledger0862.Certificate :=
  ledger0862.certificate_search ranks0862 checkedHeader0862 (by decide +kernel)

private theorem ordered_0_0753 : ledger0753.sortedSlot ranks0753 0=true :=
  by decide +kernel

private theorem ordered_1_0753 : ledger0753.sortedSlot ranks0753 1=true :=
  by decide +kernel

private theorem ordered_2_0753 : ledger0753.sortedSlot ranks0753 2=true :=
  by decide +kernel

private theorem ordered_3_0753 : ledger0753.sortedSlot ranks0753 3=true :=
  by decide +kernel

private theorem ordered_4_0753 : ledger0753.sortedSlot ranks0753 4=true :=
  by decide +kernel

private theorem ordered_5_0753 : ledger0753.sortedSlot ranks0753 5=true :=
  by decide +kernel

private theorem ordered_6_0753 : ledger0753.sortedSlot ranks0753 6=true :=
  by decide +kernel

private theorem ordered_7_0753 : ledger0753.sortedSlot ranks0753 7=true :=
  by decide +kernel

private theorem names_0_0753 : ledger0753.coveredSlot ranks0753 0=true :=
  by decide +kernel

private theorem names_1_0753 : ledger0753.coveredSlot ranks0753 1=true :=
  by decide +kernel

private theorem names_2_0753 : ledger0753.coveredSlot ranks0753 2=true :=
  by decide +kernel

private theorem names_3_0753 : ledger0753.coveredSlot ranks0753 3=true :=
  by decide +kernel

private theorem names_4_0753 : ledger0753.coveredSlot ranks0753 4=true :=
  by decide +kernel

private theorem names_5_0753 : ledger0753.coveredSlot ranks0753 5=true :=
  by decide +kernel

private theorem names_6_0753 : ledger0753.coveredSlot ranks0753 6=true :=
  by decide +kernel

private theorem names_7_0753 : ledger0753.coveredSlot ranks0753 7=true :=
  by decide +kernel

private theorem checkedSlots0753 : ledger0753.slotChecks ranks0753=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0753.sortedSlot ranks0753 u && ledger0753.coveredSlot ranks0753 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0753,names_0_0753⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0753,names_1_0753⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0753,names_2_0753⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0753,names_3_0753⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0753,names_4_0753⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0753,names_5_0753⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0753,names_6_0753⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0753,names_7_0753⟩)

private theorem pairs0_0753 : (List.finRange 8).all (ledger0753.rawTestPair ranks0753 0)=true :=
  by decide +kernel

private theorem pairs1_0753 : (List.finRange 8).all (ledger0753.rawTestPair ranks0753 1)=true :=
  by decide +kernel

private theorem pair2_3_0753 : ledger0753.rawTestPair ranks0753 2 3=true :=
  by decide +kernel

private theorem pair2_4_0753 : ledger0753.rawTestPair ranks0753 2 4=true :=
  by decide +kernel

private theorem pair2_5_0753 : ledger0753.rawTestPair ranks0753 2 5=true :=
  by decide +kernel

private theorem pair2_6_0753 : ledger0753.rawTestPair ranks0753 2 6=true :=
  by decide +kernel

private theorem pair2_7_0753 : ledger0753.rawTestPair ranks0753 2 7=true :=
  by decide +kernel

private theorem pairs2_0753 : (List.finRange 8).all (ledger0753.rawTestPair ranks0753 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0753.rawTestPair ranks0753 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0753 pair2_4_0753 pair2_5_0753 pair2_6_0753 pair2_7_0753

private theorem pairs3_0753 : (List.finRange 8).all (ledger0753.rawTestPair ranks0753 3)=true :=
  by decide +kernel

private theorem pairs4_0753 : (List.finRange 8).all (ledger0753.rawTestPair ranks0753 4)=true :=
  by decide +kernel

private theorem pairs5_0753 : (List.finRange 8).all (ledger0753.rawTestPair ranks0753 5)=true :=
  by decide +kernel

private theorem pairs6_0753 : (List.finRange 8).all (ledger0753.rawTestPair ranks0753 6)=true :=
  by decide +kernel

private theorem pairs7_0753 : (List.finRange 8).all (ledger0753.rawTestPair ranks0753 7)=true :=
  by decide +kernel

private theorem tail_0_0753 : ledger0753.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0753 : ledger0753.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0753 : ledger0753.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0753 : ledger0753.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0753 : ledger0753.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0753 : ledger0753.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0753 : ledger0753.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0753 : ledger0753.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0753 : ledger0753.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0753 : ledger0753.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0753 : ledger0753.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0753 : ledger0753.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0753 : ledger0753.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0753 : ledger0753.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0753 : ledger0753.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0753 : ledger0753.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0753 : ledger0753.searchHeader ranks0753=true :=
  ledger0753.header_of_parts ranks0753 checkedSlots0753
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0753.rawTestPair ranks0753 u)) pairs0_0753 pairs1_0753 pairs2_0753 pairs3_0753 pairs4_0753 pairs5_0753 pairs6_0753 pairs7_0753)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0753.tailWindow) tail_0_0753 tail_1_0753 tail_2_0753 tail_3_0753 tail_4_0753 tail_5_0753 tail_6_0753 tail_7_0753 tail_8_0753 tail_9_0753 tail_10_0753 tail_11_0753 tail_12_0753 tail_13_0753 tail_14_0753 tail_15_0753)

theorem covered0753 : ledger0753.Certificate :=
  ledger0753.certificate_search ranks0753 checkedHeader0753 (by decide +kernel)

private theorem ordered_0_0865 : ledger0865.sortedSlot ranks0865 0=true :=
  by decide +kernel

private theorem ordered_1_0865 : ledger0865.sortedSlot ranks0865 1=true :=
  by decide +kernel

private theorem ordered_2_0865 : ledger0865.sortedSlot ranks0865 2=true :=
  by decide +kernel

private theorem ordered_3_0865 : ledger0865.sortedSlot ranks0865 3=true :=
  by decide +kernel

private theorem ordered_4_0865 : ledger0865.sortedSlot ranks0865 4=true :=
  by decide +kernel

private theorem ordered_5_0865 : ledger0865.sortedSlot ranks0865 5=true :=
  by decide +kernel

private theorem ordered_6_0865 : ledger0865.sortedSlot ranks0865 6=true :=
  by decide +kernel

private theorem ordered_7_0865 : ledger0865.sortedSlot ranks0865 7=true :=
  by decide +kernel

private theorem names_0_0865 : ledger0865.coveredSlot ranks0865 0=true :=
  by decide +kernel

private theorem names_1_0865 : ledger0865.coveredSlot ranks0865 1=true :=
  by decide +kernel

private theorem names_2_0865 : ledger0865.coveredSlot ranks0865 2=true :=
  by decide +kernel

private theorem names_3_0865 : ledger0865.coveredSlot ranks0865 3=true :=
  by decide +kernel

private theorem names_4_0865 : ledger0865.coveredSlot ranks0865 4=true :=
  by decide +kernel

private theorem names_5_0865 : ledger0865.coveredSlot ranks0865 5=true :=
  by decide +kernel

private theorem names_6_0865 : ledger0865.coveredSlot ranks0865 6=true :=
  by decide +kernel

private theorem names_7_0865 : ledger0865.coveredSlot ranks0865 7=true :=
  by decide +kernel

private theorem checkedSlots0865 : ledger0865.slotChecks ranks0865=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0865.sortedSlot ranks0865 u && ledger0865.coveredSlot ranks0865 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0865,names_0_0865⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0865,names_1_0865⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0865,names_2_0865⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0865,names_3_0865⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0865,names_4_0865⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0865,names_5_0865⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0865,names_6_0865⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0865,names_7_0865⟩)

private theorem pair0_1_0865 : ledger0865.rawTestPair ranks0865 0 1=true :=
  by decide +kernel

private theorem pair0_2_0865 : ledger0865.rawTestPair ranks0865 0 2=true :=
  by decide +kernel

private theorem pair0_3_0865 : ledger0865.rawTestPair ranks0865 0 3=true :=
  by decide +kernel

private theorem pair0_4_0865 : ledger0865.rawTestPair ranks0865 0 4=true :=
  by decide +kernel

private theorem pair0_5_0865 : ledger0865.rawTestPair ranks0865 0 5=true :=
  by decide +kernel

private theorem pair0_6_0865 : ledger0865.rawTestPair ranks0865 0 6=true :=
  by decide +kernel

private theorem pair0_7_0865 : ledger0865.rawTestPair ranks0865 0 7=true :=
  by decide +kernel

private theorem pairs0_0865 : (List.finRange 8).all (ledger0865.rawTestPair ranks0865 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0865.rawTestPair ranks0865 0)
    (by decide +kernel) pair0_1_0865 pair0_2_0865 pair0_3_0865 pair0_4_0865 pair0_5_0865 pair0_6_0865 pair0_7_0865

private theorem pairs1_0865 : (List.finRange 8).all (ledger0865.rawTestPair ranks0865 1)=true :=
  by decide +kernel

private theorem pairs2_0865 : (List.finRange 8).all (ledger0865.rawTestPair ranks0865 2)=true :=
  by decide +kernel

private theorem pairs3_0865 : (List.finRange 8).all (ledger0865.rawTestPair ranks0865 3)=true :=
  by decide +kernel

private theorem pairs4_0865 : (List.finRange 8).all (ledger0865.rawTestPair ranks0865 4)=true :=
  by decide +kernel

private theorem pairs5_0865 : (List.finRange 8).all (ledger0865.rawTestPair ranks0865 5)=true :=
  by decide +kernel

private theorem pairs6_0865 : (List.finRange 8).all (ledger0865.rawTestPair ranks0865 6)=true :=
  by decide +kernel

private theorem pairs7_0865 : (List.finRange 8).all (ledger0865.rawTestPair ranks0865 7)=true :=
  by decide +kernel

private theorem tail_0_0865 : ledger0865.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0865 : ledger0865.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0865 : ledger0865.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0865 : ledger0865.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0865 : ledger0865.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0865 : ledger0865.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0865 : ledger0865.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0865 : ledger0865.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0865 : ledger0865.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0865 : ledger0865.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0865 : ledger0865.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0865 : ledger0865.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0865 : ledger0865.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0865 : ledger0865.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0865 : ledger0865.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0865 : ledger0865.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0865 : ledger0865.searchHeader ranks0865=true :=
  ledger0865.header_of_parts ranks0865 checkedSlots0865
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0865.rawTestPair ranks0865 u)) pairs0_0865 pairs1_0865 pairs2_0865 pairs3_0865 pairs4_0865 pairs5_0865 pairs6_0865 pairs7_0865)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0865.tailWindow) tail_0_0865 tail_1_0865 tail_2_0865 tail_3_0865 tail_4_0865 tail_5_0865 tail_6_0865 tail_7_0865 tail_8_0865 tail_9_0865 tail_10_0865 tail_11_0865 tail_12_0865 tail_13_0865 tail_14_0865 tail_15_0865)

theorem covered0865 : ledger0865.Certificate :=
  ledger0865.certificate_search ranks0865 checkedHeader0865 (by decide +kernel)

private theorem ordered_0_0848 : ledger0848.sortedSlot ranks0848 0=true :=
  by decide +kernel

private theorem ordered_1_0848 : ledger0848.sortedSlot ranks0848 1=true :=
  by decide +kernel

private theorem ordered_2_0848 : ledger0848.sortedSlot ranks0848 2=true :=
  by decide +kernel

private theorem ordered_3_0848 : ledger0848.sortedSlot ranks0848 3=true :=
  by decide +kernel

private theorem ordered_4_0848 : ledger0848.sortedSlot ranks0848 4=true :=
  by decide +kernel

private theorem ordered_5_0848 : ledger0848.sortedSlot ranks0848 5=true :=
  by decide +kernel

private theorem ordered_6_0848 : ledger0848.sortedSlot ranks0848 6=true :=
  by decide +kernel

private theorem ordered_7_0848 : ledger0848.sortedSlot ranks0848 7=true :=
  by decide +kernel

private theorem names_0_0848 : ledger0848.coveredSlot ranks0848 0=true :=
  by decide +kernel

private theorem names_1_0848 : ledger0848.coveredSlot ranks0848 1=true :=
  by decide +kernel

private theorem names_2_0848 : ledger0848.coveredSlot ranks0848 2=true :=
  by decide +kernel

private theorem names_3_0848 : ledger0848.coveredSlot ranks0848 3=true :=
  by decide +kernel

private theorem names_4_0848 : ledger0848.coveredSlot ranks0848 4=true :=
  by decide +kernel

private theorem names_5_0848 : ledger0848.coveredSlot ranks0848 5=true :=
  by decide +kernel

private theorem names_6_0848 : ledger0848.coveredSlot ranks0848 6=true :=
  by decide +kernel

private theorem names_7_0848 : ledger0848.coveredSlot ranks0848 7=true :=
  by decide +kernel

private theorem checkedSlots0848 : ledger0848.slotChecks ranks0848=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0848.sortedSlot ranks0848 u && ledger0848.coveredSlot ranks0848 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0848,names_0_0848⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0848,names_1_0848⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0848,names_2_0848⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0848,names_3_0848⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0848,names_4_0848⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0848,names_5_0848⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0848,names_6_0848⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0848,names_7_0848⟩)

private theorem pair0_1_0848 : ledger0848.rawTestPair ranks0848 0 1=true :=
  by decide +kernel

private theorem pair0_2_0848 : ledger0848.rawTestPair ranks0848 0 2=true :=
  by decide +kernel

private theorem pair0_3_0848 : ledger0848.rawTestPair ranks0848 0 3=true :=
  by decide +kernel

private theorem pair0_4_0848 : ledger0848.rawTestPair ranks0848 0 4=true :=
  by decide +kernel

private theorem pair0_5_0848 : ledger0848.rawTestPair ranks0848 0 5=true :=
  by decide +kernel

private theorem pair0_6_0848 : ledger0848.rawTestPair ranks0848 0 6=true :=
  by decide +kernel

private theorem pair0_7_0848 : ledger0848.rawTestPair ranks0848 0 7=true :=
  by decide +kernel

private theorem pairs0_0848 : (List.finRange 8).all (ledger0848.rawTestPair ranks0848 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0848.rawTestPair ranks0848 0)
    (by decide +kernel) pair0_1_0848 pair0_2_0848 pair0_3_0848 pair0_4_0848 pair0_5_0848 pair0_6_0848 pair0_7_0848

private theorem pairs1_0848 : (List.finRange 8).all (ledger0848.rawTestPair ranks0848 1)=true :=
  by decide +kernel

private theorem pairs2_0848 : (List.finRange 8).all (ledger0848.rawTestPair ranks0848 2)=true :=
  by decide +kernel

private theorem pairs3_0848 : (List.finRange 8).all (ledger0848.rawTestPair ranks0848 3)=true :=
  by decide +kernel

private theorem pairs4_0848 : (List.finRange 8).all (ledger0848.rawTestPair ranks0848 4)=true :=
  by decide +kernel

private theorem pairs5_0848 : (List.finRange 8).all (ledger0848.rawTestPair ranks0848 5)=true :=
  by decide +kernel

private theorem pairs6_0848 : (List.finRange 8).all (ledger0848.rawTestPair ranks0848 6)=true :=
  by decide +kernel

private theorem pairs7_0848 : (List.finRange 8).all (ledger0848.rawTestPair ranks0848 7)=true :=
  by decide +kernel

private theorem tail_0_0848 : ledger0848.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0848 : ledger0848.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0848 : ledger0848.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0848 : ledger0848.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0848 : ledger0848.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0848 : ledger0848.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0848 : ledger0848.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0848 : ledger0848.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0848 : ledger0848.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0848 : ledger0848.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0848 : ledger0848.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0848 : ledger0848.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0848 : ledger0848.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0848 : ledger0848.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0848 : ledger0848.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0848 : ledger0848.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0848 : ledger0848.searchHeader ranks0848=true :=
  ledger0848.header_of_parts ranks0848 checkedSlots0848
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0848.rawTestPair ranks0848 u)) pairs0_0848 pairs1_0848 pairs2_0848 pairs3_0848 pairs4_0848 pairs5_0848 pairs6_0848 pairs7_0848)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0848.tailWindow) tail_0_0848 tail_1_0848 tail_2_0848 tail_3_0848 tail_4_0848 tail_5_0848 tail_6_0848 tail_7_0848 tail_8_0848 tail_9_0848 tail_10_0848 tail_11_0848 tail_12_0848 tail_13_0848 tail_14_0848 tail_15_0848)

theorem covered0848 : ledger0848.Certificate :=
  ledger0848.certificate_search ranks0848 checkedHeader0848 (by decide +kernel)

private theorem ordered_0_0861 : ledger0861.sortedSlot ranks0861 0=true :=
  by decide +kernel

private theorem ordered_1_0861 : ledger0861.sortedSlot ranks0861 1=true :=
  by decide +kernel

private theorem ordered_2_0861 : ledger0861.sortedSlot ranks0861 2=true :=
  by decide +kernel

private theorem ordered_3_0861 : ledger0861.sortedSlot ranks0861 3=true :=
  by decide +kernel

private theorem ordered_4_0861 : ledger0861.sortedSlot ranks0861 4=true :=
  by decide +kernel

private theorem ordered_5_0861 : ledger0861.sortedSlot ranks0861 5=true :=
  by decide +kernel

private theorem ordered_6_0861 : ledger0861.sortedSlot ranks0861 6=true :=
  by decide +kernel

private theorem ordered_7_0861 : ledger0861.sortedSlot ranks0861 7=true :=
  by decide +kernel

private theorem names_0_0861 : ledger0861.coveredSlot ranks0861 0=true :=
  by decide +kernel

private theorem names_1_0861 : ledger0861.coveredSlot ranks0861 1=true :=
  by decide +kernel

private theorem names_2_0861 : ledger0861.coveredSlot ranks0861 2=true :=
  by decide +kernel

private theorem names_3_0861 : ledger0861.coveredSlot ranks0861 3=true :=
  by decide +kernel

private theorem names_4_0861 : ledger0861.coveredSlot ranks0861 4=true :=
  by decide +kernel

private theorem names_5_0861 : ledger0861.coveredSlot ranks0861 5=true :=
  by decide +kernel

private theorem names_6_0861 : ledger0861.coveredSlot ranks0861 6=true :=
  by decide +kernel

private theorem names_7_0861 : ledger0861.coveredSlot ranks0861 7=true :=
  by decide +kernel

private theorem checkedSlots0861 : ledger0861.slotChecks ranks0861=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0861.sortedSlot ranks0861 u && ledger0861.coveredSlot ranks0861 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0861,names_0_0861⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0861,names_1_0861⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0861,names_2_0861⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0861,names_3_0861⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0861,names_4_0861⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0861,names_5_0861⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0861,names_6_0861⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0861,names_7_0861⟩)

private theorem pair0_1_0861 : ledger0861.rawTestPair ranks0861 0 1=true :=
  by decide +kernel

private theorem pair0_2_0861 : ledger0861.rawTestPair ranks0861 0 2=true :=
  by decide +kernel

private theorem pair0_3_0861 : ledger0861.rawTestPair ranks0861 0 3=true :=
  by decide +kernel

private theorem pair0_4_0861 : ledger0861.rawTestPair ranks0861 0 4=true :=
  by decide +kernel

private theorem pair0_5_0861 : ledger0861.rawTestPair ranks0861 0 5=true :=
  by decide +kernel

private theorem pair0_6_0861 : ledger0861.rawTestPair ranks0861 0 6=true :=
  by decide +kernel

private theorem pair0_7_0861 : ledger0861.rawTestPair ranks0861 0 7=true :=
  by decide +kernel

private theorem pairs0_0861 : (List.finRange 8).all (ledger0861.rawTestPair ranks0861 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0861.rawTestPair ranks0861 0)
    (by decide +kernel) pair0_1_0861 pair0_2_0861 pair0_3_0861 pair0_4_0861 pair0_5_0861 pair0_6_0861 pair0_7_0861

private theorem pairs1_0861 : (List.finRange 8).all (ledger0861.rawTestPair ranks0861 1)=true :=
  by decide +kernel

private theorem pairs2_0861 : (List.finRange 8).all (ledger0861.rawTestPair ranks0861 2)=true :=
  by decide +kernel

private theorem pairs3_0861 : (List.finRange 8).all (ledger0861.rawTestPair ranks0861 3)=true :=
  by decide +kernel

private theorem pairs4_0861 : (List.finRange 8).all (ledger0861.rawTestPair ranks0861 4)=true :=
  by decide +kernel

private theorem pairs5_0861 : (List.finRange 8).all (ledger0861.rawTestPair ranks0861 5)=true :=
  by decide +kernel

private theorem pairs6_0861 : (List.finRange 8).all (ledger0861.rawTestPair ranks0861 6)=true :=
  by decide +kernel

private theorem pairs7_0861 : (List.finRange 8).all (ledger0861.rawTestPair ranks0861 7)=true :=
  by decide +kernel

private theorem tail_0_0861 : ledger0861.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0861 : ledger0861.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0861 : ledger0861.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0861 : ledger0861.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0861 : ledger0861.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0861 : ledger0861.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0861 : ledger0861.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0861 : ledger0861.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0861 : ledger0861.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0861 : ledger0861.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0861 : ledger0861.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0861 : ledger0861.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0861 : ledger0861.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0861 : ledger0861.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0861 : ledger0861.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0861 : ledger0861.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0861 : ledger0861.searchHeader ranks0861=true :=
  ledger0861.header_of_parts ranks0861 checkedSlots0861
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0861.rawTestPair ranks0861 u)) pairs0_0861 pairs1_0861 pairs2_0861 pairs3_0861 pairs4_0861 pairs5_0861 pairs6_0861 pairs7_0861)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0861.tailWindow) tail_0_0861 tail_1_0861 tail_2_0861 tail_3_0861 tail_4_0861 tail_5_0861 tail_6_0861 tail_7_0861 tail_8_0861 tail_9_0861 tail_10_0861 tail_11_0861 tail_12_0861 tail_13_0861 tail_14_0861 tail_15_0861)

theorem covered0861 : ledger0861.Certificate :=
  ledger0861.certificate_search ranks0861 checkedHeader0861 (by decide +kernel)

private theorem ordered_0_0723 : ledger0723.sortedSlot ranks0723 0=true :=
  by decide +kernel

private theorem ordered_1_0723 : ledger0723.sortedSlot ranks0723 1=true :=
  by decide +kernel

private theorem ordered_2_0723 : ledger0723.sortedSlot ranks0723 2=true :=
  by decide +kernel

private theorem ordered_3_0723 : ledger0723.sortedSlot ranks0723 3=true :=
  by decide +kernel

private theorem ordered_4_0723 : ledger0723.sortedSlot ranks0723 4=true :=
  by decide +kernel

private theorem ordered_5_0723 : ledger0723.sortedSlot ranks0723 5=true :=
  by decide +kernel

private theorem ordered_6_0723 : ledger0723.sortedSlot ranks0723 6=true :=
  by decide +kernel

private theorem ordered_7_0723 : ledger0723.sortedSlot ranks0723 7=true :=
  by decide +kernel

private theorem names_0_0723 : ledger0723.coveredSlot ranks0723 0=true :=
  by decide +kernel

private theorem names_1_0723 : ledger0723.coveredSlot ranks0723 1=true :=
  by decide +kernel

private theorem names_2_0723 : ledger0723.coveredSlot ranks0723 2=true :=
  by decide +kernel

private theorem names_3_0723 : ledger0723.coveredSlot ranks0723 3=true :=
  by decide +kernel

private theorem names_4_0723 : ledger0723.coveredSlot ranks0723 4=true :=
  by decide +kernel

private theorem names_5_0723 : ledger0723.coveredSlot ranks0723 5=true :=
  by decide +kernel

private theorem names_6_0723 : ledger0723.coveredSlot ranks0723 6=true :=
  by decide +kernel

private theorem names_7_0723 : ledger0723.coveredSlot ranks0723 7=true :=
  by decide +kernel

private theorem checkedSlots0723 : ledger0723.slotChecks ranks0723=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0723.sortedSlot ranks0723 u && ledger0723.coveredSlot ranks0723 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0723,names_0_0723⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0723,names_1_0723⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0723,names_2_0723⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0723,names_3_0723⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0723,names_4_0723⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0723,names_5_0723⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0723,names_6_0723⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0723,names_7_0723⟩)

private theorem pairs0_0723 : (List.finRange 8).all (ledger0723.rawTestPair ranks0723 0)=true :=
  by decide +kernel

private theorem pairs1_0723 : (List.finRange 8).all (ledger0723.rawTestPair ranks0723 1)=true :=
  by decide +kernel

private theorem pair2_3_0723 : ledger0723.rawTestPair ranks0723 2 3=true :=
  by decide +kernel

private theorem pair2_4_0723 : ledger0723.rawTestPair ranks0723 2 4=true :=
  by decide +kernel

private theorem pair2_5_0723 : ledger0723.rawTestPair ranks0723 2 5=true :=
  by decide +kernel

private theorem pair2_6_0723 : ledger0723.rawTestPair ranks0723 2 6=true :=
  by decide +kernel

private theorem pair2_7_0723 : ledger0723.rawTestPair ranks0723 2 7=true :=
  by decide +kernel

private theorem pairs2_0723 : (List.finRange 8).all (ledger0723.rawTestPair ranks0723 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0723.rawTestPair ranks0723 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0723 pair2_4_0723 pair2_5_0723 pair2_6_0723 pair2_7_0723

private theorem pairs3_0723 : (List.finRange 8).all (ledger0723.rawTestPair ranks0723 3)=true :=
  by decide +kernel

private theorem pairs4_0723 : (List.finRange 8).all (ledger0723.rawTestPair ranks0723 4)=true :=
  by decide +kernel

private theorem pairs5_0723 : (List.finRange 8).all (ledger0723.rawTestPair ranks0723 5)=true :=
  by decide +kernel

private theorem pairs6_0723 : (List.finRange 8).all (ledger0723.rawTestPair ranks0723 6)=true :=
  by decide +kernel

private theorem pairs7_0723 : (List.finRange 8).all (ledger0723.rawTestPair ranks0723 7)=true :=
  by decide +kernel

private theorem tail_0_0723 : ledger0723.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0723 : ledger0723.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0723 : ledger0723.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0723 : ledger0723.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0723 : ledger0723.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0723 : ledger0723.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0723 : ledger0723.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0723 : ledger0723.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0723 : ledger0723.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0723 : ledger0723.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0723 : ledger0723.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0723 : ledger0723.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0723 : ledger0723.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0723 : ledger0723.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0723 : ledger0723.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0723 : ledger0723.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0723 : ledger0723.searchHeader ranks0723=true :=
  ledger0723.header_of_parts ranks0723 checkedSlots0723
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0723.rawTestPair ranks0723 u)) pairs0_0723 pairs1_0723 pairs2_0723 pairs3_0723 pairs4_0723 pairs5_0723 pairs6_0723 pairs7_0723)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0723.tailWindow) tail_0_0723 tail_1_0723 tail_2_0723 tail_3_0723 tail_4_0723 tail_5_0723 tail_6_0723 tail_7_0723 tail_8_0723 tail_9_0723 tail_10_0723 tail_11_0723 tail_12_0723 tail_13_0723 tail_14_0723 tail_15_0723)

theorem covered0723 : ledger0723.Certificate :=
  ledger0723.certificate_search ranks0723 checkedHeader0723 (by decide +kernel)

private theorem ordered_0_0761 : ledger0761.sortedSlot ranks0761 0=true :=
  by decide +kernel

private theorem ordered_1_0761 : ledger0761.sortedSlot ranks0761 1=true :=
  by decide +kernel

private theorem ordered_2_0761 : ledger0761.sortedSlot ranks0761 2=true :=
  by decide +kernel

private theorem ordered_3_0761 : ledger0761.sortedSlot ranks0761 3=true :=
  by decide +kernel

private theorem ordered_4_0761 : ledger0761.sortedSlot ranks0761 4=true :=
  by decide +kernel

private theorem ordered_5_0761 : ledger0761.sortedSlot ranks0761 5=true :=
  by decide +kernel

private theorem ordered_6_0761 : ledger0761.sortedSlot ranks0761 6=true :=
  by decide +kernel

private theorem ordered_7_0761 : ledger0761.sortedSlot ranks0761 7=true :=
  by decide +kernel

private theorem names_0_0761 : ledger0761.coveredSlot ranks0761 0=true :=
  by decide +kernel

private theorem names_1_0761 : ledger0761.coveredSlot ranks0761 1=true :=
  by decide +kernel

private theorem names_2_0761 : ledger0761.coveredSlot ranks0761 2=true :=
  by decide +kernel

private theorem names_3_0761 : ledger0761.coveredSlot ranks0761 3=true :=
  by decide +kernel

private theorem names_4_0761 : ledger0761.coveredSlot ranks0761 4=true :=
  by decide +kernel

private theorem names_5_0761 : ledger0761.coveredSlot ranks0761 5=true :=
  by decide +kernel

private theorem names_6_0761 : ledger0761.coveredSlot ranks0761 6=true :=
  by decide +kernel

private theorem names_7_0761 : ledger0761.coveredSlot ranks0761 7=true :=
  by decide +kernel

private theorem checkedSlots0761 : ledger0761.slotChecks ranks0761=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0761.sortedSlot ranks0761 u && ledger0761.coveredSlot ranks0761 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0761,names_0_0761⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0761,names_1_0761⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0761,names_2_0761⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0761,names_3_0761⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0761,names_4_0761⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0761,names_5_0761⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0761,names_6_0761⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0761,names_7_0761⟩)

private theorem pair0_2_0761 : ledger0761.rawTestPair ranks0761 0 2=true :=
  by decide +kernel

private theorem pairs0_0761 : (List.finRange 8).all (ledger0761.rawTestPair ranks0761 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0761.rawTestPair ranks0761 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0761 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0761 : (List.finRange 8).all (ledger0761.rawTestPair ranks0761 1)=true :=
  by decide +kernel

private theorem pair2_3_0761 : ledger0761.rawTestPair ranks0761 2 3=true :=
  by decide +kernel

private theorem pair2_4_0761 : ledger0761.rawTestPair ranks0761 2 4=true :=
  by decide +kernel

private theorem pair2_5_0761 : ledger0761.rawTestPair ranks0761 2 5=true :=
  by decide +kernel

private theorem pair2_6_0761 : ledger0761.rawTestPair ranks0761 2 6=true :=
  by decide +kernel

private theorem pair2_7_0761 : ledger0761.rawTestPair ranks0761 2 7=true :=
  by decide +kernel

private theorem pairs2_0761 : (List.finRange 8).all (ledger0761.rawTestPair ranks0761 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0761.rawTestPair ranks0761 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0761 pair2_4_0761 pair2_5_0761 pair2_6_0761 pair2_7_0761

private theorem pairs3_0761 : (List.finRange 8).all (ledger0761.rawTestPair ranks0761 3)=true :=
  by decide +kernel

private theorem pairs4_0761 : (List.finRange 8).all (ledger0761.rawTestPair ranks0761 4)=true :=
  by decide +kernel

private theorem pairs5_0761 : (List.finRange 8).all (ledger0761.rawTestPair ranks0761 5)=true :=
  by decide +kernel

private theorem pairs6_0761 : (List.finRange 8).all (ledger0761.rawTestPair ranks0761 6)=true :=
  by decide +kernel

private theorem pairs7_0761 : (List.finRange 8).all (ledger0761.rawTestPair ranks0761 7)=true :=
  by decide +kernel

private theorem tail_0_0761 : ledger0761.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0761 : ledger0761.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0761 : ledger0761.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0761 : ledger0761.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0761 : ledger0761.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0761 : ledger0761.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0761 : ledger0761.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0761 : ledger0761.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0761 : ledger0761.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0761 : ledger0761.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0761 : ledger0761.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0761 : ledger0761.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0761 : ledger0761.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0761 : ledger0761.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0761 : ledger0761.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0761 : ledger0761.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0761 : ledger0761.searchHeader ranks0761=true :=
  ledger0761.header_of_parts ranks0761 checkedSlots0761
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0761.rawTestPair ranks0761 u)) pairs0_0761 pairs1_0761 pairs2_0761 pairs3_0761 pairs4_0761 pairs5_0761 pairs6_0761 pairs7_0761)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0761.tailWindow) tail_0_0761 tail_1_0761 tail_2_0761 tail_3_0761 tail_4_0761 tail_5_0761 tail_6_0761 tail_7_0761 tail_8_0761 tail_9_0761 tail_10_0761 tail_11_0761 tail_12_0761 tail_13_0761 tail_14_0761 tail_15_0761)

private def state0761_0000 : PriceSearch.SearchPosition := ledger0761.rootPosition

private theorem verified0761_0000 : state0761_0000.Tested ledger0761 ranks0761 :=
  by decide +kernel

theorem covered0761 : ledger0761.Certificate :=
  ledger0761.certificate_search ranks0761 checkedHeader0761 verified0761_0000

private theorem ordered_0_0725 : ledger0725.sortedSlot ranks0725 0=true :=
  by decide +kernel

private theorem ordered_1_0725 : ledger0725.sortedSlot ranks0725 1=true :=
  by decide +kernel

private theorem ordered_2_0725 : ledger0725.sortedSlot ranks0725 2=true :=
  by decide +kernel

private theorem ordered_3_0725 : ledger0725.sortedSlot ranks0725 3=true :=
  by decide +kernel

private theorem ordered_4_0725 : ledger0725.sortedSlot ranks0725 4=true :=
  by decide +kernel

private theorem ordered_5_0725 : ledger0725.sortedSlot ranks0725 5=true :=
  by decide +kernel

private theorem ordered_6_0725 : ledger0725.sortedSlot ranks0725 6=true :=
  by decide +kernel

private theorem ordered_7_0725 : ledger0725.sortedSlot ranks0725 7=true :=
  by decide +kernel

private theorem names_0_0725 : ledger0725.coveredSlot ranks0725 0=true :=
  by decide +kernel

private theorem names_1_0725 : ledger0725.coveredSlot ranks0725 1=true :=
  by decide +kernel

private theorem names_2_0725 : ledger0725.coveredSlot ranks0725 2=true :=
  by decide +kernel

private theorem names_3_0725 : ledger0725.coveredSlot ranks0725 3=true :=
  by decide +kernel

private theorem names_4_0725 : ledger0725.coveredSlot ranks0725 4=true :=
  by decide +kernel

private theorem names_5_0725 : ledger0725.coveredSlot ranks0725 5=true :=
  by decide +kernel

private theorem names_6_0725 : ledger0725.coveredSlot ranks0725 6=true :=
  by decide +kernel

private theorem names_7_0725 : ledger0725.coveredSlot ranks0725 7=true :=
  by decide +kernel

private theorem checkedSlots0725 : ledger0725.slotChecks ranks0725=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0725.sortedSlot ranks0725 u && ledger0725.coveredSlot ranks0725 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0725,names_0_0725⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0725,names_1_0725⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0725,names_2_0725⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0725,names_3_0725⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0725,names_4_0725⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0725,names_5_0725⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0725,names_6_0725⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0725,names_7_0725⟩)

private theorem pairs0_0725 : (List.finRange 8).all (ledger0725.rawTestPair ranks0725 0)=true :=
  by decide +kernel

private theorem pairs1_0725 : (List.finRange 8).all (ledger0725.rawTestPair ranks0725 1)=true :=
  by decide +kernel

private theorem pair2_3_0725 : ledger0725.rawTestPair ranks0725 2 3=true :=
  by decide +kernel

private theorem pair2_4_0725 : ledger0725.rawTestPair ranks0725 2 4=true :=
  by decide +kernel

private theorem pair2_5_0725 : ledger0725.rawTestPair ranks0725 2 5=true :=
  by decide +kernel

private theorem pair2_6_0725 : ledger0725.rawTestPair ranks0725 2 6=true :=
  by decide +kernel

private theorem pair2_7_0725 : ledger0725.rawTestPair ranks0725 2 7=true :=
  by decide +kernel

private theorem pairs2_0725 : (List.finRange 8).all (ledger0725.rawTestPair ranks0725 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0725.rawTestPair ranks0725 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0725 pair2_4_0725 pair2_5_0725 pair2_6_0725 pair2_7_0725

private theorem pairs3_0725 : (List.finRange 8).all (ledger0725.rawTestPair ranks0725 3)=true :=
  by decide +kernel

private theorem pairs4_0725 : (List.finRange 8).all (ledger0725.rawTestPair ranks0725 4)=true :=
  by decide +kernel

private theorem pairs5_0725 : (List.finRange 8).all (ledger0725.rawTestPair ranks0725 5)=true :=
  by decide +kernel

private theorem pairs6_0725 : (List.finRange 8).all (ledger0725.rawTestPair ranks0725 6)=true :=
  by decide +kernel

private theorem pairs7_0725 : (List.finRange 8).all (ledger0725.rawTestPair ranks0725 7)=true :=
  by decide +kernel

private theorem tail_0_0725 : ledger0725.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0725 : ledger0725.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0725 : ledger0725.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0725 : ledger0725.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0725 : ledger0725.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0725 : ledger0725.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0725 : ledger0725.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0725 : ledger0725.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0725 : ledger0725.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0725 : ledger0725.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0725 : ledger0725.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0725 : ledger0725.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0725 : ledger0725.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0725 : ledger0725.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0725 : ledger0725.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0725 : ledger0725.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0725 : ledger0725.searchHeader ranks0725=true :=
  ledger0725.header_of_parts ranks0725 checkedSlots0725
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0725.rawTestPair ranks0725 u)) pairs0_0725 pairs1_0725 pairs2_0725 pairs3_0725 pairs4_0725 pairs5_0725 pairs6_0725 pairs7_0725)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0725.tailWindow) tail_0_0725 tail_1_0725 tail_2_0725 tail_3_0725 tail_4_0725 tail_5_0725 tail_6_0725 tail_7_0725 tail_8_0725 tail_9_0725 tail_10_0725 tail_11_0725 tail_12_0725 tail_13_0725 tail_14_0725 tail_15_0725)

private def state0725_0000 : PriceSearch.SearchPosition := ledger0725.rootPosition

private theorem verified0725_0000 : state0725_0000.Tested ledger0725 ranks0725 :=
  by decide +kernel

theorem covered0725 : ledger0725.Certificate :=
  ledger0725.certificate_search ranks0725 checkedHeader0725 verified0725_0000

private theorem ordered_0_0727 : ledger0727.sortedSlot ranks0727 0=true :=
  by decide +kernel

private theorem ordered_1_0727 : ledger0727.sortedSlot ranks0727 1=true :=
  by decide +kernel

private theorem ordered_2_0727 : ledger0727.sortedSlot ranks0727 2=true :=
  by decide +kernel

private theorem ordered_3_0727 : ledger0727.sortedSlot ranks0727 3=true :=
  by decide +kernel

private theorem ordered_4_0727 : ledger0727.sortedSlot ranks0727 4=true :=
  by decide +kernel

private theorem ordered_5_0727 : ledger0727.sortedSlot ranks0727 5=true :=
  by decide +kernel

private theorem ordered_6_0727 : ledger0727.sortedSlot ranks0727 6=true :=
  by decide +kernel

private theorem ordered_7_0727 : ledger0727.sortedSlot ranks0727 7=true :=
  by decide +kernel

private theorem names_0_0727 : ledger0727.coveredSlot ranks0727 0=true :=
  by decide +kernel

private theorem names_1_0727 : ledger0727.coveredSlot ranks0727 1=true :=
  by decide +kernel

private theorem names_2_0727 : ledger0727.coveredSlot ranks0727 2=true :=
  by decide +kernel

private theorem names_3_0727 : ledger0727.coveredSlot ranks0727 3=true :=
  by decide +kernel

private theorem names_4_0727 : ledger0727.coveredSlot ranks0727 4=true :=
  by decide +kernel

private theorem names_5_0727 : ledger0727.coveredSlot ranks0727 5=true :=
  by decide +kernel

private theorem names_6_0727 : ledger0727.coveredSlot ranks0727 6=true :=
  by decide +kernel

private theorem names_7_0727 : ledger0727.coveredSlot ranks0727 7=true :=
  by decide +kernel

private theorem checkedSlots0727 : ledger0727.slotChecks ranks0727=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0727.sortedSlot ranks0727 u && ledger0727.coveredSlot ranks0727 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0727,names_0_0727⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0727,names_1_0727⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0727,names_2_0727⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0727,names_3_0727⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0727,names_4_0727⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0727,names_5_0727⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0727,names_6_0727⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0727,names_7_0727⟩)

private theorem pairs0_0727 : (List.finRange 8).all (ledger0727.rawTestPair ranks0727 0)=true :=
  by decide +kernel

private theorem pairs1_0727 : (List.finRange 8).all (ledger0727.rawTestPair ranks0727 1)=true :=
  by decide +kernel

private theorem pair2_3_0727 : ledger0727.rawTestPair ranks0727 2 3=true :=
  by decide +kernel

private theorem pair2_4_0727 : ledger0727.rawTestPair ranks0727 2 4=true :=
  by decide +kernel

private theorem pair2_5_0727 : ledger0727.rawTestPair ranks0727 2 5=true :=
  by decide +kernel

private theorem pair2_6_0727 : ledger0727.rawTestPair ranks0727 2 6=true :=
  by decide +kernel

private theorem pair2_7_0727 : ledger0727.rawTestPair ranks0727 2 7=true :=
  by decide +kernel

private theorem pairs2_0727 : (List.finRange 8).all (ledger0727.rawTestPair ranks0727 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0727.rawTestPair ranks0727 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0727 pair2_4_0727 pair2_5_0727 pair2_6_0727 pair2_7_0727

private theorem pairs3_0727 : (List.finRange 8).all (ledger0727.rawTestPair ranks0727 3)=true :=
  by decide +kernel

private theorem pairs4_0727 : (List.finRange 8).all (ledger0727.rawTestPair ranks0727 4)=true :=
  by decide +kernel

private theorem pairs5_0727 : (List.finRange 8).all (ledger0727.rawTestPair ranks0727 5)=true :=
  by decide +kernel

private theorem pairs6_0727 : (List.finRange 8).all (ledger0727.rawTestPair ranks0727 6)=true :=
  by decide +kernel

private theorem pairs7_0727 : (List.finRange 8).all (ledger0727.rawTestPair ranks0727 7)=true :=
  by decide +kernel

private theorem tail_0_0727 : ledger0727.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0727 : ledger0727.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0727 : ledger0727.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0727 : ledger0727.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0727 : ledger0727.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0727 : ledger0727.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0727 : ledger0727.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0727 : ledger0727.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0727 : ledger0727.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0727 : ledger0727.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0727 : ledger0727.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0727 : ledger0727.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0727 : ledger0727.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0727 : ledger0727.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0727 : ledger0727.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0727 : ledger0727.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0727 : ledger0727.searchHeader ranks0727=true :=
  ledger0727.header_of_parts ranks0727 checkedSlots0727
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0727.rawTestPair ranks0727 u)) pairs0_0727 pairs1_0727 pairs2_0727 pairs3_0727 pairs4_0727 pairs5_0727 pairs6_0727 pairs7_0727)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0727.tailWindow) tail_0_0727 tail_1_0727 tail_2_0727 tail_3_0727 tail_4_0727 tail_5_0727 tail_6_0727 tail_7_0727 tail_8_0727 tail_9_0727 tail_10_0727 tail_11_0727 tail_12_0727 tail_13_0727 tail_14_0727 tail_15_0727)

private def state0727_0000 : PriceSearch.SearchPosition := ledger0727.rootPosition

private theorem verified0727_0000 : state0727_0000.Tested ledger0727 ranks0727 :=
  by decide +kernel

theorem covered0727 : ledger0727.Certificate :=
  ledger0727.certificate_search ranks0727 checkedHeader0727 verified0727_0000

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0728 : ledger0728.sortedSlot ranks0728 0=true :=
  by decide +kernel

private theorem ordered_1_0728 : ledger0728.sortedSlot ranks0728 1=true :=
  by decide +kernel

private theorem ordered_2_0728 : ledger0728.sortedSlot ranks0728 2=true :=
  by decide +kernel

private theorem ordered_3_0728 : ledger0728.sortedSlot ranks0728 3=true :=
  by decide +kernel

private theorem ordered_4_0728 : ledger0728.sortedSlot ranks0728 4=true :=
  by decide +kernel

private theorem ordered_5_0728 : ledger0728.sortedSlot ranks0728 5=true :=
  by decide +kernel

private theorem ordered_6_0728 : ledger0728.sortedSlot ranks0728 6=true :=
  by decide +kernel

private theorem ordered_7_0728 : ledger0728.sortedSlot ranks0728 7=true :=
  by decide +kernel

private theorem names_0_0728 : ledger0728.coveredSlot ranks0728 0=true :=
  by decide +kernel

private theorem names_1_0728 : ledger0728.coveredSlot ranks0728 1=true :=
  by decide +kernel

private theorem names_2_0728 : ledger0728.coveredSlot ranks0728 2=true :=
  by decide +kernel

private theorem names_3_0728 : ledger0728.coveredSlot ranks0728 3=true :=
  by decide +kernel

private theorem names_4_0728 : ledger0728.coveredSlot ranks0728 4=true :=
  by decide +kernel

private theorem names_5_0728 : ledger0728.coveredSlot ranks0728 5=true :=
  by decide +kernel

private theorem names_6_0728 : ledger0728.coveredSlot ranks0728 6=true :=
  by decide +kernel

private theorem names_7_0728 : ledger0728.coveredSlot ranks0728 7=true :=
  by decide +kernel

private theorem checkedSlots0728 : ledger0728.slotChecks ranks0728=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0728.sortedSlot ranks0728 u && ledger0728.coveredSlot ranks0728 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0728,names_0_0728⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0728,names_1_0728⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0728,names_2_0728⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0728,names_3_0728⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0728,names_4_0728⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0728,names_5_0728⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0728,names_6_0728⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0728,names_7_0728⟩)

private theorem pair0_2_0728 : ledger0728.rawTestPair ranks0728 0 2=true :=
  by decide +kernel

private theorem pairs0_0728 : (List.finRange 8).all (ledger0728.rawTestPair ranks0728 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0728.rawTestPair ranks0728 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0728 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0728 : (List.finRange 8).all (ledger0728.rawTestPair ranks0728 1)=true :=
  by decide +kernel

private theorem pair2_3_0728 : ledger0728.rawTestPair ranks0728 2 3=true :=
  by decide +kernel

private theorem pair2_4_0728 : ledger0728.rawTestPair ranks0728 2 4=true :=
  by decide +kernel

private theorem pair2_5_0728 : ledger0728.rawTestPair ranks0728 2 5=true :=
  by decide +kernel

private theorem pair2_6_0728 : ledger0728.rawTestPair ranks0728 2 6=true :=
  by decide +kernel

private theorem pair2_7_0728 : ledger0728.rawTestPair ranks0728 2 7=true :=
  by decide +kernel

private theorem pairs2_0728 : (List.finRange 8).all (ledger0728.rawTestPair ranks0728 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0728.rawTestPair ranks0728 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0728 pair2_4_0728 pair2_5_0728 pair2_6_0728 pair2_7_0728

private theorem pairs3_0728 : (List.finRange 8).all (ledger0728.rawTestPair ranks0728 3)=true :=
  by decide +kernel

private theorem pairs4_0728 : (List.finRange 8).all (ledger0728.rawTestPair ranks0728 4)=true :=
  by decide +kernel

private theorem pairs5_0728 : (List.finRange 8).all (ledger0728.rawTestPair ranks0728 5)=true :=
  by decide +kernel

private theorem pairs6_0728 : (List.finRange 8).all (ledger0728.rawTestPair ranks0728 6)=true :=
  by decide +kernel

private theorem pairs7_0728 : (List.finRange 8).all (ledger0728.rawTestPair ranks0728 7)=true :=
  by decide +kernel

private theorem tail_0_0728 : ledger0728.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0728 : ledger0728.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0728 : ledger0728.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0728 : ledger0728.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0728 : ledger0728.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0728 : ledger0728.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0728 : ledger0728.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0728 : ledger0728.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0728 : ledger0728.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0728 : ledger0728.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0728 : ledger0728.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0728 : ledger0728.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0728 : ledger0728.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0728 : ledger0728.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0728 : ledger0728.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0728 : ledger0728.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0728 : ledger0728.searchHeader ranks0728=true :=
  ledger0728.header_of_parts ranks0728 checkedSlots0728
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0728.rawTestPair ranks0728 u)) pairs0_0728 pairs1_0728 pairs2_0728 pairs3_0728 pairs4_0728 pairs5_0728 pairs6_0728 pairs7_0728)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0728.tailWindow) tail_0_0728 tail_1_0728 tail_2_0728 tail_3_0728 tail_4_0728 tail_5_0728 tail_6_0728 tail_7_0728 tail_8_0728 tail_9_0728 tail_10_0728 tail_11_0728 tail_12_0728 tail_13_0728 tail_14_0728 tail_15_0728)

private def state0728_0000 : PriceSearch.SearchPosition := ledger0728.rootPosition

private theorem verified0728_0000 : state0728_0000.Tested ledger0728 ranks0728 :=
  by decide +kernel

theorem covered0728 : ledger0728.Certificate :=
  ledger0728.certificate_search ranks0728 checkedHeader0728 verified0728_0000

private theorem ordered_0_0780 : ledger0780.sortedSlot ranks0780 0=true :=
  by decide +kernel

private theorem ordered_1_0780 : ledger0780.sortedSlot ranks0780 1=true :=
  by decide +kernel

private theorem ordered_2_0780 : ledger0780.sortedSlot ranks0780 2=true :=
  by decide +kernel

private theorem ordered_3_0780 : ledger0780.sortedSlot ranks0780 3=true :=
  by decide +kernel

private theorem ordered_4_0780 : ledger0780.sortedSlot ranks0780 4=true :=
  by decide +kernel

private theorem ordered_5_0780 : ledger0780.sortedSlot ranks0780 5=true :=
  by decide +kernel

private theorem ordered_6_0780 : ledger0780.sortedSlot ranks0780 6=true :=
  by decide +kernel

private theorem ordered_7_0780 : ledger0780.sortedSlot ranks0780 7=true :=
  by decide +kernel

private theorem names_0_0780 : ledger0780.coveredSlot ranks0780 0=true :=
  by decide +kernel

private theorem names_1_0780 : ledger0780.coveredSlot ranks0780 1=true :=
  by decide +kernel

private theorem names_2_0780 : ledger0780.coveredSlot ranks0780 2=true :=
  by decide +kernel

private theorem names_3_0780 : ledger0780.coveredSlot ranks0780 3=true :=
  by decide +kernel

private theorem names_4_0780 : ledger0780.coveredSlot ranks0780 4=true :=
  by decide +kernel

private theorem names_5_0780 : ledger0780.coveredSlot ranks0780 5=true :=
  by decide +kernel

private theorem names_6_0780 : ledger0780.coveredSlot ranks0780 6=true :=
  by decide +kernel

private theorem names_7_0780 : ledger0780.coveredSlot ranks0780 7=true :=
  by decide +kernel

private theorem checkedSlots0780 : ledger0780.slotChecks ranks0780=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0780.sortedSlot ranks0780 u && ledger0780.coveredSlot ranks0780 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0780,names_0_0780⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0780,names_1_0780⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0780,names_2_0780⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0780,names_3_0780⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0780,names_4_0780⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0780,names_5_0780⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0780,names_6_0780⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0780,names_7_0780⟩)

private theorem pair0_4_0780 : ledger0780.rawTestPair ranks0780 0 4=true :=
  by decide +kernel

private theorem pairs0_0780 : (List.finRange 8).all (ledger0780.rawTestPair ranks0780 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0780.rawTestPair ranks0780 0)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair0_4_0780 (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0780 : (List.finRange 8).all (ledger0780.rawTestPair ranks0780 1)=true :=
  by decide +kernel

private theorem pair2_4_0780 : ledger0780.rawTestPair ranks0780 2 4=true :=
  by decide +kernel

private theorem pairs2_0780 : (List.finRange 8).all (ledger0780.rawTestPair ranks0780 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0780.rawTestPair ranks0780 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_4_0780 (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs3_0780 : (List.finRange 8).all (ledger0780.rawTestPair ranks0780 3)=true :=
  by decide +kernel

private theorem pair4_5_0780 : ledger0780.rawTestPair ranks0780 4 5=true :=
  by decide +kernel

private theorem pair4_6_0780 : ledger0780.rawTestPair ranks0780 4 6=true :=
  by decide +kernel

private theorem pair4_7_0780 : ledger0780.rawTestPair ranks0780 4 7=true :=
  by decide +kernel

private theorem pairs4_0780 : (List.finRange 8).all (ledger0780.rawTestPair ranks0780 4)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0780.rawTestPair ranks0780 4)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair4_5_0780 pair4_6_0780 pair4_7_0780

private theorem pairs5_0780 : (List.finRange 8).all (ledger0780.rawTestPair ranks0780 5)=true :=
  by decide +kernel

private theorem pairs6_0780 : (List.finRange 8).all (ledger0780.rawTestPair ranks0780 6)=true :=
  by decide +kernel

private theorem pairs7_0780 : (List.finRange 8).all (ledger0780.rawTestPair ranks0780 7)=true :=
  by decide +kernel

private theorem tail_0_0780 : ledger0780.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0780 : ledger0780.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0780 : ledger0780.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0780 : ledger0780.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0780 : ledger0780.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0780 : ledger0780.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0780 : ledger0780.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0780 : ledger0780.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0780 : ledger0780.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0780 : ledger0780.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0780 : ledger0780.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0780 : ledger0780.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0780 : ledger0780.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0780 : ledger0780.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0780 : ledger0780.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0780 : ledger0780.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0780 : ledger0780.searchHeader ranks0780=true :=
  ledger0780.header_of_parts ranks0780 checkedSlots0780
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0780.rawTestPair ranks0780 u)) pairs0_0780 pairs1_0780 pairs2_0780 pairs3_0780 pairs4_0780 pairs5_0780 pairs6_0780 pairs7_0780)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0780.tailWindow) tail_0_0780 tail_1_0780 tail_2_0780 tail_3_0780 tail_4_0780 tail_5_0780 tail_6_0780 tail_7_0780 tail_8_0780 tail_9_0780 tail_10_0780 tail_11_0780 tail_12_0780 tail_13_0780 tail_14_0780 tail_15_0780)

private def state0780_0000 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,0,2)],[0,1,2,3,4,6],480067584⟩

private theorem verified0780_0000 : state0780_0000.Tested ledger0780 ranks0780 :=
  by decide +kernel

private def state0780_0001 : PriceSearch.SearchPosition := ledger0780.rootPosition

private def saved0780_0001 : PriceSearch.Saved ledger0780 ranks0780 :=
  PriceSearch.Saved.insert state0780_0000 verified0780_0000 (
    PriceSearch.Saved.empty ledger0780 ranks0780)

private theorem verified0780_0001 : state0780_0001.Tested ledger0780 ranks0780 :=
  saved0780_0001.completes state0780_0001 (by decide +kernel)

theorem covered0780 : ledger0780.Certificate :=
  ledger0780.certificate_search ranks0780 checkedHeader0780 verified0780_0001

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0834 : ledger0834.sortedSlot ranks0834 0=true :=
  by decide +kernel

private theorem ordered_1_0834 : ledger0834.sortedSlot ranks0834 1=true :=
  by decide +kernel

private theorem ordered_2_0834 : ledger0834.sortedSlot ranks0834 2=true :=
  by decide +kernel

private theorem ordered_3_0834 : ledger0834.sortedSlot ranks0834 3=true :=
  by decide +kernel

private theorem ordered_4_0834 : ledger0834.sortedSlot ranks0834 4=true :=
  by decide +kernel

private theorem ordered_5_0834 : ledger0834.sortedSlot ranks0834 5=true :=
  by decide +kernel

private theorem ordered_6_0834 : ledger0834.sortedSlot ranks0834 6=true :=
  by decide +kernel

private theorem ordered_7_0834 : ledger0834.sortedSlot ranks0834 7=true :=
  by decide +kernel

private theorem names_0_0834 : ledger0834.coveredSlot ranks0834 0=true :=
  by decide +kernel

private theorem names_1_0834 : ledger0834.coveredSlot ranks0834 1=true :=
  by decide +kernel

private theorem names_2_0834 : ledger0834.coveredSlot ranks0834 2=true :=
  by decide +kernel

private theorem names_3_0834 : ledger0834.coveredSlot ranks0834 3=true :=
  by decide +kernel

private theorem names_4_0834 : ledger0834.coveredSlot ranks0834 4=true :=
  by decide +kernel

private theorem names_5_0834 : ledger0834.coveredSlot ranks0834 5=true :=
  by decide +kernel

private theorem names_6_0834 : ledger0834.coveredSlot ranks0834 6=true :=
  by decide +kernel

private theorem names_7_0834 : ledger0834.coveredSlot ranks0834 7=true :=
  by decide +kernel

private theorem checkedSlots0834 : ledger0834.slotChecks ranks0834=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0834.sortedSlot ranks0834 u && ledger0834.coveredSlot ranks0834 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0834,names_0_0834⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0834,names_1_0834⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0834,names_2_0834⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0834,names_3_0834⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0834,names_4_0834⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0834,names_5_0834⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0834,names_6_0834⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0834,names_7_0834⟩)

private theorem pair0_1_0834 : ledger0834.rawTestPair ranks0834 0 1=true :=
  by decide +kernel

private theorem pair0_2_0834 : ledger0834.rawTestPair ranks0834 0 2=true :=
  by decide +kernel

private theorem pair0_3_0834 : ledger0834.rawTestPair ranks0834 0 3=true :=
  by decide +kernel

private theorem pair0_4_0834 : ledger0834.rawTestPair ranks0834 0 4=true :=
  by decide +kernel

private theorem pair0_5_0834 : ledger0834.rawTestPair ranks0834 0 5=true :=
  by decide +kernel

private theorem pair0_6_0834 : ledger0834.rawTestPair ranks0834 0 6=true :=
  by decide +kernel

private theorem pair0_7_0834 : ledger0834.rawTestPair ranks0834 0 7=true :=
  by decide +kernel

private theorem pairs0_0834 : (List.finRange 8).all (ledger0834.rawTestPair ranks0834 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0834.rawTestPair ranks0834 0)
    (by decide +kernel) pair0_1_0834 pair0_2_0834 pair0_3_0834 pair0_4_0834 pair0_5_0834 pair0_6_0834 pair0_7_0834

private theorem pairs1_0834 : (List.finRange 8).all (ledger0834.rawTestPair ranks0834 1)=true :=
  by decide +kernel

private theorem pairs2_0834 : (List.finRange 8).all (ledger0834.rawTestPair ranks0834 2)=true :=
  by decide +kernel

private theorem pairs3_0834 : (List.finRange 8).all (ledger0834.rawTestPair ranks0834 3)=true :=
  by decide +kernel

private theorem pairs4_0834 : (List.finRange 8).all (ledger0834.rawTestPair ranks0834 4)=true :=
  by decide +kernel

private theorem pairs5_0834 : (List.finRange 8).all (ledger0834.rawTestPair ranks0834 5)=true :=
  by decide +kernel

private theorem pairs6_0834 : (List.finRange 8).all (ledger0834.rawTestPair ranks0834 6)=true :=
  by decide +kernel

private theorem pairs7_0834 : (List.finRange 8).all (ledger0834.rawTestPair ranks0834 7)=true :=
  by decide +kernel

private theorem tail_0_0834 : ledger0834.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0834 : ledger0834.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0834 : ledger0834.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0834 : ledger0834.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0834 : ledger0834.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0834 : ledger0834.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0834 : ledger0834.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0834 : ledger0834.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0834 : ledger0834.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0834 : ledger0834.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0834 : ledger0834.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0834 : ledger0834.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0834 : ledger0834.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0834 : ledger0834.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0834 : ledger0834.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0834 : ledger0834.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0834 : ledger0834.searchHeader ranks0834=true :=
  ledger0834.header_of_parts ranks0834 checkedSlots0834
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0834.rawTestPair ranks0834 u)) pairs0_0834 pairs1_0834 pairs2_0834 pairs3_0834 pairs4_0834 pairs5_0834 pairs6_0834 pairs7_0834)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0834.tailWindow) tail_0_0834 tail_1_0834 tail_2_0834 tail_3_0834 tail_4_0834 tail_5_0834 tail_6_0834 tail_7_0834 tail_8_0834 tail_9_0834 tail_10_0834 tail_11_0834 tail_12_0834 tail_13_0834 tail_14_0834 tail_15_0834)

private def state0834_0000 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(7,0,3),(5,0,4)],[0,6],1365868544⟩

private theorem verified0834_0000 : state0834_0000.Tested ledger0834 ranks0834 :=
  by decide +kernel

private def state0834_0001 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(7,0,3)],[0,5,6],1176961024⟩

private def saved0834_0001 : PriceSearch.Saved ledger0834 ranks0834 :=
  PriceSearch.Saved.insert state0834_0000 verified0834_0000 (
    PriceSearch.Saved.empty ledger0834 ranks0834)

private theorem verified0834_0001 : state0834_0001.Tested ledger0834 ranks0834 :=
  saved0834_0001.completes state0834_0001 (by decide +kernel)

private def state0834_0002 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],947421184⟩

private def saved0834_0002 : PriceSearch.Saved ledger0834 ranks0834 :=
  PriceSearch.Saved.insert state0834_0001 verified0834_0001 (
    PriceSearch.Saved.empty ledger0834 ranks0834)

private theorem verified0834_0002 : state0834_0002.Tested ledger0834 ranks0834 :=
  saved0834_0002.completes state0834_0002 (by decide +kernel)

private def state0834_0003 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,2)],[0,4,5,6,7],720502784⟩

private def saved0834_0003 : PriceSearch.Saved ledger0834 ranks0834 :=
  PriceSearch.Saved.insert state0834_0002 verified0834_0002 (
    PriceSearch.Saved.empty ledger0834 ranks0834)

private theorem verified0834_0003 : state0834_0003.Tested ledger0834 ranks0834 :=
  saved0834_0003.completes state0834_0003 (by decide +kernel)

private def state0834_0004 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],491159552⟩

private def saved0834_0004 : PriceSearch.Saved ledger0834 ranks0834 :=
  PriceSearch.Saved.insert state0834_0003 verified0834_0003 (
    PriceSearch.Saved.empty ledger0834 ranks0834)

private theorem verified0834_0004 : state0834_0004.Tested ledger0834 ranks0834 :=
  saved0834_0004.completes state0834_0004 (by decide +kernel)

private def state0834_0005 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],435806208⟩

private theorem verified0834_0005 : state0834_0005.Tested ledger0834 ranks0834 :=
  by decide +kernel

private def state0834_0006 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],258670592⟩

private def saved0834_0006 : PriceSearch.Saved ledger0834 ranks0834 :=
  PriceSearch.Saved.insert state0834_0004 verified0834_0004 (
    PriceSearch.Saved.insert state0834_0005 verified0834_0005 (
    PriceSearch.Saved.empty ledger0834 ranks0834))

private theorem verified0834_0006 : state0834_0006.Tested ledger0834 ranks0834 :=
  saved0834_0006.completes state0834_0006 (by decide +kernel)

private def state0834_0007 : PriceSearch.SearchPosition := ledger0834.rootPosition

private def saved0834_0007 : PriceSearch.Saved ledger0834 ranks0834 :=
  PriceSearch.Saved.insert state0834_0006 verified0834_0006 (
    PriceSearch.Saved.empty ledger0834 ranks0834)

private theorem verified0834_0007 : state0834_0007.Tested ledger0834 ranks0834 :=
  saved0834_0007.completes state0834_0007 (by decide +kernel)

theorem covered0834 : ledger0834.Certificate :=
  ledger0834.certificate_search ranks0834 checkedHeader0834 verified0834_0007

end Levine.BookPair.PriceChecks
