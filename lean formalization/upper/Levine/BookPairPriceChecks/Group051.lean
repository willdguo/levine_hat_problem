import Levine.BookPairPriceData.Part081
import Levine.BookPairPriceRankData.Part081
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8263 : ledger8263.sortedSlot ranks8263 0=true :=
  by decide +kernel

private theorem ordered_1_8263 : ledger8263.sortedSlot ranks8263 1=true :=
  by decide +kernel

private theorem ordered_2_8263 : ledger8263.sortedSlot ranks8263 2=true :=
  by decide +kernel

private theorem ordered_3_8263 : ledger8263.sortedSlot ranks8263 3=true :=
  by decide +kernel

private theorem ordered_4_8263 : ledger8263.sortedSlot ranks8263 4=true :=
  by decide +kernel

private theorem ordered_5_8263 : ledger8263.sortedSlot ranks8263 5=true :=
  by decide +kernel

private theorem ordered_6_8263 : ledger8263.sortedSlot ranks8263 6=true :=
  by decide +kernel

private theorem ordered_7_8263 : ledger8263.sortedSlot ranks8263 7=true :=
  by decide +kernel

private theorem names_0_8263 : ledger8263.coveredSlot ranks8263 0=true :=
  by decide +kernel

private theorem names_1_8263 : ledger8263.coveredSlot ranks8263 1=true :=
  by decide +kernel

private theorem names_2_8263 : ledger8263.coveredSlot ranks8263 2=true :=
  by decide +kernel

private theorem names_3_8263 : ledger8263.coveredSlot ranks8263 3=true :=
  by decide +kernel

private theorem names_4_8263 : ledger8263.coveredSlot ranks8263 4=true :=
  by decide +kernel

private theorem names_5_8263 : ledger8263.coveredSlot ranks8263 5=true :=
  by decide +kernel

private theorem names_6_8263 : ledger8263.coveredSlot ranks8263 6=true :=
  by decide +kernel

private theorem names_7_8263 : ledger8263.coveredSlot ranks8263 7=true :=
  by decide +kernel

private theorem checkedSlots8263 : ledger8263.slotChecks ranks8263=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8263.sortedSlot ranks8263 u && ledger8263.coveredSlot ranks8263 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8263,names_0_8263⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8263,names_1_8263⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8263,names_2_8263⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8263,names_3_8263⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8263,names_4_8263⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8263,names_5_8263⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8263,names_6_8263⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8263,names_7_8263⟩)

private theorem pairs0_8263 : (List.finRange 8).all (ledger8263.rawTestPair ranks8263 0)=true :=
  by decide +kernel

private theorem pairs1_8263 : (List.finRange 8).all (ledger8263.rawTestPair ranks8263 1)=true :=
  by decide +kernel

private theorem pairs2_8263 : (List.finRange 8).all (ledger8263.rawTestPair ranks8263 2)=true :=
  by decide +kernel

private theorem pairs3_8263 : (List.finRange 8).all (ledger8263.rawTestPair ranks8263 3)=true :=
  by decide +kernel

private theorem pairs4_8263 : (List.finRange 8).all (ledger8263.rawTestPair ranks8263 4)=true :=
  by decide +kernel

private theorem pairs5_8263 : (List.finRange 8).all (ledger8263.rawTestPair ranks8263 5)=true :=
  by decide +kernel

private theorem pairs6_8263 : (List.finRange 8).all (ledger8263.rawTestPair ranks8263 6)=true :=
  by decide +kernel

private theorem pairs7_8263 : (List.finRange 8).all (ledger8263.rawTestPair ranks8263 7)=true :=
  by decide +kernel

private theorem tail_0_8263 : ledger8263.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8263 : ledger8263.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8263 : ledger8263.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8263 : ledger8263.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8263 : ledger8263.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8263 : ledger8263.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8263 : ledger8263.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8263 : ledger8263.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8263 : ledger8263.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8263 : ledger8263.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8263 : ledger8263.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8263 : ledger8263.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8263 : ledger8263.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8263 : ledger8263.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8263 : ledger8263.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8263 : ledger8263.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8263 : ledger8263.searchHeader ranks8263=true :=
  ledger8263.header_of_parts ranks8263 checkedSlots8263
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8263.rawTestPair ranks8263 u)) pairs0_8263 pairs1_8263 pairs2_8263 pairs3_8263 pairs4_8263 pairs5_8263 pairs6_8263 pairs7_8263)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8263.tailWindow) tail_0_8263 tail_1_8263 tail_2_8263 tail_3_8263 tail_4_8263 tail_5_8263 tail_6_8263 tail_7_8263 tail_8_8263 tail_9_8263 tail_10_8263 tail_11_8263 tail_12_8263 tail_13_8263 tail_14_8263 tail_15_8263)

theorem covered8263 : ledger8263.Certificate :=
  ledger8263.certificate_search ranks8263 checkedHeader8263 (by decide +kernel)

private theorem ordered_0_8253 : ledger8253.sortedSlot ranks8253 0=true :=
  by decide +kernel

private theorem ordered_1_8253 : ledger8253.sortedSlot ranks8253 1=true :=
  by decide +kernel

private theorem ordered_2_8253 : ledger8253.sortedSlot ranks8253 2=true :=
  by decide +kernel

private theorem ordered_3_8253 : ledger8253.sortedSlot ranks8253 3=true :=
  by decide +kernel

private theorem ordered_4_8253 : ledger8253.sortedSlot ranks8253 4=true :=
  by decide +kernel

private theorem ordered_5_8253 : ledger8253.sortedSlot ranks8253 5=true :=
  by decide +kernel

private theorem ordered_6_8253 : ledger8253.sortedSlot ranks8253 6=true :=
  by decide +kernel

private theorem ordered_7_8253 : ledger8253.sortedSlot ranks8253 7=true :=
  by decide +kernel

private theorem names_0_8253 : ledger8253.coveredSlot ranks8253 0=true :=
  by decide +kernel

private theorem names_1_8253 : ledger8253.coveredSlot ranks8253 1=true :=
  by decide +kernel

private theorem names_2_8253 : ledger8253.coveredSlot ranks8253 2=true :=
  by decide +kernel

private theorem names_3_8253 : ledger8253.coveredSlot ranks8253 3=true :=
  by decide +kernel

private theorem names_4_8253 : ledger8253.coveredSlot ranks8253 4=true :=
  by decide +kernel

private theorem names_5_8253 : ledger8253.coveredSlot ranks8253 5=true :=
  by decide +kernel

private theorem names_6_8253 : ledger8253.coveredSlot ranks8253 6=true :=
  by decide +kernel

private theorem names_7_8253 : ledger8253.coveredSlot ranks8253 7=true :=
  by decide +kernel

private theorem checkedSlots8253 : ledger8253.slotChecks ranks8253=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8253.sortedSlot ranks8253 u && ledger8253.coveredSlot ranks8253 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8253,names_0_8253⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8253,names_1_8253⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8253,names_2_8253⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8253,names_3_8253⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8253,names_4_8253⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8253,names_5_8253⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8253,names_6_8253⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8253,names_7_8253⟩)

private theorem pairs0_8253 : (List.finRange 8).all (ledger8253.rawTestPair ranks8253 0)=true :=
  by decide +kernel

private theorem pairs1_8253 : (List.finRange 8).all (ledger8253.rawTestPair ranks8253 1)=true :=
  by decide +kernel

private theorem pairs2_8253 : (List.finRange 8).all (ledger8253.rawTestPair ranks8253 2)=true :=
  by decide +kernel

private theorem pairs3_8253 : (List.finRange 8).all (ledger8253.rawTestPair ranks8253 3)=true :=
  by decide +kernel

private theorem pairs4_8253 : (List.finRange 8).all (ledger8253.rawTestPair ranks8253 4)=true :=
  by decide +kernel

private theorem pairs5_8253 : (List.finRange 8).all (ledger8253.rawTestPair ranks8253 5)=true :=
  by decide +kernel

private theorem pairs6_8253 : (List.finRange 8).all (ledger8253.rawTestPair ranks8253 6)=true :=
  by decide +kernel

private theorem pairs7_8253 : (List.finRange 8).all (ledger8253.rawTestPair ranks8253 7)=true :=
  by decide +kernel

private theorem tail_0_8253 : ledger8253.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8253 : ledger8253.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8253 : ledger8253.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8253 : ledger8253.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8253 : ledger8253.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8253 : ledger8253.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8253 : ledger8253.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8253 : ledger8253.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8253 : ledger8253.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8253 : ledger8253.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8253 : ledger8253.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8253 : ledger8253.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8253 : ledger8253.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8253 : ledger8253.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8253 : ledger8253.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8253 : ledger8253.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8253 : ledger8253.searchHeader ranks8253=true :=
  ledger8253.header_of_parts ranks8253 checkedSlots8253
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8253.rawTestPair ranks8253 u)) pairs0_8253 pairs1_8253 pairs2_8253 pairs3_8253 pairs4_8253 pairs5_8253 pairs6_8253 pairs7_8253)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8253.tailWindow) tail_0_8253 tail_1_8253 tail_2_8253 tail_3_8253 tail_4_8253 tail_5_8253 tail_6_8253 tail_7_8253 tail_8_8253 tail_9_8253 tail_10_8253 tail_11_8253 tail_12_8253 tail_13_8253 tail_14_8253 tail_15_8253)

theorem covered8253 : ledger8253.Certificate :=
  ledger8253.certificate_search ranks8253 checkedHeader8253 (by decide +kernel)

private theorem ordered_0_8252 : ledger8252.sortedSlot ranks8252 0=true :=
  by decide +kernel

private theorem ordered_1_8252 : ledger8252.sortedSlot ranks8252 1=true :=
  by decide +kernel

private theorem ordered_2_8252 : ledger8252.sortedSlot ranks8252 2=true :=
  by decide +kernel

private theorem ordered_3_8252 : ledger8252.sortedSlot ranks8252 3=true :=
  by decide +kernel

private theorem ordered_4_8252 : ledger8252.sortedSlot ranks8252 4=true :=
  by decide +kernel

private theorem ordered_5_8252 : ledger8252.sortedSlot ranks8252 5=true :=
  by decide +kernel

private theorem ordered_6_8252 : ledger8252.sortedSlot ranks8252 6=true :=
  by decide +kernel

private theorem ordered_7_8252 : ledger8252.sortedSlot ranks8252 7=true :=
  by decide +kernel

private theorem names_0_8252 : ledger8252.coveredSlot ranks8252 0=true :=
  by decide +kernel

private theorem names_1_8252 : ledger8252.coveredSlot ranks8252 1=true :=
  by decide +kernel

private theorem names_2_8252 : ledger8252.coveredSlot ranks8252 2=true :=
  by decide +kernel

private theorem names_3_8252 : ledger8252.coveredSlot ranks8252 3=true :=
  by decide +kernel

private theorem names_4_8252 : ledger8252.coveredSlot ranks8252 4=true :=
  by decide +kernel

private theorem names_5_8252 : ledger8252.coveredSlot ranks8252 5=true :=
  by decide +kernel

private theorem names_6_8252 : ledger8252.coveredSlot ranks8252 6=true :=
  by decide +kernel

private theorem names_7_8252 : ledger8252.coveredSlot ranks8252 7=true :=
  by decide +kernel

private theorem checkedSlots8252 : ledger8252.slotChecks ranks8252=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8252.sortedSlot ranks8252 u && ledger8252.coveredSlot ranks8252 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8252,names_0_8252⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8252,names_1_8252⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8252,names_2_8252⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8252,names_3_8252⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8252,names_4_8252⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8252,names_5_8252⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8252,names_6_8252⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8252,names_7_8252⟩)

private theorem pairs0_8252 : (List.finRange 8).all (ledger8252.rawTestPair ranks8252 0)=true :=
  by decide +kernel

private theorem pairs1_8252 : (List.finRange 8).all (ledger8252.rawTestPair ranks8252 1)=true :=
  by decide +kernel

private theorem pairs2_8252 : (List.finRange 8).all (ledger8252.rawTestPair ranks8252 2)=true :=
  by decide +kernel

private theorem pairs3_8252 : (List.finRange 8).all (ledger8252.rawTestPair ranks8252 3)=true :=
  by decide +kernel

private theorem pairs4_8252 : (List.finRange 8).all (ledger8252.rawTestPair ranks8252 4)=true :=
  by decide +kernel

private theorem pairs5_8252 : (List.finRange 8).all (ledger8252.rawTestPair ranks8252 5)=true :=
  by decide +kernel

private theorem pairs6_8252 : (List.finRange 8).all (ledger8252.rawTestPair ranks8252 6)=true :=
  by decide +kernel

private theorem pairs7_8252 : (List.finRange 8).all (ledger8252.rawTestPair ranks8252 7)=true :=
  by decide +kernel

private theorem tail_0_8252 : ledger8252.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8252 : ledger8252.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8252 : ledger8252.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8252 : ledger8252.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8252 : ledger8252.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8252 : ledger8252.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8252 : ledger8252.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8252 : ledger8252.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8252 : ledger8252.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8252 : ledger8252.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8252 : ledger8252.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8252 : ledger8252.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8252 : ledger8252.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8252 : ledger8252.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8252 : ledger8252.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8252 : ledger8252.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8252 : ledger8252.searchHeader ranks8252=true :=
  ledger8252.header_of_parts ranks8252 checkedSlots8252
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8252.rawTestPair ranks8252 u)) pairs0_8252 pairs1_8252 pairs2_8252 pairs3_8252 pairs4_8252 pairs5_8252 pairs6_8252 pairs7_8252)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8252.tailWindow) tail_0_8252 tail_1_8252 tail_2_8252 tail_3_8252 tail_4_8252 tail_5_8252 tail_6_8252 tail_7_8252 tail_8_8252 tail_9_8252 tail_10_8252 tail_11_8252 tail_12_8252 tail_13_8252 tail_14_8252 tail_15_8252)

theorem covered8252 : ledger8252.Certificate :=
  ledger8252.certificate_search ranks8252 checkedHeader8252 (by decide +kernel)

private theorem ordered_0_8249 : ledger8249.sortedSlot ranks8249 0=true :=
  by decide +kernel

private theorem ordered_1_8249 : ledger8249.sortedSlot ranks8249 1=true :=
  by decide +kernel

private theorem ordered_2_8249 : ledger8249.sortedSlot ranks8249 2=true :=
  by decide +kernel

private theorem ordered_3_8249 : ledger8249.sortedSlot ranks8249 3=true :=
  by decide +kernel

private theorem ordered_4_8249 : ledger8249.sortedSlot ranks8249 4=true :=
  by decide +kernel

private theorem ordered_5_8249 : ledger8249.sortedSlot ranks8249 5=true :=
  by decide +kernel

private theorem ordered_6_8249 : ledger8249.sortedSlot ranks8249 6=true :=
  by decide +kernel

private theorem ordered_7_8249 : ledger8249.sortedSlot ranks8249 7=true :=
  by decide +kernel

private theorem names_0_8249 : ledger8249.coveredSlot ranks8249 0=true :=
  by decide +kernel

private theorem names_1_8249 : ledger8249.coveredSlot ranks8249 1=true :=
  by decide +kernel

private theorem names_2_8249 : ledger8249.coveredSlot ranks8249 2=true :=
  by decide +kernel

private theorem names_3_8249 : ledger8249.coveredSlot ranks8249 3=true :=
  by decide +kernel

private theorem names_4_8249 : ledger8249.coveredSlot ranks8249 4=true :=
  by decide +kernel

private theorem names_5_8249 : ledger8249.coveredSlot ranks8249 5=true :=
  by decide +kernel

private theorem names_6_8249 : ledger8249.coveredSlot ranks8249 6=true :=
  by decide +kernel

private theorem names_7_8249 : ledger8249.coveredSlot ranks8249 7=true :=
  by decide +kernel

private theorem checkedSlots8249 : ledger8249.slotChecks ranks8249=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8249.sortedSlot ranks8249 u && ledger8249.coveredSlot ranks8249 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8249,names_0_8249⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8249,names_1_8249⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8249,names_2_8249⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8249,names_3_8249⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8249,names_4_8249⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8249,names_5_8249⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8249,names_6_8249⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8249,names_7_8249⟩)

private theorem pairs0_8249 : (List.finRange 8).all (ledger8249.rawTestPair ranks8249 0)=true :=
  by decide +kernel

private theorem pairs1_8249 : (List.finRange 8).all (ledger8249.rawTestPair ranks8249 1)=true :=
  by decide +kernel

private theorem pairs2_8249 : (List.finRange 8).all (ledger8249.rawTestPair ranks8249 2)=true :=
  by decide +kernel

private theorem pairs3_8249 : (List.finRange 8).all (ledger8249.rawTestPair ranks8249 3)=true :=
  by decide +kernel

private theorem pairs4_8249 : (List.finRange 8).all (ledger8249.rawTestPair ranks8249 4)=true :=
  by decide +kernel

private theorem pairs5_8249 : (List.finRange 8).all (ledger8249.rawTestPair ranks8249 5)=true :=
  by decide +kernel

private theorem pairs6_8249 : (List.finRange 8).all (ledger8249.rawTestPair ranks8249 6)=true :=
  by decide +kernel

private theorem pairs7_8249 : (List.finRange 8).all (ledger8249.rawTestPair ranks8249 7)=true :=
  by decide +kernel

private theorem tail_0_8249 : ledger8249.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8249 : ledger8249.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8249 : ledger8249.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8249 : ledger8249.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8249 : ledger8249.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8249 : ledger8249.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8249 : ledger8249.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8249 : ledger8249.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8249 : ledger8249.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8249 : ledger8249.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8249 : ledger8249.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8249 : ledger8249.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8249 : ledger8249.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8249 : ledger8249.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8249 : ledger8249.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8249 : ledger8249.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8249 : ledger8249.searchHeader ranks8249=true :=
  ledger8249.header_of_parts ranks8249 checkedSlots8249
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8249.rawTestPair ranks8249 u)) pairs0_8249 pairs1_8249 pairs2_8249 pairs3_8249 pairs4_8249 pairs5_8249 pairs6_8249 pairs7_8249)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8249.tailWindow) tail_0_8249 tail_1_8249 tail_2_8249 tail_3_8249 tail_4_8249 tail_5_8249 tail_6_8249 tail_7_8249 tail_8_8249 tail_9_8249 tail_10_8249 tail_11_8249 tail_12_8249 tail_13_8249 tail_14_8249 tail_15_8249)

theorem covered8249 : ledger8249.Certificate :=
  ledger8249.certificate_search ranks8249 checkedHeader8249 (by decide +kernel)

private theorem ordered_0_8256 : ledger8256.sortedSlot ranks8256 0=true :=
  by decide +kernel

private theorem ordered_1_8256 : ledger8256.sortedSlot ranks8256 1=true :=
  by decide +kernel

private theorem ordered_2_8256 : ledger8256.sortedSlot ranks8256 2=true :=
  by decide +kernel

private theorem ordered_3_8256 : ledger8256.sortedSlot ranks8256 3=true :=
  by decide +kernel

private theorem ordered_4_8256 : ledger8256.sortedSlot ranks8256 4=true :=
  by decide +kernel

private theorem ordered_5_8256 : ledger8256.sortedSlot ranks8256 5=true :=
  by decide +kernel

private theorem ordered_6_8256 : ledger8256.sortedSlot ranks8256 6=true :=
  by decide +kernel

private theorem ordered_7_8256 : ledger8256.sortedSlot ranks8256 7=true :=
  by decide +kernel

private theorem names_0_8256 : ledger8256.coveredSlot ranks8256 0=true :=
  by decide +kernel

private theorem names_1_8256 : ledger8256.coveredSlot ranks8256 1=true :=
  by decide +kernel

private theorem names_2_8256 : ledger8256.coveredSlot ranks8256 2=true :=
  by decide +kernel

private theorem names_3_8256 : ledger8256.coveredSlot ranks8256 3=true :=
  by decide +kernel

private theorem names_4_8256 : ledger8256.coveredSlot ranks8256 4=true :=
  by decide +kernel

private theorem names_5_8256 : ledger8256.coveredSlot ranks8256 5=true :=
  by decide +kernel

private theorem names_6_8256 : ledger8256.coveredSlot ranks8256 6=true :=
  by decide +kernel

private theorem names_7_8256 : ledger8256.coveredSlot ranks8256 7=true :=
  by decide +kernel

private theorem checkedSlots8256 : ledger8256.slotChecks ranks8256=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8256.sortedSlot ranks8256 u && ledger8256.coveredSlot ranks8256 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8256,names_0_8256⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8256,names_1_8256⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8256,names_2_8256⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8256,names_3_8256⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8256,names_4_8256⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8256,names_5_8256⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8256,names_6_8256⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8256,names_7_8256⟩)

private theorem pairs0_8256 : (List.finRange 8).all (ledger8256.rawTestPair ranks8256 0)=true :=
  by decide +kernel

private theorem pairs1_8256 : (List.finRange 8).all (ledger8256.rawTestPair ranks8256 1)=true :=
  by decide +kernel

private theorem pairs2_8256 : (List.finRange 8).all (ledger8256.rawTestPair ranks8256 2)=true :=
  by decide +kernel

private theorem pairs3_8256 : (List.finRange 8).all (ledger8256.rawTestPair ranks8256 3)=true :=
  by decide +kernel

private theorem pairs4_8256 : (List.finRange 8).all (ledger8256.rawTestPair ranks8256 4)=true :=
  by decide +kernel

private theorem pairs5_8256 : (List.finRange 8).all (ledger8256.rawTestPair ranks8256 5)=true :=
  by decide +kernel

private theorem pairs6_8256 : (List.finRange 8).all (ledger8256.rawTestPair ranks8256 6)=true :=
  by decide +kernel

private theorem pairs7_8256 : (List.finRange 8).all (ledger8256.rawTestPair ranks8256 7)=true :=
  by decide +kernel

private theorem tail_0_8256 : ledger8256.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8256 : ledger8256.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8256 : ledger8256.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8256 : ledger8256.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8256 : ledger8256.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8256 : ledger8256.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8256 : ledger8256.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8256 : ledger8256.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8256 : ledger8256.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8256 : ledger8256.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8256 : ledger8256.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8256 : ledger8256.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8256 : ledger8256.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8256 : ledger8256.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8256 : ledger8256.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8256 : ledger8256.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8256 : ledger8256.searchHeader ranks8256=true :=
  ledger8256.header_of_parts ranks8256 checkedSlots8256
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8256.rawTestPair ranks8256 u)) pairs0_8256 pairs1_8256 pairs2_8256 pairs3_8256 pairs4_8256 pairs5_8256 pairs6_8256 pairs7_8256)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8256.tailWindow) tail_0_8256 tail_1_8256 tail_2_8256 tail_3_8256 tail_4_8256 tail_5_8256 tail_6_8256 tail_7_8256 tail_8_8256 tail_9_8256 tail_10_8256 tail_11_8256 tail_12_8256 tail_13_8256 tail_14_8256 tail_15_8256)

theorem covered8256 : ledger8256.Certificate :=
  ledger8256.certificate_search ranks8256 checkedHeader8256 (by decide +kernel)

private theorem ordered_0_8250 : ledger8250.sortedSlot ranks8250 0=true :=
  by decide +kernel

private theorem ordered_1_8250 : ledger8250.sortedSlot ranks8250 1=true :=
  by decide +kernel

private theorem ordered_2_8250 : ledger8250.sortedSlot ranks8250 2=true :=
  by decide +kernel

private theorem ordered_3_8250 : ledger8250.sortedSlot ranks8250 3=true :=
  by decide +kernel

private theorem ordered_4_8250 : ledger8250.sortedSlot ranks8250 4=true :=
  by decide +kernel

private theorem ordered_5_8250 : ledger8250.sortedSlot ranks8250 5=true :=
  by decide +kernel

private theorem ordered_6_8250 : ledger8250.sortedSlot ranks8250 6=true :=
  by decide +kernel

private theorem ordered_7_8250 : ledger8250.sortedSlot ranks8250 7=true :=
  by decide +kernel

private theorem names_0_8250 : ledger8250.coveredSlot ranks8250 0=true :=
  by decide +kernel

private theorem names_1_8250 : ledger8250.coveredSlot ranks8250 1=true :=
  by decide +kernel

private theorem names_2_8250 : ledger8250.coveredSlot ranks8250 2=true :=
  by decide +kernel

private theorem names_3_8250 : ledger8250.coveredSlot ranks8250 3=true :=
  by decide +kernel

private theorem names_4_8250 : ledger8250.coveredSlot ranks8250 4=true :=
  by decide +kernel

private theorem names_5_8250 : ledger8250.coveredSlot ranks8250 5=true :=
  by decide +kernel

private theorem names_6_8250 : ledger8250.coveredSlot ranks8250 6=true :=
  by decide +kernel

private theorem names_7_8250 : ledger8250.coveredSlot ranks8250 7=true :=
  by decide +kernel

private theorem checkedSlots8250 : ledger8250.slotChecks ranks8250=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8250.sortedSlot ranks8250 u && ledger8250.coveredSlot ranks8250 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8250,names_0_8250⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8250,names_1_8250⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8250,names_2_8250⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8250,names_3_8250⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8250,names_4_8250⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8250,names_5_8250⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8250,names_6_8250⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8250,names_7_8250⟩)

private theorem pair0_1_8250 : ledger8250.rawTestPair ranks8250 0 1=true :=
  by decide +kernel

private theorem pair0_2_8250 : ledger8250.rawTestPair ranks8250 0 2=true :=
  by decide +kernel

private theorem pair0_5_8250 : ledger8250.rawTestPair ranks8250 0 5=true :=
  by decide +kernel

private theorem pairs0_8250 : (List.finRange 8).all (ledger8250.rawTestPair ranks8250 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8250.rawTestPair ranks8250 0)
    (by decide +kernel) pair0_1_8250 pair0_2_8250 (by decide +kernel) (by decide +kernel) pair0_5_8250 (by decide +kernel) (by decide +kernel)

private theorem pairs1_8250 : (List.finRange 8).all (ledger8250.rawTestPair ranks8250 1)=true :=
  by decide +kernel

private theorem pairs2_8250 : (List.finRange 8).all (ledger8250.rawTestPair ranks8250 2)=true :=
  by decide +kernel

private theorem pairs3_8250 : (List.finRange 8).all (ledger8250.rawTestPair ranks8250 3)=true :=
  by decide +kernel

private theorem pairs4_8250 : (List.finRange 8).all (ledger8250.rawTestPair ranks8250 4)=true :=
  by decide +kernel

private theorem pairs5_8250 : (List.finRange 8).all (ledger8250.rawTestPair ranks8250 5)=true :=
  by decide +kernel

private theorem pairs6_8250 : (List.finRange 8).all (ledger8250.rawTestPair ranks8250 6)=true :=
  by decide +kernel

private theorem pairs7_8250 : (List.finRange 8).all (ledger8250.rawTestPair ranks8250 7)=true :=
  by decide +kernel

private theorem tail_0_8250 : ledger8250.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8250 : ledger8250.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8250 : ledger8250.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8250 : ledger8250.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8250 : ledger8250.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8250 : ledger8250.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8250 : ledger8250.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8250 : ledger8250.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8250 : ledger8250.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8250 : ledger8250.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8250 : ledger8250.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8250 : ledger8250.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8250 : ledger8250.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8250 : ledger8250.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8250 : ledger8250.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8250 : ledger8250.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8250 : ledger8250.searchHeader ranks8250=true :=
  ledger8250.header_of_parts ranks8250 checkedSlots8250
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8250.rawTestPair ranks8250 u)) pairs0_8250 pairs1_8250 pairs2_8250 pairs3_8250 pairs4_8250 pairs5_8250 pairs6_8250 pairs7_8250)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8250.tailWindow) tail_0_8250 tail_1_8250 tail_2_8250 tail_3_8250 tail_4_8250 tail_5_8250 tail_6_8250 tail_7_8250 tail_8_8250 tail_9_8250 tail_10_8250 tail_11_8250 tail_12_8250 tail_13_8250 tail_14_8250 tail_15_8250)

theorem covered8250 : ledger8250.Certificate :=
  ledger8250.certificate_search ranks8250 checkedHeader8250 (by decide +kernel)

private theorem ordered_0_8255 : ledger8255.sortedSlot ranks8255 0=true :=
  by decide +kernel

private theorem ordered_1_8255 : ledger8255.sortedSlot ranks8255 1=true :=
  by decide +kernel

private theorem ordered_2_8255 : ledger8255.sortedSlot ranks8255 2=true :=
  by decide +kernel

private theorem ordered_3_8255 : ledger8255.sortedSlot ranks8255 3=true :=
  by decide +kernel

private theorem ordered_4_8255 : ledger8255.sortedSlot ranks8255 4=true :=
  by decide +kernel

private theorem ordered_5_8255 : ledger8255.sortedSlot ranks8255 5=true :=
  by decide +kernel

private theorem ordered_6_8255 : ledger8255.sortedSlot ranks8255 6=true :=
  by decide +kernel

private theorem ordered_7_8255 : ledger8255.sortedSlot ranks8255 7=true :=
  by decide +kernel

private theorem names_0_8255 : ledger8255.coveredSlot ranks8255 0=true :=
  by decide +kernel

private theorem names_1_8255 : ledger8255.coveredSlot ranks8255 1=true :=
  by decide +kernel

private theorem names_2_8255 : ledger8255.coveredSlot ranks8255 2=true :=
  by decide +kernel

private theorem names_3_8255 : ledger8255.coveredSlot ranks8255 3=true :=
  by decide +kernel

private theorem names_4_8255 : ledger8255.coveredSlot ranks8255 4=true :=
  by decide +kernel

private theorem names_5_8255 : ledger8255.coveredSlot ranks8255 5=true :=
  by decide +kernel

private theorem names_6_8255 : ledger8255.coveredSlot ranks8255 6=true :=
  by decide +kernel

private theorem names_7_8255 : ledger8255.coveredSlot ranks8255 7=true :=
  by decide +kernel

private theorem checkedSlots8255 : ledger8255.slotChecks ranks8255=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8255.sortedSlot ranks8255 u && ledger8255.coveredSlot ranks8255 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8255,names_0_8255⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8255,names_1_8255⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8255,names_2_8255⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8255,names_3_8255⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8255,names_4_8255⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8255,names_5_8255⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8255,names_6_8255⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8255,names_7_8255⟩)

private theorem pair0_2_8255 : ledger8255.rawTestPair ranks8255 0 2=true :=
  by decide +kernel

private theorem pair0_3_8255 : ledger8255.rawTestPair ranks8255 0 3=true :=
  by decide +kernel

private theorem pair0_5_8255 : ledger8255.rawTestPair ranks8255 0 5=true :=
  by decide +kernel

private theorem pairs0_8255 : (List.finRange 8).all (ledger8255.rawTestPair ranks8255 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8255.rawTestPair ranks8255 0)
    (by decide +kernel) (by decide +kernel) pair0_2_8255 pair0_3_8255 (by decide +kernel) pair0_5_8255 (by decide +kernel) (by decide +kernel)

private theorem pairs1_8255 : (List.finRange 8).all (ledger8255.rawTestPair ranks8255 1)=true :=
  by decide +kernel

private theorem pairs2_8255 : (List.finRange 8).all (ledger8255.rawTestPair ranks8255 2)=true :=
  by decide +kernel

private theorem pairs3_8255 : (List.finRange 8).all (ledger8255.rawTestPair ranks8255 3)=true :=
  by decide +kernel

private theorem pairs4_8255 : (List.finRange 8).all (ledger8255.rawTestPair ranks8255 4)=true :=
  by decide +kernel

private theorem pairs5_8255 : (List.finRange 8).all (ledger8255.rawTestPair ranks8255 5)=true :=
  by decide +kernel

private theorem pairs6_8255 : (List.finRange 8).all (ledger8255.rawTestPair ranks8255 6)=true :=
  by decide +kernel

private theorem pairs7_8255 : (List.finRange 8).all (ledger8255.rawTestPair ranks8255 7)=true :=
  by decide +kernel

private theorem tail_0_8255 : ledger8255.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8255 : ledger8255.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8255 : ledger8255.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8255 : ledger8255.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8255 : ledger8255.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8255 : ledger8255.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8255 : ledger8255.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8255 : ledger8255.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8255 : ledger8255.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8255 : ledger8255.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8255 : ledger8255.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8255 : ledger8255.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8255 : ledger8255.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8255 : ledger8255.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8255 : ledger8255.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8255 : ledger8255.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8255 : ledger8255.searchHeader ranks8255=true :=
  ledger8255.header_of_parts ranks8255 checkedSlots8255
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8255.rawTestPair ranks8255 u)) pairs0_8255 pairs1_8255 pairs2_8255 pairs3_8255 pairs4_8255 pairs5_8255 pairs6_8255 pairs7_8255)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8255.tailWindow) tail_0_8255 tail_1_8255 tail_2_8255 tail_3_8255 tail_4_8255 tail_5_8255 tail_6_8255 tail_7_8255 tail_8_8255 tail_9_8255 tail_10_8255 tail_11_8255 tail_12_8255 tail_13_8255 tail_14_8255 tail_15_8255)

theorem covered8255 : ledger8255.Certificate :=
  ledger8255.certificate_search ranks8255 checkedHeader8255 (by decide +kernel)

private theorem ordered_0_8254 : ledger8254.sortedSlot ranks8254 0=true :=
  by decide +kernel

private theorem ordered_1_8254 : ledger8254.sortedSlot ranks8254 1=true :=
  by decide +kernel

private theorem ordered_2_8254 : ledger8254.sortedSlot ranks8254 2=true :=
  by decide +kernel

private theorem ordered_3_8254 : ledger8254.sortedSlot ranks8254 3=true :=
  by decide +kernel

private theorem ordered_4_8254 : ledger8254.sortedSlot ranks8254 4=true :=
  by decide +kernel

private theorem ordered_5_8254 : ledger8254.sortedSlot ranks8254 5=true :=
  by decide +kernel

private theorem ordered_6_8254 : ledger8254.sortedSlot ranks8254 6=true :=
  by decide +kernel

private theorem ordered_7_8254 : ledger8254.sortedSlot ranks8254 7=true :=
  by decide +kernel

private theorem names_0_8254 : ledger8254.coveredSlot ranks8254 0=true :=
  by decide +kernel

private theorem names_1_8254 : ledger8254.coveredSlot ranks8254 1=true :=
  by decide +kernel

private theorem names_2_8254 : ledger8254.coveredSlot ranks8254 2=true :=
  by decide +kernel

private theorem names_3_8254 : ledger8254.coveredSlot ranks8254 3=true :=
  by decide +kernel

private theorem names_4_8254 : ledger8254.coveredSlot ranks8254 4=true :=
  by decide +kernel

private theorem names_5_8254 : ledger8254.coveredSlot ranks8254 5=true :=
  by decide +kernel

private theorem names_6_8254 : ledger8254.coveredSlot ranks8254 6=true :=
  by decide +kernel

private theorem names_7_8254 : ledger8254.coveredSlot ranks8254 7=true :=
  by decide +kernel

private theorem checkedSlots8254 : ledger8254.slotChecks ranks8254=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8254.sortedSlot ranks8254 u && ledger8254.coveredSlot ranks8254 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8254,names_0_8254⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8254,names_1_8254⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8254,names_2_8254⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8254,names_3_8254⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8254,names_4_8254⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8254,names_5_8254⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8254,names_6_8254⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8254,names_7_8254⟩)

private theorem pair0_1_8254 : ledger8254.rawTestPair ranks8254 0 1=true :=
  by decide +kernel

private theorem pair0_3_8254 : ledger8254.rawTestPair ranks8254 0 3=true :=
  by decide +kernel

private theorem pair0_4_8254 : ledger8254.rawTestPair ranks8254 0 4=true :=
  by decide +kernel

private theorem pair0_5_8254 : ledger8254.rawTestPair ranks8254 0 5=true :=
  by decide +kernel

private theorem pair0_6_8254 : ledger8254.rawTestPair ranks8254 0 6=true :=
  by decide +kernel

private theorem pair0_7_8254 : ledger8254.rawTestPair ranks8254 0 7=true :=
  by decide +kernel

private theorem pairs0_8254 : (List.finRange 8).all (ledger8254.rawTestPair ranks8254 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8254.rawTestPair ranks8254 0)
    (by decide +kernel) pair0_1_8254 (by decide +kernel) pair0_3_8254 pair0_4_8254 pair0_5_8254 pair0_6_8254 pair0_7_8254

private theorem pairs1_8254 : (List.finRange 8).all (ledger8254.rawTestPair ranks8254 1)=true :=
  by decide +kernel

private theorem pairs2_8254 : (List.finRange 8).all (ledger8254.rawTestPair ranks8254 2)=true :=
  by decide +kernel

private theorem pairs3_8254 : (List.finRange 8).all (ledger8254.rawTestPair ranks8254 3)=true :=
  by decide +kernel

private theorem pairs4_8254 : (List.finRange 8).all (ledger8254.rawTestPair ranks8254 4)=true :=
  by decide +kernel

private theorem pairs5_8254 : (List.finRange 8).all (ledger8254.rawTestPair ranks8254 5)=true :=
  by decide +kernel

private theorem pairs6_8254 : (List.finRange 8).all (ledger8254.rawTestPair ranks8254 6)=true :=
  by decide +kernel

private theorem pairs7_8254 : (List.finRange 8).all (ledger8254.rawTestPair ranks8254 7)=true :=
  by decide +kernel

private theorem tail_0_8254 : ledger8254.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8254 : ledger8254.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8254 : ledger8254.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8254 : ledger8254.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8254 : ledger8254.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8254 : ledger8254.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8254 : ledger8254.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8254 : ledger8254.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8254 : ledger8254.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8254 : ledger8254.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8254 : ledger8254.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8254 : ledger8254.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8254 : ledger8254.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8254 : ledger8254.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8254 : ledger8254.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8254 : ledger8254.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8254 : ledger8254.searchHeader ranks8254=true :=
  ledger8254.header_of_parts ranks8254 checkedSlots8254
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8254.rawTestPair ranks8254 u)) pairs0_8254 pairs1_8254 pairs2_8254 pairs3_8254 pairs4_8254 pairs5_8254 pairs6_8254 pairs7_8254)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8254.tailWindow) tail_0_8254 tail_1_8254 tail_2_8254 tail_3_8254 tail_4_8254 tail_5_8254 tail_6_8254 tail_7_8254 tail_8_8254 tail_9_8254 tail_10_8254 tail_11_8254 tail_12_8254 tail_13_8254 tail_14_8254 tail_15_8254)

private def state8254_0000 : PriceSearch.SearchPosition := ledger8254.rootPosition

private theorem verified8254_0000 : state8254_0000.Tested ledger8254 ranks8254 :=
  by decide +kernel

theorem covered8254 : ledger8254.Certificate :=
  ledger8254.certificate_search ranks8254 checkedHeader8254 verified8254_0000

private theorem ordered_0_8258 : ledger8258.sortedSlot ranks8258 0=true :=
  by decide +kernel

private theorem ordered_1_8258 : ledger8258.sortedSlot ranks8258 1=true :=
  by decide +kernel

private theorem ordered_2_8258 : ledger8258.sortedSlot ranks8258 2=true :=
  by decide +kernel

private theorem ordered_3_8258 : ledger8258.sortedSlot ranks8258 3=true :=
  by decide +kernel

private theorem ordered_4_8258 : ledger8258.sortedSlot ranks8258 4=true :=
  by decide +kernel

private theorem ordered_5_8258 : ledger8258.sortedSlot ranks8258 5=true :=
  by decide +kernel

private theorem ordered_6_8258 : ledger8258.sortedSlot ranks8258 6=true :=
  by decide +kernel

private theorem ordered_7_8258 : ledger8258.sortedSlot ranks8258 7=true :=
  by decide +kernel

private theorem names_0_8258 : ledger8258.coveredSlot ranks8258 0=true :=
  by decide +kernel

private theorem names_1_8258 : ledger8258.coveredSlot ranks8258 1=true :=
  by decide +kernel

private theorem names_2_8258 : ledger8258.coveredSlot ranks8258 2=true :=
  by decide +kernel

private theorem names_3_8258 : ledger8258.coveredSlot ranks8258 3=true :=
  by decide +kernel

private theorem names_4_8258 : ledger8258.coveredSlot ranks8258 4=true :=
  by decide +kernel

private theorem names_5_8258 : ledger8258.coveredSlot ranks8258 5=true :=
  by decide +kernel

private theorem names_6_8258 : ledger8258.coveredSlot ranks8258 6=true :=
  by decide +kernel

private theorem names_7_8258 : ledger8258.coveredSlot ranks8258 7=true :=
  by decide +kernel

private theorem checkedSlots8258 : ledger8258.slotChecks ranks8258=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8258.sortedSlot ranks8258 u && ledger8258.coveredSlot ranks8258 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8258,names_0_8258⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8258,names_1_8258⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8258,names_2_8258⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8258,names_3_8258⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8258,names_4_8258⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8258,names_5_8258⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8258,names_6_8258⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8258,names_7_8258⟩)

private theorem pair0_5_8258 : ledger8258.rawTestPair ranks8258 0 5=true :=
  by decide +kernel

private theorem pair0_6_8258 : ledger8258.rawTestPair ranks8258 0 6=true :=
  by decide +kernel

private theorem pairs0_8258 : (List.finRange 8).all (ledger8258.rawTestPair ranks8258 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8258.rawTestPair ranks8258 0)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair0_5_8258 pair0_6_8258 (by decide +kernel)

private theorem pairs1_8258 : (List.finRange 8).all (ledger8258.rawTestPair ranks8258 1)=true :=
  by decide +kernel

private theorem pairs2_8258 : (List.finRange 8).all (ledger8258.rawTestPair ranks8258 2)=true :=
  by decide +kernel

private theorem pairs3_8258 : (List.finRange 8).all (ledger8258.rawTestPair ranks8258 3)=true :=
  by decide +kernel

private theorem pairs4_8258 : (List.finRange 8).all (ledger8258.rawTestPair ranks8258 4)=true :=
  by decide +kernel

private theorem pairs5_8258 : (List.finRange 8).all (ledger8258.rawTestPair ranks8258 5)=true :=
  by decide +kernel

private theorem pairs6_8258 : (List.finRange 8).all (ledger8258.rawTestPair ranks8258 6)=true :=
  by decide +kernel

private theorem pairs7_8258 : (List.finRange 8).all (ledger8258.rawTestPair ranks8258 7)=true :=
  by decide +kernel

private theorem tail_0_8258 : ledger8258.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8258 : ledger8258.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8258 : ledger8258.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8258 : ledger8258.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8258 : ledger8258.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8258 : ledger8258.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8258 : ledger8258.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8258 : ledger8258.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8258 : ledger8258.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8258 : ledger8258.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8258 : ledger8258.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8258 : ledger8258.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8258 : ledger8258.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8258 : ledger8258.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8258 : ledger8258.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8258 : ledger8258.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8258 : ledger8258.searchHeader ranks8258=true :=
  ledger8258.header_of_parts ranks8258 checkedSlots8258
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8258.rawTestPair ranks8258 u)) pairs0_8258 pairs1_8258 pairs2_8258 pairs3_8258 pairs4_8258 pairs5_8258 pairs6_8258 pairs7_8258)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8258.tailWindow) tail_0_8258 tail_1_8258 tail_2_8258 tail_3_8258 tail_4_8258 tail_5_8258 tail_6_8258 tail_7_8258 tail_8_8258 tail_9_8258 tail_10_8258 tail_11_8258 tail_12_8258 tail_13_8258 tail_14_8258 tail_15_8258)

theorem covered8258 : ledger8258.Certificate :=
  ledger8258.certificate_search ranks8258 checkedHeader8258 (by decide +kernel)

private theorem ordered_0_8259 : ledger8259.sortedSlot ranks8259 0=true :=
  by decide +kernel

private theorem ordered_1_8259 : ledger8259.sortedSlot ranks8259 1=true :=
  by decide +kernel

private theorem ordered_2_8259 : ledger8259.sortedSlot ranks8259 2=true :=
  by decide +kernel

private theorem ordered_3_8259 : ledger8259.sortedSlot ranks8259 3=true :=
  by decide +kernel

private theorem ordered_4_8259 : ledger8259.sortedSlot ranks8259 4=true :=
  by decide +kernel

private theorem ordered_5_8259 : ledger8259.sortedSlot ranks8259 5=true :=
  by decide +kernel

private theorem ordered_6_8259 : ledger8259.sortedSlot ranks8259 6=true :=
  by decide +kernel

private theorem ordered_7_8259 : ledger8259.sortedSlot ranks8259 7=true :=
  by decide +kernel

private theorem names_0_8259 : ledger8259.coveredSlot ranks8259 0=true :=
  by decide +kernel

private theorem names_1_8259 : ledger8259.coveredSlot ranks8259 1=true :=
  by decide +kernel

private theorem names_2_8259 : ledger8259.coveredSlot ranks8259 2=true :=
  by decide +kernel

private theorem names_3_8259 : ledger8259.coveredSlot ranks8259 3=true :=
  by decide +kernel

private theorem names_4_8259 : ledger8259.coveredSlot ranks8259 4=true :=
  by decide +kernel

private theorem names_5_8259 : ledger8259.coveredSlot ranks8259 5=true :=
  by decide +kernel

private theorem names_6_8259 : ledger8259.coveredSlot ranks8259 6=true :=
  by decide +kernel

private theorem names_7_8259 : ledger8259.coveredSlot ranks8259 7=true :=
  by decide +kernel

private theorem checkedSlots8259 : ledger8259.slotChecks ranks8259=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8259.sortedSlot ranks8259 u && ledger8259.coveredSlot ranks8259 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8259,names_0_8259⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8259,names_1_8259⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8259,names_2_8259⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8259,names_3_8259⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8259,names_4_8259⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8259,names_5_8259⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8259,names_6_8259⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8259,names_7_8259⟩)

private theorem pair0_1_8259 : ledger8259.rawTestPair ranks8259 0 1=true :=
  by decide +kernel

private theorem pair0_2_8259 : ledger8259.rawTestPair ranks8259 0 2=true :=
  by decide +kernel

private theorem pair0_4_8259 : ledger8259.rawTestPair ranks8259 0 4=true :=
  by decide +kernel

private theorem pair0_5_8259 : ledger8259.rawTestPair ranks8259 0 5=true :=
  by decide +kernel

private theorem pair0_6_8259 : ledger8259.rawTestPair ranks8259 0 6=true :=
  by decide +kernel

private theorem pair0_7_8259 : ledger8259.rawTestPair ranks8259 0 7=true :=
  by decide +kernel

private theorem pairs0_8259 : (List.finRange 8).all (ledger8259.rawTestPair ranks8259 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8259.rawTestPair ranks8259 0)
    (by decide +kernel) pair0_1_8259 pair0_2_8259 (by decide +kernel) pair0_4_8259 pair0_5_8259 pair0_6_8259 pair0_7_8259

private theorem pairs1_8259 : (List.finRange 8).all (ledger8259.rawTestPair ranks8259 1)=true :=
  by decide +kernel

private theorem pairs2_8259 : (List.finRange 8).all (ledger8259.rawTestPair ranks8259 2)=true :=
  by decide +kernel

private theorem pairs3_8259 : (List.finRange 8).all (ledger8259.rawTestPair ranks8259 3)=true :=
  by decide +kernel

private theorem pairs4_8259 : (List.finRange 8).all (ledger8259.rawTestPair ranks8259 4)=true :=
  by decide +kernel

private theorem pairs5_8259 : (List.finRange 8).all (ledger8259.rawTestPair ranks8259 5)=true :=
  by decide +kernel

private theorem pairs6_8259 : (List.finRange 8).all (ledger8259.rawTestPair ranks8259 6)=true :=
  by decide +kernel

private theorem pairs7_8259 : (List.finRange 8).all (ledger8259.rawTestPair ranks8259 7)=true :=
  by decide +kernel

private theorem tail_0_8259 : ledger8259.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8259 : ledger8259.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8259 : ledger8259.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8259 : ledger8259.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8259 : ledger8259.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8259 : ledger8259.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8259 : ledger8259.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8259 : ledger8259.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8259 : ledger8259.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8259 : ledger8259.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8259 : ledger8259.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8259 : ledger8259.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8259 : ledger8259.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8259 : ledger8259.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8259 : ledger8259.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8259 : ledger8259.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8259 : ledger8259.searchHeader ranks8259=true :=
  ledger8259.header_of_parts ranks8259 checkedSlots8259
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8259.rawTestPair ranks8259 u)) pairs0_8259 pairs1_8259 pairs2_8259 pairs3_8259 pairs4_8259 pairs5_8259 pairs6_8259 pairs7_8259)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8259.tailWindow) tail_0_8259 tail_1_8259 tail_2_8259 tail_3_8259 tail_4_8259 tail_5_8259 tail_6_8259 tail_7_8259 tail_8_8259 tail_9_8259 tail_10_8259 tail_11_8259 tail_12_8259 tail_13_8259 tail_14_8259 tail_15_8259)

private def state8259_0000 : PriceSearch.SearchPosition := ledger8259.rootPosition

private theorem verified8259_0000 : state8259_0000.Tested ledger8259 ranks8259 :=
  by decide +kernel

theorem covered8259 : ledger8259.Certificate :=
  ledger8259.certificate_search ranks8259 checkedHeader8259 verified8259_0000

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8260 : ledger8260.sortedSlot ranks8260 0=true :=
  by decide +kernel

private theorem ordered_1_8260 : ledger8260.sortedSlot ranks8260 1=true :=
  by decide +kernel

private theorem ordered_2_8260 : ledger8260.sortedSlot ranks8260 2=true :=
  by decide +kernel

private theorem ordered_3_8260 : ledger8260.sortedSlot ranks8260 3=true :=
  by decide +kernel

private theorem ordered_4_8260 : ledger8260.sortedSlot ranks8260 4=true :=
  by decide +kernel

private theorem ordered_5_8260 : ledger8260.sortedSlot ranks8260 5=true :=
  by decide +kernel

private theorem ordered_6_8260 : ledger8260.sortedSlot ranks8260 6=true :=
  by decide +kernel

private theorem ordered_7_8260 : ledger8260.sortedSlot ranks8260 7=true :=
  by decide +kernel

private theorem names_0_8260 : ledger8260.coveredSlot ranks8260 0=true :=
  by decide +kernel

private theorem names_1_8260 : ledger8260.coveredSlot ranks8260 1=true :=
  by decide +kernel

private theorem names_2_8260 : ledger8260.coveredSlot ranks8260 2=true :=
  by decide +kernel

private theorem names_3_8260 : ledger8260.coveredSlot ranks8260 3=true :=
  by decide +kernel

private theorem names_4_8260 : ledger8260.coveredSlot ranks8260 4=true :=
  by decide +kernel

private theorem names_5_8260 : ledger8260.coveredSlot ranks8260 5=true :=
  by decide +kernel

private theorem names_6_8260 : ledger8260.coveredSlot ranks8260 6=true :=
  by decide +kernel

private theorem names_7_8260 : ledger8260.coveredSlot ranks8260 7=true :=
  by decide +kernel

private theorem checkedSlots8260 : ledger8260.slotChecks ranks8260=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8260.sortedSlot ranks8260 u && ledger8260.coveredSlot ranks8260 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8260,names_0_8260⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8260,names_1_8260⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8260,names_2_8260⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8260,names_3_8260⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8260,names_4_8260⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8260,names_5_8260⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8260,names_6_8260⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8260,names_7_8260⟩)

private theorem pair0_1_8260 : ledger8260.rawTestPair ranks8260 0 1=true :=
  by decide +kernel

private theorem pair0_2_8260 : ledger8260.rawTestPair ranks8260 0 2=true :=
  by decide +kernel

private theorem pair0_3_8260 : ledger8260.rawTestPair ranks8260 0 3=true :=
  by decide +kernel

private theorem pair0_4_8260 : ledger8260.rawTestPair ranks8260 0 4=true :=
  by decide +kernel

private theorem pair0_5_8260 : ledger8260.rawTestPair ranks8260 0 5=true :=
  by decide +kernel

private theorem pair0_6_8260 : ledger8260.rawTestPair ranks8260 0 6=true :=
  by decide +kernel

private theorem pair0_7_8260 : ledger8260.rawTestPair ranks8260 0 7=true :=
  by decide +kernel

private theorem pairs0_8260 : (List.finRange 8).all (ledger8260.rawTestPair ranks8260 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8260.rawTestPair ranks8260 0)
    (by decide +kernel) pair0_1_8260 pair0_2_8260 pair0_3_8260 pair0_4_8260 pair0_5_8260 pair0_6_8260 pair0_7_8260

private theorem pairs1_8260 : (List.finRange 8).all (ledger8260.rawTestPair ranks8260 1)=true :=
  by decide +kernel

private theorem pairs2_8260 : (List.finRange 8).all (ledger8260.rawTestPair ranks8260 2)=true :=
  by decide +kernel

private theorem pairs3_8260 : (List.finRange 8).all (ledger8260.rawTestPair ranks8260 3)=true :=
  by decide +kernel

private theorem pairs4_8260 : (List.finRange 8).all (ledger8260.rawTestPair ranks8260 4)=true :=
  by decide +kernel

private theorem pairs5_8260 : (List.finRange 8).all (ledger8260.rawTestPair ranks8260 5)=true :=
  by decide +kernel

private theorem pairs6_8260 : (List.finRange 8).all (ledger8260.rawTestPair ranks8260 6)=true :=
  by decide +kernel

private theorem pairs7_8260 : (List.finRange 8).all (ledger8260.rawTestPair ranks8260 7)=true :=
  by decide +kernel

private theorem tail_0_8260 : ledger8260.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8260 : ledger8260.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8260 : ledger8260.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8260 : ledger8260.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8260 : ledger8260.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8260 : ledger8260.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8260 : ledger8260.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8260 : ledger8260.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8260 : ledger8260.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8260 : ledger8260.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8260 : ledger8260.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8260 : ledger8260.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8260 : ledger8260.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8260 : ledger8260.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8260 : ledger8260.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8260 : ledger8260.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8260 : ledger8260.searchHeader ranks8260=true :=
  ledger8260.header_of_parts ranks8260 checkedSlots8260
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8260.rawTestPair ranks8260 u)) pairs0_8260 pairs1_8260 pairs2_8260 pairs3_8260 pairs4_8260 pairs5_8260 pairs6_8260 pairs7_8260)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8260.tailWindow) tail_0_8260 tail_1_8260 tail_2_8260 tail_3_8260 tail_4_8260 tail_5_8260 tail_6_8260 tail_7_8260 tail_8_8260 tail_9_8260 tail_10_8260 tail_11_8260 tail_12_8260 tail_13_8260 tail_14_8260 tail_15_8260)

private def state8260_0000 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,8),(3,0,2),(1,0,4)],[0,2,4,6,7],671576064⟩

private theorem verified8260_0000 : state8260_0000.Tested ledger8260 ranks8260 :=
  by decide +kernel

private def state8260_0001 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,8),(3,0,2)],[0,1,2,4,6,7],443756544⟩

private def saved8260_0001 : PriceSearch.Saved ledger8260 ranks8260 :=
  PriceSearch.Saved.insert state8260_0000 verified8260_0000 (
    PriceSearch.Saved.empty ledger8260 ranks8260)

private theorem verified8260_0001 : state8260_0001.Tested ledger8260 ranks8260 :=
  saved8260_0001.completes state8260_0001 (by decide +kernel)

private def state8260_0002 : PriceSearch.SearchPosition := ⟨6,12,[(5,0,8),(3,0,11)],[0,1,2,4,6,7],395065344⟩

private theorem verified8260_0002 : state8260_0002.Tested ledger8260 ranks8260 :=
  by decide +kernel

private def state8260_0003 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,10),(3,0,2)],[0,1,2,4,6,7],424587264⟩

private theorem verified8260_0003 : state8260_0003.Tested ledger8260 ranks8260 :=
  by decide +kernel

private def state8260_0004 : PriceSearch.SearchPosition := ⟨7,11,[(5,0,8)],[0,1,2,3,4,6,7],242393088⟩

private def saved8260_0004 : PriceSearch.Saved ledger8260 ranks8260 :=
  PriceSearch.Saved.insert state8260_0001 verified8260_0001 (
    PriceSearch.Saved.insert state8260_0002 verified8260_0002 (
    PriceSearch.Saved.empty ledger8260 ranks8260))

private theorem verified8260_0004 : state8260_0004.Tested ledger8260 ranks8260 :=
  saved8260_0004.completes state8260_0004 (by decide +kernel)

private def state8260_0005 : PriceSearch.SearchPosition := ⟨7,11,[(5,0,10)],[0,1,2,3,4,6,7],224538624⟩

private def saved8260_0005 : PriceSearch.Saved ledger8260 ranks8260 :=
  PriceSearch.Saved.insert state8260_0003 verified8260_0003 (
    PriceSearch.Saved.empty ledger8260 ranks8260)

private theorem verified8260_0005 : state8260_0005.Tested ledger8260 ranks8260 :=
  saved8260_0005.completes state8260_0005 (by decide +kernel)

private def state8260_0006 : PriceSearch.SearchPosition := ⟨7,11,[(5,0,9)],[0,1,2,3,4,6,7],208318464⟩

private theorem verified8260_0006 : state8260_0006.Tested ledger8260 ranks8260 :=
  by decide +kernel

private def state8260_0007 : PriceSearch.SearchPosition := ⟨7,12,[(5,0,11)],[0,1,2,3,4,6,7],203126784⟩

private theorem verified8260_0007 : state8260_0007.Tested ledger8260 ranks8260 :=
  by decide +kernel

private def state8260_0008 : PriceSearch.SearchPosition := ⟨7,11,[(5,0,7)],[0,1,2,3,4,6,7],191483904⟩

private theorem verified8260_0008 : state8260_0008.Tested ledger8260 ranks8260 :=
  by decide +kernel

private def state8260_0009 : PriceSearch.SearchPosition := ⟨7,11,[(5,0,6)],[0,1,2,3,4,6,7],199163904⟩

private theorem verified8260_0009 : state8260_0009.Tested ledger8260 ranks8260 :=
  by decide +kernel

private def state8260_0010 : PriceSearch.SearchPosition := ledger8260.rootPosition

private def saved8260_0010 : PriceSearch.Saved ledger8260 ranks8260 :=
  PriceSearch.Saved.insert state8260_0004 verified8260_0004 (
    PriceSearch.Saved.insert state8260_0005 verified8260_0005 (
    PriceSearch.Saved.insert state8260_0006 verified8260_0006 (
    PriceSearch.Saved.insert state8260_0007 verified8260_0007 (
    PriceSearch.Saved.insert state8260_0008 verified8260_0008 (
    PriceSearch.Saved.insert state8260_0009 verified8260_0009 (
    PriceSearch.Saved.empty ledger8260 ranks8260))))))

private theorem verified8260_0010 : state8260_0010.Tested ledger8260 ranks8260 :=
  saved8260_0010.completes state8260_0010 (by decide +kernel)

theorem covered8260 : ledger8260.Certificate :=
  ledger8260.certificate_search ranks8260 checkedHeader8260 verified8260_0010

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8262 : ledger8262.sortedSlot ranks8262 0=true :=
  by decide +kernel

private theorem ordered_1_8262 : ledger8262.sortedSlot ranks8262 1=true :=
  by decide +kernel

private theorem ordered_2_8262 : ledger8262.sortedSlot ranks8262 2=true :=
  by decide +kernel

private theorem ordered_3_8262 : ledger8262.sortedSlot ranks8262 3=true :=
  by decide +kernel

private theorem ordered_4_8262 : ledger8262.sortedSlot ranks8262 4=true :=
  by decide +kernel

private theorem ordered_5_8262 : ledger8262.sortedSlot ranks8262 5=true :=
  by decide +kernel

private theorem ordered_6_8262 : ledger8262.sortedSlot ranks8262 6=true :=
  by decide +kernel

private theorem ordered_7_8262 : ledger8262.sortedSlot ranks8262 7=true :=
  by decide +kernel

private theorem names_0_8262 : ledger8262.coveredSlot ranks8262 0=true :=
  by decide +kernel

private theorem names_1_8262 : ledger8262.coveredSlot ranks8262 1=true :=
  by decide +kernel

private theorem names_2_8262 : ledger8262.coveredSlot ranks8262 2=true :=
  by decide +kernel

private theorem names_3_8262 : ledger8262.coveredSlot ranks8262 3=true :=
  by decide +kernel

private theorem names_4_8262 : ledger8262.coveredSlot ranks8262 4=true :=
  by decide +kernel

private theorem names_5_8262 : ledger8262.coveredSlot ranks8262 5=true :=
  by decide +kernel

private theorem names_6_8262 : ledger8262.coveredSlot ranks8262 6=true :=
  by decide +kernel

private theorem names_7_8262 : ledger8262.coveredSlot ranks8262 7=true :=
  by decide +kernel

private theorem checkedSlots8262 : ledger8262.slotChecks ranks8262=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8262.sortedSlot ranks8262 u && ledger8262.coveredSlot ranks8262 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8262,names_0_8262⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8262,names_1_8262⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8262,names_2_8262⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8262,names_3_8262⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8262,names_4_8262⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8262,names_5_8262⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8262,names_6_8262⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8262,names_7_8262⟩)

private theorem pairs0_8262 : (List.finRange 8).all (ledger8262.rawTestPair ranks8262 0)=true :=
  by decide +kernel

private theorem pairs1_8262 : (List.finRange 8).all (ledger8262.rawTestPair ranks8262 1)=true :=
  by decide +kernel

private theorem pairs2_8262 : (List.finRange 8).all (ledger8262.rawTestPair ranks8262 2)=true :=
  by decide +kernel

private theorem pairs3_8262 : (List.finRange 8).all (ledger8262.rawTestPair ranks8262 3)=true :=
  by decide +kernel

private theorem pairs4_8262 : (List.finRange 8).all (ledger8262.rawTestPair ranks8262 4)=true :=
  by decide +kernel

private theorem pairs5_8262 : (List.finRange 8).all (ledger8262.rawTestPair ranks8262 5)=true :=
  by decide +kernel

private theorem pairs6_8262 : (List.finRange 8).all (ledger8262.rawTestPair ranks8262 6)=true :=
  by decide +kernel

private theorem pairs7_8262 : (List.finRange 8).all (ledger8262.rawTestPair ranks8262 7)=true :=
  by decide +kernel

private theorem tail_0_8262 : ledger8262.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8262 : ledger8262.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8262 : ledger8262.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8262 : ledger8262.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8262 : ledger8262.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8262 : ledger8262.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8262 : ledger8262.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8262 : ledger8262.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8262 : ledger8262.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8262 : ledger8262.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8262 : ledger8262.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8262 : ledger8262.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8262 : ledger8262.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8262 : ledger8262.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8262 : ledger8262.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8262 : ledger8262.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8262 : ledger8262.searchHeader ranks8262=true :=
  ledger8262.header_of_parts ranks8262 checkedSlots8262
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8262.rawTestPair ranks8262 u)) pairs0_8262 pairs1_8262 pairs2_8262 pairs3_8262 pairs4_8262 pairs5_8262 pairs6_8262 pairs7_8262)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8262.tailWindow) tail_0_8262 tail_1_8262 tail_2_8262 tail_3_8262 tail_4_8262 tail_5_8262 tail_6_8262 tail_7_8262 tail_8_8262 tail_9_8262 tail_10_8262 tail_11_8262 tail_12_8262 tail_13_8262 tail_14_8262 tail_15_8262)

private def state8262_0000 : PriceSearch.SearchPosition := ⟨5,11,[(6,1,7),(1,0,4),(7,0,6)],[0,2,3,4,5],663773184⟩

private theorem verified8262_0000 : state8262_0000.Tested ledger8262 ranks8262 :=
  by decide +kernel

private def state8262_0001 : PriceSearch.SearchPosition := ⟨6,11,[(6,1,7),(1,0,4)],[0,2,3,4,5,7],470298624⟩

private def saved8262_0001 : PriceSearch.Saved ledger8262 ranks8262 :=
  PriceSearch.Saved.insert state8262_0000 verified8262_0000 (
    PriceSearch.Saved.empty ledger8262 ranks8262)

private theorem verified8262_0001 : state8262_0001.Tested ledger8262 ranks8262 :=
  saved8262_0001.completes state8262_0001 (by decide +kernel)

private def state8262_0002 : PriceSearch.SearchPosition := ⟨6,11,[(6,1,7),(1,0,1)],[0,2,3,4,5,7],421822464⟩

private theorem verified8262_0002 : state8262_0002.Tested ledger8262 ranks8262 :=
  by decide +kernel

private def state8262_0003 : PriceSearch.SearchPosition := ⟨6,12,[(6,1,7),(1,0,11)],[0,2,3,4,5,7],418473984⟩

private theorem verified8262_0003 : state8262_0003.Tested ledger8262 ranks8262 :=
  by decide +kernel

private def state8262_0004 : PriceSearch.SearchPosition := ⟨6,11,[(6,1,7),(1,0,3)],[0,2,3,4,5,7],414265344⟩

private theorem verified8262_0004 : state8262_0004.Tested ledger8262 ranks8262 :=
  by decide +kernel

private def state8262_0005 : PriceSearch.SearchPosition := ⟨6,11,[(6,1,7),(1,0,9)],[0,2,3,4,5,7],423051264⟩

private theorem verified8262_0005 : state8262_0005.Tested ledger8262 ranks8262 :=
  by decide +kernel

private def state8262_0006 : PriceSearch.SearchPosition := ⟨6,11,[(6,1,7),(1,0,10)],[0,2,3,4,5,7],423051264⟩

private theorem verified8262_0006 : state8262_0006.Tested ledger8262 ranks8262 :=
  by decide +kernel

private def state8262_0007 : PriceSearch.SearchPosition := ⟨6,11,[(6,1,9),(1,0,4)],[0,2,3,4,5,7],449593344⟩

private theorem verified8262_0007 : state8262_0007.Tested ledger8262 ranks8262 :=
  by decide +kernel

private def state8262_0008 : PriceSearch.SearchPosition := ⟨6,11,[(6,1,9),(1,0,9)],[0,2,3,4,5,7],410456064⟩

private theorem verified8262_0008 : state8262_0008.Tested ledger8262 ranks8262 :=
  by decide +kernel

private def state8262_0009 : PriceSearch.SearchPosition := ⟨6,11,[(6,1,10),(1,0,4)],[0,2,3,4,5,7],449593344⟩

private theorem verified8262_0009 : state8262_0009.Tested ledger8262 ranks8262 :=
  by decide +kernel

private def state8262_0010 : PriceSearch.SearchPosition := ⟨6,11,[(6,1,10),(1,0,10)],[0,2,3,4,5,7],410456064⟩

private theorem verified8262_0010 : state8262_0010.Tested ledger8262 ranks8262 :=
  by decide +kernel

private def state8262_0011 : PriceSearch.SearchPosition := ⟨7,11,[(6,1,9)],[0,1,2,3,4,5,7],217473024⟩

private def saved8262_0011 : PriceSearch.Saved ledger8262 ranks8262 :=
  PriceSearch.Saved.insert state8262_0007 verified8262_0007 (
    PriceSearch.Saved.insert state8262_0008 verified8262_0008 (
    PriceSearch.Saved.empty ledger8262 ranks8262))

private theorem verified8262_0011 : state8262_0011.Tested ledger8262 ranks8262 :=
  saved8262_0011.completes state8262_0011 (by decide +kernel)

private def state8262_0012 : PriceSearch.SearchPosition := ⟨7,11,[(6,1,10)],[0,1,2,3,4,5,7],217473024⟩

private def saved8262_0012 : PriceSearch.Saved ledger8262 ranks8262 :=
  PriceSearch.Saved.insert state8262_0009 verified8262_0009 (
    PriceSearch.Saved.insert state8262_0010 verified8262_0010 (
    PriceSearch.Saved.empty ledger8262 ranks8262))

private theorem verified8262_0012 : state8262_0012.Tested ledger8262 ranks8262 :=
  saved8262_0012.completes state8262_0012 (by decide +kernel)

private def state8262_0013 : PriceSearch.SearchPosition := ⟨7,12,[(6,1,11)],[0,1,2,3,4,5,7],203894784⟩

private theorem verified8262_0013 : state8262_0013.Tested ledger8262 ranks8262 :=
  by decide +kernel

private def state8262_0014 : PriceSearch.SearchPosition := ⟨7,11,[(6,1,7)],[0,1,2,3,4,5,7],234553344⟩

private def saved8262_0014 : PriceSearch.Saved ledger8262 ranks8262 :=
  PriceSearch.Saved.insert state8262_0001 verified8262_0001 (
    PriceSearch.Saved.insert state8262_0002 verified8262_0002 (
    PriceSearch.Saved.insert state8262_0003 verified8262_0003 (
    PriceSearch.Saved.insert state8262_0004 verified8262_0004 (
    PriceSearch.Saved.insert state8262_0005 verified8262_0005 (
    PriceSearch.Saved.insert state8262_0006 verified8262_0006 (
    PriceSearch.Saved.empty ledger8262 ranks8262))))))

private theorem verified8262_0014 : state8262_0014.Tested ledger8262 ranks8262 :=
  saved8262_0014.completes state8262_0014 (by decide +kernel)

private def state8262_0015 : PriceSearch.SearchPosition := ⟨7,11,[(6,1,3)],[0,1,2,3,4,5,7],199839744⟩

private theorem verified8262_0015 : state8262_0015.Tested ledger8262 ranks8262 :=
  by decide +kernel

private def state8262_0016 : PriceSearch.SearchPosition := ⟨7,11,[(6,1,6)],[0,1,2,3,4,5,7],199102464⟩

private theorem verified8262_0016 : state8262_0016.Tested ledger8262 ranks8262 :=
  by decide +kernel

private def state8262_0017 : PriceSearch.SearchPosition := ⟨7,11,[(6,1,5)],[0,1,2,3,4,5,7],199839744⟩

private theorem verified8262_0017 : state8262_0017.Tested ledger8262 ranks8262 :=
  by decide +kernel

private def state8262_0018 : PriceSearch.SearchPosition := ⟨7,11,[(6,1,8)],[0,1,2,3,4,5,7],199102464⟩

private theorem verified8262_0018 : state8262_0018.Tested ledger8262 ranks8262 :=
  by decide +kernel

private def state8262_0019 : PriceSearch.SearchPosition := ⟨7,11,[(6,1,2)],[0,1,2,3,4,5,7],199102464⟩

private theorem verified8262_0019 : state8262_0019.Tested ledger8262 ranks8262 :=
  by decide +kernel

private def state8262_0020 : PriceSearch.SearchPosition := ledger8262.rootPosition

private def saved8262_0020 : PriceSearch.Saved ledger8262 ranks8262 :=
  PriceSearch.Saved.insert state8262_0011 verified8262_0011 (
    PriceSearch.Saved.insert state8262_0012 verified8262_0012 (
    PriceSearch.Saved.insert state8262_0013 verified8262_0013 (
    PriceSearch.Saved.insert state8262_0014 verified8262_0014 (
    PriceSearch.Saved.insert state8262_0015 verified8262_0015 (
    PriceSearch.Saved.insert state8262_0016 verified8262_0016 (
    PriceSearch.Saved.insert state8262_0017 verified8262_0017 (
    PriceSearch.Saved.insert state8262_0018 verified8262_0018 (
    PriceSearch.Saved.insert state8262_0019 verified8262_0019 (
    PriceSearch.Saved.empty ledger8262 ranks8262)))))))))

private theorem verified8262_0020 : state8262_0020.Tested ledger8262 ranks8262 :=
  saved8262_0020.completes state8262_0020 (by decide +kernel)

theorem covered8262 : ledger8262.Certificate :=
  ledger8262.certificate_search ranks8262 checkedHeader8262 verified8262_0020

end Levine.BookPair.PriceChecks
