import Levine.BookPairPriceData.Part033
import Levine.BookPairPriceData.Part034
import Levine.BookPairPriceRankData.Part033
import Levine.BookPairPriceRankData.Part034
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0274 : ledger0274.sortedSlot ranks0274 0=true :=
  by decide +kernel

private theorem ordered_1_0274 : ledger0274.sortedSlot ranks0274 1=true :=
  by decide +kernel

private theorem ordered_2_0274 : ledger0274.sortedSlot ranks0274 2=true :=
  by decide +kernel

private theorem ordered_3_0274 : ledger0274.sortedSlot ranks0274 3=true :=
  by decide +kernel

private theorem ordered_4_0274 : ledger0274.sortedSlot ranks0274 4=true :=
  by decide +kernel

private theorem ordered_5_0274 : ledger0274.sortedSlot ranks0274 5=true :=
  by decide +kernel

private theorem ordered_6_0274 : ledger0274.sortedSlot ranks0274 6=true :=
  by decide +kernel

private theorem ordered_7_0274 : ledger0274.sortedSlot ranks0274 7=true :=
  by decide +kernel

private theorem names_0_0274 : ledger0274.coveredSlot ranks0274 0=true :=
  by decide +kernel

private theorem names_1_0274 : ledger0274.coveredSlot ranks0274 1=true :=
  by decide +kernel

private theorem names_2_0274 : ledger0274.coveredSlot ranks0274 2=true :=
  by decide +kernel

private theorem names_3_0274 : ledger0274.coveredSlot ranks0274 3=true :=
  by decide +kernel

private theorem names_4_0274 : ledger0274.coveredSlot ranks0274 4=true :=
  by decide +kernel

private theorem names_5_0274 : ledger0274.coveredSlot ranks0274 5=true :=
  by decide +kernel

private theorem names_6_0274 : ledger0274.coveredSlot ranks0274 6=true :=
  by decide +kernel

private theorem names_7_0274 : ledger0274.coveredSlot ranks0274 7=true :=
  by decide +kernel

private theorem checkedSlots0274 : ledger0274.slotChecks ranks0274=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0274.sortedSlot ranks0274 u && ledger0274.coveredSlot ranks0274 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0274,names_0_0274⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0274,names_1_0274⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0274,names_2_0274⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0274,names_3_0274⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0274,names_4_0274⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0274,names_5_0274⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0274,names_6_0274⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0274,names_7_0274⟩)

private theorem pair0_2_0274 : ledger0274.rawTestPair ranks0274 0 2=true :=
  by decide +kernel

private theorem pairs0_0274 : (List.finRange 8).all (ledger0274.rawTestPair ranks0274 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0274.rawTestPair ranks0274 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0274 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0274 : (List.finRange 8).all (ledger0274.rawTestPair ranks0274 1)=true :=
  by decide +kernel

private theorem pairs2_0274 : (List.finRange 8).all (ledger0274.rawTestPair ranks0274 2)=true :=
  by decide +kernel

private theorem pairs3_0274 : (List.finRange 8).all (ledger0274.rawTestPair ranks0274 3)=true :=
  by decide +kernel

private theorem pairs4_0274 : (List.finRange 8).all (ledger0274.rawTestPair ranks0274 4)=true :=
  by decide +kernel

private theorem pairs5_0274 : (List.finRange 8).all (ledger0274.rawTestPair ranks0274 5)=true :=
  by decide +kernel

private theorem pairs6_0274 : (List.finRange 8).all (ledger0274.rawTestPair ranks0274 6)=true :=
  by decide +kernel

private theorem pairs7_0274 : (List.finRange 8).all (ledger0274.rawTestPair ranks0274 7)=true :=
  by decide +kernel

private theorem tail_0_0274 : ledger0274.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0274 : ledger0274.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0274 : ledger0274.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0274 : ledger0274.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0274 : ledger0274.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0274 : ledger0274.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0274 : ledger0274.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0274 : ledger0274.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0274 : ledger0274.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0274 : ledger0274.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0274 : ledger0274.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0274 : ledger0274.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0274 : ledger0274.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0274 : ledger0274.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0274 : ledger0274.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0274 : ledger0274.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0274 : ledger0274.searchHeader ranks0274=true :=
  ledger0274.header_of_parts ranks0274 checkedSlots0274
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0274.rawTestPair ranks0274 u)) pairs0_0274 pairs1_0274 pairs2_0274 pairs3_0274 pairs4_0274 pairs5_0274 pairs6_0274 pairs7_0274)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0274.tailWindow) tail_0_0274 tail_1_0274 tail_2_0274 tail_3_0274 tail_4_0274 tail_5_0274 tail_6_0274 tail_7_0274 tail_8_0274 tail_9_0274 tail_10_0274 tail_11_0274 tail_12_0274 tail_13_0274 tail_14_0274 tail_15_0274)

theorem covered0274 : ledger0274.Certificate :=
  ledger0274.certificate_search ranks0274 checkedHeader0274 (by decide +kernel)

private theorem ordered_0_0265 : ledger0265.sortedSlot ranks0265 0=true :=
  by decide +kernel

private theorem ordered_1_0265 : ledger0265.sortedSlot ranks0265 1=true :=
  by decide +kernel

private theorem ordered_2_0265 : ledger0265.sortedSlot ranks0265 2=true :=
  by decide +kernel

private theorem ordered_3_0265 : ledger0265.sortedSlot ranks0265 3=true :=
  by decide +kernel

private theorem ordered_4_0265 : ledger0265.sortedSlot ranks0265 4=true :=
  by decide +kernel

private theorem ordered_5_0265 : ledger0265.sortedSlot ranks0265 5=true :=
  by decide +kernel

private theorem ordered_6_0265 : ledger0265.sortedSlot ranks0265 6=true :=
  by decide +kernel

private theorem ordered_7_0265 : ledger0265.sortedSlot ranks0265 7=true :=
  by decide +kernel

private theorem names_0_0265 : ledger0265.coveredSlot ranks0265 0=true :=
  by decide +kernel

private theorem names_1_0265 : ledger0265.coveredSlot ranks0265 1=true :=
  by decide +kernel

private theorem names_2_0265 : ledger0265.coveredSlot ranks0265 2=true :=
  by decide +kernel

private theorem names_3_0265 : ledger0265.coveredSlot ranks0265 3=true :=
  by decide +kernel

private theorem names_4_0265 : ledger0265.coveredSlot ranks0265 4=true :=
  by decide +kernel

private theorem names_5_0265 : ledger0265.coveredSlot ranks0265 5=true :=
  by decide +kernel

private theorem names_6_0265 : ledger0265.coveredSlot ranks0265 6=true :=
  by decide +kernel

private theorem names_7_0265 : ledger0265.coveredSlot ranks0265 7=true :=
  by decide +kernel

private theorem checkedSlots0265 : ledger0265.slotChecks ranks0265=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0265.sortedSlot ranks0265 u && ledger0265.coveredSlot ranks0265 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0265,names_0_0265⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0265,names_1_0265⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0265,names_2_0265⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0265,names_3_0265⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0265,names_4_0265⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0265,names_5_0265⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0265,names_6_0265⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0265,names_7_0265⟩)

private theorem pairs0_0265 : (List.finRange 8).all (ledger0265.rawTestPair ranks0265 0)=true :=
  by decide +kernel

private theorem pairs1_0265 : (List.finRange 8).all (ledger0265.rawTestPair ranks0265 1)=true :=
  by decide +kernel

private theorem pairs2_0265 : (List.finRange 8).all (ledger0265.rawTestPair ranks0265 2)=true :=
  by decide +kernel

private theorem pairs3_0265 : (List.finRange 8).all (ledger0265.rawTestPair ranks0265 3)=true :=
  by decide +kernel

private theorem pairs4_0265 : (List.finRange 8).all (ledger0265.rawTestPair ranks0265 4)=true :=
  by decide +kernel

private theorem pairs5_0265 : (List.finRange 8).all (ledger0265.rawTestPair ranks0265 5)=true :=
  by decide +kernel

private theorem pairs6_0265 : (List.finRange 8).all (ledger0265.rawTestPair ranks0265 6)=true :=
  by decide +kernel

private theorem pairs7_0265 : (List.finRange 8).all (ledger0265.rawTestPair ranks0265 7)=true :=
  by decide +kernel

private theorem tail_0_0265 : ledger0265.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0265 : ledger0265.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0265 : ledger0265.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0265 : ledger0265.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0265 : ledger0265.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0265 : ledger0265.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0265 : ledger0265.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0265 : ledger0265.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0265 : ledger0265.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0265 : ledger0265.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0265 : ledger0265.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0265 : ledger0265.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0265 : ledger0265.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0265 : ledger0265.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0265 : ledger0265.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0265 : ledger0265.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0265 : ledger0265.searchHeader ranks0265=true :=
  ledger0265.header_of_parts ranks0265 checkedSlots0265
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0265.rawTestPair ranks0265 u)) pairs0_0265 pairs1_0265 pairs2_0265 pairs3_0265 pairs4_0265 pairs5_0265 pairs6_0265 pairs7_0265)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0265.tailWindow) tail_0_0265 tail_1_0265 tail_2_0265 tail_3_0265 tail_4_0265 tail_5_0265 tail_6_0265 tail_7_0265 tail_8_0265 tail_9_0265 tail_10_0265 tail_11_0265 tail_12_0265 tail_13_0265 tail_14_0265 tail_15_0265)

theorem covered0265 : ledger0265.Certificate :=
  ledger0265.certificate_search ranks0265 checkedHeader0265 (by decide +kernel)

private theorem ordered_0_0275 : ledger0275.sortedSlot ranks0275 0=true :=
  by decide +kernel

private theorem ordered_1_0275 : ledger0275.sortedSlot ranks0275 1=true :=
  by decide +kernel

private theorem ordered_2_0275 : ledger0275.sortedSlot ranks0275 2=true :=
  by decide +kernel

private theorem ordered_3_0275 : ledger0275.sortedSlot ranks0275 3=true :=
  by decide +kernel

private theorem ordered_4_0275 : ledger0275.sortedSlot ranks0275 4=true :=
  by decide +kernel

private theorem ordered_5_0275 : ledger0275.sortedSlot ranks0275 5=true :=
  by decide +kernel

private theorem ordered_6_0275 : ledger0275.sortedSlot ranks0275 6=true :=
  by decide +kernel

private theorem ordered_7_0275 : ledger0275.sortedSlot ranks0275 7=true :=
  by decide +kernel

private theorem names_0_0275 : ledger0275.coveredSlot ranks0275 0=true :=
  by decide +kernel

private theorem names_1_0275 : ledger0275.coveredSlot ranks0275 1=true :=
  by decide +kernel

private theorem names_2_0275 : ledger0275.coveredSlot ranks0275 2=true :=
  by decide +kernel

private theorem names_3_0275 : ledger0275.coveredSlot ranks0275 3=true :=
  by decide +kernel

private theorem names_4_0275 : ledger0275.coveredSlot ranks0275 4=true :=
  by decide +kernel

private theorem names_5_0275 : ledger0275.coveredSlot ranks0275 5=true :=
  by decide +kernel

private theorem names_6_0275 : ledger0275.coveredSlot ranks0275 6=true :=
  by decide +kernel

private theorem names_7_0275 : ledger0275.coveredSlot ranks0275 7=true :=
  by decide +kernel

private theorem checkedSlots0275 : ledger0275.slotChecks ranks0275=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0275.sortedSlot ranks0275 u && ledger0275.coveredSlot ranks0275 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0275,names_0_0275⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0275,names_1_0275⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0275,names_2_0275⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0275,names_3_0275⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0275,names_4_0275⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0275,names_5_0275⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0275,names_6_0275⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0275,names_7_0275⟩)

private theorem pairs0_0275 : (List.finRange 8).all (ledger0275.rawTestPair ranks0275 0)=true :=
  by decide +kernel

private theorem pairs1_0275 : (List.finRange 8).all (ledger0275.rawTestPair ranks0275 1)=true :=
  by decide +kernel

private theorem pairs2_0275 : (List.finRange 8).all (ledger0275.rawTestPair ranks0275 2)=true :=
  by decide +kernel

private theorem pairs3_0275 : (List.finRange 8).all (ledger0275.rawTestPair ranks0275 3)=true :=
  by decide +kernel

private theorem pairs4_0275 : (List.finRange 8).all (ledger0275.rawTestPair ranks0275 4)=true :=
  by decide +kernel

private theorem pairs5_0275 : (List.finRange 8).all (ledger0275.rawTestPair ranks0275 5)=true :=
  by decide +kernel

private theorem pairs6_0275 : (List.finRange 8).all (ledger0275.rawTestPair ranks0275 6)=true :=
  by decide +kernel

private theorem pairs7_0275 : (List.finRange 8).all (ledger0275.rawTestPair ranks0275 7)=true :=
  by decide +kernel

private theorem tail_0_0275 : ledger0275.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0275 : ledger0275.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0275 : ledger0275.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0275 : ledger0275.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0275 : ledger0275.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0275 : ledger0275.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0275 : ledger0275.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0275 : ledger0275.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0275 : ledger0275.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0275 : ledger0275.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0275 : ledger0275.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0275 : ledger0275.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0275 : ledger0275.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0275 : ledger0275.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0275 : ledger0275.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0275 : ledger0275.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0275 : ledger0275.searchHeader ranks0275=true :=
  ledger0275.header_of_parts ranks0275 checkedSlots0275
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0275.rawTestPair ranks0275 u)) pairs0_0275 pairs1_0275 pairs2_0275 pairs3_0275 pairs4_0275 pairs5_0275 pairs6_0275 pairs7_0275)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0275.tailWindow) tail_0_0275 tail_1_0275 tail_2_0275 tail_3_0275 tail_4_0275 tail_5_0275 tail_6_0275 tail_7_0275 tail_8_0275 tail_9_0275 tail_10_0275 tail_11_0275 tail_12_0275 tail_13_0275 tail_14_0275 tail_15_0275)

private def state0275_0000 : PriceSearch.SearchPosition := ⟨6,8,[(5,0,1),(3,0,4)],[0,1,2,4,6,7],460849152⟩

private theorem verified0275_0000 : state0275_0000.Tested ledger0275 ranks0275 :=
  by decide +kernel

private def state0275_0001 : PriceSearch.SearchPosition := ⟨7,8,[(5,0,1)],[0,1,2,3,4,6,7],248512512⟩

private def saved0275_0001 : PriceSearch.Saved ledger0275 ranks0275 :=
  PriceSearch.Saved.insert state0275_0000 verified0275_0000 (
    PriceSearch.Saved.empty ledger0275 ranks0275)

private theorem verified0275_0001 : state0275_0001.Tested ledger0275 ranks0275 :=
  saved0275_0001.completes state0275_0001 (by decide +kernel)

private def state0275_0002 : PriceSearch.SearchPosition := ledger0275.rootPosition

private def saved0275_0002 : PriceSearch.Saved ledger0275 ranks0275 :=
  PriceSearch.Saved.insert state0275_0001 verified0275_0001 (
    PriceSearch.Saved.empty ledger0275 ranks0275)

private theorem verified0275_0002 : state0275_0002.Tested ledger0275 ranks0275 :=
  saved0275_0002.completes state0275_0002 (by decide +kernel)

theorem covered0275 : ledger0275.Certificate :=
  ledger0275.certificate_search ranks0275 checkedHeader0275 verified0275_0002

private theorem ordered_0_0277 : ledger0277.sortedSlot ranks0277 0=true :=
  by decide +kernel

private theorem ordered_1_0277 : ledger0277.sortedSlot ranks0277 1=true :=
  by decide +kernel

private theorem ordered_2_0277 : ledger0277.sortedSlot ranks0277 2=true :=
  by decide +kernel

private theorem ordered_3_0277 : ledger0277.sortedSlot ranks0277 3=true :=
  by decide +kernel

private theorem ordered_4_0277 : ledger0277.sortedSlot ranks0277 4=true :=
  by decide +kernel

private theorem ordered_5_0277 : ledger0277.sortedSlot ranks0277 5=true :=
  by decide +kernel

private theorem ordered_6_0277 : ledger0277.sortedSlot ranks0277 6=true :=
  by decide +kernel

private theorem ordered_7_0277 : ledger0277.sortedSlot ranks0277 7=true :=
  by decide +kernel

private theorem names_0_0277 : ledger0277.coveredSlot ranks0277 0=true :=
  by decide +kernel

private theorem names_1_0277 : ledger0277.coveredSlot ranks0277 1=true :=
  by decide +kernel

private theorem names_2_0277 : ledger0277.coveredSlot ranks0277 2=true :=
  by decide +kernel

private theorem names_3_0277 : ledger0277.coveredSlot ranks0277 3=true :=
  by decide +kernel

private theorem names_4_0277 : ledger0277.coveredSlot ranks0277 4=true :=
  by decide +kernel

private theorem names_5_0277 : ledger0277.coveredSlot ranks0277 5=true :=
  by decide +kernel

private theorem names_6_0277 : ledger0277.coveredSlot ranks0277 6=true :=
  by decide +kernel

private theorem names_7_0277 : ledger0277.coveredSlot ranks0277 7=true :=
  by decide +kernel

private theorem checkedSlots0277 : ledger0277.slotChecks ranks0277=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0277.sortedSlot ranks0277 u && ledger0277.coveredSlot ranks0277 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0277,names_0_0277⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0277,names_1_0277⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0277,names_2_0277⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0277,names_3_0277⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0277,names_4_0277⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0277,names_5_0277⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0277,names_6_0277⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0277,names_7_0277⟩)

private theorem pairs0_0277 : (List.finRange 8).all (ledger0277.rawTestPair ranks0277 0)=true :=
  by decide +kernel

private theorem pairs1_0277 : (List.finRange 8).all (ledger0277.rawTestPair ranks0277 1)=true :=
  by decide +kernel

private theorem pairs2_0277 : (List.finRange 8).all (ledger0277.rawTestPair ranks0277 2)=true :=
  by decide +kernel

private theorem pairs3_0277 : (List.finRange 8).all (ledger0277.rawTestPair ranks0277 3)=true :=
  by decide +kernel

private theorem pairs4_0277 : (List.finRange 8).all (ledger0277.rawTestPair ranks0277 4)=true :=
  by decide +kernel

private theorem pairs5_0277 : (List.finRange 8).all (ledger0277.rawTestPair ranks0277 5)=true :=
  by decide +kernel

private theorem pairs6_0277 : (List.finRange 8).all (ledger0277.rawTestPair ranks0277 6)=true :=
  by decide +kernel

private theorem pairs7_0277 : (List.finRange 8).all (ledger0277.rawTestPair ranks0277 7)=true :=
  by decide +kernel

private theorem tail_0_0277 : ledger0277.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0277 : ledger0277.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0277 : ledger0277.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0277 : ledger0277.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0277 : ledger0277.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0277 : ledger0277.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0277 : ledger0277.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0277 : ledger0277.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0277 : ledger0277.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0277 : ledger0277.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0277 : ledger0277.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0277 : ledger0277.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0277 : ledger0277.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0277 : ledger0277.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0277 : ledger0277.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0277 : ledger0277.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0277 : ledger0277.searchHeader ranks0277=true :=
  ledger0277.header_of_parts ranks0277 checkedSlots0277
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0277.rawTestPair ranks0277 u)) pairs0_0277 pairs1_0277 pairs2_0277 pairs3_0277 pairs4_0277 pairs5_0277 pairs6_0277 pairs7_0277)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0277.tailWindow) tail_0_0277 tail_1_0277 tail_2_0277 tail_3_0277 tail_4_0277 tail_5_0277 tail_6_0277 tail_7_0277 tail_8_0277 tail_9_0277 tail_10_0277 tail_11_0277 tail_12_0277 tail_13_0277 tail_14_0277 tail_15_0277)

private def state0277_0000 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,3)],[0,1,2,5,6,7],484442112⟩

private theorem verified0277_0000 : state0277_0000.Tested ledger0277 ranks0277 :=
  by decide +kernel

private def state0277_0001 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,1)],[0,1,2,4,5,6,7],248512512⟩

private def saved0277_0001 : PriceSearch.Saved ledger0277 ranks0277 :=
  PriceSearch.Saved.insert state0277_0000 verified0277_0000 (
    PriceSearch.Saved.empty ledger0277 ranks0277)

private theorem verified0277_0001 : state0277_0001.Tested ledger0277 ranks0277 :=
  saved0277_0001.completes state0277_0001 (by decide +kernel)

private def state0277_0002 : PriceSearch.SearchPosition := ledger0277.rootPosition

private def saved0277_0002 : PriceSearch.Saved ledger0277 ranks0277 :=
  PriceSearch.Saved.insert state0277_0001 verified0277_0001 (
    PriceSearch.Saved.empty ledger0277 ranks0277)

private theorem verified0277_0002 : state0277_0002.Tested ledger0277 ranks0277 :=
  saved0277_0002.completes state0277_0002 (by decide +kernel)

theorem covered0277 : ledger0277.Certificate :=
  ledger0277.certificate_search ranks0277 checkedHeader0277 verified0277_0002

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0276 : ledger0276.sortedSlot ranks0276 0=true :=
  by decide +kernel

private theorem ordered_1_0276 : ledger0276.sortedSlot ranks0276 1=true :=
  by decide +kernel

private theorem ordered_2_0276 : ledger0276.sortedSlot ranks0276 2=true :=
  by decide +kernel

private theorem ordered_3_0276 : ledger0276.sortedSlot ranks0276 3=true :=
  by decide +kernel

private theorem ordered_4_0276 : ledger0276.sortedSlot ranks0276 4=true :=
  by decide +kernel

private theorem ordered_5_0276 : ledger0276.sortedSlot ranks0276 5=true :=
  by decide +kernel

private theorem ordered_6_0276 : ledger0276.sortedSlot ranks0276 6=true :=
  by decide +kernel

private theorem ordered_7_0276 : ledger0276.sortedSlot ranks0276 7=true :=
  by decide +kernel

private theorem names_0_0276 : ledger0276.coveredSlot ranks0276 0=true :=
  by decide +kernel

private theorem names_1_0276 : ledger0276.coveredSlot ranks0276 1=true :=
  by decide +kernel

private theorem names_2_0276 : ledger0276.coveredSlot ranks0276 2=true :=
  by decide +kernel

private theorem names_3_0276 : ledger0276.coveredSlot ranks0276 3=true :=
  by decide +kernel

private theorem names_4_0276 : ledger0276.coveredSlot ranks0276 4=true :=
  by decide +kernel

private theorem names_5_0276 : ledger0276.coveredSlot ranks0276 5=true :=
  by decide +kernel

private theorem names_6_0276 : ledger0276.coveredSlot ranks0276 6=true :=
  by decide +kernel

private theorem names_7_0276 : ledger0276.coveredSlot ranks0276 7=true :=
  by decide +kernel

private theorem checkedSlots0276 : ledger0276.slotChecks ranks0276=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0276.sortedSlot ranks0276 u && ledger0276.coveredSlot ranks0276 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0276,names_0_0276⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0276,names_1_0276⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0276,names_2_0276⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0276,names_3_0276⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0276,names_4_0276⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0276,names_5_0276⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0276,names_6_0276⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0276,names_7_0276⟩)

private theorem pairs0_0276 : (List.finRange 8).all (ledger0276.rawTestPair ranks0276 0)=true :=
  by decide +kernel

private theorem pairs1_0276 : (List.finRange 8).all (ledger0276.rawTestPair ranks0276 1)=true :=
  by decide +kernel

private theorem pair2_6_0276 : ledger0276.rawTestPair ranks0276 2 6=true :=
  by decide +kernel

private theorem pairs2_0276 : (List.finRange 8).all (ledger0276.rawTestPair ranks0276 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0276.rawTestPair ranks0276 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_6_0276 (by decide +kernel)

private theorem pairs3_0276 : (List.finRange 8).all (ledger0276.rawTestPair ranks0276 3)=true :=
  by decide +kernel

private theorem pairs4_0276 : (List.finRange 8).all (ledger0276.rawTestPair ranks0276 4)=true :=
  by decide +kernel

private theorem pairs5_0276 : (List.finRange 8).all (ledger0276.rawTestPair ranks0276 5)=true :=
  by decide +kernel

private theorem pairs6_0276 : (List.finRange 8).all (ledger0276.rawTestPair ranks0276 6)=true :=
  by decide +kernel

private theorem pairs7_0276 : (List.finRange 8).all (ledger0276.rawTestPair ranks0276 7)=true :=
  by decide +kernel

private theorem tail_0_0276 : ledger0276.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0276 : ledger0276.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0276 : ledger0276.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0276 : ledger0276.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0276 : ledger0276.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0276 : ledger0276.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0276 : ledger0276.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0276 : ledger0276.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0276 : ledger0276.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0276 : ledger0276.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0276 : ledger0276.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0276 : ledger0276.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0276 : ledger0276.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0276 : ledger0276.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0276 : ledger0276.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0276 : ledger0276.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0276 : ledger0276.searchHeader ranks0276=true :=
  ledger0276.header_of_parts ranks0276 checkedSlots0276
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0276.rawTestPair ranks0276 u)) pairs0_0276 pairs1_0276 pairs2_0276 pairs3_0276 pairs4_0276 pairs5_0276 pairs6_0276 pairs7_0276)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0276.tailWindow) tail_0_0276 tail_1_0276 tail_2_0276 tail_3_0276 tail_4_0276 tail_5_0276 tail_6_0276 tail_7_0276 tail_8_0276 tail_9_0276 tail_10_0276 tail_11_0276 tail_12_0276 tail_13_0276 tail_14_0276 tail_15_0276)

private def state0276_0000 : PriceSearch.SearchPosition := ⟨5,9,[(5,0,1),(3,0,4),(0,1,4)],[1,2,4,6,7],689700864⟩

private theorem verified0276_0000 : state0276_0000.Tested ledger0276 ranks0276 :=
  by decide +kernel

private def state0276_0001 : PriceSearch.SearchPosition := ⟨6,9,[(5,0,1),(3,0,4)],[0,1,2,4,6,7],470679552⟩

private def saved0276_0001 : PriceSearch.Saved ledger0276 ranks0276 :=
  PriceSearch.Saved.insert state0276_0000 verified0276_0000 (
    PriceSearch.Saved.empty ledger0276 ranks0276)

private theorem verified0276_0001 : state0276_0001.Tested ledger0276 ranks0276 :=
  saved0276_0001.completes state0276_0001 (by decide +kernel)

private def state0276_0002 : PriceSearch.SearchPosition := ⟨7,9,[(5,0,1)],[0,1,2,3,4,6,7],250478592⟩

private def saved0276_0002 : PriceSearch.Saved ledger0276 ranks0276 :=
  PriceSearch.Saved.insert state0276_0001 verified0276_0001 (
    PriceSearch.Saved.empty ledger0276 ranks0276)

private theorem verified0276_0002 : state0276_0002.Tested ledger0276 ranks0276 :=
  saved0276_0002.completes state0276_0002 (by decide +kernel)

private def state0276_0003 : PriceSearch.SearchPosition := ledger0276.rootPosition

private def saved0276_0003 : PriceSearch.Saved ledger0276 ranks0276 :=
  PriceSearch.Saved.insert state0276_0002 verified0276_0002 (
    PriceSearch.Saved.empty ledger0276 ranks0276)

private theorem verified0276_0003 : state0276_0003.Tested ledger0276 ranks0276 :=
  saved0276_0003.completes state0276_0003 (by decide +kernel)

theorem covered0276 : ledger0276.Certificate :=
  ledger0276.certificate_search ranks0276 checkedHeader0276 verified0276_0003

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0263 : ledger0263.sortedSlot ranks0263 0=true :=
  by decide +kernel

private theorem ordered_1_0263 : ledger0263.sortedSlot ranks0263 1=true :=
  by decide +kernel

private theorem ordered_2_0263 : ledger0263.sortedSlot ranks0263 2=true :=
  by decide +kernel

private theorem ordered_3_0263 : ledger0263.sortedSlot ranks0263 3=true :=
  by decide +kernel

private theorem ordered_4_0263 : ledger0263.sortedSlot ranks0263 4=true :=
  by decide +kernel

private theorem ordered_5_0263 : ledger0263.sortedSlot ranks0263 5=true :=
  by decide +kernel

private theorem ordered_6_0263 : ledger0263.sortedSlot ranks0263 6=true :=
  by decide +kernel

private theorem ordered_7_0263 : ledger0263.sortedSlot ranks0263 7=true :=
  by decide +kernel

private theorem names_0_0263 : ledger0263.coveredSlot ranks0263 0=true :=
  by decide +kernel

private theorem names_1_0263 : ledger0263.coveredSlot ranks0263 1=true :=
  by decide +kernel

private theorem names_2_0263 : ledger0263.coveredSlot ranks0263 2=true :=
  by decide +kernel

private theorem names_3_0263 : ledger0263.coveredSlot ranks0263 3=true :=
  by decide +kernel

private theorem names_4_0263 : ledger0263.coveredSlot ranks0263 4=true :=
  by decide +kernel

private theorem names_5_0263 : ledger0263.coveredSlot ranks0263 5=true :=
  by decide +kernel

private theorem names_6_0263 : ledger0263.coveredSlot ranks0263 6=true :=
  by decide +kernel

private theorem names_7_0263 : ledger0263.coveredSlot ranks0263 7=true :=
  by decide +kernel

private theorem checkedSlots0263 : ledger0263.slotChecks ranks0263=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0263.sortedSlot ranks0263 u && ledger0263.coveredSlot ranks0263 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0263,names_0_0263⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0263,names_1_0263⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0263,names_2_0263⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0263,names_3_0263⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0263,names_4_0263⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0263,names_5_0263⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0263,names_6_0263⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0263,names_7_0263⟩)

private theorem pair0_1_0263 : ledger0263.rawTestPair ranks0263 0 1=true :=
  by decide +kernel

private theorem pair0_2_0263 : ledger0263.rawTestPair ranks0263 0 2=true :=
  by decide +kernel

private theorem pair0_3_0263 : ledger0263.rawTestPair ranks0263 0 3=true :=
  by decide +kernel

private theorem pair0_4_0263 : ledger0263.rawTestPair ranks0263 0 4=true :=
  by decide +kernel

private theorem pair0_5_0263 : ledger0263.rawTestPair ranks0263 0 5=true :=
  by decide +kernel

private theorem pair0_6_0263 : ledger0263.rawTestPair ranks0263 0 6=true :=
  by decide +kernel

private theorem pair0_7_0263 : ledger0263.rawTestPair ranks0263 0 7=true :=
  by decide +kernel

private theorem pairs0_0263 : (List.finRange 8).all (ledger0263.rawTestPair ranks0263 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0263.rawTestPair ranks0263 0)
    (by decide +kernel) pair0_1_0263 pair0_2_0263 pair0_3_0263 pair0_4_0263 pair0_5_0263 pair0_6_0263 pair0_7_0263

private theorem pairs1_0263 : (List.finRange 8).all (ledger0263.rawTestPair ranks0263 1)=true :=
  by decide +kernel

private theorem pairs2_0263 : (List.finRange 8).all (ledger0263.rawTestPair ranks0263 2)=true :=
  by decide +kernel

private theorem pairs3_0263 : (List.finRange 8).all (ledger0263.rawTestPair ranks0263 3)=true :=
  by decide +kernel

private theorem pairs4_0263 : (List.finRange 8).all (ledger0263.rawTestPair ranks0263 4)=true :=
  by decide +kernel

private theorem pairs5_0263 : (List.finRange 8).all (ledger0263.rawTestPair ranks0263 5)=true :=
  by decide +kernel

private theorem pairs6_0263 : (List.finRange 8).all (ledger0263.rawTestPair ranks0263 6)=true :=
  by decide +kernel

private theorem pairs7_0263 : (List.finRange 8).all (ledger0263.rawTestPair ranks0263 7)=true :=
  by decide +kernel

private theorem tail_0_0263 : ledger0263.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0263 : ledger0263.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0263 : ledger0263.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0263 : ledger0263.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0263 : ledger0263.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0263 : ledger0263.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0263 : ledger0263.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0263 : ledger0263.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0263 : ledger0263.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0263 : ledger0263.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0263 : ledger0263.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0263 : ledger0263.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0263 : ledger0263.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0263 : ledger0263.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0263 : ledger0263.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0263 : ledger0263.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0263 : ledger0263.searchHeader ranks0263=true :=
  ledger0263.header_of_parts ranks0263 checkedSlots0263
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0263.rawTestPair ranks0263 u)) pairs0_0263 pairs1_0263 pairs2_0263 pairs3_0263 pairs4_0263 pairs5_0263 pairs6_0263 pairs7_0263)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0263.tailWindow) tail_0_0263 tail_1_0263 tail_2_0263 tail_3_0263 tail_4_0263 tail_5_0263 tail_6_0263 tail_7_0263 tail_8_0263 tail_9_0263 tail_10_0263 tail_11_0263 tail_12_0263 tail_13_0263 tail_14_0263 tail_15_0263)

private def state0263_0000 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(4,1,3),(1,0,2)],[0,2,6,7],904003584⟩

private theorem verified0263_0000 : state0263_0000.Tested ledger0263 ranks0263 :=
  by decide +kernel

private def state0263_0001 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(4,1,3)],[0,1,2,6,7],705429504⟩

private def saved0263_0001 : PriceSearch.Saved ledger0263 ranks0263 :=
  PriceSearch.Saved.insert state0263_0000 verified0263_0000 (
    PriceSearch.Saved.empty ledger0263 ranks0263)

private theorem verified0263_0001 : state0263_0001.Tested ledger0263 ranks0263 :=
  saved0263_0001.completes state0263_0001 (by decide +kernel)

private def state0263_0002 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(4,1,9)],[0,1,2,6,7],652541952⟩

private theorem verified0263_0002 : state0263_0002.Tested ledger0263 ranks0263 :=
  by decide +kernel

private def state0263_0003 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(4,1,8)],[0,1,2,6,7],652345344⟩

private theorem verified0263_0003 : state0263_0003.Tested ledger0263 ranks0263 :=
  by decide +kernel

private def state0263_0004 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,0,4)],[0,1,2,4,6,7],480509952⟩

private def saved0263_0004 : PriceSearch.Saved ledger0263 ranks0263 :=
  PriceSearch.Saved.insert state0263_0001 verified0263_0001 (
    PriceSearch.Saved.insert state0263_0002 verified0263_0002 (
    PriceSearch.Saved.insert state0263_0003 verified0263_0003 (
    PriceSearch.Saved.empty ledger0263 ranks0263)))

private theorem verified0263_0004 : state0263_0004.Tested ledger0263 ranks0263 :=
  saved0263_0004.completes state0263_0004 (by decide +kernel)

private def state0263_0005 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,0,9)],[0,1,2,4,6,7],430374912⟩

private theorem verified0263_0005 : state0263_0005.Tested ledger0263 ranks0263 :=
  by decide +kernel

private def state0263_0006 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,0,5)],[0,1,2,4,6,7],437256192⟩

private theorem verified0263_0006 : state0263_0006.Tested ledger0263 ranks0263 :=
  by decide +kernel

private def state0263_0007 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,0,3)],[0,1,2,4,6,7],425459712⟩

private theorem verified0263_0007 : state0263_0007.Tested ledger0263 ranks0263 :=
  by decide +kernel

private def state0263_0008 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],250478592⟩

private def saved0263_0008 : PriceSearch.Saved ledger0263 ranks0263 :=
  PriceSearch.Saved.insert state0263_0004 verified0263_0004 (
    PriceSearch.Saved.insert state0263_0005 verified0263_0005 (
    PriceSearch.Saved.insert state0263_0006 verified0263_0006 (
    PriceSearch.Saved.insert state0263_0007 verified0263_0007 (
    PriceSearch.Saved.empty ledger0263 ranks0263))))

private theorem verified0263_0008 : state0263_0008.Tested ledger0263 ranks0263 :=
  saved0263_0008.completes state0263_0008 (by decide +kernel)

private def state0263_0009 : PriceSearch.SearchPosition := ledger0263.rootPosition

private def saved0263_0009 : PriceSearch.Saved ledger0263 ranks0263 :=
  PriceSearch.Saved.insert state0263_0008 verified0263_0008 (
    PriceSearch.Saved.empty ledger0263 ranks0263)

private theorem verified0263_0009 : state0263_0009.Tested ledger0263 ranks0263 :=
  saved0263_0009.completes state0263_0009 (by decide +kernel)

theorem covered0263 : ledger0263.Certificate :=
  ledger0263.certificate_search ranks0263 checkedHeader0263 verified0263_0009

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0273 : ledger0273.sortedSlot ranks0273 0=true :=
  by decide +kernel

private theorem ordered_1_0273 : ledger0273.sortedSlot ranks0273 1=true :=
  by decide +kernel

private theorem ordered_2_0273 : ledger0273.sortedSlot ranks0273 2=true :=
  by decide +kernel

private theorem ordered_3_0273 : ledger0273.sortedSlot ranks0273 3=true :=
  by decide +kernel

private theorem ordered_4_0273 : ledger0273.sortedSlot ranks0273 4=true :=
  by decide +kernel

private theorem ordered_5_0273 : ledger0273.sortedSlot ranks0273 5=true :=
  by decide +kernel

private theorem ordered_6_0273 : ledger0273.sortedSlot ranks0273 6=true :=
  by decide +kernel

private theorem ordered_7_0273 : ledger0273.sortedSlot ranks0273 7=true :=
  by decide +kernel

private theorem names_0_0273 : ledger0273.coveredSlot ranks0273 0=true :=
  by decide +kernel

private theorem names_1_0273 : ledger0273.coveredSlot ranks0273 1=true :=
  by decide +kernel

private theorem names_2_0273 : ledger0273.coveredSlot ranks0273 2=true :=
  by decide +kernel

private theorem names_3_0273 : ledger0273.coveredSlot ranks0273 3=true :=
  by decide +kernel

private theorem names_4_0273 : ledger0273.coveredSlot ranks0273 4=true :=
  by decide +kernel

private theorem names_5_0273 : ledger0273.coveredSlot ranks0273 5=true :=
  by decide +kernel

private theorem names_6_0273 : ledger0273.coveredSlot ranks0273 6=true :=
  by decide +kernel

private theorem names_7_0273 : ledger0273.coveredSlot ranks0273 7=true :=
  by decide +kernel

private theorem checkedSlots0273 : ledger0273.slotChecks ranks0273=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0273.sortedSlot ranks0273 u && ledger0273.coveredSlot ranks0273 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0273,names_0_0273⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0273,names_1_0273⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0273,names_2_0273⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0273,names_3_0273⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0273,names_4_0273⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0273,names_5_0273⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0273,names_6_0273⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0273,names_7_0273⟩)

private theorem pair0_2_0273 : ledger0273.rawTestPair ranks0273 0 2=true :=
  by decide +kernel

private theorem pair0_3_0273 : ledger0273.rawTestPair ranks0273 0 3=true :=
  by decide +kernel

private theorem pair0_4_0273 : ledger0273.rawTestPair ranks0273 0 4=true :=
  by decide +kernel

private theorem pairs0_0273 : (List.finRange 8).all (ledger0273.rawTestPair ranks0273 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0273.rawTestPair ranks0273 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0273 pair0_3_0273 pair0_4_0273 (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0273 : (List.finRange 8).all (ledger0273.rawTestPair ranks0273 1)=true :=
  by decide +kernel

private theorem pairs2_0273 : (List.finRange 8).all (ledger0273.rawTestPair ranks0273 2)=true :=
  by decide +kernel

private theorem pairs3_0273 : (List.finRange 8).all (ledger0273.rawTestPair ranks0273 3)=true :=
  by decide +kernel

private theorem pairs4_0273 : (List.finRange 8).all (ledger0273.rawTestPair ranks0273 4)=true :=
  by decide +kernel

private theorem pairs5_0273 : (List.finRange 8).all (ledger0273.rawTestPair ranks0273 5)=true :=
  by decide +kernel

private theorem pairs6_0273 : (List.finRange 8).all (ledger0273.rawTestPair ranks0273 6)=true :=
  by decide +kernel

private theorem pairs7_0273 : (List.finRange 8).all (ledger0273.rawTestPair ranks0273 7)=true :=
  by decide +kernel

private theorem tail_0_0273 : ledger0273.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0273 : ledger0273.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0273 : ledger0273.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0273 : ledger0273.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0273 : ledger0273.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0273 : ledger0273.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0273 : ledger0273.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0273 : ledger0273.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0273 : ledger0273.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0273 : ledger0273.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0273 : ledger0273.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0273 : ledger0273.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0273 : ledger0273.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0273 : ledger0273.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0273 : ledger0273.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0273 : ledger0273.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0273 : ledger0273.searchHeader ranks0273=true :=
  ledger0273.header_of_parts ranks0273 checkedSlots0273
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0273.rawTestPair ranks0273 u)) pairs0_0273 pairs1_0273 pairs2_0273 pairs3_0273 pairs4_0273 pairs5_0273 pairs6_0273 pairs7_0273)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0273.tailWindow) tail_0_0273 tail_1_0273 tail_2_0273 tail_3_0273 tail_4_0273 tail_5_0273 tail_6_0273 tail_7_0273 tail_8_0273 tail_9_0273 tail_10_0273 tail_11_0273 tail_12_0273 tail_13_0273 tail_14_0273 tail_15_0273)

private def state0273_0000 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,3),(5,0,4),(6,1,4)],[0,1,2,3,7],679870464⟩

private theorem verified0273_0000 : state0273_0000.Tested ledger0273 ranks0273 :=
  by decide +kernel

private def state0273_0001 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(5,0,4)],[0,1,2,3,6,7],456916992⟩

private def saved0273_0001 : PriceSearch.Saved ledger0273 ranks0273 :=
  PriceSearch.Saved.insert state0273_0000 verified0273_0000 (
    PriceSearch.Saved.empty ledger0273 ranks0273)

private theorem verified0273_0001 : state0273_0001.Tested ledger0273 ranks0273 :=
  saved0273_0001.completes state0273_0001 (by decide +kernel)

private def state0273_0002 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,3),(5,0,9)],[0,1,2,3,6,7],414646272⟩

private theorem verified0273_0002 : state0273_0002.Tested ledger0273 ranks0273 :=
  by decide +kernel

private def state0273_0003 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,3)],[0,1,2,3,5,6,7],236716032⟩

private def saved0273_0003 : PriceSearch.Saved ledger0273 ranks0273 :=
  PriceSearch.Saved.insert state0273_0001 verified0273_0001 (
    PriceSearch.Saved.insert state0273_0002 verified0273_0002 (
    PriceSearch.Saved.empty ledger0273 ranks0273))

private theorem verified0273_0003 : state0273_0003.Tested ledger0273 ranks0273 :=
  saved0273_0003.completes state0273_0003 (by decide +kernel)

private def state0273_0004 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,4)],[0,1,2,3,5,6,7],219021312⟩

private theorem verified0273_0004 : state0273_0004.Tested ledger0273 ranks0273 :=
  by decide +kernel

private def state0273_0005 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,7)],[0,1,2,3,5,6,7],201326592⟩

private theorem verified0273_0005 : state0273_0005.Tested ledger0273 ranks0273 :=
  by decide +kernel

private def state0273_0006 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,5)],[0,1,2,3,5,6,7],203292672⟩

private theorem verified0273_0006 : state0273_0006.Tested ledger0273 ranks0273 :=
  by decide +kernel

private def state0273_0007 : PriceSearch.SearchPosition := ledger0273.rootPosition

private def saved0273_0007 : PriceSearch.Saved ledger0273 ranks0273 :=
  PriceSearch.Saved.insert state0273_0003 verified0273_0003 (
    PriceSearch.Saved.insert state0273_0004 verified0273_0004 (
    PriceSearch.Saved.insert state0273_0005 verified0273_0005 (
    PriceSearch.Saved.insert state0273_0006 verified0273_0006 (
    PriceSearch.Saved.empty ledger0273 ranks0273))))

private theorem verified0273_0007 : state0273_0007.Tested ledger0273 ranks0273 :=
  saved0273_0007.completes state0273_0007 (by decide +kernel)

theorem covered0273 : ledger0273.Certificate :=
  ledger0273.certificate_search ranks0273 checkedHeader0273 verified0273_0007

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0266 : ledger0266.sortedSlot ranks0266 0=true :=
  by decide +kernel

private theorem ordered_1_0266 : ledger0266.sortedSlot ranks0266 1=true :=
  by decide +kernel

private theorem ordered_2_0266 : ledger0266.sortedSlot ranks0266 2=true :=
  by decide +kernel

private theorem ordered_3_0266 : ledger0266.sortedSlot ranks0266 3=true :=
  by decide +kernel

private theorem ordered_4_0266 : ledger0266.sortedSlot ranks0266 4=true :=
  by decide +kernel

private theorem ordered_5_0266 : ledger0266.sortedSlot ranks0266 5=true :=
  by decide +kernel

private theorem ordered_6_0266 : ledger0266.sortedSlot ranks0266 6=true :=
  by decide +kernel

private theorem ordered_7_0266 : ledger0266.sortedSlot ranks0266 7=true :=
  by decide +kernel

private theorem names_0_0266 : ledger0266.coveredSlot ranks0266 0=true :=
  by decide +kernel

private theorem names_1_0266 : ledger0266.coveredSlot ranks0266 1=true :=
  by decide +kernel

private theorem names_2_0266 : ledger0266.coveredSlot ranks0266 2=true :=
  by decide +kernel

private theorem names_3_0266 : ledger0266.coveredSlot ranks0266 3=true :=
  by decide +kernel

private theorem names_4_0266 : ledger0266.coveredSlot ranks0266 4=true :=
  by decide +kernel

private theorem names_5_0266 : ledger0266.coveredSlot ranks0266 5=true :=
  by decide +kernel

private theorem names_6_0266 : ledger0266.coveredSlot ranks0266 6=true :=
  by decide +kernel

private theorem names_7_0266 : ledger0266.coveredSlot ranks0266 7=true :=
  by decide +kernel

private theorem checkedSlots0266 : ledger0266.slotChecks ranks0266=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0266.sortedSlot ranks0266 u && ledger0266.coveredSlot ranks0266 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0266,names_0_0266⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0266,names_1_0266⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0266,names_2_0266⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0266,names_3_0266⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0266,names_4_0266⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0266,names_5_0266⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0266,names_6_0266⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0266,names_7_0266⟩)

private theorem pairs0_0266 : (List.finRange 8).all (ledger0266.rawTestPair ranks0266 0)=true :=
  by decide +kernel

private theorem pairs1_0266 : (List.finRange 8).all (ledger0266.rawTestPair ranks0266 1)=true :=
  by decide +kernel

private theorem pair2_3_0266 : ledger0266.rawTestPair ranks0266 2 3=true :=
  by decide +kernel

private theorem pair2_6_0266 : ledger0266.rawTestPair ranks0266 2 6=true :=
  by decide +kernel

private theorem pairs2_0266 : (List.finRange 8).all (ledger0266.rawTestPair ranks0266 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0266.rawTestPair ranks0266 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0266 (by decide +kernel) (by decide +kernel) pair2_6_0266 (by decide +kernel)

private theorem pairs3_0266 : (List.finRange 8).all (ledger0266.rawTestPair ranks0266 3)=true :=
  by decide +kernel

private theorem pairs4_0266 : (List.finRange 8).all (ledger0266.rawTestPair ranks0266 4)=true :=
  by decide +kernel

private theorem pairs5_0266 : (List.finRange 8).all (ledger0266.rawTestPair ranks0266 5)=true :=
  by decide +kernel

private theorem pairs6_0266 : (List.finRange 8).all (ledger0266.rawTestPair ranks0266 6)=true :=
  by decide +kernel

private theorem pairs7_0266 : (List.finRange 8).all (ledger0266.rawTestPair ranks0266 7)=true :=
  by decide +kernel

private theorem tail_0_0266 : ledger0266.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0266 : ledger0266.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0266 : ledger0266.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0266 : ledger0266.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0266 : ledger0266.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0266 : ledger0266.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0266 : ledger0266.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0266 : ledger0266.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0266 : ledger0266.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0266 : ledger0266.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0266 : ledger0266.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0266 : ledger0266.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0266 : ledger0266.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0266 : ledger0266.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0266 : ledger0266.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0266 : ledger0266.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0266 : ledger0266.searchHeader ranks0266=true :=
  ledger0266.header_of_parts ranks0266 checkedSlots0266
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0266.rawTestPair ranks0266 u)) pairs0_0266 pairs1_0266 pairs2_0266 pairs3_0266 pairs4_0266 pairs5_0266 pairs6_0266 pairs7_0266)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0266.tailWindow) tail_0_0266 tail_1_0266 tail_2_0266 tail_3_0266 tail_4_0266 tail_5_0266 tail_6_0266 tail_7_0266 tail_8_0266 tail_9_0266 tail_10_0266 tail_11_0266 tail_12_0266 tail_13_0266 tail_14_0266 tail_15_0266)

private def state0266_0000 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(0,1,2),(4,1,4),(7,0,4),(5,0,3)],[2,3,6],1132855296⟩

private theorem verified0266_0000 : state0266_0000.Tested ledger0266 ranks0266 :=
  by decide +kernel

private def state0266_0001 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(0,1,2),(4,1,4),(7,0,4)],[2,3,5,6],933494784⟩

private def saved0266_0001 : PriceSearch.Saved ledger0266 ranks0266 :=
  PriceSearch.Saved.insert state0266_0000 verified0266_0000 (
    PriceSearch.Saved.empty ledger0266 ranks0266)

private theorem verified0266_0001 : state0266_0001.Tested ledger0266 ranks0266 :=
  saved0266_0001.completes state0266_0001 (by decide +kernel)

private def state0266_0002 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(0,1,2),(4,1,4)],[2,3,5,6,7],699531264⟩

private def saved0266_0002 : PriceSearch.Saved ledger0266 ranks0266 :=
  PriceSearch.Saved.insert state0266_0001 verified0266_0001 (
    PriceSearch.Saved.empty ledger0266 ranks0266)

private theorem verified0266_0002 : state0266_0002.Tested ledger0266 ranks0266 :=
  saved0266_0002.completes state0266_0002 (by decide +kernel)

private def state0266_0003 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(0,1,2)],[2,3,4,5,6,7],466747392⟩

private def saved0266_0003 : PriceSearch.Saved ledger0266 ranks0266 :=
  PriceSearch.Saved.insert state0266_0002 verified0266_0002 (
    PriceSearch.Saved.empty ledger0266 ranks0266)

private theorem verified0266_0003 : state0266_0003.Tested ledger0266 ranks0266 :=
  saved0266_0003.completes state0266_0003 (by decide +kernel)

private def state0266_0004 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(0,1,9)],[2,3,4,5,6,7],424476672⟩

private theorem verified0266_0004 : state0266_0004.Tested ledger0266 ranks0266 :=
  by decide +kernel

private def state0266_0005 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(0,1,5)],[2,3,4,5,6,7],419561472⟩

private theorem verified0266_0005 : state0266_0005.Tested ledger0266 ranks0266 :=
  by decide +kernel

private def state0266_0006 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(0,1,6)],[2,3,4,5,6,7],421527552⟩

private theorem verified0266_0006 : state0266_0006.Tested ledger0266 ranks0266 :=
  by decide +kernel

private def state0266_0007 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,1)],[0,2,3,4,5,6,7],250478592⟩

private def saved0266_0007 : PriceSearch.Saved ledger0266 ranks0266 :=
  PriceSearch.Saved.insert state0266_0003 verified0266_0003 (
    PriceSearch.Saved.insert state0266_0004 verified0266_0004 (
    PriceSearch.Saved.insert state0266_0005 verified0266_0005 (
    PriceSearch.Saved.insert state0266_0006 verified0266_0006 (
    PriceSearch.Saved.empty ledger0266 ranks0266))))

private theorem verified0266_0007 : state0266_0007.Tested ledger0266 ranks0266 :=
  saved0266_0007.completes state0266_0007 (by decide +kernel)

private def state0266_0008 : PriceSearch.SearchPosition := ledger0266.rootPosition

private def saved0266_0008 : PriceSearch.Saved ledger0266 ranks0266 :=
  PriceSearch.Saved.insert state0266_0007 verified0266_0007 (
    PriceSearch.Saved.empty ledger0266 ranks0266)

private theorem verified0266_0008 : state0266_0008.Tested ledger0266 ranks0266 :=
  saved0266_0008.completes state0266_0008 (by decide +kernel)

theorem covered0266 : ledger0266.Certificate :=
  ledger0266.certificate_search ranks0266 checkedHeader0266 verified0266_0008

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0272 : ledger0272.sortedSlot ranks0272 0=true :=
  by decide +kernel

private theorem ordered_1_0272 : ledger0272.sortedSlot ranks0272 1=true :=
  by decide +kernel

private theorem ordered_2_0272 : ledger0272.sortedSlot ranks0272 2=true :=
  by decide +kernel

private theorem ordered_3_0272 : ledger0272.sortedSlot ranks0272 3=true :=
  by decide +kernel

private theorem ordered_4_0272 : ledger0272.sortedSlot ranks0272 4=true :=
  by decide +kernel

private theorem ordered_5_0272 : ledger0272.sortedSlot ranks0272 5=true :=
  by decide +kernel

private theorem ordered_6_0272 : ledger0272.sortedSlot ranks0272 6=true :=
  by decide +kernel

private theorem ordered_7_0272 : ledger0272.sortedSlot ranks0272 7=true :=
  by decide +kernel

private theorem names_0_0272 : ledger0272.coveredSlot ranks0272 0=true :=
  by decide +kernel

private theorem names_1_0272 : ledger0272.coveredSlot ranks0272 1=true :=
  by decide +kernel

private theorem names_2_0272 : ledger0272.coveredSlot ranks0272 2=true :=
  by decide +kernel

private theorem names_3_0272 : ledger0272.coveredSlot ranks0272 3=true :=
  by decide +kernel

private theorem names_4_0272 : ledger0272.coveredSlot ranks0272 4=true :=
  by decide +kernel

private theorem names_5_0272 : ledger0272.coveredSlot ranks0272 5=true :=
  by decide +kernel

private theorem names_6_0272 : ledger0272.coveredSlot ranks0272 6=true :=
  by decide +kernel

private theorem names_7_0272 : ledger0272.coveredSlot ranks0272 7=true :=
  by decide +kernel

private theorem checkedSlots0272 : ledger0272.slotChecks ranks0272=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0272.sortedSlot ranks0272 u && ledger0272.coveredSlot ranks0272 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0272,names_0_0272⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0272,names_1_0272⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0272,names_2_0272⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0272,names_3_0272⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0272,names_4_0272⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0272,names_5_0272⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0272,names_6_0272⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0272,names_7_0272⟩)

private theorem pair0_2_0272 : ledger0272.rawTestPair ranks0272 0 2=true :=
  by decide +kernel

private theorem pair0_3_0272 : ledger0272.rawTestPair ranks0272 0 3=true :=
  by decide +kernel

private theorem pair0_4_0272 : ledger0272.rawTestPair ranks0272 0 4=true :=
  by decide +kernel

private theorem pair0_5_0272 : ledger0272.rawTestPair ranks0272 0 5=true :=
  by decide +kernel

private theorem pair0_6_0272 : ledger0272.rawTestPair ranks0272 0 6=true :=
  by decide +kernel

private theorem pair0_7_0272 : ledger0272.rawTestPair ranks0272 0 7=true :=
  by decide +kernel

private theorem pairs0_0272 : (List.finRange 8).all (ledger0272.rawTestPair ranks0272 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0272.rawTestPair ranks0272 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0272 pair0_3_0272 pair0_4_0272 pair0_5_0272 pair0_6_0272 pair0_7_0272

private theorem pairs1_0272 : (List.finRange 8).all (ledger0272.rawTestPair ranks0272 1)=true :=
  by decide +kernel

private theorem pairs2_0272 : (List.finRange 8).all (ledger0272.rawTestPair ranks0272 2)=true :=
  by decide +kernel

private theorem pairs3_0272 : (List.finRange 8).all (ledger0272.rawTestPair ranks0272 3)=true :=
  by decide +kernel

private theorem pairs4_0272 : (List.finRange 8).all (ledger0272.rawTestPair ranks0272 4)=true :=
  by decide +kernel

private theorem pairs5_0272 : (List.finRange 8).all (ledger0272.rawTestPair ranks0272 5)=true :=
  by decide +kernel

private theorem pairs6_0272 : (List.finRange 8).all (ledger0272.rawTestPair ranks0272 6)=true :=
  by decide +kernel

private theorem pairs7_0272 : (List.finRange 8).all (ledger0272.rawTestPair ranks0272 7)=true :=
  by decide +kernel

private theorem tail_0_0272 : ledger0272.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0272 : ledger0272.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0272 : ledger0272.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0272 : ledger0272.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0272 : ledger0272.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0272 : ledger0272.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0272 : ledger0272.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0272 : ledger0272.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0272 : ledger0272.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0272 : ledger0272.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0272 : ledger0272.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0272 : ledger0272.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0272 : ledger0272.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0272 : ledger0272.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0272 : ledger0272.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0272 : ledger0272.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0272 : ledger0272.searchHeader ranks0272=true :=
  ledger0272.header_of_parts ranks0272 checkedSlots0272
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0272.rawTestPair ranks0272 u)) pairs0_0272 pairs1_0272 pairs2_0272 pairs3_0272 pairs4_0272 pairs5_0272 pairs6_0272 pairs7_0272)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0272.tailWindow) tail_0_0272 tail_1_0272 tail_2_0272 tail_3_0272 tail_4_0272 tail_5_0272 tail_6_0272 tail_7_0272 tail_8_0272 tail_9_0272 tail_10_0272 tail_11_0272 tail_12_0272 tail_13_0272 tail_14_0272 tail_15_0272)

private def state0272_0000 : PriceSearch.SearchPosition := ⟨1,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2),(2,1,2)],[0],1577582592⟩

private theorem verified0272_0000 : state0272_0000.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0001 : PriceSearch.SearchPosition := ⟨2,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2)],[0,2],1400635392⟩

private def saved0272_0001 : PriceSearch.Saved ledger0272 ranks0272 :=
  PriceSearch.Saved.insert state0272_0000 verified0272_0000 (
    PriceSearch.Saved.empty ledger0272 ranks0272)

private theorem verified0272_0001 : state0272_0001.Tested ledger0272 ranks0272 :=
  saved0272_0001.completes state0272_0001 (by decide +kernel)

private def state0272_0002 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,8)],[0,2],1369178112⟩

private theorem verified0272_0002 : state0272_0002.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0003 : PriceSearch.SearchPosition := ⟨2,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,6)],[0,2],1365245952⟩

private theorem verified0272_0003 : state0272_0003.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0004 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3)],[0,1,2],1215823872⟩

private def saved0272_0004 : PriceSearch.Saved ledger0272 ranks0272 :=
  PriceSearch.Saved.insert state0272_0001 verified0272_0001 (
    PriceSearch.Saved.insert state0272_0002 verified0272_0002 (
    PriceSearch.Saved.insert state0272_0003 verified0272_0003 (
    PriceSearch.Saved.empty ledger0272 ranks0272)))

private theorem verified0272_0004 : state0272_0004.Tested ledger0272 ranks0272 :=
  saved0272_0004.completes state0272_0004 (by decide +kernel)

private def state0272_0005 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,8)],[0,1,2],1139146752⟩

private theorem verified0272_0005 : state0272_0005.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0006 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,7)],[0,1,2],1137180672⟩

private theorem verified0272_0006 : state0272_0006.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0007 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,6)],[0,1,2],1129316352⟩

private theorem verified0272_0007 : state0272_0007.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0008 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,5)],[0,1,2],1133248512⟩

private theorem verified0272_0008 : state0272_0008.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0009 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,4)],[0,1,2],1137180672⟩

private theorem verified0272_0009 : state0272_0009.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0010 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,4)],[0,1,2,7],975962112⟩

private def saved0272_0010 : PriceSearch.Saved ledger0272 ranks0272 :=
  PriceSearch.Saved.insert state0272_0004 verified0272_0004 (
    PriceSearch.Saved.insert state0272_0005 verified0272_0005 (
    PriceSearch.Saved.insert state0272_0006 verified0272_0006 (
    PriceSearch.Saved.insert state0272_0007 verified0272_0007 (
    PriceSearch.Saved.insert state0272_0008 verified0272_0008 (
    PriceSearch.Saved.insert state0272_0009 verified0272_0009 (
    PriceSearch.Saved.empty ledger0272 ranks0272))))))

private theorem verified0272_0010 : state0272_0010.Tested ledger0272 ranks0272 :=
  saved0272_0010.completes state0272_0010 (by decide +kernel)

private def state0272_0011 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(4,1,3),(5,0,4),(6,1,8)],[0,1,2,7],902234112⟩

private theorem verified0272_0011 : state0272_0011.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0012 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,6)],[0,1,2,7],899284992⟩

private theorem verified0272_0012 : state0272_0012.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0013 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,5)],[0,1,2,7],897318912⟩

private theorem verified0272_0013 : state0272_0013.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0014 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,7)],[0,1,2,7],891420672⟩

private theorem verified0272_0014 : state0272_0014.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0015 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,3)],[0,1,2,7],897318912⟩

private theorem verified0272_0015 : state0272_0015.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0016 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,2)],[0,1,2,7],895352832⟩

private theorem verified0272_0016 : state0272_0016.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0017 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,0)],[0,1,2,7],867827712⟩

private theorem verified0272_0017 : state0272_0017.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0018 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(4,1,3),(5,0,8),(1,0,2)],[0,2,6,7],899284992⟩

private theorem verified0272_0018 : state0272_0018.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0019 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,4)],[0,1,2,6,7],736100352⟩

private def saved0272_0019 : PriceSearch.Saved ledger0272 ranks0272 :=
  PriceSearch.Saved.insert state0272_0010 verified0272_0010 (
    PriceSearch.Saved.insert state0272_0011 verified0272_0011 (
    PriceSearch.Saved.insert state0272_0012 verified0272_0012 (
    PriceSearch.Saved.insert state0272_0013 verified0272_0013 (
    PriceSearch.Saved.insert state0272_0014 verified0272_0014 (
    PriceSearch.Saved.insert state0272_0015 verified0272_0015 (
    PriceSearch.Saved.insert state0272_0016 verified0272_0016 (
    PriceSearch.Saved.insert state0272_0017 verified0272_0017 (
    PriceSearch.Saved.empty ledger0272 ranks0272))))))))

private theorem verified0272_0019 : state0272_0019.Tested ledger0272 ranks0272 :=
  saved0272_0019.completes state0272_0019 (by decide +kernel)

private def state0272_0020 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,6)],[0,1,2,6,7],673185792⟩

private theorem verified0272_0020 : state0272_0020.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0021 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,7)],[0,1,2,6,7],669253632⟩

private theorem verified0272_0021 : state0272_0021.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0022 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,5)],[0,1,2,6,7],673185792⟩

private theorem verified0272_0022 : state0272_0022.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0023 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,3)],[0,1,2,6,7],677117952⟩

private theorem verified0272_0023 : state0272_0023.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0024 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,2)],[0,1,2,6,7],665321472⟩

private theorem verified0272_0024 : state0272_0024.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0025 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(4,1,3),(5,0,8)],[0,1,2,6,7],681050112⟩

private def saved0272_0025 : PriceSearch.Saved ledger0272 ranks0272 :=
  PriceSearch.Saved.insert state0272_0018 verified0272_0018 (
    PriceSearch.Saved.empty ledger0272 ranks0272)

private theorem verified0272_0025 : state0272_0025.Tested ledger0272 ranks0272 :=
  saved0272_0025.completes state0272_0025 (by decide +kernel)

private def state0272_0026 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,1)],[0,1,2,6,7],665321472⟩

private theorem verified0272_0026 : state0272_0026.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0027 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,2,4)],[0,1,2,6,7],618135552⟩

private theorem verified0272_0027 : state0272_0027.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0028 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(4,1,3),(5,8,4)],[0,1,2,6,7],627965952⟩

private theorem verified0272_0028 : state0272_0028.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0029 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,4),(5,0,4)],[0,1,2,6,7],677117952⟩

private theorem verified0272_0029 : state0272_0029.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0030 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,7),(1,0,2)],[0,2,5,6,7],677117952⟩

private theorem verified0272_0030 : state0272_0030.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0031 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(4,1,8),(6,1,4),(1,0,2)],[0,2,5,7],907149312⟩

private theorem verified0272_0031 : state0272_0031.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0032 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(4,1,8),(6,1,4)],[0,1,2,5,7],683016192⟩

private def saved0272_0032 : PriceSearch.Saved ledger0272 ranks0272 :=
  PriceSearch.Saved.insert state0272_0031 verified0272_0031 (
    PriceSearch.Saved.empty ledger0272 ranks0272)

private theorem verified0272_0032 : state0272_0032.Tested ledger0272 ranks0272 :=
  saved0272_0032.completes state0272_0032 (by decide +kernel)

private def state0272_0033 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,8),(6,1,9)],[0,1,2,5,7],629932032⟩

private theorem verified0272_0033 : state0272_0033.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0034 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,5),(5,0,4)],[0,1,2,6,7],677117952⟩

private theorem verified0272_0034 : state0272_0034.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0035 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,6),(5,0,4)],[0,1,2,6,7],669253632⟩

private theorem verified0272_0035 : state0272_0035.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0036 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,3)],[0,1,2,5,6,7],504102912⟩

private def saved0272_0036 : PriceSearch.Saved ledger0272 ranks0272 :=
  PriceSearch.Saved.insert state0272_0019 verified0272_0019 (
    PriceSearch.Saved.insert state0272_0020 verified0272_0020 (
    PriceSearch.Saved.insert state0272_0021 verified0272_0021 (
    PriceSearch.Saved.insert state0272_0022 verified0272_0022 (
    PriceSearch.Saved.insert state0272_0023 verified0272_0023 (
    PriceSearch.Saved.insert state0272_0024 verified0272_0024 (
    PriceSearch.Saved.insert state0272_0025 verified0272_0025 (
    PriceSearch.Saved.insert state0272_0026 verified0272_0026 (
    PriceSearch.Saved.insert state0272_0027 verified0272_0027 (
    PriceSearch.Saved.insert state0272_0028 verified0272_0028 (
    PriceSearch.Saved.empty ledger0272 ranks0272))))))))))

private theorem verified0272_0036 : state0272_0036.Tested ledger0272 ranks0272 :=
  saved0272_0036.completes state0272_0036 (by decide +kernel)

private def state0272_0037 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,1,8)],[0,1,2,5,6,7],454950912⟩

private def saved0272_0037 : PriceSearch.Saved ledger0272 ranks0272 :=
  PriceSearch.Saved.insert state0272_0032 verified0272_0032 (
    PriceSearch.Saved.insert state0272_0033 verified0272_0033 (
    PriceSearch.Saved.empty ledger0272 ranks0272))

private theorem verified0272_0037 : state0272_0037.Tested ledger0272 ranks0272 :=
  saved0272_0037.completes state0272_0037 (by decide +kernel)

private def state0272_0038 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,0)],[0,1,2,5,6,7],433324032⟩

private theorem verified0272_0038 : state0272_0038.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0039 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,2)],[0,1,2,5,6,7],456916992⟩

private theorem verified0272_0039 : state0272_0039.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0040 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,7)],[0,1,2,5,6,7],452984832⟩

private def saved0272_0040 : PriceSearch.Saved ledger0272 ranks0272 :=
  PriceSearch.Saved.insert state0272_0030 verified0272_0030 (
    PriceSearch.Saved.empty ledger0272 ranks0272)

private theorem verified0272_0040 : state0272_0040.Tested ledger0272 ranks0272 :=
  saved0272_0040.completes state0272_0040 (by decide +kernel)

private def state0272_0041 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,4)],[0,1,2,5,6,7],456916992⟩

private def saved0272_0041 : PriceSearch.Saved ledger0272 ranks0272 :=
  PriceSearch.Saved.insert state0272_0029 verified0272_0029 (
    PriceSearch.Saved.empty ledger0272 ranks0272)

private theorem verified0272_0041 : state0272_0041.Tested ledger0272 ranks0272 :=
  saved0272_0041.completes state0272_0041 (by decide +kernel)

private def state0272_0042 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,5)],[0,1,2,5,6,7],445120512⟩

private def saved0272_0042 : PriceSearch.Saved ledger0272 ranks0272 :=
  PriceSearch.Saved.insert state0272_0034 verified0272_0034 (
    PriceSearch.Saved.empty ledger0272 ranks0272)

private theorem verified0272_0042 : state0272_0042.Tested ledger0272 ranks0272 :=
  saved0272_0042.completes state0272_0042 (by decide +kernel)

private def state0272_0043 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,6)],[0,1,2,5,6,7],441188352⟩

private def saved0272_0043 : PriceSearch.Saved ledger0272 ranks0272 :=
  PriceSearch.Saved.insert state0272_0035 verified0272_0035 (
    PriceSearch.Saved.empty ledger0272 ranks0272)

private theorem verified0272_0043 : state0272_0043.Tested ledger0272 ranks0272 :=
  saved0272_0043.completes state0272_0043 (by decide +kernel)

private def state0272_0044 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,8,3)],[0,1,2,5,6,7],397934592⟩

private theorem verified0272_0044 : state0272_0044.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0045 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,4,3)],[0,1,2,5,6,7],386138112⟩

private theorem verified0272_0045 : state0272_0045.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0046 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,2,3)],[0,1,2,5,6,7],390070272⟩

private theorem verified0272_0046 : state0272_0046.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0047 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,6,3)],[0,1,2,5,6,7],397934592⟩

private theorem verified0272_0047 : state0272_0047.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0048 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,5,3)],[0,1,2,5,6,7],386138112⟩

private theorem verified0272_0048 : state0272_0048.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0049 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,1)],[0,1,2,4,5,6,7],272105472⟩

private def saved0272_0049 : PriceSearch.Saved ledger0272 ranks0272 :=
  PriceSearch.Saved.insert state0272_0036 verified0272_0036 (
    PriceSearch.Saved.insert state0272_0037 verified0272_0037 (
    PriceSearch.Saved.insert state0272_0038 verified0272_0038 (
    PriceSearch.Saved.insert state0272_0039 verified0272_0039 (
    PriceSearch.Saved.insert state0272_0040 verified0272_0040 (
    PriceSearch.Saved.insert state0272_0041 verified0272_0041 (
    PriceSearch.Saved.insert state0272_0042 verified0272_0042 (
    PriceSearch.Saved.insert state0272_0043 verified0272_0043 (
    PriceSearch.Saved.insert state0272_0044 verified0272_0044 (
    PriceSearch.Saved.insert state0272_0045 verified0272_0045 (
    PriceSearch.Saved.insert state0272_0046 verified0272_0046 (
    PriceSearch.Saved.insert state0272_0047 verified0272_0047 (
    PriceSearch.Saved.insert state0272_0048 verified0272_0048 (
    PriceSearch.Saved.empty ledger0272 ranks0272)))))))))))))

private theorem verified0272_0049 : state0272_0049.Tested ledger0272 ranks0272 :=
  saved0272_0049.completes state0272_0049 (by decide +kernel)

private def state0272_0050 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,8)],[0,1,2,4,5,6,7],193462272⟩

private theorem verified0272_0050 : state0272_0050.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0051 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,2)],[0,1,2,4,5,6,7],205258752⟩

private theorem verified0272_0051 : state0272_0051.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0052 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,4)],[0,1,2,4,5,6,7],197394432⟩

private theorem verified0272_0052 : state0272_0052.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0053 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,6)],[0,1,2,4,5,6,7],185597952⟩

private theorem verified0272_0053 : state0272_0053.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0054 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,5)],[0,1,2,4,5,6,7],189530112⟩

private theorem verified0272_0054 : state0272_0054.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0055 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,7)],[0,1,2,4,5,6,7],185597952⟩

private theorem verified0272_0055 : state0272_0055.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0056 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,3)],[0,1,2,4,5,6,7],197394432⟩

private theorem verified0272_0056 : state0272_0056.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0057 : PriceSearch.SearchPosition := ⟨7,8,[(3,3,1)],[0,1,2,4,5,6,7],162004992⟩

private theorem verified0272_0057 : state0272_0057.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0058 : PriceSearch.SearchPosition := ⟨7,9,[(3,8,1)],[0,1,2,4,5,6,7],162004992⟩

private theorem verified0272_0058 : state0272_0058.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0059 : PriceSearch.SearchPosition := ⟨7,8,[(3,5,1)],[0,1,2,4,5,6,7],146276352⟩

private theorem verified0272_0059 : state0272_0059.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0060 : PriceSearch.SearchPosition := ⟨7,8,[(3,2,1)],[0,1,2,4,5,6,7],162004992⟩

private theorem verified0272_0060 : state0272_0060.Tested ledger0272 ranks0272 :=
  by decide +kernel

private def state0272_0061 : PriceSearch.SearchPosition := ledger0272.rootPosition

private def saved0272_0061 : PriceSearch.Saved ledger0272 ranks0272 :=
  PriceSearch.Saved.insert state0272_0049 verified0272_0049 (
    PriceSearch.Saved.insert state0272_0050 verified0272_0050 (
    PriceSearch.Saved.insert state0272_0051 verified0272_0051 (
    PriceSearch.Saved.insert state0272_0052 verified0272_0052 (
    PriceSearch.Saved.insert state0272_0053 verified0272_0053 (
    PriceSearch.Saved.insert state0272_0054 verified0272_0054 (
    PriceSearch.Saved.insert state0272_0055 verified0272_0055 (
    PriceSearch.Saved.insert state0272_0056 verified0272_0056 (
    PriceSearch.Saved.insert state0272_0057 verified0272_0057 (
    PriceSearch.Saved.insert state0272_0058 verified0272_0058 (
    PriceSearch.Saved.insert state0272_0059 verified0272_0059 (
    PriceSearch.Saved.insert state0272_0060 verified0272_0060 (
    PriceSearch.Saved.empty ledger0272 ranks0272))))))))))))

private theorem verified0272_0061 : state0272_0061.Tested ledger0272 ranks0272 :=
  saved0272_0061.completes state0272_0061 (by decide +kernel)

theorem covered0272 : ledger0272.Certificate :=
  ledger0272.certificate_search ranks0272 checkedHeader0272 verified0272_0061

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0283 : ledger0283.sortedSlot ranks0283 0=true :=
  by decide +kernel

private theorem ordered_1_0283 : ledger0283.sortedSlot ranks0283 1=true :=
  by decide +kernel

private theorem ordered_2_0283 : ledger0283.sortedSlot ranks0283 2=true :=
  by decide +kernel

private theorem ordered_3_0283 : ledger0283.sortedSlot ranks0283 3=true :=
  by decide +kernel

private theorem ordered_4_0283 : ledger0283.sortedSlot ranks0283 4=true :=
  by decide +kernel

private theorem ordered_5_0283 : ledger0283.sortedSlot ranks0283 5=true :=
  by decide +kernel

private theorem ordered_6_0283 : ledger0283.sortedSlot ranks0283 6=true :=
  by decide +kernel

private theorem ordered_7_0283 : ledger0283.sortedSlot ranks0283 7=true :=
  by decide +kernel

private theorem names_0_0283 : ledger0283.coveredSlot ranks0283 0=true :=
  by decide +kernel

private theorem names_1_0283 : ledger0283.coveredSlot ranks0283 1=true :=
  by decide +kernel

private theorem names_2_0283 : ledger0283.coveredSlot ranks0283 2=true :=
  by decide +kernel

private theorem names_3_0283 : ledger0283.coveredSlot ranks0283 3=true :=
  by decide +kernel

private theorem names_4_0283 : ledger0283.coveredSlot ranks0283 4=true :=
  by decide +kernel

private theorem names_5_0283 : ledger0283.coveredSlot ranks0283 5=true :=
  by decide +kernel

private theorem names_6_0283 : ledger0283.coveredSlot ranks0283 6=true :=
  by decide +kernel

private theorem names_7_0283 : ledger0283.coveredSlot ranks0283 7=true :=
  by decide +kernel

private theorem checkedSlots0283 : ledger0283.slotChecks ranks0283=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0283.sortedSlot ranks0283 u && ledger0283.coveredSlot ranks0283 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0283,names_0_0283⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0283,names_1_0283⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0283,names_2_0283⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0283,names_3_0283⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0283,names_4_0283⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0283,names_5_0283⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0283,names_6_0283⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0283,names_7_0283⟩)

private theorem pairs0_0283 : (List.finRange 8).all (ledger0283.rawTestPair ranks0283 0)=true :=
  by decide +kernel

private theorem pairs1_0283 : (List.finRange 8).all (ledger0283.rawTestPair ranks0283 1)=true :=
  by decide +kernel

private theorem pair2_6_0283 : ledger0283.rawTestPair ranks0283 2 6=true :=
  by decide +kernel

private theorem pairs2_0283 : (List.finRange 8).all (ledger0283.rawTestPair ranks0283 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0283.rawTestPair ranks0283 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_6_0283 (by decide +kernel)

private theorem pairs3_0283 : (List.finRange 8).all (ledger0283.rawTestPair ranks0283 3)=true :=
  by decide +kernel

private theorem pairs4_0283 : (List.finRange 8).all (ledger0283.rawTestPair ranks0283 4)=true :=
  by decide +kernel

private theorem pairs5_0283 : (List.finRange 8).all (ledger0283.rawTestPair ranks0283 5)=true :=
  by decide +kernel

private theorem pairs6_0283 : (List.finRange 8).all (ledger0283.rawTestPair ranks0283 6)=true :=
  by decide +kernel

private theorem pairs7_0283 : (List.finRange 8).all (ledger0283.rawTestPair ranks0283 7)=true :=
  by decide +kernel

private theorem tail_0_0283 : ledger0283.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0283 : ledger0283.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0283 : ledger0283.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0283 : ledger0283.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0283 : ledger0283.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0283 : ledger0283.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0283 : ledger0283.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0283 : ledger0283.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0283 : ledger0283.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0283 : ledger0283.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0283 : ledger0283.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0283 : ledger0283.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0283 : ledger0283.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0283 : ledger0283.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0283 : ledger0283.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0283 : ledger0283.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0283 : ledger0283.searchHeader ranks0283=true :=
  ledger0283.header_of_parts ranks0283 checkedSlots0283
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0283.rawTestPair ranks0283 u)) pairs0_0283 pairs1_0283 pairs2_0283 pairs3_0283 pairs4_0283 pairs5_0283 pairs6_0283 pairs7_0283)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0283.tailWindow) tail_0_0283 tail_1_0283 tail_2_0283 tail_3_0283 tail_4_0283 tail_5_0283 tail_6_0283 tail_7_0283 tail_8_0283 tail_9_0283 tail_10_0283 tail_11_0283 tail_12_0283 tail_13_0283 tail_14_0283 tail_15_0283)

theorem covered0283 : ledger0283.Certificate :=
  ledger0283.certificate_search ranks0283 checkedHeader0283 (by decide +kernel)

private theorem ordered_0_0282 : ledger0282.sortedSlot ranks0282 0=true :=
  by decide +kernel

private theorem ordered_1_0282 : ledger0282.sortedSlot ranks0282 1=true :=
  by decide +kernel

private theorem ordered_2_0282 : ledger0282.sortedSlot ranks0282 2=true :=
  by decide +kernel

private theorem ordered_3_0282 : ledger0282.sortedSlot ranks0282 3=true :=
  by decide +kernel

private theorem ordered_4_0282 : ledger0282.sortedSlot ranks0282 4=true :=
  by decide +kernel

private theorem ordered_5_0282 : ledger0282.sortedSlot ranks0282 5=true :=
  by decide +kernel

private theorem ordered_6_0282 : ledger0282.sortedSlot ranks0282 6=true :=
  by decide +kernel

private theorem ordered_7_0282 : ledger0282.sortedSlot ranks0282 7=true :=
  by decide +kernel

private theorem names_0_0282 : ledger0282.coveredSlot ranks0282 0=true :=
  by decide +kernel

private theorem names_1_0282 : ledger0282.coveredSlot ranks0282 1=true :=
  by decide +kernel

private theorem names_2_0282 : ledger0282.coveredSlot ranks0282 2=true :=
  by decide +kernel

private theorem names_3_0282 : ledger0282.coveredSlot ranks0282 3=true :=
  by decide +kernel

private theorem names_4_0282 : ledger0282.coveredSlot ranks0282 4=true :=
  by decide +kernel

private theorem names_5_0282 : ledger0282.coveredSlot ranks0282 5=true :=
  by decide +kernel

private theorem names_6_0282 : ledger0282.coveredSlot ranks0282 6=true :=
  by decide +kernel

private theorem names_7_0282 : ledger0282.coveredSlot ranks0282 7=true :=
  by decide +kernel

private theorem checkedSlots0282 : ledger0282.slotChecks ranks0282=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0282.sortedSlot ranks0282 u && ledger0282.coveredSlot ranks0282 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0282,names_0_0282⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0282,names_1_0282⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0282,names_2_0282⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0282,names_3_0282⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0282,names_4_0282⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0282,names_5_0282⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0282,names_6_0282⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0282,names_7_0282⟩)

private theorem pairs0_0282 : (List.finRange 8).all (ledger0282.rawTestPair ranks0282 0)=true :=
  by decide +kernel

private theorem pairs1_0282 : (List.finRange 8).all (ledger0282.rawTestPair ranks0282 1)=true :=
  by decide +kernel

private theorem pair2_6_0282 : ledger0282.rawTestPair ranks0282 2 6=true :=
  by decide +kernel

private theorem pairs2_0282 : (List.finRange 8).all (ledger0282.rawTestPair ranks0282 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0282.rawTestPair ranks0282 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_6_0282 (by decide +kernel)

private theorem pairs3_0282 : (List.finRange 8).all (ledger0282.rawTestPair ranks0282 3)=true :=
  by decide +kernel

private theorem pairs4_0282 : (List.finRange 8).all (ledger0282.rawTestPair ranks0282 4)=true :=
  by decide +kernel

private theorem pairs5_0282 : (List.finRange 8).all (ledger0282.rawTestPair ranks0282 5)=true :=
  by decide +kernel

private theorem pairs6_0282 : (List.finRange 8).all (ledger0282.rawTestPair ranks0282 6)=true :=
  by decide +kernel

private theorem pairs7_0282 : (List.finRange 8).all (ledger0282.rawTestPair ranks0282 7)=true :=
  by decide +kernel

private theorem tail_0_0282 : ledger0282.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0282 : ledger0282.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0282 : ledger0282.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0282 : ledger0282.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0282 : ledger0282.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0282 : ledger0282.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0282 : ledger0282.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0282 : ledger0282.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0282 : ledger0282.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0282 : ledger0282.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0282 : ledger0282.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0282 : ledger0282.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0282 : ledger0282.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0282 : ledger0282.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0282 : ledger0282.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0282 : ledger0282.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0282 : ledger0282.searchHeader ranks0282=true :=
  ledger0282.header_of_parts ranks0282 checkedSlots0282
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0282.rawTestPair ranks0282 u)) pairs0_0282 pairs1_0282 pairs2_0282 pairs3_0282 pairs4_0282 pairs5_0282 pairs6_0282 pairs7_0282)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0282.tailWindow) tail_0_0282 tail_1_0282 tail_2_0282 tail_3_0282 tail_4_0282 tail_5_0282 tail_6_0282 tail_7_0282 tail_8_0282 tail_9_0282 tail_10_0282 tail_11_0282 tail_12_0282 tail_13_0282 tail_14_0282 tail_15_0282)

private def state0282_0000 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(7,0,4)],[0,2,3,4,5,6],470679552⟩

private theorem verified0282_0000 : state0282_0000.Tested ledger0282 ranks0282 :=
  by decide +kernel

private def state0282_0001 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,1)],[0,2,3,4,5,6,7],250478592⟩

private def saved0282_0001 : PriceSearch.Saved ledger0282 ranks0282 :=
  PriceSearch.Saved.insert state0282_0000 verified0282_0000 (
    PriceSearch.Saved.empty ledger0282 ranks0282)

private theorem verified0282_0001 : state0282_0001.Tested ledger0282 ranks0282 :=
  saved0282_0001.completes state0282_0001 (by decide +kernel)

private def state0282_0002 : PriceSearch.SearchPosition := ledger0282.rootPosition

private def saved0282_0002 : PriceSearch.Saved ledger0282 ranks0282 :=
  PriceSearch.Saved.insert state0282_0001 verified0282_0001 (
    PriceSearch.Saved.empty ledger0282 ranks0282)

private theorem verified0282_0002 : state0282_0002.Tested ledger0282 ranks0282 :=
  saved0282_0002.completes state0282_0002 (by decide +kernel)

theorem covered0282 : ledger0282.Certificate :=
  ledger0282.certificate_search ranks0282 checkedHeader0282 verified0282_0002

private theorem ordered_0_0280 : ledger0280.sortedSlot ranks0280 0=true :=
  by decide +kernel

private theorem ordered_1_0280 : ledger0280.sortedSlot ranks0280 1=true :=
  by decide +kernel

private theorem ordered_2_0280 : ledger0280.sortedSlot ranks0280 2=true :=
  by decide +kernel

private theorem ordered_3_0280 : ledger0280.sortedSlot ranks0280 3=true :=
  by decide +kernel

private theorem ordered_4_0280 : ledger0280.sortedSlot ranks0280 4=true :=
  by decide +kernel

private theorem ordered_5_0280 : ledger0280.sortedSlot ranks0280 5=true :=
  by decide +kernel

private theorem ordered_6_0280 : ledger0280.sortedSlot ranks0280 6=true :=
  by decide +kernel

private theorem ordered_7_0280 : ledger0280.sortedSlot ranks0280 7=true :=
  by decide +kernel

private theorem names_0_0280 : ledger0280.coveredSlot ranks0280 0=true :=
  by decide +kernel

private theorem names_1_0280 : ledger0280.coveredSlot ranks0280 1=true :=
  by decide +kernel

private theorem names_2_0280 : ledger0280.coveredSlot ranks0280 2=true :=
  by decide +kernel

private theorem names_3_0280 : ledger0280.coveredSlot ranks0280 3=true :=
  by decide +kernel

private theorem names_4_0280 : ledger0280.coveredSlot ranks0280 4=true :=
  by decide +kernel

private theorem names_5_0280 : ledger0280.coveredSlot ranks0280 5=true :=
  by decide +kernel

private theorem names_6_0280 : ledger0280.coveredSlot ranks0280 6=true :=
  by decide +kernel

private theorem names_7_0280 : ledger0280.coveredSlot ranks0280 7=true :=
  by decide +kernel

private theorem checkedSlots0280 : ledger0280.slotChecks ranks0280=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0280.sortedSlot ranks0280 u && ledger0280.coveredSlot ranks0280 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0280,names_0_0280⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0280,names_1_0280⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0280,names_2_0280⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0280,names_3_0280⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0280,names_4_0280⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0280,names_5_0280⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0280,names_6_0280⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0280,names_7_0280⟩)

private theorem pairs0_0280 : (List.finRange 8).all (ledger0280.rawTestPair ranks0280 0)=true :=
  by decide +kernel

private theorem pairs1_0280 : (List.finRange 8).all (ledger0280.rawTestPair ranks0280 1)=true :=
  by decide +kernel

private theorem pairs2_0280 : (List.finRange 8).all (ledger0280.rawTestPair ranks0280 2)=true :=
  by decide +kernel

private theorem pairs3_0280 : (List.finRange 8).all (ledger0280.rawTestPair ranks0280 3)=true :=
  by decide +kernel

private theorem pairs4_0280 : (List.finRange 8).all (ledger0280.rawTestPair ranks0280 4)=true :=
  by decide +kernel

private theorem pairs5_0280 : (List.finRange 8).all (ledger0280.rawTestPair ranks0280 5)=true :=
  by decide +kernel

private theorem pairs6_0280 : (List.finRange 8).all (ledger0280.rawTestPair ranks0280 6)=true :=
  by decide +kernel

private theorem pairs7_0280 : (List.finRange 8).all (ledger0280.rawTestPair ranks0280 7)=true :=
  by decide +kernel

private theorem tail_0_0280 : ledger0280.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0280 : ledger0280.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0280 : ledger0280.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0280 : ledger0280.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0280 : ledger0280.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0280 : ledger0280.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0280 : ledger0280.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0280 : ledger0280.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0280 : ledger0280.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0280 : ledger0280.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0280 : ledger0280.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0280 : ledger0280.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0280 : ledger0280.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0280 : ledger0280.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0280 : ledger0280.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0280 : ledger0280.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0280 : ledger0280.searchHeader ranks0280=true :=
  ledger0280.header_of_parts ranks0280 checkedSlots0280
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0280.rawTestPair ranks0280 u)) pairs0_0280 pairs1_0280 pairs2_0280 pairs3_0280 pairs4_0280 pairs5_0280 pairs6_0280 pairs7_0280)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0280.tailWindow) tail_0_0280 tail_1_0280 tail_2_0280 tail_3_0280 tail_4_0280 tail_5_0280 tail_6_0280 tail_7_0280 tail_8_0280 tail_9_0280 tail_10_0280 tail_11_0280 tail_12_0280 tail_13_0280 tail_14_0280 tail_15_0280)

private def state0280_0000 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(4,1,4)],[0,2,3,5,6,7],484442112⟩

private theorem verified0280_0000 : state0280_0000.Tested ledger0280 ranks0280 :=
  by decide +kernel

private def state0280_0001 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,1)],[0,2,3,4,5,6,7],248512512⟩

private def saved0280_0001 : PriceSearch.Saved ledger0280 ranks0280 :=
  PriceSearch.Saved.insert state0280_0000 verified0280_0000 (
    PriceSearch.Saved.empty ledger0280 ranks0280)

private theorem verified0280_0001 : state0280_0001.Tested ledger0280 ranks0280 :=
  saved0280_0001.completes state0280_0001 (by decide +kernel)

private def state0280_0002 : PriceSearch.SearchPosition := ledger0280.rootPosition

private def saved0280_0002 : PriceSearch.Saved ledger0280 ranks0280 :=
  PriceSearch.Saved.insert state0280_0001 verified0280_0001 (
    PriceSearch.Saved.empty ledger0280 ranks0280)

private theorem verified0280_0002 : state0280_0002.Tested ledger0280 ranks0280 :=
  saved0280_0002.completes state0280_0002 (by decide +kernel)

theorem covered0280 : ledger0280.Certificate :=
  ledger0280.certificate_search ranks0280 checkedHeader0280 verified0280_0002

end Levine.BookPair.PriceChecks
