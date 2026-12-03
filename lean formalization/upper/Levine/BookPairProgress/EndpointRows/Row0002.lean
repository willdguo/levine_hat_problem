import Levine.BookPairPriceData.Part002
import Levine.BookPairPriceData.Part003
import Levine.BookPairPriceData.Part004
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part002
import Levine.BookPairPriceRankData.Part003
import Levine.BookPairPriceRankData.Part004
import Levine.BookPairPriceSlotChecks
import Levine.Quotient.CensusBoolean


namespace Levine.BookPair.Verified.Endpoints
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0002 : ledger0002.sortedSlot ranks0002 0=true :=
  by kernel_check_true

private theorem ordered_1_0002 : ledger0002.sortedSlot ranks0002 1=true :=
  by kernel_check_true

private theorem ordered_2_0002 : ledger0002.sortedSlot ranks0002 2=true :=
  by kernel_check_true

private theorem ordered_3_0002 : ledger0002.sortedSlot ranks0002 3=true :=
  by kernel_check_true

private theorem ordered_4_0002 : ledger0002.sortedSlot ranks0002 4=true :=
  by kernel_check_true

private theorem ordered_5_0002 : ledger0002.sortedSlot ranks0002 5=true :=
  by kernel_check_true

private theorem ordered_6_0002 : ledger0002.sortedSlot ranks0002 6=true :=
  by kernel_check_true

private theorem ordered_7_0002 : ledger0002.sortedSlot ranks0002 7=true :=
  by kernel_check_true

private theorem names_0_0002 : ledger0002.coveredSlot ranks0002 0=true :=
  by kernel_check_true

private theorem names_1_0002 : ledger0002.coveredSlot ranks0002 1=true :=
  by kernel_check_true

private theorem names_2_0002 : ledger0002.coveredSlot ranks0002 2=true :=
  by kernel_check_true

private theorem names_3_0002 : ledger0002.coveredSlot ranks0002 3=true :=
  by kernel_check_true

private theorem names_4_0002 : ledger0002.coveredSlot ranks0002 4=true :=
  by kernel_check_true

private theorem names_5_0002 : ledger0002.coveredSlot ranks0002 5=true :=
  by kernel_check_true

private theorem names_6_0002 : ledger0002.coveredSlot ranks0002 6=true :=
  by kernel_check_true

private theorem names_7_0002 : ledger0002.coveredSlot ranks0002 7=true :=
  by kernel_check_true

private theorem checkedSlots0002 : ledger0002.slotChecks ranks0002=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0002.sortedSlot ranks0002 u && ledger0002.coveredSlot ranks0002 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0002,names_0_0002⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0002,names_1_0002⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0002,names_2_0002⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0002,names_3_0002⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0002,names_4_0002⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0002,names_5_0002⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0002,names_6_0002⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0002,names_7_0002⟩)

private theorem pair0_2_0002 : ledger0002.rawTestPair ranks0002 0 2=true :=
  by kernel_check_true

private theorem pairs0_0002 : (List.finRange 8).all (ledger0002.rawTestPair ranks0002 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0002.rawTestPair ranks0002 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0002 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0002 : (List.finRange 8).all (ledger0002.rawTestPair ranks0002 1)=true :=
  by kernel_check_true

private theorem pairs2_0002 : (List.finRange 8).all (ledger0002.rawTestPair ranks0002 2)=true :=
  by kernel_check_true

private theorem pairs3_0002 : (List.finRange 8).all (ledger0002.rawTestPair ranks0002 3)=true :=
  by kernel_check_true

private theorem pairs4_0002 : (List.finRange 8).all (ledger0002.rawTestPair ranks0002 4)=true :=
  by kernel_check_true

private theorem pairs5_0002 : (List.finRange 8).all (ledger0002.rawTestPair ranks0002 5)=true :=
  by kernel_check_true

private theorem pairs6_0002 : (List.finRange 8).all (ledger0002.rawTestPair ranks0002 6)=true :=
  by kernel_check_true

private theorem pairs7_0002 : (List.finRange 8).all (ledger0002.rawTestPair ranks0002 7)=true :=
  by kernel_check_true

private theorem tail_0_0002 : ledger0002.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0002 : ledger0002.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0002 : ledger0002.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0002 : ledger0002.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0002 : ledger0002.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0002 : ledger0002.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0002 : ledger0002.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0002 : ledger0002.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0002 : ledger0002.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0002 : ledger0002.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0002 : ledger0002.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0002 : ledger0002.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0002 : ledger0002.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0002 : ledger0002.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0002 : ledger0002.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0002 : ledger0002.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0002 : ledger0002.searchHeader ranks0002=true :=
  ledger0002.header_of_parts ranks0002 checkedSlots0002
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0002.rawTestPair ranks0002 u)) pairs0_0002 pairs1_0002 pairs2_0002 pairs3_0002 pairs4_0002 pairs5_0002 pairs6_0002 pairs7_0002)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0002.tailWindow) tail_0_0002 tail_1_0002 tail_2_0002 tail_3_0002 tail_4_0002 tail_5_0002 tail_6_0002 tail_7_0002 tail_8_0002 tail_9_0002 tail_10_0002 tail_11_0002 tail_12_0002 tail_13_0002 tail_14_0002 tail_15_0002)

private def state0002_0000 : PriceSearch.SearchPosition := ledger0002.rootPosition

private theorem verified0002_0000 : state0002_0000.Tested ledger0002 ranks0002 :=
  by decide +kernel

theorem covered0002 : ledger0002.Certificate :=
  ledger0002.certificate_search ranks0002 checkedHeader0002 verified0002_0000

end Levine.BookPair.Verified.Endpoints
