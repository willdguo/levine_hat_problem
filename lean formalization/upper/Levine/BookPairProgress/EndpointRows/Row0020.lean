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

end Levine.BookPair.Verified.Endpoints
