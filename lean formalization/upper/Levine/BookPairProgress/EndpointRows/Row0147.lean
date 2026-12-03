import Levine.BookPairPriceData.Part011
import Levine.BookPairPriceData.Part012
import Levine.BookPairPriceData.Part014
import Levine.BookPairPriceData.Part019
import Levine.BookPairPriceData.Part023
import Levine.BookPairPriceRankData.Part011
import Levine.BookPairPriceRankData.Part012
import Levine.BookPairPriceRankData.Part014
import Levine.BookPairPriceRankData.Part019
import Levine.BookPairPriceRankData.Part023
import Levine.BookPairPriceSlotChecks
import Levine.Quotient.CensusBoolean


namespace Levine.BookPair.Verified.Endpoints
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0147 : ledger0147.sortedSlot ranks0147 0=true :=
  by kernel_check_true

private theorem ordered_1_0147 : ledger0147.sortedSlot ranks0147 1=true :=
  by kernel_check_true

private theorem ordered_2_0147 : ledger0147.sortedSlot ranks0147 2=true :=
  by kernel_check_true

private theorem ordered_3_0147 : ledger0147.sortedSlot ranks0147 3=true :=
  by kernel_check_true

private theorem ordered_4_0147 : ledger0147.sortedSlot ranks0147 4=true :=
  by kernel_check_true

private theorem ordered_5_0147 : ledger0147.sortedSlot ranks0147 5=true :=
  by kernel_check_true

private theorem ordered_6_0147 : ledger0147.sortedSlot ranks0147 6=true :=
  by kernel_check_true

private theorem ordered_7_0147 : ledger0147.sortedSlot ranks0147 7=true :=
  by kernel_check_true

private theorem names_0_0147 : ledger0147.coveredSlot ranks0147 0=true :=
  by kernel_check_true

private theorem names_1_0147 : ledger0147.coveredSlot ranks0147 1=true :=
  by kernel_check_true

private theorem names_2_0147 : ledger0147.coveredSlot ranks0147 2=true :=
  by kernel_check_true

private theorem names_3_0147 : ledger0147.coveredSlot ranks0147 3=true :=
  by kernel_check_true

private theorem names_4_0147 : ledger0147.coveredSlot ranks0147 4=true :=
  by kernel_check_true

private theorem names_5_0147 : ledger0147.coveredSlot ranks0147 5=true :=
  by kernel_check_true

private theorem names_6_0147 : ledger0147.coveredSlot ranks0147 6=true :=
  by kernel_check_true

private theorem names_7_0147 : ledger0147.coveredSlot ranks0147 7=true :=
  by kernel_check_true

private theorem checkedSlots0147 : ledger0147.slotChecks ranks0147=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0147.sortedSlot ranks0147 u && ledger0147.coveredSlot ranks0147 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0147,names_0_0147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0147,names_1_0147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0147,names_2_0147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0147,names_3_0147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0147,names_4_0147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0147,names_5_0147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0147,names_6_0147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0147,names_7_0147⟩)

private theorem pair0_2_0147 : ledger0147.rawTestPair ranks0147 0 2=true :=
  by kernel_check_true

private theorem pairs0_0147 : (List.finRange 8).all (ledger0147.rawTestPair ranks0147 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0147.rawTestPair ranks0147 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0147 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0147 : (List.finRange 8).all (ledger0147.rawTestPair ranks0147 1)=true :=
  by kernel_check_true

private theorem pair2_3_0147 : ledger0147.rawTestPair ranks0147 2 3=true :=
  by kernel_check_true

private theorem pair2_4_0147 : ledger0147.rawTestPair ranks0147 2 4=true :=
  by kernel_check_true

private theorem pair2_5_0147 : ledger0147.rawTestPair ranks0147 2 5=true :=
  by kernel_check_true

private theorem pair2_6_0147 : ledger0147.rawTestPair ranks0147 2 6=true :=
  by kernel_check_true

private theorem pair2_7_0147 : ledger0147.rawTestPair ranks0147 2 7=true :=
  by kernel_check_true

private theorem pairs2_0147 : (List.finRange 8).all (ledger0147.rawTestPair ranks0147 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0147.rawTestPair ranks0147 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0147 pair2_4_0147 pair2_5_0147 pair2_6_0147 pair2_7_0147

private theorem pairs3_0147 : (List.finRange 8).all (ledger0147.rawTestPair ranks0147 3)=true :=
  by kernel_check_true

private theorem pairs4_0147 : (List.finRange 8).all (ledger0147.rawTestPair ranks0147 4)=true :=
  by kernel_check_true

private theorem pairs5_0147 : (List.finRange 8).all (ledger0147.rawTestPair ranks0147 5)=true :=
  by kernel_check_true

private theorem pairs6_0147 : (List.finRange 8).all (ledger0147.rawTestPair ranks0147 6)=true :=
  by kernel_check_true

private theorem pairs7_0147 : (List.finRange 8).all (ledger0147.rawTestPair ranks0147 7)=true :=
  by kernel_check_true

private theorem tail_0_0147 : ledger0147.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0147 : ledger0147.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0147 : ledger0147.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0147 : ledger0147.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0147 : ledger0147.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0147 : ledger0147.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0147 : ledger0147.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0147 : ledger0147.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0147 : ledger0147.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0147 : ledger0147.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0147 : ledger0147.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0147 : ledger0147.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0147 : ledger0147.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0147 : ledger0147.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0147 : ledger0147.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0147 : ledger0147.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0147 : ledger0147.searchHeader ranks0147=true :=
  ledger0147.header_of_parts ranks0147 checkedSlots0147
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0147.rawTestPair ranks0147 u)) pairs0_0147 pairs1_0147 pairs2_0147 pairs3_0147 pairs4_0147 pairs5_0147 pairs6_0147 pairs7_0147)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0147.tailWindow) tail_0_0147 tail_1_0147 tail_2_0147 tail_3_0147 tail_4_0147 tail_5_0147 tail_6_0147 tail_7_0147 tail_8_0147 tail_9_0147 tail_10_0147 tail_11_0147 tail_12_0147 tail_13_0147 tail_14_0147 tail_15_0147)

theorem covered0147 : ledger0147.Certificate :=
  ledger0147.certificate_search ranks0147 checkedHeader0147 (by decide +kernel)

end Levine.BookPair.Verified.Endpoints
