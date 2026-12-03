import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceData.Part013
import Levine.BookPairPriceData.Part015
import Levine.BookPairPriceData.Part022
import Levine.BookPairPriceRankData.Part013
import Levine.BookPairPriceRankData.Part015
import Levine.BookPairPriceRankData.Part022
import Levine.BookPairPriceSlotChecks


namespace Levine.BookPair.PriceChecks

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

private theorem ordered_0_0043 : ledger0043.sortedSlot ranks0043 0=true :=
  by kernel_check_true

private theorem ordered_1_0043 : ledger0043.sortedSlot ranks0043 1=true :=
  by kernel_check_true

private theorem ordered_2_0043 : ledger0043.sortedSlot ranks0043 2=true :=
  by kernel_check_true

private theorem ordered_3_0043 : ledger0043.sortedSlot ranks0043 3=true :=
  by kernel_check_true

private theorem ordered_4_0043 : ledger0043.sortedSlot ranks0043 4=true :=
  by kernel_check_true

private theorem ordered_5_0043 : ledger0043.sortedSlot ranks0043 5=true :=
  by kernel_check_true

private theorem ordered_6_0043 : ledger0043.sortedSlot ranks0043 6=true :=
  by kernel_check_true

private theorem ordered_7_0043 : ledger0043.sortedSlot ranks0043 7=true :=
  by kernel_check_true

private theorem names_0_0043 : ledger0043.coveredSlot ranks0043 0=true :=
  by kernel_check_true

private theorem names_1_0043 : ledger0043.coveredSlot ranks0043 1=true :=
  by kernel_check_true

private theorem names_2_0043 : ledger0043.coveredSlot ranks0043 2=true :=
  by kernel_check_true

private theorem names_3_0043 : ledger0043.coveredSlot ranks0043 3=true :=
  by kernel_check_true

private theorem names_4_0043 : ledger0043.coveredSlot ranks0043 4=true :=
  by kernel_check_true

private theorem names_5_0043 : ledger0043.coveredSlot ranks0043 5=true :=
  by kernel_check_true

private theorem names_6_0043 : ledger0043.coveredSlot ranks0043 6=true :=
  by kernel_check_true

private theorem names_7_0043 : ledger0043.coveredSlot ranks0043 7=true :=
  by kernel_check_true

private theorem checkedSlots0043 : ledger0043.slotChecks ranks0043=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0043.sortedSlot ranks0043 u && ledger0043.coveredSlot ranks0043 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0043,names_0_0043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0043,names_1_0043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0043,names_2_0043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0043,names_3_0043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0043,names_4_0043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0043,names_5_0043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0043,names_6_0043⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0043,names_7_0043⟩)

private theorem pair0_1_0043 : ledger0043.rawTestPair ranks0043 0 1=true :=
  by kernel_check_true

private theorem pair0_2_0043 : ledger0043.rawTestPair ranks0043 0 2=true :=
  by kernel_check_true

private theorem pair0_3_0043 : ledger0043.rawTestPair ranks0043 0 3=true :=
  by kernel_check_true

private theorem pair0_4_0043 : ledger0043.rawTestPair ranks0043 0 4=true :=
  by kernel_check_true

private theorem pair0_5_0043 : ledger0043.rawTestPair ranks0043 0 5=true :=
  by kernel_check_true

private theorem pair0_6_0043 : ledger0043.rawTestPair ranks0043 0 6=true :=
  by kernel_check_true

private theorem pair0_7_0043 : ledger0043.rawTestPair ranks0043 0 7=true :=
  by kernel_check_true

private theorem pairs0_0043 : (List.finRange 8).all (ledger0043.rawTestPair ranks0043 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0043.rawTestPair ranks0043 0)
    (by decide +kernel) pair0_1_0043 pair0_2_0043 pair0_3_0043 pair0_4_0043 pair0_5_0043 pair0_6_0043 pair0_7_0043

private theorem pairs1_0043 : (List.finRange 8).all (ledger0043.rawTestPair ranks0043 1)=true :=
  by kernel_check_true

private theorem pairs2_0043 : (List.finRange 8).all (ledger0043.rawTestPair ranks0043 2)=true :=
  by kernel_check_true

private theorem pairs3_0043 : (List.finRange 8).all (ledger0043.rawTestPair ranks0043 3)=true :=
  by kernel_check_true

private theorem pairs4_0043 : (List.finRange 8).all (ledger0043.rawTestPair ranks0043 4)=true :=
  by kernel_check_true

private theorem pairs5_0043 : (List.finRange 8).all (ledger0043.rawTestPair ranks0043 5)=true :=
  by kernel_check_true

private theorem pairs6_0043 : (List.finRange 8).all (ledger0043.rawTestPair ranks0043 6)=true :=
  by kernel_check_true

private theorem pairs7_0043 : (List.finRange 8).all (ledger0043.rawTestPair ranks0043 7)=true :=
  by kernel_check_true

private theorem tail_0_0043 : ledger0043.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0043 : ledger0043.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0043 : ledger0043.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0043 : ledger0043.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0043 : ledger0043.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0043 : ledger0043.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0043 : ledger0043.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0043 : ledger0043.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0043 : ledger0043.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0043 : ledger0043.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0043 : ledger0043.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0043 : ledger0043.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0043 : ledger0043.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0043 : ledger0043.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0043 : ledger0043.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0043 : ledger0043.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0043 : ledger0043.searchHeader ranks0043=true :=
  ledger0043.header_of_parts ranks0043 checkedSlots0043
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0043.rawTestPair ranks0043 u)) pairs0_0043 pairs1_0043 pairs2_0043 pairs3_0043 pairs4_0043 pairs5_0043 pairs6_0043 pairs7_0043)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0043.tailWindow) tail_0_0043 tail_1_0043 tail_2_0043 tail_3_0043 tail_4_0043 tail_5_0043 tail_6_0043 tail_7_0043 tail_8_0043 tail_9_0043 tail_10_0043 tail_11_0043 tail_12_0043 tail_13_0043 tail_14_0043 tail_15_0043)

private def state0043_0000 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,1)],[0,1,2,4,5,6,7],247805952⟩

private theorem verified0043_0000 : state0043_0000.Tested ledger0043 ranks0043 :=
  by decide +kernel

private def state0043_0001 : PriceSearch.SearchPosition := ledger0043.rootPosition

private def saved0043_0001 : PriceSearch.Saved ledger0043 ranks0043 :=
  PriceSearch.Saved.insert state0043_0000 verified0043_0000 (
    PriceSearch.Saved.empty ledger0043 ranks0043)

private theorem verified0043_0001 : state0043_0001.Tested ledger0043 ranks0043 :=
  saved0043_0001.completes state0043_0001 (by decide +kernel)

theorem covered0043 : ledger0043.Certificate :=
  ledger0043.certificate_search ranks0043 checkedHeader0043 verified0043_0001

private theorem ordered_0_0039 : ledger0039.sortedSlot ranks0039 0=true :=
  by kernel_check_true

private theorem ordered_1_0039 : ledger0039.sortedSlot ranks0039 1=true :=
  by kernel_check_true

private theorem ordered_2_0039 : ledger0039.sortedSlot ranks0039 2=true :=
  by kernel_check_true

private theorem ordered_3_0039 : ledger0039.sortedSlot ranks0039 3=true :=
  by kernel_check_true

private theorem ordered_4_0039 : ledger0039.sortedSlot ranks0039 4=true :=
  by kernel_check_true

private theorem ordered_5_0039 : ledger0039.sortedSlot ranks0039 5=true :=
  by kernel_check_true

private theorem ordered_6_0039 : ledger0039.sortedSlot ranks0039 6=true :=
  by kernel_check_true

private theorem ordered_7_0039 : ledger0039.sortedSlot ranks0039 7=true :=
  by kernel_check_true

private theorem names_0_0039 : ledger0039.coveredSlot ranks0039 0=true :=
  by kernel_check_true

private theorem names_1_0039 : ledger0039.coveredSlot ranks0039 1=true :=
  by kernel_check_true

private theorem names_2_0039 : ledger0039.coveredSlot ranks0039 2=true :=
  by kernel_check_true

private theorem names_3_0039 : ledger0039.coveredSlot ranks0039 3=true :=
  by kernel_check_true

private theorem names_4_0039 : ledger0039.coveredSlot ranks0039 4=true :=
  by kernel_check_true

private theorem names_5_0039 : ledger0039.coveredSlot ranks0039 5=true :=
  by kernel_check_true

private theorem names_6_0039 : ledger0039.coveredSlot ranks0039 6=true :=
  by kernel_check_true

private theorem names_7_0039 : ledger0039.coveredSlot ranks0039 7=true :=
  by kernel_check_true

private theorem checkedSlots0039 : ledger0039.slotChecks ranks0039=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0039.sortedSlot ranks0039 u && ledger0039.coveredSlot ranks0039 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0039,names_0_0039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0039,names_1_0039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0039,names_2_0039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0039,names_3_0039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0039,names_4_0039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0039,names_5_0039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0039,names_6_0039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0039,names_7_0039⟩)

private theorem pair0_1_0039 : ledger0039.rawTestPair ranks0039 0 1=true :=
  by kernel_check_true

private theorem pair0_2_0039 : ledger0039.rawTestPair ranks0039 0 2=true :=
  by kernel_check_true

private theorem pair0_3_0039 : ledger0039.rawTestPair ranks0039 0 3=true :=
  by kernel_check_true

private theorem pair0_4_0039 : ledger0039.rawTestPair ranks0039 0 4=true :=
  by kernel_check_true

private theorem pair0_5_0039 : ledger0039.rawTestPair ranks0039 0 5=true :=
  by kernel_check_true

private theorem pair0_6_0039 : ledger0039.rawTestPair ranks0039 0 6=true :=
  by kernel_check_true

private theorem pair0_7_0039 : ledger0039.rawTestPair ranks0039 0 7=true :=
  by kernel_check_true

private theorem pairs0_0039 : (List.finRange 8).all (ledger0039.rawTestPair ranks0039 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0039.rawTestPair ranks0039 0)
    (by decide +kernel) pair0_1_0039 pair0_2_0039 pair0_3_0039 pair0_4_0039 pair0_5_0039 pair0_6_0039 pair0_7_0039

private theorem pairs1_0039 : (List.finRange 8).all (ledger0039.rawTestPair ranks0039 1)=true :=
  by kernel_check_true

private theorem pairs2_0039 : (List.finRange 8).all (ledger0039.rawTestPair ranks0039 2)=true :=
  by kernel_check_true

private theorem pairs3_0039 : (List.finRange 8).all (ledger0039.rawTestPair ranks0039 3)=true :=
  by kernel_check_true

private theorem pairs4_0039 : (List.finRange 8).all (ledger0039.rawTestPair ranks0039 4)=true :=
  by kernel_check_true

private theorem pairs5_0039 : (List.finRange 8).all (ledger0039.rawTestPair ranks0039 5)=true :=
  by kernel_check_true

private theorem pairs6_0039 : (List.finRange 8).all (ledger0039.rawTestPair ranks0039 6)=true :=
  by kernel_check_true

private theorem pairs7_0039 : (List.finRange 8).all (ledger0039.rawTestPair ranks0039 7)=true :=
  by kernel_check_true

private theorem tail_0_0039 : ledger0039.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0039 : ledger0039.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0039 : ledger0039.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0039 : ledger0039.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0039 : ledger0039.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0039 : ledger0039.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0039 : ledger0039.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0039 : ledger0039.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0039 : ledger0039.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0039 : ledger0039.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0039 : ledger0039.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0039 : ledger0039.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0039 : ledger0039.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0039 : ledger0039.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0039 : ledger0039.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0039 : ledger0039.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0039 : ledger0039.searchHeader ranks0039=true :=
  ledger0039.header_of_parts ranks0039 checkedSlots0039
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0039.rawTestPair ranks0039 u)) pairs0_0039 pairs1_0039 pairs2_0039 pairs3_0039 pairs4_0039 pairs5_0039 pairs6_0039 pairs7_0039)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0039.tailWindow) tail_0_0039 tail_1_0039 tail_2_0039 tail_3_0039 tail_4_0039 tail_5_0039 tail_6_0039 tail_7_0039 tail_8_0039 tail_9_0039 tail_10_0039 tail_11_0039 tail_12_0039 tail_13_0039 tail_14_0039 tail_15_0039)

private def state0039_0000 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(2,1,2)],[0,1,4,5,6,7],446767104⟩

private theorem verified0039_0000 : state0039_0000.Tested ledger0039 ranks0039 :=
  by decide +kernel

private def state0039_0001 : PriceSearch.SearchPosition := ledger0039.rootPosition

private def saved0039_0001 : PriceSearch.Saved ledger0039 ranks0039 :=
  PriceSearch.Saved.insert state0039_0000 verified0039_0000 (
    PriceSearch.Saved.empty ledger0039 ranks0039)

private theorem verified0039_0001 : state0039_0001.Tested ledger0039 ranks0039 :=
  saved0039_0001.completes state0039_0001 (by decide +kernel)

theorem covered0039 : ledger0039.Certificate :=
  ledger0039.certificate_search ranks0039 checkedHeader0039 verified0039_0001

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0036 : ledger0036.sortedSlot ranks0036 0=true :=
  by kernel_check_true

private theorem ordered_1_0036 : ledger0036.sortedSlot ranks0036 1=true :=
  by kernel_check_true

private theorem ordered_2_0036 : ledger0036.sortedSlot ranks0036 2=true :=
  by kernel_check_true

private theorem ordered_3_0036 : ledger0036.sortedSlot ranks0036 3=true :=
  by kernel_check_true

private theorem ordered_4_0036 : ledger0036.sortedSlot ranks0036 4=true :=
  by kernel_check_true

private theorem ordered_5_0036 : ledger0036.sortedSlot ranks0036 5=true :=
  by kernel_check_true

private theorem ordered_6_0036 : ledger0036.sortedSlot ranks0036 6=true :=
  by kernel_check_true

private theorem ordered_7_0036 : ledger0036.sortedSlot ranks0036 7=true :=
  by kernel_check_true

private theorem names_0_0036 : ledger0036.coveredSlot ranks0036 0=true :=
  by kernel_check_true

private theorem names_1_0036 : ledger0036.coveredSlot ranks0036 1=true :=
  by kernel_check_true

private theorem names_2_0036 : ledger0036.coveredSlot ranks0036 2=true :=
  by kernel_check_true

private theorem names_3_0036 : ledger0036.coveredSlot ranks0036 3=true :=
  by kernel_check_true

private theorem names_4_0036 : ledger0036.coveredSlot ranks0036 4=true :=
  by kernel_check_true

private theorem names_5_0036 : ledger0036.coveredSlot ranks0036 5=true :=
  by kernel_check_true

private theorem names_6_0036 : ledger0036.coveredSlot ranks0036 6=true :=
  by kernel_check_true

private theorem names_7_0036 : ledger0036.coveredSlot ranks0036 7=true :=
  by kernel_check_true

private theorem checkedSlots0036 : ledger0036.slotChecks ranks0036=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0036.sortedSlot ranks0036 u && ledger0036.coveredSlot ranks0036 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0036,names_0_0036⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0036,names_1_0036⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0036,names_2_0036⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0036,names_3_0036⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0036,names_4_0036⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0036,names_5_0036⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0036,names_6_0036⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0036,names_7_0036⟩)

private theorem pair0_1_0036 : ledger0036.rawTestPair ranks0036 0 1=true :=
  by kernel_check_true

private theorem pair0_2_0036 : ledger0036.rawTestPair ranks0036 0 2=true :=
  by kernel_check_true

private theorem pair0_3_0036 : ledger0036.rawTestPair ranks0036 0 3=true :=
  by kernel_check_true

private theorem pair0_4_0036 : ledger0036.rawTestPair ranks0036 0 4=true :=
  by kernel_check_true

private theorem pair0_5_0036 : ledger0036.rawTestPair ranks0036 0 5=true :=
  by kernel_check_true

private theorem pair0_6_0036 : ledger0036.rawTestPair ranks0036 0 6=true :=
  by kernel_check_true

private theorem pair0_7_0036 : ledger0036.rawTestPair ranks0036 0 7=true :=
  by kernel_check_true

private theorem pairs0_0036 : (List.finRange 8).all (ledger0036.rawTestPair ranks0036 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0036.rawTestPair ranks0036 0)
    (by decide +kernel) pair0_1_0036 pair0_2_0036 pair0_3_0036 pair0_4_0036 pair0_5_0036 pair0_6_0036 pair0_7_0036

private theorem pairs1_0036 : (List.finRange 8).all (ledger0036.rawTestPair ranks0036 1)=true :=
  by kernel_check_true

private theorem pairs2_0036 : (List.finRange 8).all (ledger0036.rawTestPair ranks0036 2)=true :=
  by kernel_check_true

private theorem pairs3_0036 : (List.finRange 8).all (ledger0036.rawTestPair ranks0036 3)=true :=
  by kernel_check_true

private theorem pairs4_0036 : (List.finRange 8).all (ledger0036.rawTestPair ranks0036 4)=true :=
  by kernel_check_true

private theorem pairs5_0036 : (List.finRange 8).all (ledger0036.rawTestPair ranks0036 5)=true :=
  by kernel_check_true

private theorem pairs6_0036 : (List.finRange 8).all (ledger0036.rawTestPair ranks0036 6)=true :=
  by kernel_check_true

private theorem pairs7_0036 : (List.finRange 8).all (ledger0036.rawTestPair ranks0036 7)=true :=
  by kernel_check_true

private theorem tail_0_0036 : ledger0036.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0036 : ledger0036.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0036 : ledger0036.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0036 : ledger0036.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0036 : ledger0036.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0036 : ledger0036.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0036 : ledger0036.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0036 : ledger0036.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0036 : ledger0036.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0036 : ledger0036.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0036 : ledger0036.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0036 : ledger0036.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0036 : ledger0036.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0036 : ledger0036.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0036 : ledger0036.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0036 : ledger0036.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0036 : ledger0036.searchHeader ranks0036=true :=
  ledger0036.header_of_parts ranks0036 checkedSlots0036
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0036.rawTestPair ranks0036 u)) pairs0_0036 pairs1_0036 pairs2_0036 pairs3_0036 pairs4_0036 pairs5_0036 pairs6_0036 pairs7_0036)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0036.tailWindow) tail_0_0036 tail_1_0036 tail_2_0036 tail_3_0036 tail_4_0036 tail_5_0036 tail_6_0036 tail_7_0036 tail_8_0036 tail_9_0036 tail_10_0036 tail_11_0036 tail_12_0036 tail_13_0036 tail_14_0036 tail_15_0036)

private def state0036_0000 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(4,1,3),(6,1,4),(5,0,4),(7,0,3),(2,1,2)],[0],1566081024⟩

private theorem verified0036_0000 : state0036_0000.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0001 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(4,1,3),(6,1,4),(5,0,4),(7,0,3)],[0,2],1372766208⟩

private def saved0036_0001 : PriceSearch.Saved ledger0036 ranks0036 :=
  PriceSearch.Saved.insert state0036_0000 verified0036_0000 (
    PriceSearch.Saved.empty ledger0036 ranks0036)

private theorem verified0036_0001 : state0036_0001.Tested ledger0036 ranks0036 :=
  saved0036_0001.completes state0036_0001 (by decide +kernel)

private def state0036_0002 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(4,1,3),(6,1,4),(5,0,4)],[0,2,7],1156128768⟩

private def saved0036_0002 : PriceSearch.Saved ledger0036 ranks0036 :=
  PriceSearch.Saved.insert state0036_0001 verified0036_0001 (
    PriceSearch.Saved.empty ledger0036 ranks0036)

private theorem verified0036_0002 : state0036_0002.Tested ledger0036 ranks0036 :=
  saved0036_0002.completes state0036_0002 (by decide +kernel)

private def state0036_0003 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(4,1,3),(6,1,4)],[0,2,5,7],935006208⟩

private def saved0036_0003 : PriceSearch.Saved ledger0036 ranks0036 :=
  PriceSearch.Saved.insert state0036_0002 verified0036_0002 (
    PriceSearch.Saved.empty ledger0036 ranks0036)

private theorem verified0036_0003 : state0036_0003.Tested ledger0036 ranks0036 :=
  saved0036_0003.completes state0036_0003 (by decide +kernel)

private def state0036_0004 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(4,1,3),(6,1,10)],[0,2,5,7],880309248⟩

private theorem verified0036_0004 : state0036_0004.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0005 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,3)],[0,2,5,6,7],719941632⟩

private def saved0036_0005 : PriceSearch.Saved ledger0036 ranks0036 :=
  PriceSearch.Saved.insert state0036_0003 verified0036_0003 (
    PriceSearch.Saved.insert state0036_0004 verified0036_0004 (
    PriceSearch.Saved.empty ledger0036 ranks0036))

private theorem verified0036_0005 : state0036_0005.Tested ledger0036 ranks0036 :=
  saved0036_0005.completes state0036_0005 (by decide +kernel)

private def state0036_0006 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(4,1,10)],[0,2,5,6,7],661874688⟩

private theorem verified0036_0006 : state0036_0006.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0007 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,9)],[0,2,5,6,7],653856768⟩

private theorem verified0036_0007 : state0036_0007.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0008 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,8)],[0,2,5,6,7],656498688⟩

private theorem verified0036_0008 : state0036_0008.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0009 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,6)],[0,2,5,6,7],657020928⟩

private theorem verified0036_0009 : state0036_0009.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0010 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,7)],[0,2,5,6,7],656621568⟩

private theorem verified0036_0010 : state0036_0010.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0011 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,2)],[0,2,5,6,7],657850368⟩

private theorem verified0036_0011 : state0036_0011.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0012 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],489603072⟩

private def saved0036_0012 : PriceSearch.Saved ledger0036 ranks0036 :=
  PriceSearch.Saved.insert state0036_0005 verified0036_0005 (
    PriceSearch.Saved.insert state0036_0006 verified0036_0006 (
    PriceSearch.Saved.insert state0036_0007 verified0036_0007 (
    PriceSearch.Saved.insert state0036_0008 verified0036_0008 (
    PriceSearch.Saved.insert state0036_0009 verified0036_0009 (
    PriceSearch.Saved.insert state0036_0010 verified0036_0010 (
    PriceSearch.Saved.insert state0036_0011 verified0036_0011 (
    PriceSearch.Saved.empty ledger0036 ranks0036)))))))

private theorem verified0036_0012 : state0036_0012.Tested ledger0036 ranks0036 :=
  saved0036_0012.completes state0036_0012 (by decide +kernel)

private def state0036_0013 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],440819712⟩

private theorem verified0036_0013 : state0036_0013.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0014 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],437133312⟩

private theorem verified0036_0014 : state0036_0014.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0015 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,10)],[0,2,4,5,6,7],438484992⟩

private theorem verified0036_0015 : state0036_0015.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0016 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],440942592⟩

private theorem verified0036_0016 : state0036_0016.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0017 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],437256192⟩

private theorem verified0036_0017 : state0036_0017.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0018 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],434921472⟩

private theorem verified0036_0018 : state0036_0018.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0019 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],434921472⟩

private theorem verified0036_0019 : state0036_0019.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0020 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],440819712⟩

private theorem verified0036_0020 : state0036_0020.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0021 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],420298752⟩

private theorem verified0036_0021 : state0036_0021.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0022 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,2)],[0,2,4,5,6,7],381407232⟩

private theorem verified0036_0022 : state0036_0022.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0023 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,2)],[0,2,4,5,6,7],378396672⟩

private theorem verified0036_0023 : state0036_0023.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0024 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,5,2)],[0,2,4,5,6,7],376061952⟩

private theorem verified0036_0024 : state0036_0024.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0025 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],267067392⟩

private def saved0036_0025 : PriceSearch.Saved ledger0036 ranks0036 :=
  PriceSearch.Saved.insert state0036_0012 verified0036_0012 (
    PriceSearch.Saved.insert state0036_0013 verified0036_0013 (
    PriceSearch.Saved.insert state0036_0014 verified0036_0014 (
    PriceSearch.Saved.insert state0036_0015 verified0036_0015 (
    PriceSearch.Saved.insert state0036_0016 verified0036_0016 (
    PriceSearch.Saved.insert state0036_0017 verified0036_0017 (
    PriceSearch.Saved.insert state0036_0018 verified0036_0018 (
    PriceSearch.Saved.insert state0036_0019 verified0036_0019 (
    PriceSearch.Saved.insert state0036_0020 verified0036_0020 (
    PriceSearch.Saved.insert state0036_0021 verified0036_0021 (
    PriceSearch.Saved.insert state0036_0022 verified0036_0022 (
    PriceSearch.Saved.insert state0036_0023 verified0036_0023 (
    PriceSearch.Saved.insert state0036_0024 verified0036_0024 (
    PriceSearch.Saved.empty ledger0036 ranks0036)))))))))))))

private theorem verified0036_0025 : state0036_0025.Tested ledger0036 ranks0036 :=
  saved0036_0025.completes state0036_0025 (by decide +kernel)

private def state0036_0026 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,4)],[0,1,2,4,5,6,7],207347712⟩

private theorem verified0036_0026 : state0036_0026.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0027 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,2)],[0,1,2,4,5,6,7],216809472⟩

private theorem verified0036_0027 : state0036_0027.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0028 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,8)],[0,1,2,4,5,6,7],206610432⟩

private theorem verified0036_0028 : state0036_0028.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0029 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],202063872⟩

private theorem verified0036_0029 : state0036_0029.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0030 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],200835072⟩

private theorem verified0036_0030 : state0036_0030.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0031 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,6)],[0,1,2,4,5,6,7],198500352⟩

private theorem verified0036_0031 : state0036_0031.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0032 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,5)],[0,1,2,4,5,6,7],198500352⟩

private theorem verified0036_0032 : state0036_0032.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0033 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,3)],[0,1,2,4,5,6,7],207347712⟩

private theorem verified0036_0033 : state0036_0033.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0034 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,7)],[0,1,2,4,5,6,7],187686912⟩

private theorem verified0036_0034 : state0036_0034.Tested ledger0036 ranks0036 :=
  by decide +kernel

private def state0036_0035 : PriceSearch.SearchPosition := ledger0036.rootPosition

private def saved0036_0035 : PriceSearch.Saved ledger0036 ranks0036 :=
  PriceSearch.Saved.insert state0036_0025 verified0036_0025 (
    PriceSearch.Saved.insert state0036_0026 verified0036_0026 (
    PriceSearch.Saved.insert state0036_0027 verified0036_0027 (
    PriceSearch.Saved.insert state0036_0028 verified0036_0028 (
    PriceSearch.Saved.insert state0036_0029 verified0036_0029 (
    PriceSearch.Saved.insert state0036_0030 verified0036_0030 (
    PriceSearch.Saved.insert state0036_0031 verified0036_0031 (
    PriceSearch.Saved.insert state0036_0032 verified0036_0032 (
    PriceSearch.Saved.insert state0036_0033 verified0036_0033 (
    PriceSearch.Saved.insert state0036_0034 verified0036_0034 (
    PriceSearch.Saved.empty ledger0036 ranks0036))))))))))

private theorem verified0036_0035 : state0036_0035.Tested ledger0036 ranks0036 :=
  saved0036_0035.completes state0036_0035 (by decide +kernel)

theorem covered0036 : ledger0036.Certificate :=
  ledger0036.certificate_search ranks0036 checkedHeader0036 verified0036_0035

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0041 : ledger0041.sortedSlot ranks0041 0=true :=
  by kernel_check_true

private theorem ordered_1_0041 : ledger0041.sortedSlot ranks0041 1=true :=
  by kernel_check_true

private theorem ordered_2_0041 : ledger0041.sortedSlot ranks0041 2=true :=
  by kernel_check_true

private theorem ordered_3_0041 : ledger0041.sortedSlot ranks0041 3=true :=
  by kernel_check_true

private theorem ordered_4_0041 : ledger0041.sortedSlot ranks0041 4=true :=
  by kernel_check_true

private theorem ordered_5_0041 : ledger0041.sortedSlot ranks0041 5=true :=
  by kernel_check_true

private theorem ordered_6_0041 : ledger0041.sortedSlot ranks0041 6=true :=
  by kernel_check_true

private theorem ordered_7_0041 : ledger0041.sortedSlot ranks0041 7=true :=
  by kernel_check_true

private theorem names_0_0041 : ledger0041.coveredSlot ranks0041 0=true :=
  by kernel_check_true

private theorem names_1_0041 : ledger0041.coveredSlot ranks0041 1=true :=
  by kernel_check_true

private theorem names_2_0041 : ledger0041.coveredSlot ranks0041 2=true :=
  by kernel_check_true

private theorem names_3_0041 : ledger0041.coveredSlot ranks0041 3=true :=
  by kernel_check_true

private theorem names_4_0041 : ledger0041.coveredSlot ranks0041 4=true :=
  by kernel_check_true

private theorem names_5_0041 : ledger0041.coveredSlot ranks0041 5=true :=
  by kernel_check_true

private theorem names_6_0041 : ledger0041.coveredSlot ranks0041 6=true :=
  by kernel_check_true

private theorem names_7_0041 : ledger0041.coveredSlot ranks0041 7=true :=
  by kernel_check_true

private theorem checkedSlots0041 : ledger0041.slotChecks ranks0041=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0041.sortedSlot ranks0041 u && ledger0041.coveredSlot ranks0041 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0041,names_0_0041⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0041,names_1_0041⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0041,names_2_0041⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0041,names_3_0041⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0041,names_4_0041⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0041,names_5_0041⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0041,names_6_0041⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0041,names_7_0041⟩)

private theorem pair0_1_0041 : ledger0041.rawTestPair ranks0041 0 1=true :=
  by kernel_check_true

private theorem pair0_2_0041 : ledger0041.rawTestPair ranks0041 0 2=true :=
  by kernel_check_true

private theorem pair0_3_0041 : ledger0041.rawTestPair ranks0041 0 3=true :=
  by kernel_check_true

private theorem pair0_4_0041 : ledger0041.rawTestPair ranks0041 0 4=true :=
  by kernel_check_true

private theorem pair0_5_0041 : ledger0041.rawTestPair ranks0041 0 5=true :=
  by kernel_check_true

private theorem pair0_6_0041 : ledger0041.rawTestPair ranks0041 0 6=true :=
  by kernel_check_true

private theorem pair0_7_0041 : ledger0041.rawTestPair ranks0041 0 7=true :=
  by kernel_check_true

private theorem pairs0_0041 : (List.finRange 8).all (ledger0041.rawTestPair ranks0041 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0041.rawTestPair ranks0041 0)
    (by decide +kernel) pair0_1_0041 pair0_2_0041 pair0_3_0041 pair0_4_0041 pair0_5_0041 pair0_6_0041 pair0_7_0041

private theorem pairs1_0041 : (List.finRange 8).all (ledger0041.rawTestPair ranks0041 1)=true :=
  by kernel_check_true

private theorem pairs2_0041 : (List.finRange 8).all (ledger0041.rawTestPair ranks0041 2)=true :=
  by kernel_check_true

private theorem pairs3_0041 : (List.finRange 8).all (ledger0041.rawTestPair ranks0041 3)=true :=
  by kernel_check_true

private theorem pairs4_0041 : (List.finRange 8).all (ledger0041.rawTestPair ranks0041 4)=true :=
  by kernel_check_true

private theorem pairs5_0041 : (List.finRange 8).all (ledger0041.rawTestPair ranks0041 5)=true :=
  by kernel_check_true

private theorem pairs6_0041 : (List.finRange 8).all (ledger0041.rawTestPair ranks0041 6)=true :=
  by kernel_check_true

private theorem pairs7_0041 : (List.finRange 8).all (ledger0041.rawTestPair ranks0041 7)=true :=
  by kernel_check_true

private theorem tail_0_0041 : ledger0041.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0041 : ledger0041.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0041 : ledger0041.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0041 : ledger0041.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0041 : ledger0041.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0041 : ledger0041.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0041 : ledger0041.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0041 : ledger0041.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0041 : ledger0041.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0041 : ledger0041.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0041 : ledger0041.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0041 : ledger0041.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0041 : ledger0041.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0041 : ledger0041.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0041 : ledger0041.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0041 : ledger0041.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0041 : ledger0041.searchHeader ranks0041=true :=
  ledger0041.header_of_parts ranks0041 checkedSlots0041
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0041.rawTestPair ranks0041 u)) pairs0_0041 pairs1_0041 pairs2_0041 pairs3_0041 pairs4_0041 pairs5_0041 pairs6_0041 pairs7_0041)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0041.tailWindow) tail_0_0041 tail_1_0041 tail_2_0041 tail_3_0041 tail_4_0041 tail_5_0041 tail_6_0041 tail_7_0041 tail_8_0041 tail_9_0041 tail_10_0041 tail_11_0041 tail_12_0041 tail_13_0041 tail_14_0041 tail_15_0041)

private def state0041_0000 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1570762752⟩

private theorem verified0041_0000 : state0041_0000.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0001 : PriceSearch.SearchPosition := ⟨1,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,11)],[0],1518710784⟩

private theorem verified0041_0001 : state0041_0001.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0002 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3)],[0,6],1374265344⟩

private def saved0041_0002 : PriceSearch.Saved ledger0041 ranks0041 :=
  PriceSearch.Saved.insert state0041_0000 verified0041_0000 (
    PriceSearch.Saved.insert state0041_0001 verified0041_0001 (
    PriceSearch.Saved.empty ledger0041 ranks0041))

private theorem verified0041_0002 : state0041_0002.Tested ledger0041 ranks0041 :=
  saved0041_0002.completes state0041_0002 (by decide +kernel)

private def state0041_0003 : PriceSearch.SearchPosition := ⟨2,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,11)],[0,6],1305759744⟩

private theorem verified0041_0003 : state0041_0003.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0004 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1155345408⟩

private def saved0041_0004 : PriceSearch.Saved ledger0041 ranks0041 :=
  PriceSearch.Saved.insert state0041_0002 verified0041_0002 (
    PriceSearch.Saved.insert state0041_0003 verified0041_0003 (
    PriceSearch.Saved.empty ledger0041 ranks0041))

private theorem verified0041_0004 : state0041_0004.Tested ledger0041 ranks0041 :=
  saved0041_0004.completes state0041_0004 (by decide +kernel)

private def state0041_0005 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,11)],[0,6,7],1103253504⟩

private theorem verified0041_0005 : state0041_0005.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0006 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8)],[0,6,7],1101717504⟩

private theorem verified0041_0006 : state0041_0006.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0007 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9)],[0,6,7],1101348864⟩

private theorem verified0041_0007 : state0041_0007.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0008 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10)],[0,6,7],1099874304⟩

private theorem verified0041_0008 : state0041_0008.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0009 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5)],[0,6,7],1098522624⟩

private theorem verified0041_0009 : state0041_0009.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0010 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7)],[0,6,7],1098399744⟩

private theorem verified0041_0010 : state0041_0010.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0011 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2)],[0,6,7],1085251584⟩

private theorem verified0041_0011 : state0041_0011.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0012 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],952786944⟩

private def saved0041_0012 : PriceSearch.Saved ledger0041 ranks0041 :=
  PriceSearch.Saved.insert state0041_0004 verified0041_0004 (
    PriceSearch.Saved.insert state0041_0005 verified0041_0005 (
    PriceSearch.Saved.insert state0041_0006 verified0041_0006 (
    PriceSearch.Saved.insert state0041_0007 verified0041_0007 (
    PriceSearch.Saved.insert state0041_0008 verified0041_0008 (
    PriceSearch.Saved.insert state0041_0009 verified0041_0009 (
    PriceSearch.Saved.insert state0041_0010 verified0041_0010 (
    PriceSearch.Saved.insert state0041_0011 verified0041_0011 (
    PriceSearch.Saved.empty ledger0041 ranks0041))))))))

private theorem verified0041_0012 : state0041_0012.Tested ledger0041 ranks0041 :=
  saved0041_0012.completes state0041_0012 (by decide +kernel)

private def state0041_0013 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,11)],[0,5,6,7],890978304⟩

private theorem verified0041_0013 : state0041_0013.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0014 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],889995264⟩

private theorem verified0041_0014 : state0041_0014.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0015 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10)],[0,5,6,7],886185984⟩

private theorem verified0041_0015 : state0041_0015.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0016 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,7)],[0,5,6,7],889503744⟩

private theorem verified0041_0016 : state0041_0016.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0017 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,9)],[0,5,6,7],885571584⟩

private theorem verified0041_0017 : state0041_0017.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0018 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,6)],[0,5,6,7],886063104⟩

private theorem verified0041_0018 : state0041_0018.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0019 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,2)],[0,5,6,7],886800384⟩

private theorem verified0041_0019 : state0041_0019.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0020 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,4)],[0,5,6,7],882008064⟩

private theorem verified0041_0020 : state0041_0020.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0021 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,0)],[0,5,6,7],876601344⟩

private theorem verified0041_0021 : state0041_0021.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0022 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,5)],[0,5,6,7],879550464⟩

private theorem verified0041_0022 : state0041_0022.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0023 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,2)],[0,4,5,6,7],730564608⟩

private def saved0041_0023 : PriceSearch.Saved ledger0041 ranks0041 :=
  PriceSearch.Saved.insert state0041_0012 verified0041_0012 (
    PriceSearch.Saved.insert state0041_0013 verified0041_0013 (
    PriceSearch.Saved.insert state0041_0014 verified0041_0014 (
    PriceSearch.Saved.insert state0041_0015 verified0041_0015 (
    PriceSearch.Saved.insert state0041_0016 verified0041_0016 (
    PriceSearch.Saved.insert state0041_0017 verified0041_0017 (
    PriceSearch.Saved.insert state0041_0018 verified0041_0018 (
    PriceSearch.Saved.insert state0041_0019 verified0041_0019 (
    PriceSearch.Saved.insert state0041_0020 verified0041_0020 (
    PriceSearch.Saved.insert state0041_0021 verified0041_0021 (
    PriceSearch.Saved.insert state0041_0022 verified0041_0022 (
    PriceSearch.Saved.empty ledger0041 ranks0041)))))))))))

private theorem verified0041_0023 : state0041_0023.Tested ledger0041 ranks0041 :=
  saved0041_0023.completes state0041_0023 (by decide +kernel)

private def state0041_0024 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,11)],[0,4,5,6,7],663548928⟩

private theorem verified0041_0024 : state0041_0024.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0025 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,3)],[0,4,5,6,7],667066368⟩

private theorem verified0041_0025 : state0041_0025.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0026 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,10)],[0,4,5,6,7],660830208⟩

private theorem verified0041_0026 : state0041_0026.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0027 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,5)],[0,4,5,6,7],659939328⟩

private theorem verified0041_0027 : state0041_0027.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0028 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,6)],[0,4,5,6,7],659939328⟩

private theorem verified0041_0028 : state0041_0028.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0029 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,9)],[0,4,5,6,7],660946944⟩

private theorem verified0041_0029 : state0041_0029.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0030 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,4)],[0,4,5,6,7],667066368⟩

private theorem verified0041_0030 : state0041_0030.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0031 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,7)],[0,4,5,6,7],653826048⟩

private theorem verified0041_0031 : state0041_0031.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0032 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,8)],[0,4,5,6,7],653942784⟩

private theorem verified0041_0032 : state0041_0032.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0033 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,0)],[0,4,5,6,7],637390848⟩

private theorem verified0041_0033 : state0041_0033.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0034 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,11,2)],[0,4,5,6,7],617730048⟩

private theorem verified0041_0034 : state0041_0034.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0035 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,8,2)],[0,4,5,6,7],614197248⟩

private theorem verified0041_0035 : state0041_0035.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0036 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,3,2)],[0,4,5,6,7],613106688⟩

private theorem verified0041_0036 : state0041_0036.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0037 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,4,2)],[0,4,5,6,7],613106688⟩

private theorem verified0041_0037 : state0041_0037.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0038 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,3),(2,1,2)],[0,4,5,6,7],667066368⟩

private theorem verified0041_0038 : state0041_0038.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0039 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,4),(2,1,2)],[0,4,5,6,7],667066368⟩

private theorem verified0041_0039 : state0041_0039.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0040 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,11),(4,1,3)],[0,2,5,6,7],662780928⟩

private theorem verified0041_0040 : state0041_0040.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0041 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],438669312⟩

private theorem verified0041_0041 : state0041_0041.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0042 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],494333952⟩

private def saved0041_0042 : PriceSearch.Saved ledger0041 ranks0041 :=
  PriceSearch.Saved.insert state0041_0023 verified0041_0023 (
    PriceSearch.Saved.insert state0041_0024 verified0041_0024 (
    PriceSearch.Saved.insert state0041_0025 verified0041_0025 (
    PriceSearch.Saved.insert state0041_0026 verified0041_0026 (
    PriceSearch.Saved.insert state0041_0027 verified0041_0027 (
    PriceSearch.Saved.insert state0041_0028 verified0041_0028 (
    PriceSearch.Saved.insert state0041_0029 verified0041_0029 (
    PriceSearch.Saved.insert state0041_0030 verified0041_0030 (
    PriceSearch.Saved.insert state0041_0031 verified0041_0031 (
    PriceSearch.Saved.insert state0041_0032 verified0041_0032 (
    PriceSearch.Saved.insert state0041_0033 verified0041_0033 (
    PriceSearch.Saved.insert state0041_0034 verified0041_0034 (
    PriceSearch.Saved.insert state0041_0035 verified0041_0035 (
    PriceSearch.Saved.insert state0041_0036 verified0041_0036 (
    PriceSearch.Saved.insert state0041_0037 verified0041_0037 (
    PriceSearch.Saved.empty ledger0041 ranks0041)))))))))))))))

private theorem verified0041_0042 : state0041_0042.Tested ledger0041 ranks0041 :=
  saved0041_0042.completes state0041_0042 (by decide +kernel)

private def state0041_0043 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],438546432⟩

private theorem verified0041_0043 : state0041_0043.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0044 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,10)],[0,2,4,5,6,7],441126912⟩

private theorem verified0041_0044 : state0041_0044.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0045 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],430374912⟩

private theorem verified0041_0045 : state0041_0045.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0046 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],446042112⟩

private def saved0041_0046 : PriceSearch.Saved ledger0041 ranks0041 :=
  PriceSearch.Saved.insert state0041_0038 verified0041_0038 (
    PriceSearch.Saved.empty ledger0041 ranks0041)

private theorem verified0041_0046 : state0041_0046.Tested ledger0041 ranks0041 :=
  saved0041_0046.completes state0041_0046 (by decide +kernel)

private def state0041_0047 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],438669312⟩

private theorem verified0041_0047 : state0041_0047.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0048 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,0,11)],[0,2,4,5,6,7],442847232⟩

private def saved0041_0048 : PriceSearch.Saved ledger0041 ranks0041 :=
  PriceSearch.Saved.insert state0041_0040 verified0041_0040 (
    PriceSearch.Saved.empty ledger0041 ranks0041)

private theorem verified0041_0048 : state0041_0048.Tested ledger0041 ranks0041 :=
  saved0041_0048.completes state0041_0048 (by decide +kernel)

private def state0041_0049 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],435228672⟩

private theorem verified0041_0049 : state0041_0049.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0050 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],446042112⟩

private def saved0041_0050 : PriceSearch.Saved ledger0041 ranks0041 :=
  PriceSearch.Saved.insert state0041_0039 verified0041_0039 (
    PriceSearch.Saved.empty ledger0041 ranks0041)

private theorem verified0041_0050 : state0041_0050.Tested ledger0041 ranks0041 :=
  saved0041_0050.completes state0041_0050 (by decide +kernel)

private def state0041_0051 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],432279552⟩

private theorem verified0041_0051 : state0041_0051.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0052 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,4,2)],[0,2,4,5,6,7],380178432⟩

private theorem verified0041_0052 : state0041_0052.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0053 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,11,2)],[0,2,4,5,6,7],384663552⟩

private theorem verified0041_0053 : state0041_0053.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0054 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,8,2)],[0,2,4,5,6,7],382697472⟩

private theorem verified0041_0054 : state0041_0054.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0055 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,2)],[0,2,4,5,6,7],377413632⟩

private theorem verified0041_0055 : state0041_0055.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0056 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,3,2)],[0,2,4,5,6,7],380178432⟩

private theorem verified0041_0056 : state0041_0056.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0057 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,5,2)],[0,2,4,5,6,7],377782272⟩

private theorem verified0041_0057 : state0041_0057.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0058 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,6,2)],[0,2,4,5,6,7],377782272⟩

private theorem verified0041_0058 : state0041_0058.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0059 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,1)],[0,1,2,4,5,6,7],267927552⟩

private def saved0041_0059 : PriceSearch.Saved ledger0041 ranks0041 :=
  PriceSearch.Saved.insert state0041_0041 verified0041_0041 (
    PriceSearch.Saved.insert state0041_0042 verified0041_0042 (
    PriceSearch.Saved.insert state0041_0043 verified0041_0043 (
    PriceSearch.Saved.insert state0041_0044 verified0041_0044 (
    PriceSearch.Saved.insert state0041_0045 verified0041_0045 (
    PriceSearch.Saved.insert state0041_0046 verified0041_0046 (
    PriceSearch.Saved.insert state0041_0047 verified0041_0047 (
    PriceSearch.Saved.insert state0041_0048 verified0041_0048 (
    PriceSearch.Saved.insert state0041_0049 verified0041_0049 (
    PriceSearch.Saved.insert state0041_0050 verified0041_0050 (
    PriceSearch.Saved.insert state0041_0051 verified0041_0051 (
    PriceSearch.Saved.insert state0041_0052 verified0041_0052 (
    PriceSearch.Saved.insert state0041_0053 verified0041_0053 (
    PriceSearch.Saved.insert state0041_0054 verified0041_0054 (
    PriceSearch.Saved.insert state0041_0055 verified0041_0055 (
    PriceSearch.Saved.insert state0041_0056 verified0041_0056 (
    PriceSearch.Saved.insert state0041_0057 verified0041_0057 (
    PriceSearch.Saved.insert state0041_0058 verified0041_0058 (
    PriceSearch.Saved.empty ledger0041 ranks0041))))))))))))))))))

private theorem verified0041_0059 : state0041_0059.Tested ledger0041 ranks0041 :=
  saved0041_0059.completes state0041_0059 (by decide +kernel)

private def state0041_0060 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,11)],[0,1,2,4,5,6,7],200220672⟩

private theorem verified0041_0060 : state0041_0060.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0061 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,2)],[0,1,2,4,5,6,7],206303232⟩

private theorem verified0041_0061 : state0041_0061.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0062 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,4)],[0,1,2,4,5,6,7],207962112⟩

private theorem verified0041_0062 : state0041_0062.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0063 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,9)],[0,1,2,4,5,6,7],204521472⟩

private theorem verified0041_0063 : state0041_0063.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0064 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,8)],[0,1,2,4,5,6,7],200466432⟩

private theorem verified0041_0064 : state0041_0064.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0065 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],197087232⟩

private theorem verified0041_0065 : state0041_0065.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0066 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,6)],[0,1,2,4,5,6,7],196902912⟩

private theorem verified0041_0066 : state0041_0066.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0067 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,3)],[0,1,2,4,5,6,7],207962112⟩

private theorem verified0041_0067 : state0041_0067.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0068 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,5)],[0,1,2,4,5,6,7],196902912⟩

private theorem verified0041_0068 : state0041_0068.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0069 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,7)],[0,1,2,4,5,6,7],185966592⟩

private theorem verified0041_0069 : state0041_0069.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0070 : PriceSearch.SearchPosition := ⟨7,11,[(3,3,1)],[0,1,2,4,5,6,7],154632192⟩

private theorem verified0041_0070 : state0041_0070.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0071 : PriceSearch.SearchPosition := ⟨7,12,[(3,11,1)],[0,1,2,4,5,6,7],155860992⟩

private theorem verified0041_0071 : state0041_0071.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0072 : PriceSearch.SearchPosition := ⟨7,11,[(3,9,1)],[0,1,2,4,5,6,7],151068672⟩

private theorem verified0041_0072 : state0041_0072.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0073 : PriceSearch.SearchPosition := ⟨7,11,[(3,4,1)],[0,1,2,4,5,6,7],154632192⟩

private theorem verified0041_0073 : state0041_0073.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0074 : PriceSearch.SearchPosition := ⟨7,11,[(3,8,1)],[0,1,2,4,5,6,7],149778432⟩

private theorem verified0041_0074 : state0041_0074.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0075 : PriceSearch.SearchPosition := ⟨7,11,[(3,7,1)],[0,1,2,4,5,6,7],144740352⟩

private theorem verified0041_0075 : state0041_0075.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0076 : PriceSearch.SearchPosition := ⟨7,11,[(3,5,1)],[0,1,2,4,5,6,7],144125952⟩

private theorem verified0041_0076 : state0041_0076.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0077 : PriceSearch.SearchPosition := ⟨7,11,[(3,6,1)],[0,1,2,4,5,6,7],144125952⟩

private theorem verified0041_0077 : state0041_0077.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0078 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,1)],[0,1,2,4,5,6,7],152727552⟩

private theorem verified0041_0078 : state0041_0078.Tested ledger0041 ranks0041 :=
  by decide +kernel

private def state0041_0079 : PriceSearch.SearchPosition := ledger0041.rootPosition

private def saved0041_0079 : PriceSearch.Saved ledger0041 ranks0041 :=
  PriceSearch.Saved.insert state0041_0059 verified0041_0059 (
    PriceSearch.Saved.insert state0041_0060 verified0041_0060 (
    PriceSearch.Saved.insert state0041_0061 verified0041_0061 (
    PriceSearch.Saved.insert state0041_0062 verified0041_0062 (
    PriceSearch.Saved.insert state0041_0063 verified0041_0063 (
    PriceSearch.Saved.insert state0041_0064 verified0041_0064 (
    PriceSearch.Saved.insert state0041_0065 verified0041_0065 (
    PriceSearch.Saved.insert state0041_0066 verified0041_0066 (
    PriceSearch.Saved.insert state0041_0067 verified0041_0067 (
    PriceSearch.Saved.insert state0041_0068 verified0041_0068 (
    PriceSearch.Saved.insert state0041_0069 verified0041_0069 (
    PriceSearch.Saved.insert state0041_0070 verified0041_0070 (
    PriceSearch.Saved.insert state0041_0071 verified0041_0071 (
    PriceSearch.Saved.insert state0041_0072 verified0041_0072 (
    PriceSearch.Saved.insert state0041_0073 verified0041_0073 (
    PriceSearch.Saved.insert state0041_0074 verified0041_0074 (
    PriceSearch.Saved.insert state0041_0075 verified0041_0075 (
    PriceSearch.Saved.insert state0041_0076 verified0041_0076 (
    PriceSearch.Saved.insert state0041_0077 verified0041_0077 (
    PriceSearch.Saved.insert state0041_0078 verified0041_0078 (
    PriceSearch.Saved.empty ledger0041 ranks0041))))))))))))))))))))

private theorem verified0041_0079 : state0041_0079.Tested ledger0041 ranks0041 :=
  saved0041_0079.completes state0041_0079 (by decide +kernel)

theorem covered0041 : ledger0041.Certificate :=
  ledger0041.certificate_search ranks0041 checkedHeader0041 verified0041_0079

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0037 : ledger0037.sortedSlot ranks0037 0=true :=
  by kernel_check_true

private theorem ordered_1_0037 : ledger0037.sortedSlot ranks0037 1=true :=
  by kernel_check_true

private theorem ordered_2_0037 : ledger0037.sortedSlot ranks0037 2=true :=
  by kernel_check_true

private theorem ordered_3_0037 : ledger0037.sortedSlot ranks0037 3=true :=
  by kernel_check_true

private theorem ordered_4_0037 : ledger0037.sortedSlot ranks0037 4=true :=
  by kernel_check_true

private theorem ordered_5_0037 : ledger0037.sortedSlot ranks0037 5=true :=
  by kernel_check_true

private theorem ordered_6_0037 : ledger0037.sortedSlot ranks0037 6=true :=
  by kernel_check_true

private theorem ordered_7_0037 : ledger0037.sortedSlot ranks0037 7=true :=
  by kernel_check_true

private theorem names_0_0037 : ledger0037.coveredSlot ranks0037 0=true :=
  by kernel_check_true

private theorem names_1_0037 : ledger0037.coveredSlot ranks0037 1=true :=
  by kernel_check_true

private theorem names_2_0037 : ledger0037.coveredSlot ranks0037 2=true :=
  by kernel_check_true

private theorem names_3_0037 : ledger0037.coveredSlot ranks0037 3=true :=
  by kernel_check_true

private theorem names_4_0037 : ledger0037.coveredSlot ranks0037 4=true :=
  by kernel_check_true

private theorem names_5_0037 : ledger0037.coveredSlot ranks0037 5=true :=
  by kernel_check_true

private theorem names_6_0037 : ledger0037.coveredSlot ranks0037 6=true :=
  by kernel_check_true

private theorem names_7_0037 : ledger0037.coveredSlot ranks0037 7=true :=
  by kernel_check_true

private theorem checkedSlots0037 : ledger0037.slotChecks ranks0037=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0037.sortedSlot ranks0037 u && ledger0037.coveredSlot ranks0037 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0037,names_0_0037⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0037,names_1_0037⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0037,names_2_0037⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0037,names_3_0037⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0037,names_4_0037⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0037,names_5_0037⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0037,names_6_0037⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0037,names_7_0037⟩)

theorem covered0037 : ledger0037.Certificate :=
  ledger0037.certificate_fixed ranks0037 checkedSlots0037 (by decide +kernel)

private theorem ordered_0_0038 : ledger0038.sortedSlot ranks0038 0=true :=
  by kernel_check_true

private theorem ordered_1_0038 : ledger0038.sortedSlot ranks0038 1=true :=
  by kernel_check_true

private theorem ordered_2_0038 : ledger0038.sortedSlot ranks0038 2=true :=
  by kernel_check_true

private theorem ordered_3_0038 : ledger0038.sortedSlot ranks0038 3=true :=
  by kernel_check_true

private theorem ordered_4_0038 : ledger0038.sortedSlot ranks0038 4=true :=
  by kernel_check_true

private theorem ordered_5_0038 : ledger0038.sortedSlot ranks0038 5=true :=
  by kernel_check_true

private theorem ordered_6_0038 : ledger0038.sortedSlot ranks0038 6=true :=
  by kernel_check_true

private theorem ordered_7_0038 : ledger0038.sortedSlot ranks0038 7=true :=
  by kernel_check_true

private theorem names_0_0038 : ledger0038.coveredSlot ranks0038 0=true :=
  by kernel_check_true

private theorem names_1_0038 : ledger0038.coveredSlot ranks0038 1=true :=
  by kernel_check_true

private theorem names_2_0038 : ledger0038.coveredSlot ranks0038 2=true :=
  by kernel_check_true

private theorem names_3_0038 : ledger0038.coveredSlot ranks0038 3=true :=
  by kernel_check_true

private theorem names_4_0038 : ledger0038.coveredSlot ranks0038 4=true :=
  by kernel_check_true

private theorem names_5_0038 : ledger0038.coveredSlot ranks0038 5=true :=
  by kernel_check_true

private theorem names_6_0038 : ledger0038.coveredSlot ranks0038 6=true :=
  by kernel_check_true

private theorem names_7_0038 : ledger0038.coveredSlot ranks0038 7=true :=
  by kernel_check_true

private theorem checkedSlots0038 : ledger0038.slotChecks ranks0038=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0038.sortedSlot ranks0038 u && ledger0038.coveredSlot ranks0038 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0038,names_0_0038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0038,names_1_0038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0038,names_2_0038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0038,names_3_0038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0038,names_4_0038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0038,names_5_0038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0038,names_6_0038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0038,names_7_0038⟩)

theorem covered0038 : ledger0038.Certificate :=
  ledger0038.certificate_fixed ranks0038 checkedSlots0038 (by decide +kernel)

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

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

end Levine.BookPair.PriceChecks
