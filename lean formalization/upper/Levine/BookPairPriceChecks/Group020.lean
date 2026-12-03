import Levine.BookPairPriceData.Part036
import Levine.BookPairPriceData.Part037
import Levine.BookPairPriceRankData.Part036
import Levine.BookPairPriceRankData.Part037
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0386 : ledger0386.sortedSlot ranks0386 0=true :=
  by decide +kernel

private theorem ordered_1_0386 : ledger0386.sortedSlot ranks0386 1=true :=
  by decide +kernel

private theorem ordered_2_0386 : ledger0386.sortedSlot ranks0386 2=true :=
  by decide +kernel

private theorem ordered_3_0386 : ledger0386.sortedSlot ranks0386 3=true :=
  by decide +kernel

private theorem ordered_4_0386 : ledger0386.sortedSlot ranks0386 4=true :=
  by decide +kernel

private theorem ordered_5_0386 : ledger0386.sortedSlot ranks0386 5=true :=
  by decide +kernel

private theorem ordered_6_0386 : ledger0386.sortedSlot ranks0386 6=true :=
  by decide +kernel

private theorem ordered_7_0386 : ledger0386.sortedSlot ranks0386 7=true :=
  by decide +kernel

private theorem names_0_0386 : ledger0386.coveredSlot ranks0386 0=true :=
  by decide +kernel

private theorem names_1_0386 : ledger0386.coveredSlot ranks0386 1=true :=
  by decide +kernel

private theorem names_2_0386 : ledger0386.coveredSlot ranks0386 2=true :=
  by decide +kernel

private theorem names_3_0386 : ledger0386.coveredSlot ranks0386 3=true :=
  by decide +kernel

private theorem names_4_0386 : ledger0386.coveredSlot ranks0386 4=true :=
  by decide +kernel

private theorem names_5_0386 : ledger0386.coveredSlot ranks0386 5=true :=
  by decide +kernel

private theorem names_6_0386 : ledger0386.coveredSlot ranks0386 6=true :=
  by decide +kernel

private theorem names_7_0386 : ledger0386.coveredSlot ranks0386 7=true :=
  by decide +kernel

private theorem checkedSlots0386 : ledger0386.slotChecks ranks0386=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0386.sortedSlot ranks0386 u && ledger0386.coveredSlot ranks0386 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0386,names_0_0386⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0386,names_1_0386⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0386,names_2_0386⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0386,names_3_0386⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0386,names_4_0386⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0386,names_5_0386⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0386,names_6_0386⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0386,names_7_0386⟩)

private theorem pair0_1_0386 : ledger0386.rawTestPair ranks0386 0 1=true :=
  by decide +kernel

private theorem pair0_2_0386 : ledger0386.rawTestPair ranks0386 0 2=true :=
  by decide +kernel

private theorem pair0_3_0386 : ledger0386.rawTestPair ranks0386 0 3=true :=
  by decide +kernel

private theorem pair0_4_0386 : ledger0386.rawTestPair ranks0386 0 4=true :=
  by decide +kernel

private theorem pair0_5_0386 : ledger0386.rawTestPair ranks0386 0 5=true :=
  by decide +kernel

private theorem pair0_6_0386 : ledger0386.rawTestPair ranks0386 0 6=true :=
  by decide +kernel

private theorem pair0_7_0386 : ledger0386.rawTestPair ranks0386 0 7=true :=
  by decide +kernel

private theorem pairs0_0386 : (List.finRange 8).all (ledger0386.rawTestPair ranks0386 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0386.rawTestPair ranks0386 0)
    (by decide +kernel) pair0_1_0386 pair0_2_0386 pair0_3_0386 pair0_4_0386 pair0_5_0386 pair0_6_0386 pair0_7_0386

private theorem pairs1_0386 : (List.finRange 8).all (ledger0386.rawTestPair ranks0386 1)=true :=
  by decide +kernel

private theorem pairs2_0386 : (List.finRange 8).all (ledger0386.rawTestPair ranks0386 2)=true :=
  by decide +kernel

private theorem pairs3_0386 : (List.finRange 8).all (ledger0386.rawTestPair ranks0386 3)=true :=
  by decide +kernel

private theorem pairs4_0386 : (List.finRange 8).all (ledger0386.rawTestPair ranks0386 4)=true :=
  by decide +kernel

private theorem pairs5_0386 : (List.finRange 8).all (ledger0386.rawTestPair ranks0386 5)=true :=
  by decide +kernel

private theorem pairs6_0386 : (List.finRange 8).all (ledger0386.rawTestPair ranks0386 6)=true :=
  by decide +kernel

private theorem pairs7_0386 : (List.finRange 8).all (ledger0386.rawTestPair ranks0386 7)=true :=
  by decide +kernel

private theorem tail_0_0386 : ledger0386.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0386 : ledger0386.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0386 : ledger0386.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0386 : ledger0386.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0386 : ledger0386.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0386 : ledger0386.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0386 : ledger0386.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0386 : ledger0386.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0386 : ledger0386.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0386 : ledger0386.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0386 : ledger0386.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0386 : ledger0386.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0386 : ledger0386.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0386 : ledger0386.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0386 : ledger0386.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0386 : ledger0386.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0386 : ledger0386.searchHeader ranks0386=true :=
  ledger0386.header_of_parts ranks0386 checkedSlots0386
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0386.rawTestPair ranks0386 u)) pairs0_0386 pairs1_0386 pairs2_0386 pairs3_0386 pairs4_0386 pairs5_0386 pairs6_0386 pairs7_0386)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0386.tailWindow) tail_0_0386 tail_1_0386 tail_2_0386 tail_3_0386 tail_4_0386 tail_5_0386 tail_6_0386 tail_7_0386 tail_8_0386 tail_9_0386 tail_10_0386 tail_11_0386 tail_12_0386 tail_13_0386 tail_14_0386 tail_15_0386)

private def state0386_0000 : PriceSearch.SearchPosition := ledger0386.rootPosition

private theorem verified0386_0000 : state0386_0000.Tested ledger0386 ranks0386 :=
  by decide +kernel

theorem covered0386 : ledger0386.Certificate :=
  ledger0386.certificate_search ranks0386 checkedHeader0386 verified0386_0000

private theorem ordered_0_0399 : ledger0399.sortedSlot ranks0399 0=true :=
  by decide +kernel

private theorem ordered_1_0399 : ledger0399.sortedSlot ranks0399 1=true :=
  by decide +kernel

private theorem ordered_2_0399 : ledger0399.sortedSlot ranks0399 2=true :=
  by decide +kernel

private theorem ordered_3_0399 : ledger0399.sortedSlot ranks0399 3=true :=
  by decide +kernel

private theorem ordered_4_0399 : ledger0399.sortedSlot ranks0399 4=true :=
  by decide +kernel

private theorem ordered_5_0399 : ledger0399.sortedSlot ranks0399 5=true :=
  by decide +kernel

private theorem ordered_6_0399 : ledger0399.sortedSlot ranks0399 6=true :=
  by decide +kernel

private theorem ordered_7_0399 : ledger0399.sortedSlot ranks0399 7=true :=
  by decide +kernel

private theorem names_0_0399 : ledger0399.coveredSlot ranks0399 0=true :=
  by decide +kernel

private theorem names_1_0399 : ledger0399.coveredSlot ranks0399 1=true :=
  by decide +kernel

private theorem names_2_0399 : ledger0399.coveredSlot ranks0399 2=true :=
  by decide +kernel

private theorem names_3_0399 : ledger0399.coveredSlot ranks0399 3=true :=
  by decide +kernel

private theorem names_4_0399 : ledger0399.coveredSlot ranks0399 4=true :=
  by decide +kernel

private theorem names_5_0399 : ledger0399.coveredSlot ranks0399 5=true :=
  by decide +kernel

private theorem names_6_0399 : ledger0399.coveredSlot ranks0399 6=true :=
  by decide +kernel

private theorem names_7_0399 : ledger0399.coveredSlot ranks0399 7=true :=
  by decide +kernel

private theorem checkedSlots0399 : ledger0399.slotChecks ranks0399=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0399.sortedSlot ranks0399 u && ledger0399.coveredSlot ranks0399 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0399,names_0_0399⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0399,names_1_0399⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0399,names_2_0399⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0399,names_3_0399⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0399,names_4_0399⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0399,names_5_0399⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0399,names_6_0399⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0399,names_7_0399⟩)

private theorem pair0_1_0399 : ledger0399.rawTestPair ranks0399 0 1=true :=
  by decide +kernel

private theorem pair0_2_0399 : ledger0399.rawTestPair ranks0399 0 2=true :=
  by decide +kernel

private theorem pair0_3_0399 : ledger0399.rawTestPair ranks0399 0 3=true :=
  by decide +kernel

private theorem pair0_4_0399 : ledger0399.rawTestPair ranks0399 0 4=true :=
  by decide +kernel

private theorem pair0_5_0399 : ledger0399.rawTestPair ranks0399 0 5=true :=
  by decide +kernel

private theorem pair0_6_0399 : ledger0399.rawTestPair ranks0399 0 6=true :=
  by decide +kernel

private theorem pair0_7_0399 : ledger0399.rawTestPair ranks0399 0 7=true :=
  by decide +kernel

private theorem pairs0_0399 : (List.finRange 8).all (ledger0399.rawTestPair ranks0399 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0399.rawTestPair ranks0399 0)
    (by decide +kernel) pair0_1_0399 pair0_2_0399 pair0_3_0399 pair0_4_0399 pair0_5_0399 pair0_6_0399 pair0_7_0399

private theorem pairs1_0399 : (List.finRange 8).all (ledger0399.rawTestPair ranks0399 1)=true :=
  by decide +kernel

private theorem pairs2_0399 : (List.finRange 8).all (ledger0399.rawTestPair ranks0399 2)=true :=
  by decide +kernel

private theorem pairs3_0399 : (List.finRange 8).all (ledger0399.rawTestPair ranks0399 3)=true :=
  by decide +kernel

private theorem pairs4_0399 : (List.finRange 8).all (ledger0399.rawTestPair ranks0399 4)=true :=
  by decide +kernel

private theorem pairs5_0399 : (List.finRange 8).all (ledger0399.rawTestPair ranks0399 5)=true :=
  by decide +kernel

private theorem pairs6_0399 : (List.finRange 8).all (ledger0399.rawTestPair ranks0399 6)=true :=
  by decide +kernel

private theorem pairs7_0399 : (List.finRange 8).all (ledger0399.rawTestPair ranks0399 7)=true :=
  by decide +kernel

private theorem tail_0_0399 : ledger0399.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0399 : ledger0399.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0399 : ledger0399.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0399 : ledger0399.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0399 : ledger0399.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0399 : ledger0399.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0399 : ledger0399.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0399 : ledger0399.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0399 : ledger0399.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0399 : ledger0399.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0399 : ledger0399.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0399 : ledger0399.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0399 : ledger0399.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0399 : ledger0399.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0399 : ledger0399.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0399 : ledger0399.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0399 : ledger0399.searchHeader ranks0399=true :=
  ledger0399.header_of_parts ranks0399 checkedSlots0399
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0399.rawTestPair ranks0399 u)) pairs0_0399 pairs1_0399 pairs2_0399 pairs3_0399 pairs4_0399 pairs5_0399 pairs6_0399 pairs7_0399)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0399.tailWindow) tail_0_0399 tail_1_0399 tail_2_0399 tail_3_0399 tail_4_0399 tail_5_0399 tail_6_0399 tail_7_0399 tail_8_0399 tail_9_0399 tail_10_0399 tail_11_0399 tail_12_0399 tail_13_0399 tail_14_0399 tail_15_0399)

private def state0399_0000 : PriceSearch.SearchPosition := ledger0399.rootPosition

private theorem verified0399_0000 : state0399_0000.Tested ledger0399 ranks0399 :=
  by decide +kernel

theorem covered0399 : ledger0399.Certificate :=
  ledger0399.certificate_search ranks0399 checkedHeader0399 verified0399_0000

private theorem ordered_0_0413 : ledger0413.sortedSlot ranks0413 0=true :=
  by decide +kernel

private theorem ordered_1_0413 : ledger0413.sortedSlot ranks0413 1=true :=
  by decide +kernel

private theorem ordered_2_0413 : ledger0413.sortedSlot ranks0413 2=true :=
  by decide +kernel

private theorem ordered_3_0413 : ledger0413.sortedSlot ranks0413 3=true :=
  by decide +kernel

private theorem ordered_4_0413 : ledger0413.sortedSlot ranks0413 4=true :=
  by decide +kernel

private theorem ordered_5_0413 : ledger0413.sortedSlot ranks0413 5=true :=
  by decide +kernel

private theorem ordered_6_0413 : ledger0413.sortedSlot ranks0413 6=true :=
  by decide +kernel

private theorem ordered_7_0413 : ledger0413.sortedSlot ranks0413 7=true :=
  by decide +kernel

private theorem names_0_0413 : ledger0413.coveredSlot ranks0413 0=true :=
  by decide +kernel

private theorem names_1_0413 : ledger0413.coveredSlot ranks0413 1=true :=
  by decide +kernel

private theorem names_2_0413 : ledger0413.coveredSlot ranks0413 2=true :=
  by decide +kernel

private theorem names_3_0413 : ledger0413.coveredSlot ranks0413 3=true :=
  by decide +kernel

private theorem names_4_0413 : ledger0413.coveredSlot ranks0413 4=true :=
  by decide +kernel

private theorem names_5_0413 : ledger0413.coveredSlot ranks0413 5=true :=
  by decide +kernel

private theorem names_6_0413 : ledger0413.coveredSlot ranks0413 6=true :=
  by decide +kernel

private theorem names_7_0413 : ledger0413.coveredSlot ranks0413 7=true :=
  by decide +kernel

private theorem checkedSlots0413 : ledger0413.slotChecks ranks0413=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0413.sortedSlot ranks0413 u && ledger0413.coveredSlot ranks0413 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0413,names_0_0413⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0413,names_1_0413⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0413,names_2_0413⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0413,names_3_0413⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0413,names_4_0413⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0413,names_5_0413⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0413,names_6_0413⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0413,names_7_0413⟩)

private theorem pair0_1_0413 : ledger0413.rawTestPair ranks0413 0 1=true :=
  by decide +kernel

private theorem pair0_2_0413 : ledger0413.rawTestPair ranks0413 0 2=true :=
  by decide +kernel

private theorem pair0_3_0413 : ledger0413.rawTestPair ranks0413 0 3=true :=
  by decide +kernel

private theorem pair0_4_0413 : ledger0413.rawTestPair ranks0413 0 4=true :=
  by decide +kernel

private theorem pair0_5_0413 : ledger0413.rawTestPair ranks0413 0 5=true :=
  by decide +kernel

private theorem pair0_6_0413 : ledger0413.rawTestPair ranks0413 0 6=true :=
  by decide +kernel

private theorem pair0_7_0413 : ledger0413.rawTestPair ranks0413 0 7=true :=
  by decide +kernel

private theorem pairs0_0413 : (List.finRange 8).all (ledger0413.rawTestPair ranks0413 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0413.rawTestPair ranks0413 0)
    (by decide +kernel) pair0_1_0413 pair0_2_0413 pair0_3_0413 pair0_4_0413 pair0_5_0413 pair0_6_0413 pair0_7_0413

private theorem pairs1_0413 : (List.finRange 8).all (ledger0413.rawTestPair ranks0413 1)=true :=
  by decide +kernel

private theorem pairs2_0413 : (List.finRange 8).all (ledger0413.rawTestPair ranks0413 2)=true :=
  by decide +kernel

private theorem pairs3_0413 : (List.finRange 8).all (ledger0413.rawTestPair ranks0413 3)=true :=
  by decide +kernel

private theorem pairs4_0413 : (List.finRange 8).all (ledger0413.rawTestPair ranks0413 4)=true :=
  by decide +kernel

private theorem pairs5_0413 : (List.finRange 8).all (ledger0413.rawTestPair ranks0413 5)=true :=
  by decide +kernel

private theorem pairs6_0413 : (List.finRange 8).all (ledger0413.rawTestPair ranks0413 6)=true :=
  by decide +kernel

private theorem pairs7_0413 : (List.finRange 8).all (ledger0413.rawTestPair ranks0413 7)=true :=
  by decide +kernel

private theorem tail_0_0413 : ledger0413.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0413 : ledger0413.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0413 : ledger0413.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0413 : ledger0413.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0413 : ledger0413.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0413 : ledger0413.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0413 : ledger0413.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0413 : ledger0413.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0413 : ledger0413.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0413 : ledger0413.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0413 : ledger0413.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0413 : ledger0413.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0413 : ledger0413.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0413 : ledger0413.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0413 : ledger0413.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0413 : ledger0413.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0413 : ledger0413.searchHeader ranks0413=true :=
  ledger0413.header_of_parts ranks0413 checkedSlots0413
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0413.rawTestPair ranks0413 u)) pairs0_0413 pairs1_0413 pairs2_0413 pairs3_0413 pairs4_0413 pairs5_0413 pairs6_0413 pairs7_0413)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0413.tailWindow) tail_0_0413 tail_1_0413 tail_2_0413 tail_3_0413 tail_4_0413 tail_5_0413 tail_6_0413 tail_7_0413 tail_8_0413 tail_9_0413 tail_10_0413 tail_11_0413 tail_12_0413 tail_13_0413 tail_14_0413 tail_15_0413)

private def state0413_0000 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,2)],[0,1,4,5,6,7],480067584⟩

private theorem verified0413_0000 : state0413_0000.Tested ledger0413 ranks0413 :=
  by decide +kernel

private def state0413_0001 : PriceSearch.SearchPosition := ledger0413.rootPosition

private def saved0413_0001 : PriceSearch.Saved ledger0413 ranks0413 :=
  PriceSearch.Saved.insert state0413_0000 verified0413_0000 (
    PriceSearch.Saved.empty ledger0413 ranks0413)

private theorem verified0413_0001 : state0413_0001.Tested ledger0413 ranks0413 :=
  saved0413_0001.completes state0413_0001 (by decide +kernel)

theorem covered0413 : ledger0413.Certificate :=
  ledger0413.certificate_search ranks0413 checkedHeader0413 verified0413_0001

private theorem ordered_0_0529 : ledger0529.sortedSlot ranks0529 0=true :=
  by decide +kernel

private theorem ordered_1_0529 : ledger0529.sortedSlot ranks0529 1=true :=
  by decide +kernel

private theorem ordered_2_0529 : ledger0529.sortedSlot ranks0529 2=true :=
  by decide +kernel

private theorem ordered_3_0529 : ledger0529.sortedSlot ranks0529 3=true :=
  by decide +kernel

private theorem ordered_4_0529 : ledger0529.sortedSlot ranks0529 4=true :=
  by decide +kernel

private theorem ordered_5_0529 : ledger0529.sortedSlot ranks0529 5=true :=
  by decide +kernel

private theorem ordered_6_0529 : ledger0529.sortedSlot ranks0529 6=true :=
  by decide +kernel

private theorem ordered_7_0529 : ledger0529.sortedSlot ranks0529 7=true :=
  by decide +kernel

private theorem names_0_0529 : ledger0529.coveredSlot ranks0529 0=true :=
  by decide +kernel

private theorem names_1_0529 : ledger0529.coveredSlot ranks0529 1=true :=
  by decide +kernel

private theorem names_2_0529 : ledger0529.coveredSlot ranks0529 2=true :=
  by decide +kernel

private theorem names_3_0529 : ledger0529.coveredSlot ranks0529 3=true :=
  by decide +kernel

private theorem names_4_0529 : ledger0529.coveredSlot ranks0529 4=true :=
  by decide +kernel

private theorem names_5_0529 : ledger0529.coveredSlot ranks0529 5=true :=
  by decide +kernel

private theorem names_6_0529 : ledger0529.coveredSlot ranks0529 6=true :=
  by decide +kernel

private theorem names_7_0529 : ledger0529.coveredSlot ranks0529 7=true :=
  by decide +kernel

private theorem checkedSlots0529 : ledger0529.slotChecks ranks0529=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0529.sortedSlot ranks0529 u && ledger0529.coveredSlot ranks0529 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0529,names_0_0529⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0529,names_1_0529⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0529,names_2_0529⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0529,names_3_0529⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0529,names_4_0529⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0529,names_5_0529⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0529,names_6_0529⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0529,names_7_0529⟩)

private theorem pairs0_0529 : (List.finRange 8).all (ledger0529.rawTestPair ranks0529 0)=true :=
  by decide +kernel

private theorem pairs1_0529 : (List.finRange 8).all (ledger0529.rawTestPair ranks0529 1)=true :=
  by decide +kernel

private theorem pair2_3_0529 : ledger0529.rawTestPair ranks0529 2 3=true :=
  by decide +kernel

private theorem pair2_4_0529 : ledger0529.rawTestPair ranks0529 2 4=true :=
  by decide +kernel

private theorem pair2_5_0529 : ledger0529.rawTestPair ranks0529 2 5=true :=
  by decide +kernel

private theorem pair2_6_0529 : ledger0529.rawTestPair ranks0529 2 6=true :=
  by decide +kernel

private theorem pair2_7_0529 : ledger0529.rawTestPair ranks0529 2 7=true :=
  by decide +kernel

private theorem pairs2_0529 : (List.finRange 8).all (ledger0529.rawTestPair ranks0529 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0529.rawTestPair ranks0529 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0529 pair2_4_0529 pair2_5_0529 pair2_6_0529 pair2_7_0529

private theorem pairs3_0529 : (List.finRange 8).all (ledger0529.rawTestPair ranks0529 3)=true :=
  by decide +kernel

private theorem pairs4_0529 : (List.finRange 8).all (ledger0529.rawTestPair ranks0529 4)=true :=
  by decide +kernel

private theorem pairs5_0529 : (List.finRange 8).all (ledger0529.rawTestPair ranks0529 5)=true :=
  by decide +kernel

private theorem pairs6_0529 : (List.finRange 8).all (ledger0529.rawTestPair ranks0529 6)=true :=
  by decide +kernel

private theorem pairs7_0529 : (List.finRange 8).all (ledger0529.rawTestPair ranks0529 7)=true :=
  by decide +kernel

private theorem tail_0_0529 : ledger0529.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0529 : ledger0529.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0529 : ledger0529.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0529 : ledger0529.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0529 : ledger0529.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0529 : ledger0529.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0529 : ledger0529.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0529 : ledger0529.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0529 : ledger0529.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0529 : ledger0529.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0529 : ledger0529.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0529 : ledger0529.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0529 : ledger0529.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0529 : ledger0529.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0529 : ledger0529.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0529 : ledger0529.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0529 : ledger0529.searchHeader ranks0529=true :=
  ledger0529.header_of_parts ranks0529 checkedSlots0529
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0529.rawTestPair ranks0529 u)) pairs0_0529 pairs1_0529 pairs2_0529 pairs3_0529 pairs4_0529 pairs5_0529 pairs6_0529 pairs7_0529)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0529.tailWindow) tail_0_0529 tail_1_0529 tail_2_0529 tail_3_0529 tail_4_0529 tail_5_0529 tail_6_0529 tail_7_0529 tail_8_0529 tail_9_0529 tail_10_0529 tail_11_0529 tail_12_0529 tail_13_0529 tail_14_0529 tail_15_0529)

private def state0529_0000 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,1)],[0,2,3,4,5,6,7],252936192⟩

private theorem verified0529_0000 : state0529_0000.Tested ledger0529 ranks0529 :=
  by decide +kernel

private def state0529_0001 : PriceSearch.SearchPosition := ledger0529.rootPosition

private def saved0529_0001 : PriceSearch.Saved ledger0529 ranks0529 :=
  PriceSearch.Saved.insert state0529_0000 verified0529_0000 (
    PriceSearch.Saved.empty ledger0529 ranks0529)

private theorem verified0529_0001 : state0529_0001.Tested ledger0529 ranks0529 :=
  saved0529_0001.completes state0529_0001 (by decide +kernel)

theorem covered0529 : ledger0529.Certificate :=
  ledger0529.certificate_search ranks0529 checkedHeader0529 verified0529_0001

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0398 : ledger0398.sortedSlot ranks0398 0=true :=
  by decide +kernel

private theorem ordered_1_0398 : ledger0398.sortedSlot ranks0398 1=true :=
  by decide +kernel

private theorem ordered_2_0398 : ledger0398.sortedSlot ranks0398 2=true :=
  by decide +kernel

private theorem ordered_3_0398 : ledger0398.sortedSlot ranks0398 3=true :=
  by decide +kernel

private theorem ordered_4_0398 : ledger0398.sortedSlot ranks0398 4=true :=
  by decide +kernel

private theorem ordered_5_0398 : ledger0398.sortedSlot ranks0398 5=true :=
  by decide +kernel

private theorem ordered_6_0398 : ledger0398.sortedSlot ranks0398 6=true :=
  by decide +kernel

private theorem ordered_7_0398 : ledger0398.sortedSlot ranks0398 7=true :=
  by decide +kernel

private theorem names_0_0398 : ledger0398.coveredSlot ranks0398 0=true :=
  by decide +kernel

private theorem names_1_0398 : ledger0398.coveredSlot ranks0398 1=true :=
  by decide +kernel

private theorem names_2_0398 : ledger0398.coveredSlot ranks0398 2=true :=
  by decide +kernel

private theorem names_3_0398 : ledger0398.coveredSlot ranks0398 3=true :=
  by decide +kernel

private theorem names_4_0398 : ledger0398.coveredSlot ranks0398 4=true :=
  by decide +kernel

private theorem names_5_0398 : ledger0398.coveredSlot ranks0398 5=true :=
  by decide +kernel

private theorem names_6_0398 : ledger0398.coveredSlot ranks0398 6=true :=
  by decide +kernel

private theorem names_7_0398 : ledger0398.coveredSlot ranks0398 7=true :=
  by decide +kernel

private theorem checkedSlots0398 : ledger0398.slotChecks ranks0398=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0398.sortedSlot ranks0398 u && ledger0398.coveredSlot ranks0398 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0398,names_0_0398⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0398,names_1_0398⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0398,names_2_0398⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0398,names_3_0398⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0398,names_4_0398⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0398,names_5_0398⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0398,names_6_0398⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0398,names_7_0398⟩)

private theorem pair0_1_0398 : ledger0398.rawTestPair ranks0398 0 1=true :=
  by decide +kernel

private theorem pair0_2_0398 : ledger0398.rawTestPair ranks0398 0 2=true :=
  by decide +kernel

private theorem pair0_3_0398 : ledger0398.rawTestPair ranks0398 0 3=true :=
  by decide +kernel

private theorem pair0_4_0398 : ledger0398.rawTestPair ranks0398 0 4=true :=
  by decide +kernel

private theorem pair0_5_0398 : ledger0398.rawTestPair ranks0398 0 5=true :=
  by decide +kernel

private theorem pair0_6_0398 : ledger0398.rawTestPair ranks0398 0 6=true :=
  by decide +kernel

private theorem pair0_7_0398 : ledger0398.rawTestPair ranks0398 0 7=true :=
  by decide +kernel

private theorem pairs0_0398 : (List.finRange 8).all (ledger0398.rawTestPair ranks0398 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0398.rawTestPair ranks0398 0)
    (by decide +kernel) pair0_1_0398 pair0_2_0398 pair0_3_0398 pair0_4_0398 pair0_5_0398 pair0_6_0398 pair0_7_0398

private theorem pairs1_0398 : (List.finRange 8).all (ledger0398.rawTestPair ranks0398 1)=true :=
  by decide +kernel

private theorem pairs2_0398 : (List.finRange 8).all (ledger0398.rawTestPair ranks0398 2)=true :=
  by decide +kernel

private theorem pairs3_0398 : (List.finRange 8).all (ledger0398.rawTestPair ranks0398 3)=true :=
  by decide +kernel

private theorem pairs4_0398 : (List.finRange 8).all (ledger0398.rawTestPair ranks0398 4)=true :=
  by decide +kernel

private theorem pairs5_0398 : (List.finRange 8).all (ledger0398.rawTestPair ranks0398 5)=true :=
  by decide +kernel

private theorem pairs6_0398 : (List.finRange 8).all (ledger0398.rawTestPair ranks0398 6)=true :=
  by decide +kernel

private theorem pairs7_0398 : (List.finRange 8).all (ledger0398.rawTestPair ranks0398 7)=true :=
  by decide +kernel

private theorem tail_0_0398 : ledger0398.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0398 : ledger0398.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0398 : ledger0398.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0398 : ledger0398.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0398 : ledger0398.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0398 : ledger0398.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0398 : ledger0398.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0398 : ledger0398.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0398 : ledger0398.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0398 : ledger0398.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0398 : ledger0398.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0398 : ledger0398.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0398 : ledger0398.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0398 : ledger0398.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0398 : ledger0398.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0398 : ledger0398.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0398 : ledger0398.searchHeader ranks0398=true :=
  ledger0398.header_of_parts ranks0398 checkedSlots0398
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0398.rawTestPair ranks0398 u)) pairs0_0398 pairs1_0398 pairs2_0398 pairs3_0398 pairs4_0398 pairs5_0398 pairs6_0398 pairs7_0398)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0398.tailWindow) tail_0_0398 tail_1_0398 tail_2_0398 tail_3_0398 tail_4_0398 tail_5_0398 tail_6_0398 tail_7_0398 tail_8_0398 tail_9_0398 tail_10_0398 tail_11_0398 tail_12_0398 tail_13_0398 tail_14_0398 tail_15_0398)

private def state0398_0000 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(2,1,2)],[0,1],1389330432⟩

private theorem verified0398_0000 : state0398_0000.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0001 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3)],[0,1,2],1203339264⟩

private def saved0398_0001 : PriceSearch.Saved ledger0398 ranks0398 :=
  PriceSearch.Saved.insert state0398_0000 verified0398_0000 (
    PriceSearch.Saved.empty ledger0398 ranks0398)

private theorem verified0398_0001 : state0398_0001.Tested ledger0398 ranks0398 :=
  saved0398_0001.completes state0398_0001 (by decide +kernel)

private def state0398_0002 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,9)],[0,1,2],1130754048⟩

private theorem verified0398_0002 : state0398_0002.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0003 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,7)],[0,1,2],1126662144⟩

private theorem verified0398_0003 : state0398_0003.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0004 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,8)],[0,1,2],1125224448⟩

private theorem verified0398_0004 : state0398_0004.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0005 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(4,1,3),(5,0,4),(6,1,4)],[0,1,2,7],972152832⟩

private def saved0398_0005 : PriceSearch.Saved ledger0398 ranks0398 :=
  PriceSearch.Saved.insert state0398_0001 verified0398_0001 (
    PriceSearch.Saved.insert state0398_0002 verified0398_0002 (
    PriceSearch.Saved.insert state0398_0003 verified0398_0003 (
    PriceSearch.Saved.insert state0398_0004 verified0398_0004 (
    PriceSearch.Saved.empty ledger0398 ranks0398))))

private theorem verified0398_0005 : state0398_0005.Tested ledger0398 ranks0398 :=
  saved0398_0005.completes state0398_0005 (by decide +kernel)

private def state0398_0006 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(4,1,3),(5,0,4),(6,1,9)],[0,1,2,7],898916352⟩

private theorem verified0398_0006 : state0398_0006.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0007 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(4,1,3),(5,0,4),(6,1,6)],[0,1,2,7],898080768⟩

private theorem verified0398_0007 : state0398_0007.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0008 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(4,1,3),(5,0,4),(6,1,5)],[0,1,2,7],898695168⟩

private theorem verified0398_0008 : state0398_0008.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0009 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(4,1,3),(5,0,4),(6,1,8)],[0,1,2,7],891813888⟩

private theorem verified0398_0009 : state0398_0009.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0010 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(4,1,3),(5,0,4),(6,1,7)],[0,1,2,7],886222848⟩

private theorem verified0398_0010 : state0398_0010.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0011 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(4,1,3),(5,0,4)],[0,1,2,6,7],735240192⟩

private def saved0398_0011 : PriceSearch.Saved ledger0398 ranks0398 :=
  PriceSearch.Saved.insert state0398_0005 verified0398_0005 (
    PriceSearch.Saved.insert state0398_0006 verified0398_0006 (
    PriceSearch.Saved.insert state0398_0007 verified0398_0007 (
    PriceSearch.Saved.insert state0398_0008 verified0398_0008 (
    PriceSearch.Saved.insert state0398_0009 verified0398_0009 (
    PriceSearch.Saved.insert state0398_0010 verified0398_0010 (
    PriceSearch.Saved.empty ledger0398 ranks0398))))))

private theorem verified0398_0011 : state0398_0011.Tested ledger0398 ranks0398 :=
  saved0398_0011.completes state0398_0011 (by decide +kernel)

private def state0398_0012 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,3),(5,0,9)],[0,1,2,6,7],680189952⟩

private theorem verified0398_0012 : state0398_0012.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0013 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(4,1,3),(5,0,6)],[0,1,2,6,7],677855232⟩

private theorem verified0398_0013 : state0398_0013.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0014 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(4,1,3),(5,0,5)],[0,1,2,6,7],675028992⟩

private theorem verified0398_0014 : state0398_0014.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0015 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(4,1,3),(5,0,3)],[0,1,2,6,7],674783232⟩

private theorem verified0398_0015 : state0398_0015.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0016 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(4,1,3),(5,0,8)],[0,1,2,6,7],672780288⟩

private theorem verified0398_0016 : state0398_0016.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0017 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(4,1,3),(5,0,7)],[0,1,2,6,7],667496448⟩

private theorem verified0398_0017 : state0398_0017.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0018 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,1,3)],[0,1,2,5,6,7],501399552⟩

private def saved0398_0018 : PriceSearch.Saved ledger0398 ranks0398 :=
  PriceSearch.Saved.insert state0398_0011 verified0398_0011 (
    PriceSearch.Saved.insert state0398_0012 verified0398_0012 (
    PriceSearch.Saved.insert state0398_0013 verified0398_0013 (
    PriceSearch.Saved.insert state0398_0014 verified0398_0014 (
    PriceSearch.Saved.insert state0398_0015 verified0398_0015 (
    PriceSearch.Saved.insert state0398_0016 verified0398_0016 (
    PriceSearch.Saved.insert state0398_0017 verified0398_0017 (
    PriceSearch.Saved.empty ledger0398 ranks0398)))))))

private theorem verified0398_0018 : state0398_0018.Tested ledger0398 ranks0398 :=
  saved0398_0018.completes state0398_0018 (by decide +kernel)

private def state0398_0019 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,1,7)],[0,1,2,5,6,7],455319552⟩

private theorem verified0398_0019 : state0398_0019.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0020 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,1,9)],[0,1,2,5,6,7],450711552⟩

private theorem verified0398_0020 : state0398_0020.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0021 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,1,8)],[0,1,2,5,6,7],444874752⟩

private theorem verified0398_0021 : state0398_0021.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0022 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,1,2)],[0,1,2,5,6,7],446963712⟩

private theorem verified0398_0022 : state0398_0022.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0023 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,1,5)],[0,1,2,5,6,7],451878912⟩

private theorem verified0398_0023 : state0398_0023.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0024 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,1,4)],[0,1,2,5,6,7],449421312⟩

private theorem verified0398_0024 : state0398_0024.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0025 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,1,0)],[0,1,2,5,6,7],436887552⟩

private theorem verified0398_0025 : state0398_0025.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0026 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,1,6)],[0,1,2,5,6,7],438116352⟩

private theorem verified0398_0026 : state0398_0026.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0027 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,9,3)],[0,1,2,5,6,7],394248192⟩

private theorem verified0398_0027 : state0398_0027.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0028 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,5,3)],[0,1,2,5,6,7],390070272⟩

private theorem verified0398_0028 : state0398_0028.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0029 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,6,3)],[0,1,2,5,6,7],388595712⟩

private theorem verified0398_0029 : state0398_0029.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0030 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],264978432⟩

private def saved0398_0030 : PriceSearch.Saved ledger0398 ranks0398 :=
  PriceSearch.Saved.insert state0398_0018 verified0398_0018 (
    PriceSearch.Saved.insert state0398_0019 verified0398_0019 (
    PriceSearch.Saved.insert state0398_0020 verified0398_0020 (
    PriceSearch.Saved.insert state0398_0021 verified0398_0021 (
    PriceSearch.Saved.insert state0398_0022 verified0398_0022 (
    PriceSearch.Saved.insert state0398_0023 verified0398_0023 (
    PriceSearch.Saved.insert state0398_0024 verified0398_0024 (
    PriceSearch.Saved.insert state0398_0025 verified0398_0025 (
    PriceSearch.Saved.insert state0398_0026 verified0398_0026 (
    PriceSearch.Saved.insert state0398_0027 verified0398_0027 (
    PriceSearch.Saved.insert state0398_0028 verified0398_0028 (
    PriceSearch.Saved.insert state0398_0029 verified0398_0029 (
    PriceSearch.Saved.empty ledger0398 ranks0398))))))))))))

private theorem verified0398_0030 : state0398_0030.Tested ledger0398 ranks0398 :=
  saved0398_0030.completes state0398_0030 (by decide +kernel)

private def state0398_0031 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,3)],[0,1,2,4,5,6,7],190513152⟩

private theorem verified0398_0031 : state0398_0031.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0032 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,5)],[0,1,2,4,5,6,7],190758912⟩

private theorem verified0398_0032 : state0398_0032.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0033 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,8)],[0,1,2,4,5,6,7],189038592⟩

private theorem verified0398_0033 : state0398_0033.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0034 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],183631872⟩

private theorem verified0398_0034 : state0398_0034.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0035 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,6)],[0,1,2,4,5,6,7],176996352⟩

private theorem verified0398_0035 : state0398_0035.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0036 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,7)],[0,1,2,4,5,6,7],176996352⟩

private theorem verified0398_0036 : state0398_0036.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0037 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,2)],[0,1,2,4,5,6,7],179699712⟩

private theorem verified0398_0037 : state0398_0037.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0038 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,4)],[0,1,2,4,5,6,7],190513152⟩

private theorem verified0398_0038 : state0398_0038.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0039 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,1)],[0,1,2,4,5,6,7],149839872⟩

private theorem verified0398_0039 : state0398_0039.Tested ledger0398 ranks0398 :=
  by decide +kernel

private def state0398_0040 : PriceSearch.SearchPosition := ledger0398.rootPosition

private def saved0398_0040 : PriceSearch.Saved ledger0398 ranks0398 :=
  PriceSearch.Saved.insert state0398_0030 verified0398_0030 (
    PriceSearch.Saved.insert state0398_0031 verified0398_0031 (
    PriceSearch.Saved.insert state0398_0032 verified0398_0032 (
    PriceSearch.Saved.insert state0398_0033 verified0398_0033 (
    PriceSearch.Saved.insert state0398_0034 verified0398_0034 (
    PriceSearch.Saved.insert state0398_0035 verified0398_0035 (
    PriceSearch.Saved.insert state0398_0036 verified0398_0036 (
    PriceSearch.Saved.insert state0398_0037 verified0398_0037 (
    PriceSearch.Saved.insert state0398_0038 verified0398_0038 (
    PriceSearch.Saved.insert state0398_0039 verified0398_0039 (
    PriceSearch.Saved.empty ledger0398 ranks0398))))))))))

private theorem verified0398_0040 : state0398_0040.Tested ledger0398 ranks0398 :=
  saved0398_0040.completes state0398_0040 (by decide +kernel)

theorem covered0398 : ledger0398.Certificate :=
  ledger0398.certificate_search ranks0398 checkedHeader0398 verified0398_0040

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0538 : ledger0538.sortedSlot ranks0538 0=true :=
  by decide +kernel

private theorem ordered_1_0538 : ledger0538.sortedSlot ranks0538 1=true :=
  by decide +kernel

private theorem ordered_2_0538 : ledger0538.sortedSlot ranks0538 2=true :=
  by decide +kernel

private theorem ordered_3_0538 : ledger0538.sortedSlot ranks0538 3=true :=
  by decide +kernel

private theorem ordered_4_0538 : ledger0538.sortedSlot ranks0538 4=true :=
  by decide +kernel

private theorem ordered_5_0538 : ledger0538.sortedSlot ranks0538 5=true :=
  by decide +kernel

private theorem ordered_6_0538 : ledger0538.sortedSlot ranks0538 6=true :=
  by decide +kernel

private theorem ordered_7_0538 : ledger0538.sortedSlot ranks0538 7=true :=
  by decide +kernel

private theorem names_0_0538 : ledger0538.coveredSlot ranks0538 0=true :=
  by decide +kernel

private theorem names_1_0538 : ledger0538.coveredSlot ranks0538 1=true :=
  by decide +kernel

private theorem names_2_0538 : ledger0538.coveredSlot ranks0538 2=true :=
  by decide +kernel

private theorem names_3_0538 : ledger0538.coveredSlot ranks0538 3=true :=
  by decide +kernel

private theorem names_4_0538 : ledger0538.coveredSlot ranks0538 4=true :=
  by decide +kernel

private theorem names_5_0538 : ledger0538.coveredSlot ranks0538 5=true :=
  by decide +kernel

private theorem names_6_0538 : ledger0538.coveredSlot ranks0538 6=true :=
  by decide +kernel

private theorem names_7_0538 : ledger0538.coveredSlot ranks0538 7=true :=
  by decide +kernel

private theorem checkedSlots0538 : ledger0538.slotChecks ranks0538=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0538.sortedSlot ranks0538 u && ledger0538.coveredSlot ranks0538 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0538,names_0_0538⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0538,names_1_0538⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0538,names_2_0538⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0538,names_3_0538⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0538,names_4_0538⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0538,names_5_0538⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0538,names_6_0538⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0538,names_7_0538⟩)

private theorem pair0_2_0538 : ledger0538.rawTestPair ranks0538 0 2=true :=
  by decide +kernel

private theorem pairs0_0538 : (List.finRange 8).all (ledger0538.rawTestPair ranks0538 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0538.rawTestPair ranks0538 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0538 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0538 : (List.finRange 8).all (ledger0538.rawTestPair ranks0538 1)=true :=
  by decide +kernel

private theorem pair2_3_0538 : ledger0538.rawTestPair ranks0538 2 3=true :=
  by decide +kernel

private theorem pair2_4_0538 : ledger0538.rawTestPair ranks0538 2 4=true :=
  by decide +kernel

private theorem pair2_5_0538 : ledger0538.rawTestPair ranks0538 2 5=true :=
  by decide +kernel

private theorem pair2_6_0538 : ledger0538.rawTestPair ranks0538 2 6=true :=
  by decide +kernel

private theorem pair2_7_0538 : ledger0538.rawTestPair ranks0538 2 7=true :=
  by decide +kernel

private theorem pairs2_0538 : (List.finRange 8).all (ledger0538.rawTestPair ranks0538 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0538.rawTestPair ranks0538 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0538 pair2_4_0538 pair2_5_0538 pair2_6_0538 pair2_7_0538

private theorem pairs3_0538 : (List.finRange 8).all (ledger0538.rawTestPair ranks0538 3)=true :=
  by decide +kernel

private theorem pairs4_0538 : (List.finRange 8).all (ledger0538.rawTestPair ranks0538 4)=true :=
  by decide +kernel

private theorem pairs5_0538 : (List.finRange 8).all (ledger0538.rawTestPair ranks0538 5)=true :=
  by decide +kernel

private theorem pairs6_0538 : (List.finRange 8).all (ledger0538.rawTestPair ranks0538 6)=true :=
  by decide +kernel

private theorem pairs7_0538 : (List.finRange 8).all (ledger0538.rawTestPair ranks0538 7)=true :=
  by decide +kernel

private theorem tail_0_0538 : ledger0538.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0538 : ledger0538.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0538 : ledger0538.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0538 : ledger0538.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0538 : ledger0538.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0538 : ledger0538.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0538 : ledger0538.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0538 : ledger0538.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0538 : ledger0538.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0538 : ledger0538.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0538 : ledger0538.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0538 : ledger0538.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0538 : ledger0538.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0538 : ledger0538.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0538 : ledger0538.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0538 : ledger0538.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0538 : ledger0538.searchHeader ranks0538=true :=
  ledger0538.header_of_parts ranks0538 checkedSlots0538
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0538.rawTestPair ranks0538 u)) pairs0_0538 pairs1_0538 pairs2_0538 pairs3_0538 pairs4_0538 pairs5_0538 pairs6_0538 pairs7_0538)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0538.tailWindow) tail_0_0538 tail_1_0538 tail_2_0538 tail_3_0538 tail_4_0538 tail_5_0538 tail_6_0538 tail_7_0538 tail_8_0538 tail_9_0538 tail_10_0538 tail_11_0538 tail_12_0538 tail_13_0538 tail_14_0538 tail_15_0538)

private def state0538_0000 : PriceSearch.SearchPosition := ledger0538.rootPosition

private theorem verified0538_0000 : state0538_0000.Tested ledger0538 ranks0538 :=
  by decide +kernel

theorem covered0538 : ledger0538.Certificate :=
  ledger0538.certificate_search ranks0538 checkedHeader0538 verified0538_0000

private theorem ordered_0_0647 : ledger0647.sortedSlot ranks0647 0=true :=
  by decide +kernel

private theorem ordered_1_0647 : ledger0647.sortedSlot ranks0647 1=true :=
  by decide +kernel

private theorem ordered_2_0647 : ledger0647.sortedSlot ranks0647 2=true :=
  by decide +kernel

private theorem ordered_3_0647 : ledger0647.sortedSlot ranks0647 3=true :=
  by decide +kernel

private theorem ordered_4_0647 : ledger0647.sortedSlot ranks0647 4=true :=
  by decide +kernel

private theorem ordered_5_0647 : ledger0647.sortedSlot ranks0647 5=true :=
  by decide +kernel

private theorem ordered_6_0647 : ledger0647.sortedSlot ranks0647 6=true :=
  by decide +kernel

private theorem ordered_7_0647 : ledger0647.sortedSlot ranks0647 7=true :=
  by decide +kernel

private theorem names_0_0647 : ledger0647.coveredSlot ranks0647 0=true :=
  by decide +kernel

private theorem names_1_0647 : ledger0647.coveredSlot ranks0647 1=true :=
  by decide +kernel

private theorem names_2_0647 : ledger0647.coveredSlot ranks0647 2=true :=
  by decide +kernel

private theorem names_3_0647 : ledger0647.coveredSlot ranks0647 3=true :=
  by decide +kernel

private theorem names_4_0647 : ledger0647.coveredSlot ranks0647 4=true :=
  by decide +kernel

private theorem names_5_0647 : ledger0647.coveredSlot ranks0647 5=true :=
  by decide +kernel

private theorem names_6_0647 : ledger0647.coveredSlot ranks0647 6=true :=
  by decide +kernel

private theorem names_7_0647 : ledger0647.coveredSlot ranks0647 7=true :=
  by decide +kernel

private theorem checkedSlots0647 : ledger0647.slotChecks ranks0647=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0647.sortedSlot ranks0647 u && ledger0647.coveredSlot ranks0647 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0647,names_0_0647⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0647,names_1_0647⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0647,names_2_0647⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0647,names_3_0647⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0647,names_4_0647⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0647,names_5_0647⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0647,names_6_0647⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0647,names_7_0647⟩)

private theorem pairs0_0647 : (List.finRange 8).all (ledger0647.rawTestPair ranks0647 0)=true :=
  by decide +kernel

private theorem pairs1_0647 : (List.finRange 8).all (ledger0647.rawTestPair ranks0647 1)=true :=
  by decide +kernel

private theorem pair2_3_0647 : ledger0647.rawTestPair ranks0647 2 3=true :=
  by decide +kernel

private theorem pair2_4_0647 : ledger0647.rawTestPair ranks0647 2 4=true :=
  by decide +kernel

private theorem pair2_5_0647 : ledger0647.rawTestPair ranks0647 2 5=true :=
  by decide +kernel

private theorem pair2_6_0647 : ledger0647.rawTestPair ranks0647 2 6=true :=
  by decide +kernel

private theorem pair2_7_0647 : ledger0647.rawTestPair ranks0647 2 7=true :=
  by decide +kernel

private theorem pairs2_0647 : (List.finRange 8).all (ledger0647.rawTestPair ranks0647 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0647.rawTestPair ranks0647 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0647 pair2_4_0647 pair2_5_0647 pair2_6_0647 pair2_7_0647

private theorem pairs3_0647 : (List.finRange 8).all (ledger0647.rawTestPair ranks0647 3)=true :=
  by decide +kernel

private theorem pairs4_0647 : (List.finRange 8).all (ledger0647.rawTestPair ranks0647 4)=true :=
  by decide +kernel

private theorem pairs5_0647 : (List.finRange 8).all (ledger0647.rawTestPair ranks0647 5)=true :=
  by decide +kernel

private theorem pairs6_0647 : (List.finRange 8).all (ledger0647.rawTestPair ranks0647 6)=true :=
  by decide +kernel

private theorem pairs7_0647 : (List.finRange 8).all (ledger0647.rawTestPair ranks0647 7)=true :=
  by decide +kernel

private theorem tail_0_0647 : ledger0647.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0647 : ledger0647.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0647 : ledger0647.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0647 : ledger0647.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0647 : ledger0647.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0647 : ledger0647.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0647 : ledger0647.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0647 : ledger0647.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0647 : ledger0647.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0647 : ledger0647.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0647 : ledger0647.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0647 : ledger0647.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0647 : ledger0647.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0647 : ledger0647.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0647 : ledger0647.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0647 : ledger0647.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0647 : ledger0647.searchHeader ranks0647=true :=
  ledger0647.header_of_parts ranks0647 checkedSlots0647
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0647.rawTestPair ranks0647 u)) pairs0_0647 pairs1_0647 pairs2_0647 pairs3_0647 pairs4_0647 pairs5_0647 pairs6_0647 pairs7_0647)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0647.tailWindow) tail_0_0647 tail_1_0647 tail_2_0647 tail_3_0647 tail_4_0647 tail_5_0647 tail_6_0647 tail_7_0647 tail_8_0647 tail_9_0647 tail_10_0647 tail_11_0647 tail_12_0647 tail_13_0647 tail_14_0647 tail_15_0647)

private def state0647_0000 : PriceSearch.SearchPosition := ledger0647.rootPosition

private theorem verified0647_0000 : state0647_0000.Tested ledger0647 ranks0647 :=
  by decide +kernel

theorem covered0647 : ledger0647.Certificate :=
  ledger0647.certificate_search ranks0647 checkedHeader0647 verified0647_0000

private theorem ordered_0_0683 : ledger0683.sortedSlot ranks0683 0=true :=
  by decide +kernel

private theorem ordered_1_0683 : ledger0683.sortedSlot ranks0683 1=true :=
  by decide +kernel

private theorem ordered_2_0683 : ledger0683.sortedSlot ranks0683 2=true :=
  by decide +kernel

private theorem ordered_3_0683 : ledger0683.sortedSlot ranks0683 3=true :=
  by decide +kernel

private theorem ordered_4_0683 : ledger0683.sortedSlot ranks0683 4=true :=
  by decide +kernel

private theorem ordered_5_0683 : ledger0683.sortedSlot ranks0683 5=true :=
  by decide +kernel

private theorem ordered_6_0683 : ledger0683.sortedSlot ranks0683 6=true :=
  by decide +kernel

private theorem ordered_7_0683 : ledger0683.sortedSlot ranks0683 7=true :=
  by decide +kernel

private theorem names_0_0683 : ledger0683.coveredSlot ranks0683 0=true :=
  by decide +kernel

private theorem names_1_0683 : ledger0683.coveredSlot ranks0683 1=true :=
  by decide +kernel

private theorem names_2_0683 : ledger0683.coveredSlot ranks0683 2=true :=
  by decide +kernel

private theorem names_3_0683 : ledger0683.coveredSlot ranks0683 3=true :=
  by decide +kernel

private theorem names_4_0683 : ledger0683.coveredSlot ranks0683 4=true :=
  by decide +kernel

private theorem names_5_0683 : ledger0683.coveredSlot ranks0683 5=true :=
  by decide +kernel

private theorem names_6_0683 : ledger0683.coveredSlot ranks0683 6=true :=
  by decide +kernel

private theorem names_7_0683 : ledger0683.coveredSlot ranks0683 7=true :=
  by decide +kernel

private theorem checkedSlots0683 : ledger0683.slotChecks ranks0683=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0683.sortedSlot ranks0683 u && ledger0683.coveredSlot ranks0683 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0683,names_0_0683⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0683,names_1_0683⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0683,names_2_0683⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0683,names_3_0683⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0683,names_4_0683⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0683,names_5_0683⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0683,names_6_0683⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0683,names_7_0683⟩)

private theorem pairs0_0683 : (List.finRange 8).all (ledger0683.rawTestPair ranks0683 0)=true :=
  by decide +kernel

private theorem pairs1_0683 : (List.finRange 8).all (ledger0683.rawTestPair ranks0683 1)=true :=
  by decide +kernel

private theorem pair2_3_0683 : ledger0683.rawTestPair ranks0683 2 3=true :=
  by decide +kernel

private theorem pair2_4_0683 : ledger0683.rawTestPair ranks0683 2 4=true :=
  by decide +kernel

private theorem pair2_5_0683 : ledger0683.rawTestPair ranks0683 2 5=true :=
  by decide +kernel

private theorem pair2_6_0683 : ledger0683.rawTestPair ranks0683 2 6=true :=
  by decide +kernel

private theorem pair2_7_0683 : ledger0683.rawTestPair ranks0683 2 7=true :=
  by decide +kernel

private theorem pairs2_0683 : (List.finRange 8).all (ledger0683.rawTestPair ranks0683 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0683.rawTestPair ranks0683 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0683 pair2_4_0683 pair2_5_0683 pair2_6_0683 pair2_7_0683

private theorem pairs3_0683 : (List.finRange 8).all (ledger0683.rawTestPair ranks0683 3)=true :=
  by decide +kernel

private theorem pairs4_0683 : (List.finRange 8).all (ledger0683.rawTestPair ranks0683 4)=true :=
  by decide +kernel

private theorem pairs5_0683 : (List.finRange 8).all (ledger0683.rawTestPair ranks0683 5)=true :=
  by decide +kernel

private theorem pairs6_0683 : (List.finRange 8).all (ledger0683.rawTestPair ranks0683 6)=true :=
  by decide +kernel

private theorem pairs7_0683 : (List.finRange 8).all (ledger0683.rawTestPair ranks0683 7)=true :=
  by decide +kernel

private theorem tail_0_0683 : ledger0683.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0683 : ledger0683.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0683 : ledger0683.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0683 : ledger0683.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0683 : ledger0683.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0683 : ledger0683.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0683 : ledger0683.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0683 : ledger0683.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0683 : ledger0683.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0683 : ledger0683.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0683 : ledger0683.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0683 : ledger0683.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0683 : ledger0683.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0683 : ledger0683.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0683 : ledger0683.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0683 : ledger0683.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0683 : ledger0683.searchHeader ranks0683=true :=
  ledger0683.header_of_parts ranks0683 checkedSlots0683
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0683.rawTestPair ranks0683 u)) pairs0_0683 pairs1_0683 pairs2_0683 pairs3_0683 pairs4_0683 pairs5_0683 pairs6_0683 pairs7_0683)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0683.tailWindow) tail_0_0683 tail_1_0683 tail_2_0683 tail_3_0683 tail_4_0683 tail_5_0683 tail_6_0683 tail_7_0683 tail_8_0683 tail_9_0683 tail_10_0683 tail_11_0683 tail_12_0683 tail_13_0683 tail_14_0683 tail_15_0683)

private def state0683_0000 : PriceSearch.SearchPosition := ledger0683.rootPosition

private theorem verified0683_0000 : state0683_0000.Tested ledger0683 ranks0683 :=
  by decide +kernel

theorem covered0683 : ledger0683.Certificate :=
  ledger0683.certificate_search ranks0683 checkedHeader0683 verified0683_0000

private theorem ordered_0_0540 : ledger0540.sortedSlot ranks0540 0=true :=
  by decide +kernel

private theorem ordered_1_0540 : ledger0540.sortedSlot ranks0540 1=true :=
  by decide +kernel

private theorem ordered_2_0540 : ledger0540.sortedSlot ranks0540 2=true :=
  by decide +kernel

private theorem ordered_3_0540 : ledger0540.sortedSlot ranks0540 3=true :=
  by decide +kernel

private theorem ordered_4_0540 : ledger0540.sortedSlot ranks0540 4=true :=
  by decide +kernel

private theorem ordered_5_0540 : ledger0540.sortedSlot ranks0540 5=true :=
  by decide +kernel

private theorem ordered_6_0540 : ledger0540.sortedSlot ranks0540 6=true :=
  by decide +kernel

private theorem ordered_7_0540 : ledger0540.sortedSlot ranks0540 7=true :=
  by decide +kernel

private theorem names_0_0540 : ledger0540.coveredSlot ranks0540 0=true :=
  by decide +kernel

private theorem names_1_0540 : ledger0540.coveredSlot ranks0540 1=true :=
  by decide +kernel

private theorem names_2_0540 : ledger0540.coveredSlot ranks0540 2=true :=
  by decide +kernel

private theorem names_3_0540 : ledger0540.coveredSlot ranks0540 3=true :=
  by decide +kernel

private theorem names_4_0540 : ledger0540.coveredSlot ranks0540 4=true :=
  by decide +kernel

private theorem names_5_0540 : ledger0540.coveredSlot ranks0540 5=true :=
  by decide +kernel

private theorem names_6_0540 : ledger0540.coveredSlot ranks0540 6=true :=
  by decide +kernel

private theorem names_7_0540 : ledger0540.coveredSlot ranks0540 7=true :=
  by decide +kernel

private theorem checkedSlots0540 : ledger0540.slotChecks ranks0540=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0540.sortedSlot ranks0540 u && ledger0540.coveredSlot ranks0540 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0540,names_0_0540⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0540,names_1_0540⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0540,names_2_0540⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0540,names_3_0540⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0540,names_4_0540⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0540,names_5_0540⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0540,names_6_0540⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0540,names_7_0540⟩)

private theorem pair0_2_0540 : ledger0540.rawTestPair ranks0540 0 2=true :=
  by decide +kernel

private theorem pairs0_0540 : (List.finRange 8).all (ledger0540.rawTestPair ranks0540 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0540.rawTestPair ranks0540 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0540 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0540 : (List.finRange 8).all (ledger0540.rawTestPair ranks0540 1)=true :=
  by decide +kernel

private theorem pair2_3_0540 : ledger0540.rawTestPair ranks0540 2 3=true :=
  by decide +kernel

private theorem pair2_4_0540 : ledger0540.rawTestPair ranks0540 2 4=true :=
  by decide +kernel

private theorem pair2_5_0540 : ledger0540.rawTestPair ranks0540 2 5=true :=
  by decide +kernel

private theorem pair2_6_0540 : ledger0540.rawTestPair ranks0540 2 6=true :=
  by decide +kernel

private theorem pair2_7_0540 : ledger0540.rawTestPair ranks0540 2 7=true :=
  by decide +kernel

private theorem pairs2_0540 : (List.finRange 8).all (ledger0540.rawTestPair ranks0540 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0540.rawTestPair ranks0540 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0540 pair2_4_0540 pair2_5_0540 pair2_6_0540 pair2_7_0540

private theorem pairs3_0540 : (List.finRange 8).all (ledger0540.rawTestPair ranks0540 3)=true :=
  by decide +kernel

private theorem pairs4_0540 : (List.finRange 8).all (ledger0540.rawTestPair ranks0540 4)=true :=
  by decide +kernel

private theorem pairs5_0540 : (List.finRange 8).all (ledger0540.rawTestPair ranks0540 5)=true :=
  by decide +kernel

private theorem pairs6_0540 : (List.finRange 8).all (ledger0540.rawTestPair ranks0540 6)=true :=
  by decide +kernel

private theorem pairs7_0540 : (List.finRange 8).all (ledger0540.rawTestPair ranks0540 7)=true :=
  by decide +kernel

private theorem tail_0_0540 : ledger0540.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0540 : ledger0540.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0540 : ledger0540.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0540 : ledger0540.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0540 : ledger0540.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0540 : ledger0540.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0540 : ledger0540.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0540 : ledger0540.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0540 : ledger0540.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0540 : ledger0540.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0540 : ledger0540.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0540 : ledger0540.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0540 : ledger0540.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0540 : ledger0540.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0540 : ledger0540.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0540 : ledger0540.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0540 : ledger0540.searchHeader ranks0540=true :=
  ledger0540.header_of_parts ranks0540 checkedSlots0540
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0540.rawTestPair ranks0540 u)) pairs0_0540 pairs1_0540 pairs2_0540 pairs3_0540 pairs4_0540 pairs5_0540 pairs6_0540 pairs7_0540)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0540.tailWindow) tail_0_0540 tail_1_0540 tail_2_0540 tail_3_0540 tail_4_0540 tail_5_0540 tail_6_0540 tail_7_0540 tail_8_0540 tail_9_0540 tail_10_0540 tail_11_0540 tail_12_0540 tail_13_0540 tail_14_0540 tail_15_0540)

private def state0540_0000 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,1)],[0,2,3,4,5,6,7],253796352⟩

private theorem verified0540_0000 : state0540_0000.Tested ledger0540 ranks0540 :=
  by decide +kernel

private def state0540_0001 : PriceSearch.SearchPosition := ledger0540.rootPosition

private def saved0540_0001 : PriceSearch.Saved ledger0540 ranks0540 :=
  PriceSearch.Saved.insert state0540_0000 verified0540_0000 (
    PriceSearch.Saved.empty ledger0540 ranks0540)

private theorem verified0540_0001 : state0540_0001.Tested ledger0540 ranks0540 :=
  saved0540_0001.completes state0540_0001 (by decide +kernel)

theorem covered0540 : ledger0540.Certificate :=
  ledger0540.certificate_search ranks0540 checkedHeader0540 verified0540_0001

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0608 : ledger0608.sortedSlot ranks0608 0=true :=
  by decide +kernel

private theorem ordered_1_0608 : ledger0608.sortedSlot ranks0608 1=true :=
  by decide +kernel

private theorem ordered_2_0608 : ledger0608.sortedSlot ranks0608 2=true :=
  by decide +kernel

private theorem ordered_3_0608 : ledger0608.sortedSlot ranks0608 3=true :=
  by decide +kernel

private theorem ordered_4_0608 : ledger0608.sortedSlot ranks0608 4=true :=
  by decide +kernel

private theorem ordered_5_0608 : ledger0608.sortedSlot ranks0608 5=true :=
  by decide +kernel

private theorem ordered_6_0608 : ledger0608.sortedSlot ranks0608 6=true :=
  by decide +kernel

private theorem ordered_7_0608 : ledger0608.sortedSlot ranks0608 7=true :=
  by decide +kernel

private theorem names_0_0608 : ledger0608.coveredSlot ranks0608 0=true :=
  by decide +kernel

private theorem names_1_0608 : ledger0608.coveredSlot ranks0608 1=true :=
  by decide +kernel

private theorem names_2_0608 : ledger0608.coveredSlot ranks0608 2=true :=
  by decide +kernel

private theorem names_3_0608 : ledger0608.coveredSlot ranks0608 3=true :=
  by decide +kernel

private theorem names_4_0608 : ledger0608.coveredSlot ranks0608 4=true :=
  by decide +kernel

private theorem names_5_0608 : ledger0608.coveredSlot ranks0608 5=true :=
  by decide +kernel

private theorem names_6_0608 : ledger0608.coveredSlot ranks0608 6=true :=
  by decide +kernel

private theorem names_7_0608 : ledger0608.coveredSlot ranks0608 7=true :=
  by decide +kernel

private theorem checkedSlots0608 : ledger0608.slotChecks ranks0608=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0608.sortedSlot ranks0608 u && ledger0608.coveredSlot ranks0608 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0608,names_0_0608⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0608,names_1_0608⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0608,names_2_0608⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0608,names_3_0608⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0608,names_4_0608⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0608,names_5_0608⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0608,names_6_0608⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0608,names_7_0608⟩)

private theorem pair0_1_0608 : ledger0608.rawTestPair ranks0608 0 1=true :=
  by decide +kernel

private theorem pair0_2_0608 : ledger0608.rawTestPair ranks0608 0 2=true :=
  by decide +kernel

private theorem pair0_3_0608 : ledger0608.rawTestPair ranks0608 0 3=true :=
  by decide +kernel

private theorem pair0_4_0608 : ledger0608.rawTestPair ranks0608 0 4=true :=
  by decide +kernel

private theorem pair0_5_0608 : ledger0608.rawTestPair ranks0608 0 5=true :=
  by decide +kernel

private theorem pair0_6_0608 : ledger0608.rawTestPair ranks0608 0 6=true :=
  by decide +kernel

private theorem pair0_7_0608 : ledger0608.rawTestPair ranks0608 0 7=true :=
  by decide +kernel

private theorem pairs0_0608 : (List.finRange 8).all (ledger0608.rawTestPair ranks0608 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0608.rawTestPair ranks0608 0)
    (by decide +kernel) pair0_1_0608 pair0_2_0608 pair0_3_0608 pair0_4_0608 pair0_5_0608 pair0_6_0608 pair0_7_0608

private theorem pairs1_0608 : (List.finRange 8).all (ledger0608.rawTestPair ranks0608 1)=true :=
  by decide +kernel

private theorem pairs2_0608 : (List.finRange 8).all (ledger0608.rawTestPair ranks0608 2)=true :=
  by decide +kernel

private theorem pairs3_0608 : (List.finRange 8).all (ledger0608.rawTestPair ranks0608 3)=true :=
  by decide +kernel

private theorem pairs4_0608 : (List.finRange 8).all (ledger0608.rawTestPair ranks0608 4)=true :=
  by decide +kernel

private theorem pairs5_0608 : (List.finRange 8).all (ledger0608.rawTestPair ranks0608 5)=true :=
  by decide +kernel

private theorem pairs6_0608 : (List.finRange 8).all (ledger0608.rawTestPair ranks0608 6)=true :=
  by decide +kernel

private theorem pairs7_0608 : (List.finRange 8).all (ledger0608.rawTestPair ranks0608 7)=true :=
  by decide +kernel

private theorem tail_0_0608 : ledger0608.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0608 : ledger0608.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0608 : ledger0608.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0608 : ledger0608.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0608 : ledger0608.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0608 : ledger0608.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0608 : ledger0608.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0608 : ledger0608.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0608 : ledger0608.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0608 : ledger0608.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0608 : ledger0608.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0608 : ledger0608.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0608 : ledger0608.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0608 : ledger0608.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0608 : ledger0608.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0608 : ledger0608.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0608 : ledger0608.searchHeader ranks0608=true :=
  ledger0608.header_of_parts ranks0608 checkedSlots0608
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0608.rawTestPair ranks0608 u)) pairs0_0608 pairs1_0608 pairs2_0608 pairs3_0608 pairs4_0608 pairs5_0608 pairs6_0608 pairs7_0608)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0608.tailWindow) tail_0_0608 tail_1_0608 tail_2_0608 tail_3_0608 tail_4_0608 tail_5_0608 tail_6_0608 tail_7_0608 tail_8_0608 tail_9_0608 tail_10_0608 tail_11_0608 tail_12_0608 tail_13_0608 tail_14_0608 tail_15_0608)

private def state0608_0000 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(5,0,4)],[0,2,4,6,7],708870144⟩

private theorem verified0608_0000 : state0608_0000.Tested ledger0608 ranks0608 :=
  by decide +kernel

private def state0608_0001 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],483483648⟩

private def saved0608_0001 : PriceSearch.Saved ledger0608 ranks0608 :=
  PriceSearch.Saved.insert state0608_0000 verified0608_0000 (
    PriceSearch.Saved.empty ledger0608 ranks0608)

private theorem verified0608_0001 : state0608_0001.Tested ledger0608 ranks0608 :=
  saved0608_0001.completes state0608_0001 (by decide +kernel)

private def state0608_0002 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],256376832⟩

private def saved0608_0002 : PriceSearch.Saved ledger0608 ranks0608 :=
  PriceSearch.Saved.insert state0608_0001 verified0608_0001 (
    PriceSearch.Saved.empty ledger0608 ranks0608)

private theorem verified0608_0002 : state0608_0002.Tested ledger0608 ranks0608 :=
  saved0608_0002.completes state0608_0002 (by decide +kernel)

private def state0608_0003 : PriceSearch.SearchPosition := ledger0608.rootPosition

private def saved0608_0003 : PriceSearch.Saved ledger0608 ranks0608 :=
  PriceSearch.Saved.insert state0608_0002 verified0608_0002 (
    PriceSearch.Saved.empty ledger0608 ranks0608)

private theorem verified0608_0003 : state0608_0003.Tested ledger0608 ranks0608 :=
  saved0608_0003.completes state0608_0003 (by decide +kernel)

theorem covered0608 : ledger0608.Certificate :=
  ledger0608.certificate_search ranks0608 checkedHeader0608 verified0608_0003

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0682 : ledger0682.sortedSlot ranks0682 0=true :=
  by decide +kernel

private theorem ordered_1_0682 : ledger0682.sortedSlot ranks0682 1=true :=
  by decide +kernel

private theorem ordered_2_0682 : ledger0682.sortedSlot ranks0682 2=true :=
  by decide +kernel

private theorem ordered_3_0682 : ledger0682.sortedSlot ranks0682 3=true :=
  by decide +kernel

private theorem ordered_4_0682 : ledger0682.sortedSlot ranks0682 4=true :=
  by decide +kernel

private theorem ordered_5_0682 : ledger0682.sortedSlot ranks0682 5=true :=
  by decide +kernel

private theorem ordered_6_0682 : ledger0682.sortedSlot ranks0682 6=true :=
  by decide +kernel

private theorem ordered_7_0682 : ledger0682.sortedSlot ranks0682 7=true :=
  by decide +kernel

private theorem names_0_0682 : ledger0682.coveredSlot ranks0682 0=true :=
  by decide +kernel

private theorem names_1_0682 : ledger0682.coveredSlot ranks0682 1=true :=
  by decide +kernel

private theorem names_2_0682 : ledger0682.coveredSlot ranks0682 2=true :=
  by decide +kernel

private theorem names_3_0682 : ledger0682.coveredSlot ranks0682 3=true :=
  by decide +kernel

private theorem names_4_0682 : ledger0682.coveredSlot ranks0682 4=true :=
  by decide +kernel

private theorem names_5_0682 : ledger0682.coveredSlot ranks0682 5=true :=
  by decide +kernel

private theorem names_6_0682 : ledger0682.coveredSlot ranks0682 6=true :=
  by decide +kernel

private theorem names_7_0682 : ledger0682.coveredSlot ranks0682 7=true :=
  by decide +kernel

private theorem checkedSlots0682 : ledger0682.slotChecks ranks0682=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0682.sortedSlot ranks0682 u && ledger0682.coveredSlot ranks0682 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0682,names_0_0682⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0682,names_1_0682⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0682,names_2_0682⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0682,names_3_0682⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0682,names_4_0682⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0682,names_5_0682⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0682,names_6_0682⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0682,names_7_0682⟩)

private theorem pair0_2_0682 : ledger0682.rawTestPair ranks0682 0 2=true :=
  by decide +kernel

private theorem pairs0_0682 : (List.finRange 8).all (ledger0682.rawTestPair ranks0682 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0682.rawTestPair ranks0682 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0682 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0682 : (List.finRange 8).all (ledger0682.rawTestPair ranks0682 1)=true :=
  by decide +kernel

private theorem pair2_3_0682 : ledger0682.rawTestPair ranks0682 2 3=true :=
  by decide +kernel

private theorem pair2_4_0682 : ledger0682.rawTestPair ranks0682 2 4=true :=
  by decide +kernel

private theorem pair2_5_0682 : ledger0682.rawTestPair ranks0682 2 5=true :=
  by decide +kernel

private theorem pair2_6_0682 : ledger0682.rawTestPair ranks0682 2 6=true :=
  by decide +kernel

private theorem pair2_7_0682 : ledger0682.rawTestPair ranks0682 2 7=true :=
  by decide +kernel

private theorem pairs2_0682 : (List.finRange 8).all (ledger0682.rawTestPair ranks0682 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0682.rawTestPair ranks0682 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0682 pair2_4_0682 pair2_5_0682 pair2_6_0682 pair2_7_0682

private theorem pairs3_0682 : (List.finRange 8).all (ledger0682.rawTestPair ranks0682 3)=true :=
  by decide +kernel

private theorem pairs4_0682 : (List.finRange 8).all (ledger0682.rawTestPair ranks0682 4)=true :=
  by decide +kernel

private theorem pairs5_0682 : (List.finRange 8).all (ledger0682.rawTestPair ranks0682 5)=true :=
  by decide +kernel

private theorem pairs6_0682 : (List.finRange 8).all (ledger0682.rawTestPair ranks0682 6)=true :=
  by decide +kernel

private theorem pairs7_0682 : (List.finRange 8).all (ledger0682.rawTestPair ranks0682 7)=true :=
  by decide +kernel

private theorem tail_0_0682 : ledger0682.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0682 : ledger0682.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0682 : ledger0682.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0682 : ledger0682.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0682 : ledger0682.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0682 : ledger0682.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0682 : ledger0682.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0682 : ledger0682.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0682 : ledger0682.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0682 : ledger0682.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0682 : ledger0682.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0682 : ledger0682.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0682 : ledger0682.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0682 : ledger0682.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0682 : ledger0682.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0682 : ledger0682.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0682 : ledger0682.searchHeader ranks0682=true :=
  ledger0682.header_of_parts ranks0682 checkedSlots0682
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0682.rawTestPair ranks0682 u)) pairs0_0682 pairs1_0682 pairs2_0682 pairs3_0682 pairs4_0682 pairs5_0682 pairs6_0682 pairs7_0682)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0682.tailWindow) tail_0_0682 tail_1_0682 tail_2_0682 tail_3_0682 tail_4_0682 tail_5_0682 tail_6_0682 tail_7_0682 tail_8_0682 tail_9_0682 tail_10_0682 tail_11_0682 tail_12_0682 tail_13_0682 tail_14_0682 tail_15_0682)

private def state0682_0000 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(3,0,2)],[0,2],1389330432⟩

private theorem verified0682_0000 : state0682_0000.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0001 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4)],[0,2,3],1203339264⟩

private def saved0682_0001 : PriceSearch.Saved ledger0682 ranks0682 :=
  PriceSearch.Saved.insert state0682_0000 verified0682_0000 (
    PriceSearch.Saved.empty ledger0682 ranks0682)

private theorem verified0682_0001 : state0682_0001.Tested ledger0682 ranks0682 :=
  saved0682_0001.completes state0682_0001 (by decide +kernel)

private def state0682_0002 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,9)],[0,2,3],1130754048⟩

private theorem verified0682_0002 : state0682_0002.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0003 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,6)],[0,2,3],1126662144⟩

private theorem verified0682_0003 : state0682_0003.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0004 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3)],[0,2,3,7],972152832⟩

private def saved0682_0004 : PriceSearch.Saved ledger0682 ranks0682 :=
  PriceSearch.Saved.insert state0682_0001 verified0682_0001 (
    PriceSearch.Saved.insert state0682_0002 verified0682_0002 (
    PriceSearch.Saved.insert state0682_0003 verified0682_0003 (
    PriceSearch.Saved.empty ledger0682 ranks0682)))

private theorem verified0682_0004 : state0682_0004.Tested ledger0682 ranks0682 :=
  saved0682_0004.completes state0682_0004 (by decide +kernel)

private def state0682_0005 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(5,0,3),(6,1,9)],[0,2,3,7],898486272⟩

private theorem verified0682_0005 : state0682_0005.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0006 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,7)],[0,2,3,7],896876544⟩

private theorem verified0682_0006 : state0682_0006.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0007 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,5)],[0,2,3,7],899653632⟩

private theorem verified0682_0007 : state0682_0007.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0008 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,4)],[0,2,3,7],887365632⟩

private theorem verified0682_0008 : state0682_0008.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0009 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,0,3)],[0,2,3,6,7],734380032⟩

private def saved0682_0009 : PriceSearch.Saved ledger0682 ranks0682 :=
  PriceSearch.Saved.insert state0682_0004 verified0682_0004 (
    PriceSearch.Saved.insert state0682_0005 verified0682_0005 (
    PriceSearch.Saved.insert state0682_0006 verified0682_0006 (
    PriceSearch.Saved.insert state0682_0007 verified0682_0007 (
    PriceSearch.Saved.insert state0682_0008 verified0682_0008 (
    PriceSearch.Saved.empty ledger0682 ranks0682)))))

private theorem verified0682_0009 : state0682_0009.Tested ledger0682 ranks0682 :=
  saved0682_0009.completes state0682_0009 (by decide +kernel)

private def state0682_0010 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(5,0,9)],[0,2,3,6,7],679759872⟩

private theorem verified0682_0010 : state0682_0010.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0011 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,0,7)],[0,2,3,6,7],676134912⟩

private theorem verified0682_0011 : state0682_0011.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0012 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,0,4)],[0,2,3,6,7],673923072⟩

private theorem verified0682_0012 : state0682_0012.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0013 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,0,5)],[0,2,3,6,7],675028992⟩

private theorem verified0682_0013 : state0682_0013.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0014 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,0,8)],[0,2,3,6,7],673579008⟩

private theorem verified0682_0014 : state0682_0014.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0015 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,0,6)],[0,2,3,6,7],667004928⟩

private theorem verified0682_0015 : state0682_0015.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0016 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,1,4)],[0,2,3,5,6,7],501399552⟩

private def saved0682_0016 : PriceSearch.Saved ledger0682 ranks0682 :=
  PriceSearch.Saved.insert state0682_0009 verified0682_0009 (
    PriceSearch.Saved.insert state0682_0010 verified0682_0010 (
    PriceSearch.Saved.insert state0682_0011 verified0682_0011 (
    PriceSearch.Saved.insert state0682_0012 verified0682_0012 (
    PriceSearch.Saved.insert state0682_0013 verified0682_0013 (
    PriceSearch.Saved.insert state0682_0014 verified0682_0014 (
    PriceSearch.Saved.insert state0682_0015 verified0682_0015 (
    PriceSearch.Saved.empty ledger0682 ranks0682)))))))

private theorem verified0682_0016 : state0682_0016.Tested ledger0682 ranks0682 :=
  saved0682_0016.completes state0682_0016 (by decide +kernel)

private def state0682_0017 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,1,6)],[0,2,3,5,6,7],455319552⟩

private theorem verified0682_0017 : state0682_0017.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0018 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,9)],[0,2,3,5,6,7],450711552⟩

private theorem verified0682_0018 : state0682_0018.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0019 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,1,5)],[0,2,3,5,6,7],451878912⟩

private theorem verified0682_0019 : state0682_0019.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0020 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,1,2)],[0,2,3,5,6,7],446103552⟩

private theorem verified0682_0020 : state0682_0020.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0021 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,1,8)],[0,2,3,5,6,7],445734912⟩

private theorem verified0682_0021 : state0682_0021.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0022 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,1,3)],[0,2,3,5,6,7],448561152⟩

private theorem verified0682_0022 : state0682_0022.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0023 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,1,7)],[0,2,3,5,6,7],437256192⟩

private theorem verified0682_0023 : state0682_0023.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0024 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,1,0)],[0,2,3,5,6,7],436887552⟩

private theorem verified0682_0024 : state0682_0024.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0025 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,9,4)],[0,2,3,5,6,7],394248192⟩

private theorem verified0682_0025 : state0682_0025.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0026 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,8,4)],[0,2,3,5,6,7],389087232⟩

private theorem verified0682_0026 : state0682_0026.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0027 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,1)],[0,2,3,4,5,6,7],264978432⟩

private def saved0682_0027 : PriceSearch.Saved ledger0682 ranks0682 :=
  PriceSearch.Saved.insert state0682_0016 verified0682_0016 (
    PriceSearch.Saved.insert state0682_0017 verified0682_0017 (
    PriceSearch.Saved.insert state0682_0018 verified0682_0018 (
    PriceSearch.Saved.insert state0682_0019 verified0682_0019 (
    PriceSearch.Saved.insert state0682_0020 verified0682_0020 (
    PriceSearch.Saved.insert state0682_0021 verified0682_0021 (
    PriceSearch.Saved.insert state0682_0022 verified0682_0022 (
    PriceSearch.Saved.insert state0682_0023 verified0682_0023 (
    PriceSearch.Saved.insert state0682_0024 verified0682_0024 (
    PriceSearch.Saved.insert state0682_0025 verified0682_0025 (
    PriceSearch.Saved.insert state0682_0026 verified0682_0026 (
    PriceSearch.Saved.empty ledger0682 ranks0682)))))))))))

private theorem verified0682_0027 : state0682_0027.Tested ledger0682 ranks0682 :=
  saved0682_0027.completes state0682_0027 (by decide +kernel)

private def state0682_0028 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,3)],[0,2,3,4,5,6,7],190513152⟩

private theorem verified0682_0028 : state0682_0028.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0029 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,5)],[0,2,3,4,5,6,7],190758912⟩

private theorem verified0682_0029 : state0682_0029.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0030 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,8)],[0,2,3,4,5,6,7],189038592⟩

private theorem verified0682_0030 : state0682_0030.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0031 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,9)],[0,2,3,4,5,6,7],183631872⟩

private theorem verified0682_0031 : state0682_0031.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0032 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,6)],[0,2,3,4,5,6,7],176996352⟩

private theorem verified0682_0032 : state0682_0032.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0033 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,7)],[0,2,3,4,5,6,7],176996352⟩

private theorem verified0682_0033 : state0682_0033.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0034 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,2)],[0,2,3,4,5,6,7],179699712⟩

private theorem verified0682_0034 : state0682_0034.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0035 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,1)],[0,2,3,4,5,6,7],149839872⟩

private theorem verified0682_0035 : state0682_0035.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0036 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,4)],[0,2,3,4,5,6,7],190513152⟩

private theorem verified0682_0036 : state0682_0036.Tested ledger0682 ranks0682 :=
  by decide +kernel

private def state0682_0037 : PriceSearch.SearchPosition := ledger0682.rootPosition

private def saved0682_0037 : PriceSearch.Saved ledger0682 ranks0682 :=
  PriceSearch.Saved.insert state0682_0027 verified0682_0027 (
    PriceSearch.Saved.insert state0682_0028 verified0682_0028 (
    PriceSearch.Saved.insert state0682_0029 verified0682_0029 (
    PriceSearch.Saved.insert state0682_0030 verified0682_0030 (
    PriceSearch.Saved.insert state0682_0031 verified0682_0031 (
    PriceSearch.Saved.insert state0682_0032 verified0682_0032 (
    PriceSearch.Saved.insert state0682_0033 verified0682_0033 (
    PriceSearch.Saved.insert state0682_0034 verified0682_0034 (
    PriceSearch.Saved.insert state0682_0035 verified0682_0035 (
    PriceSearch.Saved.insert state0682_0036 verified0682_0036 (
    PriceSearch.Saved.empty ledger0682 ranks0682))))))))))

private theorem verified0682_0037 : state0682_0037.Tested ledger0682 ranks0682 :=
  saved0682_0037.completes state0682_0037 (by decide +kernel)

theorem covered0682 : ledger0682.Certificate :=
  ledger0682.certificate_search ranks0682 checkedHeader0682 verified0682_0037

end Levine.BookPair.PriceChecks
