import Levine.BookPairPriceData.Part018
import Levine.BookPairPriceData.Part019
import Levine.BookPairPriceData.Part031
import Levine.BookPairPriceRankData.Part018
import Levine.BookPairPriceRankData.Part019
import Levine.BookPairPriceRankData.Part031
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0083 : ledger0083.sortedSlot ranks0083 0=true :=
  by decide +kernel

private theorem ordered_1_0083 : ledger0083.sortedSlot ranks0083 1=true :=
  by decide +kernel

private theorem ordered_2_0083 : ledger0083.sortedSlot ranks0083 2=true :=
  by decide +kernel

private theorem ordered_3_0083 : ledger0083.sortedSlot ranks0083 3=true :=
  by decide +kernel

private theorem ordered_4_0083 : ledger0083.sortedSlot ranks0083 4=true :=
  by decide +kernel

private theorem ordered_5_0083 : ledger0083.sortedSlot ranks0083 5=true :=
  by decide +kernel

private theorem ordered_6_0083 : ledger0083.sortedSlot ranks0083 6=true :=
  by decide +kernel

private theorem ordered_7_0083 : ledger0083.sortedSlot ranks0083 7=true :=
  by decide +kernel

private theorem names_0_0083 : ledger0083.coveredSlot ranks0083 0=true :=
  by decide +kernel

private theorem names_1_0083 : ledger0083.coveredSlot ranks0083 1=true :=
  by decide +kernel

private theorem names_2_0083 : ledger0083.coveredSlot ranks0083 2=true :=
  by decide +kernel

private theorem names_3_0083 : ledger0083.coveredSlot ranks0083 3=true :=
  by decide +kernel

private theorem names_4_0083 : ledger0083.coveredSlot ranks0083 4=true :=
  by decide +kernel

private theorem names_5_0083 : ledger0083.coveredSlot ranks0083 5=true :=
  by decide +kernel

private theorem names_6_0083 : ledger0083.coveredSlot ranks0083 6=true :=
  by decide +kernel

private theorem names_7_0083 : ledger0083.coveredSlot ranks0083 7=true :=
  by decide +kernel

private theorem checkedSlots0083 : ledger0083.slotChecks ranks0083=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0083.sortedSlot ranks0083 u && ledger0083.coveredSlot ranks0083 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0083,names_0_0083⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0083,names_1_0083⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0083,names_2_0083⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0083,names_3_0083⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0083,names_4_0083⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0083,names_5_0083⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0083,names_6_0083⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0083,names_7_0083⟩)

private theorem pair0_2_0083 : ledger0083.rawTestPair ranks0083 0 2=true :=
  by decide +kernel

private theorem pairs0_0083 : (List.finRange 8).all (ledger0083.rawTestPair ranks0083 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0083.rawTestPair ranks0083 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0083 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0083 : (List.finRange 8).all (ledger0083.rawTestPair ranks0083 1)=true :=
  by decide +kernel

private theorem pair2_3_0083 : ledger0083.rawTestPair ranks0083 2 3=true :=
  by decide +kernel

private theorem pair2_4_0083 : ledger0083.rawTestPair ranks0083 2 4=true :=
  by decide +kernel

private theorem pair2_5_0083 : ledger0083.rawTestPair ranks0083 2 5=true :=
  by decide +kernel

private theorem pair2_6_0083 : ledger0083.rawTestPair ranks0083 2 6=true :=
  by decide +kernel

private theorem pair2_7_0083 : ledger0083.rawTestPair ranks0083 2 7=true :=
  by decide +kernel

private theorem pairs2_0083 : (List.finRange 8).all (ledger0083.rawTestPair ranks0083 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0083.rawTestPair ranks0083 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0083 pair2_4_0083 pair2_5_0083 pair2_6_0083 pair2_7_0083

private theorem pairs3_0083 : (List.finRange 8).all (ledger0083.rawTestPair ranks0083 3)=true :=
  by decide +kernel

private theorem pairs4_0083 : (List.finRange 8).all (ledger0083.rawTestPair ranks0083 4)=true :=
  by decide +kernel

private theorem pairs5_0083 : (List.finRange 8).all (ledger0083.rawTestPair ranks0083 5)=true :=
  by decide +kernel

private theorem pairs6_0083 : (List.finRange 8).all (ledger0083.rawTestPair ranks0083 6)=true :=
  by decide +kernel

private theorem pairs7_0083 : (List.finRange 8).all (ledger0083.rawTestPair ranks0083 7)=true :=
  by decide +kernel

private theorem tail_0_0083 : ledger0083.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0083 : ledger0083.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0083 : ledger0083.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0083 : ledger0083.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0083 : ledger0083.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0083 : ledger0083.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0083 : ledger0083.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0083 : ledger0083.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0083 : ledger0083.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0083 : ledger0083.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0083 : ledger0083.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0083 : ledger0083.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0083 : ledger0083.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0083 : ledger0083.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0083 : ledger0083.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0083 : ledger0083.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0083 : ledger0083.searchHeader ranks0083=true :=
  ledger0083.header_of_parts ranks0083 checkedSlots0083
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0083.rawTestPair ranks0083 u)) pairs0_0083 pairs1_0083 pairs2_0083 pairs3_0083 pairs4_0083 pairs5_0083 pairs6_0083 pairs7_0083)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0083.tailWindow) tail_0_0083 tail_1_0083 tail_2_0083 tail_3_0083 tail_4_0083 tail_5_0083 tail_6_0083 tail_7_0083 tail_8_0083 tail_9_0083 tail_10_0083 tail_11_0083 tail_12_0083 tail_13_0083 tail_14_0083 tail_15_0083)

theorem covered0083 : ledger0083.Certificate :=
  ledger0083.certificate_search ranks0083 checkedHeader0083 (by decide +kernel)

private theorem ordered_0_0069 : ledger0069.sortedSlot ranks0069 0=true :=
  by decide +kernel

private theorem ordered_1_0069 : ledger0069.sortedSlot ranks0069 1=true :=
  by decide +kernel

private theorem ordered_2_0069 : ledger0069.sortedSlot ranks0069 2=true :=
  by decide +kernel

private theorem ordered_3_0069 : ledger0069.sortedSlot ranks0069 3=true :=
  by decide +kernel

private theorem ordered_4_0069 : ledger0069.sortedSlot ranks0069 4=true :=
  by decide +kernel

private theorem ordered_5_0069 : ledger0069.sortedSlot ranks0069 5=true :=
  by decide +kernel

private theorem ordered_6_0069 : ledger0069.sortedSlot ranks0069 6=true :=
  by decide +kernel

private theorem ordered_7_0069 : ledger0069.sortedSlot ranks0069 7=true :=
  by decide +kernel

private theorem names_0_0069 : ledger0069.coveredSlot ranks0069 0=true :=
  by decide +kernel

private theorem names_1_0069 : ledger0069.coveredSlot ranks0069 1=true :=
  by decide +kernel

private theorem names_2_0069 : ledger0069.coveredSlot ranks0069 2=true :=
  by decide +kernel

private theorem names_3_0069 : ledger0069.coveredSlot ranks0069 3=true :=
  by decide +kernel

private theorem names_4_0069 : ledger0069.coveredSlot ranks0069 4=true :=
  by decide +kernel

private theorem names_5_0069 : ledger0069.coveredSlot ranks0069 5=true :=
  by decide +kernel

private theorem names_6_0069 : ledger0069.coveredSlot ranks0069 6=true :=
  by decide +kernel

private theorem names_7_0069 : ledger0069.coveredSlot ranks0069 7=true :=
  by decide +kernel

private theorem checkedSlots0069 : ledger0069.slotChecks ranks0069=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0069.sortedSlot ranks0069 u && ledger0069.coveredSlot ranks0069 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0069,names_0_0069⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0069,names_1_0069⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0069,names_2_0069⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0069,names_3_0069⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0069,names_4_0069⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0069,names_5_0069⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0069,names_6_0069⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0069,names_7_0069⟩)

private theorem pair0_2_0069 : ledger0069.rawTestPair ranks0069 0 2=true :=
  by decide +kernel

private theorem pair0_3_0069 : ledger0069.rawTestPair ranks0069 0 3=true :=
  by decide +kernel

private theorem pair0_4_0069 : ledger0069.rawTestPair ranks0069 0 4=true :=
  by decide +kernel

private theorem pair0_5_0069 : ledger0069.rawTestPair ranks0069 0 5=true :=
  by decide +kernel

private theorem pair0_6_0069 : ledger0069.rawTestPair ranks0069 0 6=true :=
  by decide +kernel

private theorem pair0_7_0069 : ledger0069.rawTestPair ranks0069 0 7=true :=
  by decide +kernel

private theorem pairs0_0069 : (List.finRange 8).all (ledger0069.rawTestPair ranks0069 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0069.rawTestPair ranks0069 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0069 pair0_3_0069 pair0_4_0069 pair0_5_0069 pair0_6_0069 pair0_7_0069

private theorem pairs1_0069 : (List.finRange 8).all (ledger0069.rawTestPair ranks0069 1)=true :=
  by decide +kernel

private theorem pairs2_0069 : (List.finRange 8).all (ledger0069.rawTestPair ranks0069 2)=true :=
  by decide +kernel

private theorem pairs3_0069 : (List.finRange 8).all (ledger0069.rawTestPair ranks0069 3)=true :=
  by decide +kernel

private theorem pairs4_0069 : (List.finRange 8).all (ledger0069.rawTestPair ranks0069 4)=true :=
  by decide +kernel

private theorem pairs5_0069 : (List.finRange 8).all (ledger0069.rawTestPair ranks0069 5)=true :=
  by decide +kernel

private theorem pairs6_0069 : (List.finRange 8).all (ledger0069.rawTestPair ranks0069 6)=true :=
  by decide +kernel

private theorem pairs7_0069 : (List.finRange 8).all (ledger0069.rawTestPair ranks0069 7)=true :=
  by decide +kernel

private theorem tail_0_0069 : ledger0069.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0069 : ledger0069.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0069 : ledger0069.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0069 : ledger0069.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0069 : ledger0069.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0069 : ledger0069.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0069 : ledger0069.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0069 : ledger0069.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0069 : ledger0069.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0069 : ledger0069.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0069 : ledger0069.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0069 : ledger0069.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0069 : ledger0069.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0069 : ledger0069.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0069 : ledger0069.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0069 : ledger0069.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0069 : ledger0069.searchHeader ranks0069=true :=
  ledger0069.header_of_parts ranks0069 checkedSlots0069
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0069.rawTestPair ranks0069 u)) pairs0_0069 pairs1_0069 pairs2_0069 pairs3_0069 pairs4_0069 pairs5_0069 pairs6_0069 pairs7_0069)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0069.tailWindow) tail_0_0069 tail_1_0069 tail_2_0069 tail_3_0069 tail_4_0069 tail_5_0069 tail_6_0069 tail_7_0069 tail_8_0069 tail_9_0069 tail_10_0069 tail_11_0069 tail_12_0069 tail_13_0069 tail_14_0069 tail_15_0069)

theorem covered0069 : ledger0069.Certificate :=
  ledger0069.certificate_search ranks0069 checkedHeader0069 (by decide +kernel)

private theorem ordered_0_0070 : ledger0070.sortedSlot ranks0070 0=true :=
  by decide +kernel

private theorem ordered_1_0070 : ledger0070.sortedSlot ranks0070 1=true :=
  by decide +kernel

private theorem ordered_2_0070 : ledger0070.sortedSlot ranks0070 2=true :=
  by decide +kernel

private theorem ordered_3_0070 : ledger0070.sortedSlot ranks0070 3=true :=
  by decide +kernel

private theorem ordered_4_0070 : ledger0070.sortedSlot ranks0070 4=true :=
  by decide +kernel

private theorem ordered_5_0070 : ledger0070.sortedSlot ranks0070 5=true :=
  by decide +kernel

private theorem ordered_6_0070 : ledger0070.sortedSlot ranks0070 6=true :=
  by decide +kernel

private theorem ordered_7_0070 : ledger0070.sortedSlot ranks0070 7=true :=
  by decide +kernel

private theorem names_0_0070 : ledger0070.coveredSlot ranks0070 0=true :=
  by decide +kernel

private theorem names_1_0070 : ledger0070.coveredSlot ranks0070 1=true :=
  by decide +kernel

private theorem names_2_0070 : ledger0070.coveredSlot ranks0070 2=true :=
  by decide +kernel

private theorem names_3_0070 : ledger0070.coveredSlot ranks0070 3=true :=
  by decide +kernel

private theorem names_4_0070 : ledger0070.coveredSlot ranks0070 4=true :=
  by decide +kernel

private theorem names_5_0070 : ledger0070.coveredSlot ranks0070 5=true :=
  by decide +kernel

private theorem names_6_0070 : ledger0070.coveredSlot ranks0070 6=true :=
  by decide +kernel

private theorem names_7_0070 : ledger0070.coveredSlot ranks0070 7=true :=
  by decide +kernel

private theorem checkedSlots0070 : ledger0070.slotChecks ranks0070=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0070.sortedSlot ranks0070 u && ledger0070.coveredSlot ranks0070 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0070,names_0_0070⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0070,names_1_0070⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0070,names_2_0070⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0070,names_3_0070⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0070,names_4_0070⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0070,names_5_0070⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0070,names_6_0070⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0070,names_7_0070⟩)

private theorem pair0_1_0070 : ledger0070.rawTestPair ranks0070 0 1=true :=
  by decide +kernel

private theorem pair0_2_0070 : ledger0070.rawTestPair ranks0070 0 2=true :=
  by decide +kernel

private theorem pair0_3_0070 : ledger0070.rawTestPair ranks0070 0 3=true :=
  by decide +kernel

private theorem pair0_4_0070 : ledger0070.rawTestPair ranks0070 0 4=true :=
  by decide +kernel

private theorem pair0_5_0070 : ledger0070.rawTestPair ranks0070 0 5=true :=
  by decide +kernel

private theorem pair0_6_0070 : ledger0070.rawTestPair ranks0070 0 6=true :=
  by decide +kernel

private theorem pair0_7_0070 : ledger0070.rawTestPair ranks0070 0 7=true :=
  by decide +kernel

private theorem pairs0_0070 : (List.finRange 8).all (ledger0070.rawTestPair ranks0070 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0070.rawTestPair ranks0070 0)
    (by decide +kernel) pair0_1_0070 pair0_2_0070 pair0_3_0070 pair0_4_0070 pair0_5_0070 pair0_6_0070 pair0_7_0070

private theorem pairs1_0070 : (List.finRange 8).all (ledger0070.rawTestPair ranks0070 1)=true :=
  by decide +kernel

private theorem pairs2_0070 : (List.finRange 8).all (ledger0070.rawTestPair ranks0070 2)=true :=
  by decide +kernel

private theorem pairs3_0070 : (List.finRange 8).all (ledger0070.rawTestPair ranks0070 3)=true :=
  by decide +kernel

private theorem pairs4_0070 : (List.finRange 8).all (ledger0070.rawTestPair ranks0070 4)=true :=
  by decide +kernel

private theorem pairs5_0070 : (List.finRange 8).all (ledger0070.rawTestPair ranks0070 5)=true :=
  by decide +kernel

private theorem pairs6_0070 : (List.finRange 8).all (ledger0070.rawTestPair ranks0070 6)=true :=
  by decide +kernel

private theorem pairs7_0070 : (List.finRange 8).all (ledger0070.rawTestPair ranks0070 7)=true :=
  by decide +kernel

private theorem tail_0_0070 : ledger0070.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0070 : ledger0070.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0070 : ledger0070.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0070 : ledger0070.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0070 : ledger0070.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0070 : ledger0070.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0070 : ledger0070.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0070 : ledger0070.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0070 : ledger0070.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0070 : ledger0070.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0070 : ledger0070.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0070 : ledger0070.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0070 : ledger0070.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0070 : ledger0070.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0070 : ledger0070.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0070 : ledger0070.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0070 : ledger0070.searchHeader ranks0070=true :=
  ledger0070.header_of_parts ranks0070 checkedSlots0070
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0070.rawTestPair ranks0070 u)) pairs0_0070 pairs1_0070 pairs2_0070 pairs3_0070 pairs4_0070 pairs5_0070 pairs6_0070 pairs7_0070)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0070.tailWindow) tail_0_0070 tail_1_0070 tail_2_0070 tail_3_0070 tail_4_0070 tail_5_0070 tail_6_0070 tail_7_0070 tail_8_0070 tail_9_0070 tail_10_0070 tail_11_0070 tail_12_0070 tail_13_0070 tail_14_0070 tail_15_0070)

theorem covered0070 : ledger0070.Certificate :=
  ledger0070.certificate_search ranks0070 checkedHeader0070 (by decide +kernel)

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0081 : ledger0081.sortedSlot ranks0081 0=true :=
  by decide +kernel

private theorem ordered_1_0081 : ledger0081.sortedSlot ranks0081 1=true :=
  by decide +kernel

private theorem ordered_2_0081 : ledger0081.sortedSlot ranks0081 2=true :=
  by decide +kernel

private theorem ordered_3_0081 : ledger0081.sortedSlot ranks0081 3=true :=
  by decide +kernel

private theorem ordered_4_0081 : ledger0081.sortedSlot ranks0081 4=true :=
  by decide +kernel

private theorem ordered_5_0081 : ledger0081.sortedSlot ranks0081 5=true :=
  by decide +kernel

private theorem ordered_6_0081 : ledger0081.sortedSlot ranks0081 6=true :=
  by decide +kernel

private theorem ordered_7_0081 : ledger0081.sortedSlot ranks0081 7=true :=
  by decide +kernel

private theorem names_0_0081 : ledger0081.coveredSlot ranks0081 0=true :=
  by decide +kernel

private theorem names_1_0081 : ledger0081.coveredSlot ranks0081 1=true :=
  by decide +kernel

private theorem names_2_0081 : ledger0081.coveredSlot ranks0081 2=true :=
  by decide +kernel

private theorem names_3_0081 : ledger0081.coveredSlot ranks0081 3=true :=
  by decide +kernel

private theorem names_4_0081 : ledger0081.coveredSlot ranks0081 4=true :=
  by decide +kernel

private theorem names_5_0081 : ledger0081.coveredSlot ranks0081 5=true :=
  by decide +kernel

private theorem names_6_0081 : ledger0081.coveredSlot ranks0081 6=true :=
  by decide +kernel

private theorem names_7_0081 : ledger0081.coveredSlot ranks0081 7=true :=
  by decide +kernel

private theorem checkedSlots0081 : ledger0081.slotChecks ranks0081=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0081.sortedSlot ranks0081 u && ledger0081.coveredSlot ranks0081 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0081,names_0_0081⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0081,names_1_0081⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0081,names_2_0081⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0081,names_3_0081⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0081,names_4_0081⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0081,names_5_0081⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0081,names_6_0081⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0081,names_7_0081⟩)

private theorem pair0_1_0081 : ledger0081.rawTestPair ranks0081 0 1=true :=
  by decide +kernel

private theorem pair0_2_0081 : ledger0081.rawTestPair ranks0081 0 2=true :=
  by decide +kernel

private theorem pair0_3_0081 : ledger0081.rawTestPair ranks0081 0 3=true :=
  by decide +kernel

private theorem pair0_4_0081 : ledger0081.rawTestPair ranks0081 0 4=true :=
  by decide +kernel

private theorem pair0_5_0081 : ledger0081.rawTestPair ranks0081 0 5=true :=
  by decide +kernel

private theorem pair0_6_0081 : ledger0081.rawTestPair ranks0081 0 6=true :=
  by decide +kernel

private theorem pair0_7_0081 : ledger0081.rawTestPair ranks0081 0 7=true :=
  by decide +kernel

private theorem pairs0_0081 : (List.finRange 8).all (ledger0081.rawTestPair ranks0081 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0081.rawTestPair ranks0081 0)
    (by decide +kernel) pair0_1_0081 pair0_2_0081 pair0_3_0081 pair0_4_0081 pair0_5_0081 pair0_6_0081 pair0_7_0081

private theorem pairs1_0081 : (List.finRange 8).all (ledger0081.rawTestPair ranks0081 1)=true :=
  by decide +kernel

private theorem pairs2_0081 : (List.finRange 8).all (ledger0081.rawTestPair ranks0081 2)=true :=
  by decide +kernel

private theorem pairs3_0081 : (List.finRange 8).all (ledger0081.rawTestPair ranks0081 3)=true :=
  by decide +kernel

private theorem pairs4_0081 : (List.finRange 8).all (ledger0081.rawTestPair ranks0081 4)=true :=
  by decide +kernel

private theorem pairs5_0081 : (List.finRange 8).all (ledger0081.rawTestPair ranks0081 5)=true :=
  by decide +kernel

private theorem pairs6_0081 : (List.finRange 8).all (ledger0081.rawTestPair ranks0081 6)=true :=
  by decide +kernel

private theorem pairs7_0081 : (List.finRange 8).all (ledger0081.rawTestPair ranks0081 7)=true :=
  by decide +kernel

private theorem tail_0_0081 : ledger0081.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0081 : ledger0081.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0081 : ledger0081.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0081 : ledger0081.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0081 : ledger0081.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0081 : ledger0081.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0081 : ledger0081.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0081 : ledger0081.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0081 : ledger0081.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0081 : ledger0081.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0081 : ledger0081.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0081 : ledger0081.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0081 : ledger0081.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0081 : ledger0081.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0081 : ledger0081.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0081 : ledger0081.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0081 : ledger0081.searchHeader ranks0081=true :=
  ledger0081.header_of_parts ranks0081 checkedSlots0081
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0081.rawTestPair ranks0081 u)) pairs0_0081 pairs1_0081 pairs2_0081 pairs3_0081 pairs4_0081 pairs5_0081 pairs6_0081 pairs7_0081)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0081.tailWindow) tail_0_0081 tail_1_0081 tail_2_0081 tail_3_0081 tail_4_0081 tail_5_0081 tail_6_0081 tail_7_0081 tail_8_0081 tail_9_0081 tail_10_0081 tail_11_0081 tail_12_0081 tail_13_0081 tail_14_0081 tail_15_0081)

private def state0081_0000 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(5,0,4),(4,1,3),(6,1,4),(7,0,3),(1,0,2)],[0,2],1356939264⟩

private theorem verified0081_0000 : state0081_0000.Tested ledger0081 ranks0081 :=
  by decide +kernel

private def state0081_0001 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(5,0,4),(4,1,3),(6,1,4),(7,0,3)],[0,1,2],1159839744⟩

private def saved0081_0001 : PriceSearch.Saved ledger0081 ranks0081 :=
  PriceSearch.Saved.insert state0081_0000 verified0081_0000 (
    PriceSearch.Saved.empty ledger0081 ranks0081)

private theorem verified0081_0001 : state0081_0001.Tested ledger0081 ranks0081 :=
  saved0081_0001.completes state0081_0001 (by decide +kernel)

private def state0081_0002 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,4),(4,1,3),(6,1,4)],[0,1,2,7],942956544⟩

private def saved0081_0002 : PriceSearch.Saved ledger0081 ranks0081 :=
  PriceSearch.Saved.insert state0081_0001 verified0081_0001 (
    PriceSearch.Saved.empty ledger0081 ranks0081)

private theorem verified0081_0002 : state0081_0002.Tested ledger0081 ranks0081 :=
  saved0081_0002.completes state0081_0002 (by decide +kernel)

private def state0081_0003 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,4),(4,1,3),(6,1,10)],[0,1,2,7],871809024⟩

private theorem verified0081_0003 : state0081_0003.Tested ledger0081 ranks0081 :=
  by decide +kernel

private def state0081_0004 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(4,1,3)],[0,1,2,6,7],714713088⟩

private def saved0081_0004 : PriceSearch.Saved ledger0081 ranks0081 :=
  PriceSearch.Saved.insert state0081_0002 verified0081_0002 (
    PriceSearch.Saved.insert state0081_0003 verified0081_0003 (
    PriceSearch.Saved.empty ledger0081 ranks0081))

private theorem verified0081_0004 : state0081_0004.Tested ledger0081 ranks0081 :=
  saved0081_0004.completes state0081_0004 (by decide +kernel)

private def state0081_0005 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,4),(4,1,10)],[0,1,2,6,7],657957888⟩

private theorem verified0081_0005 : state0081_0005.Tested ledger0081 ranks0081 :=
  by decide +kernel

private def state0081_0006 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(4,1,6)],[0,1,2,6,7],657389568⟩

private theorem verified0081_0006 : state0081_0006.Tested ledger0081 ranks0081 :=
  by decide +kernel

private def state0081_0007 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(4,1,9)],[0,1,2,6,7],655638528⟩

private theorem verified0081_0007 : state0081_0007.Tested ledger0081 ranks0081 :=
  by decide +kernel

private def state0081_0008 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,0,4)],[0,1,2,4,6,7],493166592⟩

private def saved0081_0008 : PriceSearch.Saved ledger0081 ranks0081 :=
  PriceSearch.Saved.insert state0081_0004 verified0081_0004 (
    PriceSearch.Saved.insert state0081_0005 verified0081_0005 (
    PriceSearch.Saved.insert state0081_0006 verified0081_0006 (
    PriceSearch.Saved.insert state0081_0007 verified0081_0007 (
    PriceSearch.Saved.empty ledger0081 ranks0081))))

private theorem verified0081_0008 : state0081_0008.Tested ledger0081 ranks0081 :=
  saved0081_0008.completes state0081_0008 (by decide +kernel)

private def state0081_0009 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(5,0,10)],[0,1,2,4,6,7],443123712⟩

private theorem verified0081_0009 : state0081_0009.Tested ledger0081 ranks0081 :=
  by decide +kernel

private def state0081_0010 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,0,3)],[0,1,2,4,6,7],446742528⟩

private theorem verified0081_0010 : state0081_0010.Tested ledger0081 ranks0081 :=
  by decide +kernel

private def state0081_0011 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,0,6)],[0,1,2,4,6,7],441397248⟩

private theorem verified0081_0011 : state0081_0011.Tested ledger0081 ranks0081 :=
  by decide +kernel

private def state0081_0012 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,0,9)],[0,1,2,4,6,7],441065472⟩

private theorem verified0081_0012 : state0081_0012.Tested ledger0081 ranks0081 :=
  by decide +kernel

private def state0081_0013 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,0,5)],[0,1,2,4,6,7],435412992⟩

private theorem verified0081_0013 : state0081_0013.Tested ledger0081 ranks0081 :=
  by decide +kernel

private def state0081_0014 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],261906432⟩

private def saved0081_0014 : PriceSearch.Saved ledger0081 ranks0081 :=
  PriceSearch.Saved.insert state0081_0008 verified0081_0008 (
    PriceSearch.Saved.insert state0081_0009 verified0081_0009 (
    PriceSearch.Saved.insert state0081_0010 verified0081_0010 (
    PriceSearch.Saved.insert state0081_0011 verified0081_0011 (
    PriceSearch.Saved.insert state0081_0012 verified0081_0012 (
    PriceSearch.Saved.insert state0081_0013 verified0081_0013 (
    PriceSearch.Saved.empty ledger0081 ranks0081))))))

private theorem verified0081_0014 : state0081_0014.Tested ledger0081 ranks0081 :=
  saved0081_0014.completes state0081_0014 (by decide +kernel)

private def state0081_0015 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,2)],[0,1,2,4,5,6,7],204767232⟩

private theorem verified0081_0015 : state0081_0015.Tested ledger0081 ranks0081 :=
  by decide +kernel

private def state0081_0016 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,6)],[0,1,2,4,5,6,7],203292672⟩

private theorem verified0081_0016 : state0081_0016.Tested ledger0081 ranks0081 :=
  by decide +kernel

private def state0081_0017 : PriceSearch.SearchPosition := ledger0081.rootPosition

private def saved0081_0017 : PriceSearch.Saved ledger0081 ranks0081 :=
  PriceSearch.Saved.insert state0081_0014 verified0081_0014 (
    PriceSearch.Saved.insert state0081_0015 verified0081_0015 (
    PriceSearch.Saved.insert state0081_0016 verified0081_0016 (
    PriceSearch.Saved.empty ledger0081 ranks0081)))

private theorem verified0081_0017 : state0081_0017.Tested ledger0081 ranks0081 :=
  saved0081_0017.completes state0081_0017 (by decide +kernel)

theorem covered0081 : ledger0081.Certificate :=
  ledger0081.certificate_search ranks0081 checkedHeader0081 verified0081_0017

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0067 : ledger0067.sortedSlot ranks0067 0=true :=
  by decide +kernel

private theorem ordered_1_0067 : ledger0067.sortedSlot ranks0067 1=true :=
  by decide +kernel

private theorem ordered_2_0067 : ledger0067.sortedSlot ranks0067 2=true :=
  by decide +kernel

private theorem ordered_3_0067 : ledger0067.sortedSlot ranks0067 3=true :=
  by decide +kernel

private theorem ordered_4_0067 : ledger0067.sortedSlot ranks0067 4=true :=
  by decide +kernel

private theorem ordered_5_0067 : ledger0067.sortedSlot ranks0067 5=true :=
  by decide +kernel

private theorem ordered_6_0067 : ledger0067.sortedSlot ranks0067 6=true :=
  by decide +kernel

private theorem ordered_7_0067 : ledger0067.sortedSlot ranks0067 7=true :=
  by decide +kernel

private theorem names_0_0067 : ledger0067.coveredSlot ranks0067 0=true :=
  by decide +kernel

private theorem names_1_0067 : ledger0067.coveredSlot ranks0067 1=true :=
  by decide +kernel

private theorem names_2_0067 : ledger0067.coveredSlot ranks0067 2=true :=
  by decide +kernel

private theorem names_3_0067 : ledger0067.coveredSlot ranks0067 3=true :=
  by decide +kernel

private theorem names_4_0067 : ledger0067.coveredSlot ranks0067 4=true :=
  by decide +kernel

private theorem names_5_0067 : ledger0067.coveredSlot ranks0067 5=true :=
  by decide +kernel

private theorem names_6_0067 : ledger0067.coveredSlot ranks0067 6=true :=
  by decide +kernel

private theorem names_7_0067 : ledger0067.coveredSlot ranks0067 7=true :=
  by decide +kernel

private theorem checkedSlots0067 : ledger0067.slotChecks ranks0067=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0067.sortedSlot ranks0067 u && ledger0067.coveredSlot ranks0067 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0067,names_0_0067⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0067,names_1_0067⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0067,names_2_0067⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0067,names_3_0067⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0067,names_4_0067⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0067,names_5_0067⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0067,names_6_0067⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0067,names_7_0067⟩)

private theorem pair0_1_0067 : ledger0067.rawTestPair ranks0067 0 1=true :=
  by decide +kernel

private theorem pair0_2_0067 : ledger0067.rawTestPair ranks0067 0 2=true :=
  by decide +kernel

private theorem pair0_3_0067 : ledger0067.rawTestPair ranks0067 0 3=true :=
  by decide +kernel

private theorem pair0_4_0067 : ledger0067.rawTestPair ranks0067 0 4=true :=
  by decide +kernel

private theorem pair0_5_0067 : ledger0067.rawTestPair ranks0067 0 5=true :=
  by decide +kernel

private theorem pair0_6_0067 : ledger0067.rawTestPair ranks0067 0 6=true :=
  by decide +kernel

private theorem pair0_7_0067 : ledger0067.rawTestPair ranks0067 0 7=true :=
  by decide +kernel

private theorem pairs0_0067 : (List.finRange 8).all (ledger0067.rawTestPair ranks0067 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0067.rawTestPair ranks0067 0)
    (by decide +kernel) pair0_1_0067 pair0_2_0067 pair0_3_0067 pair0_4_0067 pair0_5_0067 pair0_6_0067 pair0_7_0067

private theorem pairs1_0067 : (List.finRange 8).all (ledger0067.rawTestPair ranks0067 1)=true :=
  by decide +kernel

private theorem pairs2_0067 : (List.finRange 8).all (ledger0067.rawTestPair ranks0067 2)=true :=
  by decide +kernel

private theorem pairs3_0067 : (List.finRange 8).all (ledger0067.rawTestPair ranks0067 3)=true :=
  by decide +kernel

private theorem pairs4_0067 : (List.finRange 8).all (ledger0067.rawTestPair ranks0067 4)=true :=
  by decide +kernel

private theorem pairs5_0067 : (List.finRange 8).all (ledger0067.rawTestPair ranks0067 5)=true :=
  by decide +kernel

private theorem pairs6_0067 : (List.finRange 8).all (ledger0067.rawTestPair ranks0067 6)=true :=
  by decide +kernel

private theorem pairs7_0067 : (List.finRange 8).all (ledger0067.rawTestPair ranks0067 7)=true :=
  by decide +kernel

private theorem tail_0_0067 : ledger0067.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0067 : ledger0067.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0067 : ledger0067.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0067 : ledger0067.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0067 : ledger0067.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0067 : ledger0067.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0067 : ledger0067.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0067 : ledger0067.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0067 : ledger0067.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0067 : ledger0067.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0067 : ledger0067.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0067 : ledger0067.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0067 : ledger0067.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0067 : ledger0067.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0067 : ledger0067.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0067 : ledger0067.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0067 : ledger0067.searchHeader ranks0067=true :=
  ledger0067.header_of_parts ranks0067 checkedSlots0067
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0067.rawTestPair ranks0067 u)) pairs0_0067 pairs1_0067 pairs2_0067 pairs3_0067 pairs4_0067 pairs5_0067 pairs6_0067 pairs7_0067)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0067.tailWindow) tail_0_0067 tail_1_0067 tail_2_0067 tail_3_0067 tail_4_0067 tail_5_0067 tail_6_0067 tail_7_0067 tail_8_0067 tail_9_0067 tail_10_0067 tail_11_0067 tail_12_0067 tail_13_0067 tail_14_0067 tail_15_0067)

private def state0067_0000 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(5,0,4),(7,0,3),(6,1,4),(4,1,3),(1,0,2)],[0,2],1363574784⟩

private theorem verified0067_0000 : state0067_0000.Tested ledger0067 ranks0067 :=
  by decide +kernel

private def state0067_0001 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(5,0,4),(7,0,3),(6,1,4),(4,1,3)],[0,1,2],1165246464⟩

private def saved0067_0001 : PriceSearch.Saved ledger0067 ranks0067 :=
  PriceSearch.Saved.insert state0067_0000 verified0067_0000 (
    PriceSearch.Saved.empty ledger0067 ranks0067)

private theorem verified0067_0001 : state0067_0001.Tested ledger0067 ranks0067 :=
  saved0067_0001.completes state0067_0001 (by decide +kernel)

private def state0067_0002 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,4),(7,0,3),(6,1,4)],[0,1,2,4],943079424⟩

private def saved0067_0002 : PriceSearch.Saved ledger0067 ranks0067 :=
  PriceSearch.Saved.insert state0067_0001 verified0067_0001 (
    PriceSearch.Saved.empty ledger0067 ranks0067)

private theorem verified0067_0002 : state0067_0002.Tested ledger0067 ranks0067 :=
  saved0067_0002.completes state0067_0002 (by decide +kernel)

private def state0067_0003 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,4),(7,0,3),(6,1,10)],[0,1,2,4],871317504⟩

private theorem verified0067_0003 : state0067_0003.Tested ledger0067 ranks0067 :=
  by decide +kernel

private def state0067_0004 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,4),(7,0,3),(6,1,7)],[0,1,2,4],872177664⟩

private theorem verified0067_0004 : state0067_0004.Tested ledger0067 ranks0067 :=
  by decide +kernel

private def state0067_0005 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(7,0,3)],[0,1,2,4,6],715849728⟩

private def saved0067_0005 : PriceSearch.Saved ledger0067 ranks0067 :=
  PriceSearch.Saved.insert state0067_0002 verified0067_0002 (
    PriceSearch.Saved.insert state0067_0003 verified0067_0003 (
    PriceSearch.Saved.insert state0067_0004 verified0067_0004 (
    PriceSearch.Saved.empty ledger0067 ranks0067)))

private theorem verified0067_0005 : state0067_0005.Tested ledger0067 ranks0067 :=
  saved0067_0005.completes state0067_0005 (by decide +kernel)

private def state0067_0006 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,4),(7,0,10)],[0,1,2,4,6],659263488⟩

private theorem verified0067_0006 : state0067_0006.Tested ledger0067 ranks0067 :=
  by decide +kernel

private def state0067_0007 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(7,0,8)],[0,1,2,4,6],661905408⟩

private theorem verified0067_0007 : state0067_0007.Tested ledger0067 ranks0067 :=
  by decide +kernel

private def state0067_0008 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(7,0,4)],[0,1,2,4,6],652836864⟩

private theorem verified0067_0008 : state0067_0008.Tested ledger0067 ranks0067 :=
  by decide +kernel

private def state0067_0009 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(7,0,9)],[0,1,2,4,6],652013568⟩

private theorem verified0067_0009 : state0067_0009.Tested ledger0067 ranks0067 :=
  by decide +kernel

private def state0067_0010 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(7,0,6)],[0,1,2,4,6],652222464⟩

private theorem verified0067_0010 : state0067_0010.Tested ledger0067 ranks0067 :=
  by decide +kernel

private def state0067_0011 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(7,0,5)],[0,1,2,4,6],653451264⟩

private theorem verified0067_0011 : state0067_0011.Tested ledger0067 ranks0067 :=
  by decide +kernel

private def state0067_0012 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,0,4)],[0,1,2,4,6,7],490463232⟩

private def saved0067_0012 : PriceSearch.Saved ledger0067 ranks0067 :=
  PriceSearch.Saved.insert state0067_0005 verified0067_0005 (
    PriceSearch.Saved.insert state0067_0006 verified0067_0006 (
    PriceSearch.Saved.insert state0067_0007 verified0067_0007 (
    PriceSearch.Saved.insert state0067_0008 verified0067_0008 (
    PriceSearch.Saved.insert state0067_0009 verified0067_0009 (
    PriceSearch.Saved.insert state0067_0010 verified0067_0010 (
    PriceSearch.Saved.insert state0067_0011 verified0067_0011 (
    PriceSearch.Saved.empty ledger0067 ranks0067)))))))

private theorem verified0067_0012 : state0067_0012.Tested ledger0067 ranks0067 :=
  saved0067_0012.completes state0067_0012 (by decide +kernel)

private def state0067_0013 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,0,7)],[0,1,2,4,6,7],442048512⟩

private theorem verified0067_0013 : state0067_0013.Tested ledger0067 ranks0067 :=
  by decide +kernel

private def state0067_0014 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,0,3)],[0,1,2,4,6,7],444751872⟩

private theorem verified0067_0014 : state0067_0014.Tested ledger0067 ranks0067 :=
  by decide +kernel

private def state0067_0015 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(5,0,10)],[0,1,2,4,6,7],440328192⟩

private theorem verified0067_0015 : state0067_0015.Tested ledger0067 ranks0067 :=
  by decide +kernel

private def state0067_0016 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,0,9)],[0,1,2,4,6,7],439652352⟩

private theorem verified0067_0016 : state0067_0016.Tested ledger0067 ranks0067 :=
  by decide +kernel

private def state0067_0017 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,0,2)],[0,1,2,4,6,7],435836928⟩

private theorem verified0067_0017 : state0067_0017.Tested ledger0067 ranks0067 :=
  by decide +kernel

private def state0067_0018 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,0,6)],[0,1,2,4,6,7],436297728⟩

private theorem verified0067_0018 : state0067_0018.Tested ledger0067 ranks0067 :=
  by decide +kernel

private def state0067_0019 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,0,8)],[0,1,2,4,6,7],428771328⟩

private theorem verified0067_0019 : state0067_0019.Tested ledger0067 ranks0067 :=
  by decide +kernel

private def state0067_0020 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,0,1)],[0,1,2,4,6,7],423641088⟩

private theorem verified0067_0020 : state0067_0020.Tested ledger0067 ranks0067 :=
  by decide +kernel

private def state0067_0021 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],262766592⟩

private def saved0067_0021 : PriceSearch.Saved ledger0067 ranks0067 :=
  PriceSearch.Saved.insert state0067_0012 verified0067_0012 (
    PriceSearch.Saved.insert state0067_0013 verified0067_0013 (
    PriceSearch.Saved.insert state0067_0014 verified0067_0014 (
    PriceSearch.Saved.insert state0067_0015 verified0067_0015 (
    PriceSearch.Saved.insert state0067_0016 verified0067_0016 (
    PriceSearch.Saved.insert state0067_0017 verified0067_0017 (
    PriceSearch.Saved.insert state0067_0018 verified0067_0018 (
    PriceSearch.Saved.insert state0067_0019 verified0067_0019 (
    PriceSearch.Saved.insert state0067_0020 verified0067_0020 (
    PriceSearch.Saved.empty ledger0067 ranks0067)))))))))

private theorem verified0067_0021 : state0067_0021.Tested ledger0067 ranks0067 :=
  saved0067_0021.completes state0067_0021 (by decide +kernel)

private def state0067_0022 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,3)],[0,1,2,4,5,6,7],203784192⟩

private theorem verified0067_0022 : state0067_0022.Tested ledger0067 ranks0067 :=
  by decide +kernel

private def state0067_0023 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,4)],[0,1,2,4,5,6,7],203784192⟩

private theorem verified0067_0023 : state0067_0023.Tested ledger0067 ranks0067 :=
  by decide +kernel

private def state0067_0024 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],196902912⟩

private theorem verified0067_0024 : state0067_0024.Tested ledger0067 ranks0067 :=
  by decide +kernel

private def state0067_0025 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,2)],[0,1,2,4,5,6,7],208945152⟩

private theorem verified0067_0025 : state0067_0025.Tested ledger0067 ranks0067 :=
  by decide +kernel

private def state0067_0026 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,6)],[0,1,2,4,5,6,7],199852032⟩

private theorem verified0067_0026 : state0067_0026.Tested ledger0067 ranks0067 :=
  by decide +kernel

private def state0067_0027 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,8)],[0,1,2,4,5,6,7],194691072⟩

private theorem verified0067_0027 : state0067_0027.Tested ledger0067 ranks0067 :=
  by decide +kernel

private def state0067_0028 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],194813952⟩

private theorem verified0067_0028 : state0067_0028.Tested ledger0067 ranks0067 :=
  by decide +kernel

private def state0067_0029 : PriceSearch.SearchPosition := ledger0067.rootPosition

private def saved0067_0029 : PriceSearch.Saved ledger0067 ranks0067 :=
  PriceSearch.Saved.insert state0067_0021 verified0067_0021 (
    PriceSearch.Saved.insert state0067_0022 verified0067_0022 (
    PriceSearch.Saved.insert state0067_0023 verified0067_0023 (
    PriceSearch.Saved.insert state0067_0024 verified0067_0024 (
    PriceSearch.Saved.insert state0067_0025 verified0067_0025 (
    PriceSearch.Saved.insert state0067_0026 verified0067_0026 (
    PriceSearch.Saved.insert state0067_0027 verified0067_0027 (
    PriceSearch.Saved.insert state0067_0028 verified0067_0028 (
    PriceSearch.Saved.empty ledger0067 ranks0067))))))))

private theorem verified0067_0029 : state0067_0029.Tested ledger0067 ranks0067 :=
  saved0067_0029.completes state0067_0029 (by decide +kernel)

theorem covered0067 : ledger0067.Certificate :=
  ledger0067.certificate_search ranks0067 checkedHeader0067 verified0067_0029

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0071 : ledger0071.sortedSlot ranks0071 0=true :=
  by decide +kernel

private theorem ordered_1_0071 : ledger0071.sortedSlot ranks0071 1=true :=
  by decide +kernel

private theorem ordered_2_0071 : ledger0071.sortedSlot ranks0071 2=true :=
  by decide +kernel

private theorem ordered_3_0071 : ledger0071.sortedSlot ranks0071 3=true :=
  by decide +kernel

private theorem ordered_4_0071 : ledger0071.sortedSlot ranks0071 4=true :=
  by decide +kernel

private theorem ordered_5_0071 : ledger0071.sortedSlot ranks0071 5=true :=
  by decide +kernel

private theorem ordered_6_0071 : ledger0071.sortedSlot ranks0071 6=true :=
  by decide +kernel

private theorem ordered_7_0071 : ledger0071.sortedSlot ranks0071 7=true :=
  by decide +kernel

private theorem names_0_0071 : ledger0071.coveredSlot ranks0071 0=true :=
  by decide +kernel

private theorem names_1_0071 : ledger0071.coveredSlot ranks0071 1=true :=
  by decide +kernel

private theorem names_2_0071 : ledger0071.coveredSlot ranks0071 2=true :=
  by decide +kernel

private theorem names_3_0071 : ledger0071.coveredSlot ranks0071 3=true :=
  by decide +kernel

private theorem names_4_0071 : ledger0071.coveredSlot ranks0071 4=true :=
  by decide +kernel

private theorem names_5_0071 : ledger0071.coveredSlot ranks0071 5=true :=
  by decide +kernel

private theorem names_6_0071 : ledger0071.coveredSlot ranks0071 6=true :=
  by decide +kernel

private theorem names_7_0071 : ledger0071.coveredSlot ranks0071 7=true :=
  by decide +kernel

private theorem checkedSlots0071 : ledger0071.slotChecks ranks0071=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0071.sortedSlot ranks0071 u && ledger0071.coveredSlot ranks0071 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0071,names_0_0071⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0071,names_1_0071⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0071,names_2_0071⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0071,names_3_0071⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0071,names_4_0071⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0071,names_5_0071⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0071,names_6_0071⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0071,names_7_0071⟩)

theorem covered0071 : ledger0071.Certificate :=
  ledger0071.certificate_fixed ranks0071 checkedSlots0071 (by decide +kernel)

private theorem ordered_0_0086 : ledger0086.sortedSlot ranks0086 0=true :=
  by decide +kernel

private theorem ordered_1_0086 : ledger0086.sortedSlot ranks0086 1=true :=
  by decide +kernel

private theorem ordered_2_0086 : ledger0086.sortedSlot ranks0086 2=true :=
  by decide +kernel

private theorem ordered_3_0086 : ledger0086.sortedSlot ranks0086 3=true :=
  by decide +kernel

private theorem ordered_4_0086 : ledger0086.sortedSlot ranks0086 4=true :=
  by decide +kernel

private theorem ordered_5_0086 : ledger0086.sortedSlot ranks0086 5=true :=
  by decide +kernel

private theorem ordered_6_0086 : ledger0086.sortedSlot ranks0086 6=true :=
  by decide +kernel

private theorem ordered_7_0086 : ledger0086.sortedSlot ranks0086 7=true :=
  by decide +kernel

private theorem names_0_0086 : ledger0086.coveredSlot ranks0086 0=true :=
  by decide +kernel

private theorem names_1_0086 : ledger0086.coveredSlot ranks0086 1=true :=
  by decide +kernel

private theorem names_2_0086 : ledger0086.coveredSlot ranks0086 2=true :=
  by decide +kernel

private theorem names_3_0086 : ledger0086.coveredSlot ranks0086 3=true :=
  by decide +kernel

private theorem names_4_0086 : ledger0086.coveredSlot ranks0086 4=true :=
  by decide +kernel

private theorem names_5_0086 : ledger0086.coveredSlot ranks0086 5=true :=
  by decide +kernel

private theorem names_6_0086 : ledger0086.coveredSlot ranks0086 6=true :=
  by decide +kernel

private theorem names_7_0086 : ledger0086.coveredSlot ranks0086 7=true :=
  by decide +kernel

private theorem checkedSlots0086 : ledger0086.slotChecks ranks0086=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0086.sortedSlot ranks0086 u && ledger0086.coveredSlot ranks0086 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0086,names_0_0086⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0086,names_1_0086⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0086,names_2_0086⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0086,names_3_0086⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0086,names_4_0086⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0086,names_5_0086⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0086,names_6_0086⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0086,names_7_0086⟩)

theorem covered0086 : ledger0086.Certificate :=
  ledger0086.certificate_fixed ranks0086 checkedSlots0086 (by decide +kernel)

private theorem ordered_0_0072 : ledger0072.sortedSlot ranks0072 0=true :=
  by decide +kernel

private theorem ordered_1_0072 : ledger0072.sortedSlot ranks0072 1=true :=
  by decide +kernel

private theorem ordered_2_0072 : ledger0072.sortedSlot ranks0072 2=true :=
  by decide +kernel

private theorem ordered_3_0072 : ledger0072.sortedSlot ranks0072 3=true :=
  by decide +kernel

private theorem ordered_4_0072 : ledger0072.sortedSlot ranks0072 4=true :=
  by decide +kernel

private theorem ordered_5_0072 : ledger0072.sortedSlot ranks0072 5=true :=
  by decide +kernel

private theorem ordered_6_0072 : ledger0072.sortedSlot ranks0072 6=true :=
  by decide +kernel

private theorem ordered_7_0072 : ledger0072.sortedSlot ranks0072 7=true :=
  by decide +kernel

private theorem names_0_0072 : ledger0072.coveredSlot ranks0072 0=true :=
  by decide +kernel

private theorem names_1_0072 : ledger0072.coveredSlot ranks0072 1=true :=
  by decide +kernel

private theorem names_2_0072 : ledger0072.coveredSlot ranks0072 2=true :=
  by decide +kernel

private theorem names_3_0072 : ledger0072.coveredSlot ranks0072 3=true :=
  by decide +kernel

private theorem names_4_0072 : ledger0072.coveredSlot ranks0072 4=true :=
  by decide +kernel

private theorem names_5_0072 : ledger0072.coveredSlot ranks0072 5=true :=
  by decide +kernel

private theorem names_6_0072 : ledger0072.coveredSlot ranks0072 6=true :=
  by decide +kernel

private theorem names_7_0072 : ledger0072.coveredSlot ranks0072 7=true :=
  by decide +kernel

private theorem checkedSlots0072 : ledger0072.slotChecks ranks0072=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0072.sortedSlot ranks0072 u && ledger0072.coveredSlot ranks0072 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0072,names_0_0072⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0072,names_1_0072⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0072,names_2_0072⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0072,names_3_0072⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0072,names_4_0072⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0072,names_5_0072⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0072,names_6_0072⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0072,names_7_0072⟩)

theorem covered0072 : ledger0072.Certificate :=
  ledger0072.certificate_fixed ranks0072 checkedSlots0072 (by decide +kernel)

private theorem ordered_0_0082 : ledger0082.sortedSlot ranks0082 0=true :=
  by decide +kernel

private theorem ordered_1_0082 : ledger0082.sortedSlot ranks0082 1=true :=
  by decide +kernel

private theorem ordered_2_0082 : ledger0082.sortedSlot ranks0082 2=true :=
  by decide +kernel

private theorem ordered_3_0082 : ledger0082.sortedSlot ranks0082 3=true :=
  by decide +kernel

private theorem ordered_4_0082 : ledger0082.sortedSlot ranks0082 4=true :=
  by decide +kernel

private theorem ordered_5_0082 : ledger0082.sortedSlot ranks0082 5=true :=
  by decide +kernel

private theorem ordered_6_0082 : ledger0082.sortedSlot ranks0082 6=true :=
  by decide +kernel

private theorem ordered_7_0082 : ledger0082.sortedSlot ranks0082 7=true :=
  by decide +kernel

private theorem names_0_0082 : ledger0082.coveredSlot ranks0082 0=true :=
  by decide +kernel

private theorem names_1_0082 : ledger0082.coveredSlot ranks0082 1=true :=
  by decide +kernel

private theorem names_2_0082 : ledger0082.coveredSlot ranks0082 2=true :=
  by decide +kernel

private theorem names_3_0082 : ledger0082.coveredSlot ranks0082 3=true :=
  by decide +kernel

private theorem names_4_0082 : ledger0082.coveredSlot ranks0082 4=true :=
  by decide +kernel

private theorem names_5_0082 : ledger0082.coveredSlot ranks0082 5=true :=
  by decide +kernel

private theorem names_6_0082 : ledger0082.coveredSlot ranks0082 6=true :=
  by decide +kernel

private theorem names_7_0082 : ledger0082.coveredSlot ranks0082 7=true :=
  by decide +kernel

private theorem checkedSlots0082 : ledger0082.slotChecks ranks0082=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0082.sortedSlot ranks0082 u && ledger0082.coveredSlot ranks0082 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0082,names_0_0082⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0082,names_1_0082⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0082,names_2_0082⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0082,names_3_0082⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0082,names_4_0082⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0082,names_5_0082⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0082,names_6_0082⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0082,names_7_0082⟩)

theorem covered0082 : ledger0082.Certificate :=
  ledger0082.certificate_fixed ranks0082 checkedSlots0082 (by decide +kernel)

private theorem ordered_0_0068 : ledger0068.sortedSlot ranks0068 0=true :=
  by decide +kernel

private theorem ordered_1_0068 : ledger0068.sortedSlot ranks0068 1=true :=
  by decide +kernel

private theorem ordered_2_0068 : ledger0068.sortedSlot ranks0068 2=true :=
  by decide +kernel

private theorem ordered_3_0068 : ledger0068.sortedSlot ranks0068 3=true :=
  by decide +kernel

private theorem ordered_4_0068 : ledger0068.sortedSlot ranks0068 4=true :=
  by decide +kernel

private theorem ordered_5_0068 : ledger0068.sortedSlot ranks0068 5=true :=
  by decide +kernel

private theorem ordered_6_0068 : ledger0068.sortedSlot ranks0068 6=true :=
  by decide +kernel

private theorem ordered_7_0068 : ledger0068.sortedSlot ranks0068 7=true :=
  by decide +kernel

private theorem names_0_0068 : ledger0068.coveredSlot ranks0068 0=true :=
  by decide +kernel

private theorem names_1_0068 : ledger0068.coveredSlot ranks0068 1=true :=
  by decide +kernel

private theorem names_2_0068 : ledger0068.coveredSlot ranks0068 2=true :=
  by decide +kernel

private theorem names_3_0068 : ledger0068.coveredSlot ranks0068 3=true :=
  by decide +kernel

private theorem names_4_0068 : ledger0068.coveredSlot ranks0068 4=true :=
  by decide +kernel

private theorem names_5_0068 : ledger0068.coveredSlot ranks0068 5=true :=
  by decide +kernel

private theorem names_6_0068 : ledger0068.coveredSlot ranks0068 6=true :=
  by decide +kernel

private theorem names_7_0068 : ledger0068.coveredSlot ranks0068 7=true :=
  by decide +kernel

private theorem checkedSlots0068 : ledger0068.slotChecks ranks0068=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0068.sortedSlot ranks0068 u && ledger0068.coveredSlot ranks0068 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0068,names_0_0068⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0068,names_1_0068⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0068,names_2_0068⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0068,names_3_0068⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0068,names_4_0068⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0068,names_5_0068⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0068,names_6_0068⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0068,names_7_0068⟩)

theorem covered0068 : ledger0068.Certificate :=
  ledger0068.certificate_fixed ranks0068 checkedSlots0068 (by decide +kernel)

private theorem ordered_0_0079 : ledger0079.sortedSlot ranks0079 0=true :=
  by decide +kernel

private theorem ordered_1_0079 : ledger0079.sortedSlot ranks0079 1=true :=
  by decide +kernel

private theorem ordered_2_0079 : ledger0079.sortedSlot ranks0079 2=true :=
  by decide +kernel

private theorem ordered_3_0079 : ledger0079.sortedSlot ranks0079 3=true :=
  by decide +kernel

private theorem ordered_4_0079 : ledger0079.sortedSlot ranks0079 4=true :=
  by decide +kernel

private theorem ordered_5_0079 : ledger0079.sortedSlot ranks0079 5=true :=
  by decide +kernel

private theorem ordered_6_0079 : ledger0079.sortedSlot ranks0079 6=true :=
  by decide +kernel

private theorem ordered_7_0079 : ledger0079.sortedSlot ranks0079 7=true :=
  by decide +kernel

private theorem names_0_0079 : ledger0079.coveredSlot ranks0079 0=true :=
  by decide +kernel

private theorem names_1_0079 : ledger0079.coveredSlot ranks0079 1=true :=
  by decide +kernel

private theorem names_2_0079 : ledger0079.coveredSlot ranks0079 2=true :=
  by decide +kernel

private theorem names_3_0079 : ledger0079.coveredSlot ranks0079 3=true :=
  by decide +kernel

private theorem names_4_0079 : ledger0079.coveredSlot ranks0079 4=true :=
  by decide +kernel

private theorem names_5_0079 : ledger0079.coveredSlot ranks0079 5=true :=
  by decide +kernel

private theorem names_6_0079 : ledger0079.coveredSlot ranks0079 6=true :=
  by decide +kernel

private theorem names_7_0079 : ledger0079.coveredSlot ranks0079 7=true :=
  by decide +kernel

private theorem checkedSlots0079 : ledger0079.slotChecks ranks0079=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0079.sortedSlot ranks0079 u && ledger0079.coveredSlot ranks0079 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0079,names_0_0079⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0079,names_1_0079⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0079,names_2_0079⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0079,names_3_0079⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0079,names_4_0079⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0079,names_5_0079⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0079,names_6_0079⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0079,names_7_0079⟩)

theorem covered0079 : ledger0079.Certificate :=
  ledger0079.certificate_fixed ranks0079 checkedSlots0079 (by decide +kernel)

private theorem ordered_0_0076 : ledger0076.sortedSlot ranks0076 0=true :=
  by decide +kernel

private theorem ordered_1_0076 : ledger0076.sortedSlot ranks0076 1=true :=
  by decide +kernel

private theorem ordered_2_0076 : ledger0076.sortedSlot ranks0076 2=true :=
  by decide +kernel

private theorem ordered_3_0076 : ledger0076.sortedSlot ranks0076 3=true :=
  by decide +kernel

private theorem ordered_4_0076 : ledger0076.sortedSlot ranks0076 4=true :=
  by decide +kernel

private theorem ordered_5_0076 : ledger0076.sortedSlot ranks0076 5=true :=
  by decide +kernel

private theorem ordered_6_0076 : ledger0076.sortedSlot ranks0076 6=true :=
  by decide +kernel

private theorem ordered_7_0076 : ledger0076.sortedSlot ranks0076 7=true :=
  by decide +kernel

private theorem names_0_0076 : ledger0076.coveredSlot ranks0076 0=true :=
  by decide +kernel

private theorem names_1_0076 : ledger0076.coveredSlot ranks0076 1=true :=
  by decide +kernel

private theorem names_2_0076 : ledger0076.coveredSlot ranks0076 2=true :=
  by decide +kernel

private theorem names_3_0076 : ledger0076.coveredSlot ranks0076 3=true :=
  by decide +kernel

private theorem names_4_0076 : ledger0076.coveredSlot ranks0076 4=true :=
  by decide +kernel

private theorem names_5_0076 : ledger0076.coveredSlot ranks0076 5=true :=
  by decide +kernel

private theorem names_6_0076 : ledger0076.coveredSlot ranks0076 6=true :=
  by decide +kernel

private theorem names_7_0076 : ledger0076.coveredSlot ranks0076 7=true :=
  by decide +kernel

private theorem checkedSlots0076 : ledger0076.slotChecks ranks0076=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0076.sortedSlot ranks0076 u && ledger0076.coveredSlot ranks0076 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0076,names_0_0076⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0076,names_1_0076⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0076,names_2_0076⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0076,names_3_0076⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0076,names_4_0076⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0076,names_5_0076⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0076,names_6_0076⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0076,names_7_0076⟩)

theorem covered0076 : ledger0076.Certificate :=
  ledger0076.certificate_fixed ranks0076 checkedSlots0076 (by decide +kernel)

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0089 : ledger0089.sortedSlot ranks0089 0=true :=
  by decide +kernel

private theorem ordered_1_0089 : ledger0089.sortedSlot ranks0089 1=true :=
  by decide +kernel

private theorem ordered_2_0089 : ledger0089.sortedSlot ranks0089 2=true :=
  by decide +kernel

private theorem ordered_3_0089 : ledger0089.sortedSlot ranks0089 3=true :=
  by decide +kernel

private theorem ordered_4_0089 : ledger0089.sortedSlot ranks0089 4=true :=
  by decide +kernel

private theorem ordered_5_0089 : ledger0089.sortedSlot ranks0089 5=true :=
  by decide +kernel

private theorem ordered_6_0089 : ledger0089.sortedSlot ranks0089 6=true :=
  by decide +kernel

private theorem ordered_7_0089 : ledger0089.sortedSlot ranks0089 7=true :=
  by decide +kernel

private theorem names_0_0089 : ledger0089.coveredSlot ranks0089 0=true :=
  by decide +kernel

private theorem names_1_0089 : ledger0089.coveredSlot ranks0089 1=true :=
  by decide +kernel

private theorem names_2_0089 : ledger0089.coveredSlot ranks0089 2=true :=
  by decide +kernel

private theorem names_3_0089 : ledger0089.coveredSlot ranks0089 3=true :=
  by decide +kernel

private theorem names_4_0089 : ledger0089.coveredSlot ranks0089 4=true :=
  by decide +kernel

private theorem names_5_0089 : ledger0089.coveredSlot ranks0089 5=true :=
  by decide +kernel

private theorem names_6_0089 : ledger0089.coveredSlot ranks0089 6=true :=
  by decide +kernel

private theorem names_7_0089 : ledger0089.coveredSlot ranks0089 7=true :=
  by decide +kernel

private theorem checkedSlots0089 : ledger0089.slotChecks ranks0089=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0089.sortedSlot ranks0089 u && ledger0089.coveredSlot ranks0089 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0089,names_0_0089⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0089,names_1_0089⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0089,names_2_0089⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0089,names_3_0089⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0089,names_4_0089⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0089,names_5_0089⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0089,names_6_0089⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0089,names_7_0089⟩)

private theorem pair0_2_0089 : ledger0089.rawTestPair ranks0089 0 2=true :=
  by decide +kernel

private theorem pair0_3_0089 : ledger0089.rawTestPair ranks0089 0 3=true :=
  by decide +kernel

private theorem pair0_4_0089 : ledger0089.rawTestPair ranks0089 0 4=true :=
  by decide +kernel

private theorem pair0_5_0089 : ledger0089.rawTestPair ranks0089 0 5=true :=
  by decide +kernel

private theorem pair0_6_0089 : ledger0089.rawTestPair ranks0089 0 6=true :=
  by decide +kernel

private theorem pair0_7_0089 : ledger0089.rawTestPair ranks0089 0 7=true :=
  by decide +kernel

private theorem pairs0_0089 : (List.finRange 8).all (ledger0089.rawTestPair ranks0089 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0089.rawTestPair ranks0089 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0089 pair0_3_0089 pair0_4_0089 pair0_5_0089 pair0_6_0089 pair0_7_0089

private theorem pairs1_0089 : (List.finRange 8).all (ledger0089.rawTestPair ranks0089 1)=true :=
  by decide +kernel

private theorem pairs2_0089 : (List.finRange 8).all (ledger0089.rawTestPair ranks0089 2)=true :=
  by decide +kernel

private theorem pairs3_0089 : (List.finRange 8).all (ledger0089.rawTestPair ranks0089 3)=true :=
  by decide +kernel

private theorem pairs4_0089 : (List.finRange 8).all (ledger0089.rawTestPair ranks0089 4)=true :=
  by decide +kernel

private theorem pairs5_0089 : (List.finRange 8).all (ledger0089.rawTestPair ranks0089 5)=true :=
  by decide +kernel

private theorem pairs6_0089 : (List.finRange 8).all (ledger0089.rawTestPair ranks0089 6)=true :=
  by decide +kernel

private theorem pairs7_0089 : (List.finRange 8).all (ledger0089.rawTestPair ranks0089 7)=true :=
  by decide +kernel

private theorem tail_0_0089 : ledger0089.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0089 : ledger0089.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0089 : ledger0089.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0089 : ledger0089.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0089 : ledger0089.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0089 : ledger0089.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0089 : ledger0089.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0089 : ledger0089.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0089 : ledger0089.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0089 : ledger0089.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0089 : ledger0089.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0089 : ledger0089.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0089 : ledger0089.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0089 : ledger0089.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0089 : ledger0089.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0089 : ledger0089.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0089 : ledger0089.searchHeader ranks0089=true :=
  ledger0089.header_of_parts ranks0089 checkedSlots0089
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0089.rawTestPair ranks0089 u)) pairs0_0089 pairs1_0089 pairs2_0089 pairs3_0089 pairs4_0089 pairs5_0089 pairs6_0089 pairs7_0089)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0089.tailWindow) tail_0_0089 tail_1_0089 tail_2_0089 tail_3_0089 tail_4_0089 tail_5_0089 tail_6_0089 tail_7_0089 tail_8_0089 tail_9_0089 tail_10_0089 tail_11_0089 tail_12_0089 tail_13_0089 tail_14_0089 tail_15_0089)

theorem covered0089 : ledger0089.Certificate :=
  ledger0089.certificate_search ranks0089 checkedHeader0089 (by decide +kernel)

private theorem ordered_0_0094 : ledger0094.sortedSlot ranks0094 0=true :=
  by decide +kernel

private theorem ordered_1_0094 : ledger0094.sortedSlot ranks0094 1=true :=
  by decide +kernel

private theorem ordered_2_0094 : ledger0094.sortedSlot ranks0094 2=true :=
  by decide +kernel

private theorem ordered_3_0094 : ledger0094.sortedSlot ranks0094 3=true :=
  by decide +kernel

private theorem ordered_4_0094 : ledger0094.sortedSlot ranks0094 4=true :=
  by decide +kernel

private theorem ordered_5_0094 : ledger0094.sortedSlot ranks0094 5=true :=
  by decide +kernel

private theorem ordered_6_0094 : ledger0094.sortedSlot ranks0094 6=true :=
  by decide +kernel

private theorem ordered_7_0094 : ledger0094.sortedSlot ranks0094 7=true :=
  by decide +kernel

private theorem names_0_0094 : ledger0094.coveredSlot ranks0094 0=true :=
  by decide +kernel

private theorem names_1_0094 : ledger0094.coveredSlot ranks0094 1=true :=
  by decide +kernel

private theorem names_2_0094 : ledger0094.coveredSlot ranks0094 2=true :=
  by decide +kernel

private theorem names_3_0094 : ledger0094.coveredSlot ranks0094 3=true :=
  by decide +kernel

private theorem names_4_0094 : ledger0094.coveredSlot ranks0094 4=true :=
  by decide +kernel

private theorem names_5_0094 : ledger0094.coveredSlot ranks0094 5=true :=
  by decide +kernel

private theorem names_6_0094 : ledger0094.coveredSlot ranks0094 6=true :=
  by decide +kernel

private theorem names_7_0094 : ledger0094.coveredSlot ranks0094 7=true :=
  by decide +kernel

private theorem checkedSlots0094 : ledger0094.slotChecks ranks0094=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0094.sortedSlot ranks0094 u && ledger0094.coveredSlot ranks0094 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0094,names_0_0094⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0094,names_1_0094⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0094,names_2_0094⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0094,names_3_0094⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0094,names_4_0094⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0094,names_5_0094⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0094,names_6_0094⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0094,names_7_0094⟩)

private theorem pair0_4_0094 : ledger0094.rawTestPair ranks0094 0 4=true :=
  by decide +kernel

private theorem pairs0_0094 : (List.finRange 8).all (ledger0094.rawTestPair ranks0094 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0094.rawTestPair ranks0094 0)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair0_4_0094 (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pair1_4_0094 : ledger0094.rawTestPair ranks0094 1 4=true :=
  by decide +kernel

private theorem pairs1_0094 : (List.finRange 8).all (ledger0094.rawTestPair ranks0094 1)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0094.rawTestPair ranks0094 1)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair1_4_0094 (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pair2_4_0094 : ledger0094.rawTestPair ranks0094 2 4=true :=
  by decide +kernel

private theorem pairs2_0094 : (List.finRange 8).all (ledger0094.rawTestPair ranks0094 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0094.rawTestPair ranks0094 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_4_0094 (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pair3_4_0094 : ledger0094.rawTestPair ranks0094 3 4=true :=
  by decide +kernel

private theorem pairs3_0094 : (List.finRange 8).all (ledger0094.rawTestPair ranks0094 3)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0094.rawTestPair ranks0094 3)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair3_4_0094 (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pair4_5_0094 : ledger0094.rawTestPair ranks0094 4 5=true :=
  by decide +kernel

private theorem pair4_6_0094 : ledger0094.rawTestPair ranks0094 4 6=true :=
  by decide +kernel

private theorem pair4_7_0094 : ledger0094.rawTestPair ranks0094 4 7=true :=
  by decide +kernel

private theorem pairs4_0094 : (List.finRange 8).all (ledger0094.rawTestPair ranks0094 4)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0094.rawTestPair ranks0094 4)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair4_5_0094 pair4_6_0094 pair4_7_0094

private theorem pairs5_0094 : (List.finRange 8).all (ledger0094.rawTestPair ranks0094 5)=true :=
  by decide +kernel

private theorem pairs6_0094 : (List.finRange 8).all (ledger0094.rawTestPair ranks0094 6)=true :=
  by decide +kernel

private theorem pairs7_0094 : (List.finRange 8).all (ledger0094.rawTestPair ranks0094 7)=true :=
  by decide +kernel

private theorem tail_0_0094 : ledger0094.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0094 : ledger0094.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0094 : ledger0094.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0094 : ledger0094.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0094 : ledger0094.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0094 : ledger0094.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0094 : ledger0094.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0094 : ledger0094.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0094 : ledger0094.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0094 : ledger0094.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0094 : ledger0094.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0094 : ledger0094.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0094 : ledger0094.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0094 : ledger0094.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0094 : ledger0094.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0094 : ledger0094.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0094 : ledger0094.searchHeader ranks0094=true :=
  ledger0094.header_of_parts ranks0094 checkedSlots0094
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0094.rawTestPair ranks0094 u)) pairs0_0094 pairs1_0094 pairs2_0094 pairs3_0094 pairs4_0094 pairs5_0094 pairs6_0094 pairs7_0094)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0094.tailWindow) tail_0_0094 tail_1_0094 tail_2_0094 tail_3_0094 tail_4_0094 tail_5_0094 tail_6_0094 tail_7_0094 tail_8_0094 tail_9_0094 tail_10_0094 tail_11_0094 tail_12_0094 tail_13_0094 tail_14_0094 tail_15_0094)

theorem covered0094 : ledger0094.Certificate :=
  ledger0094.certificate_search ranks0094 checkedHeader0094 (by decide +kernel)

private theorem ordered_0_0092 : ledger0092.sortedSlot ranks0092 0=true :=
  by decide +kernel

private theorem ordered_1_0092 : ledger0092.sortedSlot ranks0092 1=true :=
  by decide +kernel

private theorem ordered_2_0092 : ledger0092.sortedSlot ranks0092 2=true :=
  by decide +kernel

private theorem ordered_3_0092 : ledger0092.sortedSlot ranks0092 3=true :=
  by decide +kernel

private theorem ordered_4_0092 : ledger0092.sortedSlot ranks0092 4=true :=
  by decide +kernel

private theorem ordered_5_0092 : ledger0092.sortedSlot ranks0092 5=true :=
  by decide +kernel

private theorem ordered_6_0092 : ledger0092.sortedSlot ranks0092 6=true :=
  by decide +kernel

private theorem ordered_7_0092 : ledger0092.sortedSlot ranks0092 7=true :=
  by decide +kernel

private theorem names_0_0092 : ledger0092.coveredSlot ranks0092 0=true :=
  by decide +kernel

private theorem names_1_0092 : ledger0092.coveredSlot ranks0092 1=true :=
  by decide +kernel

private theorem names_2_0092 : ledger0092.coveredSlot ranks0092 2=true :=
  by decide +kernel

private theorem names_3_0092 : ledger0092.coveredSlot ranks0092 3=true :=
  by decide +kernel

private theorem names_4_0092 : ledger0092.coveredSlot ranks0092 4=true :=
  by decide +kernel

private theorem names_5_0092 : ledger0092.coveredSlot ranks0092 5=true :=
  by decide +kernel

private theorem names_6_0092 : ledger0092.coveredSlot ranks0092 6=true :=
  by decide +kernel

private theorem names_7_0092 : ledger0092.coveredSlot ranks0092 7=true :=
  by decide +kernel

private theorem checkedSlots0092 : ledger0092.slotChecks ranks0092=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0092.sortedSlot ranks0092 u && ledger0092.coveredSlot ranks0092 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0092,names_0_0092⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0092,names_1_0092⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0092,names_2_0092⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0092,names_3_0092⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0092,names_4_0092⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0092,names_5_0092⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0092,names_6_0092⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0092,names_7_0092⟩)

private theorem pair0_2_0092 : ledger0092.rawTestPair ranks0092 0 2=true :=
  by decide +kernel

private theorem pairs0_0092 : (List.finRange 8).all (ledger0092.rawTestPair ranks0092 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0092.rawTestPair ranks0092 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0092 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0092 : (List.finRange 8).all (ledger0092.rawTestPair ranks0092 1)=true :=
  by decide +kernel

private theorem pair2_3_0092 : ledger0092.rawTestPair ranks0092 2 3=true :=
  by decide +kernel

private theorem pair2_4_0092 : ledger0092.rawTestPair ranks0092 2 4=true :=
  by decide +kernel

private theorem pair2_5_0092 : ledger0092.rawTestPair ranks0092 2 5=true :=
  by decide +kernel

private theorem pair2_6_0092 : ledger0092.rawTestPair ranks0092 2 6=true :=
  by decide +kernel

private theorem pair2_7_0092 : ledger0092.rawTestPair ranks0092 2 7=true :=
  by decide +kernel

private theorem pairs2_0092 : (List.finRange 8).all (ledger0092.rawTestPair ranks0092 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0092.rawTestPair ranks0092 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0092 pair2_4_0092 pair2_5_0092 pair2_6_0092 pair2_7_0092

private theorem pairs3_0092 : (List.finRange 8).all (ledger0092.rawTestPair ranks0092 3)=true :=
  by decide +kernel

private theorem pairs4_0092 : (List.finRange 8).all (ledger0092.rawTestPair ranks0092 4)=true :=
  by decide +kernel

private theorem pairs5_0092 : (List.finRange 8).all (ledger0092.rawTestPair ranks0092 5)=true :=
  by decide +kernel

private theorem pairs6_0092 : (List.finRange 8).all (ledger0092.rawTestPair ranks0092 6)=true :=
  by decide +kernel

private theorem pairs7_0092 : (List.finRange 8).all (ledger0092.rawTestPair ranks0092 7)=true :=
  by decide +kernel

private theorem tail_0_0092 : ledger0092.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0092 : ledger0092.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0092 : ledger0092.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0092 : ledger0092.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0092 : ledger0092.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0092 : ledger0092.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0092 : ledger0092.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0092 : ledger0092.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0092 : ledger0092.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0092 : ledger0092.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0092 : ledger0092.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0092 : ledger0092.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0092 : ledger0092.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0092 : ledger0092.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0092 : ledger0092.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0092 : ledger0092.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0092 : ledger0092.searchHeader ranks0092=true :=
  ledger0092.header_of_parts ranks0092 checkedSlots0092
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0092.rawTestPair ranks0092 u)) pairs0_0092 pairs1_0092 pairs2_0092 pairs3_0092 pairs4_0092 pairs5_0092 pairs6_0092 pairs7_0092)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0092.tailWindow) tail_0_0092 tail_1_0092 tail_2_0092 tail_3_0092 tail_4_0092 tail_5_0092 tail_6_0092 tail_7_0092 tail_8_0092 tail_9_0092 tail_10_0092 tail_11_0092 tail_12_0092 tail_13_0092 tail_14_0092 tail_15_0092)

theorem covered0092 : ledger0092.Certificate :=
  ledger0092.certificate_search ranks0092 checkedHeader0092 (by decide +kernel)

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0235 : ledger0235.sortedSlot ranks0235 0=true :=
  by decide +kernel

private theorem ordered_1_0235 : ledger0235.sortedSlot ranks0235 1=true :=
  by decide +kernel

private theorem ordered_2_0235 : ledger0235.sortedSlot ranks0235 2=true :=
  by decide +kernel

private theorem ordered_3_0235 : ledger0235.sortedSlot ranks0235 3=true :=
  by decide +kernel

private theorem ordered_4_0235 : ledger0235.sortedSlot ranks0235 4=true :=
  by decide +kernel

private theorem ordered_5_0235 : ledger0235.sortedSlot ranks0235 5=true :=
  by decide +kernel

private theorem ordered_6_0235 : ledger0235.sortedSlot ranks0235 6=true :=
  by decide +kernel

private theorem ordered_7_0235 : ledger0235.sortedSlot ranks0235 7=true :=
  by decide +kernel

private theorem names_0_0235 : ledger0235.coveredSlot ranks0235 0=true :=
  by decide +kernel

private theorem names_1_0235 : ledger0235.coveredSlot ranks0235 1=true :=
  by decide +kernel

private theorem names_2_0235 : ledger0235.coveredSlot ranks0235 2=true :=
  by decide +kernel

private theorem names_3_0235 : ledger0235.coveredSlot ranks0235 3=true :=
  by decide +kernel

private theorem names_4_0235 : ledger0235.coveredSlot ranks0235 4=true :=
  by decide +kernel

private theorem names_5_0235 : ledger0235.coveredSlot ranks0235 5=true :=
  by decide +kernel

private theorem names_6_0235 : ledger0235.coveredSlot ranks0235 6=true :=
  by decide +kernel

private theorem names_7_0235 : ledger0235.coveredSlot ranks0235 7=true :=
  by decide +kernel

private theorem checkedSlots0235 : ledger0235.slotChecks ranks0235=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0235.sortedSlot ranks0235 u && ledger0235.coveredSlot ranks0235 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0235,names_0_0235⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0235,names_1_0235⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0235,names_2_0235⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0235,names_3_0235⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0235,names_4_0235⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0235,names_5_0235⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0235,names_6_0235⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0235,names_7_0235⟩)

private theorem pairs0_0235 : (List.finRange 8).all (ledger0235.rawTestPair ranks0235 0)=true :=
  by decide +kernel

private theorem pairs1_0235 : (List.finRange 8).all (ledger0235.rawTestPair ranks0235 1)=true :=
  by decide +kernel

private theorem pairs2_0235 : (List.finRange 8).all (ledger0235.rawTestPair ranks0235 2)=true :=
  by decide +kernel

private theorem pairs3_0235 : (List.finRange 8).all (ledger0235.rawTestPair ranks0235 3)=true :=
  by decide +kernel

private theorem pairs4_0235 : (List.finRange 8).all (ledger0235.rawTestPair ranks0235 4)=true :=
  by decide +kernel

private theorem pairs5_0235 : (List.finRange 8).all (ledger0235.rawTestPair ranks0235 5)=true :=
  by decide +kernel

private theorem pairs6_0235 : (List.finRange 8).all (ledger0235.rawTestPair ranks0235 6)=true :=
  by decide +kernel

private theorem pairs7_0235 : (List.finRange 8).all (ledger0235.rawTestPair ranks0235 7)=true :=
  by decide +kernel

private theorem tail_0_0235 : ledger0235.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0235 : ledger0235.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0235 : ledger0235.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0235 : ledger0235.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0235 : ledger0235.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0235 : ledger0235.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0235 : ledger0235.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0235 : ledger0235.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0235 : ledger0235.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0235 : ledger0235.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0235 : ledger0235.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0235 : ledger0235.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0235 : ledger0235.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0235 : ledger0235.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0235 : ledger0235.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0235 : ledger0235.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0235 : ledger0235.searchHeader ranks0235=true :=
  ledger0235.header_of_parts ranks0235 checkedSlots0235
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0235.rawTestPair ranks0235 u)) pairs0_0235 pairs1_0235 pairs2_0235 pairs3_0235 pairs4_0235 pairs5_0235 pairs6_0235 pairs7_0235)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0235.tailWindow) tail_0_0235 tail_1_0235 tail_2_0235 tail_3_0235 tail_4_0235 tail_5_0235 tail_6_0235 tail_7_0235 tail_8_0235 tail_9_0235 tail_10_0235 tail_11_0235 tail_12_0235 tail_13_0235 tail_14_0235 tail_15_0235)

private def state0235_0000 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,0,3)],[0,2,3,6,7],708575232⟩

private theorem verified0235_0000 : state0235_0000.Tested ledger0235 ranks0235 :=
  by decide +kernel

private def state0235_0001 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,1,4)],[0,2,3,5,6,7],482476032⟩

private def saved0235_0001 : PriceSearch.Saved ledger0235 ranks0235 :=
  PriceSearch.Saved.insert state0235_0000 verified0235_0000 (
    PriceSearch.Saved.empty ledger0235 ranks0235)

private theorem verified0235_0001 : state0235_0001.Tested ledger0235 ranks0235 :=
  saved0235_0001.completes state0235_0001 (by decide +kernel)

private def state0235_0002 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,9)],[0,2,3,5,6,7],432340992⟩

private theorem verified0235_0002 : state0235_0002.Tested ledger0235 ranks0235 :=
  by decide +kernel

private def state0235_0003 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,1,6)],[0,2,3,5,6,7],429391872⟩

private theorem verified0235_0003 : state0235_0003.Tested ledger0235 ranks0235 :=
  by decide +kernel

private def state0235_0004 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,1,7)],[0,2,3,5,6,7],429391872⟩

private theorem verified0235_0004 : state0235_0004.Tested ledger0235 ranks0235 :=
  by decide +kernel

private def state0235_0005 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,1)],[0,2,3,4,5,6,7],248512512⟩

private def saved0235_0005 : PriceSearch.Saved ledger0235 ranks0235 :=
  PriceSearch.Saved.insert state0235_0001 verified0235_0001 (
    PriceSearch.Saved.insert state0235_0002 verified0235_0002 (
    PriceSearch.Saved.insert state0235_0003 verified0235_0003 (
    PriceSearch.Saved.insert state0235_0004 verified0235_0004 (
    PriceSearch.Saved.empty ledger0235 ranks0235))))

private theorem verified0235_0005 : state0235_0005.Tested ledger0235 ranks0235 :=
  saved0235_0005.completes state0235_0005 (by decide +kernel)

private def state0235_0006 : PriceSearch.SearchPosition := ledger0235.rootPosition

private def saved0235_0006 : PriceSearch.Saved ledger0235 ranks0235 :=
  PriceSearch.Saved.insert state0235_0005 verified0235_0005 (
    PriceSearch.Saved.empty ledger0235 ranks0235)

private theorem verified0235_0006 : state0235_0006.Tested ledger0235 ranks0235 :=
  saved0235_0006.completes state0235_0006 (by decide +kernel)

theorem covered0235 : ledger0235.Certificate :=
  ledger0235.certificate_search ranks0235 checkedHeader0235 verified0235_0006

end Levine.BookPair.PriceChecks
