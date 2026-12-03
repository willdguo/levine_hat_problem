import Levine.BookPairPriceData.Part013
import Levine.BookPairPriceData.Part015
import Levine.BookPairPriceData.Part022
import Levine.BookPairPriceRankData.Part013
import Levine.BookPairPriceRankData.Part015
import Levine.BookPairPriceRankData.Part022
import Levine.BookPairPriceSlotChecks
import Levine.Quotient.CensusBoolean


namespace Levine.BookPair.Verified.Endpoints
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0043 : ledger0043.sortedSlot ranks0043 0=true :=
  by kernel_check_true

private theorem ordered_1_0043 : ledger0043.sortedSlot ranks0043 1=true :=
  by kernel_check_true

private theorem ordered_2_0043 : ledger0043.sortedSlot ranks0043 2=true :=
  by kernel_check_true

private theorem ordered_3_0043 : ledger0043.sortedSlot ranks0043 3=true :=
  by kernel_check_true

private theorem ordered_4_0043 : ledger0043.sortedSlot ranks0043 4=true :=
  by kernel_check_true

private theorem ordered_5_0043 : ledger0043.sortedSlot ranks0043 5=true :=
  by kernel_check_true

private theorem ordered_6_0043 : ledger0043.sortedSlot ranks0043 6=true :=
  by kernel_check_true

private theorem ordered_7_0043 : ledger0043.sortedSlot ranks0043 7=true :=
  by kernel_check_true

private theorem names_0_0043 : ledger0043.coveredSlot ranks0043 0=true :=
  by kernel_check_true

private theorem names_1_0043 : ledger0043.coveredSlot ranks0043 1=true :=
  by kernel_check_true

private theorem names_2_0043 : ledger0043.coveredSlot ranks0043 2=true :=
  by kernel_check_true

private theorem names_3_0043 : ledger0043.coveredSlot ranks0043 3=true :=
  by kernel_check_true

private theorem names_4_0043 : ledger0043.coveredSlot ranks0043 4=true :=
  by kernel_check_true

private theorem names_5_0043 : ledger0043.coveredSlot ranks0043 5=true :=
  by kernel_check_true

private theorem names_6_0043 : ledger0043.coveredSlot ranks0043 6=true :=
  by kernel_check_true

private theorem names_7_0043 : ledger0043.coveredSlot ranks0043 7=true :=
  by kernel_check_true

private theorem checkedSlots0043 : ledger0043.slotChecks ranks0043=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0043.sortedSlot ranks0043 u && ledger0043.coveredSlot ranks0043 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0043,names_0_0043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0043,names_1_0043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0043,names_2_0043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0043,names_3_0043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0043,names_4_0043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0043,names_5_0043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0043,names_6_0043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0043,names_7_0043⟩)

private theorem pair0_1_0043 : ledger0043.rawTestPair ranks0043 0 1=true :=
  by kernel_check_true

private theorem pair0_2_0043 : ledger0043.rawTestPair ranks0043 0 2=true :=
  by kernel_check_true

private theorem pair0_3_0043 : ledger0043.rawTestPair ranks0043 0 3=true :=
  by kernel_check_true

private theorem pair0_4_0043 : ledger0043.rawTestPair ranks0043 0 4=true :=
  by kernel_check_true

private theorem pair0_5_0043 : ledger0043.rawTestPair ranks0043 0 5=true :=
  by kernel_check_true

private theorem pair0_6_0043 : ledger0043.rawTestPair ranks0043 0 6=true :=
  by kernel_check_true

private theorem pair0_7_0043 : ledger0043.rawTestPair ranks0043 0 7=true :=
  by kernel_check_true

private theorem pairs0_0043 : (List.finRange 8).all (ledger0043.rawTestPair ranks0043 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0043.rawTestPair ranks0043 0)
    (by decide +kernel) pair0_1_0043 pair0_2_0043 pair0_3_0043 pair0_4_0043 pair0_5_0043 pair0_6_0043 pair0_7_0043

private theorem pairs1_0043 : (List.finRange 8).all (ledger0043.rawTestPair ranks0043 1)=true :=
  by kernel_check_true

private theorem pairs2_0043 : (List.finRange 8).all (ledger0043.rawTestPair ranks0043 2)=true :=
  by kernel_check_true

private theorem pairs3_0043 : (List.finRange 8).all (ledger0043.rawTestPair ranks0043 3)=true :=
  by kernel_check_true

private theorem pairs4_0043 : (List.finRange 8).all (ledger0043.rawTestPair ranks0043 4)=true :=
  by kernel_check_true

private theorem pairs5_0043 : (List.finRange 8).all (ledger0043.rawTestPair ranks0043 5)=true :=
  by kernel_check_true

private theorem pairs6_0043 : (List.finRange 8).all (ledger0043.rawTestPair ranks0043 6)=true :=
  by kernel_check_true

private theorem pairs7_0043 : (List.finRange 8).all (ledger0043.rawTestPair ranks0043 7)=true :=
  by kernel_check_true

private theorem tail_0_0043 : ledger0043.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0043 : ledger0043.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0043 : ledger0043.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0043 : ledger0043.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0043 : ledger0043.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0043 : ledger0043.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0043 : ledger0043.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0043 : ledger0043.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0043 : ledger0043.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0043 : ledger0043.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0043 : ledger0043.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0043 : ledger0043.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0043 : ledger0043.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0043 : ledger0043.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0043 : ledger0043.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0043 : ledger0043.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0043 : ledger0043.searchHeader ranks0043=true :=
  ledger0043.header_of_parts ranks0043 checkedSlots0043
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0043.rawTestPair ranks0043 u)) pairs0_0043 pairs1_0043 pairs2_0043 pairs3_0043 pairs4_0043 pairs5_0043 pairs6_0043 pairs7_0043)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0043.tailWindow) tail_0_0043 tail_1_0043 tail_2_0043 tail_3_0043 tail_4_0043 tail_5_0043 tail_6_0043 tail_7_0043 tail_8_0043 tail_9_0043 tail_10_0043 tail_11_0043 tail_12_0043 tail_13_0043 tail_14_0043 tail_15_0043)

private def state0043_0000 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,1)],[0,1,2,4,5,6,7],247805952⟩

private theorem verified0043_0000 : state0043_0000.Tested ledger0043 ranks0043 :=
  by decide +kernel

private def state0043_0001 : PriceSearch.SearchPosition := ledger0043.rootPosition

private def saved0043_0001 : PriceSearch.Saved ledger0043 ranks0043 :=
  PriceSearch.Saved.insert state0043_0000 verified0043_0000 (
    PriceSearch.Saved.empty ledger0043 ranks0043)

private theorem verified0043_0001 : state0043_0001.Tested ledger0043 ranks0043 :=
  saved0043_0001.completes state0043_0001 (by decide +kernel)

theorem covered0043 : ledger0043.Certificate :=
  ledger0043.certificate_search ranks0043 checkedHeader0043 verified0043_0001

end Levine.BookPair.Verified.Endpoints
