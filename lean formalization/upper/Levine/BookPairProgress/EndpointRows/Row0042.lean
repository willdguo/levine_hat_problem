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

private theorem ordered_0_0042 : ledger0042.sortedSlot ranks0042 0=true :=
  by kernel_check_true

private theorem ordered_1_0042 : ledger0042.sortedSlot ranks0042 1=true :=
  by kernel_check_true

private theorem ordered_2_0042 : ledger0042.sortedSlot ranks0042 2=true :=
  by kernel_check_true

private theorem ordered_3_0042 : ledger0042.sortedSlot ranks0042 3=true :=
  by kernel_check_true

private theorem ordered_4_0042 : ledger0042.sortedSlot ranks0042 4=true :=
  by kernel_check_true

private theorem ordered_5_0042 : ledger0042.sortedSlot ranks0042 5=true :=
  by kernel_check_true

private theorem ordered_6_0042 : ledger0042.sortedSlot ranks0042 6=true :=
  by kernel_check_true

private theorem ordered_7_0042 : ledger0042.sortedSlot ranks0042 7=true :=
  by kernel_check_true

private theorem names_0_0042 : ledger0042.coveredSlot ranks0042 0=true :=
  by kernel_check_true

private theorem names_1_0042 : ledger0042.coveredSlot ranks0042 1=true :=
  by kernel_check_true

private theorem names_2_0042 : ledger0042.coveredSlot ranks0042 2=true :=
  by kernel_check_true

private theorem names_3_0042 : ledger0042.coveredSlot ranks0042 3=true :=
  by kernel_check_true

private theorem names_4_0042 : ledger0042.coveredSlot ranks0042 4=true :=
  by kernel_check_true

private theorem names_5_0042 : ledger0042.coveredSlot ranks0042 5=true :=
  by kernel_check_true

private theorem names_6_0042 : ledger0042.coveredSlot ranks0042 6=true :=
  by kernel_check_true

private theorem names_7_0042 : ledger0042.coveredSlot ranks0042 7=true :=
  by kernel_check_true

private theorem checkedSlots0042 : ledger0042.slotChecks ranks0042=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0042.sortedSlot ranks0042 u && ledger0042.coveredSlot ranks0042 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0042,names_0_0042⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0042,names_1_0042⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0042,names_2_0042⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0042,names_3_0042⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0042,names_4_0042⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0042,names_5_0042⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0042,names_6_0042⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0042,names_7_0042⟩)

private theorem pair0_1_0042 : ledger0042.rawTestPair ranks0042 0 1=true :=
  by kernel_check_true

private theorem pair0_2_0042 : ledger0042.rawTestPair ranks0042 0 2=true :=
  by kernel_check_true

private theorem pair0_3_0042 : ledger0042.rawTestPair ranks0042 0 3=true :=
  by kernel_check_true

private theorem pair0_4_0042 : ledger0042.rawTestPair ranks0042 0 4=true :=
  by kernel_check_true

private theorem pair0_5_0042 : ledger0042.rawTestPair ranks0042 0 5=true :=
  by kernel_check_true

private theorem pair0_6_0042 : ledger0042.rawTestPair ranks0042 0 6=true :=
  by kernel_check_true

private theorem pair0_7_0042 : ledger0042.rawTestPair ranks0042 0 7=true :=
  by kernel_check_true

private theorem pairs0_0042 : (List.finRange 8).all (ledger0042.rawTestPair ranks0042 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0042.rawTestPair ranks0042 0)
    (by decide +kernel) pair0_1_0042 pair0_2_0042 pair0_3_0042 pair0_4_0042 pair0_5_0042 pair0_6_0042 pair0_7_0042

private theorem pairs1_0042 : (List.finRange 8).all (ledger0042.rawTestPair ranks0042 1)=true :=
  by kernel_check_true

private theorem pairs2_0042 : (List.finRange 8).all (ledger0042.rawTestPair ranks0042 2)=true :=
  by kernel_check_true

private theorem pairs3_0042 : (List.finRange 8).all (ledger0042.rawTestPair ranks0042 3)=true :=
  by kernel_check_true

private theorem pairs4_0042 : (List.finRange 8).all (ledger0042.rawTestPair ranks0042 4)=true :=
  by kernel_check_true

private theorem pairs5_0042 : (List.finRange 8).all (ledger0042.rawTestPair ranks0042 5)=true :=
  by kernel_check_true

private theorem pairs6_0042 : (List.finRange 8).all (ledger0042.rawTestPair ranks0042 6)=true :=
  by kernel_check_true

private theorem pairs7_0042 : (List.finRange 8).all (ledger0042.rawTestPair ranks0042 7)=true :=
  by kernel_check_true

private theorem tail_0_0042 : ledger0042.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0042 : ledger0042.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0042 : ledger0042.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0042 : ledger0042.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0042 : ledger0042.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0042 : ledger0042.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0042 : ledger0042.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0042 : ledger0042.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0042 : ledger0042.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0042 : ledger0042.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0042 : ledger0042.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0042 : ledger0042.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0042 : ledger0042.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0042 : ledger0042.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0042 : ledger0042.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0042 : ledger0042.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0042 : ledger0042.searchHeader ranks0042=true :=
  ledger0042.header_of_parts ranks0042 checkedSlots0042
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0042.rawTestPair ranks0042 u)) pairs0_0042 pairs1_0042 pairs2_0042 pairs3_0042 pairs4_0042 pairs5_0042 pairs6_0042 pairs7_0042)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0042.tailWindow) tail_0_0042 tail_1_0042 tail_2_0042 tail_3_0042 tail_4_0042 tail_5_0042 tail_6_0042 tail_7_0042 tail_8_0042 tail_9_0042 tail_10_0042 tail_11_0042 tail_12_0042 tail_13_0042 tail_14_0042 tail_15_0042)

private def state0042_0000 : PriceSearch.SearchPosition := ledger0042.rootPosition

private theorem verified0042_0000 : state0042_0000.Tested ledger0042 ranks0042 :=
  by decide +kernel

theorem covered0042 : ledger0042.Certificate :=
  ledger0042.certificate_search ranks0042 checkedHeader0042 verified0042_0000

end Levine.BookPair.Verified.Endpoints
