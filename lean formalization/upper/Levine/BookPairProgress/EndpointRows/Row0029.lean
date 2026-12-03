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

private theorem ordered_0_0029 : ledger0029.sortedSlot ranks0029 0=true :=
  by kernel_check_true

private theorem ordered_1_0029 : ledger0029.sortedSlot ranks0029 1=true :=
  by kernel_check_true

private theorem ordered_2_0029 : ledger0029.sortedSlot ranks0029 2=true :=
  by kernel_check_true

private theorem ordered_3_0029 : ledger0029.sortedSlot ranks0029 3=true :=
  by kernel_check_true

private theorem ordered_4_0029 : ledger0029.sortedSlot ranks0029 4=true :=
  by kernel_check_true

private theorem ordered_5_0029 : ledger0029.sortedSlot ranks0029 5=true :=
  by kernel_check_true

private theorem ordered_6_0029 : ledger0029.sortedSlot ranks0029 6=true :=
  by kernel_check_true

private theorem ordered_7_0029 : ledger0029.sortedSlot ranks0029 7=true :=
  by kernel_check_true

private theorem names_0_0029 : ledger0029.coveredSlot ranks0029 0=true :=
  by kernel_check_true

private theorem names_1_0029 : ledger0029.coveredSlot ranks0029 1=true :=
  by kernel_check_true

private theorem names_2_0029 : ledger0029.coveredSlot ranks0029 2=true :=
  by kernel_check_true

private theorem names_3_0029 : ledger0029.coveredSlot ranks0029 3=true :=
  by kernel_check_true

private theorem names_4_0029 : ledger0029.coveredSlot ranks0029 4=true :=
  by kernel_check_true

private theorem names_5_0029 : ledger0029.coveredSlot ranks0029 5=true :=
  by kernel_check_true

private theorem names_6_0029 : ledger0029.coveredSlot ranks0029 6=true :=
  by kernel_check_true

private theorem names_7_0029 : ledger0029.coveredSlot ranks0029 7=true :=
  by kernel_check_true

private theorem checkedSlots0029 : ledger0029.slotChecks ranks0029=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0029.sortedSlot ranks0029 u && ledger0029.coveredSlot ranks0029 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0029,names_0_0029⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0029,names_1_0029⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0029,names_2_0029⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0029,names_3_0029⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0029,names_4_0029⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0029,names_5_0029⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0029,names_6_0029⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0029,names_7_0029⟩)

private theorem pair0_1_0029 : ledger0029.rawTestPair ranks0029 0 1=true :=
  by kernel_check_true

private theorem pair0_2_0029 : ledger0029.rawTestPair ranks0029 0 2=true :=
  by kernel_check_true

private theorem pair0_3_0029 : ledger0029.rawTestPair ranks0029 0 3=true :=
  by kernel_check_true

private theorem pair0_4_0029 : ledger0029.rawTestPair ranks0029 0 4=true :=
  by kernel_check_true

private theorem pair0_5_0029 : ledger0029.rawTestPair ranks0029 0 5=true :=
  by kernel_check_true

private theorem pair0_6_0029 : ledger0029.rawTestPair ranks0029 0 6=true :=
  by kernel_check_true

private theorem pair0_7_0029 : ledger0029.rawTestPair ranks0029 0 7=true :=
  by kernel_check_true

private theorem pairs0_0029 : (List.finRange 8).all (ledger0029.rawTestPair ranks0029 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0029.rawTestPair ranks0029 0)
    (by decide +kernel) pair0_1_0029 pair0_2_0029 pair0_3_0029 pair0_4_0029 pair0_5_0029 pair0_6_0029 pair0_7_0029

private theorem pairs1_0029 : (List.finRange 8).all (ledger0029.rawTestPair ranks0029 1)=true :=
  by kernel_check_true

private theorem pairs2_0029 : (List.finRange 8).all (ledger0029.rawTestPair ranks0029 2)=true :=
  by kernel_check_true

private theorem pairs3_0029 : (List.finRange 8).all (ledger0029.rawTestPair ranks0029 3)=true :=
  by kernel_check_true

private theorem pairs4_0029 : (List.finRange 8).all (ledger0029.rawTestPair ranks0029 4)=true :=
  by kernel_check_true

private theorem pairs5_0029 : (List.finRange 8).all (ledger0029.rawTestPair ranks0029 5)=true :=
  by kernel_check_true

private theorem pairs6_0029 : (List.finRange 8).all (ledger0029.rawTestPair ranks0029 6)=true :=
  by kernel_check_true

private theorem pairs7_0029 : (List.finRange 8).all (ledger0029.rawTestPair ranks0029 7)=true :=
  by kernel_check_true

private theorem tail_0_0029 : ledger0029.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0029 : ledger0029.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0029 : ledger0029.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0029 : ledger0029.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0029 : ledger0029.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0029 : ledger0029.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0029 : ledger0029.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0029 : ledger0029.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0029 : ledger0029.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0029 : ledger0029.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0029 : ledger0029.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0029 : ledger0029.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0029 : ledger0029.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0029 : ledger0029.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0029 : ledger0029.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0029 : ledger0029.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0029 : ledger0029.searchHeader ranks0029=true :=
  ledger0029.header_of_parts ranks0029 checkedSlots0029
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0029.rawTestPair ranks0029 u)) pairs0_0029 pairs1_0029 pairs2_0029 pairs3_0029 pairs4_0029 pairs5_0029 pairs6_0029 pairs7_0029)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0029.tailWindow) tail_0_0029 tail_1_0029 tail_2_0029 tail_3_0029 tail_4_0029 tail_5_0029 tail_6_0029 tail_7_0029 tail_8_0029 tail_9_0029 tail_10_0029 tail_11_0029 tail_12_0029 tail_13_0029 tail_14_0029 tail_15_0029)

private def state0029_0000 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(6,1,4)],[0,1,2,4,5,7],457408512⟩

private theorem verified0029_0000 : state0029_0000.Tested ledger0029 ranks0029 :=
  by decide +kernel

private def state0029_0001 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,1)],[0,1,2,4,5,6,7],231800832⟩

private def saved0029_0001 : PriceSearch.Saved ledger0029 ranks0029 :=
  PriceSearch.Saved.insert state0029_0000 verified0029_0000 (
    PriceSearch.Saved.empty ledger0029 ranks0029)

private theorem verified0029_0001 : state0029_0001.Tested ledger0029 ranks0029 :=
  saved0029_0001.completes state0029_0001 (by decide +kernel)

private def state0029_0002 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,2)],[0,1,2,4,5,6,7],205258752⟩

private theorem verified0029_0002 : state0029_0002.Tested ledger0029 ranks0029 :=
  by decide +kernel

private def state0029_0003 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,3)],[0,1,2,4,5,6,7],205258752⟩

private theorem verified0029_0003 : state0029_0003.Tested ledger0029 ranks0029 :=
  by decide +kernel

private def state0029_0004 : PriceSearch.SearchPosition := ledger0029.rootPosition

private def saved0029_0004 : PriceSearch.Saved ledger0029 ranks0029 :=
  PriceSearch.Saved.insert state0029_0001 verified0029_0001 (
    PriceSearch.Saved.insert state0029_0002 verified0029_0002 (
    PriceSearch.Saved.insert state0029_0003 verified0029_0003 (
    PriceSearch.Saved.empty ledger0029 ranks0029)))

private theorem verified0029_0004 : state0029_0004.Tested ledger0029 ranks0029 :=
  saved0029_0004.completes state0029_0004 (by decide +kernel)

theorem covered0029 : ledger0029.Certificate :=
  ledger0029.certificate_search ranks0029 checkedHeader0029 verified0029_0004

end Levine.BookPair.Verified.Endpoints
