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

private theorem ordered_0_0134 : ledger0134.sortedSlot ranks0134 0=true :=
  by kernel_check_true

private theorem ordered_1_0134 : ledger0134.sortedSlot ranks0134 1=true :=
  by kernel_check_true

private theorem ordered_2_0134 : ledger0134.sortedSlot ranks0134 2=true :=
  by kernel_check_true

private theorem ordered_3_0134 : ledger0134.sortedSlot ranks0134 3=true :=
  by kernel_check_true

private theorem ordered_4_0134 : ledger0134.sortedSlot ranks0134 4=true :=
  by kernel_check_true

private theorem ordered_5_0134 : ledger0134.sortedSlot ranks0134 5=true :=
  by kernel_check_true

private theorem ordered_6_0134 : ledger0134.sortedSlot ranks0134 6=true :=
  by kernel_check_true

private theorem ordered_7_0134 : ledger0134.sortedSlot ranks0134 7=true :=
  by kernel_check_true

private theorem names_0_0134 : ledger0134.coveredSlot ranks0134 0=true :=
  by kernel_check_true

private theorem names_1_0134 : ledger0134.coveredSlot ranks0134 1=true :=
  by kernel_check_true

private theorem names_2_0134 : ledger0134.coveredSlot ranks0134 2=true :=
  by kernel_check_true

private theorem names_3_0134 : ledger0134.coveredSlot ranks0134 3=true :=
  by kernel_check_true

private theorem names_4_0134 : ledger0134.coveredSlot ranks0134 4=true :=
  by kernel_check_true

private theorem names_5_0134 : ledger0134.coveredSlot ranks0134 5=true :=
  by kernel_check_true

private theorem names_6_0134 : ledger0134.coveredSlot ranks0134 6=true :=
  by kernel_check_true

private theorem names_7_0134 : ledger0134.coveredSlot ranks0134 7=true :=
  by kernel_check_true

private theorem checkedSlots0134 : ledger0134.slotChecks ranks0134=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0134.sortedSlot ranks0134 u && ledger0134.coveredSlot ranks0134 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0134,names_0_0134⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0134,names_1_0134⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0134,names_2_0134⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0134,names_3_0134⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0134,names_4_0134⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0134,names_5_0134⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0134,names_6_0134⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0134,names_7_0134⟩)

private theorem pair0_1_0134 : ledger0134.rawTestPair ranks0134 0 1=true :=
  by kernel_check_true

private theorem pair0_2_0134 : ledger0134.rawTestPair ranks0134 0 2=true :=
  by kernel_check_true

private theorem pair0_3_0134 : ledger0134.rawTestPair ranks0134 0 3=true :=
  by kernel_check_true

private theorem pair0_4_0134 : ledger0134.rawTestPair ranks0134 0 4=true :=
  by kernel_check_true

private theorem pair0_5_0134 : ledger0134.rawTestPair ranks0134 0 5=true :=
  by kernel_check_true

private theorem pair0_6_0134 : ledger0134.rawTestPair ranks0134 0 6=true :=
  by kernel_check_true

private theorem pair0_7_0134 : ledger0134.rawTestPair ranks0134 0 7=true :=
  by kernel_check_true

private theorem pairs0_0134 : (List.finRange 8).all (ledger0134.rawTestPair ranks0134 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0134.rawTestPair ranks0134 0)
    (by decide +kernel) pair0_1_0134 pair0_2_0134 pair0_3_0134 pair0_4_0134 pair0_5_0134 pair0_6_0134 pair0_7_0134

private theorem pairs1_0134 : (List.finRange 8).all (ledger0134.rawTestPair ranks0134 1)=true :=
  by kernel_check_true

private theorem pairs2_0134 : (List.finRange 8).all (ledger0134.rawTestPair ranks0134 2)=true :=
  by kernel_check_true

private theorem pairs3_0134 : (List.finRange 8).all (ledger0134.rawTestPair ranks0134 3)=true :=
  by kernel_check_true

private theorem pairs4_0134 : (List.finRange 8).all (ledger0134.rawTestPair ranks0134 4)=true :=
  by kernel_check_true

private theorem pairs5_0134 : (List.finRange 8).all (ledger0134.rawTestPair ranks0134 5)=true :=
  by kernel_check_true

private theorem pairs6_0134 : (List.finRange 8).all (ledger0134.rawTestPair ranks0134 6)=true :=
  by kernel_check_true

private theorem pairs7_0134 : (List.finRange 8).all (ledger0134.rawTestPair ranks0134 7)=true :=
  by kernel_check_true

private theorem tail_0_0134 : ledger0134.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0134 : ledger0134.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0134 : ledger0134.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0134 : ledger0134.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0134 : ledger0134.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0134 : ledger0134.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0134 : ledger0134.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0134 : ledger0134.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0134 : ledger0134.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0134 : ledger0134.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0134 : ledger0134.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0134 : ledger0134.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0134 : ledger0134.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0134 : ledger0134.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0134 : ledger0134.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0134 : ledger0134.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0134 : ledger0134.searchHeader ranks0134=true :=
  ledger0134.header_of_parts ranks0134 checkedSlots0134
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0134.rawTestPair ranks0134 u)) pairs0_0134 pairs1_0134 pairs2_0134 pairs3_0134 pairs4_0134 pairs5_0134 pairs6_0134 pairs7_0134)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0134.tailWindow) tail_0_0134 tail_1_0134 tail_2_0134 tail_3_0134 tail_4_0134 tail_5_0134 tail_6_0134 tail_7_0134 tail_8_0134 tail_9_0134 tail_10_0134 tail_11_0134 tail_12_0134 tail_13_0134 tail_14_0134 tail_15_0134)

theorem covered0134 : ledger0134.Certificate :=
  ledger0134.certificate_search ranks0134 checkedHeader0134 (by decide +kernel)

end Levine.BookPair.Verified.Endpoints
