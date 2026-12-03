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

private theorem ordered_0_0040 : ledger0040.sortedSlot ranks0040 0=true :=
  by kernel_check_true

private theorem ordered_1_0040 : ledger0040.sortedSlot ranks0040 1=true :=
  by kernel_check_true

private theorem ordered_2_0040 : ledger0040.sortedSlot ranks0040 2=true :=
  by kernel_check_true

private theorem ordered_3_0040 : ledger0040.sortedSlot ranks0040 3=true :=
  by kernel_check_true

private theorem ordered_4_0040 : ledger0040.sortedSlot ranks0040 4=true :=
  by kernel_check_true

private theorem ordered_5_0040 : ledger0040.sortedSlot ranks0040 5=true :=
  by kernel_check_true

private theorem ordered_6_0040 : ledger0040.sortedSlot ranks0040 6=true :=
  by kernel_check_true

private theorem ordered_7_0040 : ledger0040.sortedSlot ranks0040 7=true :=
  by kernel_check_true

private theorem names_0_0040 : ledger0040.coveredSlot ranks0040 0=true :=
  by kernel_check_true

private theorem names_1_0040 : ledger0040.coveredSlot ranks0040 1=true :=
  by kernel_check_true

private theorem names_2_0040 : ledger0040.coveredSlot ranks0040 2=true :=
  by kernel_check_true

private theorem names_3_0040 : ledger0040.coveredSlot ranks0040 3=true :=
  by kernel_check_true

private theorem names_4_0040 : ledger0040.coveredSlot ranks0040 4=true :=
  by kernel_check_true

private theorem names_5_0040 : ledger0040.coveredSlot ranks0040 5=true :=
  by kernel_check_true

private theorem names_6_0040 : ledger0040.coveredSlot ranks0040 6=true :=
  by kernel_check_true

private theorem names_7_0040 : ledger0040.coveredSlot ranks0040 7=true :=
  by kernel_check_true

private theorem checkedSlots0040 : ledger0040.slotChecks ranks0040=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0040.sortedSlot ranks0040 u && ledger0040.coveredSlot ranks0040 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0040,names_0_0040⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0040,names_1_0040⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0040,names_2_0040⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0040,names_3_0040⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0040,names_4_0040⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0040,names_5_0040⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0040,names_6_0040⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0040,names_7_0040⟩)

private theorem pair0_1_0040 : ledger0040.rawTestPair ranks0040 0 1=true :=
  by kernel_check_true

private theorem pair0_2_0040 : ledger0040.rawTestPair ranks0040 0 2=true :=
  by kernel_check_true

private theorem pair0_3_0040 : ledger0040.rawTestPair ranks0040 0 3=true :=
  by kernel_check_true

private theorem pair0_4_0040 : ledger0040.rawTestPair ranks0040 0 4=true :=
  by kernel_check_true

private theorem pair0_5_0040 : ledger0040.rawTestPair ranks0040 0 5=true :=
  by kernel_check_true

private theorem pair0_6_0040 : ledger0040.rawTestPair ranks0040 0 6=true :=
  by kernel_check_true

private theorem pair0_7_0040 : ledger0040.rawTestPair ranks0040 0 7=true :=
  by kernel_check_true

private theorem pairs0_0040 : (List.finRange 8).all (ledger0040.rawTestPair ranks0040 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0040.rawTestPair ranks0040 0)
    (by decide +kernel) pair0_1_0040 pair0_2_0040 pair0_3_0040 pair0_4_0040 pair0_5_0040 pair0_6_0040 pair0_7_0040

private theorem pairs1_0040 : (List.finRange 8).all (ledger0040.rawTestPair ranks0040 1)=true :=
  by kernel_check_true

private theorem pairs2_0040 : (List.finRange 8).all (ledger0040.rawTestPair ranks0040 2)=true :=
  by kernel_check_true

private theorem pairs3_0040 : (List.finRange 8).all (ledger0040.rawTestPair ranks0040 3)=true :=
  by kernel_check_true

private theorem pairs4_0040 : (List.finRange 8).all (ledger0040.rawTestPair ranks0040 4)=true :=
  by kernel_check_true

private theorem pairs5_0040 : (List.finRange 8).all (ledger0040.rawTestPair ranks0040 5)=true :=
  by kernel_check_true

private theorem pairs6_0040 : (List.finRange 8).all (ledger0040.rawTestPair ranks0040 6)=true :=
  by kernel_check_true

private theorem pairs7_0040 : (List.finRange 8).all (ledger0040.rawTestPair ranks0040 7)=true :=
  by kernel_check_true

private theorem tail_0_0040 : ledger0040.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0040 : ledger0040.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0040 : ledger0040.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0040 : ledger0040.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0040 : ledger0040.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0040 : ledger0040.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0040 : ledger0040.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0040 : ledger0040.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0040 : ledger0040.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0040 : ledger0040.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0040 : ledger0040.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0040 : ledger0040.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0040 : ledger0040.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0040 : ledger0040.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0040 : ledger0040.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0040 : ledger0040.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0040 : ledger0040.searchHeader ranks0040=true :=
  ledger0040.header_of_parts ranks0040 checkedSlots0040
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0040.rawTestPair ranks0040 u)) pairs0_0040 pairs1_0040 pairs2_0040 pairs3_0040 pairs4_0040 pairs5_0040 pairs6_0040 pairs7_0040)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0040.tailWindow) tail_0_0040 tail_1_0040 tail_2_0040 tail_3_0040 tail_4_0040 tail_5_0040 tail_6_0040 tail_7_0040 tail_8_0040 tail_9_0040 tail_10_0040 tail_11_0040 tail_12_0040 tail_13_0040 tail_14_0040 tail_15_0040)

private def state0040_0000 : PriceSearch.SearchPosition := ledger0040.rootPosition

private theorem verified0040_0000 : state0040_0000.Tested ledger0040 ranks0040 :=
  by decide +kernel

theorem covered0040 : ledger0040.Certificate :=
  ledger0040.certificate_search ranks0040 checkedHeader0040 verified0040_0000

end Levine.BookPair.Verified.Endpoints
