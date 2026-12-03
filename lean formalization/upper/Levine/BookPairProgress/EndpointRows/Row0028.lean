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

private theorem ordered_0_0028 : ledger0028.sortedSlot ranks0028 0=true :=
  by kernel_check_true

private theorem ordered_1_0028 : ledger0028.sortedSlot ranks0028 1=true :=
  by kernel_check_true

private theorem ordered_2_0028 : ledger0028.sortedSlot ranks0028 2=true :=
  by kernel_check_true

private theorem ordered_3_0028 : ledger0028.sortedSlot ranks0028 3=true :=
  by kernel_check_true

private theorem ordered_4_0028 : ledger0028.sortedSlot ranks0028 4=true :=
  by kernel_check_true

private theorem ordered_5_0028 : ledger0028.sortedSlot ranks0028 5=true :=
  by kernel_check_true

private theorem ordered_6_0028 : ledger0028.sortedSlot ranks0028 6=true :=
  by kernel_check_true

private theorem ordered_7_0028 : ledger0028.sortedSlot ranks0028 7=true :=
  by kernel_check_true

private theorem names_0_0028 : ledger0028.coveredSlot ranks0028 0=true :=
  by kernel_check_true

private theorem names_1_0028 : ledger0028.coveredSlot ranks0028 1=true :=
  by kernel_check_true

private theorem names_2_0028 : ledger0028.coveredSlot ranks0028 2=true :=
  by kernel_check_true

private theorem names_3_0028 : ledger0028.coveredSlot ranks0028 3=true :=
  by kernel_check_true

private theorem names_4_0028 : ledger0028.coveredSlot ranks0028 4=true :=
  by kernel_check_true

private theorem names_5_0028 : ledger0028.coveredSlot ranks0028 5=true :=
  by kernel_check_true

private theorem names_6_0028 : ledger0028.coveredSlot ranks0028 6=true :=
  by kernel_check_true

private theorem names_7_0028 : ledger0028.coveredSlot ranks0028 7=true :=
  by kernel_check_true

private theorem checkedSlots0028 : ledger0028.slotChecks ranks0028=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0028.sortedSlot ranks0028 u && ledger0028.coveredSlot ranks0028 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0028,names_0_0028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0028,names_1_0028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0028,names_2_0028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0028,names_3_0028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0028,names_4_0028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0028,names_5_0028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0028,names_6_0028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0028,names_7_0028⟩)

private theorem pair0_6_0028 : ledger0028.rawTestPair ranks0028 0 6=true :=
  by kernel_check_true

private theorem pairs0_0028 : (List.finRange 8).all (ledger0028.rawTestPair ranks0028 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0028.rawTestPair ranks0028 0)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair0_6_0028 (by decide +kernel)

private theorem pairs1_0028 : (List.finRange 8).all (ledger0028.rawTestPair ranks0028 1)=true :=
  by kernel_check_true

private theorem pairs2_0028 : (List.finRange 8).all (ledger0028.rawTestPair ranks0028 2)=true :=
  by kernel_check_true

private theorem pairs3_0028 : (List.finRange 8).all (ledger0028.rawTestPair ranks0028 3)=true :=
  by kernel_check_true

private theorem pairs4_0028 : (List.finRange 8).all (ledger0028.rawTestPair ranks0028 4)=true :=
  by kernel_check_true

private theorem pairs5_0028 : (List.finRange 8).all (ledger0028.rawTestPair ranks0028 5)=true :=
  by kernel_check_true

private theorem pairs6_0028 : (List.finRange 8).all (ledger0028.rawTestPair ranks0028 6)=true :=
  by kernel_check_true

private theorem pairs7_0028 : (List.finRange 8).all (ledger0028.rawTestPair ranks0028 7)=true :=
  by kernel_check_true

private theorem tail_0_0028 : ledger0028.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0028 : ledger0028.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0028 : ledger0028.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0028 : ledger0028.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0028 : ledger0028.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0028 : ledger0028.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0028 : ledger0028.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0028 : ledger0028.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0028 : ledger0028.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0028 : ledger0028.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0028 : ledger0028.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0028 : ledger0028.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0028 : ledger0028.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0028 : ledger0028.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0028 : ledger0028.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0028 : ledger0028.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0028 : ledger0028.searchHeader ranks0028=true :=
  ledger0028.header_of_parts ranks0028 checkedSlots0028
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0028.rawTestPair ranks0028 u)) pairs0_0028 pairs1_0028 pairs2_0028 pairs3_0028 pairs4_0028 pairs5_0028 pairs6_0028 pairs7_0028)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0028.tailWindow) tail_0_0028 tail_1_0028 tail_2_0028 tail_3_0028 tail_4_0028 tail_5_0028 tail_6_0028 tail_7_0028 tail_8_0028 tail_9_0028 tail_10_0028 tail_11_0028 tail_12_0028 tail_13_0028 tail_14_0028 tail_15_0028)

private def state0028_0000 : PriceSearch.SearchPosition := ⟨7,10,[(2,1,2)],[0,1,3,4,5,6,7],236716032⟩

private theorem verified0028_0000 : state0028_0000.Tested ledger0028 ranks0028 :=
  by decide +kernel

private def state0028_0001 : PriceSearch.SearchPosition := ledger0028.rootPosition

private def saved0028_0001 : PriceSearch.Saved ledger0028 ranks0028 :=
  PriceSearch.Saved.insert state0028_0000 verified0028_0000 (
    PriceSearch.Saved.empty ledger0028 ranks0028)

private theorem verified0028_0001 : state0028_0001.Tested ledger0028 ranks0028 :=
  saved0028_0001.completes state0028_0001 (by decide +kernel)

theorem covered0028 : ledger0028.Certificate :=
  ledger0028.certificate_search ranks0028 checkedHeader0028 verified0028_0001

end Levine.BookPair.Verified.Endpoints
