import Levine.BookPairPriceData.Part045
import Levine.BookPairPriceRankData.Part045
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1122 : ledger1122.sortedSlot ranks1122 0=true :=
  by decide +kernel

private theorem ordered_1_1122 : ledger1122.sortedSlot ranks1122 1=true :=
  by decide +kernel

private theorem ordered_2_1122 : ledger1122.sortedSlot ranks1122 2=true :=
  by decide +kernel

private theorem ordered_3_1122 : ledger1122.sortedSlot ranks1122 3=true :=
  by decide +kernel

private theorem ordered_4_1122 : ledger1122.sortedSlot ranks1122 4=true :=
  by decide +kernel

private theorem ordered_5_1122 : ledger1122.sortedSlot ranks1122 5=true :=
  by decide +kernel

private theorem ordered_6_1122 : ledger1122.sortedSlot ranks1122 6=true :=
  by decide +kernel

private theorem ordered_7_1122 : ledger1122.sortedSlot ranks1122 7=true :=
  by decide +kernel

private theorem names_0_1122 : ledger1122.coveredSlot ranks1122 0=true :=
  by decide +kernel

private theorem names_1_1122 : ledger1122.coveredSlot ranks1122 1=true :=
  by decide +kernel

private theorem names_2_1122 : ledger1122.coveredSlot ranks1122 2=true :=
  by decide +kernel

private theorem names_3_1122 : ledger1122.coveredSlot ranks1122 3=true :=
  by decide +kernel

private theorem names_4_1122 : ledger1122.coveredSlot ranks1122 4=true :=
  by decide +kernel

private theorem names_5_1122 : ledger1122.coveredSlot ranks1122 5=true :=
  by decide +kernel

private theorem names_6_1122 : ledger1122.coveredSlot ranks1122 6=true :=
  by decide +kernel

private theorem names_7_1122 : ledger1122.coveredSlot ranks1122 7=true :=
  by decide +kernel

private theorem checkedSlots1122 : ledger1122.slotChecks ranks1122=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1122.sortedSlot ranks1122 u && ledger1122.coveredSlot ranks1122 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1122,names_0_1122⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1122,names_1_1122⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1122,names_2_1122⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1122,names_3_1122⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1122,names_4_1122⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1122,names_5_1122⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1122,names_6_1122⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1122,names_7_1122⟩)

private theorem pairs0_1122 : (List.finRange 8).all (ledger1122.rawTestPair ranks1122 0)=true :=
  by decide +kernel

private theorem pairs1_1122 : (List.finRange 8).all (ledger1122.rawTestPair ranks1122 1)=true :=
  by decide +kernel

private theorem pairs2_1122 : (List.finRange 8).all (ledger1122.rawTestPair ranks1122 2)=true :=
  by decide +kernel

private theorem pairs3_1122 : (List.finRange 8).all (ledger1122.rawTestPair ranks1122 3)=true :=
  by decide +kernel

private theorem pairs4_1122 : (List.finRange 8).all (ledger1122.rawTestPair ranks1122 4)=true :=
  by decide +kernel

private theorem pairs5_1122 : (List.finRange 8).all (ledger1122.rawTestPair ranks1122 5)=true :=
  by decide +kernel

private theorem pairs6_1122 : (List.finRange 8).all (ledger1122.rawTestPair ranks1122 6)=true :=
  by decide +kernel

private theorem pairs7_1122 : (List.finRange 8).all (ledger1122.rawTestPair ranks1122 7)=true :=
  by decide +kernel

private theorem tail_0_1122 : ledger1122.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1122 : ledger1122.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1122 : ledger1122.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1122 : ledger1122.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1122 : ledger1122.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1122 : ledger1122.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1122 : ledger1122.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1122 : ledger1122.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1122 : ledger1122.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1122 : ledger1122.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1122 : ledger1122.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1122 : ledger1122.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1122 : ledger1122.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1122 : ledger1122.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1122 : ledger1122.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1122 : ledger1122.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1122 : ledger1122.searchHeader ranks1122=true :=
  ledger1122.header_of_parts ranks1122 checkedSlots1122
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1122.rawTestPair ranks1122 u)) pairs0_1122 pairs1_1122 pairs2_1122 pairs3_1122 pairs4_1122 pairs5_1122 pairs6_1122 pairs7_1122)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1122.tailWindow) tail_0_1122 tail_1_1122 tail_2_1122 tail_3_1122 tail_4_1122 tail_5_1122 tail_6_1122 tail_7_1122 tail_8_1122 tail_9_1122 tail_10_1122 tail_11_1122 tail_12_1122 tail_13_1122 tail_14_1122 tail_15_1122)

theorem covered1122 : ledger1122.Certificate :=
  ledger1122.certificate_search ranks1122 checkedHeader1122 (by decide +kernel)

private theorem ordered_0_1103 : ledger1103.sortedSlot ranks1103 0=true :=
  by decide +kernel

private theorem ordered_1_1103 : ledger1103.sortedSlot ranks1103 1=true :=
  by decide +kernel

private theorem ordered_2_1103 : ledger1103.sortedSlot ranks1103 2=true :=
  by decide +kernel

private theorem ordered_3_1103 : ledger1103.sortedSlot ranks1103 3=true :=
  by decide +kernel

private theorem ordered_4_1103 : ledger1103.sortedSlot ranks1103 4=true :=
  by decide +kernel

private theorem ordered_5_1103 : ledger1103.sortedSlot ranks1103 5=true :=
  by decide +kernel

private theorem ordered_6_1103 : ledger1103.sortedSlot ranks1103 6=true :=
  by decide +kernel

private theorem ordered_7_1103 : ledger1103.sortedSlot ranks1103 7=true :=
  by decide +kernel

private theorem names_0_1103 : ledger1103.coveredSlot ranks1103 0=true :=
  by decide +kernel

private theorem names_1_1103 : ledger1103.coveredSlot ranks1103 1=true :=
  by decide +kernel

private theorem names_2_1103 : ledger1103.coveredSlot ranks1103 2=true :=
  by decide +kernel

private theorem names_3_1103 : ledger1103.coveredSlot ranks1103 3=true :=
  by decide +kernel

private theorem names_4_1103 : ledger1103.coveredSlot ranks1103 4=true :=
  by decide +kernel

private theorem names_5_1103 : ledger1103.coveredSlot ranks1103 5=true :=
  by decide +kernel

private theorem names_6_1103 : ledger1103.coveredSlot ranks1103 6=true :=
  by decide +kernel

private theorem names_7_1103 : ledger1103.coveredSlot ranks1103 7=true :=
  by decide +kernel

private theorem checkedSlots1103 : ledger1103.slotChecks ranks1103=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1103.sortedSlot ranks1103 u && ledger1103.coveredSlot ranks1103 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1103,names_0_1103⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1103,names_1_1103⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1103,names_2_1103⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1103,names_3_1103⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1103,names_4_1103⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1103,names_5_1103⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1103,names_6_1103⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1103,names_7_1103⟩)

private theorem pair0_1_1103 : ledger1103.rawTestPair ranks1103 0 1=true :=
  by decide +kernel

private theorem pair0_2_1103 : ledger1103.rawTestPair ranks1103 0 2=true :=
  by decide +kernel

private theorem pair0_3_1103 : ledger1103.rawTestPair ranks1103 0 3=true :=
  by decide +kernel

private theorem pair0_4_1103 : ledger1103.rawTestPair ranks1103 0 4=true :=
  by decide +kernel

private theorem pair0_5_1103 : ledger1103.rawTestPair ranks1103 0 5=true :=
  by decide +kernel

private theorem pair0_6_1103 : ledger1103.rawTestPair ranks1103 0 6=true :=
  by decide +kernel

private theorem pair0_7_1103 : ledger1103.rawTestPair ranks1103 0 7=true :=
  by decide +kernel

private theorem pairs0_1103 : (List.finRange 8).all (ledger1103.rawTestPair ranks1103 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1103.rawTestPair ranks1103 0)
    (by decide +kernel) pair0_1_1103 pair0_2_1103 pair0_3_1103 pair0_4_1103 pair0_5_1103 pair0_6_1103 pair0_7_1103

private theorem pairs1_1103 : (List.finRange 8).all (ledger1103.rawTestPair ranks1103 1)=true :=
  by decide +kernel

private theorem pairs2_1103 : (List.finRange 8).all (ledger1103.rawTestPair ranks1103 2)=true :=
  by decide +kernel

private theorem pairs3_1103 : (List.finRange 8).all (ledger1103.rawTestPair ranks1103 3)=true :=
  by decide +kernel

private theorem pairs4_1103 : (List.finRange 8).all (ledger1103.rawTestPair ranks1103 4)=true :=
  by decide +kernel

private theorem pairs5_1103 : (List.finRange 8).all (ledger1103.rawTestPair ranks1103 5)=true :=
  by decide +kernel

private theorem pairs6_1103 : (List.finRange 8).all (ledger1103.rawTestPair ranks1103 6)=true :=
  by decide +kernel

private theorem pairs7_1103 : (List.finRange 8).all (ledger1103.rawTestPair ranks1103 7)=true :=
  by decide +kernel

private theorem tail_0_1103 : ledger1103.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1103 : ledger1103.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1103 : ledger1103.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1103 : ledger1103.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1103 : ledger1103.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1103 : ledger1103.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1103 : ledger1103.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1103 : ledger1103.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1103 : ledger1103.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1103 : ledger1103.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1103 : ledger1103.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1103 : ledger1103.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1103 : ledger1103.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1103 : ledger1103.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1103 : ledger1103.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1103 : ledger1103.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1103 : ledger1103.searchHeader ranks1103=true :=
  ledger1103.header_of_parts ranks1103 checkedSlots1103
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1103.rawTestPair ranks1103 u)) pairs0_1103 pairs1_1103 pairs2_1103 pairs3_1103 pairs4_1103 pairs5_1103 pairs6_1103 pairs7_1103)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1103.tailWindow) tail_0_1103 tail_1_1103 tail_2_1103 tail_3_1103 tail_4_1103 tail_5_1103 tail_6_1103 tail_7_1103 tail_8_1103 tail_9_1103 tail_10_1103 tail_11_1103 tail_12_1103 tail_13_1103 tail_14_1103 tail_15_1103)

theorem covered1103 : ledger1103.Certificate :=
  ledger1103.certificate_search ranks1103 checkedHeader1103 (by decide +kernel)

private theorem ordered_0_1094 : ledger1094.sortedSlot ranks1094 0=true :=
  by decide +kernel

private theorem ordered_1_1094 : ledger1094.sortedSlot ranks1094 1=true :=
  by decide +kernel

private theorem ordered_2_1094 : ledger1094.sortedSlot ranks1094 2=true :=
  by decide +kernel

private theorem ordered_3_1094 : ledger1094.sortedSlot ranks1094 3=true :=
  by decide +kernel

private theorem ordered_4_1094 : ledger1094.sortedSlot ranks1094 4=true :=
  by decide +kernel

private theorem ordered_5_1094 : ledger1094.sortedSlot ranks1094 5=true :=
  by decide +kernel

private theorem ordered_6_1094 : ledger1094.sortedSlot ranks1094 6=true :=
  by decide +kernel

private theorem ordered_7_1094 : ledger1094.sortedSlot ranks1094 7=true :=
  by decide +kernel

private theorem names_0_1094 : ledger1094.coveredSlot ranks1094 0=true :=
  by decide +kernel

private theorem names_1_1094 : ledger1094.coveredSlot ranks1094 1=true :=
  by decide +kernel

private theorem names_2_1094 : ledger1094.coveredSlot ranks1094 2=true :=
  by decide +kernel

private theorem names_3_1094 : ledger1094.coveredSlot ranks1094 3=true :=
  by decide +kernel

private theorem names_4_1094 : ledger1094.coveredSlot ranks1094 4=true :=
  by decide +kernel

private theorem names_5_1094 : ledger1094.coveredSlot ranks1094 5=true :=
  by decide +kernel

private theorem names_6_1094 : ledger1094.coveredSlot ranks1094 6=true :=
  by decide +kernel

private theorem names_7_1094 : ledger1094.coveredSlot ranks1094 7=true :=
  by decide +kernel

private theorem checkedSlots1094 : ledger1094.slotChecks ranks1094=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1094.sortedSlot ranks1094 u && ledger1094.coveredSlot ranks1094 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1094,names_0_1094⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1094,names_1_1094⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1094,names_2_1094⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1094,names_3_1094⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1094,names_4_1094⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1094,names_5_1094⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1094,names_6_1094⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1094,names_7_1094⟩)

private theorem pairs0_1094 : (List.finRange 8).all (ledger1094.rawTestPair ranks1094 0)=true :=
  by decide +kernel

private theorem pairs1_1094 : (List.finRange 8).all (ledger1094.rawTestPair ranks1094 1)=true :=
  by decide +kernel

private theorem pairs2_1094 : (List.finRange 8).all (ledger1094.rawTestPair ranks1094 2)=true :=
  by decide +kernel

private theorem pairs3_1094 : (List.finRange 8).all (ledger1094.rawTestPair ranks1094 3)=true :=
  by decide +kernel

private theorem pairs4_1094 : (List.finRange 8).all (ledger1094.rawTestPair ranks1094 4)=true :=
  by decide +kernel

private theorem pairs5_1094 : (List.finRange 8).all (ledger1094.rawTestPair ranks1094 5)=true :=
  by decide +kernel

private theorem pairs6_1094 : (List.finRange 8).all (ledger1094.rawTestPair ranks1094 6)=true :=
  by decide +kernel

private theorem pairs7_1094 : (List.finRange 8).all (ledger1094.rawTestPair ranks1094 7)=true :=
  by decide +kernel

private theorem tail_0_1094 : ledger1094.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1094 : ledger1094.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1094 : ledger1094.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1094 : ledger1094.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1094 : ledger1094.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1094 : ledger1094.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1094 : ledger1094.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1094 : ledger1094.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1094 : ledger1094.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1094 : ledger1094.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1094 : ledger1094.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1094 : ledger1094.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1094 : ledger1094.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1094 : ledger1094.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1094 : ledger1094.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1094 : ledger1094.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1094 : ledger1094.searchHeader ranks1094=true :=
  ledger1094.header_of_parts ranks1094 checkedSlots1094
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1094.rawTestPair ranks1094 u)) pairs0_1094 pairs1_1094 pairs2_1094 pairs3_1094 pairs4_1094 pairs5_1094 pairs6_1094 pairs7_1094)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1094.tailWindow) tail_0_1094 tail_1_1094 tail_2_1094 tail_3_1094 tail_4_1094 tail_5_1094 tail_6_1094 tail_7_1094 tail_8_1094 tail_9_1094 tail_10_1094 tail_11_1094 tail_12_1094 tail_13_1094 tail_14_1094 tail_15_1094)

theorem covered1094 : ledger1094.Certificate :=
  ledger1094.certificate_search ranks1094 checkedHeader1094 (by decide +kernel)

private theorem ordered_0_1125 : ledger1125.sortedSlot ranks1125 0=true :=
  by decide +kernel

private theorem ordered_1_1125 : ledger1125.sortedSlot ranks1125 1=true :=
  by decide +kernel

private theorem ordered_2_1125 : ledger1125.sortedSlot ranks1125 2=true :=
  by decide +kernel

private theorem ordered_3_1125 : ledger1125.sortedSlot ranks1125 3=true :=
  by decide +kernel

private theorem ordered_4_1125 : ledger1125.sortedSlot ranks1125 4=true :=
  by decide +kernel

private theorem ordered_5_1125 : ledger1125.sortedSlot ranks1125 5=true :=
  by decide +kernel

private theorem ordered_6_1125 : ledger1125.sortedSlot ranks1125 6=true :=
  by decide +kernel

private theorem ordered_7_1125 : ledger1125.sortedSlot ranks1125 7=true :=
  by decide +kernel

private theorem names_0_1125 : ledger1125.coveredSlot ranks1125 0=true :=
  by decide +kernel

private theorem names_1_1125 : ledger1125.coveredSlot ranks1125 1=true :=
  by decide +kernel

private theorem names_2_1125 : ledger1125.coveredSlot ranks1125 2=true :=
  by decide +kernel

private theorem names_3_1125 : ledger1125.coveredSlot ranks1125 3=true :=
  by decide +kernel

private theorem names_4_1125 : ledger1125.coveredSlot ranks1125 4=true :=
  by decide +kernel

private theorem names_5_1125 : ledger1125.coveredSlot ranks1125 5=true :=
  by decide +kernel

private theorem names_6_1125 : ledger1125.coveredSlot ranks1125 6=true :=
  by decide +kernel

private theorem names_7_1125 : ledger1125.coveredSlot ranks1125 7=true :=
  by decide +kernel

private theorem checkedSlots1125 : ledger1125.slotChecks ranks1125=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1125.sortedSlot ranks1125 u && ledger1125.coveredSlot ranks1125 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1125,names_0_1125⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1125,names_1_1125⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1125,names_2_1125⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1125,names_3_1125⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1125,names_4_1125⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1125,names_5_1125⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1125,names_6_1125⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1125,names_7_1125⟩)

private theorem pair0_2_1125 : ledger1125.rawTestPair ranks1125 0 2=true :=
  by decide +kernel

private theorem pair0_3_1125 : ledger1125.rawTestPair ranks1125 0 3=true :=
  by decide +kernel

private theorem pairs0_1125 : (List.finRange 8).all (ledger1125.rawTestPair ranks1125 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1125.rawTestPair ranks1125 0)
    (by decide +kernel) (by decide +kernel) pair0_2_1125 pair0_3_1125 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_1125 : (List.finRange 8).all (ledger1125.rawTestPair ranks1125 1)=true :=
  by decide +kernel

private theorem pairs2_1125 : (List.finRange 8).all (ledger1125.rawTestPair ranks1125 2)=true :=
  by decide +kernel

private theorem pairs3_1125 : (List.finRange 8).all (ledger1125.rawTestPair ranks1125 3)=true :=
  by decide +kernel

private theorem pairs4_1125 : (List.finRange 8).all (ledger1125.rawTestPair ranks1125 4)=true :=
  by decide +kernel

private theorem pairs5_1125 : (List.finRange 8).all (ledger1125.rawTestPair ranks1125 5)=true :=
  by decide +kernel

private theorem pairs6_1125 : (List.finRange 8).all (ledger1125.rawTestPair ranks1125 6)=true :=
  by decide +kernel

private theorem pairs7_1125 : (List.finRange 8).all (ledger1125.rawTestPair ranks1125 7)=true :=
  by decide +kernel

private theorem tail_0_1125 : ledger1125.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1125 : ledger1125.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1125 : ledger1125.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1125 : ledger1125.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1125 : ledger1125.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1125 : ledger1125.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1125 : ledger1125.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1125 : ledger1125.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1125 : ledger1125.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1125 : ledger1125.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1125 : ledger1125.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1125 : ledger1125.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1125 : ledger1125.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1125 : ledger1125.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1125 : ledger1125.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1125 : ledger1125.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1125 : ledger1125.searchHeader ranks1125=true :=
  ledger1125.header_of_parts ranks1125 checkedSlots1125
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1125.rawTestPair ranks1125 u)) pairs0_1125 pairs1_1125 pairs2_1125 pairs3_1125 pairs4_1125 pairs5_1125 pairs6_1125 pairs7_1125)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1125.tailWindow) tail_0_1125 tail_1_1125 tail_2_1125 tail_3_1125 tail_4_1125 tail_5_1125 tail_6_1125 tail_7_1125 tail_8_1125 tail_9_1125 tail_10_1125 tail_11_1125 tail_12_1125 tail_13_1125 tail_14_1125 tail_15_1125)

private def state1125_0000 : PriceSearch.SearchPosition := ledger1125.rootPosition

private theorem verified1125_0000 : state1125_0000.Tested ledger1125 ranks1125 :=
  by decide +kernel

theorem covered1125 : ledger1125.Certificate :=
  ledger1125.certificate_search ranks1125 checkedHeader1125 verified1125_0000

private theorem ordered_0_1071 : ledger1071.sortedSlot ranks1071 0=true :=
  by decide +kernel

private theorem ordered_1_1071 : ledger1071.sortedSlot ranks1071 1=true :=
  by decide +kernel

private theorem ordered_2_1071 : ledger1071.sortedSlot ranks1071 2=true :=
  by decide +kernel

private theorem ordered_3_1071 : ledger1071.sortedSlot ranks1071 3=true :=
  by decide +kernel

private theorem ordered_4_1071 : ledger1071.sortedSlot ranks1071 4=true :=
  by decide +kernel

private theorem ordered_5_1071 : ledger1071.sortedSlot ranks1071 5=true :=
  by decide +kernel

private theorem ordered_6_1071 : ledger1071.sortedSlot ranks1071 6=true :=
  by decide +kernel

private theorem ordered_7_1071 : ledger1071.sortedSlot ranks1071 7=true :=
  by decide +kernel

private theorem names_0_1071 : ledger1071.coveredSlot ranks1071 0=true :=
  by decide +kernel

private theorem names_1_1071 : ledger1071.coveredSlot ranks1071 1=true :=
  by decide +kernel

private theorem names_2_1071 : ledger1071.coveredSlot ranks1071 2=true :=
  by decide +kernel

private theorem names_3_1071 : ledger1071.coveredSlot ranks1071 3=true :=
  by decide +kernel

private theorem names_4_1071 : ledger1071.coveredSlot ranks1071 4=true :=
  by decide +kernel

private theorem names_5_1071 : ledger1071.coveredSlot ranks1071 5=true :=
  by decide +kernel

private theorem names_6_1071 : ledger1071.coveredSlot ranks1071 6=true :=
  by decide +kernel

private theorem names_7_1071 : ledger1071.coveredSlot ranks1071 7=true :=
  by decide +kernel

private theorem checkedSlots1071 : ledger1071.slotChecks ranks1071=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1071.sortedSlot ranks1071 u && ledger1071.coveredSlot ranks1071 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1071,names_0_1071⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1071,names_1_1071⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1071,names_2_1071⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1071,names_3_1071⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1071,names_4_1071⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1071,names_5_1071⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1071,names_6_1071⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1071,names_7_1071⟩)

private theorem pair0_1_1071 : ledger1071.rawTestPair ranks1071 0 1=true :=
  by decide +kernel

private theorem pair0_2_1071 : ledger1071.rawTestPair ranks1071 0 2=true :=
  by decide +kernel

private theorem pair0_3_1071 : ledger1071.rawTestPair ranks1071 0 3=true :=
  by decide +kernel

private theorem pair0_4_1071 : ledger1071.rawTestPair ranks1071 0 4=true :=
  by decide +kernel

private theorem pair0_5_1071 : ledger1071.rawTestPair ranks1071 0 5=true :=
  by decide +kernel

private theorem pair0_6_1071 : ledger1071.rawTestPair ranks1071 0 6=true :=
  by decide +kernel

private theorem pair0_7_1071 : ledger1071.rawTestPair ranks1071 0 7=true :=
  by decide +kernel

private theorem pairs0_1071 : (List.finRange 8).all (ledger1071.rawTestPair ranks1071 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1071.rawTestPair ranks1071 0)
    (by decide +kernel) pair0_1_1071 pair0_2_1071 pair0_3_1071 pair0_4_1071 pair0_5_1071 pair0_6_1071 pair0_7_1071

private theorem pairs1_1071 : (List.finRange 8).all (ledger1071.rawTestPair ranks1071 1)=true :=
  by decide +kernel

private theorem pairs2_1071 : (List.finRange 8).all (ledger1071.rawTestPair ranks1071 2)=true :=
  by decide +kernel

private theorem pairs3_1071 : (List.finRange 8).all (ledger1071.rawTestPair ranks1071 3)=true :=
  by decide +kernel

private theorem pairs4_1071 : (List.finRange 8).all (ledger1071.rawTestPair ranks1071 4)=true :=
  by decide +kernel

private theorem pairs5_1071 : (List.finRange 8).all (ledger1071.rawTestPair ranks1071 5)=true :=
  by decide +kernel

private theorem pairs6_1071 : (List.finRange 8).all (ledger1071.rawTestPair ranks1071 6)=true :=
  by decide +kernel

private theorem pairs7_1071 : (List.finRange 8).all (ledger1071.rawTestPair ranks1071 7)=true :=
  by decide +kernel

private theorem tail_0_1071 : ledger1071.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1071 : ledger1071.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1071 : ledger1071.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1071 : ledger1071.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1071 : ledger1071.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1071 : ledger1071.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1071 : ledger1071.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1071 : ledger1071.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1071 : ledger1071.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1071 : ledger1071.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1071 : ledger1071.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1071 : ledger1071.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1071 : ledger1071.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1071 : ledger1071.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1071 : ledger1071.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1071 : ledger1071.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1071 : ledger1071.searchHeader ranks1071=true :=
  ledger1071.header_of_parts ranks1071 checkedSlots1071
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1071.rawTestPair ranks1071 u)) pairs0_1071 pairs1_1071 pairs2_1071 pairs3_1071 pairs4_1071 pairs5_1071 pairs6_1071 pairs7_1071)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1071.tailWindow) tail_0_1071 tail_1_1071 tail_2_1071 tail_3_1071 tail_4_1071 tail_5_1071 tail_6_1071 tail_7_1071 tail_8_1071 tail_9_1071 tail_10_1071 tail_11_1071 tail_12_1071 tail_13_1071 tail_14_1071 tail_15_1071)

private def state1071_0000 : PriceSearch.SearchPosition := ledger1071.rootPosition

private theorem verified1071_0000 : state1071_0000.Tested ledger1071 ranks1071 :=
  by decide +kernel

theorem covered1071 : ledger1071.Certificate :=
  ledger1071.certificate_search ranks1071 checkedHeader1071 verified1071_0000

private theorem ordered_0_1086 : ledger1086.sortedSlot ranks1086 0=true :=
  by decide +kernel

private theorem ordered_1_1086 : ledger1086.sortedSlot ranks1086 1=true :=
  by decide +kernel

private theorem ordered_2_1086 : ledger1086.sortedSlot ranks1086 2=true :=
  by decide +kernel

private theorem ordered_3_1086 : ledger1086.sortedSlot ranks1086 3=true :=
  by decide +kernel

private theorem ordered_4_1086 : ledger1086.sortedSlot ranks1086 4=true :=
  by decide +kernel

private theorem ordered_5_1086 : ledger1086.sortedSlot ranks1086 5=true :=
  by decide +kernel

private theorem ordered_6_1086 : ledger1086.sortedSlot ranks1086 6=true :=
  by decide +kernel

private theorem ordered_7_1086 : ledger1086.sortedSlot ranks1086 7=true :=
  by decide +kernel

private theorem names_0_1086 : ledger1086.coveredSlot ranks1086 0=true :=
  by decide +kernel

private theorem names_1_1086 : ledger1086.coveredSlot ranks1086 1=true :=
  by decide +kernel

private theorem names_2_1086 : ledger1086.coveredSlot ranks1086 2=true :=
  by decide +kernel

private theorem names_3_1086 : ledger1086.coveredSlot ranks1086 3=true :=
  by decide +kernel

private theorem names_4_1086 : ledger1086.coveredSlot ranks1086 4=true :=
  by decide +kernel

private theorem names_5_1086 : ledger1086.coveredSlot ranks1086 5=true :=
  by decide +kernel

private theorem names_6_1086 : ledger1086.coveredSlot ranks1086 6=true :=
  by decide +kernel

private theorem names_7_1086 : ledger1086.coveredSlot ranks1086 7=true :=
  by decide +kernel

private theorem checkedSlots1086 : ledger1086.slotChecks ranks1086=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1086.sortedSlot ranks1086 u && ledger1086.coveredSlot ranks1086 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1086,names_0_1086⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1086,names_1_1086⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1086,names_2_1086⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1086,names_3_1086⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1086,names_4_1086⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1086,names_5_1086⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1086,names_6_1086⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1086,names_7_1086⟩)

private theorem pair0_1_1086 : ledger1086.rawTestPair ranks1086 0 1=true :=
  by decide +kernel

private theorem pair0_2_1086 : ledger1086.rawTestPair ranks1086 0 2=true :=
  by decide +kernel

private theorem pair0_3_1086 : ledger1086.rawTestPair ranks1086 0 3=true :=
  by decide +kernel

private theorem pair0_4_1086 : ledger1086.rawTestPair ranks1086 0 4=true :=
  by decide +kernel

private theorem pair0_5_1086 : ledger1086.rawTestPair ranks1086 0 5=true :=
  by decide +kernel

private theorem pair0_6_1086 : ledger1086.rawTestPair ranks1086 0 6=true :=
  by decide +kernel

private theorem pair0_7_1086 : ledger1086.rawTestPair ranks1086 0 7=true :=
  by decide +kernel

private theorem pairs0_1086 : (List.finRange 8).all (ledger1086.rawTestPair ranks1086 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1086.rawTestPair ranks1086 0)
    (by decide +kernel) pair0_1_1086 pair0_2_1086 pair0_3_1086 pair0_4_1086 pair0_5_1086 pair0_6_1086 pair0_7_1086

private theorem pairs1_1086 : (List.finRange 8).all (ledger1086.rawTestPair ranks1086 1)=true :=
  by decide +kernel

private theorem pairs2_1086 : (List.finRange 8).all (ledger1086.rawTestPair ranks1086 2)=true :=
  by decide +kernel

private theorem pairs3_1086 : (List.finRange 8).all (ledger1086.rawTestPair ranks1086 3)=true :=
  by decide +kernel

private theorem pairs4_1086 : (List.finRange 8).all (ledger1086.rawTestPair ranks1086 4)=true :=
  by decide +kernel

private theorem pairs5_1086 : (List.finRange 8).all (ledger1086.rawTestPair ranks1086 5)=true :=
  by decide +kernel

private theorem pairs6_1086 : (List.finRange 8).all (ledger1086.rawTestPair ranks1086 6)=true :=
  by decide +kernel

private theorem pairs7_1086 : (List.finRange 8).all (ledger1086.rawTestPair ranks1086 7)=true :=
  by decide +kernel

private theorem tail_0_1086 : ledger1086.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1086 : ledger1086.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1086 : ledger1086.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1086 : ledger1086.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1086 : ledger1086.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1086 : ledger1086.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1086 : ledger1086.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1086 : ledger1086.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1086 : ledger1086.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1086 : ledger1086.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1086 : ledger1086.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1086 : ledger1086.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1086 : ledger1086.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1086 : ledger1086.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1086 : ledger1086.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1086 : ledger1086.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1086 : ledger1086.searchHeader ranks1086=true :=
  ledger1086.header_of_parts ranks1086 checkedSlots1086
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1086.rawTestPair ranks1086 u)) pairs0_1086 pairs1_1086 pairs2_1086 pairs3_1086 pairs4_1086 pairs5_1086 pairs6_1086 pairs7_1086)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1086.tailWindow) tail_0_1086 tail_1_1086 tail_2_1086 tail_3_1086 tail_4_1086 tail_5_1086 tail_6_1086 tail_7_1086 tail_8_1086 tail_9_1086 tail_10_1086 tail_11_1086 tail_12_1086 tail_13_1086 tail_14_1086 tail_15_1086)

private def state1086_0000 : PriceSearch.SearchPosition := ledger1086.rootPosition

private theorem verified1086_0000 : state1086_0000.Tested ledger1086 ranks1086 :=
  by decide +kernel

theorem covered1086 : ledger1086.Certificate :=
  ledger1086.certificate_search ranks1086 checkedHeader1086 verified1086_0000

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1131 : ledger1131.sortedSlot ranks1131 0=true :=
  by decide +kernel

private theorem ordered_1_1131 : ledger1131.sortedSlot ranks1131 1=true :=
  by decide +kernel

private theorem ordered_2_1131 : ledger1131.sortedSlot ranks1131 2=true :=
  by decide +kernel

private theorem ordered_3_1131 : ledger1131.sortedSlot ranks1131 3=true :=
  by decide +kernel

private theorem ordered_4_1131 : ledger1131.sortedSlot ranks1131 4=true :=
  by decide +kernel

private theorem ordered_5_1131 : ledger1131.sortedSlot ranks1131 5=true :=
  by decide +kernel

private theorem ordered_6_1131 : ledger1131.sortedSlot ranks1131 6=true :=
  by decide +kernel

private theorem ordered_7_1131 : ledger1131.sortedSlot ranks1131 7=true :=
  by decide +kernel

private theorem names_0_1131 : ledger1131.coveredSlot ranks1131 0=true :=
  by decide +kernel

private theorem names_1_1131 : ledger1131.coveredSlot ranks1131 1=true :=
  by decide +kernel

private theorem names_2_1131 : ledger1131.coveredSlot ranks1131 2=true :=
  by decide +kernel

private theorem names_3_1131 : ledger1131.coveredSlot ranks1131 3=true :=
  by decide +kernel

private theorem names_4_1131 : ledger1131.coveredSlot ranks1131 4=true :=
  by decide +kernel

private theorem names_5_1131 : ledger1131.coveredSlot ranks1131 5=true :=
  by decide +kernel

private theorem names_6_1131 : ledger1131.coveredSlot ranks1131 6=true :=
  by decide +kernel

private theorem names_7_1131 : ledger1131.coveredSlot ranks1131 7=true :=
  by decide +kernel

private theorem checkedSlots1131 : ledger1131.slotChecks ranks1131=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1131.sortedSlot ranks1131 u && ledger1131.coveredSlot ranks1131 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1131,names_0_1131⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1131,names_1_1131⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1131,names_2_1131⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1131,names_3_1131⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1131,names_4_1131⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1131,names_5_1131⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1131,names_6_1131⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1131,names_7_1131⟩)

private theorem pair0_1_1131 : ledger1131.rawTestPair ranks1131 0 1=true :=
  by decide +kernel

private theorem pair0_2_1131 : ledger1131.rawTestPair ranks1131 0 2=true :=
  by decide +kernel

private theorem pair0_3_1131 : ledger1131.rawTestPair ranks1131 0 3=true :=
  by decide +kernel

private theorem pair0_4_1131 : ledger1131.rawTestPair ranks1131 0 4=true :=
  by decide +kernel

private theorem pair0_5_1131 : ledger1131.rawTestPair ranks1131 0 5=true :=
  by decide +kernel

private theorem pair0_6_1131 : ledger1131.rawTestPair ranks1131 0 6=true :=
  by decide +kernel

private theorem pair0_7_1131 : ledger1131.rawTestPair ranks1131 0 7=true :=
  by decide +kernel

private theorem pairs0_1131 : (List.finRange 8).all (ledger1131.rawTestPair ranks1131 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1131.rawTestPair ranks1131 0)
    (by decide +kernel) pair0_1_1131 pair0_2_1131 pair0_3_1131 pair0_4_1131 pair0_5_1131 pair0_6_1131 pair0_7_1131

private theorem pairs1_1131 : (List.finRange 8).all (ledger1131.rawTestPair ranks1131 1)=true :=
  by decide +kernel

private theorem pairs2_1131 : (List.finRange 8).all (ledger1131.rawTestPair ranks1131 2)=true :=
  by decide +kernel

private theorem pairs3_1131 : (List.finRange 8).all (ledger1131.rawTestPair ranks1131 3)=true :=
  by decide +kernel

private theorem pairs4_1131 : (List.finRange 8).all (ledger1131.rawTestPair ranks1131 4)=true :=
  by decide +kernel

private theorem pairs5_1131 : (List.finRange 8).all (ledger1131.rawTestPair ranks1131 5)=true :=
  by decide +kernel

private theorem pairs6_1131 : (List.finRange 8).all (ledger1131.rawTestPair ranks1131 6)=true :=
  by decide +kernel

private theorem pairs7_1131 : (List.finRange 8).all (ledger1131.rawTestPair ranks1131 7)=true :=
  by decide +kernel

private theorem tail_0_1131 : ledger1131.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1131 : ledger1131.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1131 : ledger1131.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1131 : ledger1131.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1131 : ledger1131.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1131 : ledger1131.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1131 : ledger1131.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1131 : ledger1131.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1131 : ledger1131.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1131 : ledger1131.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1131 : ledger1131.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1131 : ledger1131.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1131 : ledger1131.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1131 : ledger1131.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1131 : ledger1131.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1131 : ledger1131.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1131 : ledger1131.searchHeader ranks1131=true :=
  ledger1131.header_of_parts ranks1131 checkedSlots1131
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1131.rawTestPair ranks1131 u)) pairs0_1131 pairs1_1131 pairs2_1131 pairs3_1131 pairs4_1131 pairs5_1131 pairs6_1131 pairs7_1131)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1131.tailWindow) tail_0_1131 tail_1_1131 tail_2_1131 tail_3_1131 tail_4_1131 tail_5_1131 tail_6_1131 tail_7_1131 tail_8_1131 tail_9_1131 tail_10_1131 tail_11_1131 tail_12_1131 tail_13_1131 tail_14_1131 tail_15_1131)

private def state1131_0000 : PriceSearch.SearchPosition := ledger1131.rootPosition

private theorem verified1131_0000 : state1131_0000.Tested ledger1131 ranks1131 :=
  by decide +kernel

theorem covered1131 : ledger1131.Certificate :=
  ledger1131.certificate_search ranks1131 checkedHeader1131 verified1131_0000

private theorem ordered_0_1093 : ledger1093.sortedSlot ranks1093 0=true :=
  by decide +kernel

private theorem ordered_1_1093 : ledger1093.sortedSlot ranks1093 1=true :=
  by decide +kernel

private theorem ordered_2_1093 : ledger1093.sortedSlot ranks1093 2=true :=
  by decide +kernel

private theorem ordered_3_1093 : ledger1093.sortedSlot ranks1093 3=true :=
  by decide +kernel

private theorem ordered_4_1093 : ledger1093.sortedSlot ranks1093 4=true :=
  by decide +kernel

private theorem ordered_5_1093 : ledger1093.sortedSlot ranks1093 5=true :=
  by decide +kernel

private theorem ordered_6_1093 : ledger1093.sortedSlot ranks1093 6=true :=
  by decide +kernel

private theorem ordered_7_1093 : ledger1093.sortedSlot ranks1093 7=true :=
  by decide +kernel

private theorem names_0_1093 : ledger1093.coveredSlot ranks1093 0=true :=
  by decide +kernel

private theorem names_1_1093 : ledger1093.coveredSlot ranks1093 1=true :=
  by decide +kernel

private theorem names_2_1093 : ledger1093.coveredSlot ranks1093 2=true :=
  by decide +kernel

private theorem names_3_1093 : ledger1093.coveredSlot ranks1093 3=true :=
  by decide +kernel

private theorem names_4_1093 : ledger1093.coveredSlot ranks1093 4=true :=
  by decide +kernel

private theorem names_5_1093 : ledger1093.coveredSlot ranks1093 5=true :=
  by decide +kernel

private theorem names_6_1093 : ledger1093.coveredSlot ranks1093 6=true :=
  by decide +kernel

private theorem names_7_1093 : ledger1093.coveredSlot ranks1093 7=true :=
  by decide +kernel

private theorem checkedSlots1093 : ledger1093.slotChecks ranks1093=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1093.sortedSlot ranks1093 u && ledger1093.coveredSlot ranks1093 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1093,names_0_1093⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1093,names_1_1093⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1093,names_2_1093⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1093,names_3_1093⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1093,names_4_1093⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1093,names_5_1093⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1093,names_6_1093⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1093,names_7_1093⟩)

private theorem pairs0_1093 : (List.finRange 8).all (ledger1093.rawTestPair ranks1093 0)=true :=
  by decide +kernel

private theorem pairs1_1093 : (List.finRange 8).all (ledger1093.rawTestPair ranks1093 1)=true :=
  by decide +kernel

private theorem pairs2_1093 : (List.finRange 8).all (ledger1093.rawTestPair ranks1093 2)=true :=
  by decide +kernel

private theorem pairs3_1093 : (List.finRange 8).all (ledger1093.rawTestPair ranks1093 3)=true :=
  by decide +kernel

private theorem pairs4_1093 : (List.finRange 8).all (ledger1093.rawTestPair ranks1093 4)=true :=
  by decide +kernel

private theorem pairs5_1093 : (List.finRange 8).all (ledger1093.rawTestPair ranks1093 5)=true :=
  by decide +kernel

private theorem pairs6_1093 : (List.finRange 8).all (ledger1093.rawTestPair ranks1093 6)=true :=
  by decide +kernel

private theorem pairs7_1093 : (List.finRange 8).all (ledger1093.rawTestPair ranks1093 7)=true :=
  by decide +kernel

private theorem tail_0_1093 : ledger1093.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1093 : ledger1093.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1093 : ledger1093.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1093 : ledger1093.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1093 : ledger1093.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1093 : ledger1093.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1093 : ledger1093.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1093 : ledger1093.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1093 : ledger1093.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1093 : ledger1093.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1093 : ledger1093.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1093 : ledger1093.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1093 : ledger1093.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1093 : ledger1093.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1093 : ledger1093.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1093 : ledger1093.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1093 : ledger1093.searchHeader ranks1093=true :=
  ledger1093.header_of_parts ranks1093 checkedSlots1093
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1093.rawTestPair ranks1093 u)) pairs0_1093 pairs1_1093 pairs2_1093 pairs3_1093 pairs4_1093 pairs5_1093 pairs6_1093 pairs7_1093)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1093.tailWindow) tail_0_1093 tail_1_1093 tail_2_1093 tail_3_1093 tail_4_1093 tail_5_1093 tail_6_1093 tail_7_1093 tail_8_1093 tail_9_1093 tail_10_1093 tail_11_1093 tail_12_1093 tail_13_1093 tail_14_1093 tail_15_1093)

private def state1093_0000 : PriceSearch.SearchPosition := ledger1093.rootPosition

private theorem verified1093_0000 : state1093_0000.Tested ledger1093 ranks1093 :=
  by decide +kernel

theorem covered1093 : ledger1093.Certificate :=
  ledger1093.certificate_search ranks1093 checkedHeader1093 verified1093_0000

private theorem ordered_0_1065 : ledger1065.sortedSlot ranks1065 0=true :=
  by decide +kernel

private theorem ordered_1_1065 : ledger1065.sortedSlot ranks1065 1=true :=
  by decide +kernel

private theorem ordered_2_1065 : ledger1065.sortedSlot ranks1065 2=true :=
  by decide +kernel

private theorem ordered_3_1065 : ledger1065.sortedSlot ranks1065 3=true :=
  by decide +kernel

private theorem ordered_4_1065 : ledger1065.sortedSlot ranks1065 4=true :=
  by decide +kernel

private theorem ordered_5_1065 : ledger1065.sortedSlot ranks1065 5=true :=
  by decide +kernel

private theorem ordered_6_1065 : ledger1065.sortedSlot ranks1065 6=true :=
  by decide +kernel

private theorem ordered_7_1065 : ledger1065.sortedSlot ranks1065 7=true :=
  by decide +kernel

private theorem names_0_1065 : ledger1065.coveredSlot ranks1065 0=true :=
  by decide +kernel

private theorem names_1_1065 : ledger1065.coveredSlot ranks1065 1=true :=
  by decide +kernel

private theorem names_2_1065 : ledger1065.coveredSlot ranks1065 2=true :=
  by decide +kernel

private theorem names_3_1065 : ledger1065.coveredSlot ranks1065 3=true :=
  by decide +kernel

private theorem names_4_1065 : ledger1065.coveredSlot ranks1065 4=true :=
  by decide +kernel

private theorem names_5_1065 : ledger1065.coveredSlot ranks1065 5=true :=
  by decide +kernel

private theorem names_6_1065 : ledger1065.coveredSlot ranks1065 6=true :=
  by decide +kernel

private theorem names_7_1065 : ledger1065.coveredSlot ranks1065 7=true :=
  by decide +kernel

private theorem checkedSlots1065 : ledger1065.slotChecks ranks1065=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1065.sortedSlot ranks1065 u && ledger1065.coveredSlot ranks1065 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1065,names_0_1065⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1065,names_1_1065⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1065,names_2_1065⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1065,names_3_1065⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1065,names_4_1065⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1065,names_5_1065⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1065,names_6_1065⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1065,names_7_1065⟩)

private theorem pairs0_1065 : (List.finRange 8).all (ledger1065.rawTestPair ranks1065 0)=true :=
  by decide +kernel

private theorem pairs1_1065 : (List.finRange 8).all (ledger1065.rawTestPair ranks1065 1)=true :=
  by decide +kernel

private theorem pairs2_1065 : (List.finRange 8).all (ledger1065.rawTestPair ranks1065 2)=true :=
  by decide +kernel

private theorem pairs3_1065 : (List.finRange 8).all (ledger1065.rawTestPair ranks1065 3)=true :=
  by decide +kernel

private theorem pair4_6_1065 : ledger1065.rawTestPair ranks1065 4 6=true :=
  by decide +kernel

private theorem pair4_7_1065 : ledger1065.rawTestPair ranks1065 4 7=true :=
  by decide +kernel

private theorem pairs4_1065 : (List.finRange 8).all (ledger1065.rawTestPair ranks1065 4)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1065.rawTestPair ranks1065 4)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair4_6_1065 pair4_7_1065

private theorem pairs5_1065 : (List.finRange 8).all (ledger1065.rawTestPair ranks1065 5)=true :=
  by decide +kernel

private theorem pairs6_1065 : (List.finRange 8).all (ledger1065.rawTestPair ranks1065 6)=true :=
  by decide +kernel

private theorem pairs7_1065 : (List.finRange 8).all (ledger1065.rawTestPair ranks1065 7)=true :=
  by decide +kernel

private theorem tail_0_1065 : ledger1065.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1065 : ledger1065.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1065 : ledger1065.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1065 : ledger1065.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1065 : ledger1065.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1065 : ledger1065.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1065 : ledger1065.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1065 : ledger1065.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1065 : ledger1065.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1065 : ledger1065.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1065 : ledger1065.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1065 : ledger1065.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1065 : ledger1065.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1065 : ledger1065.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1065 : ledger1065.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1065 : ledger1065.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1065 : ledger1065.searchHeader ranks1065=true :=
  ledger1065.header_of_parts ranks1065 checkedSlots1065
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1065.rawTestPair ranks1065 u)) pairs0_1065 pairs1_1065 pairs2_1065 pairs3_1065 pairs4_1065 pairs5_1065 pairs6_1065 pairs7_1065)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1065.tailWindow) tail_0_1065 tail_1_1065 tail_2_1065 tail_3_1065 tail_4_1065 tail_5_1065 tail_6_1065 tail_7_1065 tail_8_1065 tail_9_1065 tail_10_1065 tail_11_1065 tail_12_1065 tail_13_1065 tail_14_1065 tail_15_1065)

private def state1065_0000 : PriceSearch.SearchPosition := ⟨6,9,[(7,0,1),(1,0,4)],[0,2,3,4,5,6],484098048⟩

private theorem verified1065_0000 : state1065_0000.Tested ledger1065 ranks1065 :=
  by decide +kernel

private def state1065_0001 : PriceSearch.SearchPosition := ledger1065.rootPosition

private def saved1065_0001 : PriceSearch.Saved ledger1065 ranks1065 :=
  PriceSearch.Saved.insert state1065_0000 verified1065_0000 (
    PriceSearch.Saved.empty ledger1065 ranks1065)

private theorem verified1065_0001 : state1065_0001.Tested ledger1065 ranks1065 :=
  saved1065_0001.completes state1065_0001 (by decide +kernel)

theorem covered1065 : ledger1065.Certificate :=
  ledger1065.certificate_search ranks1065 checkedHeader1065 verified1065_0001

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1060 : ledger1060.sortedSlot ranks1060 0=true :=
  by decide +kernel

private theorem ordered_1_1060 : ledger1060.sortedSlot ranks1060 1=true :=
  by decide +kernel

private theorem ordered_2_1060 : ledger1060.sortedSlot ranks1060 2=true :=
  by decide +kernel

private theorem ordered_3_1060 : ledger1060.sortedSlot ranks1060 3=true :=
  by decide +kernel

private theorem ordered_4_1060 : ledger1060.sortedSlot ranks1060 4=true :=
  by decide +kernel

private theorem ordered_5_1060 : ledger1060.sortedSlot ranks1060 5=true :=
  by decide +kernel

private theorem ordered_6_1060 : ledger1060.sortedSlot ranks1060 6=true :=
  by decide +kernel

private theorem ordered_7_1060 : ledger1060.sortedSlot ranks1060 7=true :=
  by decide +kernel

private theorem names_0_1060 : ledger1060.coveredSlot ranks1060 0=true :=
  by decide +kernel

private theorem names_1_1060 : ledger1060.coveredSlot ranks1060 1=true :=
  by decide +kernel

private theorem names_2_1060 : ledger1060.coveredSlot ranks1060 2=true :=
  by decide +kernel

private theorem names_3_1060 : ledger1060.coveredSlot ranks1060 3=true :=
  by decide +kernel

private theorem names_4_1060 : ledger1060.coveredSlot ranks1060 4=true :=
  by decide +kernel

private theorem names_5_1060 : ledger1060.coveredSlot ranks1060 5=true :=
  by decide +kernel

private theorem names_6_1060 : ledger1060.coveredSlot ranks1060 6=true :=
  by decide +kernel

private theorem names_7_1060 : ledger1060.coveredSlot ranks1060 7=true :=
  by decide +kernel

private theorem checkedSlots1060 : ledger1060.slotChecks ranks1060=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1060.sortedSlot ranks1060 u && ledger1060.coveredSlot ranks1060 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1060,names_0_1060⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1060,names_1_1060⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1060,names_2_1060⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1060,names_3_1060⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1060,names_4_1060⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1060,names_5_1060⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1060,names_6_1060⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1060,names_7_1060⟩)

private theorem pair0_1_1060 : ledger1060.rawTestPair ranks1060 0 1=true :=
  by decide +kernel

private theorem pair0_2_1060 : ledger1060.rawTestPair ranks1060 0 2=true :=
  by decide +kernel

private theorem pair0_3_1060 : ledger1060.rawTestPair ranks1060 0 3=true :=
  by decide +kernel

private theorem pair0_4_1060 : ledger1060.rawTestPair ranks1060 0 4=true :=
  by decide +kernel

private theorem pair0_5_1060 : ledger1060.rawTestPair ranks1060 0 5=true :=
  by decide +kernel

private theorem pair0_6_1060 : ledger1060.rawTestPair ranks1060 0 6=true :=
  by decide +kernel

private theorem pair0_7_1060 : ledger1060.rawTestPair ranks1060 0 7=true :=
  by decide +kernel

private theorem pairs0_1060 : (List.finRange 8).all (ledger1060.rawTestPair ranks1060 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1060.rawTestPair ranks1060 0)
    (by decide +kernel) pair0_1_1060 pair0_2_1060 pair0_3_1060 pair0_4_1060 pair0_5_1060 pair0_6_1060 pair0_7_1060

private theorem pairs1_1060 : (List.finRange 8).all (ledger1060.rawTestPair ranks1060 1)=true :=
  by decide +kernel

private theorem pairs2_1060 : (List.finRange 8).all (ledger1060.rawTestPair ranks1060 2)=true :=
  by decide +kernel

private theorem pairs3_1060 : (List.finRange 8).all (ledger1060.rawTestPair ranks1060 3)=true :=
  by decide +kernel

private theorem pairs4_1060 : (List.finRange 8).all (ledger1060.rawTestPair ranks1060 4)=true :=
  by decide +kernel

private theorem pairs5_1060 : (List.finRange 8).all (ledger1060.rawTestPair ranks1060 5)=true :=
  by decide +kernel

private theorem pairs6_1060 : (List.finRange 8).all (ledger1060.rawTestPair ranks1060 6)=true :=
  by decide +kernel

private theorem pairs7_1060 : (List.finRange 8).all (ledger1060.rawTestPair ranks1060 7)=true :=
  by decide +kernel

private theorem tail_0_1060 : ledger1060.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1060 : ledger1060.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1060 : ledger1060.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1060 : ledger1060.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1060 : ledger1060.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1060 : ledger1060.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1060 : ledger1060.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1060 : ledger1060.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1060 : ledger1060.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1060 : ledger1060.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1060 : ledger1060.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1060 : ledger1060.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1060 : ledger1060.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1060 : ledger1060.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1060 : ledger1060.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1060 : ledger1060.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1060 : ledger1060.searchHeader ranks1060=true :=
  ledger1060.header_of_parts ranks1060 checkedSlots1060
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1060.rawTestPair ranks1060 u)) pairs0_1060 pairs1_1060 pairs2_1060 pairs3_1060 pairs4_1060 pairs5_1060 pairs6_1060 pairs7_1060)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1060.tailWindow) tail_0_1060 tail_1_1060 tail_2_1060 tail_3_1060 tail_4_1060 tail_5_1060 tail_6_1060 tail_7_1060 tail_8_1060 tail_9_1060 tail_10_1060 tail_11_1060 tail_12_1060 tail_13_1060 tail_14_1060 tail_15_1060)

private def state1060_0000 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,3)],[0,2,5,6,7],705429504⟩

private theorem verified1060_0000 : state1060_0000.Tested ledger1060 ranks1060 :=
  by decide +kernel

private def state1060_0001 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],481640448⟩

private def saved1060_0001 : PriceSearch.Saved ledger1060 ranks1060 :=
  PriceSearch.Saved.insert state1060_0000 verified1060_0000 (
    PriceSearch.Saved.empty ledger1060 ranks1060)

private theorem verified1060_0001 : state1060_0001.Tested ledger1060 ranks1060 :=
  saved1060_0001.completes state1060_0001 (by decide +kernel)

private def state1060_0002 : PriceSearch.SearchPosition := ledger1060.rootPosition

private def saved1060_0002 : PriceSearch.Saved ledger1060 ranks1060 :=
  PriceSearch.Saved.insert state1060_0001 verified1060_0001 (
    PriceSearch.Saved.empty ledger1060 ranks1060)

private theorem verified1060_0002 : state1060_0002.Tested ledger1060 ranks1060 :=
  saved1060_0002.completes state1060_0002 (by decide +kernel)

theorem covered1060 : ledger1060.Certificate :=
  ledger1060.certificate_search ranks1060 checkedHeader1060 verified1060_0002

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1124 : ledger1124.sortedSlot ranks1124 0=true :=
  by decide +kernel

private theorem ordered_1_1124 : ledger1124.sortedSlot ranks1124 1=true :=
  by decide +kernel

private theorem ordered_2_1124 : ledger1124.sortedSlot ranks1124 2=true :=
  by decide +kernel

private theorem ordered_3_1124 : ledger1124.sortedSlot ranks1124 3=true :=
  by decide +kernel

private theorem ordered_4_1124 : ledger1124.sortedSlot ranks1124 4=true :=
  by decide +kernel

private theorem ordered_5_1124 : ledger1124.sortedSlot ranks1124 5=true :=
  by decide +kernel

private theorem ordered_6_1124 : ledger1124.sortedSlot ranks1124 6=true :=
  by decide +kernel

private theorem ordered_7_1124 : ledger1124.sortedSlot ranks1124 7=true :=
  by decide +kernel

private theorem names_0_1124 : ledger1124.coveredSlot ranks1124 0=true :=
  by decide +kernel

private theorem names_1_1124 : ledger1124.coveredSlot ranks1124 1=true :=
  by decide +kernel

private theorem names_2_1124 : ledger1124.coveredSlot ranks1124 2=true :=
  by decide +kernel

private theorem names_3_1124 : ledger1124.coveredSlot ranks1124 3=true :=
  by decide +kernel

private theorem names_4_1124 : ledger1124.coveredSlot ranks1124 4=true :=
  by decide +kernel

private theorem names_5_1124 : ledger1124.coveredSlot ranks1124 5=true :=
  by decide +kernel

private theorem names_6_1124 : ledger1124.coveredSlot ranks1124 6=true :=
  by decide +kernel

private theorem names_7_1124 : ledger1124.coveredSlot ranks1124 7=true :=
  by decide +kernel

private theorem checkedSlots1124 : ledger1124.slotChecks ranks1124=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1124.sortedSlot ranks1124 u && ledger1124.coveredSlot ranks1124 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1124,names_0_1124⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1124,names_1_1124⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1124,names_2_1124⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1124,names_3_1124⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1124,names_4_1124⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1124,names_5_1124⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1124,names_6_1124⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1124,names_7_1124⟩)

private theorem pair0_2_1124 : ledger1124.rawTestPair ranks1124 0 2=true :=
  by decide +kernel

private theorem pair0_3_1124 : ledger1124.rawTestPair ranks1124 0 3=true :=
  by decide +kernel

private theorem pair0_4_1124 : ledger1124.rawTestPair ranks1124 0 4=true :=
  by decide +kernel

private theorem pair0_6_1124 : ledger1124.rawTestPair ranks1124 0 6=true :=
  by decide +kernel

private theorem pairs0_1124 : (List.finRange 8).all (ledger1124.rawTestPair ranks1124 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1124.rawTestPair ranks1124 0)
    (by decide +kernel) (by decide +kernel) pair0_2_1124 pair0_3_1124 pair0_4_1124 (by decide +kernel) pair0_6_1124 (by decide +kernel)

private theorem pairs1_1124 : (List.finRange 8).all (ledger1124.rawTestPair ranks1124 1)=true :=
  by decide +kernel

private theorem pairs2_1124 : (List.finRange 8).all (ledger1124.rawTestPair ranks1124 2)=true :=
  by decide +kernel

private theorem pairs3_1124 : (List.finRange 8).all (ledger1124.rawTestPair ranks1124 3)=true :=
  by decide +kernel

private theorem pairs4_1124 : (List.finRange 8).all (ledger1124.rawTestPair ranks1124 4)=true :=
  by decide +kernel

private theorem pairs5_1124 : (List.finRange 8).all (ledger1124.rawTestPair ranks1124 5)=true :=
  by decide +kernel

private theorem pairs6_1124 : (List.finRange 8).all (ledger1124.rawTestPair ranks1124 6)=true :=
  by decide +kernel

private theorem pairs7_1124 : (List.finRange 8).all (ledger1124.rawTestPair ranks1124 7)=true :=
  by decide +kernel

private theorem tail_0_1124 : ledger1124.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1124 : ledger1124.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1124 : ledger1124.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1124 : ledger1124.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1124 : ledger1124.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1124 : ledger1124.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1124 : ledger1124.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1124 : ledger1124.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1124 : ledger1124.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1124 : ledger1124.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1124 : ledger1124.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1124 : ledger1124.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1124 : ledger1124.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1124 : ledger1124.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1124 : ledger1124.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1124 : ledger1124.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1124 : ledger1124.searchHeader ranks1124=true :=
  ledger1124.header_of_parts ranks1124 checkedSlots1124
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1124.rawTestPair ranks1124 u)) pairs0_1124 pairs1_1124 pairs2_1124 pairs3_1124 pairs4_1124 pairs5_1124 pairs6_1124 pairs7_1124)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1124.tailWindow) tail_0_1124 tail_1_1124 tail_2_1124 tail_3_1124 tail_4_1124 tail_5_1124 tail_6_1124 tail_7_1124 tail_8_1124 tail_9_1124 tail_10_1124 tail_11_1124 tail_12_1124 tail_13_1124 tail_14_1124 tail_15_1124)

private def state1124_0000 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(6,1,4),(7,0,3)],[0,2],1398177792⟩

private theorem verified1124_0000 : state1124_0000.Tested ledger1124 ranks1124 :=
  by decide +kernel

private def state1124_0001 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(6,1,4)],[0,2,7],1176133632⟩

private def saved1124_0001 : PriceSearch.Saved ledger1124 ranks1124 :=
  PriceSearch.Saved.insert state1124_0000 verified1124_0000 (
    PriceSearch.Saved.empty ledger1124 ranks1124)

private theorem verified1124_0001 : state1124_0001.Tested ledger1124 ranks1124 :=
  saved1124_0001.completes state1124_0001 (by decide +kernel)

private def state1124_0002 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4)],[0,2,6,7],941309952⟩

private def saved1124_0002 : PriceSearch.Saved ledger1124 ranks1124 :=
  PriceSearch.Saved.insert state1124_0001 verified1124_0001 (
    PriceSearch.Saved.empty ledger1124 ranks1124)

private theorem verified1124_0002 : state1124_0002.Tested ledger1124 ranks1124 :=
  saved1124_0002.completes state1124_0002 (by decide +kernel)

private def state1124_0003 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(4,1,3),(5,0,9)],[0,2,6,7],898301952⟩

private theorem verified1124_0003 : state1124_0003.Tested ledger1124 ranks1124 :=
  by decide +kernel

private def state1124_0004 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,3)],[0,2,6,7],898670592⟩

private theorem verified1124_0004 : state1124_0004.Tested ledger1124 ranks1124 :=
  by decide +kernel

private def state1124_0005 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,7)],[0,2,6,7],896458752⟩

private theorem verified1124_0005 : state1124_0005.Tested ledger1124 ranks1124 :=
  by decide +kernel

private def state1124_0006 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,3)],[0,2,5,6,7],736100352⟩

private def saved1124_0006 : PriceSearch.Saved ledger1124 ranks1124 :=
  PriceSearch.Saved.insert state1124_0002 verified1124_0002 (
    PriceSearch.Saved.insert state1124_0003 verified1124_0003 (
    PriceSearch.Saved.insert state1124_0004 verified1124_0004 (
    PriceSearch.Saved.insert state1124_0005 verified1124_0005 (
    PriceSearch.Saved.empty ledger1124 ranks1124))))

private theorem verified1124_0006 : state1124_0006.Tested ledger1124 ranks1124 :=
  saved1124_0006.completes state1124_0006 (by decide +kernel)

private def state1124_0007 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,9)],[0,2,5,6,7],680865792⟩

private theorem verified1124_0007 : state1124_0007.Tested ledger1124 ranks1124 :=
  by decide +kernel

private def state1124_0008 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,4)],[0,2,5,6,7],678961152⟩

private theorem verified1124_0008 : state1124_0008.Tested ledger1124 ranks1124 :=
  by decide +kernel

private def state1124_0009 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,6)],[0,2,5,6,7],677855232⟩

private theorem verified1124_0009 : state1124_0009.Tested ledger1124 ranks1124 :=
  by decide +kernel

private def state1124_0010 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,8)],[0,2,5,6,7],674291712⟩

private theorem verified1124_0010 : state1124_0010.Tested ledger1124 ranks1124 :=
  by decide +kernel

private def state1124_0011 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,5)],[0,2,5,6,7],672448512⟩

private theorem verified1124_0011 : state1124_0011.Tested ledger1124 ranks1124 :=
  by decide +kernel

private def state1124_0012 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,2)],[0,2,5,6,7],673456128⟩

private theorem verified1124_0012 : state1124_0012.Tested ledger1124 ranks1124 :=
  by decide +kernel

private def state1124_0013 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(4,1,3)],[0,2,5,6,7],695844864⟩

private theorem verified1124_0013 : state1124_0013.Tested ledger1124 ranks1124 :=
  by decide +kernel

private def state1124_0014 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],501645312⟩

private def saved1124_0014 : PriceSearch.Saved ledger1124 ranks1124 :=
  PriceSearch.Saved.insert state1124_0006 verified1124_0006 (
    PriceSearch.Saved.insert state1124_0007 verified1124_0007 (
    PriceSearch.Saved.insert state1124_0008 verified1124_0008 (
    PriceSearch.Saved.insert state1124_0009 verified1124_0009 (
    PriceSearch.Saved.insert state1124_0010 verified1124_0010 (
    PriceSearch.Saved.insert state1124_0011 verified1124_0011 (
    PriceSearch.Saved.insert state1124_0012 verified1124_0012 (
    PriceSearch.Saved.empty ledger1124 ranks1124)))))))

private theorem verified1124_0014 : state1124_0014.Tested ledger1124 ranks1124 :=
  saved1124_0014.completes state1124_0014 (by decide +kernel)

private def state1124_0015 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],464093184⟩

private def saved1124_0015 : PriceSearch.Saved ledger1124 ranks1124 :=
  PriceSearch.Saved.insert state1124_0013 verified1124_0013 (
    PriceSearch.Saved.empty ledger1124 ranks1124)

private theorem verified1124_0015 : state1124_0015.Tested ledger1124 ranks1124 :=
  saved1124_0015.completes state1124_0015 (by decide +kernel)

private def state1124_0016 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],454213632⟩

private theorem verified1124_0016 : state1124_0016.Tested ledger1124 ranks1124 :=
  by decide +kernel

private def state1124_0017 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],452984832⟩

private theorem verified1124_0017 : state1124_0017.Tested ledger1124 ranks1124 :=
  by decide +kernel

private def state1124_0018 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],454459392⟩

private theorem verified1124_0018 : state1124_0018.Tested ledger1124 ranks1124 :=
  by decide +kernel

private def state1124_0019 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],446840832⟩

private theorem verified1124_0019 : state1124_0019.Tested ledger1124 ranks1124 :=
  by decide +kernel

private def state1124_0020 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],446840832⟩

private theorem verified1124_0020 : state1124_0020.Tested ledger1124 ranks1124 :=
  by decide +kernel

private def state1124_0021 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],438239232⟩

private theorem verified1124_0021 : state1124_0021.Tested ledger1124 ranks1124 :=
  by decide +kernel

private def state1124_0022 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],452984832⟩

private theorem verified1124_0022 : state1124_0022.Tested ledger1124 ranks1124 :=
  by decide +kernel

private def state1124_0023 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,2)],[0,2,4,5,6,7],385892352⟩

private theorem verified1124_0023 : state1124_0023.Tested ledger1124 ranks1124 :=
  by decide +kernel

private def state1124_0024 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],264978432⟩

private def saved1124_0024 : PriceSearch.Saved ledger1124 ranks1124 :=
  PriceSearch.Saved.insert state1124_0014 verified1124_0014 (
    PriceSearch.Saved.insert state1124_0015 verified1124_0015 (
    PriceSearch.Saved.insert state1124_0016 verified1124_0016 (
    PriceSearch.Saved.insert state1124_0017 verified1124_0017 (
    PriceSearch.Saved.insert state1124_0018 verified1124_0018 (
    PriceSearch.Saved.insert state1124_0019 verified1124_0019 (
    PriceSearch.Saved.insert state1124_0020 verified1124_0020 (
    PriceSearch.Saved.insert state1124_0021 verified1124_0021 (
    PriceSearch.Saved.insert state1124_0022 verified1124_0022 (
    PriceSearch.Saved.insert state1124_0023 verified1124_0023 (
    PriceSearch.Saved.empty ledger1124 ranks1124))))))))))

private theorem verified1124_0024 : state1124_0024.Tested ledger1124 ranks1124 :=
  saved1124_0024.completes state1124_0024 (by decide +kernel)

private def state1124_0025 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,4)],[0,1,2,4,5,6,7],190513152⟩

private theorem verified1124_0025 : state1124_0025.Tested ledger1124 ranks1124 :=
  by decide +kernel

private def state1124_0026 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,2)],[0,1,2,4,5,6,7],204275712⟩

private theorem verified1124_0026 : state1124_0026.Tested ledger1124 ranks1124 :=
  by decide +kernel

private def state1124_0027 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],188301312⟩

private theorem verified1124_0027 : state1124_0027.Tested ledger1124 ranks1124 :=
  by decide +kernel

private def state1124_0028 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,8)],[0,1,2,4,5,6,7],194691072⟩

private theorem verified1124_0028 : state1124_0028.Tested ledger1124 ranks1124 :=
  by decide +kernel

private def state1124_0029 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,3)],[0,1,2,4,5,6,7],190513152⟩

private theorem verified1124_0029 : state1124_0029.Tested ledger1124 ranks1124 :=
  by decide +kernel

private def state1124_0030 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,7)],[0,1,2,4,5,6,7],180928512⟩

private theorem verified1124_0030 : state1124_0030.Tested ledger1124 ranks1124 :=
  by decide +kernel

private def state1124_0031 : PriceSearch.SearchPosition := ledger1124.rootPosition

private def saved1124_0031 : PriceSearch.Saved ledger1124 ranks1124 :=
  PriceSearch.Saved.insert state1124_0024 verified1124_0024 (
    PriceSearch.Saved.insert state1124_0025 verified1124_0025 (
    PriceSearch.Saved.insert state1124_0026 verified1124_0026 (
    PriceSearch.Saved.insert state1124_0027 verified1124_0027 (
    PriceSearch.Saved.insert state1124_0028 verified1124_0028 (
    PriceSearch.Saved.insert state1124_0029 verified1124_0029 (
    PriceSearch.Saved.insert state1124_0030 verified1124_0030 (
    PriceSearch.Saved.empty ledger1124 ranks1124)))))))

private theorem verified1124_0031 : state1124_0031.Tested ledger1124 ranks1124 :=
  saved1124_0031.completes state1124_0031 (by decide +kernel)

theorem covered1124 : ledger1124.Certificate :=
  ledger1124.certificate_search ranks1124 checkedHeader1124 verified1124_0031

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1049 : ledger1049.sortedSlot ranks1049 0=true :=
  by decide +kernel

private theorem ordered_1_1049 : ledger1049.sortedSlot ranks1049 1=true :=
  by decide +kernel

private theorem ordered_2_1049 : ledger1049.sortedSlot ranks1049 2=true :=
  by decide +kernel

private theorem ordered_3_1049 : ledger1049.sortedSlot ranks1049 3=true :=
  by decide +kernel

private theorem ordered_4_1049 : ledger1049.sortedSlot ranks1049 4=true :=
  by decide +kernel

private theorem ordered_5_1049 : ledger1049.sortedSlot ranks1049 5=true :=
  by decide +kernel

private theorem ordered_6_1049 : ledger1049.sortedSlot ranks1049 6=true :=
  by decide +kernel

private theorem ordered_7_1049 : ledger1049.sortedSlot ranks1049 7=true :=
  by decide +kernel

private theorem names_0_1049 : ledger1049.coveredSlot ranks1049 0=true :=
  by decide +kernel

private theorem names_1_1049 : ledger1049.coveredSlot ranks1049 1=true :=
  by decide +kernel

private theorem names_2_1049 : ledger1049.coveredSlot ranks1049 2=true :=
  by decide +kernel

private theorem names_3_1049 : ledger1049.coveredSlot ranks1049 3=true :=
  by decide +kernel

private theorem names_4_1049 : ledger1049.coveredSlot ranks1049 4=true :=
  by decide +kernel

private theorem names_5_1049 : ledger1049.coveredSlot ranks1049 5=true :=
  by decide +kernel

private theorem names_6_1049 : ledger1049.coveredSlot ranks1049 6=true :=
  by decide +kernel

private theorem names_7_1049 : ledger1049.coveredSlot ranks1049 7=true :=
  by decide +kernel

private theorem checkedSlots1049 : ledger1049.slotChecks ranks1049=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1049.sortedSlot ranks1049 u && ledger1049.coveredSlot ranks1049 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1049,names_0_1049⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1049,names_1_1049⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1049,names_2_1049⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1049,names_3_1049⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1049,names_4_1049⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1049,names_5_1049⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1049,names_6_1049⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1049,names_7_1049⟩)

theorem covered1049 : ledger1049.Certificate :=
  ledger1049.certificate_fixed ranks1049 checkedSlots1049 (by decide +kernel)

private theorem ordered_0_1044 : ledger1044.sortedSlot ranks1044 0=true :=
  by decide +kernel

private theorem ordered_1_1044 : ledger1044.sortedSlot ranks1044 1=true :=
  by decide +kernel

private theorem ordered_2_1044 : ledger1044.sortedSlot ranks1044 2=true :=
  by decide +kernel

private theorem ordered_3_1044 : ledger1044.sortedSlot ranks1044 3=true :=
  by decide +kernel

private theorem ordered_4_1044 : ledger1044.sortedSlot ranks1044 4=true :=
  by decide +kernel

private theorem ordered_5_1044 : ledger1044.sortedSlot ranks1044 5=true :=
  by decide +kernel

private theorem ordered_6_1044 : ledger1044.sortedSlot ranks1044 6=true :=
  by decide +kernel

private theorem ordered_7_1044 : ledger1044.sortedSlot ranks1044 7=true :=
  by decide +kernel

private theorem names_0_1044 : ledger1044.coveredSlot ranks1044 0=true :=
  by decide +kernel

private theorem names_1_1044 : ledger1044.coveredSlot ranks1044 1=true :=
  by decide +kernel

private theorem names_2_1044 : ledger1044.coveredSlot ranks1044 2=true :=
  by decide +kernel

private theorem names_3_1044 : ledger1044.coveredSlot ranks1044 3=true :=
  by decide +kernel

private theorem names_4_1044 : ledger1044.coveredSlot ranks1044 4=true :=
  by decide +kernel

private theorem names_5_1044 : ledger1044.coveredSlot ranks1044 5=true :=
  by decide +kernel

private theorem names_6_1044 : ledger1044.coveredSlot ranks1044 6=true :=
  by decide +kernel

private theorem names_7_1044 : ledger1044.coveredSlot ranks1044 7=true :=
  by decide +kernel

private theorem checkedSlots1044 : ledger1044.slotChecks ranks1044=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1044.sortedSlot ranks1044 u && ledger1044.coveredSlot ranks1044 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1044,names_0_1044⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1044,names_1_1044⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1044,names_2_1044⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1044,names_3_1044⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1044,names_4_1044⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1044,names_5_1044⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1044,names_6_1044⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1044,names_7_1044⟩)

theorem covered1044 : ledger1044.Certificate :=
  ledger1044.certificate_fixed ranks1044 checkedSlots1044 (by decide +kernel)

private theorem ordered_0_1042 : ledger1042.sortedSlot ranks1042 0=true :=
  by decide +kernel

private theorem ordered_1_1042 : ledger1042.sortedSlot ranks1042 1=true :=
  by decide +kernel

private theorem ordered_2_1042 : ledger1042.sortedSlot ranks1042 2=true :=
  by decide +kernel

private theorem ordered_3_1042 : ledger1042.sortedSlot ranks1042 3=true :=
  by decide +kernel

private theorem ordered_4_1042 : ledger1042.sortedSlot ranks1042 4=true :=
  by decide +kernel

private theorem ordered_5_1042 : ledger1042.sortedSlot ranks1042 5=true :=
  by decide +kernel

private theorem ordered_6_1042 : ledger1042.sortedSlot ranks1042 6=true :=
  by decide +kernel

private theorem ordered_7_1042 : ledger1042.sortedSlot ranks1042 7=true :=
  by decide +kernel

private theorem names_0_1042 : ledger1042.coveredSlot ranks1042 0=true :=
  by decide +kernel

private theorem names_1_1042 : ledger1042.coveredSlot ranks1042 1=true :=
  by decide +kernel

private theorem names_2_1042 : ledger1042.coveredSlot ranks1042 2=true :=
  by decide +kernel

private theorem names_3_1042 : ledger1042.coveredSlot ranks1042 3=true :=
  by decide +kernel

private theorem names_4_1042 : ledger1042.coveredSlot ranks1042 4=true :=
  by decide +kernel

private theorem names_5_1042 : ledger1042.coveredSlot ranks1042 5=true :=
  by decide +kernel

private theorem names_6_1042 : ledger1042.coveredSlot ranks1042 6=true :=
  by decide +kernel

private theorem names_7_1042 : ledger1042.coveredSlot ranks1042 7=true :=
  by decide +kernel

private theorem checkedSlots1042 : ledger1042.slotChecks ranks1042=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1042.sortedSlot ranks1042 u && ledger1042.coveredSlot ranks1042 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1042,names_0_1042⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1042,names_1_1042⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1042,names_2_1042⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1042,names_3_1042⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1042,names_4_1042⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1042,names_5_1042⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1042,names_6_1042⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1042,names_7_1042⟩)

theorem covered1042 : ledger1042.Certificate :=
  ledger1042.certificate_fixed ranks1042 checkedSlots1042 (by decide +kernel)

private theorem ordered_0_1043 : ledger1043.sortedSlot ranks1043 0=true :=
  by decide +kernel

private theorem ordered_1_1043 : ledger1043.sortedSlot ranks1043 1=true :=
  by decide +kernel

private theorem ordered_2_1043 : ledger1043.sortedSlot ranks1043 2=true :=
  by decide +kernel

private theorem ordered_3_1043 : ledger1043.sortedSlot ranks1043 3=true :=
  by decide +kernel

private theorem ordered_4_1043 : ledger1043.sortedSlot ranks1043 4=true :=
  by decide +kernel

private theorem ordered_5_1043 : ledger1043.sortedSlot ranks1043 5=true :=
  by decide +kernel

private theorem ordered_6_1043 : ledger1043.sortedSlot ranks1043 6=true :=
  by decide +kernel

private theorem ordered_7_1043 : ledger1043.sortedSlot ranks1043 7=true :=
  by decide +kernel

private theorem names_0_1043 : ledger1043.coveredSlot ranks1043 0=true :=
  by decide +kernel

private theorem names_1_1043 : ledger1043.coveredSlot ranks1043 1=true :=
  by decide +kernel

private theorem names_2_1043 : ledger1043.coveredSlot ranks1043 2=true :=
  by decide +kernel

private theorem names_3_1043 : ledger1043.coveredSlot ranks1043 3=true :=
  by decide +kernel

private theorem names_4_1043 : ledger1043.coveredSlot ranks1043 4=true :=
  by decide +kernel

private theorem names_5_1043 : ledger1043.coveredSlot ranks1043 5=true :=
  by decide +kernel

private theorem names_6_1043 : ledger1043.coveredSlot ranks1043 6=true :=
  by decide +kernel

private theorem names_7_1043 : ledger1043.coveredSlot ranks1043 7=true :=
  by decide +kernel

private theorem checkedSlots1043 : ledger1043.slotChecks ranks1043=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1043.sortedSlot ranks1043 u && ledger1043.coveredSlot ranks1043 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1043,names_0_1043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1043,names_1_1043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1043,names_2_1043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1043,names_3_1043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1043,names_4_1043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1043,names_5_1043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1043,names_6_1043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1043,names_7_1043⟩)

theorem covered1043 : ledger1043.Certificate :=
  ledger1043.certificate_fixed ranks1043 checkedSlots1043 (by decide +kernel)

private theorem ordered_0_1046 : ledger1046.sortedSlot ranks1046 0=true :=
  by decide +kernel

private theorem ordered_1_1046 : ledger1046.sortedSlot ranks1046 1=true :=
  by decide +kernel

private theorem ordered_2_1046 : ledger1046.sortedSlot ranks1046 2=true :=
  by decide +kernel

private theorem ordered_3_1046 : ledger1046.sortedSlot ranks1046 3=true :=
  by decide +kernel

private theorem ordered_4_1046 : ledger1046.sortedSlot ranks1046 4=true :=
  by decide +kernel

private theorem ordered_5_1046 : ledger1046.sortedSlot ranks1046 5=true :=
  by decide +kernel

private theorem ordered_6_1046 : ledger1046.sortedSlot ranks1046 6=true :=
  by decide +kernel

private theorem ordered_7_1046 : ledger1046.sortedSlot ranks1046 7=true :=
  by decide +kernel

private theorem names_0_1046 : ledger1046.coveredSlot ranks1046 0=true :=
  by decide +kernel

private theorem names_1_1046 : ledger1046.coveredSlot ranks1046 1=true :=
  by decide +kernel

private theorem names_2_1046 : ledger1046.coveredSlot ranks1046 2=true :=
  by decide +kernel

private theorem names_3_1046 : ledger1046.coveredSlot ranks1046 3=true :=
  by decide +kernel

private theorem names_4_1046 : ledger1046.coveredSlot ranks1046 4=true :=
  by decide +kernel

private theorem names_5_1046 : ledger1046.coveredSlot ranks1046 5=true :=
  by decide +kernel

private theorem names_6_1046 : ledger1046.coveredSlot ranks1046 6=true :=
  by decide +kernel

private theorem names_7_1046 : ledger1046.coveredSlot ranks1046 7=true :=
  by decide +kernel

private theorem checkedSlots1046 : ledger1046.slotChecks ranks1046=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1046.sortedSlot ranks1046 u && ledger1046.coveredSlot ranks1046 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1046,names_0_1046⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1046,names_1_1046⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1046,names_2_1046⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1046,names_3_1046⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1046,names_4_1046⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1046,names_5_1046⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1046,names_6_1046⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1046,names_7_1046⟩)

theorem covered1046 : ledger1046.Certificate :=
  ledger1046.certificate_fixed ranks1046 checkedSlots1046 (by decide +kernel)

end Levine.BookPair.PriceChecks
