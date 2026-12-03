import Levine.BookPairPriceData.Part034
import Levine.BookPairPriceData.Part035
import Levine.BookPairPriceRankData.Part034
import Levine.BookPairPriceRankData.Part035
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0292 : ledger0292.sortedSlot ranks0292 0=true :=
  by decide +kernel

private theorem ordered_1_0292 : ledger0292.sortedSlot ranks0292 1=true :=
  by decide +kernel

private theorem ordered_2_0292 : ledger0292.sortedSlot ranks0292 2=true :=
  by decide +kernel

private theorem ordered_3_0292 : ledger0292.sortedSlot ranks0292 3=true :=
  by decide +kernel

private theorem ordered_4_0292 : ledger0292.sortedSlot ranks0292 4=true :=
  by decide +kernel

private theorem ordered_5_0292 : ledger0292.sortedSlot ranks0292 5=true :=
  by decide +kernel

private theorem ordered_6_0292 : ledger0292.sortedSlot ranks0292 6=true :=
  by decide +kernel

private theorem ordered_7_0292 : ledger0292.sortedSlot ranks0292 7=true :=
  by decide +kernel

private theorem names_0_0292 : ledger0292.coveredSlot ranks0292 0=true :=
  by decide +kernel

private theorem names_1_0292 : ledger0292.coveredSlot ranks0292 1=true :=
  by decide +kernel

private theorem names_2_0292 : ledger0292.coveredSlot ranks0292 2=true :=
  by decide +kernel

private theorem names_3_0292 : ledger0292.coveredSlot ranks0292 3=true :=
  by decide +kernel

private theorem names_4_0292 : ledger0292.coveredSlot ranks0292 4=true :=
  by decide +kernel

private theorem names_5_0292 : ledger0292.coveredSlot ranks0292 5=true :=
  by decide +kernel

private theorem names_6_0292 : ledger0292.coveredSlot ranks0292 6=true :=
  by decide +kernel

private theorem names_7_0292 : ledger0292.coveredSlot ranks0292 7=true :=
  by decide +kernel

private theorem checkedSlots0292 : ledger0292.slotChecks ranks0292=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0292.sortedSlot ranks0292 u && ledger0292.coveredSlot ranks0292 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0292,names_0_0292⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0292,names_1_0292⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0292,names_2_0292⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0292,names_3_0292⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0292,names_4_0292⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0292,names_5_0292⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0292,names_6_0292⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0292,names_7_0292⟩)

private theorem pair0_4_0292 : ledger0292.rawTestPair ranks0292 0 4=true :=
  by decide +kernel

private theorem pairs0_0292 : (List.finRange 8).all (ledger0292.rawTestPair ranks0292 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0292.rawTestPair ranks0292 0)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair0_4_0292 (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0292 : (List.finRange 8).all (ledger0292.rawTestPair ranks0292 1)=true :=
  by decide +kernel

private theorem pairs2_0292 : (List.finRange 8).all (ledger0292.rawTestPair ranks0292 2)=true :=
  by decide +kernel

private theorem pairs3_0292 : (List.finRange 8).all (ledger0292.rawTestPair ranks0292 3)=true :=
  by decide +kernel

private theorem pairs4_0292 : (List.finRange 8).all (ledger0292.rawTestPair ranks0292 4)=true :=
  by decide +kernel

private theorem pairs5_0292 : (List.finRange 8).all (ledger0292.rawTestPair ranks0292 5)=true :=
  by decide +kernel

private theorem pairs6_0292 : (List.finRange 8).all (ledger0292.rawTestPair ranks0292 6)=true :=
  by decide +kernel

private theorem pairs7_0292 : (List.finRange 8).all (ledger0292.rawTestPair ranks0292 7)=true :=
  by decide +kernel

private theorem tail_0_0292 : ledger0292.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0292 : ledger0292.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0292 : ledger0292.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0292 : ledger0292.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0292 : ledger0292.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0292 : ledger0292.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0292 : ledger0292.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0292 : ledger0292.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0292 : ledger0292.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0292 : ledger0292.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0292 : ledger0292.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0292 : ledger0292.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0292 : ledger0292.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0292 : ledger0292.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0292 : ledger0292.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0292 : ledger0292.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0292 : ledger0292.searchHeader ranks0292=true :=
  ledger0292.header_of_parts ranks0292 checkedSlots0292
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0292.rawTestPair ranks0292 u)) pairs0_0292 pairs1_0292 pairs2_0292 pairs3_0292 pairs4_0292 pairs5_0292 pairs6_0292 pairs7_0292)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0292.tailWindow) tail_0_0292 tail_1_0292 tail_2_0292 tail_3_0292 tail_4_0292 tail_5_0292 tail_6_0292 tail_7_0292 tail_8_0292 tail_9_0292 tail_10_0292 tail_11_0292 tail_12_0292 tail_13_0292 tail_14_0292 tail_15_0292)

private def state0292_0000 : PriceSearch.SearchPosition := ⟨6,9,[(7,0,1),(1,0,4)],[0,2,3,4,5,6],482476032⟩

private theorem verified0292_0000 : state0292_0000.Tested ledger0292 ranks0292 :=
  by decide +kernel

private def state0292_0001 : PriceSearch.SearchPosition := ⟨7,9,[(7,0,1)],[0,1,2,3,4,5,6],248512512⟩

private def saved0292_0001 : PriceSearch.Saved ledger0292 ranks0292 :=
  PriceSearch.Saved.insert state0292_0000 verified0292_0000 (
    PriceSearch.Saved.empty ledger0292 ranks0292)

private theorem verified0292_0001 : state0292_0001.Tested ledger0292 ranks0292 :=
  saved0292_0001.completes state0292_0001 (by decide +kernel)

private def state0292_0002 : PriceSearch.SearchPosition := ledger0292.rootPosition

private def saved0292_0002 : PriceSearch.Saved ledger0292 ranks0292 :=
  PriceSearch.Saved.insert state0292_0001 verified0292_0001 (
    PriceSearch.Saved.empty ledger0292 ranks0292)

private theorem verified0292_0002 : state0292_0002.Tested ledger0292 ranks0292 :=
  saved0292_0002.completes state0292_0002 (by decide +kernel)

theorem covered0292 : ledger0292.Certificate :=
  ledger0292.certificate_search ranks0292 checkedHeader0292 verified0292_0002

private theorem ordered_0_0293 : ledger0293.sortedSlot ranks0293 0=true :=
  by decide +kernel

private theorem ordered_1_0293 : ledger0293.sortedSlot ranks0293 1=true :=
  by decide +kernel

private theorem ordered_2_0293 : ledger0293.sortedSlot ranks0293 2=true :=
  by decide +kernel

private theorem ordered_3_0293 : ledger0293.sortedSlot ranks0293 3=true :=
  by decide +kernel

private theorem ordered_4_0293 : ledger0293.sortedSlot ranks0293 4=true :=
  by decide +kernel

private theorem ordered_5_0293 : ledger0293.sortedSlot ranks0293 5=true :=
  by decide +kernel

private theorem ordered_6_0293 : ledger0293.sortedSlot ranks0293 6=true :=
  by decide +kernel

private theorem ordered_7_0293 : ledger0293.sortedSlot ranks0293 7=true :=
  by decide +kernel

private theorem names_0_0293 : ledger0293.coveredSlot ranks0293 0=true :=
  by decide +kernel

private theorem names_1_0293 : ledger0293.coveredSlot ranks0293 1=true :=
  by decide +kernel

private theorem names_2_0293 : ledger0293.coveredSlot ranks0293 2=true :=
  by decide +kernel

private theorem names_3_0293 : ledger0293.coveredSlot ranks0293 3=true :=
  by decide +kernel

private theorem names_4_0293 : ledger0293.coveredSlot ranks0293 4=true :=
  by decide +kernel

private theorem names_5_0293 : ledger0293.coveredSlot ranks0293 5=true :=
  by decide +kernel

private theorem names_6_0293 : ledger0293.coveredSlot ranks0293 6=true :=
  by decide +kernel

private theorem names_7_0293 : ledger0293.coveredSlot ranks0293 7=true :=
  by decide +kernel

private theorem checkedSlots0293 : ledger0293.slotChecks ranks0293=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0293.sortedSlot ranks0293 u && ledger0293.coveredSlot ranks0293 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0293,names_0_0293⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0293,names_1_0293⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0293,names_2_0293⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0293,names_3_0293⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0293,names_4_0293⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0293,names_5_0293⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0293,names_6_0293⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0293,names_7_0293⟩)

private theorem pairs0_0293 : (List.finRange 8).all (ledger0293.rawTestPair ranks0293 0)=true :=
  by decide +kernel

private theorem pairs1_0293 : (List.finRange 8).all (ledger0293.rawTestPair ranks0293 1)=true :=
  by decide +kernel

private theorem pair2_4_0293 : ledger0293.rawTestPair ranks0293 2 4=true :=
  by decide +kernel

private theorem pairs2_0293 : (List.finRange 8).all (ledger0293.rawTestPair ranks0293 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0293.rawTestPair ranks0293 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_4_0293 (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs3_0293 : (List.finRange 8).all (ledger0293.rawTestPair ranks0293 3)=true :=
  by decide +kernel

private theorem pairs4_0293 : (List.finRange 8).all (ledger0293.rawTestPair ranks0293 4)=true :=
  by decide +kernel

private theorem pairs5_0293 : (List.finRange 8).all (ledger0293.rawTestPair ranks0293 5)=true :=
  by decide +kernel

private theorem pairs6_0293 : (List.finRange 8).all (ledger0293.rawTestPair ranks0293 6)=true :=
  by decide +kernel

private theorem pairs7_0293 : (List.finRange 8).all (ledger0293.rawTestPair ranks0293 7)=true :=
  by decide +kernel

private theorem tail_0_0293 : ledger0293.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0293 : ledger0293.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0293 : ledger0293.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0293 : ledger0293.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0293 : ledger0293.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0293 : ledger0293.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0293 : ledger0293.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0293 : ledger0293.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0293 : ledger0293.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0293 : ledger0293.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0293 : ledger0293.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0293 : ledger0293.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0293 : ledger0293.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0293 : ledger0293.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0293 : ledger0293.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0293 : ledger0293.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0293 : ledger0293.searchHeader ranks0293=true :=
  ledger0293.header_of_parts ranks0293 checkedSlots0293
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0293.rawTestPair ranks0293 u)) pairs0_0293 pairs1_0293 pairs2_0293 pairs3_0293 pairs4_0293 pairs5_0293 pairs6_0293 pairs7_0293)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0293.tailWindow) tail_0_0293 tail_1_0293 tail_2_0293 tail_3_0293 tail_4_0293 tail_5_0293 tail_6_0293 tail_7_0293 tail_8_0293 tail_9_0293 tail_10_0293 tail_11_0293 tail_12_0293 tail_13_0293 tail_14_0293 tail_15_0293)

private def state0293_0000 : PriceSearch.SearchPosition := ⟨6,9,[(7,0,1),(3,0,3)],[0,1,2,4,5,6],482476032⟩

private theorem verified0293_0000 : state0293_0000.Tested ledger0293 ranks0293 :=
  by decide +kernel

private def state0293_0001 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(3,0,9)],[0,1,2,4,5,6],431357952⟩

private theorem verified0293_0001 : state0293_0001.Tested ledger0293 ranks0293 :=
  by decide +kernel

private def state0293_0002 : PriceSearch.SearchPosition := ⟨7,9,[(7,0,1)],[0,1,2,3,4,5,6],248512512⟩

private def saved0293_0002 : PriceSearch.Saved ledger0293 ranks0293 :=
  PriceSearch.Saved.insert state0293_0000 verified0293_0000 (
    PriceSearch.Saved.insert state0293_0001 verified0293_0001 (
    PriceSearch.Saved.empty ledger0293 ranks0293))

private theorem verified0293_0002 : state0293_0002.Tested ledger0293 ranks0293 :=
  saved0293_0002.completes state0293_0002 (by decide +kernel)

private def state0293_0003 : PriceSearch.SearchPosition := ledger0293.rootPosition

private def saved0293_0003 : PriceSearch.Saved ledger0293 ranks0293 :=
  PriceSearch.Saved.insert state0293_0002 verified0293_0002 (
    PriceSearch.Saved.empty ledger0293 ranks0293)

private theorem verified0293_0003 : state0293_0003.Tested ledger0293 ranks0293 :=
  saved0293_0003.completes state0293_0003 (by decide +kernel)

theorem covered0293 : ledger0293.Certificate :=
  ledger0293.certificate_search ranks0293 checkedHeader0293 verified0293_0003

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0285 : ledger0285.sortedSlot ranks0285 0=true :=
  by decide +kernel

private theorem ordered_1_0285 : ledger0285.sortedSlot ranks0285 1=true :=
  by decide +kernel

private theorem ordered_2_0285 : ledger0285.sortedSlot ranks0285 2=true :=
  by decide +kernel

private theorem ordered_3_0285 : ledger0285.sortedSlot ranks0285 3=true :=
  by decide +kernel

private theorem ordered_4_0285 : ledger0285.sortedSlot ranks0285 4=true :=
  by decide +kernel

private theorem ordered_5_0285 : ledger0285.sortedSlot ranks0285 5=true :=
  by decide +kernel

private theorem ordered_6_0285 : ledger0285.sortedSlot ranks0285 6=true :=
  by decide +kernel

private theorem ordered_7_0285 : ledger0285.sortedSlot ranks0285 7=true :=
  by decide +kernel

private theorem names_0_0285 : ledger0285.coveredSlot ranks0285 0=true :=
  by decide +kernel

private theorem names_1_0285 : ledger0285.coveredSlot ranks0285 1=true :=
  by decide +kernel

private theorem names_2_0285 : ledger0285.coveredSlot ranks0285 2=true :=
  by decide +kernel

private theorem names_3_0285 : ledger0285.coveredSlot ranks0285 3=true :=
  by decide +kernel

private theorem names_4_0285 : ledger0285.coveredSlot ranks0285 4=true :=
  by decide +kernel

private theorem names_5_0285 : ledger0285.coveredSlot ranks0285 5=true :=
  by decide +kernel

private theorem names_6_0285 : ledger0285.coveredSlot ranks0285 6=true :=
  by decide +kernel

private theorem names_7_0285 : ledger0285.coveredSlot ranks0285 7=true :=
  by decide +kernel

private theorem checkedSlots0285 : ledger0285.slotChecks ranks0285=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0285.sortedSlot ranks0285 u && ledger0285.coveredSlot ranks0285 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0285,names_0_0285⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0285,names_1_0285⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0285,names_2_0285⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0285,names_3_0285⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0285,names_4_0285⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0285,names_5_0285⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0285,names_6_0285⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0285,names_7_0285⟩)

private theorem pairs0_0285 : (List.finRange 8).all (ledger0285.rawTestPair ranks0285 0)=true :=
  by decide +kernel

private theorem pairs1_0285 : (List.finRange 8).all (ledger0285.rawTestPair ranks0285 1)=true :=
  by decide +kernel

private theorem pairs2_0285 : (List.finRange 8).all (ledger0285.rawTestPair ranks0285 2)=true :=
  by decide +kernel

private theorem pairs3_0285 : (List.finRange 8).all (ledger0285.rawTestPair ranks0285 3)=true :=
  by decide +kernel

private theorem pairs4_0285 : (List.finRange 8).all (ledger0285.rawTestPair ranks0285 4)=true :=
  by decide +kernel

private theorem pairs5_0285 : (List.finRange 8).all (ledger0285.rawTestPair ranks0285 5)=true :=
  by decide +kernel

private theorem pairs6_0285 : (List.finRange 8).all (ledger0285.rawTestPair ranks0285 6)=true :=
  by decide +kernel

private theorem pairs7_0285 : (List.finRange 8).all (ledger0285.rawTestPair ranks0285 7)=true :=
  by decide +kernel

private theorem tail_0_0285 : ledger0285.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0285 : ledger0285.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0285 : ledger0285.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0285 : ledger0285.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0285 : ledger0285.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0285 : ledger0285.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0285 : ledger0285.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0285 : ledger0285.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0285 : ledger0285.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0285 : ledger0285.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0285 : ledger0285.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0285 : ledger0285.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0285 : ledger0285.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0285 : ledger0285.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0285 : ledger0285.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0285 : ledger0285.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0285 : ledger0285.searchHeader ranks0285=true :=
  ledger0285.header_of_parts ranks0285 checkedSlots0285
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0285.rawTestPair ranks0285 u)) pairs0_0285 pairs1_0285 pairs2_0285 pairs3_0285 pairs4_0285 pairs5_0285 pairs6_0285 pairs7_0285)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0285.tailWindow) tail_0_0285 tail_1_0285 tail_2_0285 tail_3_0285 tail_4_0285 tail_5_0285 tail_6_0285 tail_7_0285 tail_8_0285 tail_9_0285 tail_10_0285 tail_11_0285 tail_12_0285 tail_13_0285 tail_14_0285 tail_15_0285)

private def state0285_0000 : PriceSearch.SearchPosition := ⟨5,9,[(5,0,3),(4,1,4),(7,0,4)],[0,1,2,3,6],679870464⟩

private theorem verified0285_0000 : state0285_0000.Tested ledger0285 ranks0285 :=
  by decide +kernel

private def state0285_0001 : PriceSearch.SearchPosition := ⟨6,9,[(5,0,3),(4,1,4)],[0,1,2,3,6,7],456916992⟩

private def saved0285_0001 : PriceSearch.Saved ledger0285 ranks0285 :=
  PriceSearch.Saved.insert state0285_0000 verified0285_0000 (
    PriceSearch.Saved.empty ledger0285 ranks0285)

private theorem verified0285_0001 : state0285_0001.Tested ledger0285 ranks0285 :=
  saved0285_0001.completes state0285_0001 (by decide +kernel)

private def state0285_0002 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,3),(4,1,9)],[0,1,2,3,6,7],413663232⟩

private theorem verified0285_0002 : state0285_0002.Tested ledger0285 ranks0285 :=
  by decide +kernel

private def state0285_0003 : PriceSearch.SearchPosition := ⟨7,9,[(5,0,3)],[0,1,2,3,4,6,7],236716032⟩

private def saved0285_0003 : PriceSearch.Saved ledger0285 ranks0285 :=
  PriceSearch.Saved.insert state0285_0001 verified0285_0001 (
    PriceSearch.Saved.insert state0285_0002 verified0285_0002 (
    PriceSearch.Saved.empty ledger0285 ranks0285))

private theorem verified0285_0003 : state0285_0003.Tested ledger0285 ranks0285 :=
  saved0285_0003.completes state0285_0003 (by decide +kernel)

private def state0285_0004 : PriceSearch.SearchPosition := ⟨7,9,[(5,0,4)],[0,1,2,3,4,6,7],219021312⟩

private theorem verified0285_0004 : state0285_0004.Tested ledger0285 ranks0285 :=
  by decide +kernel

private def state0285_0005 : PriceSearch.SearchPosition := ⟨7,9,[(5,0,5)],[0,1,2,3,4,6,7],193462272⟩

private theorem verified0285_0005 : state0285_0005.Tested ledger0285 ranks0285 :=
  by decide +kernel

private def state0285_0006 : PriceSearch.SearchPosition := ledger0285.rootPosition

private def saved0285_0006 : PriceSearch.Saved ledger0285 ranks0285 :=
  PriceSearch.Saved.insert state0285_0003 verified0285_0003 (
    PriceSearch.Saved.insert state0285_0004 verified0285_0004 (
    PriceSearch.Saved.insert state0285_0005 verified0285_0005 (
    PriceSearch.Saved.empty ledger0285 ranks0285)))

private theorem verified0285_0006 : state0285_0006.Tested ledger0285 ranks0285 :=
  saved0285_0006.completes state0285_0006 (by decide +kernel)

theorem covered0285 : ledger0285.Certificate :=
  ledger0285.certificate_search ranks0285 checkedHeader0285 verified0285_0006

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0294 : ledger0294.sortedSlot ranks0294 0=true :=
  by decide +kernel

private theorem ordered_1_0294 : ledger0294.sortedSlot ranks0294 1=true :=
  by decide +kernel

private theorem ordered_2_0294 : ledger0294.sortedSlot ranks0294 2=true :=
  by decide +kernel

private theorem ordered_3_0294 : ledger0294.sortedSlot ranks0294 3=true :=
  by decide +kernel

private theorem ordered_4_0294 : ledger0294.sortedSlot ranks0294 4=true :=
  by decide +kernel

private theorem ordered_5_0294 : ledger0294.sortedSlot ranks0294 5=true :=
  by decide +kernel

private theorem ordered_6_0294 : ledger0294.sortedSlot ranks0294 6=true :=
  by decide +kernel

private theorem ordered_7_0294 : ledger0294.sortedSlot ranks0294 7=true :=
  by decide +kernel

private theorem names_0_0294 : ledger0294.coveredSlot ranks0294 0=true :=
  by decide +kernel

private theorem names_1_0294 : ledger0294.coveredSlot ranks0294 1=true :=
  by decide +kernel

private theorem names_2_0294 : ledger0294.coveredSlot ranks0294 2=true :=
  by decide +kernel

private theorem names_3_0294 : ledger0294.coveredSlot ranks0294 3=true :=
  by decide +kernel

private theorem names_4_0294 : ledger0294.coveredSlot ranks0294 4=true :=
  by decide +kernel

private theorem names_5_0294 : ledger0294.coveredSlot ranks0294 5=true :=
  by decide +kernel

private theorem names_6_0294 : ledger0294.coveredSlot ranks0294 6=true :=
  by decide +kernel

private theorem names_7_0294 : ledger0294.coveredSlot ranks0294 7=true :=
  by decide +kernel

private theorem checkedSlots0294 : ledger0294.slotChecks ranks0294=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0294.sortedSlot ranks0294 u && ledger0294.coveredSlot ranks0294 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0294,names_0_0294⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0294,names_1_0294⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0294,names_2_0294⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0294,names_3_0294⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0294,names_4_0294⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0294,names_5_0294⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0294,names_6_0294⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0294,names_7_0294⟩)

private theorem pair0_4_0294 : ledger0294.rawTestPair ranks0294 0 4=true :=
  by decide +kernel

private theorem pairs0_0294 : (List.finRange 8).all (ledger0294.rawTestPair ranks0294 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0294.rawTestPair ranks0294 0)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair0_4_0294 (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0294 : (List.finRange 8).all (ledger0294.rawTestPair ranks0294 1)=true :=
  by decide +kernel

private theorem pair2_4_0294 : ledger0294.rawTestPair ranks0294 2 4=true :=
  by decide +kernel

private theorem pairs2_0294 : (List.finRange 8).all (ledger0294.rawTestPair ranks0294 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0294.rawTestPair ranks0294 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_4_0294 (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs3_0294 : (List.finRange 8).all (ledger0294.rawTestPair ranks0294 3)=true :=
  by decide +kernel

private theorem pairs4_0294 : (List.finRange 8).all (ledger0294.rawTestPair ranks0294 4)=true :=
  by decide +kernel

private theorem pairs5_0294 : (List.finRange 8).all (ledger0294.rawTestPair ranks0294 5)=true :=
  by decide +kernel

private theorem pairs6_0294 : (List.finRange 8).all (ledger0294.rawTestPair ranks0294 6)=true :=
  by decide +kernel

private theorem pairs7_0294 : (List.finRange 8).all (ledger0294.rawTestPair ranks0294 7)=true :=
  by decide +kernel

private theorem tail_0_0294 : ledger0294.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0294 : ledger0294.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0294 : ledger0294.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0294 : ledger0294.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0294 : ledger0294.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0294 : ledger0294.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0294 : ledger0294.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0294 : ledger0294.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0294 : ledger0294.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0294 : ledger0294.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0294 : ledger0294.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0294 : ledger0294.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0294 : ledger0294.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0294 : ledger0294.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0294 : ledger0294.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0294 : ledger0294.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0294 : ledger0294.searchHeader ranks0294=true :=
  ledger0294.header_of_parts ranks0294 checkedSlots0294
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0294.rawTestPair ranks0294 u)) pairs0_0294 pairs1_0294 pairs2_0294 pairs3_0294 pairs4_0294 pairs5_0294 pairs6_0294 pairs7_0294)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0294.tailWindow) tail_0_0294 tail_1_0294 tail_2_0294 tail_3_0294 tail_4_0294 tail_5_0294 tail_6_0294 tail_7_0294 tail_8_0294 tail_9_0294 tail_10_0294 tail_11_0294 tail_12_0294 tail_13_0294 tail_14_0294 tail_15_0294)

private def state0294_0000 : PriceSearch.SearchPosition := ⟨2,9,[(6,1,2),(7,0,1),(1,0,4),(3,0,3),(0,1,3),(5,0,2)],[2,4],1347158016⟩

private theorem verified0294_0000 : state0294_0000.Tested ledger0294 ranks0294 :=
  by decide +kernel

private def state0294_0001 : PriceSearch.SearchPosition := ⟨4,9,[(6,1,2),(7,0,1),(1,0,4),(3,0,3)],[0,2,4,5],909115392⟩

private def saved0294_0001 : PriceSearch.Saved ledger0294 ranks0294 :=
  PriceSearch.Saved.insert state0294_0000 verified0294_0000 (
    PriceSearch.Saved.empty ledger0294 ranks0294)

private theorem verified0294_0001 : state0294_0001.Tested ledger0294 ranks0294 :=
  saved0294_0001.completes state0294_0001 (by decide +kernel)

private def state0294_0002 : PriceSearch.SearchPosition := ⟨5,9,[(6,1,2),(7,0,1),(1,0,4)],[0,2,3,4,5],700710912⟩

private def saved0294_0002 : PriceSearch.Saved ledger0294 ranks0294 :=
  PriceSearch.Saved.insert state0294_0001 verified0294_0001 (
    PriceSearch.Saved.empty ledger0294 ranks0294)

private theorem verified0294_0002 : state0294_0002.Tested ledger0294 ranks0294 :=
  saved0294_0002.completes state0294_0002 (by decide +kernel)

private def state0294_0003 : PriceSearch.SearchPosition := ⟨5,10,[(6,1,2),(7,0,1),(1,0,9)],[0,2,3,4,5],642711552⟩

private theorem verified0294_0003 : state0294_0003.Tested ledger0294 ranks0294 :=
  by decide +kernel

private def state0294_0004 : PriceSearch.SearchPosition := ⟨5,9,[(6,1,2),(7,0,1),(1,0,5)],[0,2,3,4,5],642514944⟩

private theorem verified0294_0004 : state0294_0004.Tested ledger0294 ranks0294 :=
  by decide +kernel

private def state0294_0005 : PriceSearch.SearchPosition := ⟨6,9,[(6,1,2),(7,0,1)],[0,1,2,3,4,5],472645632⟩

private def saved0294_0005 : PriceSearch.Saved ledger0294 ranks0294 :=
  PriceSearch.Saved.insert state0294_0002 verified0294_0002 (
    PriceSearch.Saved.insert state0294_0003 verified0294_0003 (
    PriceSearch.Saved.insert state0294_0004 verified0294_0004 (
    PriceSearch.Saved.empty ledger0294 ranks0294)))

private theorem verified0294_0005 : state0294_0005.Tested ledger0294 ranks0294 :=
  saved0294_0005.completes state0294_0005 (by decide +kernel)

private def state0294_0006 : PriceSearch.SearchPosition := ⟨7,10,[(6,1,9)],[0,1,2,3,4,5,7],205258752⟩

private theorem verified0294_0006 : state0294_0006.Tested ledger0294 ranks0294 :=
  by decide +kernel

private def state0294_0007 : PriceSearch.SearchPosition := ⟨7,9,[(6,1,2)],[0,1,2,3,4,5,7],236716032⟩

private def saved0294_0007 : PriceSearch.Saved ledger0294 ranks0294 :=
  PriceSearch.Saved.insert state0294_0005 verified0294_0005 (
    PriceSearch.Saved.empty ledger0294 ranks0294)

private theorem verified0294_0007 : state0294_0007.Tested ledger0294 ranks0294 :=
  saved0294_0007.completes state0294_0007 (by decide +kernel)

private def state0294_0008 : PriceSearch.SearchPosition := ⟨7,9,[(6,1,4)],[0,1,2,3,4,5,7],209190912⟩

private theorem verified0294_0008 : state0294_0008.Tested ledger0294 ranks0294 :=
  by decide +kernel

private def state0294_0009 : PriceSearch.SearchPosition := ⟨7,9,[(6,1,3)],[0,1,2,3,4,5,7],209190912⟩

private theorem verified0294_0009 : state0294_0009.Tested ledger0294 ranks0294 :=
  by decide +kernel

private def state0294_0010 : PriceSearch.SearchPosition := ⟨7,9,[(6,1,8)],[0,1,2,3,4,5,7],209190912⟩

private theorem verified0294_0010 : state0294_0010.Tested ledger0294 ranks0294 :=
  by decide +kernel

private def state0294_0011 : PriceSearch.SearchPosition := ⟨7,9,[(6,1,5)],[0,1,2,3,4,5,7],201326592⟩

private theorem verified0294_0011 : state0294_0011.Tested ledger0294 ranks0294 :=
  by decide +kernel

private def state0294_0012 : PriceSearch.SearchPosition := ledger0294.rootPosition

private def saved0294_0012 : PriceSearch.Saved ledger0294 ranks0294 :=
  PriceSearch.Saved.insert state0294_0006 verified0294_0006 (
    PriceSearch.Saved.insert state0294_0007 verified0294_0007 (
    PriceSearch.Saved.insert state0294_0008 verified0294_0008 (
    PriceSearch.Saved.insert state0294_0009 verified0294_0009 (
    PriceSearch.Saved.insert state0294_0010 verified0294_0010 (
    PriceSearch.Saved.insert state0294_0011 verified0294_0011 (
    PriceSearch.Saved.empty ledger0294 ranks0294))))))

private theorem verified0294_0012 : state0294_0012.Tested ledger0294 ranks0294 :=
  saved0294_0012.completes state0294_0012 (by decide +kernel)

theorem covered0294 : ledger0294.Certificate :=
  ledger0294.certificate_search ranks0294 checkedHeader0294 verified0294_0012

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0287 : ledger0287.sortedSlot ranks0287 0=true :=
  by decide +kernel

private theorem ordered_1_0287 : ledger0287.sortedSlot ranks0287 1=true :=
  by decide +kernel

private theorem ordered_2_0287 : ledger0287.sortedSlot ranks0287 2=true :=
  by decide +kernel

private theorem ordered_3_0287 : ledger0287.sortedSlot ranks0287 3=true :=
  by decide +kernel

private theorem ordered_4_0287 : ledger0287.sortedSlot ranks0287 4=true :=
  by decide +kernel

private theorem ordered_5_0287 : ledger0287.sortedSlot ranks0287 5=true :=
  by decide +kernel

private theorem ordered_6_0287 : ledger0287.sortedSlot ranks0287 6=true :=
  by decide +kernel

private theorem ordered_7_0287 : ledger0287.sortedSlot ranks0287 7=true :=
  by decide +kernel

private theorem names_0_0287 : ledger0287.coveredSlot ranks0287 0=true :=
  by decide +kernel

private theorem names_1_0287 : ledger0287.coveredSlot ranks0287 1=true :=
  by decide +kernel

private theorem names_2_0287 : ledger0287.coveredSlot ranks0287 2=true :=
  by decide +kernel

private theorem names_3_0287 : ledger0287.coveredSlot ranks0287 3=true :=
  by decide +kernel

private theorem names_4_0287 : ledger0287.coveredSlot ranks0287 4=true :=
  by decide +kernel

private theorem names_5_0287 : ledger0287.coveredSlot ranks0287 5=true :=
  by decide +kernel

private theorem names_6_0287 : ledger0287.coveredSlot ranks0287 6=true :=
  by decide +kernel

private theorem names_7_0287 : ledger0287.coveredSlot ranks0287 7=true :=
  by decide +kernel

private theorem checkedSlots0287 : ledger0287.slotChecks ranks0287=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0287.sortedSlot ranks0287 u && ledger0287.coveredSlot ranks0287 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0287,names_0_0287⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0287,names_1_0287⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0287,names_2_0287⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0287,names_3_0287⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0287,names_4_0287⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0287,names_5_0287⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0287,names_6_0287⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0287,names_7_0287⟩)

private theorem pair0_2_0287 : ledger0287.rawTestPair ranks0287 0 2=true :=
  by decide +kernel

private theorem pairs0_0287 : (List.finRange 8).all (ledger0287.rawTestPair ranks0287 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0287.rawTestPair ranks0287 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0287 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0287 : (List.finRange 8).all (ledger0287.rawTestPair ranks0287 1)=true :=
  by decide +kernel

private theorem pair2_3_0287 : ledger0287.rawTestPair ranks0287 2 3=true :=
  by decide +kernel

private theorem pair2_4_0287 : ledger0287.rawTestPair ranks0287 2 4=true :=
  by decide +kernel

private theorem pair2_5_0287 : ledger0287.rawTestPair ranks0287 2 5=true :=
  by decide +kernel

private theorem pair2_6_0287 : ledger0287.rawTestPair ranks0287 2 6=true :=
  by decide +kernel

private theorem pair2_7_0287 : ledger0287.rawTestPair ranks0287 2 7=true :=
  by decide +kernel

private theorem pairs2_0287 : (List.finRange 8).all (ledger0287.rawTestPair ranks0287 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0287.rawTestPair ranks0287 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0287 pair2_4_0287 pair2_5_0287 pair2_6_0287 pair2_7_0287

private theorem pairs3_0287 : (List.finRange 8).all (ledger0287.rawTestPair ranks0287 3)=true :=
  by decide +kernel

private theorem pairs4_0287 : (List.finRange 8).all (ledger0287.rawTestPair ranks0287 4)=true :=
  by decide +kernel

private theorem pairs5_0287 : (List.finRange 8).all (ledger0287.rawTestPair ranks0287 5)=true :=
  by decide +kernel

private theorem pairs6_0287 : (List.finRange 8).all (ledger0287.rawTestPair ranks0287 6)=true :=
  by decide +kernel

private theorem pairs7_0287 : (List.finRange 8).all (ledger0287.rawTestPair ranks0287 7)=true :=
  by decide +kernel

private theorem tail_0_0287 : ledger0287.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0287 : ledger0287.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0287 : ledger0287.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0287 : ledger0287.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0287 : ledger0287.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0287 : ledger0287.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0287 : ledger0287.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0287 : ledger0287.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0287 : ledger0287.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0287 : ledger0287.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0287 : ledger0287.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0287 : ledger0287.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0287 : ledger0287.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0287 : ledger0287.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0287 : ledger0287.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0287 : ledger0287.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0287 : ledger0287.searchHeader ranks0287=true :=
  ledger0287.header_of_parts ranks0287 checkedSlots0287
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0287.rawTestPair ranks0287 u)) pairs0_0287 pairs1_0287 pairs2_0287 pairs3_0287 pairs4_0287 pairs5_0287 pairs6_0287 pairs7_0287)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0287.tailWindow) tail_0_0287 tail_1_0287 tail_2_0287 tail_3_0287 tail_4_0287 tail_5_0287 tail_6_0287 tail_7_0287 tail_8_0287 tail_9_0287 tail_10_0287 tail_11_0287 tail_12_0287 tail_13_0287 tail_14_0287 tail_15_0287)

private def state0287_0000 : PriceSearch.SearchPosition := ⟨3,9,[(6,1,3),(5,0,3),(1,0,1),(3,0,2),(7,0,4)],[0,2,4],1128136704⟩

private theorem verified0287_0000 : state0287_0000.Tested ledger0287 ranks0287 :=
  by decide +kernel

private def state0287_0001 : PriceSearch.SearchPosition := ⟨4,9,[(6,1,3),(5,0,3),(1,0,1),(3,0,2)],[0,2,4,7],927596544⟩

private def saved0287_0001 : PriceSearch.Saved ledger0287 ranks0287 :=
  PriceSearch.Saved.insert state0287_0000 verified0287_0000 (
    PriceSearch.Saved.empty ledger0287 ranks0287)

private theorem verified0287_0001 : state0287_0001.Tested ledger0287 ranks0287 :=
  saved0287_0001.completes state0287_0001 (by decide +kernel)

private def state0287_0002 : PriceSearch.SearchPosition := ⟨4,10,[(6,1,3),(5,0,3),(1,0,1),(3,0,9)],[0,2,4,7],869597184⟩

private theorem verified0287_0002 : state0287_0002.Tested ledger0287 ranks0287 :=
  by decide +kernel

private def state0287_0003 : PriceSearch.SearchPosition := ⟨5,9,[(6,1,3),(5,0,3),(1,0,1)],[0,2,3,4,7],701497344⟩

private def saved0287_0003 : PriceSearch.Saved ledger0287 ranks0287 :=
  PriceSearch.Saved.insert state0287_0001 verified0287_0001 (
    PriceSearch.Saved.insert state0287_0002 verified0287_0002 (
    PriceSearch.Saved.empty ledger0287 ranks0287))

private theorem verified0287_0003 : state0287_0003.Tested ledger0287 ranks0287 :=
  saved0287_0003.completes state0287_0003 (by decide +kernel)

private def state0287_0004 : PriceSearch.SearchPosition := ⟨6,9,[(6,1,3),(5,0,3)],[0,1,2,3,4,7],464781312⟩

private def saved0287_0004 : PriceSearch.Saved ledger0287 ranks0287 :=
  PriceSearch.Saved.insert state0287_0003 verified0287_0003 (
    PriceSearch.Saved.empty ledger0287 ranks0287)

private theorem verified0287_0004 : state0287_0004.Tested ledger0287 ranks0287 :=
  saved0287_0004.completes state0287_0004 (by decide +kernel)

private def state0287_0005 : PriceSearch.SearchPosition := ⟨6,10,[(6,1,3),(5,0,9)],[0,1,2,3,4,7],401866752⟩

private theorem verified0287_0005 : state0287_0005.Tested ledger0287 ranks0287 :=
  by decide +kernel

private def state0287_0006 : PriceSearch.SearchPosition := ⟨6,9,[(6,1,3),(5,0,4)],[0,1,2,3,4,7],405798912⟩

private theorem verified0287_0006 : state0287_0006.Tested ledger0287 ranks0287 :=
  by decide +kernel

private def state0287_0007 : PriceSearch.SearchPosition := ⟨6,9,[(6,1,3),(5,0,2)],[0,1,2,3,4,7],403832832⟩

private theorem verified0287_0007 : state0287_0007.Tested ledger0287 ranks0287 :=
  by decide +kernel

private def state0287_0008 : PriceSearch.SearchPosition := ⟨7,9,[(6,1,3)],[0,1,2,3,4,5,7],238682112⟩

private def saved0287_0008 : PriceSearch.Saved ledger0287 ranks0287 :=
  PriceSearch.Saved.insert state0287_0004 verified0287_0004 (
    PriceSearch.Saved.insert state0287_0005 verified0287_0005 (
    PriceSearch.Saved.insert state0287_0006 verified0287_0006 (
    PriceSearch.Saved.insert state0287_0007 verified0287_0007 (
    PriceSearch.Saved.empty ledger0287 ranks0287))))

private theorem verified0287_0008 : state0287_0008.Tested ledger0287 ranks0287 :=
  saved0287_0008.completes state0287_0008 (by decide +kernel)

private def state0287_0009 : PriceSearch.SearchPosition := ⟨7,10,[(6,1,9)],[0,1,2,3,4,5,7],205258752⟩

private theorem verified0287_0009 : state0287_0009.Tested ledger0287 ranks0287 :=
  by decide +kernel

private def state0287_0010 : PriceSearch.SearchPosition := ⟨7,9,[(6,1,4)],[0,1,2,3,4,5,7],209190912⟩

private theorem verified0287_0010 : state0287_0010.Tested ledger0287 ranks0287 :=
  by decide +kernel

private def state0287_0011 : PriceSearch.SearchPosition := ⟨7,9,[(6,1,2)],[0,1,2,3,4,5,7],207224832⟩

private theorem verified0287_0011 : state0287_0011.Tested ledger0287 ranks0287 :=
  by decide +kernel

private def state0287_0012 : PriceSearch.SearchPosition := ⟨7,9,[(6,1,6)],[0,1,2,3,4,5,7],203292672⟩

private theorem verified0287_0012 : state0287_0012.Tested ledger0287 ranks0287 :=
  by decide +kernel

private def state0287_0013 : PriceSearch.SearchPosition := ledger0287.rootPosition

private def saved0287_0013 : PriceSearch.Saved ledger0287 ranks0287 :=
  PriceSearch.Saved.insert state0287_0008 verified0287_0008 (
    PriceSearch.Saved.insert state0287_0009 verified0287_0009 (
    PriceSearch.Saved.insert state0287_0010 verified0287_0010 (
    PriceSearch.Saved.insert state0287_0011 verified0287_0011 (
    PriceSearch.Saved.insert state0287_0012 verified0287_0012 (
    PriceSearch.Saved.empty ledger0287 ranks0287)))))

private theorem verified0287_0013 : state0287_0013.Tested ledger0287 ranks0287 :=
  saved0287_0013.completes state0287_0013 (by decide +kernel)

theorem covered0287 : ledger0287.Certificate :=
  ledger0287.certificate_search ranks0287 checkedHeader0287 verified0287_0013

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0279 : ledger0279.sortedSlot ranks0279 0=true :=
  by decide +kernel

private theorem ordered_1_0279 : ledger0279.sortedSlot ranks0279 1=true :=
  by decide +kernel

private theorem ordered_2_0279 : ledger0279.sortedSlot ranks0279 2=true :=
  by decide +kernel

private theorem ordered_3_0279 : ledger0279.sortedSlot ranks0279 3=true :=
  by decide +kernel

private theorem ordered_4_0279 : ledger0279.sortedSlot ranks0279 4=true :=
  by decide +kernel

private theorem ordered_5_0279 : ledger0279.sortedSlot ranks0279 5=true :=
  by decide +kernel

private theorem ordered_6_0279 : ledger0279.sortedSlot ranks0279 6=true :=
  by decide +kernel

private theorem ordered_7_0279 : ledger0279.sortedSlot ranks0279 7=true :=
  by decide +kernel

private theorem names_0_0279 : ledger0279.coveredSlot ranks0279 0=true :=
  by decide +kernel

private theorem names_1_0279 : ledger0279.coveredSlot ranks0279 1=true :=
  by decide +kernel

private theorem names_2_0279 : ledger0279.coveredSlot ranks0279 2=true :=
  by decide +kernel

private theorem names_3_0279 : ledger0279.coveredSlot ranks0279 3=true :=
  by decide +kernel

private theorem names_4_0279 : ledger0279.coveredSlot ranks0279 4=true :=
  by decide +kernel

private theorem names_5_0279 : ledger0279.coveredSlot ranks0279 5=true :=
  by decide +kernel

private theorem names_6_0279 : ledger0279.coveredSlot ranks0279 6=true :=
  by decide +kernel

private theorem names_7_0279 : ledger0279.coveredSlot ranks0279 7=true :=
  by decide +kernel

private theorem checkedSlots0279 : ledger0279.slotChecks ranks0279=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0279.sortedSlot ranks0279 u && ledger0279.coveredSlot ranks0279 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0279,names_0_0279⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0279,names_1_0279⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0279,names_2_0279⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0279,names_3_0279⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0279,names_4_0279⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0279,names_5_0279⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0279,names_6_0279⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0279,names_7_0279⟩)

private theorem pairs0_0279 : (List.finRange 8).all (ledger0279.rawTestPair ranks0279 0)=true :=
  by decide +kernel

private theorem pair1_2_0279 : ledger0279.rawTestPair ranks0279 1 2=true :=
  by decide +kernel

private theorem pairs1_0279 : (List.finRange 8).all (ledger0279.rawTestPair ranks0279 1)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0279.rawTestPair ranks0279 1)
    (by decide +kernel) (by decide +kernel) pair1_2_0279 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pair2_6_0279 : ledger0279.rawTestPair ranks0279 2 6=true :=
  by decide +kernel

private theorem pairs2_0279 : (List.finRange 8).all (ledger0279.rawTestPair ranks0279 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0279.rawTestPair ranks0279 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_6_0279 (by decide +kernel)

private theorem pairs3_0279 : (List.finRange 8).all (ledger0279.rawTestPair ranks0279 3)=true :=
  by decide +kernel

private theorem pairs4_0279 : (List.finRange 8).all (ledger0279.rawTestPair ranks0279 4)=true :=
  by decide +kernel

private theorem pairs5_0279 : (List.finRange 8).all (ledger0279.rawTestPair ranks0279 5)=true :=
  by decide +kernel

private theorem pairs6_0279 : (List.finRange 8).all (ledger0279.rawTestPair ranks0279 6)=true :=
  by decide +kernel

private theorem pairs7_0279 : (List.finRange 8).all (ledger0279.rawTestPair ranks0279 7)=true :=
  by decide +kernel

private theorem tail_0_0279 : ledger0279.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0279 : ledger0279.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0279 : ledger0279.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0279 : ledger0279.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0279 : ledger0279.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0279 : ledger0279.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0279 : ledger0279.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0279 : ledger0279.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0279 : ledger0279.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0279 : ledger0279.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0279 : ledger0279.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0279 : ledger0279.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0279 : ledger0279.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0279 : ledger0279.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0279 : ledger0279.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0279 : ledger0279.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0279 : ledger0279.searchHeader ranks0279=true :=
  ledger0279.header_of_parts ranks0279 checkedSlots0279
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0279.rawTestPair ranks0279 u)) pairs0_0279 pairs1_0279 pairs2_0279 pairs3_0279 pairs4_0279 pairs5_0279 pairs6_0279 pairs7_0279)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0279.tailWindow) tail_0_0279 tail_1_0279 tail_2_0279 tail_3_0279 tail_4_0279 tail_5_0279 tail_6_0279 tail_7_0279 tail_8_0279 tail_9_0279 tail_10_0279 tail_11_0279 tail_12_0279 tail_13_0279 tail_14_0279 tail_15_0279)

private def state0279_0000 : PriceSearch.SearchPosition := ⟨2,8,[(1,0,1),(5,0,3),(4,1,4),(0,1,2),(7,0,4),(3,0,2)],[2,6],1396703232⟩

private theorem verified0279_0000 : state0279_0000.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0001 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(5,0,3),(4,1,4),(0,1,2),(7,0,4),(3,0,8)],[2,6],1335754752⟩

private theorem verified0279_0001 : state0279_0001.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0002 : PriceSearch.SearchPosition := ⟨3,8,[(1,0,1),(5,0,3),(4,1,4),(0,1,2),(7,0,4)],[2,3,6],1176502272⟩

private def saved0279_0002 : PriceSearch.Saved ledger0279 ranks0279 :=
  PriceSearch.Saved.insert state0279_0000 verified0279_0000 (
    PriceSearch.Saved.insert state0279_0001 verified0279_0001 (
    PriceSearch.Saved.empty ledger0279 ranks0279))

private theorem verified0279_0002 : state0279_0002.Tested ledger0279 ranks0279 :=
  saved0279_0002.completes state0279_0002 (by decide +kernel)

private def state0279_0003 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(5,0,3),(4,1,4),(0,1,2),(7,0,8)],[2,3,6],1105723392⟩

private theorem verified0279_0003 : state0279_0003.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0004 : PriceSearch.SearchPosition := ⟨3,8,[(1,0,1),(5,0,3),(4,1,4),(0,1,2),(7,0,5)],[2,3,6],1105723392⟩

private theorem verified0279_0004 : state0279_0004.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0005 : PriceSearch.SearchPosition := ⟨4,8,[(1,0,1),(5,0,3),(4,1,4),(0,1,2)],[2,3,6,7],952369152⟩

private def saved0279_0005 : PriceSearch.Saved ledger0279 ranks0279 :=
  PriceSearch.Saved.insert state0279_0002 verified0279_0002 (
    PriceSearch.Saved.insert state0279_0003 verified0279_0003 (
    PriceSearch.Saved.insert state0279_0004 verified0279_0004 (
    PriceSearch.Saved.empty ledger0279 ranks0279)))

private theorem verified0279_0005 : state0279_0005.Tested ledger0279 ranks0279 :=
  saved0279_0005.completes state0279_0005 (by decide +kernel)

private def state0279_0006 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(5,0,3),(4,1,4),(0,1,8)],[2,3,6,7],909115392⟩

private theorem verified0279_0006 : state0279_0006.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0007 : PriceSearch.SearchPosition := ⟨4,8,[(1,0,1),(5,0,3),(4,1,4),(0,1,5)],[2,3,6,7],913047552⟩

private theorem verified0279_0007 : state0279_0007.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0008 : PriceSearch.SearchPosition := ⟨4,8,[(1,0,1),(5,0,3),(4,1,4),(0,1,7)],[2,3,6,7],909115392⟩

private theorem verified0279_0008 : state0279_0008.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0009 : PriceSearch.SearchPosition := ⟨4,8,[(1,0,1),(5,0,3),(4,1,4),(0,1,4)],[2,3,6,7],897318912⟩

private theorem verified0279_0009 : state0279_0009.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0010 : PriceSearch.SearchPosition := ⟨4,8,[(1,0,1),(5,0,3),(4,1,4),(0,1,6)],[2,3,6,7],893386752⟩

private theorem verified0279_0010 : state0279_0010.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0011 : PriceSearch.SearchPosition := ⟨4,8,[(1,0,1),(5,0,3),(4,1,4),(0,1,3)],[2,3,6,7],889454592⟩

private theorem verified0279_0011 : state0279_0011.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0012 : PriceSearch.SearchPosition := ⟨4,8,[(1,0,1),(5,0,3),(4,1,5),(0,1,2)],[2,3,6,7],901251072⟩

private theorem verified0279_0012 : state0279_0012.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0013 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(5,0,3),(4,1,8),(0,1,2)],[2,3,6,7],907149312⟩

private theorem verified0279_0013 : state0279_0013.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0014 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,3),(4,1,4)],[0,2,3,6,7],736100352⟩

private def saved0279_0014 : PriceSearch.Saved ledger0279 ranks0279 :=
  PriceSearch.Saved.insert state0279_0005 verified0279_0005 (
    PriceSearch.Saved.insert state0279_0006 verified0279_0006 (
    PriceSearch.Saved.insert state0279_0007 verified0279_0007 (
    PriceSearch.Saved.insert state0279_0008 verified0279_0008 (
    PriceSearch.Saved.insert state0279_0009 verified0279_0009 (
    PriceSearch.Saved.insert state0279_0010 verified0279_0010 (
    PriceSearch.Saved.insert state0279_0011 verified0279_0011 (
    PriceSearch.Saved.empty ledger0279 ranks0279)))))))

private theorem verified0279_0014 : state0279_0014.Tested ledger0279 ranks0279 :=
  saved0279_0014.completes state0279_0014 (by decide +kernel)

private def state0279_0015 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,3),(4,1,7)],[0,2,3,6,7],673185792⟩

private theorem verified0279_0015 : state0279_0015.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0016 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,3),(4,1,6)],[0,2,3,6,7],673185792⟩

private theorem verified0279_0016 : state0279_0016.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0017 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,3),(4,1,0)],[0,2,3,6,7],669253632⟩

private theorem verified0279_0017 : state0279_0017.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0018 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(5,0,3),(4,1,8)],[0,2,3,6,7],681050112⟩

private def saved0279_0018 : PriceSearch.Saved ledger0279 ranks0279 :=
  PriceSearch.Saved.insert state0279_0013 verified0279_0013 (
    PriceSearch.Saved.empty ledger0279 ranks0279)

private theorem verified0279_0018 : state0279_0018.Tested ledger0279 ranks0279 :=
  saved0279_0018.completes state0279_0018 (by decide +kernel)

private def state0279_0019 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,3),(4,1,2)],[0,2,3,6,7],673185792⟩

private theorem verified0279_0019 : state0279_0019.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0020 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,3),(4,1,5)],[0,2,3,6,7],677117952⟩

private def saved0279_0020 : PriceSearch.Saved ledger0279 ranks0279 :=
  PriceSearch.Saved.insert state0279_0012 verified0279_0012 (
    PriceSearch.Saved.empty ledger0279 ranks0279)

private theorem verified0279_0020 : state0279_0020.Tested ledger0279 ranks0279 :=
  saved0279_0020.completes state0279_0020 (by decide +kernel)

private def state0279_0021 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,3),(4,1,3)],[0,2,3,6,7],673185792⟩

private theorem verified0279_0021 : state0279_0021.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0022 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(5,0,3),(4,8,4)],[0,2,3,6,7],631898112⟩

private theorem verified0279_0022 : state0279_0022.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0023 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,3),(4,2,4)],[0,2,3,6,7],610271232⟩

private theorem verified0279_0023 : state0279_0023.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0024 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,3),(4,3,4)],[0,2,3,6,7],629932032⟩

private theorem verified0279_0024 : state0279_0024.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0025 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,3),(4,6,4)],[0,2,3,6,7],610271232⟩

private theorem verified0279_0025 : state0279_0025.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0026 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,3),(4,5,4)],[0,2,3,6,7],629932032⟩

private theorem verified0279_0026 : state0279_0026.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0027 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,3),(4,7,4)],[0,2,3,6,7],625999872⟩

private theorem verified0279_0027 : state0279_0027.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0028 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,3),(4,0,4)],[0,2,3,6,7],610271232⟩

private theorem verified0279_0028 : state0279_0028.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0029 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,3),(4,3,0)],[0,2,3,6,7],563085312⟩

private theorem verified0279_0029 : state0279_0029.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0030 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,3),(4,3,6)],[0,2,3,6,7],563085312⟩

private theorem verified0279_0030 : state0279_0030.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0031 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(5,0,3),(4,8,6)],[0,2,3,6,7],570949632⟩

private theorem verified0279_0031 : state0279_0031.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0032 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(5,0,3),(4,8,0)],[0,2,3,6,7],570949632⟩

private theorem verified0279_0032 : state0279_0032.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0033 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(5,0,3),(4,3,8)],[0,2,3,6,7],563085312⟩

private theorem verified0279_0033 : state0279_0033.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0034 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(5,0,3),(4,8,9)],[0,2,3,6,7],563085312⟩

private theorem verified0279_0034 : state0279_0034.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0035 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,1),(4,1,4)],[0,2,3,6,7],684982272⟩

private theorem verified0279_0035 : state0279_0035.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0036 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,7),(7,0,4)],[0,2,3,4,6],673185792⟩

private theorem verified0279_0036 : state0279_0036.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0037 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(5,0,8),(4,1,4)],[0,2,3,6,7],679084032⟩

private theorem verified0279_0037 : state0279_0037.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0038 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(5,0,8),(4,1,6)],[0,2,3,6,7],620101632⟩

private theorem verified0279_0038 : state0279_0038.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0039 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(5,0,8),(4,1,9)],[0,2,3,6,7],626982912⟩

private theorem verified0279_0039 : state0279_0039.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0040 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,5),(4,1,4)],[0,2,3,6,7],669253632⟩

private theorem verified0279_0040 : state0279_0040.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0041 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(5,0,6)],[0,2,3,4,6,7],437256192⟩

private theorem verified0279_0041 : state0279_0041.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0042 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(5,0,3)],[0,2,3,4,6,7],504102912⟩

private def saved0279_0042 : PriceSearch.Saved ledger0279 ranks0279 :=
  PriceSearch.Saved.insert state0279_0014 verified0279_0014 (
    PriceSearch.Saved.insert state0279_0015 verified0279_0015 (
    PriceSearch.Saved.insert state0279_0016 verified0279_0016 (
    PriceSearch.Saved.insert state0279_0017 verified0279_0017 (
    PriceSearch.Saved.insert state0279_0018 verified0279_0018 (
    PriceSearch.Saved.insert state0279_0019 verified0279_0019 (
    PriceSearch.Saved.insert state0279_0020 verified0279_0020 (
    PriceSearch.Saved.insert state0279_0021 verified0279_0021 (
    PriceSearch.Saved.insert state0279_0022 verified0279_0022 (
    PriceSearch.Saved.insert state0279_0023 verified0279_0023 (
    PriceSearch.Saved.insert state0279_0024 verified0279_0024 (
    PriceSearch.Saved.insert state0279_0025 verified0279_0025 (
    PriceSearch.Saved.insert state0279_0026 verified0279_0026 (
    PriceSearch.Saved.insert state0279_0027 verified0279_0027 (
    PriceSearch.Saved.insert state0279_0028 verified0279_0028 (
    PriceSearch.Saved.insert state0279_0029 verified0279_0029 (
    PriceSearch.Saved.insert state0279_0030 verified0279_0030 (
    PriceSearch.Saved.insert state0279_0031 verified0279_0031 (
    PriceSearch.Saved.insert state0279_0032 verified0279_0032 (
    PriceSearch.Saved.insert state0279_0033 verified0279_0033 (
    PriceSearch.Saved.insert state0279_0034 verified0279_0034 (
    PriceSearch.Saved.empty ledger0279 ranks0279)))))))))))))))))))))

private theorem verified0279_0042 : state0279_0042.Tested ledger0279 ranks0279 :=
  saved0279_0042.completes state0279_0042 (by decide +kernel)

private def state0279_0043 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(5,0,1)],[0,2,3,4,6,7],452984832⟩

private def saved0279_0043 : PriceSearch.Saved ledger0279 ranks0279 :=
  PriceSearch.Saved.insert state0279_0035 verified0279_0035 (
    PriceSearch.Saved.empty ledger0279 ranks0279)

private theorem verified0279_0043 : state0279_0043.Tested ledger0279 ranks0279 :=
  saved0279_0043.completes state0279_0043 (by decide +kernel)

private def state0279_0044 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(5,0,8)],[0,2,3,4,6,7],452984832⟩

private def saved0279_0044 : PriceSearch.Saved ledger0279 ranks0279 :=
  PriceSearch.Saved.insert state0279_0037 verified0279_0037 (
    PriceSearch.Saved.insert state0279_0038 verified0279_0038 (
    PriceSearch.Saved.insert state0279_0039 verified0279_0039 (
    PriceSearch.Saved.empty ledger0279 ranks0279)))

private theorem verified0279_0044 : state0279_0044.Tested ledger0279 ranks0279 :=
  saved0279_0044.completes state0279_0044 (by decide +kernel)

private def state0279_0045 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(5,0,4)],[0,2,3,4,6,7],452984832⟩

private theorem verified0279_0045 : state0279_0045.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0046 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(5,0,7)],[0,2,3,4,6,7],449052672⟩

private def saved0279_0046 : PriceSearch.Saved ledger0279 ranks0279 :=
  PriceSearch.Saved.insert state0279_0036 verified0279_0036 (
    PriceSearch.Saved.empty ledger0279 ranks0279)

private theorem verified0279_0046 : state0279_0046.Tested ledger0279 ranks0279 :=
  saved0279_0046.completes state0279_0046 (by decide +kernel)

private def state0279_0047 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(5,0,2)],[0,2,3,4,6,7],452984832⟩

private theorem verified0279_0047 : state0279_0047.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0048 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(5,0,5)],[0,2,3,4,6,7],441188352⟩

private def saved0279_0048 : PriceSearch.Saved ledger0279 ranks0279 :=
  PriceSearch.Saved.insert state0279_0040 verified0279_0040 (
    PriceSearch.Saved.empty ledger0279 ranks0279)

private theorem verified0279_0048 : state0279_0048.Tested ledger0279 ranks0279 :=
  saved0279_0048.completes state0279_0048 (by decide +kernel)

private def state0279_0049 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(5,8,3)],[0,2,3,4,6,7],394002432⟩

private theorem verified0279_0049 : state0279_0049.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0050 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(5,2,3)],[0,2,3,4,6,7],390070272⟩

private theorem verified0279_0050 : state0279_0050.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0051 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(5,4,3)],[0,2,3,4,6,7],394002432⟩

private theorem verified0279_0051 : state0279_0051.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0052 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(5,5,3)],[0,2,3,4,6,7],397934592⟩

private theorem verified0279_0052 : state0279_0052.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0053 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,8)],[0,2,3,4,5,6,7],193462272⟩

private theorem verified0279_0053 : state0279_0053.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0054 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,1)],[0,2,3,4,5,6,7],272105472⟩

private def saved0279_0054 : PriceSearch.Saved ledger0279 ranks0279 :=
  PriceSearch.Saved.insert state0279_0041 verified0279_0041 (
    PriceSearch.Saved.insert state0279_0042 verified0279_0042 (
    PriceSearch.Saved.insert state0279_0043 verified0279_0043 (
    PriceSearch.Saved.insert state0279_0044 verified0279_0044 (
    PriceSearch.Saved.insert state0279_0045 verified0279_0045 (
    PriceSearch.Saved.insert state0279_0046 verified0279_0046 (
    PriceSearch.Saved.insert state0279_0047 verified0279_0047 (
    PriceSearch.Saved.insert state0279_0048 verified0279_0048 (
    PriceSearch.Saved.insert state0279_0049 verified0279_0049 (
    PriceSearch.Saved.insert state0279_0050 verified0279_0050 (
    PriceSearch.Saved.insert state0279_0051 verified0279_0051 (
    PriceSearch.Saved.insert state0279_0052 verified0279_0052 (
    PriceSearch.Saved.empty ledger0279 ranks0279))))))))))))

private theorem verified0279_0054 : state0279_0054.Tested ledger0279 ranks0279 :=
  saved0279_0054.completes state0279_0054 (by decide +kernel)

private def state0279_0055 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,3)],[0,2,3,4,5,6,7],205258752⟩

private theorem verified0279_0055 : state0279_0055.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0056 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,4)],[0,2,3,4,5,6,7],197394432⟩

private theorem verified0279_0056 : state0279_0056.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0057 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,2)],[0,2,3,4,5,6,7],197394432⟩

private theorem verified0279_0057 : state0279_0057.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0058 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,5)],[0,2,3,4,5,6,7],193462272⟩

private theorem verified0279_0058 : state0279_0058.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0059 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,6)],[0,2,3,4,5,6,7],181665792⟩

private theorem verified0279_0059 : state0279_0059.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0060 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,7)],[0,2,3,4,5,6,7],177733632⟩

private theorem verified0279_0060 : state0279_0060.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0061 : PriceSearch.SearchPosition := ⟨7,8,[(1,2,1)],[0,2,3,4,5,6,7],162004992⟩

private theorem verified0279_0061 : state0279_0061.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0062 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,1)],[0,2,3,4,5,6,7],162004992⟩

private theorem verified0279_0062 : state0279_0062.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0063 : PriceSearch.SearchPosition := ⟨7,8,[(1,4,1)],[0,2,3,4,5,6,7],162004992⟩

private theorem verified0279_0063 : state0279_0063.Tested ledger0279 ranks0279 :=
  by decide +kernel

private def state0279_0064 : PriceSearch.SearchPosition := ledger0279.rootPosition

private def saved0279_0064 : PriceSearch.Saved ledger0279 ranks0279 :=
  PriceSearch.Saved.insert state0279_0053 verified0279_0053 (
    PriceSearch.Saved.insert state0279_0054 verified0279_0054 (
    PriceSearch.Saved.insert state0279_0055 verified0279_0055 (
    PriceSearch.Saved.insert state0279_0056 verified0279_0056 (
    PriceSearch.Saved.insert state0279_0057 verified0279_0057 (
    PriceSearch.Saved.insert state0279_0058 verified0279_0058 (
    PriceSearch.Saved.insert state0279_0059 verified0279_0059 (
    PriceSearch.Saved.insert state0279_0060 verified0279_0060 (
    PriceSearch.Saved.insert state0279_0061 verified0279_0061 (
    PriceSearch.Saved.insert state0279_0062 verified0279_0062 (
    PriceSearch.Saved.insert state0279_0063 verified0279_0063 (
    PriceSearch.Saved.empty ledger0279 ranks0279)))))))))))

private theorem verified0279_0064 : state0279_0064.Tested ledger0279 ranks0279 :=
  saved0279_0064.completes state0279_0064 (by decide +kernel)

theorem covered0279 : ledger0279.Certificate :=
  ledger0279.certificate_search ranks0279 checkedHeader0279 verified0279_0064

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0353 : ledger0353.sortedSlot ranks0353 0=true :=
  by decide +kernel

private theorem ordered_1_0353 : ledger0353.sortedSlot ranks0353 1=true :=
  by decide +kernel

private theorem ordered_2_0353 : ledger0353.sortedSlot ranks0353 2=true :=
  by decide +kernel

private theorem ordered_3_0353 : ledger0353.sortedSlot ranks0353 3=true :=
  by decide +kernel

private theorem ordered_4_0353 : ledger0353.sortedSlot ranks0353 4=true :=
  by decide +kernel

private theorem ordered_5_0353 : ledger0353.sortedSlot ranks0353 5=true :=
  by decide +kernel

private theorem ordered_6_0353 : ledger0353.sortedSlot ranks0353 6=true :=
  by decide +kernel

private theorem ordered_7_0353 : ledger0353.sortedSlot ranks0353 7=true :=
  by decide +kernel

private theorem names_0_0353 : ledger0353.coveredSlot ranks0353 0=true :=
  by decide +kernel

private theorem names_1_0353 : ledger0353.coveredSlot ranks0353 1=true :=
  by decide +kernel

private theorem names_2_0353 : ledger0353.coveredSlot ranks0353 2=true :=
  by decide +kernel

private theorem names_3_0353 : ledger0353.coveredSlot ranks0353 3=true :=
  by decide +kernel

private theorem names_4_0353 : ledger0353.coveredSlot ranks0353 4=true :=
  by decide +kernel

private theorem names_5_0353 : ledger0353.coveredSlot ranks0353 5=true :=
  by decide +kernel

private theorem names_6_0353 : ledger0353.coveredSlot ranks0353 6=true :=
  by decide +kernel

private theorem names_7_0353 : ledger0353.coveredSlot ranks0353 7=true :=
  by decide +kernel

private theorem checkedSlots0353 : ledger0353.slotChecks ranks0353=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0353.sortedSlot ranks0353 u && ledger0353.coveredSlot ranks0353 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0353,names_0_0353⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0353,names_1_0353⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0353,names_2_0353⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0353,names_3_0353⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0353,names_4_0353⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0353,names_5_0353⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0353,names_6_0353⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0353,names_7_0353⟩)

private theorem pairs0_0353 : (List.finRange 8).all (ledger0353.rawTestPair ranks0353 0)=true :=
  by decide +kernel

private theorem pairs1_0353 : (List.finRange 8).all (ledger0353.rawTestPair ranks0353 1)=true :=
  by decide +kernel

private theorem pairs2_0353 : (List.finRange 8).all (ledger0353.rawTestPair ranks0353 2)=true :=
  by decide +kernel

private theorem pairs3_0353 : (List.finRange 8).all (ledger0353.rawTestPair ranks0353 3)=true :=
  by decide +kernel

private theorem pair4_5_0353 : ledger0353.rawTestPair ranks0353 4 5=true :=
  by decide +kernel

private theorem pair4_6_0353 : ledger0353.rawTestPair ranks0353 4 6=true :=
  by decide +kernel

private theorem pair4_7_0353 : ledger0353.rawTestPair ranks0353 4 7=true :=
  by decide +kernel

private theorem pairs4_0353 : (List.finRange 8).all (ledger0353.rawTestPair ranks0353 4)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0353.rawTestPair ranks0353 4)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair4_5_0353 pair4_6_0353 pair4_7_0353

private theorem pairs5_0353 : (List.finRange 8).all (ledger0353.rawTestPair ranks0353 5)=true :=
  by decide +kernel

private theorem pairs6_0353 : (List.finRange 8).all (ledger0353.rawTestPair ranks0353 6)=true :=
  by decide +kernel

private theorem pairs7_0353 : (List.finRange 8).all (ledger0353.rawTestPair ranks0353 7)=true :=
  by decide +kernel

private theorem tail_0_0353 : ledger0353.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0353 : ledger0353.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0353 : ledger0353.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0353 : ledger0353.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0353 : ledger0353.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0353 : ledger0353.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0353 : ledger0353.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0353 : ledger0353.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0353 : ledger0353.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0353 : ledger0353.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0353 : ledger0353.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0353 : ledger0353.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0353 : ledger0353.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0353 : ledger0353.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0353 : ledger0353.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0353 : ledger0353.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0353 : ledger0353.searchHeader ranks0353=true :=
  ledger0353.header_of_parts ranks0353 checkedSlots0353
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0353.rawTestPair ranks0353 u)) pairs0_0353 pairs1_0353 pairs2_0353 pairs3_0353 pairs4_0353 pairs5_0353 pairs6_0353 pairs7_0353)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0353.tailWindow) tail_0_0353 tail_1_0353 tail_2_0353 tail_3_0353 tail_4_0353 tail_5_0353 tail_6_0353 tail_7_0353 tail_8_0353 tail_9_0353 tail_10_0353 tail_11_0353 tail_12_0353 tail_13_0353 tail_14_0353 tail_15_0353)

private def state0353_0000 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,1)],[0,1,2,3,4,5,6],254656512⟩

private theorem verified0353_0000 : state0353_0000.Tested ledger0353 ranks0353 :=
  by decide +kernel

private def state0353_0001 : PriceSearch.SearchPosition := ledger0353.rootPosition

private def saved0353_0001 : PriceSearch.Saved ledger0353 ranks0353 :=
  PriceSearch.Saved.insert state0353_0000 verified0353_0000 (
    PriceSearch.Saved.empty ledger0353 ranks0353)

private theorem verified0353_0001 : state0353_0001.Tested ledger0353 ranks0353 :=
  saved0353_0001.completes state0353_0001 (by decide +kernel)

theorem covered0353 : ledger0353.Certificate :=
  ledger0353.certificate_search ranks0353 checkedHeader0353 verified0353_0001

private theorem ordered_0_0345 : ledger0345.sortedSlot ranks0345 0=true :=
  by decide +kernel

private theorem ordered_1_0345 : ledger0345.sortedSlot ranks0345 1=true :=
  by decide +kernel

private theorem ordered_2_0345 : ledger0345.sortedSlot ranks0345 2=true :=
  by decide +kernel

private theorem ordered_3_0345 : ledger0345.sortedSlot ranks0345 3=true :=
  by decide +kernel

private theorem ordered_4_0345 : ledger0345.sortedSlot ranks0345 4=true :=
  by decide +kernel

private theorem ordered_5_0345 : ledger0345.sortedSlot ranks0345 5=true :=
  by decide +kernel

private theorem ordered_6_0345 : ledger0345.sortedSlot ranks0345 6=true :=
  by decide +kernel

private theorem ordered_7_0345 : ledger0345.sortedSlot ranks0345 7=true :=
  by decide +kernel

private theorem names_0_0345 : ledger0345.coveredSlot ranks0345 0=true :=
  by decide +kernel

private theorem names_1_0345 : ledger0345.coveredSlot ranks0345 1=true :=
  by decide +kernel

private theorem names_2_0345 : ledger0345.coveredSlot ranks0345 2=true :=
  by decide +kernel

private theorem names_3_0345 : ledger0345.coveredSlot ranks0345 3=true :=
  by decide +kernel

private theorem names_4_0345 : ledger0345.coveredSlot ranks0345 4=true :=
  by decide +kernel

private theorem names_5_0345 : ledger0345.coveredSlot ranks0345 5=true :=
  by decide +kernel

private theorem names_6_0345 : ledger0345.coveredSlot ranks0345 6=true :=
  by decide +kernel

private theorem names_7_0345 : ledger0345.coveredSlot ranks0345 7=true :=
  by decide +kernel

private theorem checkedSlots0345 : ledger0345.slotChecks ranks0345=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0345.sortedSlot ranks0345 u && ledger0345.coveredSlot ranks0345 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0345,names_0_0345⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0345,names_1_0345⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0345,names_2_0345⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0345,names_3_0345⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0345,names_4_0345⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0345,names_5_0345⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0345,names_6_0345⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0345,names_7_0345⟩)

private theorem pair0_2_0345 : ledger0345.rawTestPair ranks0345 0 2=true :=
  by decide +kernel

private theorem pairs0_0345 : (List.finRange 8).all (ledger0345.rawTestPair ranks0345 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0345.rawTestPair ranks0345 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0345 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0345 : (List.finRange 8).all (ledger0345.rawTestPair ranks0345 1)=true :=
  by decide +kernel

private theorem pair2_3_0345 : ledger0345.rawTestPair ranks0345 2 3=true :=
  by decide +kernel

private theorem pair2_4_0345 : ledger0345.rawTestPair ranks0345 2 4=true :=
  by decide +kernel

private theorem pair2_5_0345 : ledger0345.rawTestPair ranks0345 2 5=true :=
  by decide +kernel

private theorem pair2_6_0345 : ledger0345.rawTestPair ranks0345 2 6=true :=
  by decide +kernel

private theorem pair2_7_0345 : ledger0345.rawTestPair ranks0345 2 7=true :=
  by decide +kernel

private theorem pairs2_0345 : (List.finRange 8).all (ledger0345.rawTestPair ranks0345 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0345.rawTestPair ranks0345 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0345 pair2_4_0345 pair2_5_0345 pair2_6_0345 pair2_7_0345

private theorem pairs3_0345 : (List.finRange 8).all (ledger0345.rawTestPair ranks0345 3)=true :=
  by decide +kernel

private theorem pairs4_0345 : (List.finRange 8).all (ledger0345.rawTestPair ranks0345 4)=true :=
  by decide +kernel

private theorem pairs5_0345 : (List.finRange 8).all (ledger0345.rawTestPair ranks0345 5)=true :=
  by decide +kernel

private theorem pairs6_0345 : (List.finRange 8).all (ledger0345.rawTestPair ranks0345 6)=true :=
  by decide +kernel

private theorem pairs7_0345 : (List.finRange 8).all (ledger0345.rawTestPair ranks0345 7)=true :=
  by decide +kernel

private theorem tail_0_0345 : ledger0345.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0345 : ledger0345.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0345 : ledger0345.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0345 : ledger0345.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0345 : ledger0345.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0345 : ledger0345.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0345 : ledger0345.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0345 : ledger0345.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0345 : ledger0345.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0345 : ledger0345.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0345 : ledger0345.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0345 : ledger0345.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0345 : ledger0345.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0345 : ledger0345.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0345 : ledger0345.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0345 : ledger0345.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0345 : ledger0345.searchHeader ranks0345=true :=
  ledger0345.header_of_parts ranks0345 checkedSlots0345
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0345.rawTestPair ranks0345 u)) pairs0_0345 pairs1_0345 pairs2_0345 pairs3_0345 pairs4_0345 pairs5_0345 pairs6_0345 pairs7_0345)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0345.tailWindow) tail_0_0345 tail_1_0345 tail_2_0345 tail_3_0345 tail_4_0345 tail_5_0345 tail_6_0345 tail_7_0345 tail_8_0345 tail_9_0345 tail_10_0345 tail_11_0345 tail_12_0345 tail_13_0345 tail_14_0345 tail_15_0345)

private def state0345_0000 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,0,2)],[0,2,4,5,6,7],475680768⟩

private theorem verified0345_0000 : state0345_0000.Tested ledger0345 ranks0345 :=
  by decide +kernel

private def state0345_0001 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,1)],[0,2,3,4,5,6,7],256376832⟩

private def saved0345_0001 : PriceSearch.Saved ledger0345 ranks0345 :=
  PriceSearch.Saved.insert state0345_0000 verified0345_0000 (
    PriceSearch.Saved.empty ledger0345 ranks0345)

private theorem verified0345_0001 : state0345_0001.Tested ledger0345 ranks0345 :=
  saved0345_0001.completes state0345_0001 (by decide +kernel)

private def state0345_0002 : PriceSearch.SearchPosition := ledger0345.rootPosition

private def saved0345_0002 : PriceSearch.Saved ledger0345 ranks0345 :=
  PriceSearch.Saved.insert state0345_0001 verified0345_0001 (
    PriceSearch.Saved.empty ledger0345 ranks0345)

private theorem verified0345_0002 : state0345_0002.Tested ledger0345 ranks0345 :=
  saved0345_0002.completes state0345_0002 (by decide +kernel)

theorem covered0345 : ledger0345.Certificate :=
  ledger0345.certificate_search ranks0345 checkedHeader0345 verified0345_0002

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0333 : ledger0333.sortedSlot ranks0333 0=true :=
  by decide +kernel

private theorem ordered_1_0333 : ledger0333.sortedSlot ranks0333 1=true :=
  by decide +kernel

private theorem ordered_2_0333 : ledger0333.sortedSlot ranks0333 2=true :=
  by decide +kernel

private theorem ordered_3_0333 : ledger0333.sortedSlot ranks0333 3=true :=
  by decide +kernel

private theorem ordered_4_0333 : ledger0333.sortedSlot ranks0333 4=true :=
  by decide +kernel

private theorem ordered_5_0333 : ledger0333.sortedSlot ranks0333 5=true :=
  by decide +kernel

private theorem ordered_6_0333 : ledger0333.sortedSlot ranks0333 6=true :=
  by decide +kernel

private theorem ordered_7_0333 : ledger0333.sortedSlot ranks0333 7=true :=
  by decide +kernel

private theorem names_0_0333 : ledger0333.coveredSlot ranks0333 0=true :=
  by decide +kernel

private theorem names_1_0333 : ledger0333.coveredSlot ranks0333 1=true :=
  by decide +kernel

private theorem names_2_0333 : ledger0333.coveredSlot ranks0333 2=true :=
  by decide +kernel

private theorem names_3_0333 : ledger0333.coveredSlot ranks0333 3=true :=
  by decide +kernel

private theorem names_4_0333 : ledger0333.coveredSlot ranks0333 4=true :=
  by decide +kernel

private theorem names_5_0333 : ledger0333.coveredSlot ranks0333 5=true :=
  by decide +kernel

private theorem names_6_0333 : ledger0333.coveredSlot ranks0333 6=true :=
  by decide +kernel

private theorem names_7_0333 : ledger0333.coveredSlot ranks0333 7=true :=
  by decide +kernel

private theorem checkedSlots0333 : ledger0333.slotChecks ranks0333=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0333.sortedSlot ranks0333 u && ledger0333.coveredSlot ranks0333 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0333,names_0_0333⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0333,names_1_0333⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0333,names_2_0333⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0333,names_3_0333⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0333,names_4_0333⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0333,names_5_0333⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0333,names_6_0333⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0333,names_7_0333⟩)

private theorem pair0_2_0333 : ledger0333.rawTestPair ranks0333 0 2=true :=
  by decide +kernel

private theorem pairs0_0333 : (List.finRange 8).all (ledger0333.rawTestPair ranks0333 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0333.rawTestPair ranks0333 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0333 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0333 : (List.finRange 8).all (ledger0333.rawTestPair ranks0333 1)=true :=
  by decide +kernel

private theorem pair2_3_0333 : ledger0333.rawTestPair ranks0333 2 3=true :=
  by decide +kernel

private theorem pair2_4_0333 : ledger0333.rawTestPair ranks0333 2 4=true :=
  by decide +kernel

private theorem pair2_5_0333 : ledger0333.rawTestPair ranks0333 2 5=true :=
  by decide +kernel

private theorem pair2_6_0333 : ledger0333.rawTestPair ranks0333 2 6=true :=
  by decide +kernel

private theorem pair2_7_0333 : ledger0333.rawTestPair ranks0333 2 7=true :=
  by decide +kernel

private theorem pairs2_0333 : (List.finRange 8).all (ledger0333.rawTestPair ranks0333 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0333.rawTestPair ranks0333 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0333 pair2_4_0333 pair2_5_0333 pair2_6_0333 pair2_7_0333

private theorem pairs3_0333 : (List.finRange 8).all (ledger0333.rawTestPair ranks0333 3)=true :=
  by decide +kernel

private theorem pairs4_0333 : (List.finRange 8).all (ledger0333.rawTestPair ranks0333 4)=true :=
  by decide +kernel

private theorem pairs5_0333 : (List.finRange 8).all (ledger0333.rawTestPair ranks0333 5)=true :=
  by decide +kernel

private theorem pairs6_0333 : (List.finRange 8).all (ledger0333.rawTestPair ranks0333 6)=true :=
  by decide +kernel

private theorem pairs7_0333 : (List.finRange 8).all (ledger0333.rawTestPair ranks0333 7)=true :=
  by decide +kernel

private theorem tail_0_0333 : ledger0333.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0333 : ledger0333.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0333 : ledger0333.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0333 : ledger0333.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0333 : ledger0333.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0333 : ledger0333.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0333 : ledger0333.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0333 : ledger0333.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0333 : ledger0333.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0333 : ledger0333.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0333 : ledger0333.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0333 : ledger0333.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0333 : ledger0333.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0333 : ledger0333.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0333 : ledger0333.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0333 : ledger0333.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0333 : ledger0333.searchHeader ranks0333=true :=
  ledger0333.header_of_parts ranks0333 checkedSlots0333
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0333.rawTestPair ranks0333 u)) pairs0_0333 pairs1_0333 pairs2_0333 pairs3_0333 pairs4_0333 pairs5_0333 pairs6_0333 pairs7_0333)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0333.tailWindow) tail_0_0333 tail_1_0333 tail_2_0333 tail_3_0333 tail_4_0333 tail_5_0333 tail_6_0333 tail_7_0333 tail_8_0333 tail_9_0333 tail_10_0333 tail_11_0333 tail_12_0333 tail_13_0333 tail_14_0333 tail_15_0333)

private def state0333_0000 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(5,0,3)],[0,2,3,6,7],708870144⟩

private theorem verified0333_0000 : state0333_0000.Tested ledger0333 ranks0333 :=
  by decide +kernel

private def state0333_0001 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,4)],[0,2,3,5,6,7],483913728⟩

private def saved0333_0001 : PriceSearch.Saved ledger0333 ranks0333 :=
  PriceSearch.Saved.insert state0333_0000 verified0333_0000 (
    PriceSearch.Saved.empty ledger0333 ranks0333)

private theorem verified0333_0001 : state0333_0001.Tested ledger0333 ranks0333 :=
  saved0333_0001.completes state0333_0001 (by decide +kernel)

private def state0333_0002 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(4,1,10)],[0,2,3,5,6,7],430669824⟩

private theorem verified0333_0002 : state0333_0002.Tested ledger0333 ranks0333 :=
  by decide +kernel

private def state0333_0003 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,5)],[0,2,3,5,6,7],428212224⟩

private theorem verified0333_0003 : state0333_0003.Tested ledger0333 ranks0333 :=
  by decide +kernel

private def state0333_0004 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,1)],[0,2,3,4,5,6,7],254656512⟩

private def saved0333_0004 : PriceSearch.Saved ledger0333 ranks0333 :=
  PriceSearch.Saved.insert state0333_0001 verified0333_0001 (
    PriceSearch.Saved.insert state0333_0002 verified0333_0002 (
    PriceSearch.Saved.insert state0333_0003 verified0333_0003 (
    PriceSearch.Saved.empty ledger0333 ranks0333)))

private theorem verified0333_0004 : state0333_0004.Tested ledger0333 ranks0333 :=
  saved0333_0004.completes state0333_0004 (by decide +kernel)

private def state0333_0005 : PriceSearch.SearchPosition := ledger0333.rootPosition

private def saved0333_0005 : PriceSearch.Saved ledger0333 ranks0333 :=
  PriceSearch.Saved.insert state0333_0004 verified0333_0004 (
    PriceSearch.Saved.empty ledger0333 ranks0333)

private theorem verified0333_0005 : state0333_0005.Tested ledger0333 ranks0333 :=
  saved0333_0005.completes state0333_0005 (by decide +kernel)

theorem covered0333 : ledger0333.Certificate :=
  ledger0333.certificate_search ranks0333 checkedHeader0333 verified0333_0005

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0324 : ledger0324.sortedSlot ranks0324 0=true :=
  by decide +kernel

private theorem ordered_1_0324 : ledger0324.sortedSlot ranks0324 1=true :=
  by decide +kernel

private theorem ordered_2_0324 : ledger0324.sortedSlot ranks0324 2=true :=
  by decide +kernel

private theorem ordered_3_0324 : ledger0324.sortedSlot ranks0324 3=true :=
  by decide +kernel

private theorem ordered_4_0324 : ledger0324.sortedSlot ranks0324 4=true :=
  by decide +kernel

private theorem ordered_5_0324 : ledger0324.sortedSlot ranks0324 5=true :=
  by decide +kernel

private theorem ordered_6_0324 : ledger0324.sortedSlot ranks0324 6=true :=
  by decide +kernel

private theorem ordered_7_0324 : ledger0324.sortedSlot ranks0324 7=true :=
  by decide +kernel

private theorem names_0_0324 : ledger0324.coveredSlot ranks0324 0=true :=
  by decide +kernel

private theorem names_1_0324 : ledger0324.coveredSlot ranks0324 1=true :=
  by decide +kernel

private theorem names_2_0324 : ledger0324.coveredSlot ranks0324 2=true :=
  by decide +kernel

private theorem names_3_0324 : ledger0324.coveredSlot ranks0324 3=true :=
  by decide +kernel

private theorem names_4_0324 : ledger0324.coveredSlot ranks0324 4=true :=
  by decide +kernel

private theorem names_5_0324 : ledger0324.coveredSlot ranks0324 5=true :=
  by decide +kernel

private theorem names_6_0324 : ledger0324.coveredSlot ranks0324 6=true :=
  by decide +kernel

private theorem names_7_0324 : ledger0324.coveredSlot ranks0324 7=true :=
  by decide +kernel

private theorem checkedSlots0324 : ledger0324.slotChecks ranks0324=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0324.sortedSlot ranks0324 u && ledger0324.coveredSlot ranks0324 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0324,names_0_0324⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0324,names_1_0324⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0324,names_2_0324⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0324,names_3_0324⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0324,names_4_0324⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0324,names_5_0324⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0324,names_6_0324⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0324,names_7_0324⟩)

private theorem pair0_2_0324 : ledger0324.rawTestPair ranks0324 0 2=true :=
  by decide +kernel

private theorem pairs0_0324 : (List.finRange 8).all (ledger0324.rawTestPair ranks0324 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0324.rawTestPair ranks0324 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0324 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0324 : (List.finRange 8).all (ledger0324.rawTestPair ranks0324 1)=true :=
  by decide +kernel

private theorem pair2_3_0324 : ledger0324.rawTestPair ranks0324 2 3=true :=
  by decide +kernel

private theorem pair2_4_0324 : ledger0324.rawTestPair ranks0324 2 4=true :=
  by decide +kernel

private theorem pair2_5_0324 : ledger0324.rawTestPair ranks0324 2 5=true :=
  by decide +kernel

private theorem pair2_6_0324 : ledger0324.rawTestPair ranks0324 2 6=true :=
  by decide +kernel

private theorem pair2_7_0324 : ledger0324.rawTestPair ranks0324 2 7=true :=
  by decide +kernel

private theorem pairs2_0324 : (List.finRange 8).all (ledger0324.rawTestPair ranks0324 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0324.rawTestPair ranks0324 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0324 pair2_4_0324 pair2_5_0324 pair2_6_0324 pair2_7_0324

private theorem pairs3_0324 : (List.finRange 8).all (ledger0324.rawTestPair ranks0324 3)=true :=
  by decide +kernel

private theorem pairs4_0324 : (List.finRange 8).all (ledger0324.rawTestPair ranks0324 4)=true :=
  by decide +kernel

private theorem pairs5_0324 : (List.finRange 8).all (ledger0324.rawTestPair ranks0324 5)=true :=
  by decide +kernel

private theorem pairs6_0324 : (List.finRange 8).all (ledger0324.rawTestPair ranks0324 6)=true :=
  by decide +kernel

private theorem pairs7_0324 : (List.finRange 8).all (ledger0324.rawTestPair ranks0324 7)=true :=
  by decide +kernel

private theorem tail_0_0324 : ledger0324.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0324 : ledger0324.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0324 : ledger0324.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0324 : ledger0324.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0324 : ledger0324.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0324 : ledger0324.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0324 : ledger0324.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0324 : ledger0324.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0324 : ledger0324.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0324 : ledger0324.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0324 : ledger0324.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0324 : ledger0324.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0324 : ledger0324.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0324 : ledger0324.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0324 : ledger0324.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0324 : ledger0324.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0324 : ledger0324.searchHeader ranks0324=true :=
  ledger0324.header_of_parts ranks0324 checkedSlots0324
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0324.rawTestPair ranks0324 u)) pairs0_0324 pairs1_0324 pairs2_0324 pairs3_0324 pairs4_0324 pairs5_0324 pairs6_0324 pairs7_0324)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0324.tailWindow) tail_0_0324 tail_1_0324 tail_2_0324 tail_3_0324 tail_4_0324 tail_5_0324 tail_6_0324 tail_7_0324 tail_8_0324 tail_9_0324 tail_10_0324 tail_11_0324 tail_12_0324 tail_13_0324 tail_14_0324 tail_15_0324)

private def state0324_0000 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(5,0,3),(4,1,4)],[0,2,6,7],919732224⟩

private theorem verified0324_0000 : state0324_0000.Tested ledger0324 ranks0324 :=
  by decide +kernel

private def state0324_0001 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(3,0,2),(5,0,3)],[0,2,4,6,7],709607424⟩

private def saved0324_0001 : PriceSearch.Saved ledger0324 ranks0324 :=
  PriceSearch.Saved.insert state0324_0000 verified0324_0000 (
    PriceSearch.Saved.empty ledger0324 ranks0324)

private theorem verified0324_0001 : state0324_0001.Tested ledger0324 ranks0324 :=
  saved0324_0001.completes state0324_0001 (by decide +kernel)

private def state0324_0002 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(3,0,2),(5,0,10)],[0,2,4,6,7],647983104⟩

private theorem verified0324_0002 : state0324_0002.Tested ledger0324 ranks0324 :=
  by decide +kernel

private def state0324_0003 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,0,2)],[0,2,4,5,6,7],487514112⟩

private def saved0324_0003 : PriceSearch.Saved ledger0324 ranks0324 :=
  PriceSearch.Saved.insert state0324_0001 verified0324_0001 (
    PriceSearch.Saved.insert state0324_0002 verified0324_0002 (
    PriceSearch.Saved.empty ledger0324 ranks0324))

private theorem verified0324_0003 : state0324_0003.Tested ledger0324 ranks0324 :=
  saved0324_0003.completes state0324_0003 (by decide +kernel)

private def state0324_0004 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(3,0,10)],[0,2,4,5,6,7],434577408⟩

private theorem verified0324_0004 : state0324_0004.Tested ledger0324 ranks0324 :=
  by decide +kernel

private def state0324_0005 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,0,9)],[0,2,4,5,6,7],429846528⟩

private theorem verified0324_0005 : state0324_0005.Tested ledger0324 ranks0324 :=
  by decide +kernel

private def state0324_0006 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,0,3)],[0,2,4,5,6,7],434208768⟩

private theorem verified0324_0006 : state0324_0006.Tested ledger0324 ranks0324 :=
  by decide +kernel

private def state0324_0007 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,0,6)],[0,2,4,5,6,7],426528768⟩

private theorem verified0324_0007 : state0324_0007.Tested ledger0324 ranks0324 :=
  by decide +kernel

private def state0324_0008 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,1)],[0,2,3,4,5,6,7],258097152⟩

private def saved0324_0008 : PriceSearch.Saved ledger0324 ranks0324 :=
  PriceSearch.Saved.insert state0324_0003 verified0324_0003 (
    PriceSearch.Saved.insert state0324_0004 verified0324_0004 (
    PriceSearch.Saved.insert state0324_0005 verified0324_0005 (
    PriceSearch.Saved.insert state0324_0006 verified0324_0006 (
    PriceSearch.Saved.insert state0324_0007 verified0324_0007 (
    PriceSearch.Saved.empty ledger0324 ranks0324)))))

private theorem verified0324_0008 : state0324_0008.Tested ledger0324 ranks0324 :=
  saved0324_0008.completes state0324_0008 (by decide +kernel)

private def state0324_0009 : PriceSearch.SearchPosition := ledger0324.rootPosition

private def saved0324_0009 : PriceSearch.Saved ledger0324 ranks0324 :=
  PriceSearch.Saved.insert state0324_0008 verified0324_0008 (
    PriceSearch.Saved.empty ledger0324 ranks0324)

private theorem verified0324_0009 : state0324_0009.Tested ledger0324 ranks0324 :=
  saved0324_0009.completes state0324_0009 (by decide +kernel)

theorem covered0324 : ledger0324.Certificate :=
  ledger0324.certificate_search ranks0324 checkedHeader0324 verified0324_0009

end Levine.BookPair.PriceChecks
