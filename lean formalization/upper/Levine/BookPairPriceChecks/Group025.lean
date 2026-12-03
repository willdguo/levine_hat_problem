import Levine.BookPairPriceData.Part041
import Levine.BookPairPriceData.Part042
import Levine.BookPairPriceRankData.Part041
import Levine.BookPairPriceRankData.Part042
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0972 : ledger0972.sortedSlot ranks0972 0=true :=
  by decide +kernel

private theorem ordered_1_0972 : ledger0972.sortedSlot ranks0972 1=true :=
  by decide +kernel

private theorem ordered_2_0972 : ledger0972.sortedSlot ranks0972 2=true :=
  by decide +kernel

private theorem ordered_3_0972 : ledger0972.sortedSlot ranks0972 3=true :=
  by decide +kernel

private theorem ordered_4_0972 : ledger0972.sortedSlot ranks0972 4=true :=
  by decide +kernel

private theorem ordered_5_0972 : ledger0972.sortedSlot ranks0972 5=true :=
  by decide +kernel

private theorem ordered_6_0972 : ledger0972.sortedSlot ranks0972 6=true :=
  by decide +kernel

private theorem ordered_7_0972 : ledger0972.sortedSlot ranks0972 7=true :=
  by decide +kernel

private theorem names_0_0972 : ledger0972.coveredSlot ranks0972 0=true :=
  by decide +kernel

private theorem names_1_0972 : ledger0972.coveredSlot ranks0972 1=true :=
  by decide +kernel

private theorem names_2_0972 : ledger0972.coveredSlot ranks0972 2=true :=
  by decide +kernel

private theorem names_3_0972 : ledger0972.coveredSlot ranks0972 3=true :=
  by decide +kernel

private theorem names_4_0972 : ledger0972.coveredSlot ranks0972 4=true :=
  by decide +kernel

private theorem names_5_0972 : ledger0972.coveredSlot ranks0972 5=true :=
  by decide +kernel

private theorem names_6_0972 : ledger0972.coveredSlot ranks0972 6=true :=
  by decide +kernel

private theorem names_7_0972 : ledger0972.coveredSlot ranks0972 7=true :=
  by decide +kernel

private theorem checkedSlots0972 : ledger0972.slotChecks ranks0972=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0972.sortedSlot ranks0972 u && ledger0972.coveredSlot ranks0972 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0972,names_0_0972⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0972,names_1_0972⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0972,names_2_0972⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0972,names_3_0972⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0972,names_4_0972⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0972,names_5_0972⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0972,names_6_0972⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0972,names_7_0972⟩)

private theorem pairs0_0972 : (List.finRange 8).all (ledger0972.rawTestPair ranks0972 0)=true :=
  by decide +kernel

private theorem pairs1_0972 : (List.finRange 8).all (ledger0972.rawTestPair ranks0972 1)=true :=
  by decide +kernel

private theorem pairs2_0972 : (List.finRange 8).all (ledger0972.rawTestPair ranks0972 2)=true :=
  by decide +kernel

private theorem pairs3_0972 : (List.finRange 8).all (ledger0972.rawTestPair ranks0972 3)=true :=
  by decide +kernel

private theorem pairs4_0972 : (List.finRange 8).all (ledger0972.rawTestPair ranks0972 4)=true :=
  by decide +kernel

private theorem pairs5_0972 : (List.finRange 8).all (ledger0972.rawTestPair ranks0972 5)=true :=
  by decide +kernel

private theorem pairs6_0972 : (List.finRange 8).all (ledger0972.rawTestPair ranks0972 6)=true :=
  by decide +kernel

private theorem pairs7_0972 : (List.finRange 8).all (ledger0972.rawTestPair ranks0972 7)=true :=
  by decide +kernel

private theorem tail_0_0972 : ledger0972.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0972 : ledger0972.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0972 : ledger0972.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0972 : ledger0972.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0972 : ledger0972.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0972 : ledger0972.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0972 : ledger0972.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0972 : ledger0972.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0972 : ledger0972.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0972 : ledger0972.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0972 : ledger0972.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0972 : ledger0972.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0972 : ledger0972.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0972 : ledger0972.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0972 : ledger0972.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0972 : ledger0972.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0972 : ledger0972.searchHeader ranks0972=true :=
  ledger0972.header_of_parts ranks0972 checkedSlots0972
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0972.rawTestPair ranks0972 u)) pairs0_0972 pairs1_0972 pairs2_0972 pairs3_0972 pairs4_0972 pairs5_0972 pairs6_0972 pairs7_0972)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0972.tailWindow) tail_0_0972 tail_1_0972 tail_2_0972 tail_3_0972 tail_4_0972 tail_5_0972 tail_6_0972 tail_7_0972 tail_8_0972 tail_9_0972 tail_10_0972 tail_11_0972 tail_12_0972 tail_13_0972 tail_14_0972 tail_15_0972)

private def state0972_0000 : PriceSearch.SearchPosition := ⟨6,8,[(5,0,1),(3,0,4)],[0,1,2,4,6,7],460849152⟩

private theorem verified0972_0000 : state0972_0000.Tested ledger0972 ranks0972 :=
  by decide +kernel

private def state0972_0001 : PriceSearch.SearchPosition := ⟨7,8,[(5,0,1)],[0,1,2,3,4,6,7],248512512⟩

private def saved0972_0001 : PriceSearch.Saved ledger0972 ranks0972 :=
  PriceSearch.Saved.insert state0972_0000 verified0972_0000 (
    PriceSearch.Saved.empty ledger0972 ranks0972)

private theorem verified0972_0001 : state0972_0001.Tested ledger0972 ranks0972 :=
  saved0972_0001.completes state0972_0001 (by decide +kernel)

private def state0972_0002 : PriceSearch.SearchPosition := ledger0972.rootPosition

private def saved0972_0002 : PriceSearch.Saved ledger0972 ranks0972 :=
  PriceSearch.Saved.insert state0972_0001 verified0972_0001 (
    PriceSearch.Saved.empty ledger0972 ranks0972)

private theorem verified0972_0002 : state0972_0002.Tested ledger0972 ranks0972 :=
  saved0972_0002.completes state0972_0002 (by decide +kernel)

theorem covered0972 : ledger0972.Certificate :=
  ledger0972.certificate_search ranks0972 checkedHeader0972 verified0972_0002

private theorem ordered_0_0974 : ledger0974.sortedSlot ranks0974 0=true :=
  by decide +kernel

private theorem ordered_1_0974 : ledger0974.sortedSlot ranks0974 1=true :=
  by decide +kernel

private theorem ordered_2_0974 : ledger0974.sortedSlot ranks0974 2=true :=
  by decide +kernel

private theorem ordered_3_0974 : ledger0974.sortedSlot ranks0974 3=true :=
  by decide +kernel

private theorem ordered_4_0974 : ledger0974.sortedSlot ranks0974 4=true :=
  by decide +kernel

private theorem ordered_5_0974 : ledger0974.sortedSlot ranks0974 5=true :=
  by decide +kernel

private theorem ordered_6_0974 : ledger0974.sortedSlot ranks0974 6=true :=
  by decide +kernel

private theorem ordered_7_0974 : ledger0974.sortedSlot ranks0974 7=true :=
  by decide +kernel

private theorem names_0_0974 : ledger0974.coveredSlot ranks0974 0=true :=
  by decide +kernel

private theorem names_1_0974 : ledger0974.coveredSlot ranks0974 1=true :=
  by decide +kernel

private theorem names_2_0974 : ledger0974.coveredSlot ranks0974 2=true :=
  by decide +kernel

private theorem names_3_0974 : ledger0974.coveredSlot ranks0974 3=true :=
  by decide +kernel

private theorem names_4_0974 : ledger0974.coveredSlot ranks0974 4=true :=
  by decide +kernel

private theorem names_5_0974 : ledger0974.coveredSlot ranks0974 5=true :=
  by decide +kernel

private theorem names_6_0974 : ledger0974.coveredSlot ranks0974 6=true :=
  by decide +kernel

private theorem names_7_0974 : ledger0974.coveredSlot ranks0974 7=true :=
  by decide +kernel

private theorem checkedSlots0974 : ledger0974.slotChecks ranks0974=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0974.sortedSlot ranks0974 u && ledger0974.coveredSlot ranks0974 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0974,names_0_0974⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0974,names_1_0974⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0974,names_2_0974⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0974,names_3_0974⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0974,names_4_0974⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0974,names_5_0974⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0974,names_6_0974⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0974,names_7_0974⟩)

private theorem pairs0_0974 : (List.finRange 8).all (ledger0974.rawTestPair ranks0974 0)=true :=
  by decide +kernel

private theorem pairs1_0974 : (List.finRange 8).all (ledger0974.rawTestPair ranks0974 1)=true :=
  by decide +kernel

private theorem pairs2_0974 : (List.finRange 8).all (ledger0974.rawTestPair ranks0974 2)=true :=
  by decide +kernel

private theorem pairs3_0974 : (List.finRange 8).all (ledger0974.rawTestPair ranks0974 3)=true :=
  by decide +kernel

private theorem pairs4_0974 : (List.finRange 8).all (ledger0974.rawTestPair ranks0974 4)=true :=
  by decide +kernel

private theorem pairs5_0974 : (List.finRange 8).all (ledger0974.rawTestPair ranks0974 5)=true :=
  by decide +kernel

private theorem pairs6_0974 : (List.finRange 8).all (ledger0974.rawTestPair ranks0974 6)=true :=
  by decide +kernel

private theorem pairs7_0974 : (List.finRange 8).all (ledger0974.rawTestPair ranks0974 7)=true :=
  by decide +kernel

private theorem tail_0_0974 : ledger0974.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0974 : ledger0974.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0974 : ledger0974.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0974 : ledger0974.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0974 : ledger0974.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0974 : ledger0974.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0974 : ledger0974.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0974 : ledger0974.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0974 : ledger0974.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0974 : ledger0974.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0974 : ledger0974.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0974 : ledger0974.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0974 : ledger0974.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0974 : ledger0974.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0974 : ledger0974.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0974 : ledger0974.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0974 : ledger0974.searchHeader ranks0974=true :=
  ledger0974.header_of_parts ranks0974 checkedSlots0974
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0974.rawTestPair ranks0974 u)) pairs0_0974 pairs1_0974 pairs2_0974 pairs3_0974 pairs4_0974 pairs5_0974 pairs6_0974 pairs7_0974)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0974.tailWindow) tail_0_0974 tail_1_0974 tail_2_0974 tail_3_0974 tail_4_0974 tail_5_0974 tail_6_0974 tail_7_0974 tail_8_0974 tail_9_0974 tail_10_0974 tail_11_0974 tail_12_0974 tail_13_0974 tail_14_0974 tail_15_0974)

private def state0974_0000 : PriceSearch.SearchPosition := ⟨6,8,[(5,0,1),(0,1,4)],[1,2,3,4,6,7],484442112⟩

private theorem verified0974_0000 : state0974_0000.Tested ledger0974 ranks0974 :=
  by decide +kernel

private def state0974_0001 : PriceSearch.SearchPosition := ⟨7,8,[(5,0,1)],[0,1,2,3,4,6,7],248512512⟩

private def saved0974_0001 : PriceSearch.Saved ledger0974 ranks0974 :=
  PriceSearch.Saved.insert state0974_0000 verified0974_0000 (
    PriceSearch.Saved.empty ledger0974 ranks0974)

private theorem verified0974_0001 : state0974_0001.Tested ledger0974 ranks0974 :=
  saved0974_0001.completes state0974_0001 (by decide +kernel)

private def state0974_0002 : PriceSearch.SearchPosition := ledger0974.rootPosition

private def saved0974_0002 : PriceSearch.Saved ledger0974 ranks0974 :=
  PriceSearch.Saved.insert state0974_0001 verified0974_0001 (
    PriceSearch.Saved.empty ledger0974 ranks0974)

private theorem verified0974_0002 : state0974_0002.Tested ledger0974 ranks0974 :=
  saved0974_0002.completes state0974_0002 (by decide +kernel)

theorem covered0974 : ledger0974.Certificate :=
  ledger0974.certificate_search ranks0974 checkedHeader0974 verified0974_0002

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0970 : ledger0970.sortedSlot ranks0970 0=true :=
  by decide +kernel

private theorem ordered_1_0970 : ledger0970.sortedSlot ranks0970 1=true :=
  by decide +kernel

private theorem ordered_2_0970 : ledger0970.sortedSlot ranks0970 2=true :=
  by decide +kernel

private theorem ordered_3_0970 : ledger0970.sortedSlot ranks0970 3=true :=
  by decide +kernel

private theorem ordered_4_0970 : ledger0970.sortedSlot ranks0970 4=true :=
  by decide +kernel

private theorem ordered_5_0970 : ledger0970.sortedSlot ranks0970 5=true :=
  by decide +kernel

private theorem ordered_6_0970 : ledger0970.sortedSlot ranks0970 6=true :=
  by decide +kernel

private theorem ordered_7_0970 : ledger0970.sortedSlot ranks0970 7=true :=
  by decide +kernel

private theorem names_0_0970 : ledger0970.coveredSlot ranks0970 0=true :=
  by decide +kernel

private theorem names_1_0970 : ledger0970.coveredSlot ranks0970 1=true :=
  by decide +kernel

private theorem names_2_0970 : ledger0970.coveredSlot ranks0970 2=true :=
  by decide +kernel

private theorem names_3_0970 : ledger0970.coveredSlot ranks0970 3=true :=
  by decide +kernel

private theorem names_4_0970 : ledger0970.coveredSlot ranks0970 4=true :=
  by decide +kernel

private theorem names_5_0970 : ledger0970.coveredSlot ranks0970 5=true :=
  by decide +kernel

private theorem names_6_0970 : ledger0970.coveredSlot ranks0970 6=true :=
  by decide +kernel

private theorem names_7_0970 : ledger0970.coveredSlot ranks0970 7=true :=
  by decide +kernel

private theorem checkedSlots0970 : ledger0970.slotChecks ranks0970=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0970.sortedSlot ranks0970 u && ledger0970.coveredSlot ranks0970 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0970,names_0_0970⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0970,names_1_0970⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0970,names_2_0970⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0970,names_3_0970⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0970,names_4_0970⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0970,names_5_0970⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0970,names_6_0970⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0970,names_7_0970⟩)

private theorem pair0_2_0970 : ledger0970.rawTestPair ranks0970 0 2=true :=
  by decide +kernel

private theorem pairs0_0970 : (List.finRange 8).all (ledger0970.rawTestPair ranks0970 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0970.rawTestPair ranks0970 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0970 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0970 : (List.finRange 8).all (ledger0970.rawTestPair ranks0970 1)=true :=
  by decide +kernel

private theorem pairs2_0970 : (List.finRange 8).all (ledger0970.rawTestPair ranks0970 2)=true :=
  by decide +kernel

private theorem pairs3_0970 : (List.finRange 8).all (ledger0970.rawTestPair ranks0970 3)=true :=
  by decide +kernel

private theorem pairs4_0970 : (List.finRange 8).all (ledger0970.rawTestPair ranks0970 4)=true :=
  by decide +kernel

private theorem pairs5_0970 : (List.finRange 8).all (ledger0970.rawTestPair ranks0970 5)=true :=
  by decide +kernel

private theorem pairs6_0970 : (List.finRange 8).all (ledger0970.rawTestPair ranks0970 6)=true :=
  by decide +kernel

private theorem pairs7_0970 : (List.finRange 8).all (ledger0970.rawTestPair ranks0970 7)=true :=
  by decide +kernel

private theorem tail_0_0970 : ledger0970.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0970 : ledger0970.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0970 : ledger0970.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0970 : ledger0970.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0970 : ledger0970.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0970 : ledger0970.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0970 : ledger0970.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0970 : ledger0970.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0970 : ledger0970.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0970 : ledger0970.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0970 : ledger0970.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0970 : ledger0970.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0970 : ledger0970.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0970 : ledger0970.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0970 : ledger0970.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0970 : ledger0970.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0970 : ledger0970.searchHeader ranks0970=true :=
  ledger0970.header_of_parts ranks0970 checkedSlots0970
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0970.rawTestPair ranks0970 u)) pairs0_0970 pairs1_0970 pairs2_0970 pairs3_0970 pairs4_0970 pairs5_0970 pairs6_0970 pairs7_0970)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0970.tailWindow) tail_0_0970 tail_1_0970 tail_2_0970 tail_3_0970 tail_4_0970 tail_5_0970 tail_6_0970 tail_7_0970 tail_8_0970 tail_9_0970 tail_10_0970 tail_11_0970 tail_12_0970 tail_13_0970 tail_14_0970 tail_15_0970)

private def state0970_0000 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(7,0,4)],[0,2,3,4,5,6],482476032⟩

private theorem verified0970_0000 : state0970_0000.Tested ledger0970 ranks0970 :=
  by decide +kernel

private def state0970_0001 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,1)],[0,2,3,4,5,6,7],248512512⟩

private def saved0970_0001 : PriceSearch.Saved ledger0970 ranks0970 :=
  PriceSearch.Saved.insert state0970_0000 verified0970_0000 (
    PriceSearch.Saved.empty ledger0970 ranks0970)

private theorem verified0970_0001 : state0970_0001.Tested ledger0970 ranks0970 :=
  saved0970_0001.completes state0970_0001 (by decide +kernel)

private def state0970_0002 : PriceSearch.SearchPosition := ledger0970.rootPosition

private def saved0970_0002 : PriceSearch.Saved ledger0970 ranks0970 :=
  PriceSearch.Saved.insert state0970_0001 verified0970_0001 (
    PriceSearch.Saved.empty ledger0970 ranks0970)

private theorem verified0970_0002 : state0970_0002.Tested ledger0970 ranks0970 :=
  saved0970_0002.completes state0970_0002 (by decide +kernel)

theorem covered0970 : ledger0970.Certificate :=
  ledger0970.certificate_search ranks0970 checkedHeader0970 verified0970_0002

private theorem ordered_0_0969 : ledger0969.sortedSlot ranks0969 0=true :=
  by decide +kernel

private theorem ordered_1_0969 : ledger0969.sortedSlot ranks0969 1=true :=
  by decide +kernel

private theorem ordered_2_0969 : ledger0969.sortedSlot ranks0969 2=true :=
  by decide +kernel

private theorem ordered_3_0969 : ledger0969.sortedSlot ranks0969 3=true :=
  by decide +kernel

private theorem ordered_4_0969 : ledger0969.sortedSlot ranks0969 4=true :=
  by decide +kernel

private theorem ordered_5_0969 : ledger0969.sortedSlot ranks0969 5=true :=
  by decide +kernel

private theorem ordered_6_0969 : ledger0969.sortedSlot ranks0969 6=true :=
  by decide +kernel

private theorem ordered_7_0969 : ledger0969.sortedSlot ranks0969 7=true :=
  by decide +kernel

private theorem names_0_0969 : ledger0969.coveredSlot ranks0969 0=true :=
  by decide +kernel

private theorem names_1_0969 : ledger0969.coveredSlot ranks0969 1=true :=
  by decide +kernel

private theorem names_2_0969 : ledger0969.coveredSlot ranks0969 2=true :=
  by decide +kernel

private theorem names_3_0969 : ledger0969.coveredSlot ranks0969 3=true :=
  by decide +kernel

private theorem names_4_0969 : ledger0969.coveredSlot ranks0969 4=true :=
  by decide +kernel

private theorem names_5_0969 : ledger0969.coveredSlot ranks0969 5=true :=
  by decide +kernel

private theorem names_6_0969 : ledger0969.coveredSlot ranks0969 6=true :=
  by decide +kernel

private theorem names_7_0969 : ledger0969.coveredSlot ranks0969 7=true :=
  by decide +kernel

private theorem checkedSlots0969 : ledger0969.slotChecks ranks0969=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0969.sortedSlot ranks0969 u && ledger0969.coveredSlot ranks0969 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0969,names_0_0969⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0969,names_1_0969⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0969,names_2_0969⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0969,names_3_0969⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0969,names_4_0969⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0969,names_5_0969⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0969,names_6_0969⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0969,names_7_0969⟩)

private theorem pair0_2_0969 : ledger0969.rawTestPair ranks0969 0 2=true :=
  by decide +kernel

private theorem pairs0_0969 : (List.finRange 8).all (ledger0969.rawTestPair ranks0969 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0969.rawTestPair ranks0969 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0969 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0969 : (List.finRange 8).all (ledger0969.rawTestPair ranks0969 1)=true :=
  by decide +kernel

private theorem pairs2_0969 : (List.finRange 8).all (ledger0969.rawTestPair ranks0969 2)=true :=
  by decide +kernel

private theorem pairs3_0969 : (List.finRange 8).all (ledger0969.rawTestPair ranks0969 3)=true :=
  by decide +kernel

private theorem pairs4_0969 : (List.finRange 8).all (ledger0969.rawTestPair ranks0969 4)=true :=
  by decide +kernel

private theorem pairs5_0969 : (List.finRange 8).all (ledger0969.rawTestPair ranks0969 5)=true :=
  by decide +kernel

private theorem pairs6_0969 : (List.finRange 8).all (ledger0969.rawTestPair ranks0969 6)=true :=
  by decide +kernel

private theorem pairs7_0969 : (List.finRange 8).all (ledger0969.rawTestPair ranks0969 7)=true :=
  by decide +kernel

private theorem tail_0_0969 : ledger0969.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0969 : ledger0969.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0969 : ledger0969.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0969 : ledger0969.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0969 : ledger0969.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0969 : ledger0969.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0969 : ledger0969.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0969 : ledger0969.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0969 : ledger0969.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0969 : ledger0969.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0969 : ledger0969.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0969 : ledger0969.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0969 : ledger0969.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0969 : ledger0969.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0969 : ledger0969.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0969 : ledger0969.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0969 : ledger0969.searchHeader ranks0969=true :=
  ledger0969.header_of_parts ranks0969 checkedSlots0969
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0969.rawTestPair ranks0969 u)) pairs0_0969 pairs1_0969 pairs2_0969 pairs3_0969 pairs4_0969 pairs5_0969 pairs6_0969 pairs7_0969)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0969.tailWindow) tail_0_0969 tail_1_0969 tail_2_0969 tail_3_0969 tail_4_0969 tail_5_0969 tail_6_0969 tail_7_0969 tail_8_0969 tail_9_0969 tail_10_0969 tail_11_0969 tail_12_0969 tail_13_0969 tail_14_0969 tail_15_0969)

private def state0969_0000 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(4,1,3)],[0,1,2,6,7],699531264⟩

private theorem verified0969_0000 : state0969_0000.Tested ledger0969 ranks0969 :=
  by decide +kernel

private def state0969_0001 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,0,4)],[0,1,2,4,6,7],470679552⟩

private def saved0969_0001 : PriceSearch.Saved ledger0969 ranks0969 :=
  PriceSearch.Saved.insert state0969_0000 verified0969_0000 (
    PriceSearch.Saved.empty ledger0969 ranks0969)

private theorem verified0969_0001 : state0969_0001.Tested ledger0969 ranks0969 :=
  saved0969_0001.completes state0969_0001 (by decide +kernel)

private def state0969_0002 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],250478592⟩

private def saved0969_0002 : PriceSearch.Saved ledger0969 ranks0969 :=
  PriceSearch.Saved.insert state0969_0001 verified0969_0001 (
    PriceSearch.Saved.empty ledger0969 ranks0969)

private theorem verified0969_0002 : state0969_0002.Tested ledger0969 ranks0969 :=
  saved0969_0002.completes state0969_0002 (by decide +kernel)

private def state0969_0003 : PriceSearch.SearchPosition := ledger0969.rootPosition

private def saved0969_0003 : PriceSearch.Saved ledger0969 ranks0969 :=
  PriceSearch.Saved.insert state0969_0002 verified0969_0002 (
    PriceSearch.Saved.empty ledger0969 ranks0969)

private theorem verified0969_0003 : state0969_0003.Tested ledger0969 ranks0969 :=
  saved0969_0003.completes state0969_0003 (by decide +kernel)

theorem covered0969 : ledger0969.Certificate :=
  ledger0969.certificate_search ranks0969 checkedHeader0969 verified0969_0003

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0973 : ledger0973.sortedSlot ranks0973 0=true :=
  by decide +kernel

private theorem ordered_1_0973 : ledger0973.sortedSlot ranks0973 1=true :=
  by decide +kernel

private theorem ordered_2_0973 : ledger0973.sortedSlot ranks0973 2=true :=
  by decide +kernel

private theorem ordered_3_0973 : ledger0973.sortedSlot ranks0973 3=true :=
  by decide +kernel

private theorem ordered_4_0973 : ledger0973.sortedSlot ranks0973 4=true :=
  by decide +kernel

private theorem ordered_5_0973 : ledger0973.sortedSlot ranks0973 5=true :=
  by decide +kernel

private theorem ordered_6_0973 : ledger0973.sortedSlot ranks0973 6=true :=
  by decide +kernel

private theorem ordered_7_0973 : ledger0973.sortedSlot ranks0973 7=true :=
  by decide +kernel

private theorem names_0_0973 : ledger0973.coveredSlot ranks0973 0=true :=
  by decide +kernel

private theorem names_1_0973 : ledger0973.coveredSlot ranks0973 1=true :=
  by decide +kernel

private theorem names_2_0973 : ledger0973.coveredSlot ranks0973 2=true :=
  by decide +kernel

private theorem names_3_0973 : ledger0973.coveredSlot ranks0973 3=true :=
  by decide +kernel

private theorem names_4_0973 : ledger0973.coveredSlot ranks0973 4=true :=
  by decide +kernel

private theorem names_5_0973 : ledger0973.coveredSlot ranks0973 5=true :=
  by decide +kernel

private theorem names_6_0973 : ledger0973.coveredSlot ranks0973 6=true :=
  by decide +kernel

private theorem names_7_0973 : ledger0973.coveredSlot ranks0973 7=true :=
  by decide +kernel

private theorem checkedSlots0973 : ledger0973.slotChecks ranks0973=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0973.sortedSlot ranks0973 u && ledger0973.coveredSlot ranks0973 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0973,names_0_0973⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0973,names_1_0973⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0973,names_2_0973⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0973,names_3_0973⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0973,names_4_0973⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0973,names_5_0973⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0973,names_6_0973⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0973,names_7_0973⟩)

private theorem pairs0_0973 : (List.finRange 8).all (ledger0973.rawTestPair ranks0973 0)=true :=
  by decide +kernel

private theorem pairs1_0973 : (List.finRange 8).all (ledger0973.rawTestPair ranks0973 1)=true :=
  by decide +kernel

private theorem pairs2_0973 : (List.finRange 8).all (ledger0973.rawTestPair ranks0973 2)=true :=
  by decide +kernel

private theorem pairs3_0973 : (List.finRange 8).all (ledger0973.rawTestPair ranks0973 3)=true :=
  by decide +kernel

private theorem pair4_6_0973 : ledger0973.rawTestPair ranks0973 4 6=true :=
  by decide +kernel

private theorem pairs4_0973 : (List.finRange 8).all (ledger0973.rawTestPair ranks0973 4)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0973.rawTestPair ranks0973 4)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair4_6_0973 (by decide +kernel)

private theorem pairs5_0973 : (List.finRange 8).all (ledger0973.rawTestPair ranks0973 5)=true :=
  by decide +kernel

private theorem pairs6_0973 : (List.finRange 8).all (ledger0973.rawTestPair ranks0973 6)=true :=
  by decide +kernel

private theorem pairs7_0973 : (List.finRange 8).all (ledger0973.rawTestPair ranks0973 7)=true :=
  by decide +kernel

private theorem tail_0_0973 : ledger0973.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0973 : ledger0973.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0973 : ledger0973.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0973 : ledger0973.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0973 : ledger0973.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0973 : ledger0973.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0973 : ledger0973.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0973 : ledger0973.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0973 : ledger0973.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0973 : ledger0973.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0973 : ledger0973.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0973 : ledger0973.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0973 : ledger0973.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0973 : ledger0973.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0973 : ledger0973.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0973 : ledger0973.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0973 : ledger0973.searchHeader ranks0973=true :=
  ledger0973.header_of_parts ranks0973 checkedSlots0973
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0973.rawTestPair ranks0973 u)) pairs0_0973 pairs1_0973 pairs2_0973 pairs3_0973 pairs4_0973 pairs5_0973 pairs6_0973 pairs7_0973)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0973.tailWindow) tail_0_0973 tail_1_0973 tail_2_0973 tail_3_0973 tail_4_0973 tail_5_0973 tail_6_0973 tail_7_0973 tail_8_0973 tail_9_0973 tail_10_0973 tail_11_0973 tail_12_0973 tail_13_0973 tail_14_0973 tail_15_0973)

private def state0973_0000 : PriceSearch.SearchPosition := ⟨5,9,[(5,0,1),(3,0,4),(0,1,4)],[1,2,4,6,7],689700864⟩

private theorem verified0973_0000 : state0973_0000.Tested ledger0973 ranks0973 :=
  by decide +kernel

private def state0973_0001 : PriceSearch.SearchPosition := ⟨6,9,[(5,0,1),(3,0,4)],[0,1,2,4,6,7],470679552⟩

private def saved0973_0001 : PriceSearch.Saved ledger0973 ranks0973 :=
  PriceSearch.Saved.insert state0973_0000 verified0973_0000 (
    PriceSearch.Saved.empty ledger0973 ranks0973)

private theorem verified0973_0001 : state0973_0001.Tested ledger0973 ranks0973 :=
  saved0973_0001.completes state0973_0001 (by decide +kernel)

private def state0973_0002 : PriceSearch.SearchPosition := ⟨7,9,[(5,0,1)],[0,1,2,3,4,6,7],250478592⟩

private def saved0973_0002 : PriceSearch.Saved ledger0973 ranks0973 :=
  PriceSearch.Saved.insert state0973_0001 verified0973_0001 (
    PriceSearch.Saved.empty ledger0973 ranks0973)

private theorem verified0973_0002 : state0973_0002.Tested ledger0973 ranks0973 :=
  saved0973_0002.completes state0973_0002 (by decide +kernel)

private def state0973_0003 : PriceSearch.SearchPosition := ledger0973.rootPosition

private def saved0973_0003 : PriceSearch.Saved ledger0973 ranks0973 :=
  PriceSearch.Saved.insert state0973_0002 verified0973_0002 (
    PriceSearch.Saved.empty ledger0973 ranks0973)

private theorem verified0973_0003 : state0973_0003.Tested ledger0973 ranks0973 :=
  saved0973_0003.completes state0973_0003 (by decide +kernel)

theorem covered0973 : ledger0973.Certificate :=
  ledger0973.certificate_search ranks0973 checkedHeader0973 verified0973_0003

private theorem ordered_0_0976 : ledger0976.sortedSlot ranks0976 0=true :=
  by decide +kernel

private theorem ordered_1_0976 : ledger0976.sortedSlot ranks0976 1=true :=
  by decide +kernel

private theorem ordered_2_0976 : ledger0976.sortedSlot ranks0976 2=true :=
  by decide +kernel

private theorem ordered_3_0976 : ledger0976.sortedSlot ranks0976 3=true :=
  by decide +kernel

private theorem ordered_4_0976 : ledger0976.sortedSlot ranks0976 4=true :=
  by decide +kernel

private theorem ordered_5_0976 : ledger0976.sortedSlot ranks0976 5=true :=
  by decide +kernel

private theorem ordered_6_0976 : ledger0976.sortedSlot ranks0976 6=true :=
  by decide +kernel

private theorem ordered_7_0976 : ledger0976.sortedSlot ranks0976 7=true :=
  by decide +kernel

private theorem names_0_0976 : ledger0976.coveredSlot ranks0976 0=true :=
  by decide +kernel

private theorem names_1_0976 : ledger0976.coveredSlot ranks0976 1=true :=
  by decide +kernel

private theorem names_2_0976 : ledger0976.coveredSlot ranks0976 2=true :=
  by decide +kernel

private theorem names_3_0976 : ledger0976.coveredSlot ranks0976 3=true :=
  by decide +kernel

private theorem names_4_0976 : ledger0976.coveredSlot ranks0976 4=true :=
  by decide +kernel

private theorem names_5_0976 : ledger0976.coveredSlot ranks0976 5=true :=
  by decide +kernel

private theorem names_6_0976 : ledger0976.coveredSlot ranks0976 6=true :=
  by decide +kernel

private theorem names_7_0976 : ledger0976.coveredSlot ranks0976 7=true :=
  by decide +kernel

private theorem checkedSlots0976 : ledger0976.slotChecks ranks0976=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0976.sortedSlot ranks0976 u && ledger0976.coveredSlot ranks0976 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0976,names_0_0976⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0976,names_1_0976⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0976,names_2_0976⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0976,names_3_0976⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0976,names_4_0976⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0976,names_5_0976⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0976,names_6_0976⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0976,names_7_0976⟩)

private theorem pairs0_0976 : (List.finRange 8).all (ledger0976.rawTestPair ranks0976 0)=true :=
  by decide +kernel

private theorem pairs1_0976 : (List.finRange 8).all (ledger0976.rawTestPair ranks0976 1)=true :=
  by decide +kernel

private theorem pairs2_0976 : (List.finRange 8).all (ledger0976.rawTestPair ranks0976 2)=true :=
  by decide +kernel

private theorem pairs3_0976 : (List.finRange 8).all (ledger0976.rawTestPair ranks0976 3)=true :=
  by decide +kernel

private theorem pair4_6_0976 : ledger0976.rawTestPair ranks0976 4 6=true :=
  by decide +kernel

private theorem pairs4_0976 : (List.finRange 8).all (ledger0976.rawTestPair ranks0976 4)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0976.rawTestPair ranks0976 4)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair4_6_0976 (by decide +kernel)

private theorem pairs5_0976 : (List.finRange 8).all (ledger0976.rawTestPair ranks0976 5)=true :=
  by decide +kernel

private theorem pairs6_0976 : (List.finRange 8).all (ledger0976.rawTestPair ranks0976 6)=true :=
  by decide +kernel

private theorem pairs7_0976 : (List.finRange 8).all (ledger0976.rawTestPair ranks0976 7)=true :=
  by decide +kernel

private theorem tail_0_0976 : ledger0976.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0976 : ledger0976.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0976 : ledger0976.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0976 : ledger0976.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0976 : ledger0976.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0976 : ledger0976.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0976 : ledger0976.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0976 : ledger0976.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0976 : ledger0976.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0976 : ledger0976.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0976 : ledger0976.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0976 : ledger0976.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0976 : ledger0976.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0976 : ledger0976.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0976 : ledger0976.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0976 : ledger0976.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0976 : ledger0976.searchHeader ranks0976=true :=
  ledger0976.header_of_parts ranks0976 checkedSlots0976
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0976.rawTestPair ranks0976 u)) pairs0_0976 pairs1_0976 pairs2_0976 pairs3_0976 pairs4_0976 pairs5_0976 pairs6_0976 pairs7_0976)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0976.tailWindow) tail_0_0976 tail_1_0976 tail_2_0976 tail_3_0976 tail_4_0976 tail_5_0976 tail_6_0976 tail_7_0976 tail_8_0976 tail_9_0976 tail_10_0976 tail_11_0976 tail_12_0976 tail_13_0976 tail_14_0976 tail_15_0976)

private def state0976_0000 : PriceSearch.SearchPosition := ⟨6,9,[(5,0,1),(3,0,4)],[0,1,2,4,6,7],482476032⟩

private theorem verified0976_0000 : state0976_0000.Tested ledger0976 ranks0976 :=
  by decide +kernel

private def state0976_0001 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,1),(3,0,9)],[0,1,2,4,6,7],431357952⟩

private theorem verified0976_0001 : state0976_0001.Tested ledger0976 ranks0976 :=
  by decide +kernel

private def state0976_0002 : PriceSearch.SearchPosition := ⟨7,9,[(5,0,1)],[0,1,2,3,4,6,7],248512512⟩

private def saved0976_0002 : PriceSearch.Saved ledger0976 ranks0976 :=
  PriceSearch.Saved.insert state0976_0000 verified0976_0000 (
    PriceSearch.Saved.insert state0976_0001 verified0976_0001 (
    PriceSearch.Saved.empty ledger0976 ranks0976))

private theorem verified0976_0002 : state0976_0002.Tested ledger0976 ranks0976 :=
  saved0976_0002.completes state0976_0002 (by decide +kernel)

private def state0976_0003 : PriceSearch.SearchPosition := ledger0976.rootPosition

private def saved0976_0003 : PriceSearch.Saved ledger0976 ranks0976 :=
  PriceSearch.Saved.insert state0976_0002 verified0976_0002 (
    PriceSearch.Saved.empty ledger0976 ranks0976)

private theorem verified0976_0003 : state0976_0003.Tested ledger0976 ranks0976 :=
  saved0976_0003.completes state0976_0003 (by decide +kernel)

theorem covered0976 : ledger0976.Certificate :=
  ledger0976.certificate_search ranks0976 checkedHeader0976 verified0976_0003

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0982 : ledger0982.sortedSlot ranks0982 0=true :=
  by decide +kernel

private theorem ordered_1_0982 : ledger0982.sortedSlot ranks0982 1=true :=
  by decide +kernel

private theorem ordered_2_0982 : ledger0982.sortedSlot ranks0982 2=true :=
  by decide +kernel

private theorem ordered_3_0982 : ledger0982.sortedSlot ranks0982 3=true :=
  by decide +kernel

private theorem ordered_4_0982 : ledger0982.sortedSlot ranks0982 4=true :=
  by decide +kernel

private theorem ordered_5_0982 : ledger0982.sortedSlot ranks0982 5=true :=
  by decide +kernel

private theorem ordered_6_0982 : ledger0982.sortedSlot ranks0982 6=true :=
  by decide +kernel

private theorem ordered_7_0982 : ledger0982.sortedSlot ranks0982 7=true :=
  by decide +kernel

private theorem names_0_0982 : ledger0982.coveredSlot ranks0982 0=true :=
  by decide +kernel

private theorem names_1_0982 : ledger0982.coveredSlot ranks0982 1=true :=
  by decide +kernel

private theorem names_2_0982 : ledger0982.coveredSlot ranks0982 2=true :=
  by decide +kernel

private theorem names_3_0982 : ledger0982.coveredSlot ranks0982 3=true :=
  by decide +kernel

private theorem names_4_0982 : ledger0982.coveredSlot ranks0982 4=true :=
  by decide +kernel

private theorem names_5_0982 : ledger0982.coveredSlot ranks0982 5=true :=
  by decide +kernel

private theorem names_6_0982 : ledger0982.coveredSlot ranks0982 6=true :=
  by decide +kernel

private theorem names_7_0982 : ledger0982.coveredSlot ranks0982 7=true :=
  by decide +kernel

private theorem checkedSlots0982 : ledger0982.slotChecks ranks0982=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0982.sortedSlot ranks0982 u && ledger0982.coveredSlot ranks0982 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0982,names_0_0982⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0982,names_1_0982⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0982,names_2_0982⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0982,names_3_0982⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0982,names_4_0982⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0982,names_5_0982⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0982,names_6_0982⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0982,names_7_0982⟩)

private theorem pair0_1_0982 : ledger0982.rawTestPair ranks0982 0 1=true :=
  by decide +kernel

private theorem pair0_2_0982 : ledger0982.rawTestPair ranks0982 0 2=true :=
  by decide +kernel

private theorem pair0_3_0982 : ledger0982.rawTestPair ranks0982 0 3=true :=
  by decide +kernel

private theorem pair0_4_0982 : ledger0982.rawTestPair ranks0982 0 4=true :=
  by decide +kernel

private theorem pair0_5_0982 : ledger0982.rawTestPair ranks0982 0 5=true :=
  by decide +kernel

private theorem pair0_6_0982 : ledger0982.rawTestPair ranks0982 0 6=true :=
  by decide +kernel

private theorem pair0_7_0982 : ledger0982.rawTestPair ranks0982 0 7=true :=
  by decide +kernel

private theorem pairs0_0982 : (List.finRange 8).all (ledger0982.rawTestPair ranks0982 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0982.rawTestPair ranks0982 0)
    (by decide +kernel) pair0_1_0982 pair0_2_0982 pair0_3_0982 pair0_4_0982 pair0_5_0982 pair0_6_0982 pair0_7_0982

private theorem pairs1_0982 : (List.finRange 8).all (ledger0982.rawTestPair ranks0982 1)=true :=
  by decide +kernel

private theorem pairs2_0982 : (List.finRange 8).all (ledger0982.rawTestPair ranks0982 2)=true :=
  by decide +kernel

private theorem pairs3_0982 : (List.finRange 8).all (ledger0982.rawTestPair ranks0982 3)=true :=
  by decide +kernel

private theorem pairs4_0982 : (List.finRange 8).all (ledger0982.rawTestPair ranks0982 4)=true :=
  by decide +kernel

private theorem pairs5_0982 : (List.finRange 8).all (ledger0982.rawTestPair ranks0982 5)=true :=
  by decide +kernel

private theorem pairs6_0982 : (List.finRange 8).all (ledger0982.rawTestPair ranks0982 6)=true :=
  by decide +kernel

private theorem pairs7_0982 : (List.finRange 8).all (ledger0982.rawTestPair ranks0982 7)=true :=
  by decide +kernel

private theorem tail_0_0982 : ledger0982.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0982 : ledger0982.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0982 : ledger0982.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0982 : ledger0982.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0982 : ledger0982.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0982 : ledger0982.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0982 : ledger0982.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0982 : ledger0982.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0982 : ledger0982.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0982 : ledger0982.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0982 : ledger0982.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0982 : ledger0982.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0982 : ledger0982.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0982 : ledger0982.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0982 : ledger0982.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0982 : ledger0982.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0982 : ledger0982.searchHeader ranks0982=true :=
  ledger0982.header_of_parts ranks0982 checkedSlots0982
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0982.rawTestPair ranks0982 u)) pairs0_0982 pairs1_0982 pairs2_0982 pairs3_0982 pairs4_0982 pairs5_0982 pairs6_0982 pairs7_0982)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0982.tailWindow) tail_0_0982 tail_1_0982 tail_2_0982 tail_3_0982 tail_4_0982 tail_5_0982 tail_6_0982 tail_7_0982 tail_8_0982 tail_9_0982 tail_10_0982 tail_11_0982 tail_12_0982 tail_13_0982 tail_14_0982 tail_15_0982)

private def state0982_0000 : PriceSearch.SearchPosition := ⟨3,9,[(2,1,2),(1,0,2),(3,0,1),(7,0,3),(5,0,4)],[0,4,6],1128136704⟩

private theorem verified0982_0000 : state0982_0000.Tested ledger0982 ranks0982 :=
  by decide +kernel

private def state0982_0001 : PriceSearch.SearchPosition := ⟨4,9,[(2,1,2),(1,0,2),(3,0,1),(7,0,3)],[0,4,5,6],927596544⟩

private def saved0982_0001 : PriceSearch.Saved ledger0982 ranks0982 :=
  PriceSearch.Saved.insert state0982_0000 verified0982_0000 (
    PriceSearch.Saved.empty ledger0982 ranks0982)

private theorem verified0982_0001 : state0982_0001.Tested ledger0982 ranks0982 :=
  saved0982_0001.completes state0982_0001 (by decide +kernel)

private def state0982_0002 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,2),(1,0,2),(3,0,1),(7,0,9)],[0,4,5,6],869597184⟩

private theorem verified0982_0002 : state0982_0002.Tested ledger0982 ranks0982 :=
  by decide +kernel

private def state0982_0003 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,2),(1,0,2),(3,0,1)],[0,4,5,6,7],701497344⟩

private def saved0982_0003 : PriceSearch.Saved ledger0982 ranks0982 :=
  PriceSearch.Saved.insert state0982_0001 verified0982_0001 (
    PriceSearch.Saved.insert state0982_0002 verified0982_0002 (
    PriceSearch.Saved.empty ledger0982 ranks0982))

private theorem verified0982_0003 : state0982_0003.Tested ledger0982 ranks0982 :=
  saved0982_0003.completes state0982_0003 (by decide +kernel)

private def state0982_0004 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(1,0,2)],[0,3,4,5,6,7],464781312⟩

private def saved0982_0004 : PriceSearch.Saved ledger0982 ranks0982 :=
  PriceSearch.Saved.insert state0982_0003 verified0982_0003 (
    PriceSearch.Saved.empty ledger0982 ranks0982)

private theorem verified0982_0004 : state0982_0004.Tested ledger0982 ranks0982 :=
  saved0982_0004.completes state0982_0004 (by decide +kernel)

private def state0982_0005 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(1,0,9)],[0,3,4,5,6,7],401866752⟩

private theorem verified0982_0005 : state0982_0005.Tested ledger0982 ranks0982 :=
  by decide +kernel

private def state0982_0006 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(1,0,4)],[0,3,4,5,6,7],405798912⟩

private theorem verified0982_0006 : state0982_0006.Tested ledger0982 ranks0982 :=
  by decide +kernel

private def state0982_0007 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(1,0,3)],[0,3,4,5,6,7],403832832⟩

private theorem verified0982_0007 : state0982_0007.Tested ledger0982 ranks0982 :=
  by decide +kernel

private def state0982_0008 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,2)],[0,1,3,4,5,6,7],238682112⟩

private def saved0982_0008 : PriceSearch.Saved ledger0982 ranks0982 :=
  PriceSearch.Saved.insert state0982_0004 verified0982_0004 (
    PriceSearch.Saved.insert state0982_0005 verified0982_0005 (
    PriceSearch.Saved.insert state0982_0006 verified0982_0006 (
    PriceSearch.Saved.insert state0982_0007 verified0982_0007 (
    PriceSearch.Saved.empty ledger0982 ranks0982))))

private theorem verified0982_0008 : state0982_0008.Tested ledger0982 ranks0982 :=
  saved0982_0008.completes state0982_0008 (by decide +kernel)

private def state0982_0009 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,4)],[0,1,3,4,5,6,7],209190912⟩

private theorem verified0982_0009 : state0982_0009.Tested ledger0982 ranks0982 :=
  by decide +kernel

private def state0982_0010 : PriceSearch.SearchPosition := ⟨7,10,[(2,1,9)],[0,1,3,4,5,6,7],205258752⟩

private theorem verified0982_0010 : state0982_0010.Tested ledger0982 ranks0982 :=
  by decide +kernel

private def state0982_0011 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,3)],[0,1,3,4,5,6,7],207224832⟩

private theorem verified0982_0011 : state0982_0011.Tested ledger0982 ranks0982 :=
  by decide +kernel

private def state0982_0012 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,7)],[0,1,3,4,5,6,7],203292672⟩

private theorem verified0982_0012 : state0982_0012.Tested ledger0982 ranks0982 :=
  by decide +kernel

private def state0982_0013 : PriceSearch.SearchPosition := ledger0982.rootPosition

private def saved0982_0013 : PriceSearch.Saved ledger0982 ranks0982 :=
  PriceSearch.Saved.insert state0982_0008 verified0982_0008 (
    PriceSearch.Saved.insert state0982_0009 verified0982_0009 (
    PriceSearch.Saved.insert state0982_0010 verified0982_0010 (
    PriceSearch.Saved.insert state0982_0011 verified0982_0011 (
    PriceSearch.Saved.insert state0982_0012 verified0982_0012 (
    PriceSearch.Saved.empty ledger0982 ranks0982)))))

private theorem verified0982_0013 : state0982_0013.Tested ledger0982 ranks0982 :=
  saved0982_0013.completes state0982_0013 (by decide +kernel)

theorem covered0982 : ledger0982.Certificate :=
  ledger0982.certificate_search ranks0982 checkedHeader0982 verified0982_0013

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0987 : ledger0987.sortedSlot ranks0987 0=true :=
  by decide +kernel

private theorem ordered_1_0987 : ledger0987.sortedSlot ranks0987 1=true :=
  by decide +kernel

private theorem ordered_2_0987 : ledger0987.sortedSlot ranks0987 2=true :=
  by decide +kernel

private theorem ordered_3_0987 : ledger0987.sortedSlot ranks0987 3=true :=
  by decide +kernel

private theorem ordered_4_0987 : ledger0987.sortedSlot ranks0987 4=true :=
  by decide +kernel

private theorem ordered_5_0987 : ledger0987.sortedSlot ranks0987 5=true :=
  by decide +kernel

private theorem ordered_6_0987 : ledger0987.sortedSlot ranks0987 6=true :=
  by decide +kernel

private theorem ordered_7_0987 : ledger0987.sortedSlot ranks0987 7=true :=
  by decide +kernel

private theorem names_0_0987 : ledger0987.coveredSlot ranks0987 0=true :=
  by decide +kernel

private theorem names_1_0987 : ledger0987.coveredSlot ranks0987 1=true :=
  by decide +kernel

private theorem names_2_0987 : ledger0987.coveredSlot ranks0987 2=true :=
  by decide +kernel

private theorem names_3_0987 : ledger0987.coveredSlot ranks0987 3=true :=
  by decide +kernel

private theorem names_4_0987 : ledger0987.coveredSlot ranks0987 4=true :=
  by decide +kernel

private theorem names_5_0987 : ledger0987.coveredSlot ranks0987 5=true :=
  by decide +kernel

private theorem names_6_0987 : ledger0987.coveredSlot ranks0987 6=true :=
  by decide +kernel

private theorem names_7_0987 : ledger0987.coveredSlot ranks0987 7=true :=
  by decide +kernel

private theorem checkedSlots0987 : ledger0987.slotChecks ranks0987=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0987.sortedSlot ranks0987 u && ledger0987.coveredSlot ranks0987 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0987,names_0_0987⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0987,names_1_0987⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0987,names_2_0987⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0987,names_3_0987⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0987,names_4_0987⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0987,names_5_0987⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0987,names_6_0987⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0987,names_7_0987⟩)

private theorem pair0_2_0987 : ledger0987.rawTestPair ranks0987 0 2=true :=
  by decide +kernel

private theorem pair0_3_0987 : ledger0987.rawTestPair ranks0987 0 3=true :=
  by decide +kernel

private theorem pairs0_0987 : (List.finRange 8).all (ledger0987.rawTestPair ranks0987 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0987.rawTestPair ranks0987 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0987 pair0_3_0987 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0987 : (List.finRange 8).all (ledger0987.rawTestPair ranks0987 1)=true :=
  by decide +kernel

private theorem pairs2_0987 : (List.finRange 8).all (ledger0987.rawTestPair ranks0987 2)=true :=
  by decide +kernel

private theorem pairs3_0987 : (List.finRange 8).all (ledger0987.rawTestPair ranks0987 3)=true :=
  by decide +kernel

private theorem pairs4_0987 : (List.finRange 8).all (ledger0987.rawTestPair ranks0987 4)=true :=
  by decide +kernel

private theorem pairs5_0987 : (List.finRange 8).all (ledger0987.rawTestPair ranks0987 5)=true :=
  by decide +kernel

private theorem pairs6_0987 : (List.finRange 8).all (ledger0987.rawTestPair ranks0987 6)=true :=
  by decide +kernel

private theorem pairs7_0987 : (List.finRange 8).all (ledger0987.rawTestPair ranks0987 7)=true :=
  by decide +kernel

private theorem tail_0_0987 : ledger0987.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0987 : ledger0987.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0987 : ledger0987.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0987 : ledger0987.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0987 : ledger0987.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0987 : ledger0987.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0987 : ledger0987.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0987 : ledger0987.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0987 : ledger0987.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0987 : ledger0987.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0987 : ledger0987.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0987 : ledger0987.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0987 : ledger0987.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0987 : ledger0987.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0987 : ledger0987.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0987 : ledger0987.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0987 : ledger0987.searchHeader ranks0987=true :=
  ledger0987.header_of_parts ranks0987 checkedSlots0987
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0987.rawTestPair ranks0987 u)) pairs0_0987 pairs1_0987 pairs2_0987 pairs3_0987 pairs4_0987 pairs5_0987 pairs6_0987 pairs7_0987)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0987.tailWindow) tail_0_0987 tail_1_0987 tail_2_0987 tail_3_0987 tail_4_0987 tail_5_0987 tail_6_0987 tail_7_0987 tail_8_0987 tail_9_0987 tail_10_0987 tail_11_0987 tail_12_0987 tail_13_0987 tail_14_0987 tail_15_0987)

private def state0987_0000 : PriceSearch.SearchPosition := ⟨2,8,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,4),(7,0,3)],[0,2],1416364032⟩

private theorem verified0987_0000 : state0987_0000.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0001 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,4)],[0,2,7],1192230912⟩

private def saved0987_0001 : PriceSearch.Saved ledger0987 ranks0987 :=
  PriceSearch.Saved.insert state0987_0000 verified0987_0000 (
    PriceSearch.Saved.empty ledger0987 ranks0987)

private theorem verified0987_0001 : state0987_0001.Tested ledger0987 ranks0987 :=
  saved0987_0001.completes state0987_0001 (by decide +kernel)

private def state0987_0002 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(4,1,3),(5,0,4),(1,0,2)],[0,2,6,7],952369152⟩

private def saved0987_0002 : PriceSearch.Saved ledger0987 ranks0987 :=
  PriceSearch.Saved.insert state0987_0001 verified0987_0001 (
    PriceSearch.Saved.empty ledger0987 ranks0987)

private theorem verified0987_0002 : state0987_0002.Tested ledger0987 ranks0987 :=
  saved0987_0002.completes state0987_0002 (by decide +kernel)

private def state0987_0003 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(4,1,3),(5,0,4),(1,0,1)],[0,2,6,7],940572672⟩

private theorem verified0987_0003 : state0987_0003.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0004 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(4,1,3),(5,0,4),(1,0,8)],[0,2,6,7],916979712⟩

private theorem verified0987_0004 : state0987_0004.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0005 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(4,1,3),(5,0,4),(1,0,6)],[0,2,6,7],909115392⟩

private theorem verified0987_0005 : state0987_0005.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0006 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(4,1,3),(5,0,4),(1,0,7)],[0,2,6,7],909115392⟩

private theorem verified0987_0006 : state0987_0006.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0007 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,4)],[0,1,2,6,7],751828992⟩

private def saved0987_0007 : PriceSearch.Saved ledger0987 ranks0987 :=
  PriceSearch.Saved.insert state0987_0002 verified0987_0002 (
    PriceSearch.Saved.insert state0987_0003 verified0987_0003 (
    PriceSearch.Saved.insert state0987_0004 verified0987_0004 (
    PriceSearch.Saved.insert state0987_0005 verified0987_0005 (
    PriceSearch.Saved.insert state0987_0006 verified0987_0006 (
    PriceSearch.Saved.empty ledger0987 ranks0987)))))

private theorem verified0987_0007 : state0987_0007.Tested ledger0987 ranks0987 :=
  saved0987_0007.completes state0987_0007 (by decide +kernel)

private def state0987_0008 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(4,1,3),(5,0,8)],[0,1,2,6,7],700710912⟩

private theorem verified0987_0008 : state0987_0008.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0009 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,3)],[0,1,2,6,7],704643072⟩

private theorem verified0987_0009 : state0987_0009.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0010 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,6)],[0,1,2,6,7],692846592⟩

private theorem verified0987_0010 : state0987_0010.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0011 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,7)],[0,1,2,6,7],692846592⟩

private theorem verified0987_0011 : state0987_0011.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0012 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,5)],[0,1,2,6,7],688914432⟩

private theorem verified0987_0012 : state0987_0012.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0013 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,2)],[0,1,2,6,7],688914432⟩

private theorem verified0987_0013 : state0987_0013.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0014 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(4,1,3),(5,8,4)],[0,1,2,6,7],649592832⟩

private theorem verified0987_0014 : state0987_0014.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0015 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,4),(1,0,2)],[0,2,5,6,7],696778752⟩

private theorem verified0987_0015 : state0987_0015.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0016 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,4),(1,0,1)],[0,2,5,6,7],692846592⟩

private theorem verified0987_0016 : state0987_0016.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0017 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(4,1,8),(1,0,2)],[0,2,5,6,7],700710912⟩

private theorem verified0987_0017 : state0987_0017.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0018 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,2)],[0,1,2,5,6,7],472645632⟩

private theorem verified0987_0018 : state0987_0018.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0019 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,3)],[0,1,2,5,6,7],511967232⟩

private def saved0987_0019 : PriceSearch.Saved ledger0987 ranks0987 :=
  PriceSearch.Saved.insert state0987_0007 verified0987_0007 (
    PriceSearch.Saved.insert state0987_0008 verified0987_0008 (
    PriceSearch.Saved.insert state0987_0009 verified0987_0009 (
    PriceSearch.Saved.insert state0987_0010 verified0987_0010 (
    PriceSearch.Saved.insert state0987_0011 verified0987_0011 (
    PriceSearch.Saved.insert state0987_0012 verified0987_0012 (
    PriceSearch.Saved.insert state0987_0013 verified0987_0013 (
    PriceSearch.Saved.insert state0987_0014 verified0987_0014 (
    PriceSearch.Saved.empty ledger0987 ranks0987))))))))

private theorem verified0987_0019 : state0987_0019.Tested ledger0987 ranks0987 :=
  saved0987_0019.completes state0987_0019 (by decide +kernel)

private def state0987_0020 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,6)],[0,1,2,5,6,7],460849152⟩

private theorem verified0987_0020 : state0987_0020.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0021 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,7)],[0,1,2,5,6,7],460849152⟩

private theorem verified0987_0021 : state0987_0021.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0022 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,1,8)],[0,1,2,5,6,7],468713472⟩

private def saved0987_0022 : PriceSearch.Saved ledger0987 ranks0987 :=
  PriceSearch.Saved.insert state0987_0017 verified0987_0017 (
    PriceSearch.Saved.empty ledger0987 ranks0987)

private theorem verified0987_0022 : state0987_0022.Tested ledger0987 ranks0987 :=
  saved0987_0022.completes state0987_0022 (by decide +kernel)

private def state0987_0023 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,5)],[0,1,2,5,6,7],456916992⟩

private theorem verified0987_0023 : state0987_0023.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0024 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,0)],[0,1,2,5,6,7],452984832⟩

private theorem verified0987_0024 : state0987_0024.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0025 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,4)],[0,1,2,5,6,7],472645632⟩

private def saved0987_0025 : PriceSearch.Saved ledger0987 ranks0987 :=
  PriceSearch.Saved.insert state0987_0015 verified0987_0015 (
    PriceSearch.Saved.insert state0987_0016 verified0987_0016 (
    PriceSearch.Saved.empty ledger0987 ranks0987))

private theorem verified0987_0025 : state0987_0025.Tested ledger0987 ranks0987 :=
  saved0987_0025.completes state0987_0025 (by decide +kernel)

private def state0987_0026 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,8,3)],[0,1,2,5,6,7],411697152⟩

private theorem verified0987_0026 : state0987_0026.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0027 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,6,3)],[0,1,2,5,6,7],405798912⟩

private theorem verified0987_0027 : state0987_0027.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0028 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,7,3)],[0,1,2,5,6,7],405798912⟩

private theorem verified0987_0028 : state0987_0028.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0029 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,2,3)],[0,1,2,5,6,7],409731072⟩

private theorem verified0987_0029 : state0987_0029.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0030 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,5,3)],[0,1,2,5,6,7],394002432⟩

private theorem verified0987_0030 : state0987_0030.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0031 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,0,3)],[0,1,2,5,6,7],386138112⟩

private theorem verified0987_0031 : state0987_0031.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0032 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,4,3)],[0,1,2,5,6,7],386138112⟩

private theorem verified0987_0032 : state0987_0032.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0033 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,1)],[0,1,2,4,5,6,7],272105472⟩

private def saved0987_0033 : PriceSearch.Saved ledger0987 ranks0987 :=
  PriceSearch.Saved.insert state0987_0018 verified0987_0018 (
    PriceSearch.Saved.insert state0987_0019 verified0987_0019 (
    PriceSearch.Saved.insert state0987_0020 verified0987_0020 (
    PriceSearch.Saved.insert state0987_0021 verified0987_0021 (
    PriceSearch.Saved.insert state0987_0022 verified0987_0022 (
    PriceSearch.Saved.insert state0987_0023 verified0987_0023 (
    PriceSearch.Saved.insert state0987_0024 verified0987_0024 (
    PriceSearch.Saved.insert state0987_0025 verified0987_0025 (
    PriceSearch.Saved.insert state0987_0026 verified0987_0026 (
    PriceSearch.Saved.insert state0987_0027 verified0987_0027 (
    PriceSearch.Saved.insert state0987_0028 verified0987_0028 (
    PriceSearch.Saved.insert state0987_0029 verified0987_0029 (
    PriceSearch.Saved.insert state0987_0030 verified0987_0030 (
    PriceSearch.Saved.insert state0987_0031 verified0987_0031 (
    PriceSearch.Saved.insert state0987_0032 verified0987_0032 (
    PriceSearch.Saved.empty ledger0987 ranks0987)))))))))))))))

private theorem verified0987_0033 : state0987_0033.Tested ledger0987 ranks0987 :=
  saved0987_0033.completes state0987_0033 (by decide +kernel)

private def state0987_0034 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,2)],[0,1,2,4,5,6,7],197394432⟩

private theorem verified0987_0034 : state0987_0034.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0035 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,8)],[0,1,2,4,5,6,7],181665792⟩

private theorem verified0987_0035 : state0987_0035.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0036 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,4)],[0,1,2,4,5,6,7],181665792⟩

private theorem verified0987_0036 : state0987_0036.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0037 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,5)],[0,1,2,4,5,6,7],173801472⟩

private theorem verified0987_0037 : state0987_0037.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0038 : PriceSearch.SearchPosition := ⟨7,9,[(3,8,1)],[0,1,2,4,5,6,7],162004992⟩

private theorem verified0987_0038 : state0987_0038.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0039 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,3)],[0,1,2,4,5,6,7],181665792⟩

private theorem verified0987_0039 : state0987_0039.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0040 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,6)],[0,1,2,4,5,6,7],173801472⟩

private theorem verified0987_0040 : state0987_0040.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0041 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,7)],[0,1,2,4,5,6,7],173801472⟩

private theorem verified0987_0041 : state0987_0041.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0042 : PriceSearch.SearchPosition := ⟨7,8,[(3,3,1)],[0,1,2,4,5,6,7],162004992⟩

private theorem verified0987_0042 : state0987_0042.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0043 : PriceSearch.SearchPosition := ⟨7,8,[(3,2,1)],[0,1,2,4,5,6,7],162004992⟩

private theorem verified0987_0043 : state0987_0043.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0044 : PriceSearch.SearchPosition := ⟨7,8,[(3,4,1)],[0,1,2,4,5,6,7],162004992⟩

private theorem verified0987_0044 : state0987_0044.Tested ledger0987 ranks0987 :=
  by decide +kernel

private def state0987_0045 : PriceSearch.SearchPosition := ledger0987.rootPosition

private def saved0987_0045 : PriceSearch.Saved ledger0987 ranks0987 :=
  PriceSearch.Saved.insert state0987_0033 verified0987_0033 (
    PriceSearch.Saved.insert state0987_0034 verified0987_0034 (
    PriceSearch.Saved.insert state0987_0035 verified0987_0035 (
    PriceSearch.Saved.insert state0987_0036 verified0987_0036 (
    PriceSearch.Saved.insert state0987_0037 verified0987_0037 (
    PriceSearch.Saved.insert state0987_0038 verified0987_0038 (
    PriceSearch.Saved.insert state0987_0039 verified0987_0039 (
    PriceSearch.Saved.insert state0987_0040 verified0987_0040 (
    PriceSearch.Saved.insert state0987_0041 verified0987_0041 (
    PriceSearch.Saved.insert state0987_0042 verified0987_0042 (
    PriceSearch.Saved.insert state0987_0043 verified0987_0043 (
    PriceSearch.Saved.insert state0987_0044 verified0987_0044 (
    PriceSearch.Saved.empty ledger0987 ranks0987))))))))))))

private theorem verified0987_0045 : state0987_0045.Tested ledger0987 ranks0987 :=
  saved0987_0045.completes state0987_0045 (by decide +kernel)

theorem covered0987 : ledger0987.Certificate :=
  ledger0987.certificate_search ranks0987 checkedHeader0987 verified0987_0045

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0989 : ledger0989.sortedSlot ranks0989 0=true :=
  by decide +kernel

private theorem ordered_1_0989 : ledger0989.sortedSlot ranks0989 1=true :=
  by decide +kernel

private theorem ordered_2_0989 : ledger0989.sortedSlot ranks0989 2=true :=
  by decide +kernel

private theorem ordered_3_0989 : ledger0989.sortedSlot ranks0989 3=true :=
  by decide +kernel

private theorem ordered_4_0989 : ledger0989.sortedSlot ranks0989 4=true :=
  by decide +kernel

private theorem ordered_5_0989 : ledger0989.sortedSlot ranks0989 5=true :=
  by decide +kernel

private theorem ordered_6_0989 : ledger0989.sortedSlot ranks0989 6=true :=
  by decide +kernel

private theorem ordered_7_0989 : ledger0989.sortedSlot ranks0989 7=true :=
  by decide +kernel

private theorem names_0_0989 : ledger0989.coveredSlot ranks0989 0=true :=
  by decide +kernel

private theorem names_1_0989 : ledger0989.coveredSlot ranks0989 1=true :=
  by decide +kernel

private theorem names_2_0989 : ledger0989.coveredSlot ranks0989 2=true :=
  by decide +kernel

private theorem names_3_0989 : ledger0989.coveredSlot ranks0989 3=true :=
  by decide +kernel

private theorem names_4_0989 : ledger0989.coveredSlot ranks0989 4=true :=
  by decide +kernel

private theorem names_5_0989 : ledger0989.coveredSlot ranks0989 5=true :=
  by decide +kernel

private theorem names_6_0989 : ledger0989.coveredSlot ranks0989 6=true :=
  by decide +kernel

private theorem names_7_0989 : ledger0989.coveredSlot ranks0989 7=true :=
  by decide +kernel

private theorem checkedSlots0989 : ledger0989.slotChecks ranks0989=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0989.sortedSlot ranks0989 u && ledger0989.coveredSlot ranks0989 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0989,names_0_0989⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0989,names_1_0989⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0989,names_2_0989⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0989,names_3_0989⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0989,names_4_0989⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0989,names_5_0989⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0989,names_6_0989⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0989,names_7_0989⟩)

private theorem pair0_2_0989 : ledger0989.rawTestPair ranks0989 0 2=true :=
  by decide +kernel

private theorem pairs0_0989 : (List.finRange 8).all (ledger0989.rawTestPair ranks0989 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0989.rawTestPair ranks0989 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0989 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0989 : (List.finRange 8).all (ledger0989.rawTestPair ranks0989 1)=true :=
  by decide +kernel

private theorem pairs2_0989 : (List.finRange 8).all (ledger0989.rawTestPair ranks0989 2)=true :=
  by decide +kernel

private theorem pairs3_0989 : (List.finRange 8).all (ledger0989.rawTestPair ranks0989 3)=true :=
  by decide +kernel

private theorem pairs4_0989 : (List.finRange 8).all (ledger0989.rawTestPair ranks0989 4)=true :=
  by decide +kernel

private theorem pairs5_0989 : (List.finRange 8).all (ledger0989.rawTestPair ranks0989 5)=true :=
  by decide +kernel

private theorem pairs6_0989 : (List.finRange 8).all (ledger0989.rawTestPair ranks0989 6)=true :=
  by decide +kernel

private theorem pairs7_0989 : (List.finRange 8).all (ledger0989.rawTestPair ranks0989 7)=true :=
  by decide +kernel

private theorem tail_0_0989 : ledger0989.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0989 : ledger0989.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0989 : ledger0989.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0989 : ledger0989.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0989 : ledger0989.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0989 : ledger0989.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0989 : ledger0989.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0989 : ledger0989.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0989 : ledger0989.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0989 : ledger0989.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0989 : ledger0989.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0989 : ledger0989.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0989 : ledger0989.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0989 : ledger0989.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0989 : ledger0989.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0989 : ledger0989.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0989 : ledger0989.searchHeader ranks0989=true :=
  ledger0989.header_of_parts ranks0989 checkedSlots0989
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0989.rawTestPair ranks0989 u)) pairs0_0989 pairs1_0989 pairs2_0989 pairs3_0989 pairs4_0989 pairs5_0989 pairs6_0989 pairs7_0989)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0989.tailWindow) tail_0_0989 tail_1_0989 tail_2_0989 tail_3_0989 tail_4_0989 tail_5_0989 tail_6_0989 tail_7_0989 tail_8_0989 tail_9_0989 tail_10_0989 tail_11_0989 tail_12_0989 tail_13_0989 tail_14_0989 tail_15_0989)

private def state0989_0000 : PriceSearch.SearchPosition := ⟨4,10,[(4,1,3),(5,0,4),(6,1,4),(7,0,3)],[0,1,2,3],917766144⟩

private theorem verified0989_0000 : state0989_0000.Tested ledger0989 ranks0989 :=
  by decide +kernel

private def state0989_0001 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,3),(5,0,3)],[0,1,2,3,6,7],449052672⟩

private theorem verified0989_0001 : state0989_0001.Tested ledger0989 ranks0989 :=
  by decide +kernel

private def state0989_0002 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,3),(5,0,4)],[0,1,2,3,6,7],462815232⟩

private def saved0989_0002 : PriceSearch.Saved ledger0989 ranks0989 :=
  PriceSearch.Saved.insert state0989_0000 verified0989_0000 (
    PriceSearch.Saved.empty ledger0989 ranks0989)

private theorem verified0989_0002 : state0989_0002.Tested ledger0989 ranks0989 :=
  saved0989_0002.completes state0989_0002 (by decide +kernel)

private def state0989_0003 : PriceSearch.SearchPosition := ⟨2,10,[(4,1,4),(5,0,3),(6,1,3),(7,0,4),(1,0,1),(3,0,2)],[0,2],1363869696⟩

private theorem verified0989_0003 : state0989_0003.Tested ledger0989 ranks0989 :=
  by decide +kernel

private def state0989_0004 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,4),(5,0,3),(6,1,3)],[0,1,2,3,7],696582144⟩

private def saved0989_0004 : PriceSearch.Saved ledger0989 ranks0989 :=
  PriceSearch.Saved.insert state0989_0003 verified0989_0003 (
    PriceSearch.Saved.empty ledger0989 ranks0989)

private theorem verified0989_0004 : state0989_0004.Tested ledger0989 ranks0989 :=
  saved0989_0004.completes state0989_0004 (by decide +kernel)

private def state0989_0005 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,4),(5,0,4)],[0,1,2,3,6,7],449052672⟩

private theorem verified0989_0005 : state0989_0005.Tested ledger0989 ranks0989 :=
  by decide +kernel

private def state0989_0006 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,4),(5,0,3)],[0,1,2,3,6,7],462815232⟩

private def saved0989_0006 : PriceSearch.Saved ledger0989 ranks0989 :=
  PriceSearch.Saved.insert state0989_0004 verified0989_0004 (
    PriceSearch.Saved.empty ledger0989 ranks0989)

private theorem verified0989_0006 : state0989_0006.Tested ledger0989 ranks0989 :=
  saved0989_0006.completes state0989_0006 (by decide +kernel)

private def state0989_0007 : PriceSearch.SearchPosition := ⟨7,10,[(4,1,4)],[0,1,2,3,5,6,7],237699072⟩

private def saved0989_0007 : PriceSearch.Saved ledger0989 ranks0989 :=
  PriceSearch.Saved.insert state0989_0005 verified0989_0005 (
    PriceSearch.Saved.insert state0989_0006 verified0989_0006 (
    PriceSearch.Saved.empty ledger0989 ranks0989))

private theorem verified0989_0007 : state0989_0007.Tested ledger0989 ranks0989 :=
  saved0989_0007.completes state0989_0007 (by decide +kernel)

private def state0989_0008 : PriceSearch.SearchPosition := ⟨7,10,[(4,1,3)],[0,1,2,3,5,6,7],237699072⟩

private def saved0989_0008 : PriceSearch.Saved ledger0989 ranks0989 :=
  PriceSearch.Saved.insert state0989_0001 verified0989_0001 (
    PriceSearch.Saved.insert state0989_0002 verified0989_0002 (
    PriceSearch.Saved.empty ledger0989 ranks0989))

private theorem verified0989_0008 : state0989_0008.Tested ledger0989 ranks0989 :=
  saved0989_0008.completes state0989_0008 (by decide +kernel)

private def state0989_0009 : PriceSearch.SearchPosition := ⟨7,10,[(4,1,2)],[0,1,2,3,5,6,7],227868672⟩

private theorem verified0989_0009 : state0989_0009.Tested ledger0989 ranks0989 :=
  by decide +kernel

private def state0989_0010 : PriceSearch.SearchPosition := ⟨7,11,[(4,1,10)],[0,1,2,3,5,6,7],213123072⟩

private theorem verified0989_0010 : state0989_0010.Tested ledger0989 ranks0989 :=
  by decide +kernel

private def state0989_0011 : PriceSearch.SearchPosition := ledger0989.rootPosition

private def saved0989_0011 : PriceSearch.Saved ledger0989 ranks0989 :=
  PriceSearch.Saved.insert state0989_0007 verified0989_0007 (
    PriceSearch.Saved.insert state0989_0008 verified0989_0008 (
    PriceSearch.Saved.insert state0989_0009 verified0989_0009 (
    PriceSearch.Saved.insert state0989_0010 verified0989_0010 (
    PriceSearch.Saved.empty ledger0989 ranks0989))))

private theorem verified0989_0011 : state0989_0011.Tested ledger0989 ranks0989 :=
  saved0989_0011.completes state0989_0011 (by decide +kernel)

theorem covered0989 : ledger0989.Certificate :=
  ledger0989.certificate_search ranks0989 checkedHeader0989 verified0989_0011

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0992 : ledger0992.sortedSlot ranks0992 0=true :=
  by decide +kernel

private theorem ordered_1_0992 : ledger0992.sortedSlot ranks0992 1=true :=
  by decide +kernel

private theorem ordered_2_0992 : ledger0992.sortedSlot ranks0992 2=true :=
  by decide +kernel

private theorem ordered_3_0992 : ledger0992.sortedSlot ranks0992 3=true :=
  by decide +kernel

private theorem ordered_4_0992 : ledger0992.sortedSlot ranks0992 4=true :=
  by decide +kernel

private theorem ordered_5_0992 : ledger0992.sortedSlot ranks0992 5=true :=
  by decide +kernel

private theorem ordered_6_0992 : ledger0992.sortedSlot ranks0992 6=true :=
  by decide +kernel

private theorem ordered_7_0992 : ledger0992.sortedSlot ranks0992 7=true :=
  by decide +kernel

private theorem names_0_0992 : ledger0992.coveredSlot ranks0992 0=true :=
  by decide +kernel

private theorem names_1_0992 : ledger0992.coveredSlot ranks0992 1=true :=
  by decide +kernel

private theorem names_2_0992 : ledger0992.coveredSlot ranks0992 2=true :=
  by decide +kernel

private theorem names_3_0992 : ledger0992.coveredSlot ranks0992 3=true :=
  by decide +kernel

private theorem names_4_0992 : ledger0992.coveredSlot ranks0992 4=true :=
  by decide +kernel

private theorem names_5_0992 : ledger0992.coveredSlot ranks0992 5=true :=
  by decide +kernel

private theorem names_6_0992 : ledger0992.coveredSlot ranks0992 6=true :=
  by decide +kernel

private theorem names_7_0992 : ledger0992.coveredSlot ranks0992 7=true :=
  by decide +kernel

private theorem checkedSlots0992 : ledger0992.slotChecks ranks0992=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0992.sortedSlot ranks0992 u && ledger0992.coveredSlot ranks0992 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0992,names_0_0992⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0992,names_1_0992⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0992,names_2_0992⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0992,names_3_0992⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0992,names_4_0992⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0992,names_5_0992⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0992,names_6_0992⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0992,names_7_0992⟩)

private theorem pair0_2_0992 : ledger0992.rawTestPair ranks0992 0 2=true :=
  by decide +kernel

private theorem pair0_3_0992 : ledger0992.rawTestPair ranks0992 0 3=true :=
  by decide +kernel

private theorem pair0_4_0992 : ledger0992.rawTestPair ranks0992 0 4=true :=
  by decide +kernel

private theorem pair0_6_0992 : ledger0992.rawTestPair ranks0992 0 6=true :=
  by decide +kernel

private theorem pair0_7_0992 : ledger0992.rawTestPair ranks0992 0 7=true :=
  by decide +kernel

private theorem pairs0_0992 : (List.finRange 8).all (ledger0992.rawTestPair ranks0992 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0992.rawTestPair ranks0992 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0992 pair0_3_0992 pair0_4_0992 (by decide +kernel) pair0_6_0992 pair0_7_0992

private theorem pairs1_0992 : (List.finRange 8).all (ledger0992.rawTestPair ranks0992 1)=true :=
  by decide +kernel

private theorem pairs2_0992 : (List.finRange 8).all (ledger0992.rawTestPair ranks0992 2)=true :=
  by decide +kernel

private theorem pairs3_0992 : (List.finRange 8).all (ledger0992.rawTestPair ranks0992 3)=true :=
  by decide +kernel

private theorem pairs4_0992 : (List.finRange 8).all (ledger0992.rawTestPair ranks0992 4)=true :=
  by decide +kernel

private theorem pairs5_0992 : (List.finRange 8).all (ledger0992.rawTestPair ranks0992 5)=true :=
  by decide +kernel

private theorem pairs6_0992 : (List.finRange 8).all (ledger0992.rawTestPair ranks0992 6)=true :=
  by decide +kernel

private theorem pairs7_0992 : (List.finRange 8).all (ledger0992.rawTestPair ranks0992 7)=true :=
  by decide +kernel

private theorem tail_0_0992 : ledger0992.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0992 : ledger0992.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0992 : ledger0992.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0992 : ledger0992.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0992 : ledger0992.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0992 : ledger0992.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0992 : ledger0992.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0992 : ledger0992.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0992 : ledger0992.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0992 : ledger0992.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0992 : ledger0992.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0992 : ledger0992.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0992 : ledger0992.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0992 : ledger0992.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0992 : ledger0992.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0992 : ledger0992.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0992 : ledger0992.searchHeader ranks0992=true :=
  ledger0992.header_of_parts ranks0992 checkedSlots0992
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0992.rawTestPair ranks0992 u)) pairs0_0992 pairs1_0992 pairs2_0992 pairs3_0992 pairs4_0992 pairs5_0992 pairs6_0992 pairs7_0992)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0992.tailWindow) tail_0_0992 tail_1_0992 tail_2_0992 tail_3_0992 tail_4_0992 tail_5_0992 tail_6_0992 tail_7_0992 tail_8_0992 tail_9_0992 tail_10_0992 tail_11_0992 tail_12_0992 tail_13_0992 tail_14_0992 tail_15_0992)

private def state0992_0000 : PriceSearch.SearchPosition := ⟨2,8,[(3,0,1),(7,0,3),(2,1,2),(4,1,3),(1,0,2),(5,0,4)],[0,6],1392771072⟩

private theorem verified0992_0000 : state0992_0000.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0001 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(7,0,3),(2,1,2),(4,1,3),(1,0,2),(5,0,8)],[0,6],1361313792⟩

private theorem verified0992_0001 : state0992_0001.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0002 : PriceSearch.SearchPosition := ⟨2,8,[(3,0,1),(7,0,3),(2,1,2),(4,1,3),(1,0,2),(5,0,1)],[0,6],1362100224⟩

private theorem verified0992_0002 : state0992_0002.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0003 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(7,0,3),(2,1,2),(4,1,3),(1,0,2)],[0,5,6],1207959552⟩

private def saved0992_0003 : PriceSearch.Saved ledger0992 ranks0992 :=
  PriceSearch.Saved.insert state0992_0000 verified0992_0000 (
    PriceSearch.Saved.insert state0992_0001 verified0992_0001 (
    PriceSearch.Saved.insert state0992_0002 verified0992_0002 (
    PriceSearch.Saved.empty ledger0992 ranks0992)))

private theorem verified0992_0003 : state0992_0003.Tested ledger0992 ranks0992 :=
  saved0992_0003.completes state0992_0003 (by decide +kernel)

private def state0992_0004 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(7,0,3),(2,1,2),(4,1,3),(1,0,8)],[0,5,6],1123418112⟩

private theorem verified0992_0004 : state0992_0004.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0005 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(7,0,3),(2,1,2),(4,1,3),(1,0,3)],[0,5,6],1125384192⟩

private theorem verified0992_0005 : state0992_0005.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0006 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(7,0,3),(2,1,2),(4,1,3),(1,0,6)],[0,5,6],1117519872⟩

private theorem verified0992_0006 : state0992_0006.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0007 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(7,0,3),(2,1,2),(4,1,3),(1,0,7)],[0,5,6],1117519872⟩

private theorem verified0992_0007 : state0992_0007.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0008 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(7,0,3),(2,1,2),(4,1,3)],[0,1,5,6],968097792⟩

private def saved0992_0008 : PriceSearch.Saved ledger0992 ranks0992 :=
  PriceSearch.Saved.insert state0992_0003 verified0992_0003 (
    PriceSearch.Saved.insert state0992_0004 verified0992_0004 (
    PriceSearch.Saved.insert state0992_0005 verified0992_0005 (
    PriceSearch.Saved.insert state0992_0006 verified0992_0006 (
    PriceSearch.Saved.insert state0992_0007 verified0992_0007 (
    PriceSearch.Saved.empty ledger0992 ranks0992)))))

private theorem verified0992_0008 : state0992_0008.Tested ledger0992 ranks0992 :=
  saved0992_0008.completes state0992_0008 (by decide +kernel)

private def state0992_0009 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(7,0,3),(2,1,2),(4,1,8)],[0,1,5,6],893386752⟩

private theorem verified0992_0009 : state0992_0009.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0010 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(7,0,3),(2,1,2),(4,1,2)],[0,1,5,6],889454592⟩

private theorem verified0992_0010 : state0992_0010.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0011 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(7,0,3),(2,1,2),(4,1,6)],[0,1,5,6],883556352⟩

private theorem verified0992_0011 : state0992_0011.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0012 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(7,0,3),(2,1,2),(4,1,7)],[0,1,5,6],883556352⟩

private theorem verified0992_0012 : state0992_0012.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0013 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(7,0,3),(2,1,2),(4,1,4)],[0,1,5,6],893386752⟩

private theorem verified0992_0013 : state0992_0013.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0014 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(7,0,3),(2,1,2),(4,1,5)],[0,1,5,6],883556352⟩

private theorem verified0992_0014 : state0992_0014.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0015 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,3),(2,1,2)],[0,1,4,5,6],728236032⟩

private def saved0992_0015 : PriceSearch.Saved ledger0992 ranks0992 :=
  PriceSearch.Saved.insert state0992_0008 verified0992_0008 (
    PriceSearch.Saved.insert state0992_0009 verified0992_0009 (
    PriceSearch.Saved.insert state0992_0010 verified0992_0010 (
    PriceSearch.Saved.insert state0992_0011 verified0992_0011 (
    PriceSearch.Saved.insert state0992_0012 verified0992_0012 (
    PriceSearch.Saved.insert state0992_0013 verified0992_0013 (
    PriceSearch.Saved.insert state0992_0014 verified0992_0014 (
    PriceSearch.Saved.empty ledger0992 ranks0992)))))))

private theorem verified0992_0015 : state0992_0015.Tested ledger0992 ranks0992 :=
  saved0992_0015.completes state0992_0015 (by decide +kernel)

private def state0992_0016 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,3),(2,1,8)],[0,1,4,5,6],661389312⟩

private theorem verified0992_0016 : state0992_0016.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0017 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,3),(2,1,3)],[0,1,4,5,6],649592832⟩

private theorem verified0992_0017 : state0992_0017.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0018 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,3),(2,1,7)],[0,1,4,5,6],653524992⟩

private theorem verified0992_0018 : state0992_0018.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0019 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,3),(2,1,6)],[0,1,4,5,6],653524992⟩

private theorem verified0992_0019 : state0992_0019.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0020 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,3),(2,1,5)],[0,1,4,5,6],649592832⟩

private theorem verified0992_0020 : state0992_0020.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0021 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,3),(2,1,4)],[0,1,4,5,6],657457152⟩

private theorem verified0992_0021 : state0992_0021.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0022 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,3),(2,1,0)],[0,1,4,5,6],653524992⟩

private theorem verified0992_0022 : state0992_0022.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0023 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,3),(2,0,2)],[0,1,4,5,6],610271232⟩

private theorem verified0992_0023 : state0992_0023.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0024 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,3),(2,8,2)],[0,1,4,5,6],624033792⟩

private theorem verified0992_0024 : state0992_0024.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0025 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,3),(2,4,2)],[0,1,4,5,6],629932032⟩

private theorem verified0992_0025 : state0992_0025.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0026 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,3),(2,7,2)],[0,1,4,5,6],622067712⟩

private theorem verified0992_0026 : state0992_0026.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0027 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,3),(2,6,2)],[0,1,4,5,6],618135552⟩

private theorem verified0992_0027 : state0992_0027.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0028 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,2),(4,1,3)],[0,1,2,5,6],688914432⟩

private theorem verified0992_0028 : state0992_0028.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0029 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,2),(4,1,2)],[0,1,2,5,6],673185792⟩

private theorem verified0992_0029 : state0992_0029.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0030 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,4),(4,1,3)],[0,1,2,5,6],688914432⟩

private theorem verified0992_0030 : state0992_0030.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0031 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,4),(4,1,2)],[0,1,2,5,6],653524992⟩

private theorem verified0992_0031 : state0992_0031.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0032 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(7,0,8),(1,0,2),(4,1,3)],[0,2,5,6],903217152⟩

private theorem verified0992_0032 : state0992_0032.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0033 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,8),(1,0,2)],[0,2,4,5,6],683016192⟩

private def saved0992_0033 : PriceSearch.Saved ledger0992 ranks0992 :=
  PriceSearch.Saved.insert state0992_0032 verified0992_0032 (
    PriceSearch.Saved.empty ledger0992 ranks0992)

private theorem verified0992_0033 : state0992_0033.Tested ledger0992 ranks0992 :=
  saved0992_0033.completes state0992_0033 (by decide +kernel)

private def state0992_0034 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(7,0,8),(1,0,9)],[0,2,4,5,6],629932032⟩

private theorem verified0992_0034 : state0992_0034.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0035 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,8),(1,0,1)],[0,2,4,5,6],647626752⟩

private theorem verified0992_0035 : state0992_0035.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0036 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,8),(1,0,4)],[0,2,4,5,6],618135552⟩

private theorem verified0992_0036 : state0992_0036.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0037 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,8),(1,0,3)],[0,2,4,5,6],639762432⟩

private theorem verified0992_0037 : state0992_0037.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0038 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,5),(4,1,3)],[0,1,2,5,6],673185792⟩

private theorem verified0992_0038 : state0992_0038.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0039 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,6),(4,1,3)],[0,1,2,5,6],673185792⟩

private theorem verified0992_0039 : state0992_0039.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0040 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,7),(4,1,3)],[0,1,2,5,6],673185792⟩

private theorem verified0992_0040 : state0992_0040.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0041 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,0,3)],[0,1,2,4,5,6],504102912⟩

private def saved0992_0041 : PriceSearch.Saved ledger0992 ranks0992 :=
  PriceSearch.Saved.insert state0992_0015 verified0992_0015 (
    PriceSearch.Saved.insert state0992_0016 verified0992_0016 (
    PriceSearch.Saved.insert state0992_0017 verified0992_0017 (
    PriceSearch.Saved.insert state0992_0018 verified0992_0018 (
    PriceSearch.Saved.insert state0992_0019 verified0992_0019 (
    PriceSearch.Saved.insert state0992_0020 verified0992_0020 (
    PriceSearch.Saved.insert state0992_0021 verified0992_0021 (
    PriceSearch.Saved.insert state0992_0022 verified0992_0022 (
    PriceSearch.Saved.insert state0992_0023 verified0992_0023 (
    PriceSearch.Saved.insert state0992_0024 verified0992_0024 (
    PriceSearch.Saved.insert state0992_0025 verified0992_0025 (
    PriceSearch.Saved.insert state0992_0026 verified0992_0026 (
    PriceSearch.Saved.insert state0992_0027 verified0992_0027 (
    PriceSearch.Saved.empty ledger0992 ranks0992)))))))))))))

private theorem verified0992_0041 : state0992_0041.Tested ledger0992 ranks0992 :=
  saved0992_0041.completes state0992_0041 (by decide +kernel)

private def state0992_0042 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,0,8)],[0,1,2,4,5,6],458883072⟩

private def saved0992_0042 : PriceSearch.Saved ledger0992 ranks0992 :=
  PriceSearch.Saved.insert state0992_0033 verified0992_0033 (
    PriceSearch.Saved.insert state0992_0034 verified0992_0034 (
    PriceSearch.Saved.insert state0992_0035 verified0992_0035 (
    PriceSearch.Saved.insert state0992_0036 verified0992_0036 (
    PriceSearch.Saved.insert state0992_0037 verified0992_0037 (
    PriceSearch.Saved.empty ledger0992 ranks0992)))))

private theorem verified0992_0042 : state0992_0042.Tested ledger0992 ranks0992 :=
  saved0992_0042.completes state0992_0042 (by decide +kernel)

private def state0992_0043 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,0,4)],[0,1,2,4,5,6],464781312⟩

private def saved0992_0043 : PriceSearch.Saved ledger0992 ranks0992 :=
  PriceSearch.Saved.insert state0992_0030 verified0992_0030 (
    PriceSearch.Saved.insert state0992_0031 verified0992_0031 (
    PriceSearch.Saved.empty ledger0992 ranks0992))

private theorem verified0992_0043 : state0992_0043.Tested ledger0992 ranks0992 :=
  saved0992_0043.completes state0992_0043 (by decide +kernel)

private def state0992_0044 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,0,2)],[0,1,2,4,5,6],464781312⟩

private def saved0992_0044 : PriceSearch.Saved ledger0992 ranks0992 :=
  PriceSearch.Saved.insert state0992_0028 verified0992_0028 (
    PriceSearch.Saved.insert state0992_0029 verified0992_0029 (
    PriceSearch.Saved.empty ledger0992 ranks0992))

private theorem verified0992_0044 : state0992_0044.Tested ledger0992 ranks0992 :=
  saved0992_0044.completes state0992_0044 (by decide +kernel)

private def state0992_0045 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,0,6)],[0,1,2,4,5,6],449052672⟩

private def saved0992_0045 : PriceSearch.Saved ledger0992 ranks0992 :=
  PriceSearch.Saved.insert state0992_0039 verified0992_0039 (
    PriceSearch.Saved.empty ledger0992 ranks0992)

private theorem verified0992_0045 : state0992_0045.Tested ledger0992 ranks0992 :=
  saved0992_0045.completes state0992_0045 (by decide +kernel)

private def state0992_0046 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,0,7)],[0,1,2,4,5,6],449052672⟩

private def saved0992_0046 : PriceSearch.Saved ledger0992 ranks0992 :=
  PriceSearch.Saved.insert state0992_0040 verified0992_0040 (
    PriceSearch.Saved.empty ledger0992 ranks0992)

private theorem verified0992_0046 : state0992_0046.Tested ledger0992 ranks0992 :=
  saved0992_0046.completes state0992_0046 (by decide +kernel)

private def state0992_0047 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,0,5)],[0,1,2,4,5,6],449052672⟩

private def saved0992_0047 : PriceSearch.Saved ledger0992 ranks0992 :=
  PriceSearch.Saved.insert state0992_0038 verified0992_0038 (
    PriceSearch.Saved.empty ledger0992 ranks0992)

private theorem verified0992_0047 : state0992_0047.Tested ledger0992 ranks0992 :=
  saved0992_0047.completes state0992_0047 (by decide +kernel)

private def state0992_0048 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,0,1)],[0,1,2,4,5,6],429391872⟩

private theorem verified0992_0048 : state0992_0048.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0049 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,8,3)],[0,1,2,4,5,6],397934592⟩

private theorem verified0992_0049 : state0992_0049.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0050 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,4,3)],[0,1,2,4,5,6],386138112⟩

private theorem verified0992_0050 : state0992_0050.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0051 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,5,3)],[0,1,2,4,5,6],386138112⟩

private theorem verified0992_0051 : state0992_0051.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0052 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,6,3)],[0,1,2,4,5,6],386138112⟩

private theorem verified0992_0052 : state0992_0052.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0053 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,1,3)],[0,1,2,4,5,6],386138112⟩

private theorem verified0992_0053 : state0992_0053.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0054 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,7,3)],[0,1,2,4,5,6],390070272⟩

private theorem verified0992_0054 : state0992_0054.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0055 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,2,3)],[0,1,2,4,5,6],386138112⟩

private theorem verified0992_0055 : state0992_0055.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0056 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,4,2)],[0,1,2,4,5,6],346816512⟩

private theorem verified0992_0056 : state0992_0056.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0057 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,2,4)],[0,1,2,4,5,6],346816512⟩

private theorem verified0992_0057 : state0992_0057.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0058 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,2,8)],[0,1,2,4,5,6],331087872⟩

private theorem verified0992_0058 : state0992_0058.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0059 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,2,6)],[0,1,2,4,5,6],335020032⟩

private theorem verified0992_0059 : state0992_0059.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0060 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,8,1)],[0,1,2,4,5,6],338952192⟩

private theorem verified0992_0060 : state0992_0060.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0061 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,8,2)],[0,1,2,4,5,6],344850432⟩

private theorem verified0992_0061 : state0992_0061.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0062 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,8,4)],[0,1,2,4,5,6],344850432⟩

private theorem verified0992_0062 : state0992_0062.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0063 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,8,5)],[0,1,2,4,5,6],342884352⟩

private theorem verified0992_0063 : state0992_0063.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0064 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,4),(4,1,2)],[0,1,2,5,6,7],437256192⟩

private theorem verified0992_0064 : state0992_0064.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0065 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,1)],[0,1,2,4,5,6,7],272105472⟩

private def saved0992_0065 : PriceSearch.Saved ledger0992 ranks0992 :=
  PriceSearch.Saved.insert state0992_0041 verified0992_0041 (
    PriceSearch.Saved.insert state0992_0042 verified0992_0042 (
    PriceSearch.Saved.insert state0992_0043 verified0992_0043 (
    PriceSearch.Saved.insert state0992_0044 verified0992_0044 (
    PriceSearch.Saved.insert state0992_0045 verified0992_0045 (
    PriceSearch.Saved.insert state0992_0046 verified0992_0046 (
    PriceSearch.Saved.insert state0992_0047 verified0992_0047 (
    PriceSearch.Saved.insert state0992_0048 verified0992_0048 (
    PriceSearch.Saved.insert state0992_0049 verified0992_0049 (
    PriceSearch.Saved.insert state0992_0050 verified0992_0050 (
    PriceSearch.Saved.insert state0992_0051 verified0992_0051 (
    PriceSearch.Saved.insert state0992_0052 verified0992_0052 (
    PriceSearch.Saved.insert state0992_0053 verified0992_0053 (
    PriceSearch.Saved.insert state0992_0054 verified0992_0054 (
    PriceSearch.Saved.insert state0992_0055 verified0992_0055 (
    PriceSearch.Saved.insert state0992_0056 verified0992_0056 (
    PriceSearch.Saved.insert state0992_0057 verified0992_0057 (
    PriceSearch.Saved.insert state0992_0058 verified0992_0058 (
    PriceSearch.Saved.insert state0992_0059 verified0992_0059 (
    PriceSearch.Saved.insert state0992_0060 verified0992_0060 (
    PriceSearch.Saved.insert state0992_0061 verified0992_0061 (
    PriceSearch.Saved.insert state0992_0062 verified0992_0062 (
    PriceSearch.Saved.insert state0992_0063 verified0992_0063 (
    PriceSearch.Saved.empty ledger0992 ranks0992)))))))))))))))))))))))

private theorem verified0992_0065 : state0992_0065.Tested ledger0992 ranks0992 :=
  saved0992_0065.completes state0992_0065 (by decide +kernel)

private def state0992_0066 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,2)],[0,1,2,4,5,6,7],205258752⟩

private theorem verified0992_0066 : state0992_0066.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0067 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,4)],[0,1,2,4,5,6,7],205258752⟩

private def saved0992_0067 : PriceSearch.Saved ledger0992 ranks0992 :=
  PriceSearch.Saved.insert state0992_0064 verified0992_0064 (
    PriceSearch.Saved.empty ledger0992 ranks0992)

private theorem verified0992_0067 : state0992_0067.Tested ledger0992 ranks0992 :=
  saved0992_0067.completes state0992_0067 (by decide +kernel)

private def state0992_0068 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,8)],[0,1,2,4,5,6,7],193462272⟩

private theorem verified0992_0068 : state0992_0068.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0069 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,5)],[0,1,2,4,5,6,7],185597952⟩

private theorem verified0992_0069 : state0992_0069.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0070 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,6)],[0,1,2,4,5,6,7],185597952⟩

private theorem verified0992_0070 : state0992_0070.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0071 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,7)],[0,1,2,4,5,6,7],185597952⟩

private theorem verified0992_0071 : state0992_0071.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0072 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,3)],[0,1,2,4,5,6,7],189530112⟩

private theorem verified0992_0072 : state0992_0072.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0073 : PriceSearch.SearchPosition := ⟨7,9,[(3,8,1)],[0,1,2,4,5,6,7],162004992⟩

private theorem verified0992_0073 : state0992_0073.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0074 : PriceSearch.SearchPosition := ⟨7,8,[(3,3,1)],[0,1,2,4,5,6,7],162004992⟩

private theorem verified0992_0074 : state0992_0074.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0075 : PriceSearch.SearchPosition := ⟨7,8,[(3,6,1)],[0,1,2,4,5,6,7],146276352⟩

private theorem verified0992_0075 : state0992_0075.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0076 : PriceSearch.SearchPosition := ⟨7,8,[(3,5,1)],[0,1,2,4,5,6,7],146276352⟩

private theorem verified0992_0076 : state0992_0076.Tested ledger0992 ranks0992 :=
  by decide +kernel

private def state0992_0077 : PriceSearch.SearchPosition := ledger0992.rootPosition

private def saved0992_0077 : PriceSearch.Saved ledger0992 ranks0992 :=
  PriceSearch.Saved.insert state0992_0065 verified0992_0065 (
    PriceSearch.Saved.insert state0992_0066 verified0992_0066 (
    PriceSearch.Saved.insert state0992_0067 verified0992_0067 (
    PriceSearch.Saved.insert state0992_0068 verified0992_0068 (
    PriceSearch.Saved.insert state0992_0069 verified0992_0069 (
    PriceSearch.Saved.insert state0992_0070 verified0992_0070 (
    PriceSearch.Saved.insert state0992_0071 verified0992_0071 (
    PriceSearch.Saved.insert state0992_0072 verified0992_0072 (
    PriceSearch.Saved.insert state0992_0073 verified0992_0073 (
    PriceSearch.Saved.insert state0992_0074 verified0992_0074 (
    PriceSearch.Saved.insert state0992_0075 verified0992_0075 (
    PriceSearch.Saved.insert state0992_0076 verified0992_0076 (
    PriceSearch.Saved.empty ledger0992 ranks0992))))))))))))

private theorem verified0992_0077 : state0992_0077.Tested ledger0992 ranks0992 :=
  saved0992_0077.completes state0992_0077 (by decide +kernel)

theorem covered0992 : ledger0992.Certificate :=
  ledger0992.certificate_search ranks0992 checkedHeader0992 verified0992_0077

end Levine.BookPair.PriceChecks
