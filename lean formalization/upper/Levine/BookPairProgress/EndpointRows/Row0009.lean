import Levine.BookPairPriceData.Part005
import Levine.BookPairPriceData.Part007
import Levine.BookPairPriceData.Part008
import Levine.BookPairPriceRankData.Part005
import Levine.BookPairPriceRankData.Part007
import Levine.BookPairPriceRankData.Part008
import Levine.BookPairPriceSlotChecks
import Levine.Quotient.CensusBoolean


namespace Levine.BookPair.Verified.Endpoints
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

end Levine.BookPair.Verified.Endpoints
