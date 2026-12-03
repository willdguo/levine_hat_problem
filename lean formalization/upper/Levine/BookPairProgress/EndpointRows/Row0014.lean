import Levine.BookPairPriceData.Part000
import Levine.BookPairPriceData.Part006
import Levine.BookPairPriceData.Part009
import Levine.BookPairPriceRankData.Part000
import Levine.BookPairPriceRankData.Part006
import Levine.BookPairPriceRankData.Part009
import Levine.BookPairPriceSlotChecks
import Levine.Quotient.CensusBoolean


namespace Levine.BookPair.Verified.Endpoints
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0014 : ledger0014.sortedSlot ranks0014 0=true :=
  by kernel_check_true

private theorem ordered_1_0014 : ledger0014.sortedSlot ranks0014 1=true :=
  by kernel_check_true

private theorem ordered_2_0014 : ledger0014.sortedSlot ranks0014 2=true :=
  by kernel_check_true

private theorem ordered_3_0014 : ledger0014.sortedSlot ranks0014 3=true :=
  by kernel_check_true

private theorem ordered_4_0014 : ledger0014.sortedSlot ranks0014 4=true :=
  by kernel_check_true

private theorem ordered_5_0014 : ledger0014.sortedSlot ranks0014 5=true :=
  by kernel_check_true

private theorem ordered_6_0014 : ledger0014.sortedSlot ranks0014 6=true :=
  by kernel_check_true

private theorem ordered_7_0014 : ledger0014.sortedSlot ranks0014 7=true :=
  by kernel_check_true

private theorem names_0_0014 : ledger0014.coveredSlot ranks0014 0=true :=
  by kernel_check_true

private theorem names_1_0014 : ledger0014.coveredSlot ranks0014 1=true :=
  by kernel_check_true

private theorem names_2_0014 : ledger0014.coveredSlot ranks0014 2=true :=
  by kernel_check_true

private theorem names_3_0014 : ledger0014.coveredSlot ranks0014 3=true :=
  by kernel_check_true

private theorem names_4_0014 : ledger0014.coveredSlot ranks0014 4=true :=
  by kernel_check_true

private theorem names_5_0014 : ledger0014.coveredSlot ranks0014 5=true :=
  by kernel_check_true

private theorem names_6_0014 : ledger0014.coveredSlot ranks0014 6=true :=
  by kernel_check_true

private theorem names_7_0014 : ledger0014.coveredSlot ranks0014 7=true :=
  by kernel_check_true

private theorem checkedSlots0014 : ledger0014.slotChecks ranks0014=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0014.sortedSlot ranks0014 u && ledger0014.coveredSlot ranks0014 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0014,names_0_0014⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0014,names_1_0014⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0014,names_2_0014⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0014,names_3_0014⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0014,names_4_0014⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0014,names_5_0014⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0014,names_6_0014⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0014,names_7_0014⟩)

private theorem pair0_2_0014 : ledger0014.rawTestPair ranks0014 0 2=true :=
  by kernel_check_true

private theorem pairs0_0014 : (List.finRange 8).all (ledger0014.rawTestPair ranks0014 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0014.rawTestPair ranks0014 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0014 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0014 : (List.finRange 8).all (ledger0014.rawTestPair ranks0014 1)=true :=
  by kernel_check_true

private theorem pairs2_0014 : (List.finRange 8).all (ledger0014.rawTestPair ranks0014 2)=true :=
  by kernel_check_true

private theorem pairs3_0014 : (List.finRange 8).all (ledger0014.rawTestPair ranks0014 3)=true :=
  by kernel_check_true

private theorem pairs4_0014 : (List.finRange 8).all (ledger0014.rawTestPair ranks0014 4)=true :=
  by kernel_check_true

private theorem pairs5_0014 : (List.finRange 8).all (ledger0014.rawTestPair ranks0014 5)=true :=
  by kernel_check_true

private theorem pairs6_0014 : (List.finRange 8).all (ledger0014.rawTestPair ranks0014 6)=true :=
  by kernel_check_true

private theorem pairs7_0014 : (List.finRange 8).all (ledger0014.rawTestPair ranks0014 7)=true :=
  by kernel_check_true

private theorem tail_0_0014 : ledger0014.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0014 : ledger0014.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0014 : ledger0014.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0014 : ledger0014.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0014 : ledger0014.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0014 : ledger0014.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0014 : ledger0014.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0014 : ledger0014.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0014 : ledger0014.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0014 : ledger0014.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0014 : ledger0014.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0014 : ledger0014.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0014 : ledger0014.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0014 : ledger0014.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0014 : ledger0014.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0014 : ledger0014.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0014 : ledger0014.searchHeader ranks0014=true :=
  ledger0014.header_of_parts ranks0014 checkedSlots0014
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0014.rawTestPair ranks0014 u)) pairs0_0014 pairs1_0014 pairs2_0014 pairs3_0014 pairs4_0014 pairs5_0014 pairs6_0014 pairs7_0014)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0014.tailWindow) tail_0_0014 tail_1_0014 tail_2_0014 tail_3_0014 tail_4_0014 tail_5_0014 tail_6_0014 tail_7_0014 tail_8_0014 tail_9_0014 tail_10_0014 tail_11_0014 tail_12_0014 tail_13_0014 tail_14_0014 tail_15_0014)

private def state0014_0000 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,1)],[0,2,3,4,5,6,7],232783872⟩

private theorem verified0014_0000 : state0014_0000.Tested ledger0014 ranks0014 :=
  by decide +kernel

private def state0014_0001 : PriceSearch.SearchPosition := ledger0014.rootPosition

private def saved0014_0001 : PriceSearch.Saved ledger0014 ranks0014 :=
  PriceSearch.Saved.insert state0014_0000 verified0014_0000 (
    PriceSearch.Saved.empty ledger0014 ranks0014)

private theorem verified0014_0001 : state0014_0001.Tested ledger0014 ranks0014 :=
  saved0014_0001.completes state0014_0001 (by decide +kernel)

theorem covered0014 : ledger0014.Certificate :=
  ledger0014.certificate_search ranks0014 checkedHeader0014 verified0014_0001

end Levine.BookPair.Verified.Endpoints
