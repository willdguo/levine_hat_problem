import Levine.BookPairPriceData.Part008
import Levine.BookPairPriceData.Part010
import Levine.BookPairPriceData.Part011
import Levine.BookPairPriceRankData.Part008
import Levine.BookPairPriceRankData.Part010
import Levine.BookPairPriceRankData.Part011
import Levine.BookPairPriceSlotChecks
import Levine.Quotient.CensusBoolean


namespace Levine.BookPair.Verified.Endpoints
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0017 : ledger0017.sortedSlot ranks0017 0=true :=
  by kernel_check_true

private theorem ordered_1_0017 : ledger0017.sortedSlot ranks0017 1=true :=
  by kernel_check_true

private theorem ordered_2_0017 : ledger0017.sortedSlot ranks0017 2=true :=
  by kernel_check_true

private theorem ordered_3_0017 : ledger0017.sortedSlot ranks0017 3=true :=
  by kernel_check_true

private theorem ordered_4_0017 : ledger0017.sortedSlot ranks0017 4=true :=
  by kernel_check_true

private theorem ordered_5_0017 : ledger0017.sortedSlot ranks0017 5=true :=
  by kernel_check_true

private theorem ordered_6_0017 : ledger0017.sortedSlot ranks0017 6=true :=
  by kernel_check_true

private theorem ordered_7_0017 : ledger0017.sortedSlot ranks0017 7=true :=
  by kernel_check_true

private theorem names_0_0017 : ledger0017.coveredSlot ranks0017 0=true :=
  by kernel_check_true

private theorem names_1_0017 : ledger0017.coveredSlot ranks0017 1=true :=
  by kernel_check_true

private theorem names_2_0017 : ledger0017.coveredSlot ranks0017 2=true :=
  by kernel_check_true

private theorem names_3_0017 : ledger0017.coveredSlot ranks0017 3=true :=
  by kernel_check_true

private theorem names_4_0017 : ledger0017.coveredSlot ranks0017 4=true :=
  by kernel_check_true

private theorem names_5_0017 : ledger0017.coveredSlot ranks0017 5=true :=
  by kernel_check_true

private theorem names_6_0017 : ledger0017.coveredSlot ranks0017 6=true :=
  by kernel_check_true

private theorem names_7_0017 : ledger0017.coveredSlot ranks0017 7=true :=
  by kernel_check_true

private theorem checkedSlots0017 : ledger0017.slotChecks ranks0017=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0017.sortedSlot ranks0017 u && ledger0017.coveredSlot ranks0017 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0017,names_0_0017⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0017,names_1_0017⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0017,names_2_0017⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0017,names_3_0017⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0017,names_4_0017⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0017,names_5_0017⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0017,names_6_0017⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0017,names_7_0017⟩)

private theorem pair0_2_0017 : ledger0017.rawTestPair ranks0017 0 2=true :=
  by kernel_check_true

private theorem pairs0_0017 : (List.finRange 8).all (ledger0017.rawTestPair ranks0017 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0017.rawTestPair ranks0017 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0017 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0017 : (List.finRange 8).all (ledger0017.rawTestPair ranks0017 1)=true :=
  by kernel_check_true

private theorem pair2_3_0017 : ledger0017.rawTestPair ranks0017 2 3=true :=
  by kernel_check_true

private theorem pair2_4_0017 : ledger0017.rawTestPair ranks0017 2 4=true :=
  by kernel_check_true

private theorem pair2_5_0017 : ledger0017.rawTestPair ranks0017 2 5=true :=
  by kernel_check_true

private theorem pair2_6_0017 : ledger0017.rawTestPair ranks0017 2 6=true :=
  by kernel_check_true

private theorem pair2_7_0017 : ledger0017.rawTestPair ranks0017 2 7=true :=
  by kernel_check_true

private theorem pairs2_0017 : (List.finRange 8).all (ledger0017.rawTestPair ranks0017 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0017.rawTestPair ranks0017 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0017 pair2_4_0017 pair2_5_0017 pair2_6_0017 pair2_7_0017

private theorem pairs3_0017 : (List.finRange 8).all (ledger0017.rawTestPair ranks0017 3)=true :=
  by kernel_check_true

private theorem pairs4_0017 : (List.finRange 8).all (ledger0017.rawTestPair ranks0017 4)=true :=
  by kernel_check_true

private theorem pairs5_0017 : (List.finRange 8).all (ledger0017.rawTestPair ranks0017 5)=true :=
  by kernel_check_true

private theorem pairs6_0017 : (List.finRange 8).all (ledger0017.rawTestPair ranks0017 6)=true :=
  by kernel_check_true

private theorem pairs7_0017 : (List.finRange 8).all (ledger0017.rawTestPair ranks0017 7)=true :=
  by kernel_check_true

private theorem tail_0_0017 : ledger0017.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0017 : ledger0017.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0017 : ledger0017.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0017 : ledger0017.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0017 : ledger0017.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0017 : ledger0017.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0017 : ledger0017.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0017 : ledger0017.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0017 : ledger0017.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0017 : ledger0017.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0017 : ledger0017.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0017 : ledger0017.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0017 : ledger0017.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0017 : ledger0017.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0017 : ledger0017.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0017 : ledger0017.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0017 : ledger0017.searchHeader ranks0017=true :=
  ledger0017.header_of_parts ranks0017 checkedSlots0017
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0017.rawTestPair ranks0017 u)) pairs0_0017 pairs1_0017 pairs2_0017 pairs3_0017 pairs4_0017 pairs5_0017 pairs6_0017 pairs7_0017)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0017.tailWindow) tail_0_0017 tail_1_0017 tail_2_0017 tail_3_0017 tail_4_0017 tail_5_0017 tail_6_0017 tail_7_0017 tail_8_0017 tail_9_0017 tail_10_0017 tail_11_0017 tail_12_0017 tail_13_0017 tail_14_0017 tail_15_0017)

private def state0017_0000 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(0,1,2)],[2,3,4,5,6,7],450330624⟩

private theorem verified0017_0000 : state0017_0000.Tested ledger0017 ranks0017 :=
  by decide +kernel

private def state0017_0001 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,1)],[0,2,3,4,5,6,7],233275392⟩

private def saved0017_0001 : PriceSearch.Saved ledger0017 ranks0017 :=
  PriceSearch.Saved.insert state0017_0000 verified0017_0000 (
    PriceSearch.Saved.empty ledger0017 ranks0017)

private theorem verified0017_0001 : state0017_0001.Tested ledger0017 ranks0017 :=
  saved0017_0001.completes state0017_0001 (by decide +kernel)

private def state0017_0002 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,3)],[0,2,3,4,5,6,7],207224832⟩

private theorem verified0017_0002 : state0017_0002.Tested ledger0017 ranks0017 :=
  by decide +kernel

private def state0017_0003 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,4)],[0,2,3,4,5,6,7],207224832⟩

private theorem verified0017_0003 : state0017_0003.Tested ledger0017 ranks0017 :=
  by decide +kernel

private def state0017_0004 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,5)],[0,2,3,4,5,6,7],203292672⟩

private theorem verified0017_0004 : state0017_0004.Tested ledger0017 ranks0017 :=
  by decide +kernel

private def state0017_0005 : PriceSearch.SearchPosition := ⟨7,12,[(1,0,11)],[0,2,3,4,5,6,7],199360512⟩

private theorem verified0017_0005 : state0017_0005.Tested ledger0017 ranks0017 :=
  by decide +kernel

private def state0017_0006 : PriceSearch.SearchPosition := ledger0017.rootPosition

private def saved0017_0006 : PriceSearch.Saved ledger0017 ranks0017 :=
  PriceSearch.Saved.insert state0017_0001 verified0017_0001 (
    PriceSearch.Saved.insert state0017_0002 verified0017_0002 (
    PriceSearch.Saved.insert state0017_0003 verified0017_0003 (
    PriceSearch.Saved.insert state0017_0004 verified0017_0004 (
    PriceSearch.Saved.insert state0017_0005 verified0017_0005 (
    PriceSearch.Saved.empty ledger0017 ranks0017)))))

private theorem verified0017_0006 : state0017_0006.Tested ledger0017 ranks0017 :=
  saved0017_0006.completes state0017_0006 (by decide +kernel)

theorem covered0017 : ledger0017.Certificate :=
  ledger0017.certificate_search ranks0017 checkedHeader0017 verified0017_0006

end Levine.BookPair.Verified.Endpoints
