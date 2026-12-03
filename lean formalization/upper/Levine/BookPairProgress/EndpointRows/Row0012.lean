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

private theorem ordered_0_0012 : ledger0012.sortedSlot ranks0012 0=true :=
  by kernel_check_true

private theorem ordered_1_0012 : ledger0012.sortedSlot ranks0012 1=true :=
  by kernel_check_true

private theorem ordered_2_0012 : ledger0012.sortedSlot ranks0012 2=true :=
  by kernel_check_true

private theorem ordered_3_0012 : ledger0012.sortedSlot ranks0012 3=true :=
  by kernel_check_true

private theorem ordered_4_0012 : ledger0012.sortedSlot ranks0012 4=true :=
  by kernel_check_true

private theorem ordered_5_0012 : ledger0012.sortedSlot ranks0012 5=true :=
  by kernel_check_true

private theorem ordered_6_0012 : ledger0012.sortedSlot ranks0012 6=true :=
  by kernel_check_true

private theorem ordered_7_0012 : ledger0012.sortedSlot ranks0012 7=true :=
  by kernel_check_true

private theorem names_0_0012 : ledger0012.coveredSlot ranks0012 0=true :=
  by kernel_check_true

private theorem names_1_0012 : ledger0012.coveredSlot ranks0012 1=true :=
  by kernel_check_true

private theorem names_2_0012 : ledger0012.coveredSlot ranks0012 2=true :=
  by kernel_check_true

private theorem names_3_0012 : ledger0012.coveredSlot ranks0012 3=true :=
  by kernel_check_true

private theorem names_4_0012 : ledger0012.coveredSlot ranks0012 4=true :=
  by kernel_check_true

private theorem names_5_0012 : ledger0012.coveredSlot ranks0012 5=true :=
  by kernel_check_true

private theorem names_6_0012 : ledger0012.coveredSlot ranks0012 6=true :=
  by kernel_check_true

private theorem names_7_0012 : ledger0012.coveredSlot ranks0012 7=true :=
  by kernel_check_true

private theorem checkedSlots0012 : ledger0012.slotChecks ranks0012=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0012.sortedSlot ranks0012 u && ledger0012.coveredSlot ranks0012 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0012,names_0_0012⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0012,names_1_0012⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0012,names_2_0012⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0012,names_3_0012⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0012,names_4_0012⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0012,names_5_0012⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0012,names_6_0012⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0012,names_7_0012⟩)

private theorem pairs0_0012 : (List.finRange 8).all (ledger0012.rawTestPair ranks0012 0)=true :=
  by kernel_check_true

private theorem pairs1_0012 : (List.finRange 8).all (ledger0012.rawTestPair ranks0012 1)=true :=
  by kernel_check_true

private theorem pair2_6_0012 : ledger0012.rawTestPair ranks0012 2 6=true :=
  by kernel_check_true

private theorem pairs2_0012 : (List.finRange 8).all (ledger0012.rawTestPair ranks0012 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0012.rawTestPair ranks0012 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_6_0012 (by decide +kernel)

private theorem pairs3_0012 : (List.finRange 8).all (ledger0012.rawTestPair ranks0012 3)=true :=
  by kernel_check_true

private theorem pairs4_0012 : (List.finRange 8).all (ledger0012.rawTestPair ranks0012 4)=true :=
  by kernel_check_true

private theorem pairs5_0012 : (List.finRange 8).all (ledger0012.rawTestPair ranks0012 5)=true :=
  by kernel_check_true

private theorem pairs6_0012 : (List.finRange 8).all (ledger0012.rawTestPair ranks0012 6)=true :=
  by kernel_check_true

private theorem pairs7_0012 : (List.finRange 8).all (ledger0012.rawTestPair ranks0012 7)=true :=
  by kernel_check_true

private theorem tail_0_0012 : ledger0012.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0012 : ledger0012.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0012 : ledger0012.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0012 : ledger0012.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0012 : ledger0012.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0012 : ledger0012.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0012 : ledger0012.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0012 : ledger0012.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0012 : ledger0012.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0012 : ledger0012.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0012 : ledger0012.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0012 : ledger0012.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0012 : ledger0012.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0012 : ledger0012.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0012 : ledger0012.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0012 : ledger0012.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0012 : ledger0012.searchHeader ranks0012=true :=
  ledger0012.header_of_parts ranks0012 checkedSlots0012
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0012.rawTestPair ranks0012 u)) pairs0_0012 pairs1_0012 pairs2_0012 pairs3_0012 pairs4_0012 pairs5_0012 pairs6_0012 pairs7_0012)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0012.tailWindow) tail_0_0012 tail_1_0012 tail_2_0012 tail_3_0012 tail_4_0012 tail_5_0012 tail_6_0012 tail_7_0012 tail_8_0012 tail_9_0012 tail_10_0012 tail_11_0012 tail_12_0012 tail_13_0012 tail_14_0012 tail_15_0012)

private def state0012_0000 : PriceSearch.SearchPosition := ledger0012.rootPosition

private theorem verified0012_0000 : state0012_0000.Tested ledger0012 ranks0012 :=
  by decide +kernel

theorem covered0012 : ledger0012.Certificate :=
  ledger0012.certificate_search ranks0012 checkedHeader0012 verified0012_0000

end Levine.BookPair.Verified.Endpoints
