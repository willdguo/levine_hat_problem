import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceData.Part005
import Levine.BookPairPriceData.Part007
import Levine.BookPairPriceData.Part008
import Levine.BookPairPriceRankData.Part005
import Levine.BookPairPriceRankData.Part007
import Levine.BookPairPriceRankData.Part008
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0012 : ledger0012.sortedSlot ranks0012 0=true :=
  by kernel_check_true

private theorem ordered_1_0012 : ledger0012.sortedSlot ranks0012 1=true :=
  by kernel_check_true

private theorem ordered_2_0012 : ledger0012.sortedSlot ranks0012 2=true :=
  by kernel_check_true

private theorem ordered_3_0012 : ledger0012.sortedSlot ranks0012 3=true :=
  by kernel_check_true

private theorem ordered_4_0012 : ledger0012.sortedSlot ranks0012 4=true :=
  by kernel_check_true

private theorem ordered_5_0012 : ledger0012.sortedSlot ranks0012 5=true :=
  by kernel_check_true

private theorem ordered_6_0012 : ledger0012.sortedSlot ranks0012 6=true :=
  by kernel_check_true

private theorem ordered_7_0012 : ledger0012.sortedSlot ranks0012 7=true :=
  by kernel_check_true

private theorem names_0_0012 : ledger0012.coveredSlot ranks0012 0=true :=
  by kernel_check_true

private theorem names_1_0012 : ledger0012.coveredSlot ranks0012 1=true :=
  by kernel_check_true

private theorem names_2_0012 : ledger0012.coveredSlot ranks0012 2=true :=
  by kernel_check_true

private theorem names_3_0012 : ledger0012.coveredSlot ranks0012 3=true :=
  by kernel_check_true

private theorem names_4_0012 : ledger0012.coveredSlot ranks0012 4=true :=
  by kernel_check_true

private theorem names_5_0012 : ledger0012.coveredSlot ranks0012 5=true :=
  by kernel_check_true

private theorem names_6_0012 : ledger0012.coveredSlot ranks0012 6=true :=
  by kernel_check_true

private theorem names_7_0012 : ledger0012.coveredSlot ranks0012 7=true :=
  by kernel_check_true

private theorem checkedSlots0012 : ledger0012.slotChecks ranks0012=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0012.sortedSlot ranks0012 u && ledger0012.coveredSlot ranks0012 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0012,names_0_0012⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0012,names_1_0012⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0012,names_2_0012⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0012,names_3_0012⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0012,names_4_0012⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0012,names_5_0012⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0012,names_6_0012⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0012,names_7_0012⟩)

private theorem pairs0_0012 : (List.finRange 8).all (ledger0012.rawTestPair ranks0012 0)=true :=
  by kernel_check_true

private theorem pairs1_0012 : (List.finRange 8).all (ledger0012.rawTestPair ranks0012 1)=true :=
  by kernel_check_true

private theorem pair2_6_0012 : ledger0012.rawTestPair ranks0012 2 6=true :=
  by kernel_check_true

private theorem pairs2_0012 : (List.finRange 8).all (ledger0012.rawTestPair ranks0012 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0012.rawTestPair ranks0012 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_6_0012 (by decide +kernel)

private theorem pairs3_0012 : (List.finRange 8).all (ledger0012.rawTestPair ranks0012 3)=true :=
  by kernel_check_true

private theorem pairs4_0012 : (List.finRange 8).all (ledger0012.rawTestPair ranks0012 4)=true :=
  by kernel_check_true

private theorem pairs5_0012 : (List.finRange 8).all (ledger0012.rawTestPair ranks0012 5)=true :=
  by kernel_check_true

private theorem pairs6_0012 : (List.finRange 8).all (ledger0012.rawTestPair ranks0012 6)=true :=
  by kernel_check_true

private theorem pairs7_0012 : (List.finRange 8).all (ledger0012.rawTestPair ranks0012 7)=true :=
  by kernel_check_true

private theorem tail_0_0012 : ledger0012.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0012 : ledger0012.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0012 : ledger0012.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0012 : ledger0012.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0012 : ledger0012.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0012 : ledger0012.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0012 : ledger0012.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0012 : ledger0012.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0012 : ledger0012.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0012 : ledger0012.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0012 : ledger0012.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0012 : ledger0012.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0012 : ledger0012.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0012 : ledger0012.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0012 : ledger0012.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0012 : ledger0012.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0012 : ledger0012.searchHeader ranks0012=true :=
  ledger0012.header_of_parts ranks0012 checkedSlots0012
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0012.rawTestPair ranks0012 u)) pairs0_0012 pairs1_0012 pairs2_0012 pairs3_0012 pairs4_0012 pairs5_0012 pairs6_0012 pairs7_0012)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0012.tailWindow) tail_0_0012 tail_1_0012 tail_2_0012 tail_3_0012 tail_4_0012 tail_5_0012 tail_6_0012 tail_7_0012 tail_8_0012 tail_9_0012 tail_10_0012 tail_11_0012 tail_12_0012 tail_13_0012 tail_14_0012 tail_15_0012)

private def state0012_0000 : PriceSearch.SearchPosition := ledger0012.rootPosition

private theorem verified0012_0000 : state0012_0000.Tested ledger0012 ranks0012 :=
  by decide +kernel

theorem covered0012 : ledger0012.Certificate :=
  ledger0012.certificate_search ranks0012 checkedHeader0012 verified0012_0000

private theorem ordered_0_0011 : ledger0011.sortedSlot ranks0011 0=true :=
  by kernel_check_true

private theorem ordered_1_0011 : ledger0011.sortedSlot ranks0011 1=true :=
  by kernel_check_true

private theorem ordered_2_0011 : ledger0011.sortedSlot ranks0011 2=true :=
  by kernel_check_true

private theorem ordered_3_0011 : ledger0011.sortedSlot ranks0011 3=true :=
  by kernel_check_true

private theorem ordered_4_0011 : ledger0011.sortedSlot ranks0011 4=true :=
  by kernel_check_true

private theorem ordered_5_0011 : ledger0011.sortedSlot ranks0011 5=true :=
  by kernel_check_true

private theorem ordered_6_0011 : ledger0011.sortedSlot ranks0011 6=true :=
  by kernel_check_true

private theorem ordered_7_0011 : ledger0011.sortedSlot ranks0011 7=true :=
  by kernel_check_true

private theorem names_0_0011 : ledger0011.coveredSlot ranks0011 0=true :=
  by kernel_check_true

private theorem names_1_0011 : ledger0011.coveredSlot ranks0011 1=true :=
  by kernel_check_true

private theorem names_2_0011 : ledger0011.coveredSlot ranks0011 2=true :=
  by kernel_check_true

private theorem names_3_0011 : ledger0011.coveredSlot ranks0011 3=true :=
  by kernel_check_true

private theorem names_4_0011 : ledger0011.coveredSlot ranks0011 4=true :=
  by kernel_check_true

private theorem names_5_0011 : ledger0011.coveredSlot ranks0011 5=true :=
  by kernel_check_true

private theorem names_6_0011 : ledger0011.coveredSlot ranks0011 6=true :=
  by kernel_check_true

private theorem names_7_0011 : ledger0011.coveredSlot ranks0011 7=true :=
  by kernel_check_true

private theorem checkedSlots0011 : ledger0011.slotChecks ranks0011=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0011.sortedSlot ranks0011 u && ledger0011.coveredSlot ranks0011 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0011,names_0_0011⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0011,names_1_0011⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0011,names_2_0011⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0011,names_3_0011⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0011,names_4_0011⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0011,names_5_0011⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0011,names_6_0011⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0011,names_7_0011⟩)

private theorem pairs0_0011 : (List.finRange 8).all (ledger0011.rawTestPair ranks0011 0)=true :=
  by kernel_check_true

private theorem pairs1_0011 : (List.finRange 8).all (ledger0011.rawTestPair ranks0011 1)=true :=
  by kernel_check_true

private theorem pairs2_0011 : (List.finRange 8).all (ledger0011.rawTestPair ranks0011 2)=true :=
  by kernel_check_true

private theorem pairs3_0011 : (List.finRange 8).all (ledger0011.rawTestPair ranks0011 3)=true :=
  by kernel_check_true

private theorem pairs4_0011 : (List.finRange 8).all (ledger0011.rawTestPair ranks0011 4)=true :=
  by kernel_check_true

private theorem pairs5_0011 : (List.finRange 8).all (ledger0011.rawTestPair ranks0011 5)=true :=
  by kernel_check_true

private theorem pairs6_0011 : (List.finRange 8).all (ledger0011.rawTestPair ranks0011 6)=true :=
  by kernel_check_true

private theorem pairs7_0011 : (List.finRange 8).all (ledger0011.rawTestPair ranks0011 7)=true :=
  by kernel_check_true

private theorem tail_0_0011 : ledger0011.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0011 : ledger0011.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0011 : ledger0011.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0011 : ledger0011.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0011 : ledger0011.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0011 : ledger0011.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0011 : ledger0011.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0011 : ledger0011.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0011 : ledger0011.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0011 : ledger0011.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0011 : ledger0011.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0011 : ledger0011.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0011 : ledger0011.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0011 : ledger0011.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0011 : ledger0011.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0011 : ledger0011.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0011 : ledger0011.searchHeader ranks0011=true :=
  ledger0011.header_of_parts ranks0011 checkedSlots0011
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0011.rawTestPair ranks0011 u)) pairs0_0011 pairs1_0011 pairs2_0011 pairs3_0011 pairs4_0011 pairs5_0011 pairs6_0011 pairs7_0011)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0011.tailWindow) tail_0_0011 tail_1_0011 tail_2_0011 tail_3_0011 tail_4_0011 tail_5_0011 tail_6_0011 tail_7_0011 tail_8_0011 tail_9_0011 tail_10_0011 tail_11_0011 tail_12_0011 tail_13_0011 tail_14_0011 tail_15_0011)

private def state0011_0000 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,0,2)],[0,2,4,5,6,7],443154432⟩

private theorem verified0011_0000 : state0011_0000.Tested ledger0011 ranks0011 :=
  by decide +kernel

private def state0011_0001 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,3)],[0,2,3,4,5,6,7],220987392⟩

private theorem verified0011_0001 : state0011_0001.Tested ledger0011 ranks0011 :=
  by decide +kernel

private def state0011_0002 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,1)],[0,2,3,4,5,6,7],230817792⟩

private def saved0011_0002 : PriceSearch.Saved ledger0011 ranks0011 :=
  PriceSearch.Saved.insert state0011_0000 verified0011_0000 (
    PriceSearch.Saved.empty ledger0011 ranks0011)

private theorem verified0011_0002 : state0011_0002.Tested ledger0011 ranks0011 :=
  saved0011_0002.completes state0011_0002 (by decide +kernel)

private def state0011_0003 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,2)],[0,2,3,4,5,6,7],219021312⟩

private theorem verified0011_0003 : state0011_0003.Tested ledger0011 ranks0011 :=
  by decide +kernel

private def state0011_0004 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,9)],[0,2,3,4,5,6,7],204275712⟩

private theorem verified0011_0004 : state0011_0004.Tested ledger0011 ranks0011 :=
  by decide +kernel

private def state0011_0005 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,5)],[0,2,3,4,5,6,7],207224832⟩

private theorem verified0011_0005 : state0011_0005.Tested ledger0011 ranks0011 :=
  by decide +kernel

private def state0011_0006 : PriceSearch.SearchPosition := ledger0011.rootPosition

private def saved0011_0006 : PriceSearch.Saved ledger0011 ranks0011 :=
  PriceSearch.Saved.insert state0011_0001 verified0011_0001 (
    PriceSearch.Saved.insert state0011_0002 verified0011_0002 (
    PriceSearch.Saved.insert state0011_0003 verified0011_0003 (
    PriceSearch.Saved.insert state0011_0004 verified0011_0004 (
    PriceSearch.Saved.insert state0011_0005 verified0011_0005 (
    PriceSearch.Saved.empty ledger0011 ranks0011)))))

private theorem verified0011_0006 : state0011_0006.Tested ledger0011 ranks0011 :=
  saved0011_0006.completes state0011_0006 (by decide +kernel)

theorem covered0011 : ledger0011.Certificate :=
  ledger0011.certificate_search ranks0011 checkedHeader0011 verified0011_0006

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0009 : ledger0009.sortedSlot ranks0009 0=true :=
  by kernel_check_true

private theorem ordered_1_0009 : ledger0009.sortedSlot ranks0009 1=true :=
  by kernel_check_true

private theorem ordered_2_0009 : ledger0009.sortedSlot ranks0009 2=true :=
  by kernel_check_true

private theorem ordered_3_0009 : ledger0009.sortedSlot ranks0009 3=true :=
  by kernel_check_true

private theorem ordered_4_0009 : ledger0009.sortedSlot ranks0009 4=true :=
  by kernel_check_true

private theorem ordered_5_0009 : ledger0009.sortedSlot ranks0009 5=true :=
  by kernel_check_true

private theorem ordered_6_0009 : ledger0009.sortedSlot ranks0009 6=true :=
  by kernel_check_true

private theorem ordered_7_0009 : ledger0009.sortedSlot ranks0009 7=true :=
  by kernel_check_true

private theorem names_0_0009 : ledger0009.coveredSlot ranks0009 0=true :=
  by kernel_check_true

private theorem names_1_0009 : ledger0009.coveredSlot ranks0009 1=true :=
  by kernel_check_true

private theorem names_2_0009 : ledger0009.coveredSlot ranks0009 2=true :=
  by kernel_check_true

private theorem names_3_0009 : ledger0009.coveredSlot ranks0009 3=true :=
  by kernel_check_true

private theorem names_4_0009 : ledger0009.coveredSlot ranks0009 4=true :=
  by kernel_check_true

private theorem names_5_0009 : ledger0009.coveredSlot ranks0009 5=true :=
  by kernel_check_true

private theorem names_6_0009 : ledger0009.coveredSlot ranks0009 6=true :=
  by kernel_check_true

private theorem names_7_0009 : ledger0009.coveredSlot ranks0009 7=true :=
  by kernel_check_true

private theorem checkedSlots0009 : ledger0009.slotChecks ranks0009=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0009.sortedSlot ranks0009 u && ledger0009.coveredSlot ranks0009 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0009,names_0_0009⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0009,names_1_0009⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0009,names_2_0009⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0009,names_3_0009⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0009,names_4_0009⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0009,names_5_0009⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0009,names_6_0009⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0009,names_7_0009⟩)

private theorem pair0_1_0009 : ledger0009.rawTestPair ranks0009 0 1=true :=
  by kernel_check_true

private theorem pair0_2_0009 : ledger0009.rawTestPair ranks0009 0 2=true :=
  by kernel_check_true

private theorem pair0_3_0009 : ledger0009.rawTestPair ranks0009 0 3=true :=
  by kernel_check_true

private theorem pair0_4_0009 : ledger0009.rawTestPair ranks0009 0 4=true :=
  by kernel_check_true

private theorem pair0_5_0009 : ledger0009.rawTestPair ranks0009 0 5=true :=
  by kernel_check_true

private theorem pair0_6_0009 : ledger0009.rawTestPair ranks0009 0 6=true :=
  by kernel_check_true

private theorem pair0_7_0009 : ledger0009.rawTestPair ranks0009 0 7=true :=
  by kernel_check_true

private theorem pairs0_0009 : (List.finRange 8).all (ledger0009.rawTestPair ranks0009 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0009.rawTestPair ranks0009 0)
    (by decide +kernel) pair0_1_0009 pair0_2_0009 pair0_3_0009 pair0_4_0009 pair0_5_0009 pair0_6_0009 pair0_7_0009

private theorem pair1_2_0009 : ledger0009.rawTestPair ranks0009 1 2=true :=
  by kernel_check_true

private theorem pair1_3_0009 : ledger0009.rawTestPair ranks0009 1 3=true :=
  by kernel_check_true

private theorem pair1_4_0009 : ledger0009.rawTestPair ranks0009 1 4=true :=
  by kernel_check_true

private theorem pair1_5_0009 : ledger0009.rawTestPair ranks0009 1 5=true :=
  by kernel_check_true

private theorem pair1_6_0009 : ledger0009.rawTestPair ranks0009 1 6=true :=
  by kernel_check_true

private theorem pair1_7_0009 : ledger0009.rawTestPair ranks0009 1 7=true :=
  by kernel_check_true

private theorem pairs1_0009 : (List.finRange 8).all (ledger0009.rawTestPair ranks0009 1)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0009.rawTestPair ranks0009 1)
    (by decide +kernel) (by decide +kernel) pair1_2_0009 pair1_3_0009 pair1_4_0009 pair1_5_0009 pair1_6_0009 pair1_7_0009

private theorem pair2_3_0009 : ledger0009.rawTestPair ranks0009 2 3=true :=
  by kernel_check_true

private theorem pair2_4_0009 : ledger0009.rawTestPair ranks0009 2 4=true :=
  by kernel_check_true

private theorem pair2_5_0009 : ledger0009.rawTestPair ranks0009 2 5=true :=
  by kernel_check_true

private theorem pair2_6_0009 : ledger0009.rawTestPair ranks0009 2 6=true :=
  by kernel_check_true

private theorem pair2_7_0009 : ledger0009.rawTestPair ranks0009 2 7=true :=
  by kernel_check_true

private theorem pairs2_0009 : (List.finRange 8).all (ledger0009.rawTestPair ranks0009 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0009.rawTestPair ranks0009 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0009 pair2_4_0009 pair2_5_0009 pair2_6_0009 pair2_7_0009

private theorem pair3_4_0009 : ledger0009.rawTestPair ranks0009 3 4=true :=
  by kernel_check_true

private theorem pair3_5_0009 : ledger0009.rawTestPair ranks0009 3 5=true :=
  by kernel_check_true

private theorem pair3_6_0009 : ledger0009.rawTestPair ranks0009 3 6=true :=
  by kernel_check_true

private theorem pair3_7_0009 : ledger0009.rawTestPair ranks0009 3 7=true :=
  by kernel_check_true

private theorem pairs3_0009 : (List.finRange 8).all (ledger0009.rawTestPair ranks0009 3)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0009.rawTestPair ranks0009 3)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair3_4_0009 pair3_5_0009 pair3_6_0009 pair3_7_0009

private theorem pairs4_0009 : (List.finRange 8).all (ledger0009.rawTestPair ranks0009 4)=true :=
  by kernel_check_true

private theorem pairs5_0009 : (List.finRange 8).all (ledger0009.rawTestPair ranks0009 5)=true :=
  by kernel_check_true

private theorem pairs6_0009 : (List.finRange 8).all (ledger0009.rawTestPair ranks0009 6)=true :=
  by kernel_check_true

private theorem pairs7_0009 : (List.finRange 8).all (ledger0009.rawTestPair ranks0009 7)=true :=
  by kernel_check_true

private theorem tail_0_0009 : ledger0009.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0009 : ledger0009.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0009 : ledger0009.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0009 : ledger0009.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0009 : ledger0009.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0009 : ledger0009.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0009 : ledger0009.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0009 : ledger0009.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0009 : ledger0009.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0009 : ledger0009.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0009 : ledger0009.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0009 : ledger0009.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0009 : ledger0009.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0009 : ledger0009.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0009 : ledger0009.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0009 : ledger0009.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0009 : ledger0009.searchHeader ranks0009=true :=
  ledger0009.header_of_parts ranks0009 checkedSlots0009
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0009.rawTestPair ranks0009 u)) pairs0_0009 pairs1_0009 pairs2_0009 pairs3_0009 pairs4_0009 pairs5_0009 pairs6_0009 pairs7_0009)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0009.tailWindow) tail_0_0009 tail_1_0009 tail_2_0009 tail_3_0009 tail_4_0009 tail_5_0009 tail_6_0009 tail_7_0009 tail_8_0009 tail_9_0009 tail_10_0009 tail_11_0009 tail_12_0009 tail_13_0009 tail_14_0009 tail_15_0009)

private def state0009_0000 : PriceSearch.SearchPosition := ⟨6,13,[(0,1,3),(1,0,4)],[2,3,4,5,6,7],414154752⟩

private theorem verified0009_0000 : state0009_0000.Tested ledger0009 ranks0009 :=
  by decide +kernel

private def state0009_0001 : PriceSearch.SearchPosition := ⟨6,13,[(0,1,4),(1,0,3)],[2,3,4,5,6,7],414154752⟩

private theorem verified0009_0001 : state0009_0001.Tested ledger0009 ranks0009 :=
  by decide +kernel

private def state0009_0002 : PriceSearch.SearchPosition := ⟨7,13,[(0,1,3)],[1,2,3,4,5,6,7],212017152⟩

private def saved0009_0002 : PriceSearch.Saved ledger0009 ranks0009 :=
  PriceSearch.Saved.insert state0009_0000 verified0009_0000 (
    PriceSearch.Saved.empty ledger0009 ranks0009)

private theorem verified0009_0002 : state0009_0002.Tested ledger0009 ranks0009 :=
  saved0009_0002.completes state0009_0002 (by decide +kernel)

private def state0009_0003 : PriceSearch.SearchPosition := ⟨7,13,[(0,1,4)],[1,2,3,4,5,6,7],212017152⟩

private def saved0009_0003 : PriceSearch.Saved ledger0009 ranks0009 :=
  PriceSearch.Saved.insert state0009_0001 verified0009_0001 (
    PriceSearch.Saved.empty ledger0009 ranks0009)

private theorem verified0009_0003 : state0009_0003.Tested ledger0009 ranks0009 :=
  saved0009_0003.completes state0009_0003 (by decide +kernel)

private def state0009_0004 : PriceSearch.SearchPosition := ⟨7,14,[(0,1,13)],[1,2,3,4,5,6,7],203661312⟩

private theorem verified0009_0004 : state0009_0004.Tested ledger0009 ranks0009 :=
  by decide +kernel

private def state0009_0005 : PriceSearch.SearchPosition := ⟨7,13,[(0,1,2)],[1,2,3,4,5,6,7],212017152⟩

private theorem verified0009_0005 : state0009_0005.Tested ledger0009 ranks0009 :=
  by decide +kernel

private def state0009_0006 : PriceSearch.SearchPosition := ⟨7,13,[(0,1,5)],[1,2,3,4,5,6,7],200343552⟩

private theorem verified0009_0006 : state0009_0006.Tested ledger0009 ranks0009 :=
  by decide +kernel

private def state0009_0007 : PriceSearch.SearchPosition := ⟨7,13,[(0,1,6)],[1,2,3,4,5,6,7],200343552⟩

private theorem verified0009_0007 : state0009_0007.Tested ledger0009 ranks0009 :=
  by decide +kernel

private def state0009_0008 : PriceSearch.SearchPosition := ⟨7,13,[(0,1,7)],[1,2,3,4,5,6,7],200343552⟩

private theorem verified0009_0008 : state0009_0008.Tested ledger0009 ranks0009 :=
  by decide +kernel

private def state0009_0009 : PriceSearch.SearchPosition := ⟨7,13,[(0,1,8)],[1,2,3,4,5,6,7],200343552⟩

private theorem verified0009_0009 : state0009_0009.Tested ledger0009 ranks0009 :=
  by decide +kernel

private def state0009_0010 : PriceSearch.SearchPosition := ⟨7,13,[(0,1,9)],[1,2,3,4,5,6,7],200343552⟩

private theorem verified0009_0010 : state0009_0010.Tested ledger0009 ranks0009 :=
  by decide +kernel

private def state0009_0011 : PriceSearch.SearchPosition := ⟨7,13,[(0,1,10)],[1,2,3,4,5,6,7],200343552⟩

private theorem verified0009_0011 : state0009_0011.Tested ledger0009 ranks0009 :=
  by decide +kernel

private def state0009_0012 : PriceSearch.SearchPosition := ⟨7,13,[(0,1,11)],[1,2,3,4,5,6,7],200343552⟩

private theorem verified0009_0012 : state0009_0012.Tested ledger0009 ranks0009 :=
  by decide +kernel

private def state0009_0013 : PriceSearch.SearchPosition := ⟨7,13,[(0,1,12)],[1,2,3,4,5,6,7],200343552⟩

private theorem verified0009_0013 : state0009_0013.Tested ledger0009 ranks0009 :=
  by decide +kernel

private def state0009_0014 : PriceSearch.SearchPosition := ledger0009.rootPosition

private def saved0009_0014 : PriceSearch.Saved ledger0009 ranks0009 :=
  PriceSearch.Saved.insert state0009_0002 verified0009_0002 (
    PriceSearch.Saved.insert state0009_0003 verified0009_0003 (
    PriceSearch.Saved.insert state0009_0004 verified0009_0004 (
    PriceSearch.Saved.insert state0009_0005 verified0009_0005 (
    PriceSearch.Saved.insert state0009_0006 verified0009_0006 (
    PriceSearch.Saved.insert state0009_0007 verified0009_0007 (
    PriceSearch.Saved.insert state0009_0008 verified0009_0008 (
    PriceSearch.Saved.insert state0009_0009 verified0009_0009 (
    PriceSearch.Saved.insert state0009_0010 verified0009_0010 (
    PriceSearch.Saved.insert state0009_0011 verified0009_0011 (
    PriceSearch.Saved.insert state0009_0012 verified0009_0012 (
    PriceSearch.Saved.insert state0009_0013 verified0009_0013 (
    PriceSearch.Saved.empty ledger0009 ranks0009))))))))))))

private theorem verified0009_0014 : state0009_0014.Tested ledger0009 ranks0009 :=
  saved0009_0014.completes state0009_0014 (by decide +kernel)

theorem covered0009 : ledger0009.Certificate :=
  ledger0009.certificate_search ranks0009 checkedHeader0009 verified0009_0014

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0013 : ledger0013.sortedSlot ranks0013 0=true :=
  by kernel_check_true

private theorem ordered_1_0013 : ledger0013.sortedSlot ranks0013 1=true :=
  by kernel_check_true

private theorem ordered_2_0013 : ledger0013.sortedSlot ranks0013 2=true :=
  by kernel_check_true

private theorem ordered_3_0013 : ledger0013.sortedSlot ranks0013 3=true :=
  by kernel_check_true

private theorem ordered_4_0013 : ledger0013.sortedSlot ranks0013 4=true :=
  by kernel_check_true

private theorem ordered_5_0013 : ledger0013.sortedSlot ranks0013 5=true :=
  by kernel_check_true

private theorem ordered_6_0013 : ledger0013.sortedSlot ranks0013 6=true :=
  by kernel_check_true

private theorem ordered_7_0013 : ledger0013.sortedSlot ranks0013 7=true :=
  by kernel_check_true

private theorem names_0_0013 : ledger0013.coveredSlot ranks0013 0=true :=
  by kernel_check_true

private theorem names_1_0013 : ledger0013.coveredSlot ranks0013 1=true :=
  by kernel_check_true

private theorem names_2_0013 : ledger0013.coveredSlot ranks0013 2=true :=
  by kernel_check_true

private theorem names_3_0013 : ledger0013.coveredSlot ranks0013 3=true :=
  by kernel_check_true

private theorem names_4_0013 : ledger0013.coveredSlot ranks0013 4=true :=
  by kernel_check_true

private theorem names_5_0013 : ledger0013.coveredSlot ranks0013 5=true :=
  by kernel_check_true

private theorem names_6_0013 : ledger0013.coveredSlot ranks0013 6=true :=
  by kernel_check_true

private theorem names_7_0013 : ledger0013.coveredSlot ranks0013 7=true :=
  by kernel_check_true

private theorem checkedSlots0013 : ledger0013.slotChecks ranks0013=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0013.sortedSlot ranks0013 u && ledger0013.coveredSlot ranks0013 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0013,names_0_0013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0013,names_1_0013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0013,names_2_0013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0013,names_3_0013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0013,names_4_0013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0013,names_5_0013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0013,names_6_0013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0013,names_7_0013⟩)

private theorem pair0_2_0013 : ledger0013.rawTestPair ranks0013 0 2=true :=
  by kernel_check_true

private theorem pair0_3_0013 : ledger0013.rawTestPair ranks0013 0 3=true :=
  by kernel_check_true

private theorem pairs0_0013 : (List.finRange 8).all (ledger0013.rawTestPair ranks0013 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0013.rawTestPair ranks0013 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0013 pair0_3_0013 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0013 : (List.finRange 8).all (ledger0013.rawTestPair ranks0013 1)=true :=
  by kernel_check_true

private theorem pairs2_0013 : (List.finRange 8).all (ledger0013.rawTestPair ranks0013 2)=true :=
  by kernel_check_true

private theorem pairs3_0013 : (List.finRange 8).all (ledger0013.rawTestPair ranks0013 3)=true :=
  by kernel_check_true

private theorem pairs4_0013 : (List.finRange 8).all (ledger0013.rawTestPair ranks0013 4)=true :=
  by kernel_check_true

private theorem pairs5_0013 : (List.finRange 8).all (ledger0013.rawTestPair ranks0013 5)=true :=
  by kernel_check_true

private theorem pairs6_0013 : (List.finRange 8).all (ledger0013.rawTestPair ranks0013 6)=true :=
  by kernel_check_true

private theorem pairs7_0013 : (List.finRange 8).all (ledger0013.rawTestPair ranks0013 7)=true :=
  by kernel_check_true

private theorem tail_0_0013 : ledger0013.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0013 : ledger0013.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0013 : ledger0013.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0013 : ledger0013.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0013 : ledger0013.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0013 : ledger0013.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0013 : ledger0013.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0013 : ledger0013.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0013 : ledger0013.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0013 : ledger0013.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0013 : ledger0013.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0013 : ledger0013.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0013 : ledger0013.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0013 : ledger0013.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0013 : ledger0013.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0013 : ledger0013.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0013 : ledger0013.searchHeader ranks0013=true :=
  ledger0013.header_of_parts ranks0013 checkedSlots0013
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0013.rawTestPair ranks0013 u)) pairs0_0013 pairs1_0013 pairs2_0013 pairs3_0013 pairs4_0013 pairs5_0013 pairs6_0013 pairs7_0013)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0013.tailWindow) tail_0_0013 tail_1_0013 tail_2_0013 tail_3_0013 tail_4_0013 tail_5_0013 tail_6_0013 tail_7_0013 tail_8_0013 tail_9_0013 tail_10_0013 tail_11_0013 tail_12_0013 tail_13_0013 tail_14_0013 tail_15_0013)

private def state0013_0000 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(4,1,3),(6,1,4),(5,0,4),(7,0,3)],[0,2],1360920576⟩

private theorem verified0013_0000 : state0013_0000.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0001 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(4,1,3),(6,1,4),(5,0,4)],[0,2,7],1145831424⟩

private def saved0013_0001 : PriceSearch.Saved ledger0013 ranks0013 :=
  PriceSearch.Saved.insert state0013_0000 verified0013_0000 (
    PriceSearch.Saved.empty ledger0013 ranks0013)

private theorem verified0013_0001 : state0013_0001.Tested ledger0013 ranks0013 :=
  saved0013_0001.completes state0013_0001 (by decide +kernel)

private def state0013_0002 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,3),(6,1,4)],[0,2,5,7],921698304⟩

private def saved0013_0002 : PriceSearch.Saved ledger0013 ranks0013 :=
  PriceSearch.Saved.insert state0013_0001 verified0013_0001 (
    PriceSearch.Saved.empty ledger0013 ranks0013)

private theorem verified0013_0002 : state0013_0002.Tested ledger0013 ranks0013 :=
  saved0013_0002.completes state0013_0002 (by decide +kernel)

private def state0013_0003 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(4,1,3),(6,1,9)],[0,2,5,7],870580224⟩

private theorem verified0013_0003 : state0013_0003.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0004 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,3)],[0,2,5,6,7],704643072⟩

private def saved0013_0004 : PriceSearch.Saved ledger0013 ranks0013 :=
  PriceSearch.Saved.insert state0013_0002 verified0013_0002 (
    PriceSearch.Saved.insert state0013_0003 verified0013_0003 (
    PriceSearch.Saved.empty ledger0013 ranks0013))

private theorem verified0013_0004 : state0013_0004.Tested ledger0013 ranks0013 :=
  saved0013_0004.completes state0013_0004 (by decide +kernel)

private def state0013_0005 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,2)],[0,2,5,6,7],639762432⟩

private theorem verified0013_0005 : state0013_0005.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0006 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,4)],[0,2,5,6,7],647626752⟩

private theorem verified0013_0006 : state0013_0006.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0007 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,9)],[0,2,5,6,7],647626752⟩

private theorem verified0013_0007 : state0013_0007.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0008 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,0)],[0,2,5,6,7],635830272⟩

private theorem verified0013_0008 : state0013_0008.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0009 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],468713472⟩

private def saved0013_0009 : PriceSearch.Saved ledger0013 ranks0013 :=
  PriceSearch.Saved.insert state0013_0004 verified0013_0004 (
    PriceSearch.Saved.insert state0013_0005 verified0013_0005 (
    PriceSearch.Saved.insert state0013_0006 verified0013_0006 (
    PriceSearch.Saved.insert state0013_0007 verified0013_0007 (
    PriceSearch.Saved.insert state0013_0008 verified0013_0008 (
    PriceSearch.Saved.empty ledger0013 ranks0013)))))

private theorem verified0013_0009 : state0013_0009.Tested ledger0013 ranks0013 :=
  saved0013_0009.completes state0013_0009 (by decide +kernel)

private def state0013_0010 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],427425792⟩

private theorem verified0013_0010 : state0013_0010.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0011 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],423493632⟩

private theorem verified0013_0011 : state0013_0011.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0012 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],425459712⟩

private theorem verified0013_0012 : state0013_0012.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0013 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],421527552⟩

private theorem verified0013_0013 : state0013_0013.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0014 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],409731072⟩

private theorem verified0013_0014 : state0013_0014.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0015 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],417595392⟩

private theorem verified0013_0015 : state0013_0015.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0016 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,2)],[0,1,2,4,5,6,7],217055232⟩

private theorem verified0013_0016 : state0013_0016.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0017 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],258342912⟩

private def saved0013_0017 : PriceSearch.Saved ledger0013 ranks0013 :=
  PriceSearch.Saved.insert state0013_0009 verified0013_0009 (
    PriceSearch.Saved.insert state0013_0010 verified0013_0010 (
    PriceSearch.Saved.insert state0013_0011 verified0013_0011 (
    PriceSearch.Saved.insert state0013_0012 verified0013_0012 (
    PriceSearch.Saved.insert state0013_0013 verified0013_0013 (
    PriceSearch.Saved.insert state0013_0014 verified0013_0014 (
    PriceSearch.Saved.insert state0013_0015 verified0013_0015 (
    PriceSearch.Saved.empty ledger0013 ranks0013)))))))

private theorem verified0013_0017 : state0013_0017.Tested ledger0013 ranks0013 :=
  saved0013_0017.completes state0013_0017 (by decide +kernel)

private def state0013_0018 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],202309632⟩

private theorem verified0013_0018 : state0013_0018.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0019 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,6)],[0,1,2,4,5,6,7],209190912⟩

private theorem verified0013_0019 : state0013_0019.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0020 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,4)],[0,1,2,4,5,6,7],207224832⟩

private theorem verified0013_0020 : state0013_0020.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0021 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,8)],[0,1,2,4,5,6,7],193462272⟩

private theorem verified0013_0021 : state0013_0021.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0022 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,7)],[0,1,2,4,5,6,7],193462272⟩

private theorem verified0013_0022 : state0013_0022.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0023 : PriceSearch.SearchPosition := ledger0013.rootPosition

private def saved0013_0023 : PriceSearch.Saved ledger0013 ranks0013 :=
  PriceSearch.Saved.insert state0013_0016 verified0013_0016 (
    PriceSearch.Saved.insert state0013_0017 verified0013_0017 (
    PriceSearch.Saved.insert state0013_0018 verified0013_0018 (
    PriceSearch.Saved.insert state0013_0019 verified0013_0019 (
    PriceSearch.Saved.insert state0013_0020 verified0013_0020 (
    PriceSearch.Saved.insert state0013_0021 verified0013_0021 (
    PriceSearch.Saved.insert state0013_0022 verified0013_0022 (
    PriceSearch.Saved.empty ledger0013 ranks0013)))))))

private theorem verified0013_0023 : state0013_0023.Tested ledger0013 ranks0013 :=
  saved0013_0023.completes state0013_0023 (by decide +kernel)

theorem covered0013 : ledger0013.Certificate :=
  ledger0013.certificate_search ranks0013 checkedHeader0013 verified0013_0023

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0010 : ledger0010.sortedSlot ranks0010 0=true :=
  by kernel_check_true

private theorem ordered_1_0010 : ledger0010.sortedSlot ranks0010 1=true :=
  by kernel_check_true

private theorem ordered_2_0010 : ledger0010.sortedSlot ranks0010 2=true :=
  by kernel_check_true

private theorem ordered_3_0010 : ledger0010.sortedSlot ranks0010 3=true :=
  by kernel_check_true

private theorem ordered_4_0010 : ledger0010.sortedSlot ranks0010 4=true :=
  by kernel_check_true

private theorem ordered_5_0010 : ledger0010.sortedSlot ranks0010 5=true :=
  by kernel_check_true

private theorem ordered_6_0010 : ledger0010.sortedSlot ranks0010 6=true :=
  by kernel_check_true

private theorem ordered_7_0010 : ledger0010.sortedSlot ranks0010 7=true :=
  by kernel_check_true

private theorem names_0_0010 : ledger0010.coveredSlot ranks0010 0=true :=
  by kernel_check_true

private theorem names_1_0010 : ledger0010.coveredSlot ranks0010 1=true :=
  by kernel_check_true

private theorem names_2_0010 : ledger0010.coveredSlot ranks0010 2=true :=
  by kernel_check_true

private theorem names_3_0010 : ledger0010.coveredSlot ranks0010 3=true :=
  by kernel_check_true

private theorem names_4_0010 : ledger0010.coveredSlot ranks0010 4=true :=
  by kernel_check_true

private theorem names_5_0010 : ledger0010.coveredSlot ranks0010 5=true :=
  by kernel_check_true

private theorem names_6_0010 : ledger0010.coveredSlot ranks0010 6=true :=
  by kernel_check_true

private theorem names_7_0010 : ledger0010.coveredSlot ranks0010 7=true :=
  by kernel_check_true

private theorem checkedSlots0010 : ledger0010.slotChecks ranks0010=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0010.sortedSlot ranks0010 u && ledger0010.coveredSlot ranks0010 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0010,names_0_0010⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0010,names_1_0010⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0010,names_2_0010⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0010,names_3_0010⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0010,names_4_0010⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0010,names_5_0010⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0010,names_6_0010⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0010,names_7_0010⟩)

private theorem pairs0_0010 : (List.finRange 8).all (ledger0010.rawTestPair ranks0010 0)=true :=
  by kernel_check_true

private theorem pairs1_0010 : (List.finRange 8).all (ledger0010.rawTestPair ranks0010 1)=true :=
  by kernel_check_true

private theorem pair2_6_0010 : ledger0010.rawTestPair ranks0010 2 6=true :=
  by kernel_check_true

private theorem pairs2_0010 : (List.finRange 8).all (ledger0010.rawTestPair ranks0010 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0010.rawTestPair ranks0010 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_6_0010 (by decide +kernel)

private theorem pairs3_0010 : (List.finRange 8).all (ledger0010.rawTestPair ranks0010 3)=true :=
  by kernel_check_true

private theorem pairs4_0010 : (List.finRange 8).all (ledger0010.rawTestPair ranks0010 4)=true :=
  by kernel_check_true

private theorem pairs5_0010 : (List.finRange 8).all (ledger0010.rawTestPair ranks0010 5)=true :=
  by kernel_check_true

private theorem pairs6_0010 : (List.finRange 8).all (ledger0010.rawTestPair ranks0010 6)=true :=
  by kernel_check_true

private theorem pairs7_0010 : (List.finRange 8).all (ledger0010.rawTestPair ranks0010 7)=true :=
  by kernel_check_true

private theorem tail_0_0010 : ledger0010.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0010 : ledger0010.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0010 : ledger0010.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0010 : ledger0010.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0010 : ledger0010.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0010 : ledger0010.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0010 : ledger0010.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0010 : ledger0010.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0010 : ledger0010.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0010 : ledger0010.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0010 : ledger0010.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0010 : ledger0010.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0010 : ledger0010.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0010 : ledger0010.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0010 : ledger0010.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0010 : ledger0010.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0010 : ledger0010.searchHeader ranks0010=true :=
  ledger0010.header_of_parts ranks0010 checkedSlots0010
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0010.rawTestPair ranks0010 u)) pairs0_0010 pairs1_0010 pairs2_0010 pairs3_0010 pairs4_0010 pairs5_0010 pairs6_0010 pairs7_0010)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0010.tailWindow) tail_0_0010 tail_1_0010 tail_2_0010 tail_3_0010 tail_4_0010 tail_5_0010 tail_6_0010 tail_7_0010 tail_8_0010 tail_9_0010 tail_10_0010 tail_11_0010 tail_12_0010 tail_13_0010 tail_14_0010 tail_15_0010)

private def state0010_0000 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(5,0,3),(7,0,4),(3,0,2),(4,1,4),(0,1,2)],[2,6],1358954496⟩

private theorem verified0010_0000 : state0010_0000.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0001 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(5,0,3),(7,0,4),(3,0,2),(4,1,4)],[0,2,6],1145831424⟩

private def saved0010_0001 : PriceSearch.Saved ledger0010 ranks0010 :=
  PriceSearch.Saved.insert state0010_0000 verified0010_0000 (
    PriceSearch.Saved.empty ledger0010 ranks0010)

private theorem verified0010_0001 : state0010_0001.Tested ledger0010 ranks0010 :=
  saved0010_0001.completes state0010_0001 (by decide +kernel)

private def state0010_0002 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(5,0,3),(7,0,4),(3,0,2)],[0,2,4,6],921698304⟩

private def saved0010_0002 : PriceSearch.Saved ledger0010 ranks0010 :=
  PriceSearch.Saved.insert state0010_0001 verified0010_0001 (
    PriceSearch.Saved.empty ledger0010 ranks0010)

private theorem verified0010_0002 : state0010_0002.Tested ledger0010 ranks0010 :=
  saved0010_0002.completes state0010_0002 (by decide +kernel)

private def state0010_0003 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(5,0,3),(7,0,4),(3,0,7)],[0,2,4,6],860749824⟩

private theorem verified0010_0003 : state0010_0003.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0004 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(5,0,3),(7,0,4),(3,0,8)],[0,2,4,6],854851584⟩

private theorem verified0010_0004 : state0010_0004.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0005 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(5,0,3),(7,0,4)],[0,2,3,4,6],706609152⟩

private def saved0010_0005 : PriceSearch.Saved ledger0010 ranks0010 :=
  PriceSearch.Saved.insert state0010_0002 verified0010_0002 (
    PriceSearch.Saved.insert state0010_0003 verified0010_0003 (
    PriceSearch.Saved.insert state0010_0004 verified0010_0004 (
    PriceSearch.Saved.empty ledger0010 ranks0010)))

private theorem verified0010_0005 : state0010_0005.Tested ledger0010 ranks0010 :=
  saved0010_0005.completes state0010_0005 (by decide +kernel)

private def state0010_0006 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(5,0,3),(7,0,9)],[0,2,3,4,6],649592832⟩

private theorem verified0010_0006 : state0010_0006.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0007 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(5,0,3),(7,0,8)],[0,2,3,4,6],653524992⟩

private theorem verified0010_0007 : state0010_0007.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0008 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(5,0,3),(7,0,2)],[0,2,3,4,6],647626752⟩

private theorem verified0010_0008 : state0010_0008.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0009 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(5,0,3)],[0,2,3,4,6,7],470679552⟩

private def saved0010_0009 : PriceSearch.Saved ledger0010 ranks0010 :=
  PriceSearch.Saved.insert state0010_0005 verified0010_0005 (
    PriceSearch.Saved.insert state0010_0006 verified0010_0006 (
    PriceSearch.Saved.insert state0010_0007 verified0010_0007 (
    PriceSearch.Saved.insert state0010_0008 verified0010_0008 (
    PriceSearch.Saved.empty ledger0010 ranks0010))))

private theorem verified0010_0009 : state0010_0009.Tested ledger0010 ranks0010 :=
  saved0010_0009.completes state0010_0009 (by decide +kernel)

private def state0010_0010 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(5,0,4)],[0,2,3,4,6,7],427425792⟩

private theorem verified0010_0010 : state0010_0010.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0011 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(5,0,1)],[0,2,3,4,6,7],423493632⟩

private theorem verified0010_0011 : state0010_0011.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0012 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(5,0,9)],[0,2,3,4,6,7],425459712⟩

private theorem verified0010_0012 : state0010_0012.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0013 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(5,0,7)],[0,2,3,4,6,7],425459712⟩

private theorem verified0010_0013 : state0010_0013.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0014 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(5,0,8)],[0,2,3,4,6,7],421527552⟩

private theorem verified0010_0014 : state0010_0014.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0015 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,1)],[0,2,3,4,5,6,7],258342912⟩

private def saved0010_0015 : PriceSearch.Saved ledger0010 ranks0010 :=
  PriceSearch.Saved.insert state0010_0009 verified0010_0009 (
    PriceSearch.Saved.insert state0010_0010 verified0010_0010 (
    PriceSearch.Saved.insert state0010_0011 verified0010_0011 (
    PriceSearch.Saved.insert state0010_0012 verified0010_0012 (
    PriceSearch.Saved.insert state0010_0013 verified0010_0013 (
    PriceSearch.Saved.insert state0010_0014 verified0010_0014 (
    PriceSearch.Saved.empty ledger0010 ranks0010))))))

private theorem verified0010_0015 : state0010_0015.Tested ledger0010 ranks0010 :=
  saved0010_0015.completes state0010_0015 (by decide +kernel)

private def state0010_0016 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,3)],[0,2,3,4,5,6,7],219021312⟩

private theorem verified0010_0016 : state0010_0016.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0017 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,2)],[0,2,3,4,5,6,7],205258752⟩

private theorem verified0010_0017 : state0010_0017.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0018 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,9)],[0,2,3,4,5,6,7],202309632⟩

private theorem verified0010_0018 : state0010_0018.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0019 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,5)],[0,2,3,4,5,6,7],205258752⟩

private theorem verified0010_0019 : state0010_0019.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0020 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,8)],[0,2,3,4,5,6,7],197394432⟩

private theorem verified0010_0020 : state0010_0020.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0021 : PriceSearch.SearchPosition := ledger0010.rootPosition

private def saved0010_0021 : PriceSearch.Saved ledger0010 ranks0010 :=
  PriceSearch.Saved.insert state0010_0015 verified0010_0015 (
    PriceSearch.Saved.insert state0010_0016 verified0010_0016 (
    PriceSearch.Saved.insert state0010_0017 verified0010_0017 (
    PriceSearch.Saved.insert state0010_0018 verified0010_0018 (
    PriceSearch.Saved.insert state0010_0019 verified0010_0019 (
    PriceSearch.Saved.insert state0010_0020 verified0010_0020 (
    PriceSearch.Saved.empty ledger0010 ranks0010))))))

private theorem verified0010_0021 : state0010_0021.Tested ledger0010 ranks0010 :=
  saved0010_0021.completes state0010_0021 (by decide +kernel)

theorem covered0010 : ledger0010.Certificate :=
  ledger0010.certificate_search ranks0010 checkedHeader0010 verified0010_0021

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0008 : ledger0008.sortedSlot ranks0008 0=true :=
  by kernel_check_true

private theorem ordered_1_0008 : ledger0008.sortedSlot ranks0008 1=true :=
  by kernel_check_true

private theorem ordered_2_0008 : ledger0008.sortedSlot ranks0008 2=true :=
  by kernel_check_true

private theorem ordered_3_0008 : ledger0008.sortedSlot ranks0008 3=true :=
  by kernel_check_true

private theorem ordered_4_0008 : ledger0008.sortedSlot ranks0008 4=true :=
  by kernel_check_true

private theorem ordered_5_0008 : ledger0008.sortedSlot ranks0008 5=true :=
  by kernel_check_true

private theorem ordered_6_0008 : ledger0008.sortedSlot ranks0008 6=true :=
  by kernel_check_true

private theorem ordered_7_0008 : ledger0008.sortedSlot ranks0008 7=true :=
  by kernel_check_true

private theorem names_0_0008 : ledger0008.coveredSlot ranks0008 0=true :=
  by kernel_check_true

private theorem names_1_0008 : ledger0008.coveredSlot ranks0008 1=true :=
  by kernel_check_true

private theorem names_2_0008 : ledger0008.coveredSlot ranks0008 2=true :=
  by kernel_check_true

private theorem names_3_0008 : ledger0008.coveredSlot ranks0008 3=true :=
  by kernel_check_true

private theorem names_4_0008 : ledger0008.coveredSlot ranks0008 4=true :=
  by kernel_check_true

private theorem names_5_0008 : ledger0008.coveredSlot ranks0008 5=true :=
  by kernel_check_true

private theorem names_6_0008 : ledger0008.coveredSlot ranks0008 6=true :=
  by kernel_check_true

private theorem names_7_0008 : ledger0008.coveredSlot ranks0008 7=true :=
  by kernel_check_true

private theorem checkedSlots0008 : ledger0008.slotChecks ranks0008=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0008.sortedSlot ranks0008 u && ledger0008.coveredSlot ranks0008 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0008,names_0_0008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0008,names_1_0008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0008,names_2_0008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0008,names_3_0008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0008,names_4_0008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0008,names_5_0008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0008,names_6_0008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0008,names_7_0008⟩)

private theorem pair0_1_0008 : ledger0008.rawTestPair ranks0008 0 1=true :=
  by kernel_check_true

private theorem pair0_2_0008 : ledger0008.rawTestPair ranks0008 0 2=true :=
  by kernel_check_true

private theorem pair0_3_0008 : ledger0008.rawTestPair ranks0008 0 3=true :=
  by kernel_check_true

private theorem pair0_4_0008 : ledger0008.rawTestPair ranks0008 0 4=true :=
  by kernel_check_true

private theorem pair0_5_0008 : ledger0008.rawTestPair ranks0008 0 5=true :=
  by kernel_check_true

private theorem pair0_6_0008 : ledger0008.rawTestPair ranks0008 0 6=true :=
  by kernel_check_true

private theorem pair0_7_0008 : ledger0008.rawTestPair ranks0008 0 7=true :=
  by kernel_check_true

private theorem pairs0_0008 : (List.finRange 8).all (ledger0008.rawTestPair ranks0008 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0008.rawTestPair ranks0008 0)
    (by decide +kernel) pair0_1_0008 pair0_2_0008 pair0_3_0008 pair0_4_0008 pair0_5_0008 pair0_6_0008 pair0_7_0008

private theorem pairs1_0008 : (List.finRange 8).all (ledger0008.rawTestPair ranks0008 1)=true :=
  by kernel_check_true

private theorem pairs2_0008 : (List.finRange 8).all (ledger0008.rawTestPair ranks0008 2)=true :=
  by kernel_check_true

private theorem pairs3_0008 : (List.finRange 8).all (ledger0008.rawTestPair ranks0008 3)=true :=
  by kernel_check_true

private theorem pairs4_0008 : (List.finRange 8).all (ledger0008.rawTestPair ranks0008 4)=true :=
  by kernel_check_true

private theorem pairs5_0008 : (List.finRange 8).all (ledger0008.rawTestPair ranks0008 5)=true :=
  by kernel_check_true

private theorem pairs6_0008 : (List.finRange 8).all (ledger0008.rawTestPair ranks0008 6)=true :=
  by kernel_check_true

private theorem pairs7_0008 : (List.finRange 8).all (ledger0008.rawTestPair ranks0008 7)=true :=
  by kernel_check_true

private theorem tail_0_0008 : ledger0008.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0008 : ledger0008.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0008 : ledger0008.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0008 : ledger0008.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0008 : ledger0008.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0008 : ledger0008.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0008 : ledger0008.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0008 : ledger0008.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0008 : ledger0008.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0008 : ledger0008.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0008 : ledger0008.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0008 : ledger0008.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0008 : ledger0008.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0008 : ledger0008.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0008 : ledger0008.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0008 : ledger0008.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0008 : ledger0008.searchHeader ranks0008=true :=
  ledger0008.header_of_parts ranks0008 checkedSlots0008
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0008.rawTestPair ranks0008 u)) pairs0_0008 pairs1_0008 pairs2_0008 pairs3_0008 pairs4_0008 pairs5_0008 pairs6_0008 pairs7_0008)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0008.tailWindow) tail_0_0008 tail_1_0008 tail_2_0008 tail_3_0008 tail_4_0008 tail_5_0008 tail_6_0008 tail_7_0008 tail_8_0008 tail_9_0008 tail_10_0008 tail_11_0008 tail_12_0008 tail_13_0008 tail_14_0008 tail_15_0008)

private def state0008_0000 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1088126976⟩

private theorem verified0008_0000 : state0008_0000.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0001 : PriceSearch.SearchPosition := ⟨3,13,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,12)],[0,6,7],1042612224⟩

private theorem verified0008_0001 : state0008_0001.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0002 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8)],[0,6,7],1039908864⟩

private theorem verified0008_0002 : state0008_0002.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0003 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,11)],[0,6,7],1039908864⟩

private theorem verified0008_0003 : state0008_0003.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0004 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6)],[0,6,7],1039417344⟩

private theorem verified0008_0004 : state0008_0004.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0005 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7)],[0,6,7],1039171584⟩

private theorem verified0008_0005 : state0008_0005.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0006 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9)],[0,6,7],1039417344⟩

private theorem verified0008_0006 : state0008_0006.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0007 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],895893504⟩

private def saved0008_0007 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0000 verified0008_0000 (
    PriceSearch.Saved.insert state0008_0001 verified0008_0001 (
    PriceSearch.Saved.insert state0008_0002 verified0008_0002 (
    PriceSearch.Saved.insert state0008_0003 verified0008_0003 (
    PriceSearch.Saved.insert state0008_0004 verified0008_0004 (
    PriceSearch.Saved.insert state0008_0005 verified0008_0005 (
    PriceSearch.Saved.insert state0008_0006 verified0008_0006 (
    PriceSearch.Saved.empty ledger0008 ranks0008)))))))

private theorem verified0008_0007 : state0008_0007.Tested ledger0008 ranks0008 :=
  saved0008_0007.completes state0008_0007 (by decide +kernel)

private def state0008_0008 : PriceSearch.SearchPosition := ⟨4,13,[(3,0,1),(1,0,2),(2,1,2),(4,1,12)],[0,5,6,7],842317824⟩

private theorem verified0008_0008 : state0008_0008.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0009 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,7)],[0,5,6,7],839614464⟩

private theorem verified0008_0009 : state0008_0009.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0010 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,10)],[0,5,6,7],839614464⟩

private theorem verified0008_0010 : state0008_0010.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0011 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,6)],[0,5,6,7],839122944⟩

private theorem verified0008_0011 : state0008_0011.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0012 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],838877184⟩

private theorem verified0008_0012 : state0008_0012.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0013 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,9)],[0,5,6,7],839122944⟩

private theorem verified0008_0013 : state0008_0013.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0014 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,11)],[0,5,6,7],838877184⟩

private theorem verified0008_0014 : state0008_0014.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0015 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,5)],[0,5,6,7],836665344⟩

private theorem verified0008_0015 : state0008_0015.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0016 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,2)],[0,5,6,7],839860224⟩

private theorem verified0008_0016 : state0008_0016.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0017 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,2)],[0,4,5,6,7],679378944⟩

private def saved0008_0017 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0007 verified0008_0007 (
    PriceSearch.Saved.insert state0008_0008 verified0008_0008 (
    PriceSearch.Saved.insert state0008_0009 verified0008_0009 (
    PriceSearch.Saved.insert state0008_0010 verified0008_0010 (
    PriceSearch.Saved.insert state0008_0011 verified0008_0011 (
    PriceSearch.Saved.insert state0008_0012 verified0008_0012 (
    PriceSearch.Saved.insert state0008_0013 verified0008_0013 (
    PriceSearch.Saved.insert state0008_0014 verified0008_0014 (
    PriceSearch.Saved.insert state0008_0015 verified0008_0015 (
    PriceSearch.Saved.insert state0008_0016 verified0008_0016 (
    PriceSearch.Saved.empty ledger0008 ranks0008))))))))))

private theorem verified0008_0017 : state0008_0017.Tested ledger0008 ranks0008 :=
  saved0008_0017.completes state0008_0017 (by decide +kernel)

private def state0008_0018 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,3)],[0,4,5,6,7],631701504⟩

private theorem verified0008_0018 : state0008_0018.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0019 : PriceSearch.SearchPosition := ⟨5,13,[(3,0,1),(1,0,2),(2,1,12)],[0,4,5,6,7],625803264⟩

private theorem verified0008_0019 : state0008_0019.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0020 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,6)],[0,4,5,6,7],622608384⟩

private theorem verified0008_0020 : state0008_0020.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0021 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,9)],[0,4,5,6,7],622608384⟩

private theorem verified0008_0021 : state0008_0021.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0022 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,7)],[0,4,5,6,7],621871104⟩

private theorem verified0008_0022 : state0008_0022.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0023 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,8)],[0,4,5,6,7],621871104⟩

private theorem verified0008_0023 : state0008_0023.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0024 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,10)],[0,4,5,6,7],621871104⟩

private theorem verified0008_0024 : state0008_0024.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0025 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,11)],[0,4,5,6,7],621871104⟩

private theorem verified0008_0025 : state0008_0025.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0026 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,5)],[0,4,5,6,7],619167744⟩

private theorem verified0008_0026 : state0008_0026.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0027 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,4)],[0,4,5,6,7],631701504⟩

private theorem verified0008_0027 : state0008_0027.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0028 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,0)],[0,4,5,6,7],595427328⟩

private theorem verified0008_0028 : state0008_0028.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0029 : PriceSearch.SearchPosition := ⟨5,13,[(3,0,1),(1,0,2),(2,12,2)],[0,4,5,6,7],576282624⟩

private theorem verified0008_0029 : state0008_0029.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0030 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,4,2)],[0,4,5,6,7],571736064⟩

private theorem verified0008_0030 : state0008_0030.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0031 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,6,2)],[0,4,5,6,7],572964864⟩

private theorem verified0008_0031 : state0008_0031.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0032 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,3),(2,1,2)],[0,4,5,6,7],631701504⟩

private theorem verified0008_0032 : state0008_0032.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0033 : PriceSearch.SearchPosition := ⟨6,13,[(3,0,1),(1,0,12)],[0,2,4,5,6,7],415875072⟩

private theorem verified0008_0033 : state0008_0033.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0034 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],463552512⟩

private def saved0008_0034 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0017 verified0008_0017 (
    PriceSearch.Saved.insert state0008_0018 verified0008_0018 (
    PriceSearch.Saved.insert state0008_0019 verified0008_0019 (
    PriceSearch.Saved.insert state0008_0020 verified0008_0020 (
    PriceSearch.Saved.insert state0008_0021 verified0008_0021 (
    PriceSearch.Saved.insert state0008_0022 verified0008_0022 (
    PriceSearch.Saved.insert state0008_0023 verified0008_0023 (
    PriceSearch.Saved.insert state0008_0024 verified0008_0024 (
    PriceSearch.Saved.insert state0008_0025 verified0008_0025 (
    PriceSearch.Saved.insert state0008_0026 verified0008_0026 (
    PriceSearch.Saved.insert state0008_0027 verified0008_0027 (
    PriceSearch.Saved.insert state0008_0028 verified0008_0028 (
    PriceSearch.Saved.insert state0008_0029 verified0008_0029 (
    PriceSearch.Saved.insert state0008_0030 verified0008_0030 (
    PriceSearch.Saved.insert state0008_0031 verified0008_0031 (
    PriceSearch.Saved.empty ledger0008 ranks0008)))))))))))))))

private theorem verified0008_0034 : state0008_0034.Tested ledger0008 ranks0008 :=
  saved0008_0034.completes state0008_0034 (by decide +kernel)

private def state0008_0035 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],412680192⟩

private theorem verified0008_0035 : state0008_0035.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0036 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],412680192⟩

private theorem verified0008_0036 : state0008_0036.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0037 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],411942912⟩

private theorem verified0008_0037 : state0008_0037.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0038 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],411942912⟩

private theorem verified0008_0038 : state0008_0038.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0039 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,0,10)],[0,2,4,5,6,7],411942912⟩

private theorem verified0008_0039 : state0008_0039.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0040 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,0,11)],[0,2,4,5,6,7],411942912⟩

private theorem verified0008_0040 : state0008_0040.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0041 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],421773312⟩

private theorem verified0008_0041 : state0008_0041.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0042 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],421773312⟩

private def saved0008_0042 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0032 verified0008_0032 (
    PriceSearch.Saved.empty ledger0008 ranks0008)

private theorem verified0008_0042 : state0008_0042.Tested ledger0008 ranks0008 :=
  saved0008_0042.completes state0008_0042 (by decide +kernel)

private def state0008_0043 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],409239552⟩

private theorem verified0008_0043 : state0008_0043.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0044 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],404324352⟩

private theorem verified0008_0044 : state0008_0044.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0045 : PriceSearch.SearchPosition := ⟨6,13,[(3,0,1),(1,12,2)],[0,2,4,5,6,7],353574912⟩

private theorem verified0008_0045 : state0008_0045.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0046 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,4,2)],[0,2,4,5,6,7],349028352⟩

private theorem verified0008_0046 : state0008_0046.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0047 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,6,2)],[0,2,4,5,6,7],350257152⟩

private theorem verified0008_0047 : state0008_0047.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0048 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,9,2)],[0,2,4,5,6,7],350257152⟩

private theorem verified0008_0048 : state0008_0048.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0049 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,7,2)],[0,2,4,5,6,7],348782592⟩

private theorem verified0008_0049 : state0008_0049.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0050 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,8,2)],[0,2,4,5,6,7],348782592⟩

private theorem verified0008_0050 : state0008_0050.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0051 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,3),(1,0,2)],[0,2,4,5,6,7],410222592⟩

private theorem verified0008_0051 : state0008_0051.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0052 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,3),(1,0,4)],[0,2,4,5,6,7],417595392⟩

private theorem verified0008_0052 : state0008_0052.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0053 : PriceSearch.SearchPosition := ⟨6,13,[(3,0,3),(1,0,12)],[0,2,4,5,6,7],392036352⟩

private theorem verified0008_0053 : state0008_0053.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0054 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,3),(1,0,3)],[0,2,4,5,6,7],379551744⟩

private theorem verified0008_0054 : state0008_0054.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0055 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,3),(1,0,8)],[0,2,4,5,6,7],388595712⟩

private theorem verified0008_0055 : state0008_0055.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0056 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,3),(1,0,11)],[0,2,4,5,6,7],388595712⟩

private theorem verified0008_0056 : state0008_0056.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0057 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,4),(1,0,2)],[0,2,4,5,6,7],410222592⟩

private theorem verified0008_0057 : state0008_0057.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0058 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,4),(1,0,3)],[0,2,4,5,6,7],417595392⟩

private theorem verified0008_0058 : state0008_0058.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0059 : PriceSearch.SearchPosition := ⟨6,13,[(3,0,4),(1,0,12)],[0,2,4,5,6,7],392036352⟩

private theorem verified0008_0059 : state0008_0059.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0060 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,4),(1,0,4)],[0,2,4,5,6,7],379551744⟩

private theorem verified0008_0060 : state0008_0060.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0061 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,4),(1,0,7)],[0,2,4,5,6,7],388595712⟩

private theorem verified0008_0061 : state0008_0061.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0062 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,4),(1,0,10)],[0,2,4,5,6,7],388595712⟩

private theorem verified0008_0062 : state0008_0062.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0063 : PriceSearch.SearchPosition := ⟨6,13,[(3,0,12),(1,0,2)],[0,2,4,5,6,7],394862592⟩

private theorem verified0008_0063 : state0008_0063.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0064 : PriceSearch.SearchPosition := ⟨6,13,[(3,0,12),(1,0,3)],[0,2,4,5,6,7],389824512⟩

private theorem verified0008_0064 : state0008_0064.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0065 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,6),(1,0,2)],[0,2,4,5,6,7],392527872⟩

private theorem verified0008_0065 : state0008_0065.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0066 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,7),(1,0,2)],[0,2,4,5,6,7],392282112⟩

private theorem verified0008_0066 : state0008_0066.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0067 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,8),(1,0,2)],[0,2,4,5,6,7],392282112⟩

private theorem verified0008_0067 : state0008_0067.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0068 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,9),(1,0,2)],[0,2,4,5,6,7],392527872⟩

private theorem verified0008_0068 : state0008_0068.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0069 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,10),(1,0,2)],[0,2,4,5,6,7],392282112⟩

private theorem verified0008_0069 : state0008_0069.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0070 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,11),(1,0,2)],[0,2,4,5,6,7],392282112⟩

private theorem verified0008_0070 : state0008_0070.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0071 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,5),(1,0,2)],[0,2,4,5,6,7],389332992⟩

private theorem verified0008_0071 : state0008_0071.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0072 : PriceSearch.SearchPosition := ⟨7,13,[(3,0,12)],[0,1,2,4,5,6,7],206733312⟩

private def saved0008_0072 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0063 verified0008_0063 (
    PriceSearch.Saved.insert state0008_0064 verified0008_0064 (
    PriceSearch.Saved.empty ledger0008 ranks0008))

private theorem verified0008_0072 : state0008_0072.Tested ledger0008 ranks0008 :=
  saved0008_0072.completes state0008_0072 (by decide +kernel)

private def state0008_0073 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,1)],[0,1,2,4,5,6,7],242122752⟩

private def saved0008_0073 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0033 verified0008_0033 (
    PriceSearch.Saved.insert state0008_0034 verified0008_0034 (
    PriceSearch.Saved.insert state0008_0035 verified0008_0035 (
    PriceSearch.Saved.insert state0008_0036 verified0008_0036 (
    PriceSearch.Saved.insert state0008_0037 verified0008_0037 (
    PriceSearch.Saved.insert state0008_0038 verified0008_0038 (
    PriceSearch.Saved.insert state0008_0039 verified0008_0039 (
    PriceSearch.Saved.insert state0008_0040 verified0008_0040 (
    PriceSearch.Saved.insert state0008_0041 verified0008_0041 (
    PriceSearch.Saved.insert state0008_0042 verified0008_0042 (
    PriceSearch.Saved.insert state0008_0043 verified0008_0043 (
    PriceSearch.Saved.insert state0008_0044 verified0008_0044 (
    PriceSearch.Saved.insert state0008_0045 verified0008_0045 (
    PriceSearch.Saved.insert state0008_0046 verified0008_0046 (
    PriceSearch.Saved.insert state0008_0047 verified0008_0047 (
    PriceSearch.Saved.insert state0008_0048 verified0008_0048 (
    PriceSearch.Saved.insert state0008_0049 verified0008_0049 (
    PriceSearch.Saved.insert state0008_0050 verified0008_0050 (
    PriceSearch.Saved.empty ledger0008 ranks0008))))))))))))))))))

private theorem verified0008_0073 : state0008_0073.Tested ledger0008 ranks0008 :=
  saved0008_0073.completes state0008_0073 (by decide +kernel)

private def state0008_0074 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,3)],[0,1,2,4,5,6,7],214843392⟩

private def saved0008_0074 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0051 verified0008_0051 (
    PriceSearch.Saved.insert state0008_0052 verified0008_0052 (
    PriceSearch.Saved.insert state0008_0053 verified0008_0053 (
    PriceSearch.Saved.insert state0008_0054 verified0008_0054 (
    PriceSearch.Saved.insert state0008_0055 verified0008_0055 (
    PriceSearch.Saved.insert state0008_0056 verified0008_0056 (
    PriceSearch.Saved.empty ledger0008 ranks0008))))))

private theorem verified0008_0074 : state0008_0074.Tested ledger0008 ranks0008 :=
  saved0008_0074.completes state0008_0074 (by decide +kernel)

private def state0008_0075 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,4)],[0,1,2,4,5,6,7],214843392⟩

private def saved0008_0075 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0057 verified0008_0057 (
    PriceSearch.Saved.insert state0008_0058 verified0008_0058 (
    PriceSearch.Saved.insert state0008_0059 verified0008_0059 (
    PriceSearch.Saved.insert state0008_0060 verified0008_0060 (
    PriceSearch.Saved.insert state0008_0061 verified0008_0061 (
    PriceSearch.Saved.insert state0008_0062 verified0008_0062 (
    PriceSearch.Saved.empty ledger0008 ranks0008))))))

private theorem verified0008_0075 : state0008_0075.Tested ledger0008 ranks0008 :=
  saved0008_0075.completes state0008_0075 (by decide +kernel)

private def state0008_0076 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,6)],[0,1,2,4,5,6,7],203538432⟩

private def saved0008_0076 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0065 verified0008_0065 (
    PriceSearch.Saved.empty ledger0008 ranks0008)

private theorem verified0008_0076 : state0008_0076.Tested ledger0008 ranks0008 :=
  saved0008_0076.completes state0008_0076 (by decide +kernel)

private def state0008_0077 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,9)],[0,1,2,4,5,6,7],203538432⟩

private def saved0008_0077 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0068 verified0008_0068 (
    PriceSearch.Saved.empty ledger0008 ranks0008)

private theorem verified0008_0077 : state0008_0077.Tested ledger0008 ranks0008 :=
  saved0008_0077.completes state0008_0077 (by decide +kernel)

private def state0008_0078 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,7)],[0,1,2,4,5,6,7],203538432⟩

private def saved0008_0078 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0066 verified0008_0066 (
    PriceSearch.Saved.empty ledger0008 ranks0008)

private theorem verified0008_0078 : state0008_0078.Tested ledger0008 ranks0008 :=
  saved0008_0078.completes state0008_0078 (by decide +kernel)

private def state0008_0079 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,8)],[0,1,2,4,5,6,7],203538432⟩

private def saved0008_0079 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0067 verified0008_0067 (
    PriceSearch.Saved.empty ledger0008 ranks0008)

private theorem verified0008_0079 : state0008_0079.Tested ledger0008 ranks0008 :=
  saved0008_0079.completes state0008_0079 (by decide +kernel)

private def state0008_0080 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,10)],[0,1,2,4,5,6,7],203538432⟩

private def saved0008_0080 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0069 verified0008_0069 (
    PriceSearch.Saved.empty ledger0008 ranks0008)

private theorem verified0008_0080 : state0008_0080.Tested ledger0008 ranks0008 :=
  saved0008_0080.completes state0008_0080 (by decide +kernel)

private def state0008_0081 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,11)],[0,1,2,4,5,6,7],203538432⟩

private def saved0008_0081 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0070 verified0008_0070 (
    PriceSearch.Saved.empty ledger0008 ranks0008)

private theorem verified0008_0081 : state0008_0081.Tested ledger0008 ranks0008 :=
  saved0008_0081.completes state0008_0081 (by decide +kernel)

private def state0008_0082 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,2)],[0,1,2,4,5,6,7],214843392⟩

private theorem verified0008_0082 : state0008_0082.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0083 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,5)],[0,1,2,4,5,6,7],200097792⟩

private def saved0008_0083 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0071 verified0008_0071 (
    PriceSearch.Saved.empty ledger0008 ranks0008)

private theorem verified0008_0083 : state0008_0083.Tested ledger0008 ranks0008 :=
  saved0008_0083.completes state0008_0083 (by decide +kernel)

private def state0008_0084 : PriceSearch.SearchPosition := ⟨7,13,[(3,12,1)],[0,1,2,4,5,6,7],137428992⟩

private theorem verified0008_0084 : state0008_0084.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0085 : PriceSearch.SearchPosition := ⟨7,12,[(3,7,1)],[0,1,2,4,5,6,7],130056192⟩

private theorem verified0008_0085 : state0008_0085.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0086 : PriceSearch.SearchPosition := ⟨7,12,[(3,8,1)],[0,1,2,4,5,6,7],130056192⟩

private theorem verified0008_0086 : state0008_0086.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0087 : PriceSearch.SearchPosition := ⟨7,12,[(3,10,1)],[0,1,2,4,5,6,7],130056192⟩

private theorem verified0008_0087 : state0008_0087.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0088 : PriceSearch.SearchPosition := ⟨7,12,[(3,11,1)],[0,1,2,4,5,6,7],130056192⟩

private theorem verified0008_0088 : state0008_0088.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0089 : PriceSearch.SearchPosition := ledger0008.rootPosition

private def saved0008_0089 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0072 verified0008_0072 (
    PriceSearch.Saved.insert state0008_0073 verified0008_0073 (
    PriceSearch.Saved.insert state0008_0074 verified0008_0074 (
    PriceSearch.Saved.insert state0008_0075 verified0008_0075 (
    PriceSearch.Saved.insert state0008_0076 verified0008_0076 (
    PriceSearch.Saved.insert state0008_0077 verified0008_0077 (
    PriceSearch.Saved.insert state0008_0078 verified0008_0078 (
    PriceSearch.Saved.insert state0008_0079 verified0008_0079 (
    PriceSearch.Saved.insert state0008_0080 verified0008_0080 (
    PriceSearch.Saved.insert state0008_0081 verified0008_0081 (
    PriceSearch.Saved.insert state0008_0082 verified0008_0082 (
    PriceSearch.Saved.insert state0008_0083 verified0008_0083 (
    PriceSearch.Saved.insert state0008_0084 verified0008_0084 (
    PriceSearch.Saved.insert state0008_0085 verified0008_0085 (
    PriceSearch.Saved.insert state0008_0086 verified0008_0086 (
    PriceSearch.Saved.insert state0008_0087 verified0008_0087 (
    PriceSearch.Saved.insert state0008_0088 verified0008_0088 (
    PriceSearch.Saved.empty ledger0008 ranks0008)))))))))))))))))

private theorem verified0008_0089 : state0008_0089.Tested ledger0008 ranks0008 :=
  saved0008_0089.completes state0008_0089 (by decide +kernel)

theorem covered0008 : ledger0008.Certificate :=
  ledger0008.certificate_search ranks0008 checkedHeader0008 verified0008_0089

end Levine.BookPair.PriceChecks


namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0019 : ledger0019.sortedSlot ranks0019 0=true :=
  by kernel_check_true

private theorem ordered_1_0019 : ledger0019.sortedSlot ranks0019 1=true :=
  by kernel_check_true

private theorem ordered_2_0019 : ledger0019.sortedSlot ranks0019 2=true :=
  by kernel_check_true

private theorem ordered_3_0019 : ledger0019.sortedSlot ranks0019 3=true :=
  by kernel_check_true

private theorem ordered_4_0019 : ledger0019.sortedSlot ranks0019 4=true :=
  by kernel_check_true

private theorem ordered_5_0019 : ledger0019.sortedSlot ranks0019 5=true :=
  by kernel_check_true

private theorem ordered_6_0019 : ledger0019.sortedSlot ranks0019 6=true :=
  by kernel_check_true

private theorem ordered_7_0019 : ledger0019.sortedSlot ranks0019 7=true :=
  by kernel_check_true

private theorem names_0_0019 : ledger0019.coveredSlot ranks0019 0=true :=
  by kernel_check_true

private theorem names_1_0019 : ledger0019.coveredSlot ranks0019 1=true :=
  by kernel_check_true

private theorem names_2_0019 : ledger0019.coveredSlot ranks0019 2=true :=
  by kernel_check_true

private theorem names_3_0019 : ledger0019.coveredSlot ranks0019 3=true :=
  by kernel_check_true

private theorem names_4_0019 : ledger0019.coveredSlot ranks0019 4=true :=
  by kernel_check_true

private theorem names_5_0019 : ledger0019.coveredSlot ranks0019 5=true :=
  by kernel_check_true

private theorem names_6_0019 : ledger0019.coveredSlot ranks0019 6=true :=
  by kernel_check_true

private theorem names_7_0019 : ledger0019.coveredSlot ranks0019 7=true :=
  by kernel_check_true

private theorem checkedSlots0019 : ledger0019.slotChecks ranks0019=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0019.sortedSlot ranks0019 u && ledger0019.coveredSlot ranks0019 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0019,names_0_0019⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0019,names_1_0019⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0019,names_2_0019⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0019,names_3_0019⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0019,names_4_0019⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0019,names_5_0019⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0019,names_6_0019⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0019,names_7_0019⟩)

private theorem pairs0_0019 : (List.finRange 8).all (ledger0019.rawTestPair ranks0019 0)=true :=
  by kernel_check_true

private theorem pairs1_0019 : (List.finRange 8).all (ledger0019.rawTestPair ranks0019 1)=true :=
  by kernel_check_true

private theorem pair2_4_0019 : ledger0019.rawTestPair ranks0019 2 4=true :=
  by kernel_check_true

private theorem pairs2_0019 : (List.finRange 8).all (ledger0019.rawTestPair ranks0019 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0019.rawTestPair ranks0019 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_4_0019 (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs3_0019 : (List.finRange 8).all (ledger0019.rawTestPair ranks0019 3)=true :=
  by kernel_check_true

private theorem pairs4_0019 : (List.finRange 8).all (ledger0019.rawTestPair ranks0019 4)=true :=
  by kernel_check_true

private theorem pairs5_0019 : (List.finRange 8).all (ledger0019.rawTestPair ranks0019 5)=true :=
  by kernel_check_true

private theorem pairs6_0019 : (List.finRange 8).all (ledger0019.rawTestPair ranks0019 6)=true :=
  by kernel_check_true

private theorem pairs7_0019 : (List.finRange 8).all (ledger0019.rawTestPair ranks0019 7)=true :=
  by kernel_check_true

private theorem tail_0_0019 : ledger0019.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0019 : ledger0019.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0019 : ledger0019.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0019 : ledger0019.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0019 : ledger0019.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0019 : ledger0019.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0019 : ledger0019.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0019 : ledger0019.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0019 : ledger0019.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0019 : ledger0019.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0019 : ledger0019.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0019 : ledger0019.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0019 : ledger0019.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0019 : ledger0019.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0019 : ledger0019.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0019 : ledger0019.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0019 : ledger0019.searchHeader ranks0019=true :=
  ledger0019.header_of_parts ranks0019 checkedSlots0019
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0019.rawTestPair ranks0019 u)) pairs0_0019 pairs1_0019 pairs2_0019 pairs3_0019 pairs4_0019 pairs5_0019 pairs6_0019 pairs7_0019)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0019.tailWindow) tail_0_0019 tail_1_0019 tail_2_0019 tail_3_0019 tail_4_0019 tail_5_0019 tail_6_0019 tail_7_0019 tail_8_0019 tail_9_0019 tail_10_0019 tail_11_0019 tail_12_0019 tail_13_0019 tail_14_0019 tail_15_0019)

private def state0019_0000 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,1)],[0,2,3,4,5,6,7],231800832⟩

private theorem verified0019_0000 : state0019_0000.Tested ledger0019 ranks0019 :=
  by decide +kernel

private def state0019_0001 : PriceSearch.SearchPosition := ledger0019.rootPosition

private def saved0019_0001 : PriceSearch.Saved ledger0019 ranks0019 :=
  PriceSearch.Saved.insert state0019_0000 verified0019_0000 (
    PriceSearch.Saved.empty ledger0019 ranks0019)

private theorem verified0019_0001 : state0019_0001.Tested ledger0019 ranks0019 :=
  saved0019_0001.completes state0019_0001 (by decide +kernel)

theorem covered0019 : ledger0019.Certificate :=
  ledger0019.certificate_search ranks0019 checkedHeader0019 verified0019_0001

private theorem ordered_0_0020 : ledger0020.sortedSlot ranks0020 0=true :=
  by kernel_check_true

private theorem ordered_1_0020 : ledger0020.sortedSlot ranks0020 1=true :=
  by kernel_check_true

private theorem ordered_2_0020 : ledger0020.sortedSlot ranks0020 2=true :=
  by kernel_check_true

private theorem ordered_3_0020 : ledger0020.sortedSlot ranks0020 3=true :=
  by kernel_check_true

private theorem ordered_4_0020 : ledger0020.sortedSlot ranks0020 4=true :=
  by kernel_check_true

private theorem ordered_5_0020 : ledger0020.sortedSlot ranks0020 5=true :=
  by kernel_check_true

private theorem ordered_6_0020 : ledger0020.sortedSlot ranks0020 6=true :=
  by kernel_check_true

private theorem ordered_7_0020 : ledger0020.sortedSlot ranks0020 7=true :=
  by kernel_check_true

private theorem names_0_0020 : ledger0020.coveredSlot ranks0020 0=true :=
  by kernel_check_true

private theorem names_1_0020 : ledger0020.coveredSlot ranks0020 1=true :=
  by kernel_check_true

private theorem names_2_0020 : ledger0020.coveredSlot ranks0020 2=true :=
  by kernel_check_true

private theorem names_3_0020 : ledger0020.coveredSlot ranks0020 3=true :=
  by kernel_check_true

private theorem names_4_0020 : ledger0020.coveredSlot ranks0020 4=true :=
  by kernel_check_true

private theorem names_5_0020 : ledger0020.coveredSlot ranks0020 5=true :=
  by kernel_check_true

private theorem names_6_0020 : ledger0020.coveredSlot ranks0020 6=true :=
  by kernel_check_true

private theorem names_7_0020 : ledger0020.coveredSlot ranks0020 7=true :=
  by kernel_check_true

private theorem checkedSlots0020 : ledger0020.slotChecks ranks0020=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0020.sortedSlot ranks0020 u && ledger0020.coveredSlot ranks0020 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0020,names_0_0020⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0020,names_1_0020⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0020,names_2_0020⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0020,names_3_0020⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0020,names_4_0020⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0020,names_5_0020⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0020,names_6_0020⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0020,names_7_0020⟩)

private theorem pair0_4_0020 : ledger0020.rawTestPair ranks0020 0 4=true :=
  by kernel_check_true

private theorem pairs0_0020 : (List.finRange 8).all (ledger0020.rawTestPair ranks0020 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0020.rawTestPair ranks0020 0)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair0_4_0020 (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0020 : (List.finRange 8).all (ledger0020.rawTestPair ranks0020 1)=true :=
  by kernel_check_true

private theorem pair2_4_0020 : ledger0020.rawTestPair ranks0020 2 4=true :=
  by kernel_check_true

private theorem pairs2_0020 : (List.finRange 8).all (ledger0020.rawTestPair ranks0020 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0020.rawTestPair ranks0020 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_4_0020 (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs3_0020 : (List.finRange 8).all (ledger0020.rawTestPair ranks0020 3)=true :=
  by kernel_check_true

private theorem pair4_5_0020 : ledger0020.rawTestPair ranks0020 4 5=true :=
  by kernel_check_true

private theorem pair4_6_0020 : ledger0020.rawTestPair ranks0020 4 6=true :=
  by kernel_check_true

private theorem pair4_7_0020 : ledger0020.rawTestPair ranks0020 4 7=true :=
  by kernel_check_true

private theorem pairs4_0020 : (List.finRange 8).all (ledger0020.rawTestPair ranks0020 4)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0020.rawTestPair ranks0020 4)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair4_5_0020 pair4_6_0020 pair4_7_0020

private theorem pairs5_0020 : (List.finRange 8).all (ledger0020.rawTestPair ranks0020 5)=true :=
  by kernel_check_true

private theorem pairs6_0020 : (List.finRange 8).all (ledger0020.rawTestPair ranks0020 6)=true :=
  by kernel_check_true

private theorem pairs7_0020 : (List.finRange 8).all (ledger0020.rawTestPair ranks0020 7)=true :=
  by kernel_check_true

private theorem tail_0_0020 : ledger0020.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0020 : ledger0020.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0020 : ledger0020.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0020 : ledger0020.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0020 : ledger0020.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0020 : ledger0020.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0020 : ledger0020.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0020 : ledger0020.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0020 : ledger0020.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0020 : ledger0020.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0020 : ledger0020.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0020 : ledger0020.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0020 : ledger0020.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0020 : ledger0020.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0020 : ledger0020.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0020 : ledger0020.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0020 : ledger0020.searchHeader ranks0020=true :=
  ledger0020.header_of_parts ranks0020 checkedSlots0020
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0020.rawTestPair ranks0020 u)) pairs0_0020 pairs1_0020 pairs2_0020 pairs3_0020 pairs4_0020 pairs5_0020 pairs6_0020 pairs7_0020)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0020.tailWindow) tail_0_0020 tail_1_0020 tail_2_0020 tail_3_0020 tail_4_0020 tail_5_0020 tail_6_0020 tail_7_0020 tail_8_0020 tail_9_0020 tail_10_0020 tail_11_0020 tail_12_0020 tail_13_0020 tail_14_0020 tail_15_0020)

private def state0020_0000 : PriceSearch.SearchPosition := ⟨6,11,[(7,0,1),(1,0,4)],[0,2,3,4,5,6],451313664⟩

private theorem verified0020_0000 : state0020_0000.Tested ledger0020 ranks0020 :=
  by decide +kernel

private def state0020_0001 : PriceSearch.SearchPosition := ⟨7,11,[(7,0,1)],[0,1,2,3,4,5,6],232292352⟩

private def saved0020_0001 : PriceSearch.Saved ledger0020 ranks0020 :=
  PriceSearch.Saved.insert state0020_0000 verified0020_0000 (
    PriceSearch.Saved.empty ledger0020 ranks0020)

private theorem verified0020_0001 : state0020_0001.Tested ledger0020 ranks0020 :=
  saved0020_0001.completes state0020_0001 (by decide +kernel)

private def state0020_0002 : PriceSearch.SearchPosition := ⟨7,11,[(7,0,3)],[0,1,2,3,4,5,6],206733312⟩

private theorem verified0020_0002 : state0020_0002.Tested ledger0020 ranks0020 :=
  by decide +kernel

private def state0020_0003 : PriceSearch.SearchPosition := ⟨7,11,[(7,0,2)],[0,1,2,3,4,5,6],203784192⟩

private theorem verified0020_0003 : state0020_0003.Tested ledger0020 ranks0020 :=
  by decide +kernel

private def state0020_0004 : PriceSearch.SearchPosition := ledger0020.rootPosition

private def saved0020_0004 : PriceSearch.Saved ledger0020 ranks0020 :=
  PriceSearch.Saved.insert state0020_0001 verified0020_0001 (
    PriceSearch.Saved.insert state0020_0002 verified0020_0002 (
    PriceSearch.Saved.insert state0020_0003 verified0020_0003 (
    PriceSearch.Saved.empty ledger0020 ranks0020)))

private theorem verified0020_0004 : state0020_0004.Tested ledger0020 ranks0020 :=
  saved0020_0004.completes state0020_0004 (by decide +kernel)

theorem covered0020 : ledger0020.Certificate :=
  ledger0020.certificate_search ranks0020 checkedHeader0020 verified0020_0004

end Levine.BookPair.PriceChecks
