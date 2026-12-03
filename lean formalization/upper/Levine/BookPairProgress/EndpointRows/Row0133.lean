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

private theorem ordered_0_0133 : ledger0133.sortedSlot ranks0133 0=true :=
  by kernel_check_true

private theorem ordered_1_0133 : ledger0133.sortedSlot ranks0133 1=true :=
  by kernel_check_true

private theorem ordered_2_0133 : ledger0133.sortedSlot ranks0133 2=true :=
  by kernel_check_true

private theorem ordered_3_0133 : ledger0133.sortedSlot ranks0133 3=true :=
  by kernel_check_true

private theorem ordered_4_0133 : ledger0133.sortedSlot ranks0133 4=true :=
  by kernel_check_true

private theorem ordered_5_0133 : ledger0133.sortedSlot ranks0133 5=true :=
  by kernel_check_true

private theorem ordered_6_0133 : ledger0133.sortedSlot ranks0133 6=true :=
  by kernel_check_true

private theorem ordered_7_0133 : ledger0133.sortedSlot ranks0133 7=true :=
  by kernel_check_true

private theorem names_0_0133 : ledger0133.coveredSlot ranks0133 0=true :=
  by kernel_check_true

private theorem names_1_0133 : ledger0133.coveredSlot ranks0133 1=true :=
  by kernel_check_true

private theorem names_2_0133 : ledger0133.coveredSlot ranks0133 2=true :=
  by kernel_check_true

private theorem names_3_0133 : ledger0133.coveredSlot ranks0133 3=true :=
  by kernel_check_true

private theorem names_4_0133 : ledger0133.coveredSlot ranks0133 4=true :=
  by kernel_check_true

private theorem names_5_0133 : ledger0133.coveredSlot ranks0133 5=true :=
  by kernel_check_true

private theorem names_6_0133 : ledger0133.coveredSlot ranks0133 6=true :=
  by kernel_check_true

private theorem names_7_0133 : ledger0133.coveredSlot ranks0133 7=true :=
  by kernel_check_true

private theorem checkedSlots0133 : ledger0133.slotChecks ranks0133=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0133.sortedSlot ranks0133 u && ledger0133.coveredSlot ranks0133 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0133,names_0_0133⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0133,names_1_0133⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0133,names_2_0133⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0133,names_3_0133⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0133,names_4_0133⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0133,names_5_0133⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0133,names_6_0133⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0133,names_7_0133⟩)

private theorem pair0_2_0133 : ledger0133.rawTestPair ranks0133 0 2=true :=
  by kernel_check_true

private theorem pair0_3_0133 : ledger0133.rawTestPair ranks0133 0 3=true :=
  by kernel_check_true

private theorem pair0_4_0133 : ledger0133.rawTestPair ranks0133 0 4=true :=
  by kernel_check_true

private theorem pair0_5_0133 : ledger0133.rawTestPair ranks0133 0 5=true :=
  by kernel_check_true

private theorem pair0_6_0133 : ledger0133.rawTestPair ranks0133 0 6=true :=
  by kernel_check_true

private theorem pair0_7_0133 : ledger0133.rawTestPair ranks0133 0 7=true :=
  by kernel_check_true

private theorem pairs0_0133 : (List.finRange 8).all (ledger0133.rawTestPair ranks0133 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0133.rawTestPair ranks0133 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0133 pair0_3_0133 pair0_4_0133 pair0_5_0133 pair0_6_0133 pair0_7_0133

private theorem pairs1_0133 : (List.finRange 8).all (ledger0133.rawTestPair ranks0133 1)=true :=
  by kernel_check_true

private theorem pairs2_0133 : (List.finRange 8).all (ledger0133.rawTestPair ranks0133 2)=true :=
  by kernel_check_true

private theorem pairs3_0133 : (List.finRange 8).all (ledger0133.rawTestPair ranks0133 3)=true :=
  by kernel_check_true

private theorem pairs4_0133 : (List.finRange 8).all (ledger0133.rawTestPair ranks0133 4)=true :=
  by kernel_check_true

private theorem pairs5_0133 : (List.finRange 8).all (ledger0133.rawTestPair ranks0133 5)=true :=
  by kernel_check_true

private theorem pairs6_0133 : (List.finRange 8).all (ledger0133.rawTestPair ranks0133 6)=true :=
  by kernel_check_true

private theorem pairs7_0133 : (List.finRange 8).all (ledger0133.rawTestPair ranks0133 7)=true :=
  by kernel_check_true

private theorem tail_0_0133 : ledger0133.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0133 : ledger0133.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0133 : ledger0133.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0133 : ledger0133.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0133 : ledger0133.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0133 : ledger0133.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0133 : ledger0133.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0133 : ledger0133.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0133 : ledger0133.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0133 : ledger0133.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0133 : ledger0133.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0133 : ledger0133.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0133 : ledger0133.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0133 : ledger0133.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0133 : ledger0133.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0133 : ledger0133.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0133 : ledger0133.searchHeader ranks0133=true :=
  ledger0133.header_of_parts ranks0133 checkedSlots0133
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0133.rawTestPair ranks0133 u)) pairs0_0133 pairs1_0133 pairs2_0133 pairs3_0133 pairs4_0133 pairs5_0133 pairs6_0133 pairs7_0133)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0133.tailWindow) tail_0_0133 tail_1_0133 tail_2_0133 tail_3_0133 tail_4_0133 tail_5_0133 tail_6_0133 tail_7_0133 tail_8_0133 tail_9_0133 tail_10_0133 tail_11_0133 tail_12_0133 tail_13_0133 tail_14_0133 tail_15_0133)

theorem covered0133 : ledger0133.Certificate :=
  ledger0133.certificate_search ranks0133 checkedHeader0133 (by decide +kernel)

end Levine.BookPair.Verified.Endpoints
