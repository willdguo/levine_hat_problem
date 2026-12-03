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

private theorem ordered_0_0039 : ledger0039.sortedSlot ranks0039 0=true :=
  by kernel_check_true

private theorem ordered_1_0039 : ledger0039.sortedSlot ranks0039 1=true :=
  by kernel_check_true

private theorem ordered_2_0039 : ledger0039.sortedSlot ranks0039 2=true :=
  by kernel_check_true

private theorem ordered_3_0039 : ledger0039.sortedSlot ranks0039 3=true :=
  by kernel_check_true

private theorem ordered_4_0039 : ledger0039.sortedSlot ranks0039 4=true :=
  by kernel_check_true

private theorem ordered_5_0039 : ledger0039.sortedSlot ranks0039 5=true :=
  by kernel_check_true

private theorem ordered_6_0039 : ledger0039.sortedSlot ranks0039 6=true :=
  by kernel_check_true

private theorem ordered_7_0039 : ledger0039.sortedSlot ranks0039 7=true :=
  by kernel_check_true

private theorem names_0_0039 : ledger0039.coveredSlot ranks0039 0=true :=
  by kernel_check_true

private theorem names_1_0039 : ledger0039.coveredSlot ranks0039 1=true :=
  by kernel_check_true

private theorem names_2_0039 : ledger0039.coveredSlot ranks0039 2=true :=
  by kernel_check_true

private theorem names_3_0039 : ledger0039.coveredSlot ranks0039 3=true :=
  by kernel_check_true

private theorem names_4_0039 : ledger0039.coveredSlot ranks0039 4=true :=
  by kernel_check_true

private theorem names_5_0039 : ledger0039.coveredSlot ranks0039 5=true :=
  by kernel_check_true

private theorem names_6_0039 : ledger0039.coveredSlot ranks0039 6=true :=
  by kernel_check_true

private theorem names_7_0039 : ledger0039.coveredSlot ranks0039 7=true :=
  by kernel_check_true

private theorem checkedSlots0039 : ledger0039.slotChecks ranks0039=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0039.sortedSlot ranks0039 u && ledger0039.coveredSlot ranks0039 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0039,names_0_0039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0039,names_1_0039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0039,names_2_0039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0039,names_3_0039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0039,names_4_0039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0039,names_5_0039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0039,names_6_0039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0039,names_7_0039⟩)

private theorem pair0_1_0039 : ledger0039.rawTestPair ranks0039 0 1=true :=
  by kernel_check_true

private theorem pair0_2_0039 : ledger0039.rawTestPair ranks0039 0 2=true :=
  by kernel_check_true

private theorem pair0_3_0039 : ledger0039.rawTestPair ranks0039 0 3=true :=
  by kernel_check_true

private theorem pair0_4_0039 : ledger0039.rawTestPair ranks0039 0 4=true :=
  by kernel_check_true

private theorem pair0_5_0039 : ledger0039.rawTestPair ranks0039 0 5=true :=
  by kernel_check_true

private theorem pair0_6_0039 : ledger0039.rawTestPair ranks0039 0 6=true :=
  by kernel_check_true

private theorem pair0_7_0039 : ledger0039.rawTestPair ranks0039 0 7=true :=
  by kernel_check_true

private theorem pairs0_0039 : (List.finRange 8).all (ledger0039.rawTestPair ranks0039 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0039.rawTestPair ranks0039 0)
    (by decide +kernel) pair0_1_0039 pair0_2_0039 pair0_3_0039 pair0_4_0039 pair0_5_0039 pair0_6_0039 pair0_7_0039

private theorem pairs1_0039 : (List.finRange 8).all (ledger0039.rawTestPair ranks0039 1)=true :=
  by kernel_check_true

private theorem pairs2_0039 : (List.finRange 8).all (ledger0039.rawTestPair ranks0039 2)=true :=
  by kernel_check_true

private theorem pairs3_0039 : (List.finRange 8).all (ledger0039.rawTestPair ranks0039 3)=true :=
  by kernel_check_true

private theorem pairs4_0039 : (List.finRange 8).all (ledger0039.rawTestPair ranks0039 4)=true :=
  by kernel_check_true

private theorem pairs5_0039 : (List.finRange 8).all (ledger0039.rawTestPair ranks0039 5)=true :=
  by kernel_check_true

private theorem pairs6_0039 : (List.finRange 8).all (ledger0039.rawTestPair ranks0039 6)=true :=
  by kernel_check_true

private theorem pairs7_0039 : (List.finRange 8).all (ledger0039.rawTestPair ranks0039 7)=true :=
  by kernel_check_true

private theorem tail_0_0039 : ledger0039.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0039 : ledger0039.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0039 : ledger0039.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0039 : ledger0039.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0039 : ledger0039.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0039 : ledger0039.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0039 : ledger0039.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0039 : ledger0039.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0039 : ledger0039.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0039 : ledger0039.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0039 : ledger0039.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0039 : ledger0039.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0039 : ledger0039.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0039 : ledger0039.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0039 : ledger0039.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0039 : ledger0039.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0039 : ledger0039.searchHeader ranks0039=true :=
  ledger0039.header_of_parts ranks0039 checkedSlots0039
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0039.rawTestPair ranks0039 u)) pairs0_0039 pairs1_0039 pairs2_0039 pairs3_0039 pairs4_0039 pairs5_0039 pairs6_0039 pairs7_0039)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0039.tailWindow) tail_0_0039 tail_1_0039 tail_2_0039 tail_3_0039 tail_4_0039 tail_5_0039 tail_6_0039 tail_7_0039 tail_8_0039 tail_9_0039 tail_10_0039 tail_11_0039 tail_12_0039 tail_13_0039 tail_14_0039 tail_15_0039)

private def state0039_0000 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(2,1,2)],[0,1,4,5,6,7],446767104⟩

private theorem verified0039_0000 : state0039_0000.Tested ledger0039 ranks0039 :=
  by decide +kernel

private def state0039_0001 : PriceSearch.SearchPosition := ledger0039.rootPosition

private def saved0039_0001 : PriceSearch.Saved ledger0039 ranks0039 :=
  PriceSearch.Saved.insert state0039_0000 verified0039_0000 (
    PriceSearch.Saved.empty ledger0039 ranks0039)

private theorem verified0039_0001 : state0039_0001.Tested ledger0039 ranks0039 :=
  saved0039_0001.completes state0039_0001 (by decide +kernel)

theorem covered0039 : ledger0039.Certificate :=
  ledger0039.certificate_search ranks0039 checkedHeader0039 verified0039_0001

end Levine.BookPair.Verified.Endpoints
