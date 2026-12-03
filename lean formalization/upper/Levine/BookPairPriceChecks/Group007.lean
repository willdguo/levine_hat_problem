import Levine.BookPairPriceData.Part016
import Levine.BookPairPriceData.Part017
import Levine.BookPairPriceData.Part029
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part016
import Levine.BookPairPriceRankData.Part017
import Levine.BookPairPriceRankData.Part029
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0048 : ledger0048.sortedSlot ranks0048 0=true :=
  by decide +kernel

private theorem ordered_1_0048 : ledger0048.sortedSlot ranks0048 1=true :=
  by decide +kernel

private theorem ordered_2_0048 : ledger0048.sortedSlot ranks0048 2=true :=
  by decide +kernel

private theorem ordered_3_0048 : ledger0048.sortedSlot ranks0048 3=true :=
  by decide +kernel

private theorem ordered_4_0048 : ledger0048.sortedSlot ranks0048 4=true :=
  by decide +kernel

private theorem ordered_5_0048 : ledger0048.sortedSlot ranks0048 5=true :=
  by decide +kernel

private theorem ordered_6_0048 : ledger0048.sortedSlot ranks0048 6=true :=
  by decide +kernel

private theorem ordered_7_0048 : ledger0048.sortedSlot ranks0048 7=true :=
  by decide +kernel

private theorem names_0_0048 : ledger0048.coveredSlot ranks0048 0=true :=
  by decide +kernel

private theorem names_1_0048 : ledger0048.coveredSlot ranks0048 1=true :=
  by decide +kernel

private theorem names_2_0048 : ledger0048.coveredSlot ranks0048 2=true :=
  by decide +kernel

private theorem names_3_0048 : ledger0048.coveredSlot ranks0048 3=true :=
  by decide +kernel

private theorem names_4_0048 : ledger0048.coveredSlot ranks0048 4=true :=
  by decide +kernel

private theorem names_5_0048 : ledger0048.coveredSlot ranks0048 5=true :=
  by decide +kernel

private theorem names_6_0048 : ledger0048.coveredSlot ranks0048 6=true :=
  by decide +kernel

private theorem names_7_0048 : ledger0048.coveredSlot ranks0048 7=true :=
  by decide +kernel

private theorem checkedSlots0048 : ledger0048.slotChecks ranks0048=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0048.sortedSlot ranks0048 u && ledger0048.coveredSlot ranks0048 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0048,names_0_0048⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0048,names_1_0048⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0048,names_2_0048⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0048,names_3_0048⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0048,names_4_0048⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0048,names_5_0048⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0048,names_6_0048⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0048,names_7_0048⟩)

private theorem pair0_2_0048 : ledger0048.rawTestPair ranks0048 0 2=true :=
  by decide +kernel

private theorem pair0_3_0048 : ledger0048.rawTestPair ranks0048 0 3=true :=
  by decide +kernel

private theorem pair0_4_0048 : ledger0048.rawTestPair ranks0048 0 4=true :=
  by decide +kernel

private theorem pair0_5_0048 : ledger0048.rawTestPair ranks0048 0 5=true :=
  by decide +kernel

private theorem pair0_6_0048 : ledger0048.rawTestPair ranks0048 0 6=true :=
  by decide +kernel

private theorem pair0_7_0048 : ledger0048.rawTestPair ranks0048 0 7=true :=
  by decide +kernel

private theorem pairs0_0048 : (List.finRange 8).all (ledger0048.rawTestPair ranks0048 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0048.rawTestPair ranks0048 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0048 pair0_3_0048 pair0_4_0048 pair0_5_0048 pair0_6_0048 pair0_7_0048

private theorem pairs1_0048 : (List.finRange 8).all (ledger0048.rawTestPair ranks0048 1)=true :=
  by decide +kernel

private theorem pairs2_0048 : (List.finRange 8).all (ledger0048.rawTestPair ranks0048 2)=true :=
  by decide +kernel

private theorem pairs3_0048 : (List.finRange 8).all (ledger0048.rawTestPair ranks0048 3)=true :=
  by decide +kernel

private theorem pairs4_0048 : (List.finRange 8).all (ledger0048.rawTestPair ranks0048 4)=true :=
  by decide +kernel

private theorem pairs5_0048 : (List.finRange 8).all (ledger0048.rawTestPair ranks0048 5)=true :=
  by decide +kernel

private theorem pairs6_0048 : (List.finRange 8).all (ledger0048.rawTestPair ranks0048 6)=true :=
  by decide +kernel

private theorem pairs7_0048 : (List.finRange 8).all (ledger0048.rawTestPair ranks0048 7)=true :=
  by decide +kernel

private theorem tail_0_0048 : ledger0048.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0048 : ledger0048.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0048 : ledger0048.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0048 : ledger0048.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0048 : ledger0048.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0048 : ledger0048.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0048 : ledger0048.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0048 : ledger0048.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0048 : ledger0048.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0048 : ledger0048.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0048 : ledger0048.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0048 : ledger0048.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0048 : ledger0048.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0048 : ledger0048.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0048 : ledger0048.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0048 : ledger0048.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0048 : ledger0048.searchHeader ranks0048=true :=
  ledger0048.header_of_parts ranks0048 checkedSlots0048
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0048.rawTestPair ranks0048 u)) pairs0_0048 pairs1_0048 pairs2_0048 pairs3_0048 pairs4_0048 pairs5_0048 pairs6_0048 pairs7_0048)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0048.tailWindow) tail_0_0048 tail_1_0048 tail_2_0048 tail_3_0048 tail_4_0048 tail_5_0048 tail_6_0048 tail_7_0048 tail_8_0048 tail_9_0048 tail_10_0048 tail_11_0048 tail_12_0048 tail_13_0048 tail_14_0048 tail_15_0048)

private def state0048_0000 : PriceSearch.SearchPosition := ledger0048.rootPosition

private theorem verified0048_0000 : state0048_0000.Tested ledger0048 ranks0048 :=
  by decide +kernel

theorem covered0048 : ledger0048.Certificate :=
  ledger0048.certificate_search ranks0048 checkedHeader0048 verified0048_0000

private theorem ordered_0_0059 : ledger0059.sortedSlot ranks0059 0=true :=
  by decide +kernel

private theorem ordered_1_0059 : ledger0059.sortedSlot ranks0059 1=true :=
  by decide +kernel

private theorem ordered_2_0059 : ledger0059.sortedSlot ranks0059 2=true :=
  by decide +kernel

private theorem ordered_3_0059 : ledger0059.sortedSlot ranks0059 3=true :=
  by decide +kernel

private theorem ordered_4_0059 : ledger0059.sortedSlot ranks0059 4=true :=
  by decide +kernel

private theorem ordered_5_0059 : ledger0059.sortedSlot ranks0059 5=true :=
  by decide +kernel

private theorem ordered_6_0059 : ledger0059.sortedSlot ranks0059 6=true :=
  by decide +kernel

private theorem ordered_7_0059 : ledger0059.sortedSlot ranks0059 7=true :=
  by decide +kernel

private theorem names_0_0059 : ledger0059.coveredSlot ranks0059 0=true :=
  by decide +kernel

private theorem names_1_0059 : ledger0059.coveredSlot ranks0059 1=true :=
  by decide +kernel

private theorem names_2_0059 : ledger0059.coveredSlot ranks0059 2=true :=
  by decide +kernel

private theorem names_3_0059 : ledger0059.coveredSlot ranks0059 3=true :=
  by decide +kernel

private theorem names_4_0059 : ledger0059.coveredSlot ranks0059 4=true :=
  by decide +kernel

private theorem names_5_0059 : ledger0059.coveredSlot ranks0059 5=true :=
  by decide +kernel

private theorem names_6_0059 : ledger0059.coveredSlot ranks0059 6=true :=
  by decide +kernel

private theorem names_7_0059 : ledger0059.coveredSlot ranks0059 7=true :=
  by decide +kernel

private theorem checkedSlots0059 : ledger0059.slotChecks ranks0059=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0059.sortedSlot ranks0059 u && ledger0059.coveredSlot ranks0059 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0059,names_0_0059⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0059,names_1_0059⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0059,names_2_0059⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0059,names_3_0059⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0059,names_4_0059⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0059,names_5_0059⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0059,names_6_0059⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0059,names_7_0059⟩)

private theorem pair0_1_0059 : ledger0059.rawTestPair ranks0059 0 1=true :=
  by decide +kernel

private theorem pair0_2_0059 : ledger0059.rawTestPair ranks0059 0 2=true :=
  by decide +kernel

private theorem pair0_3_0059 : ledger0059.rawTestPair ranks0059 0 3=true :=
  by decide +kernel

private theorem pair0_4_0059 : ledger0059.rawTestPair ranks0059 0 4=true :=
  by decide +kernel

private theorem pair0_5_0059 : ledger0059.rawTestPair ranks0059 0 5=true :=
  by decide +kernel

private theorem pair0_6_0059 : ledger0059.rawTestPair ranks0059 0 6=true :=
  by decide +kernel

private theorem pair0_7_0059 : ledger0059.rawTestPair ranks0059 0 7=true :=
  by decide +kernel

private theorem pairs0_0059 : (List.finRange 8).all (ledger0059.rawTestPair ranks0059 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0059.rawTestPair ranks0059 0)
    (by decide +kernel) pair0_1_0059 pair0_2_0059 pair0_3_0059 pair0_4_0059 pair0_5_0059 pair0_6_0059 pair0_7_0059

private theorem pairs1_0059 : (List.finRange 8).all (ledger0059.rawTestPair ranks0059 1)=true :=
  by decide +kernel

private theorem pairs2_0059 : (List.finRange 8).all (ledger0059.rawTestPair ranks0059 2)=true :=
  by decide +kernel

private theorem pairs3_0059 : (List.finRange 8).all (ledger0059.rawTestPair ranks0059 3)=true :=
  by decide +kernel

private theorem pairs4_0059 : (List.finRange 8).all (ledger0059.rawTestPair ranks0059 4)=true :=
  by decide +kernel

private theorem pairs5_0059 : (List.finRange 8).all (ledger0059.rawTestPair ranks0059 5)=true :=
  by decide +kernel

private theorem pairs6_0059 : (List.finRange 8).all (ledger0059.rawTestPair ranks0059 6)=true :=
  by decide +kernel

private theorem pairs7_0059 : (List.finRange 8).all (ledger0059.rawTestPair ranks0059 7)=true :=
  by decide +kernel

private theorem tail_0_0059 : ledger0059.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0059 : ledger0059.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0059 : ledger0059.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0059 : ledger0059.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0059 : ledger0059.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0059 : ledger0059.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0059 : ledger0059.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0059 : ledger0059.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0059 : ledger0059.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0059 : ledger0059.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0059 : ledger0059.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0059 : ledger0059.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0059 : ledger0059.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0059 : ledger0059.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0059 : ledger0059.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0059 : ledger0059.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0059 : ledger0059.searchHeader ranks0059=true :=
  ledger0059.header_of_parts ranks0059 checkedSlots0059
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0059.rawTestPair ranks0059 u)) pairs0_0059 pairs1_0059 pairs2_0059 pairs3_0059 pairs4_0059 pairs5_0059 pairs6_0059 pairs7_0059)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0059.tailWindow) tail_0_0059 tail_1_0059 tail_2_0059 tail_3_0059 tail_4_0059 tail_5_0059 tail_6_0059 tail_7_0059 tail_8_0059 tail_9_0059 tail_10_0059 tail_11_0059 tail_12_0059 tail_13_0059 tail_14_0059 tail_15_0059)

private def state0059_0000 : PriceSearch.SearchPosition := ledger0059.rootPosition

private theorem verified0059_0000 : state0059_0000.Tested ledger0059 ranks0059 :=
  by decide +kernel

theorem covered0059 : ledger0059.Certificate :=
  ledger0059.certificate_search ranks0059 checkedHeader0059 verified0059_0000

private theorem ordered_0_0047 : ledger0047.sortedSlot ranks0047 0=true :=
  by decide +kernel

private theorem ordered_1_0047 : ledger0047.sortedSlot ranks0047 1=true :=
  by decide +kernel

private theorem ordered_2_0047 : ledger0047.sortedSlot ranks0047 2=true :=
  by decide +kernel

private theorem ordered_3_0047 : ledger0047.sortedSlot ranks0047 3=true :=
  by decide +kernel

private theorem ordered_4_0047 : ledger0047.sortedSlot ranks0047 4=true :=
  by decide +kernel

private theorem ordered_5_0047 : ledger0047.sortedSlot ranks0047 5=true :=
  by decide +kernel

private theorem ordered_6_0047 : ledger0047.sortedSlot ranks0047 6=true :=
  by decide +kernel

private theorem ordered_7_0047 : ledger0047.sortedSlot ranks0047 7=true :=
  by decide +kernel

private theorem names_0_0047 : ledger0047.coveredSlot ranks0047 0=true :=
  by decide +kernel

private theorem names_1_0047 : ledger0047.coveredSlot ranks0047 1=true :=
  by decide +kernel

private theorem names_2_0047 : ledger0047.coveredSlot ranks0047 2=true :=
  by decide +kernel

private theorem names_3_0047 : ledger0047.coveredSlot ranks0047 3=true :=
  by decide +kernel

private theorem names_4_0047 : ledger0047.coveredSlot ranks0047 4=true :=
  by decide +kernel

private theorem names_5_0047 : ledger0047.coveredSlot ranks0047 5=true :=
  by decide +kernel

private theorem names_6_0047 : ledger0047.coveredSlot ranks0047 6=true :=
  by decide +kernel

private theorem names_7_0047 : ledger0047.coveredSlot ranks0047 7=true :=
  by decide +kernel

private theorem checkedSlots0047 : ledger0047.slotChecks ranks0047=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0047.sortedSlot ranks0047 u && ledger0047.coveredSlot ranks0047 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0047,names_0_0047⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0047,names_1_0047⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0047,names_2_0047⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0047,names_3_0047⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0047,names_4_0047⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0047,names_5_0047⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0047,names_6_0047⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0047,names_7_0047⟩)

private theorem pair0_1_0047 : ledger0047.rawTestPair ranks0047 0 1=true :=
  by decide +kernel

private theorem pair0_2_0047 : ledger0047.rawTestPair ranks0047 0 2=true :=
  by decide +kernel

private theorem pair0_3_0047 : ledger0047.rawTestPair ranks0047 0 3=true :=
  by decide +kernel

private theorem pair0_4_0047 : ledger0047.rawTestPair ranks0047 0 4=true :=
  by decide +kernel

private theorem pair0_5_0047 : ledger0047.rawTestPair ranks0047 0 5=true :=
  by decide +kernel

private theorem pair0_6_0047 : ledger0047.rawTestPair ranks0047 0 6=true :=
  by decide +kernel

private theorem pair0_7_0047 : ledger0047.rawTestPair ranks0047 0 7=true :=
  by decide +kernel

private theorem pairs0_0047 : (List.finRange 8).all (ledger0047.rawTestPair ranks0047 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0047.rawTestPair ranks0047 0)
    (by decide +kernel) pair0_1_0047 pair0_2_0047 pair0_3_0047 pair0_4_0047 pair0_5_0047 pair0_6_0047 pair0_7_0047

private theorem pairs1_0047 : (List.finRange 8).all (ledger0047.rawTestPair ranks0047 1)=true :=
  by decide +kernel

private theorem pairs2_0047 : (List.finRange 8).all (ledger0047.rawTestPair ranks0047 2)=true :=
  by decide +kernel

private theorem pairs3_0047 : (List.finRange 8).all (ledger0047.rawTestPair ranks0047 3)=true :=
  by decide +kernel

private theorem pairs4_0047 : (List.finRange 8).all (ledger0047.rawTestPair ranks0047 4)=true :=
  by decide +kernel

private theorem pairs5_0047 : (List.finRange 8).all (ledger0047.rawTestPair ranks0047 5)=true :=
  by decide +kernel

private theorem pairs6_0047 : (List.finRange 8).all (ledger0047.rawTestPair ranks0047 6)=true :=
  by decide +kernel

private theorem pairs7_0047 : (List.finRange 8).all (ledger0047.rawTestPair ranks0047 7)=true :=
  by decide +kernel

private theorem tail_0_0047 : ledger0047.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0047 : ledger0047.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0047 : ledger0047.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0047 : ledger0047.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0047 : ledger0047.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0047 : ledger0047.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0047 : ledger0047.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0047 : ledger0047.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0047 : ledger0047.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0047 : ledger0047.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0047 : ledger0047.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0047 : ledger0047.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0047 : ledger0047.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0047 : ledger0047.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0047 : ledger0047.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0047 : ledger0047.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0047 : ledger0047.searchHeader ranks0047=true :=
  ledger0047.header_of_parts ranks0047 checkedSlots0047
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0047.rawTestPair ranks0047 u)) pairs0_0047 pairs1_0047 pairs2_0047 pairs3_0047 pairs4_0047 pairs5_0047 pairs6_0047 pairs7_0047)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0047.tailWindow) tail_0_0047 tail_1_0047 tail_2_0047 tail_3_0047 tail_4_0047 tail_5_0047 tail_6_0047 tail_7_0047 tail_8_0047 tail_9_0047 tail_10_0047 tail_11_0047 tail_12_0047 tail_13_0047 tail_14_0047 tail_15_0047)

private def state0047_0000 : PriceSearch.SearchPosition := ledger0047.rootPosition

private theorem verified0047_0000 : state0047_0000.Tested ledger0047 ranks0047 :=
  by decide +kernel

theorem covered0047 : ledger0047.Certificate :=
  ledger0047.certificate_search ranks0047 checkedHeader0047 verified0047_0000

private theorem ordered_0_0054 : ledger0054.sortedSlot ranks0054 0=true :=
  by decide +kernel

private theorem ordered_1_0054 : ledger0054.sortedSlot ranks0054 1=true :=
  by decide +kernel

private theorem ordered_2_0054 : ledger0054.sortedSlot ranks0054 2=true :=
  by decide +kernel

private theorem ordered_3_0054 : ledger0054.sortedSlot ranks0054 3=true :=
  by decide +kernel

private theorem ordered_4_0054 : ledger0054.sortedSlot ranks0054 4=true :=
  by decide +kernel

private theorem ordered_5_0054 : ledger0054.sortedSlot ranks0054 5=true :=
  by decide +kernel

private theorem ordered_6_0054 : ledger0054.sortedSlot ranks0054 6=true :=
  by decide +kernel

private theorem ordered_7_0054 : ledger0054.sortedSlot ranks0054 7=true :=
  by decide +kernel

private theorem names_0_0054 : ledger0054.coveredSlot ranks0054 0=true :=
  by decide +kernel

private theorem names_1_0054 : ledger0054.coveredSlot ranks0054 1=true :=
  by decide +kernel

private theorem names_2_0054 : ledger0054.coveredSlot ranks0054 2=true :=
  by decide +kernel

private theorem names_3_0054 : ledger0054.coveredSlot ranks0054 3=true :=
  by decide +kernel

private theorem names_4_0054 : ledger0054.coveredSlot ranks0054 4=true :=
  by decide +kernel

private theorem names_5_0054 : ledger0054.coveredSlot ranks0054 5=true :=
  by decide +kernel

private theorem names_6_0054 : ledger0054.coveredSlot ranks0054 6=true :=
  by decide +kernel

private theorem names_7_0054 : ledger0054.coveredSlot ranks0054 7=true :=
  by decide +kernel

private theorem checkedSlots0054 : ledger0054.slotChecks ranks0054=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0054.sortedSlot ranks0054 u && ledger0054.coveredSlot ranks0054 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0054,names_0_0054⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0054,names_1_0054⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0054,names_2_0054⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0054,names_3_0054⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0054,names_4_0054⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0054,names_5_0054⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0054,names_6_0054⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0054,names_7_0054⟩)

private theorem pair0_6_0054 : ledger0054.rawTestPair ranks0054 0 6=true :=
  by decide +kernel

private theorem pairs0_0054 : (List.finRange 8).all (ledger0054.rawTestPair ranks0054 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0054.rawTestPair ranks0054 0)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair0_6_0054 (by decide +kernel)

private theorem pairs1_0054 : (List.finRange 8).all (ledger0054.rawTestPair ranks0054 1)=true :=
  by decide +kernel

private theorem pairs2_0054 : (List.finRange 8).all (ledger0054.rawTestPair ranks0054 2)=true :=
  by decide +kernel

private theorem pairs3_0054 : (List.finRange 8).all (ledger0054.rawTestPair ranks0054 3)=true :=
  by decide +kernel

private theorem pairs4_0054 : (List.finRange 8).all (ledger0054.rawTestPair ranks0054 4)=true :=
  by decide +kernel

private theorem pairs5_0054 : (List.finRange 8).all (ledger0054.rawTestPair ranks0054 5)=true :=
  by decide +kernel

private theorem pairs6_0054 : (List.finRange 8).all (ledger0054.rawTestPair ranks0054 6)=true :=
  by decide +kernel

private theorem pairs7_0054 : (List.finRange 8).all (ledger0054.rawTestPair ranks0054 7)=true :=
  by decide +kernel

private theorem tail_0_0054 : ledger0054.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0054 : ledger0054.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0054 : ledger0054.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0054 : ledger0054.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0054 : ledger0054.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0054 : ledger0054.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0054 : ledger0054.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0054 : ledger0054.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0054 : ledger0054.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0054 : ledger0054.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0054 : ledger0054.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0054 : ledger0054.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0054 : ledger0054.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0054 : ledger0054.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0054 : ledger0054.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0054 : ledger0054.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0054 : ledger0054.searchHeader ranks0054=true :=
  ledger0054.header_of_parts ranks0054 checkedSlots0054
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0054.rawTestPair ranks0054 u)) pairs0_0054 pairs1_0054 pairs2_0054 pairs3_0054 pairs4_0054 pairs5_0054 pairs6_0054 pairs7_0054)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0054.tailWindow) tail_0_0054 tail_1_0054 tail_2_0054 tail_3_0054 tail_4_0054 tail_5_0054 tail_6_0054 tail_7_0054 tail_8_0054 tail_9_0054 tail_10_0054 tail_11_0054 tail_12_0054 tail_13_0054 tail_14_0054 tail_15_0054)

private def state0054_0000 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,1),(0,1,4)],[1,2,3,4,6,7],443326464⟩

private theorem verified0054_0000 : state0054_0000.Tested ledger0054 ranks0054 :=
  by decide +kernel

private def state0054_0001 : PriceSearch.SearchPosition := ledger0054.rootPosition

private def saved0054_0001 : PriceSearch.Saved ledger0054 ranks0054 :=
  PriceSearch.Saved.insert state0054_0000 verified0054_0000 (
    PriceSearch.Saved.empty ledger0054 ranks0054)

private theorem verified0054_0001 : state0054_0001.Tested ledger0054 ranks0054 :=
  saved0054_0001.completes state0054_0001 (by decide +kernel)

theorem covered0054 : ledger0054.Certificate :=
  ledger0054.certificate_search ranks0054 checkedHeader0054 verified0054_0001

private theorem ordered_0_0046 : ledger0046.sortedSlot ranks0046 0=true :=
  by decide +kernel

private theorem ordered_1_0046 : ledger0046.sortedSlot ranks0046 1=true :=
  by decide +kernel

private theorem ordered_2_0046 : ledger0046.sortedSlot ranks0046 2=true :=
  by decide +kernel

private theorem ordered_3_0046 : ledger0046.sortedSlot ranks0046 3=true :=
  by decide +kernel

private theorem ordered_4_0046 : ledger0046.sortedSlot ranks0046 4=true :=
  by decide +kernel

private theorem ordered_5_0046 : ledger0046.sortedSlot ranks0046 5=true :=
  by decide +kernel

private theorem ordered_6_0046 : ledger0046.sortedSlot ranks0046 6=true :=
  by decide +kernel

private theorem ordered_7_0046 : ledger0046.sortedSlot ranks0046 7=true :=
  by decide +kernel

private theorem names_0_0046 : ledger0046.coveredSlot ranks0046 0=true :=
  by decide +kernel

private theorem names_1_0046 : ledger0046.coveredSlot ranks0046 1=true :=
  by decide +kernel

private theorem names_2_0046 : ledger0046.coveredSlot ranks0046 2=true :=
  by decide +kernel

private theorem names_3_0046 : ledger0046.coveredSlot ranks0046 3=true :=
  by decide +kernel

private theorem names_4_0046 : ledger0046.coveredSlot ranks0046 4=true :=
  by decide +kernel

private theorem names_5_0046 : ledger0046.coveredSlot ranks0046 5=true :=
  by decide +kernel

private theorem names_6_0046 : ledger0046.coveredSlot ranks0046 6=true :=
  by decide +kernel

private theorem names_7_0046 : ledger0046.coveredSlot ranks0046 7=true :=
  by decide +kernel

private theorem checkedSlots0046 : ledger0046.slotChecks ranks0046=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0046.sortedSlot ranks0046 u && ledger0046.coveredSlot ranks0046 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0046,names_0_0046⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0046,names_1_0046⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0046,names_2_0046⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0046,names_3_0046⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0046,names_4_0046⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0046,names_5_0046⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0046,names_6_0046⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0046,names_7_0046⟩)

private theorem pair0_2_0046 : ledger0046.rawTestPair ranks0046 0 2=true :=
  by decide +kernel

private theorem pair0_3_0046 : ledger0046.rawTestPair ranks0046 0 3=true :=
  by decide +kernel

private theorem pair0_4_0046 : ledger0046.rawTestPair ranks0046 0 4=true :=
  by decide +kernel

private theorem pair0_5_0046 : ledger0046.rawTestPair ranks0046 0 5=true :=
  by decide +kernel

private theorem pair0_6_0046 : ledger0046.rawTestPair ranks0046 0 6=true :=
  by decide +kernel

private theorem pair0_7_0046 : ledger0046.rawTestPair ranks0046 0 7=true :=
  by decide +kernel

private theorem pairs0_0046 : (List.finRange 8).all (ledger0046.rawTestPair ranks0046 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0046.rawTestPair ranks0046 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0046 pair0_3_0046 pair0_4_0046 pair0_5_0046 pair0_6_0046 pair0_7_0046

private theorem pairs1_0046 : (List.finRange 8).all (ledger0046.rawTestPair ranks0046 1)=true :=
  by decide +kernel

private theorem pairs2_0046 : (List.finRange 8).all (ledger0046.rawTestPair ranks0046 2)=true :=
  by decide +kernel

private theorem pairs3_0046 : (List.finRange 8).all (ledger0046.rawTestPair ranks0046 3)=true :=
  by decide +kernel

private theorem pairs4_0046 : (List.finRange 8).all (ledger0046.rawTestPair ranks0046 4)=true :=
  by decide +kernel

private theorem pairs5_0046 : (List.finRange 8).all (ledger0046.rawTestPair ranks0046 5)=true :=
  by decide +kernel

private theorem pairs6_0046 : (List.finRange 8).all (ledger0046.rawTestPair ranks0046 6)=true :=
  by decide +kernel

private theorem pairs7_0046 : (List.finRange 8).all (ledger0046.rawTestPair ranks0046 7)=true :=
  by decide +kernel

private theorem tail_0_0046 : ledger0046.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0046 : ledger0046.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0046 : ledger0046.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0046 : ledger0046.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0046 : ledger0046.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0046 : ledger0046.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0046 : ledger0046.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0046 : ledger0046.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0046 : ledger0046.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0046 : ledger0046.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0046 : ledger0046.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0046 : ledger0046.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0046 : ledger0046.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0046 : ledger0046.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0046 : ledger0046.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0046 : ledger0046.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0046 : ledger0046.searchHeader ranks0046=true :=
  ledger0046.header_of_parts ranks0046 checkedSlots0046
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0046.rawTestPair ranks0046 u)) pairs0_0046 pairs1_0046 pairs2_0046 pairs3_0046 pairs4_0046 pairs5_0046 pairs6_0046 pairs7_0046)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0046.tailWindow) tail_0_0046 tail_1_0046 tail_2_0046 tail_3_0046 tail_4_0046 tail_5_0046 tail_6_0046 tail_7_0046 tail_8_0046 tail_9_0046 tail_10_0046 tail_11_0046 tail_12_0046 tail_13_0046 tail_14_0046 tail_15_0046)

private def state0046_0000 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(2,1,2)],[0,1,4,5,6,7],443326464⟩

private theorem verified0046_0000 : state0046_0000.Tested ledger0046 ranks0046 :=
  by decide +kernel

private def state0046_0001 : PriceSearch.SearchPosition := ledger0046.rootPosition

private def saved0046_0001 : PriceSearch.Saved ledger0046 ranks0046 :=
  PriceSearch.Saved.insert state0046_0000 verified0046_0000 (
    PriceSearch.Saved.empty ledger0046 ranks0046)

private theorem verified0046_0001 : state0046_0001.Tested ledger0046 ranks0046 :=
  saved0046_0001.completes state0046_0001 (by decide +kernel)

theorem covered0046 : ledger0046.Certificate :=
  ledger0046.certificate_search ranks0046 checkedHeader0046 verified0046_0001

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0045 : ledger0045.sortedSlot ranks0045 0=true :=
  by decide +kernel

private theorem ordered_1_0045 : ledger0045.sortedSlot ranks0045 1=true :=
  by decide +kernel

private theorem ordered_2_0045 : ledger0045.sortedSlot ranks0045 2=true :=
  by decide +kernel

private theorem ordered_3_0045 : ledger0045.sortedSlot ranks0045 3=true :=
  by decide +kernel

private theorem ordered_4_0045 : ledger0045.sortedSlot ranks0045 4=true :=
  by decide +kernel

private theorem ordered_5_0045 : ledger0045.sortedSlot ranks0045 5=true :=
  by decide +kernel

private theorem ordered_6_0045 : ledger0045.sortedSlot ranks0045 6=true :=
  by decide +kernel

private theorem ordered_7_0045 : ledger0045.sortedSlot ranks0045 7=true :=
  by decide +kernel

private theorem names_0_0045 : ledger0045.coveredSlot ranks0045 0=true :=
  by decide +kernel

private theorem names_1_0045 : ledger0045.coveredSlot ranks0045 1=true :=
  by decide +kernel

private theorem names_2_0045 : ledger0045.coveredSlot ranks0045 2=true :=
  by decide +kernel

private theorem names_3_0045 : ledger0045.coveredSlot ranks0045 3=true :=
  by decide +kernel

private theorem names_4_0045 : ledger0045.coveredSlot ranks0045 4=true :=
  by decide +kernel

private theorem names_5_0045 : ledger0045.coveredSlot ranks0045 5=true :=
  by decide +kernel

private theorem names_6_0045 : ledger0045.coveredSlot ranks0045 6=true :=
  by decide +kernel

private theorem names_7_0045 : ledger0045.coveredSlot ranks0045 7=true :=
  by decide +kernel

private theorem checkedSlots0045 : ledger0045.slotChecks ranks0045=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0045.sortedSlot ranks0045 u && ledger0045.coveredSlot ranks0045 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0045,names_0_0045⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0045,names_1_0045⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0045,names_2_0045⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0045,names_3_0045⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0045,names_4_0045⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0045,names_5_0045⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0045,names_6_0045⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0045,names_7_0045⟩)

private theorem pair0_1_0045 : ledger0045.rawTestPair ranks0045 0 1=true :=
  by decide +kernel

private theorem pair0_2_0045 : ledger0045.rawTestPair ranks0045 0 2=true :=
  by decide +kernel

private theorem pair0_3_0045 : ledger0045.rawTestPair ranks0045 0 3=true :=
  by decide +kernel

private theorem pair0_4_0045 : ledger0045.rawTestPair ranks0045 0 4=true :=
  by decide +kernel

private theorem pair0_6_0045 : ledger0045.rawTestPair ranks0045 0 6=true :=
  by decide +kernel

private theorem pair0_7_0045 : ledger0045.rawTestPair ranks0045 0 7=true :=
  by decide +kernel

private theorem pairs0_0045 : (List.finRange 8).all (ledger0045.rawTestPair ranks0045 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0045.rawTestPair ranks0045 0)
    (by decide +kernel) pair0_1_0045 pair0_2_0045 pair0_3_0045 pair0_4_0045 (by decide +kernel) pair0_6_0045 pair0_7_0045

private theorem pairs1_0045 : (List.finRange 8).all (ledger0045.rawTestPair ranks0045 1)=true :=
  by decide +kernel

private theorem pairs2_0045 : (List.finRange 8).all (ledger0045.rawTestPair ranks0045 2)=true :=
  by decide +kernel

private theorem pairs3_0045 : (List.finRange 8).all (ledger0045.rawTestPair ranks0045 3)=true :=
  by decide +kernel

private theorem pairs4_0045 : (List.finRange 8).all (ledger0045.rawTestPair ranks0045 4)=true :=
  by decide +kernel

private theorem pairs5_0045 : (List.finRange 8).all (ledger0045.rawTestPair ranks0045 5)=true :=
  by decide +kernel

private theorem pairs6_0045 : (List.finRange 8).all (ledger0045.rawTestPair ranks0045 6)=true :=
  by decide +kernel

private theorem pairs7_0045 : (List.finRange 8).all (ledger0045.rawTestPair ranks0045 7)=true :=
  by decide +kernel

private theorem tail_0_0045 : ledger0045.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0045 : ledger0045.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0045 : ledger0045.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0045 : ledger0045.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0045 : ledger0045.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0045 : ledger0045.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0045 : ledger0045.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0045 : ledger0045.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0045 : ledger0045.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0045 : ledger0045.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0045 : ledger0045.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0045 : ledger0045.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0045 : ledger0045.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0045 : ledger0045.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0045 : ledger0045.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0045 : ledger0045.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0045 : ledger0045.searchHeader ranks0045=true :=
  ledger0045.header_of_parts ranks0045 checkedSlots0045
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0045.rawTestPair ranks0045 u)) pairs0_0045 pairs1_0045 pairs2_0045 pairs3_0045 pairs4_0045 pairs5_0045 pairs6_0045 pairs7_0045)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0045.tailWindow) tail_0_0045 tail_1_0045 tail_2_0045 tail_3_0045 tail_4_0045 tail_5_0045 tail_6_0045 tail_7_0045 tail_8_0045 tail_9_0045 tail_10_0045 tail_11_0045 tail_12_0045 tail_13_0045 tail_14_0045 tail_15_0045)

private def state0045_0000 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(6,1,4)],[0,1,2,4,5,7],454139904⟩

private theorem verified0045_0000 : state0045_0000.Tested ledger0045 ranks0045 :=
  by decide +kernel

private def state0045_0001 : PriceSearch.SearchPosition := ledger0045.rootPosition

private def saved0045_0001 : PriceSearch.Saved ledger0045 ranks0045 :=
  PriceSearch.Saved.insert state0045_0000 verified0045_0000 (
    PriceSearch.Saved.empty ledger0045 ranks0045)

private theorem verified0045_0001 : state0045_0001.Tested ledger0045 ranks0045 :=
  saved0045_0001.completes state0045_0001 (by decide +kernel)

theorem covered0045 : ledger0045.Certificate :=
  ledger0045.certificate_search ranks0045 checkedHeader0045 verified0045_0001

private theorem ordered_0_0049 : ledger0049.sortedSlot ranks0049 0=true :=
  by decide +kernel

private theorem ordered_1_0049 : ledger0049.sortedSlot ranks0049 1=true :=
  by decide +kernel

private theorem ordered_2_0049 : ledger0049.sortedSlot ranks0049 2=true :=
  by decide +kernel

private theorem ordered_3_0049 : ledger0049.sortedSlot ranks0049 3=true :=
  by decide +kernel

private theorem ordered_4_0049 : ledger0049.sortedSlot ranks0049 4=true :=
  by decide +kernel

private theorem ordered_5_0049 : ledger0049.sortedSlot ranks0049 5=true :=
  by decide +kernel

private theorem ordered_6_0049 : ledger0049.sortedSlot ranks0049 6=true :=
  by decide +kernel

private theorem ordered_7_0049 : ledger0049.sortedSlot ranks0049 7=true :=
  by decide +kernel

private theorem names_0_0049 : ledger0049.coveredSlot ranks0049 0=true :=
  by decide +kernel

private theorem names_1_0049 : ledger0049.coveredSlot ranks0049 1=true :=
  by decide +kernel

private theorem names_2_0049 : ledger0049.coveredSlot ranks0049 2=true :=
  by decide +kernel

private theorem names_3_0049 : ledger0049.coveredSlot ranks0049 3=true :=
  by decide +kernel

private theorem names_4_0049 : ledger0049.coveredSlot ranks0049 4=true :=
  by decide +kernel

private theorem names_5_0049 : ledger0049.coveredSlot ranks0049 5=true :=
  by decide +kernel

private theorem names_6_0049 : ledger0049.coveredSlot ranks0049 6=true :=
  by decide +kernel

private theorem names_7_0049 : ledger0049.coveredSlot ranks0049 7=true :=
  by decide +kernel

private theorem checkedSlots0049 : ledger0049.slotChecks ranks0049=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0049.sortedSlot ranks0049 u && ledger0049.coveredSlot ranks0049 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0049,names_0_0049⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0049,names_1_0049⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0049,names_2_0049⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0049,names_3_0049⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0049,names_4_0049⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0049,names_5_0049⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0049,names_6_0049⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0049,names_7_0049⟩)

private theorem pair0_1_0049 : ledger0049.rawTestPair ranks0049 0 1=true :=
  by decide +kernel

private theorem pair0_2_0049 : ledger0049.rawTestPair ranks0049 0 2=true :=
  by decide +kernel

private theorem pair0_3_0049 : ledger0049.rawTestPair ranks0049 0 3=true :=
  by decide +kernel

private theorem pair0_4_0049 : ledger0049.rawTestPair ranks0049 0 4=true :=
  by decide +kernel

private theorem pair0_6_0049 : ledger0049.rawTestPair ranks0049 0 6=true :=
  by decide +kernel

private theorem pair0_7_0049 : ledger0049.rawTestPair ranks0049 0 7=true :=
  by decide +kernel

private theorem pairs0_0049 : (List.finRange 8).all (ledger0049.rawTestPair ranks0049 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0049.rawTestPair ranks0049 0)
    (by decide +kernel) pair0_1_0049 pair0_2_0049 pair0_3_0049 pair0_4_0049 (by decide +kernel) pair0_6_0049 pair0_7_0049

private theorem pairs1_0049 : (List.finRange 8).all (ledger0049.rawTestPair ranks0049 1)=true :=
  by decide +kernel

private theorem pairs2_0049 : (List.finRange 8).all (ledger0049.rawTestPair ranks0049 2)=true :=
  by decide +kernel

private theorem pairs3_0049 : (List.finRange 8).all (ledger0049.rawTestPair ranks0049 3)=true :=
  by decide +kernel

private theorem pairs4_0049 : (List.finRange 8).all (ledger0049.rawTestPair ranks0049 4)=true :=
  by decide +kernel

private theorem pairs5_0049 : (List.finRange 8).all (ledger0049.rawTestPair ranks0049 5)=true :=
  by decide +kernel

private theorem pairs6_0049 : (List.finRange 8).all (ledger0049.rawTestPair ranks0049 6)=true :=
  by decide +kernel

private theorem pairs7_0049 : (List.finRange 8).all (ledger0049.rawTestPair ranks0049 7)=true :=
  by decide +kernel

private theorem tail_0_0049 : ledger0049.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0049 : ledger0049.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0049 : ledger0049.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0049 : ledger0049.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0049 : ledger0049.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0049 : ledger0049.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0049 : ledger0049.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0049 : ledger0049.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0049 : ledger0049.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0049 : ledger0049.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0049 : ledger0049.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0049 : ledger0049.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0049 : ledger0049.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0049 : ledger0049.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0049 : ledger0049.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0049 : ledger0049.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0049 : ledger0049.searchHeader ranks0049=true :=
  ledger0049.header_of_parts ranks0049 checkedSlots0049
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0049.rawTestPair ranks0049 u)) pairs0_0049 pairs1_0049 pairs2_0049 pairs3_0049 pairs4_0049 pairs5_0049 pairs6_0049 pairs7_0049)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0049.tailWindow) tail_0_0049 tail_1_0049 tail_2_0049 tail_3_0049 tail_4_0049 tail_5_0049 tail_6_0049 tail_7_0049 tail_8_0049 tail_9_0049 tail_10_0049 tail_11_0049 tail_12_0049 tail_13_0049 tail_14_0049 tail_15_0049)

private def state0049_0000 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(6,1,4)],[0,1,2,4,5,7],454139904⟩

private theorem verified0049_0000 : state0049_0000.Tested ledger0049 ranks0049 :=
  by decide +kernel

private def state0049_0001 : PriceSearch.SearchPosition := ledger0049.rootPosition

private def saved0049_0001 : PriceSearch.Saved ledger0049 ranks0049 :=
  PriceSearch.Saved.insert state0049_0000 verified0049_0000 (
    PriceSearch.Saved.empty ledger0049 ranks0049)

private theorem verified0049_0001 : state0049_0001.Tested ledger0049 ranks0049 :=
  saved0049_0001.completes state0049_0001 (by decide +kernel)

theorem covered0049 : ledger0049.Certificate :=
  ledger0049.certificate_search ranks0049 checkedHeader0049 verified0049_0001

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0066_0000 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,3)],[0],1581514752⟩

theorem verified0066_0000 : state0066_0000.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0001 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,9)],[0],1542438912⟩

theorem verified0066_0001 : state0066_0001.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0002 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,8)],[0],1542930432⟩

theorem verified0066_0002 : state0066_0002.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0003 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,6)],[0],1539489792⟩

theorem verified0066_0003 : state0066_0003.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0004 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4)],[0,7],1392033792⟩

private def saved0066_0004 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0000 verified0066_0000 (
    PriceSearch.Saved.insert state0066_0001 verified0066_0001 (
    PriceSearch.Saved.insert state0066_0002 verified0066_0002 (
    PriceSearch.Saved.insert state0066_0003 verified0066_0003 (
    PriceSearch.Saved.empty ledger0066 ranks0066))))

theorem verified0066_0004 : state0066_0004.Tested ledger0066 ranks0066 :=
  saved0066_0004.completes state0066_0004 (by decide +kernel)

def state0066_0005 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,9)],[0,7],1331638272⟩

theorem verified0066_0005 : state0066_0005.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0006 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,7)],[0,7],1333420032⟩

theorem verified0066_0006 : state0066_0006.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0007 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,6)],[0,7],1326538752⟩

theorem verified0066_0007 : state0066_0007.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0008 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,5)],[0,7],1325678592⟩

theorem verified0066_0008 : state0066_0008.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0009 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,8)],[0,7],1323958272⟩

theorem verified0066_0009 : state0066_0009.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0010 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9)],[0,6,7],1136320512⟩

theorem verified0066_0010 : state0066_0010.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0011 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1176133632⟩

private def saved0066_0011 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0004 verified0066_0004 (
    PriceSearch.Saved.insert state0066_0005 verified0066_0005 (
    PriceSearch.Saved.insert state0066_0006 verified0066_0006 (
    PriceSearch.Saved.insert state0066_0007 verified0066_0007 (
    PriceSearch.Saved.insert state0066_0008 verified0066_0008 (
    PriceSearch.Saved.insert state0066_0009 verified0066_0009 (
    PriceSearch.Saved.empty ledger0066 ranks0066))))))

theorem verified0066_0011 : state0066_0011.Tested ledger0066 ranks0066 :=
  saved0066_0011.completes state0066_0011 (by decide +kernel)

def state0066_0012 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7)],[0,6,7],1136689152⟩

theorem verified0066_0012 : state0066_0012.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0013 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5)],[0,6,7],1130201088⟩

theorem verified0066_0013 : state0066_0013.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0014 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6)],[0,6,7],1132105728⟩

theorem verified0066_0014 : state0066_0014.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0015 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8)],[0,6,7],1128087552⟩

theorem verified0066_0015 : state0066_0015.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0016 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3)],[0,6,7],1125384192⟩

theorem verified0066_0016 : state0066_0016.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0017 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,1)],[0,6,7],1125900288⟩

theorem verified0066_0017 : state0066_0017.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0018 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2)],[0,6,7],1106092032⟩

theorem verified0066_0018 : state0066_0018.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0019 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,9,4)],[0,6,7],1077706752⟩

theorem verified0066_0019 : state0066_0019.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0020 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(6,1,4)],[0,5,7],1135828992⟩

theorem verified0066_0020 : state0066_0020.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0021 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(6,1,4)],[0,7],1361215488⟩

theorem verified0066_0021 : state0066_0021.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0022 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4)],[0,6,7],1136320512⟩

private def saved0066_0022 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0021 verified0066_0021 (
    PriceSearch.Saved.empty ledger0066 ranks0066)

theorem verified0066_0022 : state0066_0022.Tested ledger0066 ranks0066 :=
  saved0066_0022.completes state0066_0022 (by decide +kernel)

def state0066_0023 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4)],[0,6,7],1132388352⟩

theorem verified0066_0023 : state0066_0023.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0024 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(6,1,4)],[0,5,7],1131491328⟩

theorem verified0066_0024 : state0066_0024.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0025 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],976330752⟩

private def saved0066_0025 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0010 verified0066_0010 (
    PriceSearch.Saved.insert state0066_0011 verified0066_0011 (
    PriceSearch.Saved.insert state0066_0012 verified0066_0012 (
    PriceSearch.Saved.insert state0066_0013 verified0066_0013 (
    PriceSearch.Saved.insert state0066_0014 verified0066_0014 (
    PriceSearch.Saved.insert state0066_0015 verified0066_0015 (
    PriceSearch.Saved.insert state0066_0016 verified0066_0016 (
    PriceSearch.Saved.insert state0066_0017 verified0066_0017 (
    PriceSearch.Saved.insert state0066_0018 verified0066_0018 (
    PriceSearch.Saved.insert state0066_0019 verified0066_0019 (
    PriceSearch.Saved.empty ledger0066 ranks0066))))))))))

theorem verified0066_0025 : state0066_0025.Tested ledger0066 ranks0066 :=
  saved0066_0025.completes state0066_0025 (by decide +kernel)

def state0066_0026 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9)],[0,5,6,7],922017792⟩

private def saved0066_0026 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0022 verified0066_0022 (
    PriceSearch.Saved.empty ledger0066 ranks0066)

theorem verified0066_0026 : state0066_0026.Tested ledger0066 ranks0066 :=
  saved0066_0026.completes state0066_0026 (by decide +kernel)

def state0066_0027 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,7)],[0,5,6,7],912580608⟩

theorem verified0066_0027 : state0066_0027.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0028 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,0)],[0,5,6,7],910737408⟩

theorem verified0066_0028 : state0066_0028.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0029 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,4)],[0,5,6,7],912187392⟩

theorem verified0066_0029 : state0066_0029.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0030 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],924721152⟩

private def saved0066_0030 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0020 verified0066_0020 (
    PriceSearch.Saved.empty ledger0066 ranks0066)

theorem verified0066_0030 : state0066_0030.Tested ledger0066 ranks0066 :=
  saved0066_0030.completes state0066_0030 (by decide +kernel)

def state0066_0031 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,6)],[0,5,6,7],915505152⟩

private def saved0066_0031 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0023 verified0066_0023 (
    PriceSearch.Saved.empty ledger0066 ranks0066)

theorem verified0066_0031 : state0066_0031.Tested ledger0066 ranks0066 :=
  saved0066_0031.completes state0066_0031 (by decide +kernel)

def state0066_0032 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,5)],[0,5,6,7],918945792⟩

private def saved0066_0032 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0024 verified0066_0024 (
    PriceSearch.Saved.empty ledger0066 ranks0066)

theorem verified0066_0032 : state0066_0032.Tested ledger0066 ranks0066 :=
  saved0066_0032.completes state0066_0032 (by decide +kernel)

def state0066_0033 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,2)],[0,5,6,7],909324288⟩

theorem verified0066_0033 : state0066_0033.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0034 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,3)],[0,5,6,7],870100992⟩

theorem verified0066_0034 : state0066_0034.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0035 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,3)],[0,5,6,7],868810752⟩

theorem verified0066_0035 : state0066_0035.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0036 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,7,3)],[0,5,6,7],864509952⟩

theorem verified0066_0036 : state0066_0036.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0037 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,6,3)],[0,5,6,7],864264192⟩

theorem verified0066_0037 : state0066_0037.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0038 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,5,3)],[0,5,6,7],864264192⟩

theorem verified0066_0038 : state0066_0038.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0039 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,2,3)],[0,5,6,7],860209152⟩

theorem verified0066_0039 : state0066_0039.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0040 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,8,3)],[0,5,6,7],854188032⟩

theorem verified0066_0040 : state0066_0040.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0041 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,8)],[0,5,6,7],815603712⟩

theorem verified0066_0041 : state0066_0041.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0042 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,0)],[0,5,6,7],810528768⟩

theorem verified0066_0042 : state0066_0042.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0043 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,9,10)],[0,5,6,7],805183488⟩

theorem verified0066_0043 : state0066_0043.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0044 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,4,9)],[0,5,6,7],811849728⟩

theorem verified0066_0044 : state0066_0044.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0045 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,0,3)],[0,5,6,7],851361792⟩

theorem verified0066_0045 : state0066_0045.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0046 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,6,8)],[0,5,6,7],814129152⟩

theorem verified0066_0046 : state0066_0046.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0047 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,2,8)],[0,5,6,7],809213952⟩

theorem verified0066_0047 : state0066_0047.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0048 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,7,8)],[0,5,6,7],809582592⟩

theorem verified0066_0048 : state0066_0048.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0049 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,8)],[0,5,6,7],818798592⟩

theorem verified0066_0049 : state0066_0049.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0050 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,2)],[0,5,6,7],814645248⟩

theorem verified0066_0050 : state0066_0050.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0051 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,7,5)],[0,5,6,7],810074112⟩

theorem verified0066_0051 : state0066_0051.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0052 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,2)],[0,5,6,7],806412288⟩

theorem verified0066_0052 : state0066_0052.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0053 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,7,9)],[0,5,6,7],807186432⟩

theorem verified0066_0053 : state0066_0053.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0054 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,6)],[0,5,6,7],806903808⟩

theorem verified0066_0054 : state0066_0054.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0055 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,5)],[0,5,6,7],806903808⟩

theorem verified0066_0055 : state0066_0055.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0056 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,0)],[0,5,6,7],814645248⟩

theorem verified0066_0056 : state0066_0056.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0057 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,5,9)],[0,5,6,7],803192832⟩

theorem verified0066_0057 : state0066_0057.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0058 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,6,9)],[0,5,6,7],803192832⟩

theorem verified0066_0058 : state0066_0058.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0059 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,6)],[0,5,6,7],812986368⟩

theorem verified0066_0059 : state0066_0059.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0060 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,5)],[0,5,6,7],812986368⟩

theorem verified0066_0060 : state0066_0060.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0061 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,7,2)],[0,5,6,7],805527552⟩

theorem verified0066_0061 : state0066_0061.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0062 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(5,0,4)],[0,4,6,7],902848512⟩

theorem verified0066_0062 : state0066_0062.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0063 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,5),(4,1,3)],[0,5,6,7],898056192⟩

theorem verified0066_0063 : state0066_0063.Tested ledger0066 ranks0066 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0066_0064 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,6),(4,1,3)],[0,5,6,7],897196032⟩

theorem verified0066_0064 : state0066_0064.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0065 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,7),(4,1,3)],[0,5,6,7],898056192⟩

theorem verified0066_0065 : state0066_0065.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0066 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,8),(4,1,3)],[0,5,6,7],898056192⟩

theorem verified0066_0066 : state0066_0066.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0067 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,2)],[0,4,5,6,7],746422272⟩

private def saved0066_0067 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0025 verified0066_0025 (
    PriceSearch.Saved.insert state0066_0026 verified0066_0026 (
    PriceSearch.Saved.insert state0066_0027 verified0066_0027 (
    PriceSearch.Saved.insert state0066_0028 verified0066_0028 (
    PriceSearch.Saved.insert state0066_0029 verified0066_0029 (
    PriceSearch.Saved.insert state0066_0030 verified0066_0030 (
    PriceSearch.Saved.insert state0066_0031 verified0066_0031 (
    PriceSearch.Saved.insert state0066_0032 verified0066_0032 (
    PriceSearch.Saved.insert state0066_0033 verified0066_0033 (
    PriceSearch.Saved.insert state0066_0034 verified0066_0034 (
    PriceSearch.Saved.insert state0066_0035 verified0066_0035 (
    PriceSearch.Saved.insert state0066_0036 verified0066_0036 (
    PriceSearch.Saved.insert state0066_0037 verified0066_0037 (
    PriceSearch.Saved.insert state0066_0038 verified0066_0038 (
    PriceSearch.Saved.insert state0066_0039 verified0066_0039 (
    PriceSearch.Saved.insert state0066_0040 verified0066_0040 (
    PriceSearch.Saved.insert state0066_0041 verified0066_0041 (
    PriceSearch.Saved.insert state0066_0042 verified0066_0042 (
    PriceSearch.Saved.insert state0066_0043 verified0066_0043 (
    PriceSearch.Saved.insert state0066_0044 verified0066_0044 (
    PriceSearch.Saved.insert state0066_0045 verified0066_0045 (
    PriceSearch.Saved.insert state0066_0046 verified0066_0046 (
    PriceSearch.Saved.insert state0066_0047 verified0066_0047 (
    PriceSearch.Saved.insert state0066_0048 verified0066_0048 (
    PriceSearch.Saved.insert state0066_0049 verified0066_0049 (
    PriceSearch.Saved.insert state0066_0050 verified0066_0050 (
    PriceSearch.Saved.insert state0066_0051 verified0066_0051 (
    PriceSearch.Saved.insert state0066_0052 verified0066_0052 (
    PriceSearch.Saved.insert state0066_0053 verified0066_0053 (
    PriceSearch.Saved.insert state0066_0054 verified0066_0054 (
    PriceSearch.Saved.insert state0066_0055 verified0066_0055 (
    PriceSearch.Saved.insert state0066_0056 verified0066_0056 (
    PriceSearch.Saved.insert state0066_0057 verified0066_0057 (
    PriceSearch.Saved.insert state0066_0058 verified0066_0058 (
    PriceSearch.Saved.insert state0066_0059 verified0066_0059 (
    PriceSearch.Saved.insert state0066_0060 verified0066_0060 (
    PriceSearch.Saved.insert state0066_0061 verified0066_0061 (
    PriceSearch.Saved.empty ledger0066 ranks0066)))))))))))))))))))))))))))))))))))))

theorem verified0066_0067 : state0066_0067.Tested ledger0066 ranks0066 :=
  saved0066_0067.completes state0066_0067 (by decide +kernel)

def state0066_0068 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,9)],[0,4,5,6,7],679698432⟩

private def saved0066_0068 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0062 verified0066_0062 (
    PriceSearch.Saved.empty ledger0066 ranks0066)

theorem verified0066_0068 : state0066_0068.Tested ledger0066 ranks0066 :=
  saved0066_0068.completes state0066_0068 (by decide +kernel)

def state0066_0069 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,3)],[0,4,5,6,7],677732352⟩

theorem verified0066_0069 : state0066_0069.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0070 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,4)],[0,4,5,6,7],677732352⟩

theorem verified0066_0070 : state0066_0070.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0071 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,9,2)],[0,4,5,6,7],644677632⟩

theorem verified0066_0071 : state0066_0071.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0072 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,6)],[0,4,5,6,7],673923072⟩

private def saved0066_0072 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0064 verified0066_0064 (
    PriceSearch.Saved.empty ledger0066 ranks0066)

theorem verified0066_0072 : state0066_0072.Tested ledger0066 ranks0066 :=
  saved0066_0072.completes state0066_0072 (by decide +kernel)

def state0066_0073 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,7)],[0,4,5,6,7],674783232⟩

private def saved0066_0073 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0065 verified0066_0065 (
    PriceSearch.Saved.empty ledger0066 ranks0066)

theorem verified0066_0073 : state0066_0073.Tested ledger0066 ranks0066 :=
  saved0066_0073.completes state0066_0073 (by decide +kernel)

def state0066_0074 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,8)],[0,4,5,6,7],674783232⟩

private def saved0066_0074 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0066 verified0066_0066 (
    PriceSearch.Saved.empty ledger0066 ranks0066)

theorem verified0066_0074 : state0066_0074.Tested ledger0066 ranks0066 :=
  saved0066_0074.completes state0066_0074 (by decide +kernel)

def state0066_0075 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,0)],[0,4,5,6,7],646643712⟩

theorem verified0066_0075 : state0066_0075.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0076 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,5)],[0,4,5,6,7],675643392⟩

private def saved0066_0076 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0063 verified0066_0063 (
    PriceSearch.Saved.empty ledger0066 ranks0066)

theorem verified0066_0076 : state0066_0076.Tested ledger0066 ranks0066 :=
  saved0066_0076.completes state0066_0076 (by decide +kernel)

def state0066_0077 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,4,2)],[0,4,5,6,7],637304832⟩

theorem verified0066_0077 : state0066_0077.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0078 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,3,2)],[0,4,5,6,7],637304832⟩

theorem verified0066_0078 : state0066_0078.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0079 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,5,2)],[0,4,5,6,7],636321792⟩

theorem verified0066_0079 : state0066_0079.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0080 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,6,2)],[0,4,5,6,7],636321792⟩

theorem verified0066_0080 : state0066_0080.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0081 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,7,2)],[0,4,5,6,7],634601472⟩

theorem verified0066_0081 : state0066_0081.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0082 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,8,2)],[0,4,5,6,7],634601472⟩

theorem verified0066_0082 : state0066_0082.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0083 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,0,2)],[0,4,5,6,7],625016832⟩

theorem verified0066_0083 : state0066_0083.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0084 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,2),(5,0,4)],[0,4,6,7],905859072⟩

theorem verified0066_0084 : state0066_0084.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0085 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,2),(5,0,1)],[0,4,6,7],841838592⟩

theorem verified0066_0085 : state0066_0085.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0086 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,2)],[0,4,5,6,7],685719552⟩

private def saved0066_0086 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0084 verified0066_0084 (
    PriceSearch.Saved.insert state0066_0085 verified0066_0085 (
    PriceSearch.Saved.empty ledger0066 ranks0066))

theorem verified0066_0086 : state0066_0086.Tested ledger0066 ranks0066 :=
  saved0066_0086.completes state0066_0086 (by decide +kernel)

def state0066_0087 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,9)],[0,4,5,6,7],656314368⟩

theorem verified0066_0087 : state0066_0087.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0088 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,9),(2,1,10)],[0,4,5,6,7],638717952⟩

theorem verified0066_0088 : state0066_0088.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0089 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,3)],[0,4,5,6,7],638220288⟩

theorem verified0066_0089 : state0066_0089.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0090 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,7)],[0,4,5,6,7],633550848⟩

theorem verified0066_0090 : state0066_0090.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0091 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,8)],[0,4,5,6,7],633550848⟩

theorem verified0066_0091 : state0066_0091.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0092 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,5)],[0,4,5,6,7],629194752⟩

theorem verified0066_0092 : state0066_0092.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0093 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,5),(2,1,2),(4,1,3)],[0,5,6,7],904077312⟩

theorem verified0066_0093 : state0066_0093.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0094 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,5),(2,1,2)],[0,4,5,6,7],687685632⟩

private def saved0066_0094 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0093 verified0066_0093 (
    PriceSearch.Saved.empty ledger0066 ranks0066)

theorem verified0066_0094 : state0066_0094.Tested ledger0066 ranks0066 :=
  saved0066_0094.completes state0066_0094 (by decide +kernel)

def state0066_0095 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,5),(2,1,5)],[0,4,5,6,7],641753088⟩

theorem verified0066_0095 : state0066_0095.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0096 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,9)],[0,4,5,6,7],633950208⟩

theorem verified0066_0096 : state0066_0096.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0097 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,5),(2,1,3)],[0,4,5,6,7],632721408⟩

theorem verified0066_0097 : state0066_0097.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0098 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,5),(2,1,7)],[0,4,5,6,7],628051968⟩

theorem verified0066_0098 : state0066_0098.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0099 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,3),(2,1,2),(4,1,3)],[0,5,6,7],904937472⟩

theorem verified0066_0099 : state0066_0099.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0100 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(2,1,2)],[0,4,5,6,7],683753472⟩

private def saved0066_0100 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0099 verified0066_0099 (
    PriceSearch.Saved.empty ledger0066 ranks0066)

theorem verified0066_0100 : state0066_0100.Tested ledger0066 ranks0066 :=
  saved0066_0100.completes state0066_0100 (by decide +kernel)

def state0066_0101 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(2,1,3)],[0,4,5,6,7],651853824⟩

theorem verified0066_0101 : state0066_0101.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0102 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,9)],[0,4,5,6,7],638220288⟩

theorem verified0066_0102 : state0066_0102.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0103 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(2,1,7)],[0,4,5,6,7],631922688⟩

theorem verified0066_0103 : state0066_0103.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0104 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(2,1,8)],[0,4,5,6,7],631431168⟩

theorem verified0066_0104 : state0066_0104.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0105 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,4),(2,1,2)],[0,4,5,6,7],683753472⟩

theorem verified0066_0105 : state0066_0105.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0106 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,4),(2,1,4)],[0,4,5,6,7],651853824⟩

theorem verified0066_0106 : state0066_0106.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0107 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(4,1,3)],[0,2,5,6,7],678592512⟩

theorem verified0066_0107 : state0066_0107.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0108 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(4,1,4)],[0,2,5,6,7],645070848⟩

theorem verified0066_0108 : state0066_0108.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0109 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,7),(2,1,2),(5,0,4)],[0,4,6,7],899776512⟩

theorem verified0066_0109 : state0066_0109.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0110 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(2,1,2)],[0,4,5,6,7],680804352⟩

private def saved0066_0110 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0109 verified0066_0109 (
    PriceSearch.Saved.empty ledger0066 ranks0066)

theorem verified0066_0110 : state0066_0110.Tested ledger0066 ranks0066 :=
  saved0066_0110.completes state0066_0110 (by decide +kernel)

def state0066_0111 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(2,1,7)],[0,4,5,6,7],645193728⟩

theorem verified0066_0111 : state0066_0111.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0112 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,9)],[0,4,5,6,7],633550848⟩

theorem verified0066_0112 : state0066_0112.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0113 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(2,1,3)],[0,4,5,6,7],631922688⟩

theorem verified0066_0113 : state0066_0113.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0114 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(2,1,8)],[0,4,5,6,7],628113408⟩

theorem verified0066_0114 : state0066_0114.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0115 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,8),(2,1,2),(5,0,4)],[0,4,6,7],901496832⟩

theorem verified0066_0115 : state0066_0115.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0116 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(2,1,2)],[0,4,5,6,7],680804352⟩

private def saved0066_0116 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0115 verified0066_0115 (
    PriceSearch.Saved.empty ledger0066 ranks0066)

theorem verified0066_0116 : state0066_0116.Tested ledger0066 ranks0066 :=
  saved0066_0116.completes state0066_0116 (by decide +kernel)

def state0066_0117 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(2,1,8)],[0,4,5,6,7],645193728⟩

theorem verified0066_0117 : state0066_0117.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0118 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,9)],[0,4,5,6,7],633550848⟩

theorem verified0066_0118 : state0066_0118.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0119 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(2,1,3)],[0,4,5,6,7],631431168⟩

theorem verified0066_0119 : state0066_0119.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0120 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(2,1,7)],[0,4,5,6,7],628113408⟩

theorem verified0066_0120 : state0066_0120.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0121 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,6),(4,1,3),(5,0,4)],[0,2,6,7],891543552⟩

theorem verified0066_0121 : state0066_0121.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0122 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(4,1,3)],[0,2,5,6,7],675889152⟩

private def saved0066_0122 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0121 verified0066_0121 (
    PriceSearch.Saved.empty ledger0066 ranks0066)

theorem verified0066_0122 : state0066_0122.Tested ledger0066 ranks0066 :=
  saved0066_0122.completes state0066_0122 (by decide +kernel)

def state0066_0123 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(4,1,9)],[0,2,5,6,7],620900352⟩

theorem verified0066_0123 : state0066_0123.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0124 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(4,1,8)],[0,2,5,6,7],618995712⟩

theorem verified0066_0124 : state0066_0124.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0125 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],448806912⟩

private def saved0066_0125 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0122 verified0066_0122 (
    PriceSearch.Saved.insert state0066_0123 verified0066_0123 (
    PriceSearch.Saved.insert state0066_0124 verified0066_0124 (
    PriceSearch.Saved.empty ledger0066 ranks0066)))

theorem verified0066_0125 : state0066_0125.Tested ledger0066 ranks0066 :=
  saved0066_0125.completes state0066_0125 (by decide +kernel)

def state0066_0126 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],458022912⟩

private def saved0066_0126 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0105 verified0066_0105 (
    PriceSearch.Saved.insert state0066_0106 verified0066_0106 (
    PriceSearch.Saved.empty ledger0066 ranks0066))

theorem verified0066_0126 : state0066_0126.Tested ledger0066 ranks0066 :=
  saved0066_0126.completes state0066_0126 (by decide +kernel)

def state0066_0127 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],455688192⟩

private def saved0066_0127 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0094 verified0066_0094 (
    PriceSearch.Saved.insert state0066_0095 verified0066_0095 (
    PriceSearch.Saved.insert state0066_0096 verified0066_0096 (
    PriceSearch.Saved.insert state0066_0097 verified0066_0097 (
    PriceSearch.Saved.insert state0066_0098 verified0066_0098 (
    PriceSearch.Saved.empty ledger0066 ranks0066)))))

theorem verified0066_0127 : state0066_0127.Tested ledger0066 ranks0066 :=
  saved0066_0127.completes state0066_0127 (by decide +kernel)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0066_0128 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],460849152⟩

private def saved0066_0128 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0086 verified0066_0086 (
    PriceSearch.Saved.insert state0066_0087 verified0066_0087 (
    PriceSearch.Saved.insert state0066_0088 verified0066_0088 (
    PriceSearch.Saved.insert state0066_0089 verified0066_0089 (
    PriceSearch.Saved.insert state0066_0090 verified0066_0090 (
    PriceSearch.Saved.insert state0066_0091 verified0066_0091 (
    PriceSearch.Saved.insert state0066_0092 verified0066_0092 (
    PriceSearch.Saved.empty ledger0066 ranks0066)))))))

theorem verified0066_0128 : state0066_0128.Tested ledger0066 ranks0066 :=
  saved0066_0128.completes state0066_0128 (by decide +kernel)

def state0066_0129 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],458022912⟩

private def saved0066_0129 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0100 verified0066_0100 (
    PriceSearch.Saved.insert state0066_0101 verified0066_0101 (
    PriceSearch.Saved.insert state0066_0102 verified0066_0102 (
    PriceSearch.Saved.insert state0066_0103 verified0066_0103 (
    PriceSearch.Saved.insert state0066_0104 verified0066_0104 (
    PriceSearch.Saved.empty ledger0066 ranks0066)))))

theorem verified0066_0129 : state0066_0129.Tested ledger0066 ranks0066 :=
  saved0066_0129.completes state0066_0129 (by decide +kernel)

def state0066_0130 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],455073792⟩

private def saved0066_0130 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0116 verified0066_0116 (
    PriceSearch.Saved.insert state0066_0117 verified0066_0117 (
    PriceSearch.Saved.insert state0066_0118 verified0066_0118 (
    PriceSearch.Saved.insert state0066_0119 verified0066_0119 (
    PriceSearch.Saved.insert state0066_0120 verified0066_0120 (
    PriceSearch.Saved.empty ledger0066 ranks0066)))))

theorem verified0066_0130 : state0066_0130.Tested ledger0066 ranks0066 :=
  saved0066_0130.completes state0066_0130 (by decide +kernel)

def state0066_0131 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],455073792⟩

private def saved0066_0131 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0110 verified0066_0110 (
    PriceSearch.Saved.insert state0066_0111 verified0066_0111 (
    PriceSearch.Saved.insert state0066_0112 verified0066_0112 (
    PriceSearch.Saved.insert state0066_0113 verified0066_0113 (
    PriceSearch.Saved.insert state0066_0114 verified0066_0114 (
    PriceSearch.Saved.empty ledger0066 ranks0066)))))

theorem verified0066_0131 : state0066_0131.Tested ledger0066 ranks0066 :=
  saved0066_0131.completes state0066_0131 (by decide +kernel)

def state0066_0132 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],447578112⟩

private def saved0066_0132 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0107 verified0066_0107 (
    PriceSearch.Saved.insert state0066_0108 verified0066_0108 (
    PriceSearch.Saved.empty ledger0066 ranks0066))

theorem verified0066_0132 : state0066_0132.Tested ledger0066 ranks0066 :=
  saved0066_0132.completes state0066_0132 (by decide +kernel)

def state0066_0133 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,2)],[0,2,4,5,6,7],406659072⟩

theorem verified0066_0133 : state0066_0133.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0134 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],507789312⟩

private def saved0066_0134 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0067 verified0066_0067 (
    PriceSearch.Saved.insert state0066_0068 verified0066_0068 (
    PriceSearch.Saved.insert state0066_0069 verified0066_0069 (
    PriceSearch.Saved.insert state0066_0070 verified0066_0070 (
    PriceSearch.Saved.insert state0066_0071 verified0066_0071 (
    PriceSearch.Saved.insert state0066_0072 verified0066_0072 (
    PriceSearch.Saved.insert state0066_0073 verified0066_0073 (
    PriceSearch.Saved.insert state0066_0074 verified0066_0074 (
    PriceSearch.Saved.insert state0066_0075 verified0066_0075 (
    PriceSearch.Saved.insert state0066_0076 verified0066_0076 (
    PriceSearch.Saved.insert state0066_0077 verified0066_0077 (
    PriceSearch.Saved.insert state0066_0078 verified0066_0078 (
    PriceSearch.Saved.insert state0066_0079 verified0066_0079 (
    PriceSearch.Saved.insert state0066_0080 verified0066_0080 (
    PriceSearch.Saved.insert state0066_0081 verified0066_0081 (
    PriceSearch.Saved.insert state0066_0082 verified0066_0082 (
    PriceSearch.Saved.insert state0066_0083 verified0066_0083 (
    PriceSearch.Saved.empty ledger0066 ranks0066)))))))))))))))))

theorem verified0066_0134 : state0066_0134.Tested ledger0066 ranks0066 :=
  saved0066_0134.completes state0066_0134 (by decide +kernel)

def state0066_0135 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,2)],[0,2,4,5,6,7],400146432⟩

theorem verified0066_0135 : state0066_0135.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0136 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,2)],[0,2,4,5,6,7],400146432⟩

theorem verified0066_0136 : state0066_0136.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0137 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,2)],[0,2,4,5,6,7],399409152⟩

theorem verified0066_0137 : state0066_0137.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0138 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,2)],[0,2,4,5,6,7],397443072⟩

theorem verified0066_0138 : state0066_0138.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0139 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,2)],[0,2,4,5,6,7],397443072⟩

theorem verified0066_0139 : state0066_0139.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0140 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,1,2)],[0,2,4,5,6,7],381960192⟩

theorem verified0066_0140 : state0066_0140.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0141 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,5,2)],[0,2,4,5,6,7],394248192⟩

theorem verified0066_0141 : state0066_0141.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0142 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,1,9)],[0,2,4,5,6,7],334159872⟩

theorem verified0066_0142 : state0066_0142.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0143 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,1,6)],[0,2,4,5,6,7],329859072⟩

theorem verified0066_0143 : state0066_0143.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0144 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,1,3)],[0,2,4,5,6,7],331333632⟩

theorem verified0066_0144 : state0066_0144.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0145 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,1,4)],[0,2,4,5,6,7],331333632⟩

theorem verified0066_0145 : state0066_0145.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0146 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,5)],[0,2,4,5,6,7],354680832⟩

theorem verified0066_0146 : state0066_0146.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0147 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,5)],[0,2,4,5,6,7],352960512⟩

theorem verified0066_0147 : state0066_0147.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0148 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,3)],[0,2,4,5,6,7],355540992⟩

theorem verified0066_0148 : state0066_0148.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0149 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,8)],[0,2,4,5,6,7],347676672⟩

theorem verified0066_0149 : state0066_0149.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0150 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,7)],[0,2,4,5,6,7],347676672⟩

theorem verified0066_0150 : state0066_0150.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0151 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,5,6)],[0,2,4,5,6,7],339935232⟩

theorem verified0066_0151 : state0066_0151.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0152 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,7)],[0,2,4,5,6,7],351793152⟩

theorem verified0066_0152 : state0066_0152.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0153 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,8)],[0,2,4,5,6,7],351793152⟩

theorem verified0066_0153 : state0066_0153.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0154 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,3)],[0,2,4,5,6,7],350072832⟩

theorem verified0066_0154 : state0066_0154.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0155 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,9,10)],[0,2,4,5,6,7],347738112⟩

theorem verified0066_0155 : state0066_0155.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0156 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,6)],[0,2,4,5,6,7],345587712⟩

theorem verified0066_0156 : state0066_0156.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0157 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,4)],[0,2,4,5,6,7],355540992⟩

theorem verified0066_0157 : state0066_0157.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0158 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,4)],[0,2,4,5,6,7],350072832⟩

theorem verified0066_0158 : state0066_0158.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0159 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,6,9)],[0,2,4,5,6,7],349888512⟩

theorem verified0066_0159 : state0066_0159.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0160 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,3,9)],[0,2,4,5,6,7],345403392⟩

theorem verified0066_0160 : state0066_0160.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0161 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,9)],[0,2,4,5,6,7],345403392⟩

theorem verified0066_0161 : state0066_0161.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0162 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,9)],[0,2,4,5,6,7],343683072⟩

theorem verified0066_0162 : state0066_0162.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0163 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,8,9)],[0,2,4,5,6,7],343683072⟩

theorem verified0066_0163 : state0066_0163.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0164 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,8)],[0,2,4,5,6,7],344973312⟩

theorem verified0066_0164 : state0066_0164.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0165 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,5,9)],[0,2,4,5,6,7],342515712⟩

theorem verified0066_0165 : state0066_0165.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0166 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,1)],[0,2,4,5,6,7],361316352⟩

theorem verified0066_0166 : state0066_0166.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0167 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,5)],[0,2,4,5,6,7],347676672⟩

theorem verified0066_0167 : state0066_0167.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0168 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,5)],[0,2,4,5,6,7],347676672⟩

theorem verified0066_0168 : state0066_0168.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0169 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,8)],[0,2,4,5,6,7],348291072⟩

theorem verified0066_0169 : state0066_0169.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0170 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,7)],[0,2,4,5,6,7],348291072⟩

theorem verified0066_0170 : state0066_0170.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0171 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,3)],[0,2,4,5,6,7],349396992⟩

theorem verified0066_0171 : state0066_0171.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0172 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,4)],[0,2,4,5,6,7],349396992⟩

theorem verified0066_0172 : state0066_0172.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0173 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,5)],[0,2,4,5,6,7],342024192⟩

theorem verified0066_0173 : state0066_0173.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0174 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,5)],[0,2,4,5,6,7],342024192⟩

theorem verified0066_0174 : state0066_0174.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0175 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,4)],[0,2,4,5,6,7],344850432⟩

theorem verified0066_0175 : state0066_0175.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0176 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,3)],[0,2,4,5,6,7],344850432⟩

theorem verified0066_0176 : state0066_0176.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0177 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,7)],[0,2,4,5,6,7],347185152⟩

theorem verified0066_0177 : state0066_0177.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0178 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,8)],[0,2,4,5,6,7],347185152⟩

theorem verified0066_0178 : state0066_0178.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0179 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,7)],[0,2,4,5,6,7],344973312⟩

theorem verified0066_0179 : state0066_0179.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0180 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,6)],[0,2,4,5,6,7],340426752⟩

theorem verified0066_0180 : state0066_0180.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0181 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,6)],[0,2,4,5,6,7],340426752⟩

theorem verified0066_0181 : state0066_0181.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0182 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,3)],[0,2,4,5,6,7],341532672⟩

theorem verified0066_0182 : state0066_0182.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0183 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(4,1,3)],[0,1,2,5,6,7],423493632⟩

theorem verified0066_0183 : state0066_0183.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0184 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(4,1,9)],[0,1,2,5,6,7],397197312⟩

theorem verified0066_0184 : state0066_0184.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0185 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(4,1,4)],[0,1,2,5,6,7],415408128⟩

theorem verified0066_0185 : state0066_0185.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0186 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(4,1,3)],[0,1,2,5,6,7],421773312⟩

theorem verified0066_0186 : state0066_0186.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0187 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(4,1,3)],[0,1,2,5,6,7],409976832⟩

theorem verified0066_0187 : state0066_0187.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0188 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,0,2)],[0,2,4,5,6,7],397934592⟩

theorem verified0066_0188 : state0066_0188.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0189 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],274808832⟩

private def saved0066_0189 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0125 verified0066_0125 (
    PriceSearch.Saved.insert state0066_0126 verified0066_0126 (
    PriceSearch.Saved.insert state0066_0127 verified0066_0127 (
    PriceSearch.Saved.insert state0066_0128 verified0066_0128 (
    PriceSearch.Saved.insert state0066_0129 verified0066_0129 (
    PriceSearch.Saved.insert state0066_0130 verified0066_0130 (
    PriceSearch.Saved.insert state0066_0131 verified0066_0131 (
    PriceSearch.Saved.insert state0066_0132 verified0066_0132 (
    PriceSearch.Saved.insert state0066_0133 verified0066_0133 (
    PriceSearch.Saved.insert state0066_0134 verified0066_0134 (
    PriceSearch.Saved.insert state0066_0135 verified0066_0135 (
    PriceSearch.Saved.insert state0066_0136 verified0066_0136 (
    PriceSearch.Saved.insert state0066_0137 verified0066_0137 (
    PriceSearch.Saved.insert state0066_0138 verified0066_0138 (
    PriceSearch.Saved.insert state0066_0139 verified0066_0139 (
    PriceSearch.Saved.insert state0066_0140 verified0066_0140 (
    PriceSearch.Saved.insert state0066_0141 verified0066_0141 (
    PriceSearch.Saved.insert state0066_0142 verified0066_0142 (
    PriceSearch.Saved.insert state0066_0143 verified0066_0143 (
    PriceSearch.Saved.insert state0066_0144 verified0066_0144 (
    PriceSearch.Saved.insert state0066_0145 verified0066_0145 (
    PriceSearch.Saved.insert state0066_0146 verified0066_0146 (
    PriceSearch.Saved.insert state0066_0147 verified0066_0147 (
    PriceSearch.Saved.insert state0066_0148 verified0066_0148 (
    PriceSearch.Saved.insert state0066_0149 verified0066_0149 (
    PriceSearch.Saved.insert state0066_0150 verified0066_0150 (
    PriceSearch.Saved.insert state0066_0151 verified0066_0151 (
    PriceSearch.Saved.insert state0066_0152 verified0066_0152 (
    PriceSearch.Saved.insert state0066_0153 verified0066_0153 (
    PriceSearch.Saved.insert state0066_0154 verified0066_0154 (
    PriceSearch.Saved.insert state0066_0155 verified0066_0155 (
    PriceSearch.Saved.insert state0066_0156 verified0066_0156 (
    PriceSearch.Saved.insert state0066_0157 verified0066_0157 (
    PriceSearch.Saved.insert state0066_0158 verified0066_0158 (
    PriceSearch.Saved.insert state0066_0159 verified0066_0159 (
    PriceSearch.Saved.insert state0066_0160 verified0066_0160 (
    PriceSearch.Saved.insert state0066_0161 verified0066_0161 (
    PriceSearch.Saved.insert state0066_0162 verified0066_0162 (
    PriceSearch.Saved.insert state0066_0163 verified0066_0163 (
    PriceSearch.Saved.insert state0066_0164 verified0066_0164 (
    PriceSearch.Saved.insert state0066_0165 verified0066_0165 (
    PriceSearch.Saved.insert state0066_0166 verified0066_0166 (
    PriceSearch.Saved.insert state0066_0167 verified0066_0167 (
    PriceSearch.Saved.insert state0066_0168 verified0066_0168 (
    PriceSearch.Saved.insert state0066_0169 verified0066_0169 (
    PriceSearch.Saved.insert state0066_0170 verified0066_0170 (
    PriceSearch.Saved.insert state0066_0171 verified0066_0171 (
    PriceSearch.Saved.insert state0066_0172 verified0066_0172 (
    PriceSearch.Saved.insert state0066_0173 verified0066_0173 (
    PriceSearch.Saved.insert state0066_0174 verified0066_0174 (
    PriceSearch.Saved.insert state0066_0175 verified0066_0175 (
    PriceSearch.Saved.insert state0066_0176 verified0066_0176 (
    PriceSearch.Saved.insert state0066_0177 verified0066_0177 (
    PriceSearch.Saved.insert state0066_0178 verified0066_0178 (
    PriceSearch.Saved.insert state0066_0179 verified0066_0179 (
    PriceSearch.Saved.insert state0066_0180 verified0066_0180 (
    PriceSearch.Saved.insert state0066_0181 verified0066_0181 (
    PriceSearch.Saved.insert state0066_0182 verified0066_0182 (
    PriceSearch.Saved.empty ledger0066 ranks0066))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0066_0189 : state0066_0189.Tested ledger0066 ranks0066 :=
  saved0066_0189.completes state0066_0189 (by decide +kernel)

def state0066_0190 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,6)],[0,1,2,4,5,6,7],196411392⟩

theorem verified0066_0190 : state0066_0190.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0191 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,4)],[0,1,2,4,5,6,7],198623232⟩

private def saved0066_0191 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0186 verified0066_0186 (
    PriceSearch.Saved.empty ledger0066 ranks0066)

theorem verified0066_0191 : state0066_0191.Tested ledger0066 ranks0066 :=
  saved0066_0191.completes state0066_0191 (by decide +kernel)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0066_0192 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,8)],[0,1,2,4,5,6,7],190021632⟩

theorem verified0066_0192 : state0066_0192.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0193 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],194322432⟩

private def saved0066_0193 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0187 verified0066_0187 (
    PriceSearch.Saved.empty ledger0066 ranks0066)

theorem verified0066_0193 : state0066_0193.Tested ledger0066 ranks0066 :=
  saved0066_0193.completes state0066_0193 (by decide +kernel)

def state0066_0194 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,2)],[0,1,2,4,5,6,7],206487552⟩

private def saved0066_0194 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0183 verified0066_0183 (
    PriceSearch.Saved.insert state0066_0184 verified0066_0184 (
    PriceSearch.Saved.insert state0066_0185 verified0066_0185 (
    PriceSearch.Saved.empty ledger0066 ranks0066)))

theorem verified0066_0194 : state0066_0194.Tested ledger0066 ranks0066 :=
  saved0066_0194.completes state0066_0194 (by decide +kernel)

def state0066_0195 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,7)],[0,1,2,4,5,6,7],190021632⟩

theorem verified0066_0195 : state0066_0195.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0196 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,1)],[0,1,2,4,5,6,7],159424512⟩

theorem verified0066_0196 : state0066_0196.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0197 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,3)],[0,1,2,4,5,6,7],198623232⟩

theorem verified0066_0197 : state0066_0197.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0198 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,5)],[0,1,2,4,5,6,7],183631872⟩

private def saved0066_0198 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0188 verified0066_0188 (
    PriceSearch.Saved.empty ledger0066 ranks0066)

theorem verified0066_0198 : state0066_0198.Tested ledger0066 ranks0066 :=
  saved0066_0198.completes state0066_0198 (by decide +kernel)

def state0066_0199 : PriceSearch.SearchPosition := ⟨7,9,[(3,4,1)],[0,1,2,4,5,6,7],158810112⟩

theorem verified0066_0199 : state0066_0199.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0200 : PriceSearch.SearchPosition := ⟨7,9,[(3,5,1)],[0,1,2,4,5,6,7],150700032⟩

theorem verified0066_0200 : state0066_0200.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0201 : PriceSearch.SearchPosition := ⟨7,9,[(3,2,1)],[0,1,2,4,5,6,7],157335552⟩

theorem verified0066_0201 : state0066_0201.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0202 : PriceSearch.SearchPosition := ⟨7,9,[(3,7,1)],[0,1,2,4,5,6,7],150208512⟩

theorem verified0066_0202 : state0066_0202.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0203 : PriceSearch.SearchPosition := ⟨7,9,[(3,3,1)],[0,1,2,4,5,6,7],158810112⟩

theorem verified0066_0203 : state0066_0203.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0204 : PriceSearch.SearchPosition := ⟨7,9,[(3,6,1)],[0,1,2,4,5,6,7],149962752⟩

theorem verified0066_0204 : state0066_0204.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0205 : PriceSearch.SearchPosition := ⟨7,9,[(3,8,1)],[0,1,2,4,5,6,7],150208512⟩

theorem verified0066_0205 : state0066_0205.Tested ledger0066 ranks0066 :=
  by decide +kernel

def state0066_0206 : PriceSearch.SearchPosition := ledger0066.rootPosition

private def saved0066_0206 : PriceSearch.Saved ledger0066 ranks0066 :=
  PriceSearch.Saved.insert state0066_0189 verified0066_0189 (
    PriceSearch.Saved.insert state0066_0190 verified0066_0190 (
    PriceSearch.Saved.insert state0066_0191 verified0066_0191 (
    PriceSearch.Saved.insert state0066_0192 verified0066_0192 (
    PriceSearch.Saved.insert state0066_0193 verified0066_0193 (
    PriceSearch.Saved.insert state0066_0194 verified0066_0194 (
    PriceSearch.Saved.insert state0066_0195 verified0066_0195 (
    PriceSearch.Saved.insert state0066_0196 verified0066_0196 (
    PriceSearch.Saved.insert state0066_0197 verified0066_0197 (
    PriceSearch.Saved.insert state0066_0198 verified0066_0198 (
    PriceSearch.Saved.insert state0066_0199 verified0066_0199 (
    PriceSearch.Saved.insert state0066_0200 verified0066_0200 (
    PriceSearch.Saved.insert state0066_0201 verified0066_0201 (
    PriceSearch.Saved.insert state0066_0202 verified0066_0202 (
    PriceSearch.Saved.insert state0066_0203 verified0066_0203 (
    PriceSearch.Saved.insert state0066_0204 verified0066_0204 (
    PriceSearch.Saved.insert state0066_0205 verified0066_0205 (
    PriceSearch.Saved.empty ledger0066 ranks0066)))))))))))))))))

theorem verified0066_0206 : state0066_0206.Tested ledger0066 ranks0066 :=
  saved0066_0206.completes state0066_0206 (by decide +kernel)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0066 : ledger0066.sortedSlot ranks0066 0=true :=
  by decide +kernel

private theorem ordered_1_0066 : ledger0066.sortedSlot ranks0066 1=true :=
  by decide +kernel

private theorem ordered_2_0066 : ledger0066.sortedSlot ranks0066 2=true :=
  by decide +kernel

private theorem ordered_3_0066 : ledger0066.sortedSlot ranks0066 3=true :=
  by decide +kernel

private theorem ordered_4_0066 : ledger0066.sortedSlot ranks0066 4=true :=
  by decide +kernel

private theorem ordered_5_0066 : ledger0066.sortedSlot ranks0066 5=true :=
  by decide +kernel

private theorem ordered_6_0066 : ledger0066.sortedSlot ranks0066 6=true :=
  by decide +kernel

private theorem ordered_7_0066 : ledger0066.sortedSlot ranks0066 7=true :=
  by decide +kernel

private theorem names_0_0066 : ledger0066.coveredSlot ranks0066 0=true :=
  by decide +kernel

private theorem names_1_0066 : ledger0066.coveredSlot ranks0066 1=true :=
  by decide +kernel

private theorem names_2_0066 : ledger0066.coveredSlot ranks0066 2=true :=
  by decide +kernel

private theorem names_3_0066 : ledger0066.coveredSlot ranks0066 3=true :=
  by decide +kernel

private theorem names_4_0066 : ledger0066.coveredSlot ranks0066 4=true :=
  by decide +kernel

private theorem names_5_0066 : ledger0066.coveredSlot ranks0066 5=true :=
  by decide +kernel

private theorem names_6_0066 : ledger0066.coveredSlot ranks0066 6=true :=
  by decide +kernel

private theorem names_7_0066 : ledger0066.coveredSlot ranks0066 7=true :=
  by decide +kernel

private theorem checkedSlots0066 : ledger0066.slotChecks ranks0066=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0066.sortedSlot ranks0066 u && ledger0066.coveredSlot ranks0066 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0066,names_0_0066⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0066,names_1_0066⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0066,names_2_0066⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0066,names_3_0066⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0066,names_4_0066⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0066,names_5_0066⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0066,names_6_0066⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0066,names_7_0066⟩)

private theorem pair0_1_0066 : ledger0066.rawTestPair ranks0066 0 1=true :=
  by decide +kernel

private theorem pair0_2_0066 : ledger0066.rawTestPair ranks0066 0 2=true :=
  by decide +kernel

private theorem pair0_3_0066 : ledger0066.rawTestPair ranks0066 0 3=true :=
  by decide +kernel

private theorem pair0_4_0066 : ledger0066.rawTestPair ranks0066 0 4=true :=
  by decide +kernel

private theorem pair0_5_0066 : ledger0066.rawTestPair ranks0066 0 5=true :=
  by decide +kernel

private theorem pair0_6_0066 : ledger0066.rawTestPair ranks0066 0 6=true :=
  by decide +kernel

private theorem pair0_7_0066 : ledger0066.rawTestPair ranks0066 0 7=true :=
  by decide +kernel

private theorem pairs0_0066 : (List.finRange 8).all (ledger0066.rawTestPair ranks0066 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0066.rawTestPair ranks0066 0)
    (by decide +kernel) pair0_1_0066 pair0_2_0066 pair0_3_0066 pair0_4_0066 pair0_5_0066 pair0_6_0066 pair0_7_0066

private theorem pairs1_0066 : (List.finRange 8).all (ledger0066.rawTestPair ranks0066 1)=true :=
  by decide +kernel

private theorem pairs2_0066 : (List.finRange 8).all (ledger0066.rawTestPair ranks0066 2)=true :=
  by decide +kernel

private theorem pairs3_0066 : (List.finRange 8).all (ledger0066.rawTestPair ranks0066 3)=true :=
  by decide +kernel

private theorem pairs4_0066 : (List.finRange 8).all (ledger0066.rawTestPair ranks0066 4)=true :=
  by decide +kernel

private theorem pairs5_0066 : (List.finRange 8).all (ledger0066.rawTestPair ranks0066 5)=true :=
  by decide +kernel

private theorem pairs6_0066 : (List.finRange 8).all (ledger0066.rawTestPair ranks0066 6)=true :=
  by decide +kernel

private theorem pairs7_0066 : (List.finRange 8).all (ledger0066.rawTestPair ranks0066 7)=true :=
  by decide +kernel

private theorem tail_0_0066 : ledger0066.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0066 : ledger0066.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0066 : ledger0066.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0066 : ledger0066.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0066 : ledger0066.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0066 : ledger0066.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0066 : ledger0066.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0066 : ledger0066.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0066 : ledger0066.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0066 : ledger0066.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0066 : ledger0066.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0066 : ledger0066.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0066 : ledger0066.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0066 : ledger0066.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0066 : ledger0066.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0066 : ledger0066.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0066 : ledger0066.searchHeader ranks0066=true :=
  ledger0066.header_of_parts ranks0066 checkedSlots0066
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0066.rawTestPair ranks0066 u)) pairs0_0066 pairs1_0066 pairs2_0066 pairs3_0066 pairs4_0066 pairs5_0066 pairs6_0066 pairs7_0066)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0066.tailWindow) tail_0_0066 tail_1_0066 tail_2_0066 tail_3_0066 tail_4_0066 tail_5_0066 tail_6_0066 tail_7_0066 tail_8_0066 tail_9_0066 tail_10_0066 tail_11_0066 tail_12_0066 tail_13_0066 tail_14_0066 tail_15_0066)

theorem covered0066 : ledger0066.Certificate :=
  ledger0066.certificate_search ranks0066 checkedHeader0066 Subtrees.verified0066_0206

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0214 : ledger0214.sortedSlot ranks0214 0=true :=
  by decide +kernel

private theorem ordered_1_0214 : ledger0214.sortedSlot ranks0214 1=true :=
  by decide +kernel

private theorem ordered_2_0214 : ledger0214.sortedSlot ranks0214 2=true :=
  by decide +kernel

private theorem ordered_3_0214 : ledger0214.sortedSlot ranks0214 3=true :=
  by decide +kernel

private theorem ordered_4_0214 : ledger0214.sortedSlot ranks0214 4=true :=
  by decide +kernel

private theorem ordered_5_0214 : ledger0214.sortedSlot ranks0214 5=true :=
  by decide +kernel

private theorem ordered_6_0214 : ledger0214.sortedSlot ranks0214 6=true :=
  by decide +kernel

private theorem ordered_7_0214 : ledger0214.sortedSlot ranks0214 7=true :=
  by decide +kernel

private theorem names_0_0214 : ledger0214.coveredSlot ranks0214 0=true :=
  by decide +kernel

private theorem names_1_0214 : ledger0214.coveredSlot ranks0214 1=true :=
  by decide +kernel

private theorem names_2_0214 : ledger0214.coveredSlot ranks0214 2=true :=
  by decide +kernel

private theorem names_3_0214 : ledger0214.coveredSlot ranks0214 3=true :=
  by decide +kernel

private theorem names_4_0214 : ledger0214.coveredSlot ranks0214 4=true :=
  by decide +kernel

private theorem names_5_0214 : ledger0214.coveredSlot ranks0214 5=true :=
  by decide +kernel

private theorem names_6_0214 : ledger0214.coveredSlot ranks0214 6=true :=
  by decide +kernel

private theorem names_7_0214 : ledger0214.coveredSlot ranks0214 7=true :=
  by decide +kernel

private theorem checkedSlots0214 : ledger0214.slotChecks ranks0214=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0214.sortedSlot ranks0214 u && ledger0214.coveredSlot ranks0214 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0214,names_0_0214⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0214,names_1_0214⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0214,names_2_0214⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0214,names_3_0214⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0214,names_4_0214⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0214,names_5_0214⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0214,names_6_0214⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0214,names_7_0214⟩)

private theorem pair0_1_0214 : ledger0214.rawTestPair ranks0214 0 1=true :=
  by decide +kernel

private theorem pair0_2_0214 : ledger0214.rawTestPair ranks0214 0 2=true :=
  by decide +kernel

private theorem pair0_3_0214 : ledger0214.rawTestPair ranks0214 0 3=true :=
  by decide +kernel

private theorem pair0_4_0214 : ledger0214.rawTestPair ranks0214 0 4=true :=
  by decide +kernel

private theorem pair0_5_0214 : ledger0214.rawTestPair ranks0214 0 5=true :=
  by decide +kernel

private theorem pair0_6_0214 : ledger0214.rawTestPair ranks0214 0 6=true :=
  by decide +kernel

private theorem pair0_7_0214 : ledger0214.rawTestPair ranks0214 0 7=true :=
  by decide +kernel

private theorem pairs0_0214 : (List.finRange 8).all (ledger0214.rawTestPair ranks0214 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0214.rawTestPair ranks0214 0)
    (by decide +kernel) pair0_1_0214 pair0_2_0214 pair0_3_0214 pair0_4_0214 pair0_5_0214 pair0_6_0214 pair0_7_0214

private theorem pairs1_0214 : (List.finRange 8).all (ledger0214.rawTestPair ranks0214 1)=true :=
  by decide +kernel

private theorem pairs2_0214 : (List.finRange 8).all (ledger0214.rawTestPair ranks0214 2)=true :=
  by decide +kernel

private theorem pairs3_0214 : (List.finRange 8).all (ledger0214.rawTestPair ranks0214 3)=true :=
  by decide +kernel

private theorem pairs4_0214 : (List.finRange 8).all (ledger0214.rawTestPair ranks0214 4)=true :=
  by decide +kernel

private theorem pairs5_0214 : (List.finRange 8).all (ledger0214.rawTestPair ranks0214 5)=true :=
  by decide +kernel

private theorem pairs6_0214 : (List.finRange 8).all (ledger0214.rawTestPair ranks0214 6)=true :=
  by decide +kernel

private theorem pairs7_0214 : (List.finRange 8).all (ledger0214.rawTestPair ranks0214 7)=true :=
  by decide +kernel

private theorem tail_0_0214 : ledger0214.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0214 : ledger0214.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0214 : ledger0214.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0214 : ledger0214.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0214 : ledger0214.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0214 : ledger0214.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0214 : ledger0214.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0214 : ledger0214.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0214 : ledger0214.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0214 : ledger0214.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0214 : ledger0214.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0214 : ledger0214.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0214 : ledger0214.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0214 : ledger0214.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0214 : ledger0214.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0214 : ledger0214.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0214 : ledger0214.searchHeader ranks0214=true :=
  ledger0214.header_of_parts ranks0214 checkedSlots0214
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0214.rawTestPair ranks0214 u)) pairs0_0214 pairs1_0214 pairs2_0214 pairs3_0214 pairs4_0214 pairs5_0214 pairs6_0214 pairs7_0214)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0214.tailWindow) tail_0_0214 tail_1_0214 tail_2_0214 tail_3_0214 tail_4_0214 tail_5_0214 tail_6_0214 tail_7_0214 tail_8_0214 tail_9_0214 tail_10_0214 tail_11_0214 tail_12_0214 tail_13_0214 tail_14_0214 tail_15_0214)

theorem covered0214 : ledger0214.Certificate :=
  ledger0214.certificate_search ranks0214 checkedHeader0214 (by decide +kernel)

end Levine.BookPair.PriceChecks
