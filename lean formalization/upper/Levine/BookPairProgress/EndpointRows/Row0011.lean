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

end Levine.BookPair.Verified.Endpoints
