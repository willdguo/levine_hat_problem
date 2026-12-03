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

end Levine.BookPair.Verified.Endpoints
