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

private theorem ordered_0_0044 : ledger0044.sortedSlot ranks0044 0=true :=
  by kernel_check_true

private theorem ordered_1_0044 : ledger0044.sortedSlot ranks0044 1=true :=
  by kernel_check_true

private theorem ordered_2_0044 : ledger0044.sortedSlot ranks0044 2=true :=
  by kernel_check_true

private theorem ordered_3_0044 : ledger0044.sortedSlot ranks0044 3=true :=
  by kernel_check_true

private theorem ordered_4_0044 : ledger0044.sortedSlot ranks0044 4=true :=
  by kernel_check_true

private theorem ordered_5_0044 : ledger0044.sortedSlot ranks0044 5=true :=
  by kernel_check_true

private theorem ordered_6_0044 : ledger0044.sortedSlot ranks0044 6=true :=
  by kernel_check_true

private theorem ordered_7_0044 : ledger0044.sortedSlot ranks0044 7=true :=
  by kernel_check_true

private theorem names_0_0044 : ledger0044.coveredSlot ranks0044 0=true :=
  by kernel_check_true

private theorem names_1_0044 : ledger0044.coveredSlot ranks0044 1=true :=
  by kernel_check_true

private theorem names_2_0044 : ledger0044.coveredSlot ranks0044 2=true :=
  by kernel_check_true

private theorem names_3_0044 : ledger0044.coveredSlot ranks0044 3=true :=
  by kernel_check_true

private theorem names_4_0044 : ledger0044.coveredSlot ranks0044 4=true :=
  by kernel_check_true

private theorem names_5_0044 : ledger0044.coveredSlot ranks0044 5=true :=
  by kernel_check_true

private theorem names_6_0044 : ledger0044.coveredSlot ranks0044 6=true :=
  by kernel_check_true

private theorem names_7_0044 : ledger0044.coveredSlot ranks0044 7=true :=
  by kernel_check_true

private theorem checkedSlots0044 : ledger0044.slotChecks ranks0044=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0044.sortedSlot ranks0044 u && ledger0044.coveredSlot ranks0044 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0044,names_0_0044⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0044,names_1_0044⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0044,names_2_0044⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0044,names_3_0044⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0044,names_4_0044⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0044,names_5_0044⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0044,names_6_0044⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0044,names_7_0044⟩)

private theorem pair0_2_0044 : ledger0044.rawTestPair ranks0044 0 2=true :=
  by kernel_check_true

private theorem pair0_3_0044 : ledger0044.rawTestPair ranks0044 0 3=true :=
  by kernel_check_true

private theorem pair0_4_0044 : ledger0044.rawTestPair ranks0044 0 4=true :=
  by kernel_check_true

private theorem pair0_5_0044 : ledger0044.rawTestPair ranks0044 0 5=true :=
  by kernel_check_true

private theorem pair0_6_0044 : ledger0044.rawTestPair ranks0044 0 6=true :=
  by kernel_check_true

private theorem pair0_7_0044 : ledger0044.rawTestPair ranks0044 0 7=true :=
  by kernel_check_true

private theorem pairs0_0044 : (List.finRange 8).all (ledger0044.rawTestPair ranks0044 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0044.rawTestPair ranks0044 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0044 pair0_3_0044 pair0_4_0044 pair0_5_0044 pair0_6_0044 pair0_7_0044

private theorem pairs1_0044 : (List.finRange 8).all (ledger0044.rawTestPair ranks0044 1)=true :=
  by kernel_check_true

private theorem pairs2_0044 : (List.finRange 8).all (ledger0044.rawTestPair ranks0044 2)=true :=
  by kernel_check_true

private theorem pairs3_0044 : (List.finRange 8).all (ledger0044.rawTestPair ranks0044 3)=true :=
  by kernel_check_true

private theorem pairs4_0044 : (List.finRange 8).all (ledger0044.rawTestPair ranks0044 4)=true :=
  by kernel_check_true

private theorem pairs5_0044 : (List.finRange 8).all (ledger0044.rawTestPair ranks0044 5)=true :=
  by kernel_check_true

private theorem pairs6_0044 : (List.finRange 8).all (ledger0044.rawTestPair ranks0044 6)=true :=
  by kernel_check_true

private theorem pairs7_0044 : (List.finRange 8).all (ledger0044.rawTestPair ranks0044 7)=true :=
  by kernel_check_true

private theorem tail_0_0044 : ledger0044.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0044 : ledger0044.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0044 : ledger0044.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0044 : ledger0044.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0044 : ledger0044.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0044 : ledger0044.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0044 : ledger0044.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0044 : ledger0044.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0044 : ledger0044.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0044 : ledger0044.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0044 : ledger0044.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0044 : ledger0044.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0044 : ledger0044.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0044 : ledger0044.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0044 : ledger0044.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0044 : ledger0044.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0044 : ledger0044.searchHeader ranks0044=true :=
  ledger0044.header_of_parts ranks0044 checkedSlots0044
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0044.rawTestPair ranks0044 u)) pairs0_0044 pairs1_0044 pairs2_0044 pairs3_0044 pairs4_0044 pairs5_0044 pairs6_0044 pairs7_0044)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0044.tailWindow) tail_0_0044 tail_1_0044 tail_2_0044 tail_3_0044 tail_4_0044 tail_5_0044 tail_6_0044 tail_7_0044 tail_8_0044 tail_9_0044 tail_10_0044 tail_11_0044 tail_12_0044 tail_13_0044 tail_14_0044 tail_15_0044)

private def state0044_0000 : PriceSearch.SearchPosition := ledger0044.rootPosition

private theorem verified0044_0000 : state0044_0000.Tested ledger0044 ranks0044 :=
  by decide +kernel

theorem covered0044 : ledger0044.Certificate :=
  ledger0044.certificate_search ranks0044 checkedHeader0044 verified0044_0000

end Levine.BookPair.Verified.Endpoints
