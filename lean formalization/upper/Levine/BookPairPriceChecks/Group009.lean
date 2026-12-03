import Levine.BookPairPriceData.Part020
import Levine.BookPairPriceData.Part022
import Levine.BookPairPriceData.Part023
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part020
import Levine.BookPairPriceRankData.Part022
import Levine.BookPairPriceRankData.Part023
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0104 : ledger0104.sortedSlot ranks0104 0=true :=
  by decide +kernel

private theorem ordered_1_0104 : ledger0104.sortedSlot ranks0104 1=true :=
  by decide +kernel

private theorem ordered_2_0104 : ledger0104.sortedSlot ranks0104 2=true :=
  by decide +kernel

private theorem ordered_3_0104 : ledger0104.sortedSlot ranks0104 3=true :=
  by decide +kernel

private theorem ordered_4_0104 : ledger0104.sortedSlot ranks0104 4=true :=
  by decide +kernel

private theorem ordered_5_0104 : ledger0104.sortedSlot ranks0104 5=true :=
  by decide +kernel

private theorem ordered_6_0104 : ledger0104.sortedSlot ranks0104 6=true :=
  by decide +kernel

private theorem ordered_7_0104 : ledger0104.sortedSlot ranks0104 7=true :=
  by decide +kernel

private theorem names_0_0104 : ledger0104.coveredSlot ranks0104 0=true :=
  by decide +kernel

private theorem names_1_0104 : ledger0104.coveredSlot ranks0104 1=true :=
  by decide +kernel

private theorem names_2_0104 : ledger0104.coveredSlot ranks0104 2=true :=
  by decide +kernel

private theorem names_3_0104 : ledger0104.coveredSlot ranks0104 3=true :=
  by decide +kernel

private theorem names_4_0104 : ledger0104.coveredSlot ranks0104 4=true :=
  by decide +kernel

private theorem names_5_0104 : ledger0104.coveredSlot ranks0104 5=true :=
  by decide +kernel

private theorem names_6_0104 : ledger0104.coveredSlot ranks0104 6=true :=
  by decide +kernel

private theorem names_7_0104 : ledger0104.coveredSlot ranks0104 7=true :=
  by decide +kernel

private theorem checkedSlots0104 : ledger0104.slotChecks ranks0104=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0104.sortedSlot ranks0104 u && ledger0104.coveredSlot ranks0104 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0104,names_0_0104⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0104,names_1_0104⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0104,names_2_0104⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0104,names_3_0104⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0104,names_4_0104⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0104,names_5_0104⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0104,names_6_0104⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0104,names_7_0104⟩)

private theorem pairs0_0104 : (List.finRange 8).all (ledger0104.rawTestPair ranks0104 0)=true :=
  by decide +kernel

private theorem pairs1_0104 : (List.finRange 8).all (ledger0104.rawTestPair ranks0104 1)=true :=
  by decide +kernel

private theorem pairs2_0104 : (List.finRange 8).all (ledger0104.rawTestPair ranks0104 2)=true :=
  by decide +kernel

private theorem pairs3_0104 : (List.finRange 8).all (ledger0104.rawTestPair ranks0104 3)=true :=
  by decide +kernel

private theorem pairs4_0104 : (List.finRange 8).all (ledger0104.rawTestPair ranks0104 4)=true :=
  by decide +kernel

private theorem pairs5_0104 : (List.finRange 8).all (ledger0104.rawTestPair ranks0104 5)=true :=
  by decide +kernel

private theorem pairs6_0104 : (List.finRange 8).all (ledger0104.rawTestPair ranks0104 6)=true :=
  by decide +kernel

private theorem pairs7_0104 : (List.finRange 8).all (ledger0104.rawTestPair ranks0104 7)=true :=
  by decide +kernel

private theorem tail_0_0104 : ledger0104.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0104 : ledger0104.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0104 : ledger0104.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0104 : ledger0104.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0104 : ledger0104.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0104 : ledger0104.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0104 : ledger0104.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0104 : ledger0104.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0104 : ledger0104.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0104 : ledger0104.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0104 : ledger0104.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0104 : ledger0104.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0104 : ledger0104.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0104 : ledger0104.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0104 : ledger0104.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0104 : ledger0104.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0104 : ledger0104.searchHeader ranks0104=true :=
  ledger0104.header_of_parts ranks0104 checkedSlots0104
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0104.rawTestPair ranks0104 u)) pairs0_0104 pairs1_0104 pairs2_0104 pairs3_0104 pairs4_0104 pairs5_0104 pairs6_0104 pairs7_0104)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0104.tailWindow) tail_0_0104 tail_1_0104 tail_2_0104 tail_3_0104 tail_4_0104 tail_5_0104 tail_6_0104 tail_7_0104 tail_8_0104 tail_9_0104 tail_10_0104 tail_11_0104 tail_12_0104 tail_13_0104 tail_14_0104 tail_15_0104)

theorem covered0104 : ledger0104.Certificate :=
  ledger0104.certificate_search ranks0104 checkedHeader0104 (by decide +kernel)

private theorem ordered_0_0102 : ledger0102.sortedSlot ranks0102 0=true :=
  by decide +kernel

private theorem ordered_1_0102 : ledger0102.sortedSlot ranks0102 1=true :=
  by decide +kernel

private theorem ordered_2_0102 : ledger0102.sortedSlot ranks0102 2=true :=
  by decide +kernel

private theorem ordered_3_0102 : ledger0102.sortedSlot ranks0102 3=true :=
  by decide +kernel

private theorem ordered_4_0102 : ledger0102.sortedSlot ranks0102 4=true :=
  by decide +kernel

private theorem ordered_5_0102 : ledger0102.sortedSlot ranks0102 5=true :=
  by decide +kernel

private theorem ordered_6_0102 : ledger0102.sortedSlot ranks0102 6=true :=
  by decide +kernel

private theorem ordered_7_0102 : ledger0102.sortedSlot ranks0102 7=true :=
  by decide +kernel

private theorem names_0_0102 : ledger0102.coveredSlot ranks0102 0=true :=
  by decide +kernel

private theorem names_1_0102 : ledger0102.coveredSlot ranks0102 1=true :=
  by decide +kernel

private theorem names_2_0102 : ledger0102.coveredSlot ranks0102 2=true :=
  by decide +kernel

private theorem names_3_0102 : ledger0102.coveredSlot ranks0102 3=true :=
  by decide +kernel

private theorem names_4_0102 : ledger0102.coveredSlot ranks0102 4=true :=
  by decide +kernel

private theorem names_5_0102 : ledger0102.coveredSlot ranks0102 5=true :=
  by decide +kernel

private theorem names_6_0102 : ledger0102.coveredSlot ranks0102 6=true :=
  by decide +kernel

private theorem names_7_0102 : ledger0102.coveredSlot ranks0102 7=true :=
  by decide +kernel

private theorem checkedSlots0102 : ledger0102.slotChecks ranks0102=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0102.sortedSlot ranks0102 u && ledger0102.coveredSlot ranks0102 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0102,names_0_0102⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0102,names_1_0102⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0102,names_2_0102⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0102,names_3_0102⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0102,names_4_0102⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0102,names_5_0102⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0102,names_6_0102⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0102,names_7_0102⟩)

private theorem pair0_1_0102 : ledger0102.rawTestPair ranks0102 0 1=true :=
  by decide +kernel

private theorem pair0_2_0102 : ledger0102.rawTestPair ranks0102 0 2=true :=
  by decide +kernel

private theorem pair0_3_0102 : ledger0102.rawTestPair ranks0102 0 3=true :=
  by decide +kernel

private theorem pair0_4_0102 : ledger0102.rawTestPair ranks0102 0 4=true :=
  by decide +kernel

private theorem pair0_5_0102 : ledger0102.rawTestPair ranks0102 0 5=true :=
  by decide +kernel

private theorem pair0_6_0102 : ledger0102.rawTestPair ranks0102 0 6=true :=
  by decide +kernel

private theorem pair0_7_0102 : ledger0102.rawTestPair ranks0102 0 7=true :=
  by decide +kernel

private theorem pairs0_0102 : (List.finRange 8).all (ledger0102.rawTestPair ranks0102 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0102.rawTestPair ranks0102 0)
    (by decide +kernel) pair0_1_0102 pair0_2_0102 pair0_3_0102 pair0_4_0102 pair0_5_0102 pair0_6_0102 pair0_7_0102

private theorem pairs1_0102 : (List.finRange 8).all (ledger0102.rawTestPair ranks0102 1)=true :=
  by decide +kernel

private theorem pairs2_0102 : (List.finRange 8).all (ledger0102.rawTestPair ranks0102 2)=true :=
  by decide +kernel

private theorem pairs3_0102 : (List.finRange 8).all (ledger0102.rawTestPair ranks0102 3)=true :=
  by decide +kernel

private theorem pairs4_0102 : (List.finRange 8).all (ledger0102.rawTestPair ranks0102 4)=true :=
  by decide +kernel

private theorem pairs5_0102 : (List.finRange 8).all (ledger0102.rawTestPair ranks0102 5)=true :=
  by decide +kernel

private theorem pairs6_0102 : (List.finRange 8).all (ledger0102.rawTestPair ranks0102 6)=true :=
  by decide +kernel

private theorem pairs7_0102 : (List.finRange 8).all (ledger0102.rawTestPair ranks0102 7)=true :=
  by decide +kernel

private theorem tail_0_0102 : ledger0102.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0102 : ledger0102.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0102 : ledger0102.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0102 : ledger0102.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0102 : ledger0102.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0102 : ledger0102.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0102 : ledger0102.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0102 : ledger0102.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0102 : ledger0102.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0102 : ledger0102.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0102 : ledger0102.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0102 : ledger0102.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0102 : ledger0102.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0102 : ledger0102.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0102 : ledger0102.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0102 : ledger0102.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0102 : ledger0102.searchHeader ranks0102=true :=
  ledger0102.header_of_parts ranks0102 checkedSlots0102
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0102.rawTestPair ranks0102 u)) pairs0_0102 pairs1_0102 pairs2_0102 pairs3_0102 pairs4_0102 pairs5_0102 pairs6_0102 pairs7_0102)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0102.tailWindow) tail_0_0102 tail_1_0102 tail_2_0102 tail_3_0102 tail_4_0102 tail_5_0102 tail_6_0102 tail_7_0102 tail_8_0102 tail_9_0102 tail_10_0102 tail_11_0102 tail_12_0102 tail_13_0102 tail_14_0102 tail_15_0102)

theorem covered0102 : ledger0102.Certificate :=
  ledger0102.certificate_search ranks0102 checkedHeader0102 (by decide +kernel)

private theorem ordered_0_0100 : ledger0100.sortedSlot ranks0100 0=true :=
  by decide +kernel

private theorem ordered_1_0100 : ledger0100.sortedSlot ranks0100 1=true :=
  by decide +kernel

private theorem ordered_2_0100 : ledger0100.sortedSlot ranks0100 2=true :=
  by decide +kernel

private theorem ordered_3_0100 : ledger0100.sortedSlot ranks0100 3=true :=
  by decide +kernel

private theorem ordered_4_0100 : ledger0100.sortedSlot ranks0100 4=true :=
  by decide +kernel

private theorem ordered_5_0100 : ledger0100.sortedSlot ranks0100 5=true :=
  by decide +kernel

private theorem ordered_6_0100 : ledger0100.sortedSlot ranks0100 6=true :=
  by decide +kernel

private theorem ordered_7_0100 : ledger0100.sortedSlot ranks0100 7=true :=
  by decide +kernel

private theorem names_0_0100 : ledger0100.coveredSlot ranks0100 0=true :=
  by decide +kernel

private theorem names_1_0100 : ledger0100.coveredSlot ranks0100 1=true :=
  by decide +kernel

private theorem names_2_0100 : ledger0100.coveredSlot ranks0100 2=true :=
  by decide +kernel

private theorem names_3_0100 : ledger0100.coveredSlot ranks0100 3=true :=
  by decide +kernel

private theorem names_4_0100 : ledger0100.coveredSlot ranks0100 4=true :=
  by decide +kernel

private theorem names_5_0100 : ledger0100.coveredSlot ranks0100 5=true :=
  by decide +kernel

private theorem names_6_0100 : ledger0100.coveredSlot ranks0100 6=true :=
  by decide +kernel

private theorem names_7_0100 : ledger0100.coveredSlot ranks0100 7=true :=
  by decide +kernel

private theorem checkedSlots0100 : ledger0100.slotChecks ranks0100=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0100.sortedSlot ranks0100 u && ledger0100.coveredSlot ranks0100 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0100,names_0_0100⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0100,names_1_0100⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0100,names_2_0100⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0100,names_3_0100⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0100,names_4_0100⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0100,names_5_0100⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0100,names_6_0100⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0100,names_7_0100⟩)

private theorem pair0_2_0100 : ledger0100.rawTestPair ranks0100 0 2=true :=
  by decide +kernel

private theorem pairs0_0100 : (List.finRange 8).all (ledger0100.rawTestPair ranks0100 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0100.rawTestPair ranks0100 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0100 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0100 : (List.finRange 8).all (ledger0100.rawTestPair ranks0100 1)=true :=
  by decide +kernel

private theorem pairs2_0100 : (List.finRange 8).all (ledger0100.rawTestPair ranks0100 2)=true :=
  by decide +kernel

private theorem pairs3_0100 : (List.finRange 8).all (ledger0100.rawTestPair ranks0100 3)=true :=
  by decide +kernel

private theorem pairs4_0100 : (List.finRange 8).all (ledger0100.rawTestPair ranks0100 4)=true :=
  by decide +kernel

private theorem pairs5_0100 : (List.finRange 8).all (ledger0100.rawTestPair ranks0100 5)=true :=
  by decide +kernel

private theorem pairs6_0100 : (List.finRange 8).all (ledger0100.rawTestPair ranks0100 6)=true :=
  by decide +kernel

private theorem pairs7_0100 : (List.finRange 8).all (ledger0100.rawTestPair ranks0100 7)=true :=
  by decide +kernel

private theorem tail_0_0100 : ledger0100.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0100 : ledger0100.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0100 : ledger0100.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0100 : ledger0100.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0100 : ledger0100.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0100 : ledger0100.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0100 : ledger0100.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0100 : ledger0100.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0100 : ledger0100.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0100 : ledger0100.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0100 : ledger0100.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0100 : ledger0100.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0100 : ledger0100.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0100 : ledger0100.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0100 : ledger0100.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0100 : ledger0100.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0100 : ledger0100.searchHeader ranks0100=true :=
  ledger0100.header_of_parts ranks0100 checkedSlots0100
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0100.rawTestPair ranks0100 u)) pairs0_0100 pairs1_0100 pairs2_0100 pairs3_0100 pairs4_0100 pairs5_0100 pairs6_0100 pairs7_0100)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0100.tailWindow) tail_0_0100 tail_1_0100 tail_2_0100 tail_3_0100 tail_4_0100 tail_5_0100 tail_6_0100 tail_7_0100 tail_8_0100 tail_9_0100 tail_10_0100 tail_11_0100 tail_12_0100 tail_13_0100 tail_14_0100 tail_15_0100)

private def state0100_0000 : PriceSearch.SearchPosition := ledger0100.rootPosition

private theorem verified0100_0000 : state0100_0000.Tested ledger0100 ranks0100 :=
  by decide +kernel

theorem covered0100 : ledger0100.Certificate :=
  ledger0100.certificate_search ranks0100 checkedHeader0100 verified0100_0000

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0099 : ledger0099.sortedSlot ranks0099 0=true :=
  by decide +kernel

private theorem ordered_1_0099 : ledger0099.sortedSlot ranks0099 1=true :=
  by decide +kernel

private theorem ordered_2_0099 : ledger0099.sortedSlot ranks0099 2=true :=
  by decide +kernel

private theorem ordered_3_0099 : ledger0099.sortedSlot ranks0099 3=true :=
  by decide +kernel

private theorem ordered_4_0099 : ledger0099.sortedSlot ranks0099 4=true :=
  by decide +kernel

private theorem ordered_5_0099 : ledger0099.sortedSlot ranks0099 5=true :=
  by decide +kernel

private theorem ordered_6_0099 : ledger0099.sortedSlot ranks0099 6=true :=
  by decide +kernel

private theorem ordered_7_0099 : ledger0099.sortedSlot ranks0099 7=true :=
  by decide +kernel

private theorem names_0_0099 : ledger0099.coveredSlot ranks0099 0=true :=
  by decide +kernel

private theorem names_1_0099 : ledger0099.coveredSlot ranks0099 1=true :=
  by decide +kernel

private theorem names_2_0099 : ledger0099.coveredSlot ranks0099 2=true :=
  by decide +kernel

private theorem names_3_0099 : ledger0099.coveredSlot ranks0099 3=true :=
  by decide +kernel

private theorem names_4_0099 : ledger0099.coveredSlot ranks0099 4=true :=
  by decide +kernel

private theorem names_5_0099 : ledger0099.coveredSlot ranks0099 5=true :=
  by decide +kernel

private theorem names_6_0099 : ledger0099.coveredSlot ranks0099 6=true :=
  by decide +kernel

private theorem names_7_0099 : ledger0099.coveredSlot ranks0099 7=true :=
  by decide +kernel

private theorem checkedSlots0099 : ledger0099.slotChecks ranks0099=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0099.sortedSlot ranks0099 u && ledger0099.coveredSlot ranks0099 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0099,names_0_0099⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0099,names_1_0099⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0099,names_2_0099⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0099,names_3_0099⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0099,names_4_0099⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0099,names_5_0099⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0099,names_6_0099⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0099,names_7_0099⟩)

private theorem pair0_1_0099 : ledger0099.rawTestPair ranks0099 0 1=true :=
  by decide +kernel

private theorem pair0_2_0099 : ledger0099.rawTestPair ranks0099 0 2=true :=
  by decide +kernel

private theorem pair0_3_0099 : ledger0099.rawTestPair ranks0099 0 3=true :=
  by decide +kernel

private theorem pair0_4_0099 : ledger0099.rawTestPair ranks0099 0 4=true :=
  by decide +kernel

private theorem pair0_5_0099 : ledger0099.rawTestPair ranks0099 0 5=true :=
  by decide +kernel

private theorem pair0_6_0099 : ledger0099.rawTestPair ranks0099 0 6=true :=
  by decide +kernel

private theorem pair0_7_0099 : ledger0099.rawTestPair ranks0099 0 7=true :=
  by decide +kernel

private theorem pairs0_0099 : (List.finRange 8).all (ledger0099.rawTestPair ranks0099 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0099.rawTestPair ranks0099 0)
    (by decide +kernel) pair0_1_0099 pair0_2_0099 pair0_3_0099 pair0_4_0099 pair0_5_0099 pair0_6_0099 pair0_7_0099

private theorem pairs1_0099 : (List.finRange 8).all (ledger0099.rawTestPair ranks0099 1)=true :=
  by decide +kernel

private theorem pairs2_0099 : (List.finRange 8).all (ledger0099.rawTestPair ranks0099 2)=true :=
  by decide +kernel

private theorem pairs3_0099 : (List.finRange 8).all (ledger0099.rawTestPair ranks0099 3)=true :=
  by decide +kernel

private theorem pairs4_0099 : (List.finRange 8).all (ledger0099.rawTestPair ranks0099 4)=true :=
  by decide +kernel

private theorem pairs5_0099 : (List.finRange 8).all (ledger0099.rawTestPair ranks0099 5)=true :=
  by decide +kernel

private theorem pairs6_0099 : (List.finRange 8).all (ledger0099.rawTestPair ranks0099 6)=true :=
  by decide +kernel

private theorem pairs7_0099 : (List.finRange 8).all (ledger0099.rawTestPair ranks0099 7)=true :=
  by decide +kernel

private theorem tail_0_0099 : ledger0099.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0099 : ledger0099.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0099 : ledger0099.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0099 : ledger0099.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0099 : ledger0099.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0099 : ledger0099.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0099 : ledger0099.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0099 : ledger0099.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0099 : ledger0099.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0099 : ledger0099.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0099 : ledger0099.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0099 : ledger0099.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0099 : ledger0099.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0099 : ledger0099.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0099 : ledger0099.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0099 : ledger0099.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0099 : ledger0099.searchHeader ranks0099=true :=
  ledger0099.header_of_parts ranks0099 checkedSlots0099
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0099.rawTestPair ranks0099 u)) pairs0_0099 pairs1_0099 pairs2_0099 pairs3_0099 pairs4_0099 pairs5_0099 pairs6_0099 pairs7_0099)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0099.tailWindow) tail_0_0099 tail_1_0099 tail_2_0099 tail_3_0099 tail_4_0099 tail_5_0099 tail_6_0099 tail_7_0099 tail_8_0099 tail_9_0099 tail_10_0099 tail_11_0099 tail_12_0099 tail_13_0099 tail_14_0099 tail_15_0099)

private def state0099_0000 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(7,0,3),(4,1,3),(6,1,4),(5,0,4),(1,0,2)],[0,2],1370456064⟩

private theorem verified0099_0000 : state0099_0000.Tested ledger0099 ranks0099 :=
  by decide +kernel

private def state0099_0001 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(7,0,3),(4,1,3),(6,1,4),(5,0,4)],[0,1,2],1167212544⟩

private def saved0099_0001 : PriceSearch.Saved ledger0099 ranks0099 :=
  PriceSearch.Saved.insert state0099_0000 verified0099_0000 (
    PriceSearch.Saved.empty ledger0099 ranks0099)

private theorem verified0099_0001 : state0099_0001.Tested ledger0099 ranks0099 :=
  saved0099_0001.completes state0099_0001 (by decide +kernel)

private def state0099_0002 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(7,0,3),(4,1,3),(6,1,4)],[0,1,2,5],942587904⟩

private def saved0099_0002 : PriceSearch.Saved ledger0099 ranks0099 :=
  PriceSearch.Saved.insert state0099_0001 verified0099_0001 (
    PriceSearch.Saved.empty ledger0099 ranks0099)

private theorem verified0099_0002 : state0099_0002.Tested ledger0099 ranks0099 :=
  saved0099_0002.completes state0099_0002 (by decide +kernel)

private def state0099_0003 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(7,0,3),(4,1,3),(6,1,10)],[0,1,2,5],882991104⟩

private theorem verified0099_0003 : state0099_0003.Tested ledger0099 ranks0099 :=
  by decide +kernel

private def state0099_0004 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(7,0,3),(4,1,3),(6,1,8)],[0,1,2,5],882008064⟩

private theorem verified0099_0004 : state0099_0004.Tested ledger0099 ranks0099 :=
  by decide +kernel

private def state0099_0005 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(7,0,3),(4,1,3),(6,1,9)],[0,1,2,5],878321664⟩

private theorem verified0099_0005 : state0099_0005.Tested ledger0099 ranks0099 :=
  by decide +kernel

private def state0099_0006 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(7,0,3),(4,1,3)],[0,1,2,5,6],719929344⟩

private def saved0099_0006 : PriceSearch.Saved ledger0099 ranks0099 :=
  PriceSearch.Saved.insert state0099_0002 verified0099_0002 (
    PriceSearch.Saved.insert state0099_0003 verified0099_0003 (
    PriceSearch.Saved.insert state0099_0004 verified0099_0004 (
    PriceSearch.Saved.insert state0099_0005 verified0099_0005 (
    PriceSearch.Saved.empty ledger0099 ranks0099))))

private theorem verified0099_0006 : state0099_0006.Tested ledger0099 ranks0099 :=
  saved0099_0006.completes state0099_0006 (by decide +kernel)

private def state0099_0007 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(7,0,3),(4,1,10)],[0,1,2,5,6],656338944⟩

private theorem verified0099_0007 : state0099_0007.Tested ledger0099 ranks0099 :=
  by decide +kernel

private def state0099_0008 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(7,0,3),(4,1,9)],[0,1,2,5,6],654188544⟩

private theorem verified0099_0008 : state0099_0008.Tested ledger0099 ranks0099 :=
  by decide +kernel

private def state0099_0009 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(7,0,3),(4,1,4)],[0,1,2,5,6],666451968⟩

private theorem verified0099_0009 : state0099_0009.Tested ledger0099 ranks0099 :=
  by decide +kernel

private def state0099_0010 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(7,0,3),(4,1,7)],[0,1,2,5,6],652836864⟩

private theorem verified0099_0010 : state0099_0010.Tested ledger0099 ranks0099 :=
  by decide +kernel

private def state0099_0011 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(7,0,3),(4,1,6)],[0,1,2,5,6],645869568⟩

private theorem verified0099_0011 : state0099_0011.Tested ledger0099 ranks0099 :=
  by decide +kernel

private def state0099_0012 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(7,0,3)],[0,1,2,4,5,6],488865792⟩

private def saved0099_0012 : PriceSearch.Saved ledger0099 ranks0099 :=
  PriceSearch.Saved.insert state0099_0006 verified0099_0006 (
    PriceSearch.Saved.insert state0099_0007 verified0099_0007 (
    PriceSearch.Saved.insert state0099_0008 verified0099_0008 (
    PriceSearch.Saved.insert state0099_0009 verified0099_0009 (
    PriceSearch.Saved.insert state0099_0010 verified0099_0010 (
    PriceSearch.Saved.insert state0099_0011 verified0099_0011 (
    PriceSearch.Saved.empty ledger0099 ranks0099))))))

private theorem verified0099_0012 : state0099_0012.Tested ledger0099 ranks0099 :=
  saved0099_0012.completes state0099_0012 (by decide +kernel)

private def state0099_0013 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(7,0,10)],[0,1,2,4,5,6],438571008⟩

private theorem verified0099_0013 : state0099_0013.Tested ledger0099 ranks0099 :=
  by decide +kernel

private def state0099_0014 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(7,0,4)],[0,1,2,4,5,6],448561152⟩

private theorem verified0099_0014 : state0099_0014.Tested ledger0099 ranks0099 :=
  by decide +kernel

private def state0099_0015 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(7,0,2)],[0,1,2,4,5,6],441888768⟩

private theorem verified0099_0015 : state0099_0015.Tested ledger0099 ranks0099 :=
  by decide +kernel

private def state0099_0016 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(7,0,7)],[0,1,2,4,5,6],435222528⟩

private theorem verified0099_0016 : state0099_0016.Tested ledger0099 ranks0099 :=
  by decide +kernel

private def state0099_0017 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(7,0,9)],[0,1,2,4,5,6],436635648⟩

private theorem verified0099_0017 : state0099_0017.Tested ledger0099 ranks0099 :=
  by decide +kernel

private def state0099_0018 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(7,0,6)],[0,1,2,4,5,6],431781888⟩

private theorem verified0099_0018 : state0099_0018.Tested ledger0099 ranks0099 :=
  by decide +kernel

private def state0099_0019 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(7,0,1)],[0,1,2,4,5,6],422350848⟩

private theorem verified0099_0019 : state0099_0019.Tested ledger0099 ranks0099 :=
  by decide +kernel

private def state0099_0020 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],261906432⟩

private def saved0099_0020 : PriceSearch.Saved ledger0099 ranks0099 :=
  PriceSearch.Saved.insert state0099_0012 verified0099_0012 (
    PriceSearch.Saved.insert state0099_0013 verified0099_0013 (
    PriceSearch.Saved.insert state0099_0014 verified0099_0014 (
    PriceSearch.Saved.insert state0099_0015 verified0099_0015 (
    PriceSearch.Saved.insert state0099_0016 verified0099_0016 (
    PriceSearch.Saved.insert state0099_0017 verified0099_0017 (
    PriceSearch.Saved.insert state0099_0018 verified0099_0018 (
    PriceSearch.Saved.insert state0099_0019 verified0099_0019 (
    PriceSearch.Saved.empty ledger0099 ranks0099))))))))

private theorem verified0099_0020 : state0099_0020.Tested ledger0099 ranks0099 :=
  saved0099_0020.completes state0099_0020 (by decide +kernel)

private def state0099_0021 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,3)],[0,1,2,4,5,6,7],201326592⟩

private theorem verified0099_0021 : state0099_0021.Tested ledger0099 ranks0099 :=
  by decide +kernel

private def state0099_0022 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,4)],[0,1,2,4,5,6,7],203046912⟩

private theorem verified0099_0022 : state0099_0022.Tested ledger0099 ranks0099 :=
  by decide +kernel

private def state0099_0023 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],197025792⟩

private theorem verified0099_0023 : state0099_0023.Tested ledger0099 ranks0099 :=
  by decide +kernel

private def state0099_0024 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,8)],[0,1,2,4,5,6,7],197025792⟩

private theorem verified0099_0024 : state0099_0024.Tested ledger0099 ranks0099 :=
  by decide +kernel

private def state0099_0025 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,2)],[0,1,2,4,5,6,7],211034112⟩

private theorem verified0099_0025 : state0099_0025.Tested ledger0099 ranks0099 :=
  by decide +kernel

private def state0099_0026 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,5)],[0,1,2,4,5,6,7],198008832⟩

private theorem verified0099_0026 : state0099_0026.Tested ledger0099 ranks0099 :=
  by decide +kernel

private def state0099_0027 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,6)],[0,1,2,4,5,6,7],181788672⟩

private theorem verified0099_0027 : state0099_0027.Tested ledger0099 ranks0099 :=
  by decide +kernel

private def state0099_0028 : PriceSearch.SearchPosition := ledger0099.rootPosition

private def saved0099_0028 : PriceSearch.Saved ledger0099 ranks0099 :=
  PriceSearch.Saved.insert state0099_0020 verified0099_0020 (
    PriceSearch.Saved.insert state0099_0021 verified0099_0021 (
    PriceSearch.Saved.insert state0099_0022 verified0099_0022 (
    PriceSearch.Saved.insert state0099_0023 verified0099_0023 (
    PriceSearch.Saved.insert state0099_0024 verified0099_0024 (
    PriceSearch.Saved.insert state0099_0025 verified0099_0025 (
    PriceSearch.Saved.insert state0099_0026 verified0099_0026 (
    PriceSearch.Saved.insert state0099_0027 verified0099_0027 (
    PriceSearch.Saved.empty ledger0099 ranks0099))))))))

private theorem verified0099_0028 : state0099_0028.Tested ledger0099 ranks0099 :=
  saved0099_0028.completes state0099_0028 (by decide +kernel)

theorem covered0099 : ledger0099.Certificate :=
  ledger0099.certificate_search ranks0099 checkedHeader0099 verified0099_0028

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0098_0000 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1578074112⟩

theorem verified0098_0000 : state0098_0000.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0001 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,9)],[0],1539858432⟩

theorem verified0098_0001 : state0098_0001.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0002 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,8)],[0],1537769472⟩

theorem verified0098_0002 : state0098_0002.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0003 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3)],[0,6],1390313472⟩

private def saved0098_0003 : PriceSearch.Saved ledger0098 ranks0098 :=
  PriceSearch.Saved.insert state0098_0000 verified0098_0000 (
    PriceSearch.Saved.insert state0098_0001 verified0098_0001 (
    PriceSearch.Saved.insert state0098_0002 verified0098_0002 (
    PriceSearch.Saved.empty ledger0098 ranks0098)))

theorem verified0098_0003 : state0098_0003.Tested ledger0098 ranks0098 :=
  saved0098_0003.completes state0098_0003 (by decide +kernel)

def state0098_0004 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,9)],[0,6],1329057792⟩

theorem verified0098_0004 : state0098_0004.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0005 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,7)],[0,6],1326538752⟩

theorem verified0098_0005 : state0098_0005.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0006 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,6)],[0,6],1323098112⟩

theorem verified0098_0006 : state0098_0006.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0007 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,5)],[0,6],1322237952⟩

theorem verified0098_0007 : state0098_0007.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0008 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1172692992⟩

private def saved0098_0008 : PriceSearch.Saved ledger0098 ranks0098 :=
  PriceSearch.Saved.insert state0098_0003 verified0098_0003 (
    PriceSearch.Saved.insert state0098_0004 verified0098_0004 (
    PriceSearch.Saved.insert state0098_0005 verified0098_0005 (
    PriceSearch.Saved.insert state0098_0006 verified0098_0006 (
    PriceSearch.Saved.insert state0098_0007 verified0098_0007 (
    PriceSearch.Saved.empty ledger0098 ranks0098)))))

theorem verified0098_0008 : state0098_0008.Tested ledger0098 ranks0098 :=
  saved0098_0008.completes state0098_0008 (by decide +kernel)

def state0098_0009 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9)],[0,6,7],1133309952⟩

theorem verified0098_0009 : state0098_0009.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0010 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8)],[0,6,7],1129893888⟩

theorem verified0098_0010 : state0098_0010.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0011 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6)],[0,6,7],1129218048⟩

theorem verified0098_0011 : state0098_0011.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0012 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5)],[0,6,7],1126576128⟩

theorem verified0098_0012 : state0098_0012.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0013 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7)],[0,6,7],1122705408⟩

theorem verified0098_0013 : state0098_0013.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0014 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3)],[0,6,7],1123663872⟩

theorem verified0098_0014 : state0098_0014.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0015 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,1)],[0,6,7],1122336768⟩

theorem verified0098_0015 : state0098_0015.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0016 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2)],[0,6,7],1105231872⟩

theorem verified0098_0016 : state0098_0016.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0017 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,9,4)],[0,6,7],1074266112⟩

theorem verified0098_0017 : state0098_0017.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0018 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(6,1,4)],[0,5,7],1134170112⟩

theorem verified0098_0018 : state0098_0018.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0019 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(6,1,4)],[0,5,7],1131528192⟩

theorem verified0098_0019 : state0098_0019.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0020 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4)],[0,6,7],1129893888⟩

theorem verified0098_0020 : state0098_0020.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0021 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4)],[0,6,7],1125285888⟩

theorem verified0098_0021 : state0098_0021.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0022 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9)],[0,5,6,7],919560192⟩

private def saved0098_0022 : PriceSearch.Saved ledger0098 ranks0098 :=
  PriceSearch.Saved.insert state0098_0018 verified0098_0018 (
    PriceSearch.Saved.empty ledger0098 ranks0098)

theorem verified0098_0022 : state0098_0022.Tested ledger0098 ranks0098 :=
  saved0098_0022.completes state0098_0022 (by decide +kernel)

def state0098_0023 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],974610432⟩

private def saved0098_0023 : PriceSearch.Saved ledger0098 ranks0098 :=
  PriceSearch.Saved.insert state0098_0008 verified0098_0008 (
    PriceSearch.Saved.insert state0098_0009 verified0098_0009 (
    PriceSearch.Saved.insert state0098_0010 verified0098_0010 (
    PriceSearch.Saved.insert state0098_0011 verified0098_0011 (
    PriceSearch.Saved.insert state0098_0012 verified0098_0012 (
    PriceSearch.Saved.insert state0098_0013 verified0098_0013 (
    PriceSearch.Saved.insert state0098_0014 verified0098_0014 (
    PriceSearch.Saved.insert state0098_0015 verified0098_0015 (
    PriceSearch.Saved.insert state0098_0016 verified0098_0016 (
    PriceSearch.Saved.insert state0098_0017 verified0098_0017 (
    PriceSearch.Saved.empty ledger0098 ranks0098))))))))))

theorem verified0098_0023 : state0098_0023.Tested ledger0098 ranks0098 :=
  saved0098_0023.completes state0098_0023 (by decide +kernel)

def state0098_0024 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],909238272⟩

theorem verified0098_0024 : state0098_0024.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0025 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,0)],[0,5,6,7],909385728⟩

theorem verified0098_0025 : state0098_0025.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0026 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,6)],[0,5,6,7],917225472⟩

private def saved0098_0026 : PriceSearch.Saved ledger0098 ranks0098 :=
  PriceSearch.Saved.insert state0098_0019 verified0098_0019 (
    PriceSearch.Saved.empty ledger0098 ranks0098)

theorem verified0098_0026 : state0098_0026.Tested ledger0098 ranks0098 :=
  saved0098_0026.completes state0098_0026 (by decide +kernel)

def state0098_0027 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,7)],[0,5,6,7],916365312⟩

private def saved0098_0027 : PriceSearch.Saved ledger0098 ranks0098 :=
  PriceSearch.Saved.insert state0098_0020 verified0098_0020 (
    PriceSearch.Saved.empty ledger0098 ranks0098)

theorem verified0098_0027 : state0098_0027.Tested ledger0098 ranks0098 :=
  saved0098_0027.completes state0098_0027 (by decide +kernel)

def state0098_0028 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,4)],[0,5,6,7],910712832⟩

theorem verified0098_0028 : state0098_0028.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0029 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,2)],[0,5,6,7],911572992⟩

theorem verified0098_0029 : state0098_0029.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0030 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,5)],[0,5,6,7],908341248⟩

private def saved0098_0030 : PriceSearch.Saved ledger0098 ranks0098 :=
  PriceSearch.Saved.insert state0098_0021 verified0098_0021 (
    PriceSearch.Saved.empty ledger0098 ranks0098)

theorem verified0098_0030 : state0098_0030.Tested ledger0098 ranks0098 :=
  saved0098_0030.completes state0098_0030 (by decide +kernel)

def state0098_0031 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,3)],[0,5,6,7],868380672⟩

theorem verified0098_0031 : state0098_0031.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0032 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,2,3)],[0,5,6,7],862789632⟩

theorem verified0098_0032 : state0098_0032.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0033 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,3)],[0,5,6,7],859348992⟩

theorem verified0098_0033 : state0098_0033.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0034 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,7,3)],[0,5,6,7],863649792⟩

theorem verified0098_0034 : state0098_0034.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0035 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,6,3)],[0,5,6,7],862543872⟩

theorem verified0098_0035 : state0098_0035.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0036 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,8,3)],[0,5,6,7],862789632⟩

theorem verified0098_0036 : state0098_0036.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0037 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,5,3)],[0,5,6,7],858243072⟩

theorem verified0098_0037 : state0098_0037.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0038 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,0,3)],[0,5,6,7],849641472⟩

theorem verified0098_0038 : state0098_0038.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0039 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,0)],[0,5,6,7],810528768⟩

theorem verified0098_0039 : state0098_0039.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0040 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,6)],[0,5,6,7],806903808⟩

theorem verified0098_0040 : state0098_0040.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0041 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,8,9)],[0,5,6,7],806449152⟩

theorem verified0098_0041 : state0098_0041.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0042 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,9,10)],[0,5,6,7],803960832⟩

theorem verified0098_0042 : state0098_0042.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0043 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,2)],[0,5,6,7],806535168⟩

theorem verified0098_0043 : state0098_0043.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0044 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,4,9)],[0,5,6,7],809029632⟩

theorem verified0098_0044 : state0098_0044.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0045 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,5)],[0,5,6,7],804630528⟩

theorem verified0098_0045 : state0098_0045.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0046 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,8,6)],[0,5,6,7],810319872⟩

theorem verified0098_0046 : state0098_0046.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0047 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,7)],[0,5,6,7],805828608⟩

theorem verified0098_0047 : state0098_0047.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0048 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,5,9)],[0,5,6,7],802394112⟩

theorem verified0098_0048 : state0098_0048.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0049 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,2)],[0,5,6,7],814891008⟩

theorem verified0098_0049 : state0098_0049.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0050 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,5)],[0,5,6,7],807456768⟩

theorem verified0098_0050 : state0098_0050.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0051 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,6)],[0,5,6,7],809730048⟩

theorem verified0098_0051 : state0098_0051.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0052 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,2,6)],[0,5,6,7],803192832⟩

theorem verified0098_0052 : state0098_0052.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0053 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,8,5)],[0,5,6,7],803561472⟩

theorem verified0098_0053 : state0098_0053.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0054 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,2,9)],[0,5,6,7],800980992⟩

theorem verified0098_0054 : state0098_0054.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0055 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,8,0)],[0,5,6,7],805773312⟩

theorem verified0098_0055 : state0098_0055.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0056 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,6,2)],[0,5,6,7],802209792⟩

theorem verified0098_0056 : state0098_0056.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0057 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,8)],[0,5,6,7],800421888⟩

theorem verified0098_0057 : state0098_0057.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0058 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,7,9)],[0,5,6,7],801472512⟩

theorem verified0098_0058 : state0098_0058.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0059 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,7,0)],[0,5,6,7],803807232⟩

theorem verified0098_0059 : state0098_0059.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0060 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,6,9)],[0,5,6,7],800489472⟩

theorem verified0098_0060 : state0098_0060.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0061 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,8,2)],[0,5,6,7],804667392⟩

theorem verified0098_0061 : state0098_0061.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0062 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(5,0,4)],[0,4,6,7],895537152⟩

theorem verified0098_0062 : state0098_0062.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0063 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,2)],[0,4,5,6,7],744701952⟩

private def saved0098_0063 : PriceSearch.Saved ledger0098 ranks0098 :=
  PriceSearch.Saved.insert state0098_0022 verified0098_0022 (
    PriceSearch.Saved.insert state0098_0023 verified0098_0023 (
    PriceSearch.Saved.insert state0098_0024 verified0098_0024 (
    PriceSearch.Saved.insert state0098_0025 verified0098_0025 (
    PriceSearch.Saved.insert state0098_0026 verified0098_0026 (
    PriceSearch.Saved.insert state0098_0027 verified0098_0027 (
    PriceSearch.Saved.insert state0098_0028 verified0098_0028 (
    PriceSearch.Saved.insert state0098_0029 verified0098_0029 (
    PriceSearch.Saved.insert state0098_0030 verified0098_0030 (
    PriceSearch.Saved.insert state0098_0031 verified0098_0031 (
    PriceSearch.Saved.insert state0098_0032 verified0098_0032 (
    PriceSearch.Saved.insert state0098_0033 verified0098_0033 (
    PriceSearch.Saved.insert state0098_0034 verified0098_0034 (
    PriceSearch.Saved.insert state0098_0035 verified0098_0035 (
    PriceSearch.Saved.insert state0098_0036 verified0098_0036 (
    PriceSearch.Saved.insert state0098_0037 verified0098_0037 (
    PriceSearch.Saved.insert state0098_0038 verified0098_0038 (
    PriceSearch.Saved.insert state0098_0039 verified0098_0039 (
    PriceSearch.Saved.insert state0098_0040 verified0098_0040 (
    PriceSearch.Saved.insert state0098_0041 verified0098_0041 (
    PriceSearch.Saved.insert state0098_0042 verified0098_0042 (
    PriceSearch.Saved.insert state0098_0043 verified0098_0043 (
    PriceSearch.Saved.insert state0098_0044 verified0098_0044 (
    PriceSearch.Saved.insert state0098_0045 verified0098_0045 (
    PriceSearch.Saved.insert state0098_0046 verified0098_0046 (
    PriceSearch.Saved.insert state0098_0047 verified0098_0047 (
    PriceSearch.Saved.insert state0098_0048 verified0098_0048 (
    PriceSearch.Saved.insert state0098_0049 verified0098_0049 (
    PriceSearch.Saved.insert state0098_0050 verified0098_0050 (
    PriceSearch.Saved.insert state0098_0051 verified0098_0051 (
    PriceSearch.Saved.insert state0098_0052 verified0098_0052 (
    PriceSearch.Saved.insert state0098_0053 verified0098_0053 (
    PriceSearch.Saved.insert state0098_0054 verified0098_0054 (
    PriceSearch.Saved.insert state0098_0055 verified0098_0055 (
    PriceSearch.Saved.insert state0098_0056 verified0098_0056 (
    PriceSearch.Saved.insert state0098_0057 verified0098_0057 (
    PriceSearch.Saved.insert state0098_0058 verified0098_0058 (
    PriceSearch.Saved.insert state0098_0059 verified0098_0059 (
    PriceSearch.Saved.insert state0098_0060 verified0098_0060 (
    PriceSearch.Saved.insert state0098_0061 verified0098_0061 (
    PriceSearch.Saved.empty ledger0098 ranks0098))))))))))))))))))))))))))))))))))))))))

theorem verified0098_0063 : state0098_0063.Tested ledger0098 ranks0098 :=
  saved0098_0063.completes state0098_0063 (by decide +kernel)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0098_0064 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,8)],[0,4,5,6,7],670236672⟩

theorem verified0098_0064 : state0098_0064.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0065 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,7)],[0,4,5,6,7],670236672⟩

theorem verified0098_0065 : state0098_0065.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0066 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,6)],[0,4,5,6,7],668024832⟩

theorem verified0098_0066 : state0098_0066.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0067 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,3)],[0,4,5,6,7],674414592⟩

theorem verified0098_0067 : state0098_0067.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0068 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,4)],[0,4,5,6,7],674414592⟩

theorem verified0098_0068 : state0098_0068.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0069 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,9)],[0,4,5,6,7],674045952⟩

private def saved0098_0069 : PriceSearch.Saved ledger0098 ranks0098 :=
  PriceSearch.Saved.insert state0098_0062 verified0098_0062 (
    PriceSearch.Saved.empty ledger0098 ranks0098)

theorem verified0098_0069 : state0098_0069.Tested ledger0098 ranks0098 :=
  saved0098_0069.completes state0098_0069 (by decide +kernel)

def state0098_0070 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,9,2)],[0,4,5,6,7],638656512⟩

theorem verified0098_0070 : state0098_0070.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0071 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,5)],[0,4,5,6,7],664338432⟩

theorem verified0098_0071 : state0098_0071.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0072 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,0)],[0,4,5,6,7],649838592⟩

theorem verified0098_0072 : state0098_0072.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0073 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,4,2)],[0,4,5,6,7],634478592⟩

theorem verified0098_0073 : state0098_0073.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0074 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,6,2)],[0,4,5,6,7],636321792⟩

theorem verified0098_0074 : state0098_0074.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0075 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,3,2)],[0,4,5,6,7],634478592⟩

theorem verified0098_0075 : state0098_0075.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0076 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,8,2)],[0,4,5,6,7],632020992⟩

theorem verified0098_0076 : state0098_0076.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0077 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,7,2)],[0,4,5,6,7],632020992⟩

theorem verified0098_0077 : state0098_0077.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0078 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,0,2)],[0,4,5,6,7],625016832⟩

theorem verified0098_0078 : state0098_0078.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0079 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,5,2)],[0,4,5,6,7],622804992⟩

theorem verified0098_0079 : state0098_0079.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0080 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(4,1,3)],[0,2,5,6,7],688914432⟩

theorem verified0098_0080 : state0098_0080.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0081 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(4,1,4)],[0,2,5,6,7],658440192⟩

theorem verified0098_0081 : state0098_0081.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0082 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(2,1,2)],[0,4,5,6,7],675274752⟩

theorem verified0098_0082 : state0098_0082.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0083 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(2,1,3)],[0,4,5,6,7],643006464⟩

theorem verified0098_0083 : state0098_0083.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0084 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(2,1,6)],[0,4,5,6,7],623812608⟩

theorem verified0098_0084 : state0098_0084.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0085 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,4),(2,1,2)],[0,4,5,6,7],675274752⟩

theorem verified0098_0085 : state0098_0085.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0086 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,4),(2,1,4)],[0,4,5,6,7],643006464⟩

theorem verified0098_0086 : state0098_0086.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0087 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,2),(5,0,4)],[0,4,6,7],895967232⟩

theorem verified0098_0087 : state0098_0087.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0088 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,2)],[0,4,5,6,7],674906112⟩

private def saved0098_0088 : PriceSearch.Saved ledger0098 ranks0098 :=
  PriceSearch.Saved.insert state0098_0087 verified0098_0087 (
    PriceSearch.Saved.empty ledger0098 ranks0098)

theorem verified0098_0088 : state0098_0088.Tested ledger0098 ranks0098 :=
  saved0098_0088.completes state0098_0088 (by decide +kernel)

def state0098_0089 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,9)],[0,4,5,6,7],642760704⟩

theorem verified0098_0089 : state0098_0089.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0090 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,9),(2,1,10)],[0,4,5,6,7],625471488⟩

theorem verified0098_0090 : state0098_0090.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0091 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,6)],[0,4,5,6,7],620961792⟩

theorem verified0098_0091 : state0098_0091.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0092 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,7)],[0,4,5,6,7],620955648⟩

theorem verified0098_0092 : state0098_0092.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0093 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,8)],[0,4,5,6,7],620955648⟩

theorem verified0098_0093 : state0098_0093.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0094 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(2,1,2)],[0,4,5,6,7],674906112⟩

theorem verified0098_0094 : state0098_0094.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0095 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(2,1,6)],[0,4,5,6,7],641015808⟩

theorem verified0098_0095 : state0098_0095.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0096 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,9)],[0,4,5,6,7],625717248⟩

theorem verified0098_0096 : state0098_0096.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0097 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(2,1,7)],[0,4,5,6,7],621785088⟩

theorem verified0098_0097 : state0098_0097.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0098 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,7),(5,0,4),(4,1,3)],[0,2,6,7],897564672⟩

theorem verified0098_0098 : state0098_0098.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0099 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(5,0,4)],[0,2,4,6,7],680435712⟩

private def saved0098_0099 : PriceSearch.Saved ledger0098 ranks0098 :=
  PriceSearch.Saved.insert state0098_0098 verified0098_0098 (
    PriceSearch.Saved.empty ledger0098 ranks0098)

theorem verified0098_0099 : state0098_0099.Tested ledger0098 ranks0098 :=
  saved0098_0099.completes state0098_0099 (by decide +kernel)

def state0098_0100 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(5,0,9)],[0,2,4,6,7],628088832⟩

theorem verified0098_0100 : state0098_0100.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0101 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(5,0,4)],[0,2,4,6,7],681910272⟩

theorem verified0098_0101 : state0098_0101.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0102 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(5,0,5)],[0,2,4,6,7],621576192⟩

theorem verified0098_0102 : state0098_0102.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0103 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,5),(5,0,4)],[0,2,4,6,7],669007872⟩

theorem verified0098_0103 : state0098_0103.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0104 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],458760192⟩

private def saved0098_0104 : PriceSearch.Saved ledger0098 ranks0098 :=
  PriceSearch.Saved.insert state0098_0085 verified0098_0085 (
    PriceSearch.Saved.insert state0098_0086 verified0098_0086 (
    PriceSearch.Saved.empty ledger0098 ranks0098))

theorem verified0098_0104 : state0098_0104.Tested ledger0098 ranks0098 :=
  saved0098_0104.completes state0098_0104 (by decide +kernel)

def state0098_0105 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],458760192⟩

private def saved0098_0105 : PriceSearch.Saved ledger0098 ranks0098 :=
  PriceSearch.Saved.insert state0098_0082 verified0098_0082 (
    PriceSearch.Saved.insert state0098_0083 verified0098_0083 (
    PriceSearch.Saved.insert state0098_0084 verified0098_0084 (
    PriceSearch.Saved.empty ledger0098 ranks0098)))

theorem verified0098_0105 : state0098_0105.Tested ledger0098 ranks0098 :=
  saved0098_0105.completes state0098_0105 (by decide +kernel)

def state0098_0106 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],457900032⟩

private def saved0098_0106 : PriceSearch.Saved ledger0098 ranks0098 :=
  PriceSearch.Saved.insert state0098_0080 verified0098_0080 (
    PriceSearch.Saved.insert state0098_0081 verified0098_0081 (
    PriceSearch.Saved.empty ledger0098 ranks0098))

theorem verified0098_0106 : state0098_0106.Tested ledger0098 ranks0098 :=
  saved0098_0106.completes state0098_0106 (by decide +kernel)

def state0098_0107 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],458637312⟩

private def saved0098_0107 : PriceSearch.Saved ledger0098 ranks0098 :=
  PriceSearch.Saved.insert state0098_0094 verified0098_0094 (
    PriceSearch.Saved.insert state0098_0095 verified0098_0095 (
    PriceSearch.Saved.insert state0098_0096 verified0098_0096 (
    PriceSearch.Saved.insert state0098_0097 verified0098_0097 (
    PriceSearch.Saved.empty ledger0098 ranks0098))))

theorem verified0098_0107 : state0098_0107.Tested ledger0098 ranks0098 :=
  saved0098_0107.completes state0098_0107 (by decide +kernel)

def state0098_0108 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],458637312⟩

private def saved0098_0108 : PriceSearch.Saved ledger0098 ranks0098 :=
  PriceSearch.Saved.insert state0098_0088 verified0098_0088 (
    PriceSearch.Saved.insert state0098_0089 verified0098_0089 (
    PriceSearch.Saved.insert state0098_0090 verified0098_0090 (
    PriceSearch.Saved.insert state0098_0091 verified0098_0091 (
    PriceSearch.Saved.insert state0098_0092 verified0098_0092 (
    PriceSearch.Saved.insert state0098_0093 verified0098_0093 (
    PriceSearch.Saved.empty ledger0098 ranks0098))))))

theorem verified0098_0108 : state0098_0108.Tested ledger0098 ranks0098 :=
  saved0098_0108.completes state0098_0108 (by decide +kernel)

def state0098_0109 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],454582272⟩

private def saved0098_0109 : PriceSearch.Saved ledger0098 ranks0098 :=
  PriceSearch.Saved.insert state0098_0099 verified0098_0099 (
    PriceSearch.Saved.insert state0098_0100 verified0098_0100 (
    PriceSearch.Saved.empty ledger0098 ranks0098))

theorem verified0098_0109 : state0098_0109.Tested ledger0098 ranks0098 :=
  saved0098_0109.completes state0098_0109 (by decide +kernel)

def state0098_0110 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],454582272⟩

private def saved0098_0110 : PriceSearch.Saved ledger0098 ranks0098 :=
  PriceSearch.Saved.insert state0098_0101 verified0098_0101 (
    PriceSearch.Saved.insert state0098_0102 verified0098_0102 (
    PriceSearch.Saved.empty ledger0098 ranks0098))

theorem verified0098_0110 : state0098_0110.Tested ledger0098 ranks0098 :=
  saved0098_0110.completes state0098_0110 (by decide +kernel)

def state0098_0111 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],509263872⟩

private def saved0098_0111 : PriceSearch.Saved ledger0098 ranks0098 :=
  PriceSearch.Saved.insert state0098_0063 verified0098_0063 (
    PriceSearch.Saved.insert state0098_0064 verified0098_0064 (
    PriceSearch.Saved.insert state0098_0065 verified0098_0065 (
    PriceSearch.Saved.insert state0098_0066 verified0098_0066 (
    PriceSearch.Saved.insert state0098_0067 verified0098_0067 (
    PriceSearch.Saved.insert state0098_0068 verified0098_0068 (
    PriceSearch.Saved.insert state0098_0069 verified0098_0069 (
    PriceSearch.Saved.insert state0098_0070 verified0098_0070 (
    PriceSearch.Saved.insert state0098_0071 verified0098_0071 (
    PriceSearch.Saved.insert state0098_0072 verified0098_0072 (
    PriceSearch.Saved.insert state0098_0073 verified0098_0073 (
    PriceSearch.Saved.insert state0098_0074 verified0098_0074 (
    PriceSearch.Saved.insert state0098_0075 verified0098_0075 (
    PriceSearch.Saved.insert state0098_0076 verified0098_0076 (
    PriceSearch.Saved.insert state0098_0077 verified0098_0077 (
    PriceSearch.Saved.insert state0098_0078 verified0098_0078 (
    PriceSearch.Saved.insert state0098_0079 verified0098_0079 (
    PriceSearch.Saved.empty ledger0098 ranks0098)))))))))))))))))

theorem verified0098_0111 : state0098_0111.Tested ledger0098 ranks0098 :=
  saved0098_0111.completes state0098_0111 (by decide +kernel)

def state0098_0112 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],442908672⟩

private def saved0098_0112 : PriceSearch.Saved ledger0098 ranks0098 :=
  PriceSearch.Saved.insert state0098_0103 verified0098_0103 (
    PriceSearch.Saved.empty ledger0098 ranks0098)

theorem verified0098_0112 : state0098_0112.Tested ledger0098 ranks0098 :=
  saved0098_0112.completes state0098_0112 (by decide +kernel)

def state0098_0113 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,2)],[0,2,4,5,6,7],400637952⟩

theorem verified0098_0113 : state0098_0113.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0114 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,2)],[0,2,4,5,6,7],396705792⟩

theorem verified0098_0114 : state0098_0114.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0115 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,2)],[0,2,4,5,6,7],395722752⟩

theorem verified0098_0115 : state0098_0115.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0116 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,2)],[0,2,4,5,6,7],394248192⟩

theorem verified0098_0116 : state0098_0116.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0117 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,2)],[0,2,4,5,6,7],394248192⟩

theorem verified0098_0117 : state0098_0117.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0118 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,2)],[0,2,4,5,6,7],396705792⟩

theorem verified0098_0118 : state0098_0118.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0119 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,1,2)],[0,2,4,5,6,7],379994112⟩

theorem verified0098_0119 : state0098_0119.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0120 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,5,2)],[0,2,4,5,6,7],387366912⟩

theorem verified0098_0120 : state0098_0120.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0121 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,9,10)],[0,2,4,5,6,7],342577152⟩

theorem verified0098_0121 : state0098_0121.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0122 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,6)],[0,2,4,5,6,7],347799552⟩

theorem verified0098_0122 : state0098_0122.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0123 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,7)],[0,2,4,5,6,7],346017792⟩

theorem verified0098_0123 : state0098_0123.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0124 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,8)],[0,2,4,5,6,7],346017792⟩

theorem verified0098_0124 : state0098_0124.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0125 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,3)],[0,2,4,5,6,7],346939392⟩

theorem verified0098_0125 : state0098_0125.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0126 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,5,9)],[0,2,4,5,6,7],343867392⟩

theorem verified0098_0126 : state0098_0126.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0127 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,3)],[0,2,4,5,6,7],343805952⟩

theorem verified0098_0127 : state0098_0127.Tested ledger0098 ranks0098 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0098_0128 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,4)],[0,2,4,5,6,7],343805952⟩

theorem verified0098_0128 : state0098_0128.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0129 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,3,9)],[0,2,4,5,6,7],341348352⟩

theorem verified0098_0129 : state0098_0129.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0130 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,9)],[0,2,4,5,6,7],341348352⟩

theorem verified0098_0130 : state0098_0130.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0131 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,9)],[0,2,4,5,6,7],339136512⟩

theorem verified0098_0131 : state0098_0131.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0132 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,8,9)],[0,2,4,5,6,7],339136512⟩

theorem verified0098_0132 : state0098_0132.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0133 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,1)],[0,2,4,5,6,7],363528192⟩

theorem verified0098_0133 : state0098_0133.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0134 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,6)],[0,2,4,5,6,7],347185152⟩

theorem verified0098_0134 : state0098_0134.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0135 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,6)],[0,2,4,5,6,7],347185152⟩

theorem verified0098_0135 : state0098_0135.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0136 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,4)],[0,2,4,5,6,7],346939392⟩

theorem verified0098_0136 : state0098_0136.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0137 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,7)],[0,2,4,5,6,7],342638592⟩

theorem verified0098_0137 : state0098_0137.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0138 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,8)],[0,2,4,5,6,7],342638592⟩

theorem verified0098_0138 : state0098_0138.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0139 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,5,6)],[0,2,4,5,6,7],341164032⟩

theorem verified0098_0139 : state0098_0139.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0140 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,5)],[0,2,4,5,6,7],341286912⟩

theorem verified0098_0140 : state0098_0140.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0141 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,5,3)],[0,2,4,5,6,7],340795392⟩

theorem verified0098_0141 : state0098_0141.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0142 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,5,4)],[0,2,4,5,6,7],340795392⟩

theorem verified0098_0142 : state0098_0142.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0143 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,6)],[0,2,4,5,6,7],339566592⟩

theorem verified0098_0143 : state0098_0143.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0144 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,6)],[0,2,4,5,6,7],339566592⟩

theorem verified0098_0144 : state0098_0144.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0145 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,3)],[0,2,4,5,6,7],339197952⟩

theorem verified0098_0145 : state0098_0145.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0146 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,4)],[0,2,4,5,6,7],339197952⟩

theorem verified0098_0146 : state0098_0146.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0147 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,3)],[0,2,4,5,6,7],338214912⟩

theorem verified0098_0147 : state0098_0147.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0148 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,4)],[0,2,4,5,6,7],338214912⟩

theorem verified0098_0148 : state0098_0148.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0149 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,7)],[0,2,4,5,6,7],341778432⟩

theorem verified0098_0149 : state0098_0149.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0150 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,1)],[0,2,4,5,6,7],361193472⟩

theorem verified0098_0150 : state0098_0150.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0151 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,1)],[0,2,4,5,6,7],361193472⟩

theorem verified0098_0151 : state0098_0151.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0152 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,1)],[0,2,4,5,6,7],352223232⟩

theorem verified0098_0152 : state0098_0152.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0153 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(5,0,4)],[0,1,2,4,6,7],409485312⟩

theorem verified0098_0153 : state0098_0153.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0154 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],274808832⟩

private def saved0098_0154 : PriceSearch.Saved ledger0098 ranks0098 :=
  PriceSearch.Saved.insert state0098_0104 verified0098_0104 (
    PriceSearch.Saved.insert state0098_0105 verified0098_0105 (
    PriceSearch.Saved.insert state0098_0106 verified0098_0106 (
    PriceSearch.Saved.insert state0098_0107 verified0098_0107 (
    PriceSearch.Saved.insert state0098_0108 verified0098_0108 (
    PriceSearch.Saved.insert state0098_0109 verified0098_0109 (
    PriceSearch.Saved.insert state0098_0110 verified0098_0110 (
    PriceSearch.Saved.insert state0098_0111 verified0098_0111 (
    PriceSearch.Saved.insert state0098_0112 verified0098_0112 (
    PriceSearch.Saved.insert state0098_0113 verified0098_0113 (
    PriceSearch.Saved.insert state0098_0114 verified0098_0114 (
    PriceSearch.Saved.insert state0098_0115 verified0098_0115 (
    PriceSearch.Saved.insert state0098_0116 verified0098_0116 (
    PriceSearch.Saved.insert state0098_0117 verified0098_0117 (
    PriceSearch.Saved.insert state0098_0118 verified0098_0118 (
    PriceSearch.Saved.insert state0098_0119 verified0098_0119 (
    PriceSearch.Saved.insert state0098_0120 verified0098_0120 (
    PriceSearch.Saved.insert state0098_0121 verified0098_0121 (
    PriceSearch.Saved.insert state0098_0122 verified0098_0122 (
    PriceSearch.Saved.insert state0098_0123 verified0098_0123 (
    PriceSearch.Saved.insert state0098_0124 verified0098_0124 (
    PriceSearch.Saved.insert state0098_0125 verified0098_0125 (
    PriceSearch.Saved.insert state0098_0126 verified0098_0126 (
    PriceSearch.Saved.insert state0098_0127 verified0098_0127 (
    PriceSearch.Saved.insert state0098_0128 verified0098_0128 (
    PriceSearch.Saved.insert state0098_0129 verified0098_0129 (
    PriceSearch.Saved.insert state0098_0130 verified0098_0130 (
    PriceSearch.Saved.insert state0098_0131 verified0098_0131 (
    PriceSearch.Saved.insert state0098_0132 verified0098_0132 (
    PriceSearch.Saved.insert state0098_0133 verified0098_0133 (
    PriceSearch.Saved.insert state0098_0134 verified0098_0134 (
    PriceSearch.Saved.insert state0098_0135 verified0098_0135 (
    PriceSearch.Saved.insert state0098_0136 verified0098_0136 (
    PriceSearch.Saved.insert state0098_0137 verified0098_0137 (
    PriceSearch.Saved.insert state0098_0138 verified0098_0138 (
    PriceSearch.Saved.insert state0098_0139 verified0098_0139 (
    PriceSearch.Saved.insert state0098_0140 verified0098_0140 (
    PriceSearch.Saved.insert state0098_0141 verified0098_0141 (
    PriceSearch.Saved.insert state0098_0142 verified0098_0142 (
    PriceSearch.Saved.insert state0098_0143 verified0098_0143 (
    PriceSearch.Saved.insert state0098_0144 verified0098_0144 (
    PriceSearch.Saved.insert state0098_0145 verified0098_0145 (
    PriceSearch.Saved.insert state0098_0146 verified0098_0146 (
    PriceSearch.Saved.insert state0098_0147 verified0098_0147 (
    PriceSearch.Saved.insert state0098_0148 verified0098_0148 (
    PriceSearch.Saved.insert state0098_0149 verified0098_0149 (
    PriceSearch.Saved.insert state0098_0150 verified0098_0150 (
    PriceSearch.Saved.insert state0098_0151 verified0098_0151 (
    PriceSearch.Saved.insert state0098_0152 verified0098_0152 (
    PriceSearch.Saved.empty ledger0098 ranks0098)))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0098_0154 : state0098_0154.Tested ledger0098 ranks0098 :=
  saved0098_0154.completes state0098_0154 (by decide +kernel)

def state0098_0155 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,4)],[0,1,2,4,5,6,7],198623232⟩

theorem verified0098_0155 : state0098_0155.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0156 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,5)],[0,1,2,4,5,6,7],197394432⟩

theorem verified0098_0156 : state0098_0156.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0157 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,2)],[0,1,2,4,5,6,7],205012992⟩

theorem verified0098_0157 : state0098_0157.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0158 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,3)],[0,1,2,4,5,6,7],198623232⟩

theorem verified0098_0158 : state0098_0158.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0159 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,7)],[0,1,2,4,5,6,7],190513152⟩

theorem verified0098_0159 : state0098_0159.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0160 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,8)],[0,1,2,4,5,6,7],190513152⟩

theorem verified0098_0160 : state0098_0160.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0161 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,6)],[0,1,2,4,5,6,7],184369152⟩

theorem verified0098_0161 : state0098_0161.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0162 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,1)],[0,1,2,4,5,6,7],160530432⟩

theorem verified0098_0162 : state0098_0162.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0163 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],194076672⟩

private def saved0098_0163 : PriceSearch.Saved ledger0098 ranks0098 :=
  PriceSearch.Saved.insert state0098_0153 verified0098_0153 (
    PriceSearch.Saved.empty ledger0098 ranks0098)

theorem verified0098_0163 : state0098_0163.Tested ledger0098 ranks0098 :=
  saved0098_0163.completes state0098_0163 (by decide +kernel)

def state0098_0164 : PriceSearch.SearchPosition := ⟨7,9,[(3,2,1)],[0,1,2,4,5,6,7],159793152⟩

theorem verified0098_0164 : state0098_0164.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0165 : PriceSearch.SearchPosition := ⟨7,9,[(3,3,1)],[0,1,2,4,5,6,7],160038912⟩

theorem verified0098_0165 : state0098_0165.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0166 : PriceSearch.SearchPosition := ⟨7,9,[(3,4,1)],[0,1,2,4,5,6,7],160038912⟩

theorem verified0098_0166 : state0098_0166.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0167 : PriceSearch.SearchPosition := ⟨7,9,[(3,6,1)],[0,1,2,4,5,6,7],151683072⟩

theorem verified0098_0167 : state0098_0167.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0168 : PriceSearch.SearchPosition := ⟨7,9,[(3,8,1)],[0,1,2,4,5,6,7],150945792⟩

theorem verified0098_0168 : state0098_0168.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0169 : PriceSearch.SearchPosition := ⟨7,9,[(3,7,1)],[0,1,2,4,5,6,7],150945792⟩

theorem verified0098_0169 : state0098_0169.Tested ledger0098 ranks0098 :=
  by decide +kernel

def state0098_0170 : PriceSearch.SearchPosition := ledger0098.rootPosition

private def saved0098_0170 : PriceSearch.Saved ledger0098 ranks0098 :=
  PriceSearch.Saved.insert state0098_0154 verified0098_0154 (
    PriceSearch.Saved.insert state0098_0155 verified0098_0155 (
    PriceSearch.Saved.insert state0098_0156 verified0098_0156 (
    PriceSearch.Saved.insert state0098_0157 verified0098_0157 (
    PriceSearch.Saved.insert state0098_0158 verified0098_0158 (
    PriceSearch.Saved.insert state0098_0159 verified0098_0159 (
    PriceSearch.Saved.insert state0098_0160 verified0098_0160 (
    PriceSearch.Saved.insert state0098_0161 verified0098_0161 (
    PriceSearch.Saved.insert state0098_0162 verified0098_0162 (
    PriceSearch.Saved.insert state0098_0163 verified0098_0163 (
    PriceSearch.Saved.insert state0098_0164 verified0098_0164 (
    PriceSearch.Saved.insert state0098_0165 verified0098_0165 (
    PriceSearch.Saved.insert state0098_0166 verified0098_0166 (
    PriceSearch.Saved.insert state0098_0167 verified0098_0167 (
    PriceSearch.Saved.insert state0098_0168 verified0098_0168 (
    PriceSearch.Saved.insert state0098_0169 verified0098_0169 (
    PriceSearch.Saved.empty ledger0098 ranks0098))))))))))))))))

theorem verified0098_0170 : state0098_0170.Tested ledger0098 ranks0098 :=
  saved0098_0170.completes state0098_0170 (by decide +kernel)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0098 : ledger0098.sortedSlot ranks0098 0=true :=
  by decide +kernel

private theorem ordered_1_0098 : ledger0098.sortedSlot ranks0098 1=true :=
  by decide +kernel

private theorem ordered_2_0098 : ledger0098.sortedSlot ranks0098 2=true :=
  by decide +kernel

private theorem ordered_3_0098 : ledger0098.sortedSlot ranks0098 3=true :=
  by decide +kernel

private theorem ordered_4_0098 : ledger0098.sortedSlot ranks0098 4=true :=
  by decide +kernel

private theorem ordered_5_0098 : ledger0098.sortedSlot ranks0098 5=true :=
  by decide +kernel

private theorem ordered_6_0098 : ledger0098.sortedSlot ranks0098 6=true :=
  by decide +kernel

private theorem ordered_7_0098 : ledger0098.sortedSlot ranks0098 7=true :=
  by decide +kernel

private theorem names_0_0098 : ledger0098.coveredSlot ranks0098 0=true :=
  by decide +kernel

private theorem names_1_0098 : ledger0098.coveredSlot ranks0098 1=true :=
  by decide +kernel

private theorem names_2_0098 : ledger0098.coveredSlot ranks0098 2=true :=
  by decide +kernel

private theorem names_3_0098 : ledger0098.coveredSlot ranks0098 3=true :=
  by decide +kernel

private theorem names_4_0098 : ledger0098.coveredSlot ranks0098 4=true :=
  by decide +kernel

private theorem names_5_0098 : ledger0098.coveredSlot ranks0098 5=true :=
  by decide +kernel

private theorem names_6_0098 : ledger0098.coveredSlot ranks0098 6=true :=
  by decide +kernel

private theorem names_7_0098 : ledger0098.coveredSlot ranks0098 7=true :=
  by decide +kernel

private theorem checkedSlots0098 : ledger0098.slotChecks ranks0098=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0098.sortedSlot ranks0098 u && ledger0098.coveredSlot ranks0098 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0098,names_0_0098⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0098,names_1_0098⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0098,names_2_0098⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0098,names_3_0098⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0098,names_4_0098⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0098,names_5_0098⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0098,names_6_0098⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0098,names_7_0098⟩)

private theorem pair0_1_0098 : ledger0098.rawTestPair ranks0098 0 1=true :=
  by decide +kernel

private theorem pair0_2_0098 : ledger0098.rawTestPair ranks0098 0 2=true :=
  by decide +kernel

private theorem pair0_3_0098 : ledger0098.rawTestPair ranks0098 0 3=true :=
  by decide +kernel

private theorem pair0_4_0098 : ledger0098.rawTestPair ranks0098 0 4=true :=
  by decide +kernel

private theorem pair0_5_0098 : ledger0098.rawTestPair ranks0098 0 5=true :=
  by decide +kernel

private theorem pair0_6_0098 : ledger0098.rawTestPair ranks0098 0 6=true :=
  by decide +kernel

private theorem pair0_7_0098 : ledger0098.rawTestPair ranks0098 0 7=true :=
  by decide +kernel

private theorem pairs0_0098 : (List.finRange 8).all (ledger0098.rawTestPair ranks0098 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0098.rawTestPair ranks0098 0)
    (by decide +kernel) pair0_1_0098 pair0_2_0098 pair0_3_0098 pair0_4_0098 pair0_5_0098 pair0_6_0098 pair0_7_0098

private theorem pairs1_0098 : (List.finRange 8).all (ledger0098.rawTestPair ranks0098 1)=true :=
  by decide +kernel

private theorem pairs2_0098 : (List.finRange 8).all (ledger0098.rawTestPair ranks0098 2)=true :=
  by decide +kernel

private theorem pairs3_0098 : (List.finRange 8).all (ledger0098.rawTestPair ranks0098 3)=true :=
  by decide +kernel

private theorem pairs4_0098 : (List.finRange 8).all (ledger0098.rawTestPair ranks0098 4)=true :=
  by decide +kernel

private theorem pairs5_0098 : (List.finRange 8).all (ledger0098.rawTestPair ranks0098 5)=true :=
  by decide +kernel

private theorem pairs6_0098 : (List.finRange 8).all (ledger0098.rawTestPair ranks0098 6)=true :=
  by decide +kernel

private theorem pairs7_0098 : (List.finRange 8).all (ledger0098.rawTestPair ranks0098 7)=true :=
  by decide +kernel

private theorem tail_0_0098 : ledger0098.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0098 : ledger0098.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0098 : ledger0098.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0098 : ledger0098.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0098 : ledger0098.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0098 : ledger0098.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0098 : ledger0098.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0098 : ledger0098.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0098 : ledger0098.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0098 : ledger0098.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0098 : ledger0098.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0098 : ledger0098.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0098 : ledger0098.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0098 : ledger0098.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0098 : ledger0098.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0098 : ledger0098.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0098 : ledger0098.searchHeader ranks0098=true :=
  ledger0098.header_of_parts ranks0098 checkedSlots0098
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0098.rawTestPair ranks0098 u)) pairs0_0098 pairs1_0098 pairs2_0098 pairs3_0098 pairs4_0098 pairs5_0098 pairs6_0098 pairs7_0098)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0098.tailWindow) tail_0_0098 tail_1_0098 tail_2_0098 tail_3_0098 tail_4_0098 tail_5_0098 tail_6_0098 tail_7_0098 tail_8_0098 tail_9_0098 tail_10_0098 tail_11_0098 tail_12_0098 tail_13_0098 tail_14_0098 tail_15_0098)

theorem covered0098 : ledger0098.Certificate :=
  ledger0098.certificate_search ranks0098 checkedHeader0098 Subtrees.verified0098_0170

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0103 : ledger0103.sortedSlot ranks0103 0=true :=
  by decide +kernel

private theorem ordered_1_0103 : ledger0103.sortedSlot ranks0103 1=true :=
  by decide +kernel

private theorem ordered_2_0103 : ledger0103.sortedSlot ranks0103 2=true :=
  by decide +kernel

private theorem ordered_3_0103 : ledger0103.sortedSlot ranks0103 3=true :=
  by decide +kernel

private theorem ordered_4_0103 : ledger0103.sortedSlot ranks0103 4=true :=
  by decide +kernel

private theorem ordered_5_0103 : ledger0103.sortedSlot ranks0103 5=true :=
  by decide +kernel

private theorem ordered_6_0103 : ledger0103.sortedSlot ranks0103 6=true :=
  by decide +kernel

private theorem ordered_7_0103 : ledger0103.sortedSlot ranks0103 7=true :=
  by decide +kernel

private theorem names_0_0103 : ledger0103.coveredSlot ranks0103 0=true :=
  by decide +kernel

private theorem names_1_0103 : ledger0103.coveredSlot ranks0103 1=true :=
  by decide +kernel

private theorem names_2_0103 : ledger0103.coveredSlot ranks0103 2=true :=
  by decide +kernel

private theorem names_3_0103 : ledger0103.coveredSlot ranks0103 3=true :=
  by decide +kernel

private theorem names_4_0103 : ledger0103.coveredSlot ranks0103 4=true :=
  by decide +kernel

private theorem names_5_0103 : ledger0103.coveredSlot ranks0103 5=true :=
  by decide +kernel

private theorem names_6_0103 : ledger0103.coveredSlot ranks0103 6=true :=
  by decide +kernel

private theorem names_7_0103 : ledger0103.coveredSlot ranks0103 7=true :=
  by decide +kernel

private theorem checkedSlots0103 : ledger0103.slotChecks ranks0103=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0103.sortedSlot ranks0103 u && ledger0103.coveredSlot ranks0103 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0103,names_0_0103⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0103,names_1_0103⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0103,names_2_0103⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0103,names_3_0103⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0103,names_4_0103⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0103,names_5_0103⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0103,names_6_0103⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0103,names_7_0103⟩)

theorem covered0103 : ledger0103.Certificate :=
  ledger0103.certificate_fixed ranks0103 checkedSlots0103 (by decide +kernel)

private theorem ordered_0_0101 : ledger0101.sortedSlot ranks0101 0=true :=
  by decide +kernel

private theorem ordered_1_0101 : ledger0101.sortedSlot ranks0101 1=true :=
  by decide +kernel

private theorem ordered_2_0101 : ledger0101.sortedSlot ranks0101 2=true :=
  by decide +kernel

private theorem ordered_3_0101 : ledger0101.sortedSlot ranks0101 3=true :=
  by decide +kernel

private theorem ordered_4_0101 : ledger0101.sortedSlot ranks0101 4=true :=
  by decide +kernel

private theorem ordered_5_0101 : ledger0101.sortedSlot ranks0101 5=true :=
  by decide +kernel

private theorem ordered_6_0101 : ledger0101.sortedSlot ranks0101 6=true :=
  by decide +kernel

private theorem ordered_7_0101 : ledger0101.sortedSlot ranks0101 7=true :=
  by decide +kernel

private theorem names_0_0101 : ledger0101.coveredSlot ranks0101 0=true :=
  by decide +kernel

private theorem names_1_0101 : ledger0101.coveredSlot ranks0101 1=true :=
  by decide +kernel

private theorem names_2_0101 : ledger0101.coveredSlot ranks0101 2=true :=
  by decide +kernel

private theorem names_3_0101 : ledger0101.coveredSlot ranks0101 3=true :=
  by decide +kernel

private theorem names_4_0101 : ledger0101.coveredSlot ranks0101 4=true :=
  by decide +kernel

private theorem names_5_0101 : ledger0101.coveredSlot ranks0101 5=true :=
  by decide +kernel

private theorem names_6_0101 : ledger0101.coveredSlot ranks0101 6=true :=
  by decide +kernel

private theorem names_7_0101 : ledger0101.coveredSlot ranks0101 7=true :=
  by decide +kernel

private theorem checkedSlots0101 : ledger0101.slotChecks ranks0101=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0101.sortedSlot ranks0101 u && ledger0101.coveredSlot ranks0101 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0101,names_0_0101⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0101,names_1_0101⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0101,names_2_0101⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0101,names_3_0101⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0101,names_4_0101⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0101,names_5_0101⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0101,names_6_0101⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0101,names_7_0101⟩)

theorem covered0101 : ledger0101.Certificate :=
  ledger0101.certificate_fixed ranks0101 checkedSlots0101 (by decide +kernel)

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0131 : ledger0131.sortedSlot ranks0131 0=true :=
  by decide +kernel

private theorem ordered_1_0131 : ledger0131.sortedSlot ranks0131 1=true :=
  by decide +kernel

private theorem ordered_2_0131 : ledger0131.sortedSlot ranks0131 2=true :=
  by decide +kernel

private theorem ordered_3_0131 : ledger0131.sortedSlot ranks0131 3=true :=
  by decide +kernel

private theorem ordered_4_0131 : ledger0131.sortedSlot ranks0131 4=true :=
  by decide +kernel

private theorem ordered_5_0131 : ledger0131.sortedSlot ranks0131 5=true :=
  by decide +kernel

private theorem ordered_6_0131 : ledger0131.sortedSlot ranks0131 6=true :=
  by decide +kernel

private theorem ordered_7_0131 : ledger0131.sortedSlot ranks0131 7=true :=
  by decide +kernel

private theorem names_0_0131 : ledger0131.coveredSlot ranks0131 0=true :=
  by decide +kernel

private theorem names_1_0131 : ledger0131.coveredSlot ranks0131 1=true :=
  by decide +kernel

private theorem names_2_0131 : ledger0131.coveredSlot ranks0131 2=true :=
  by decide +kernel

private theorem names_3_0131 : ledger0131.coveredSlot ranks0131 3=true :=
  by decide +kernel

private theorem names_4_0131 : ledger0131.coveredSlot ranks0131 4=true :=
  by decide +kernel

private theorem names_5_0131 : ledger0131.coveredSlot ranks0131 5=true :=
  by decide +kernel

private theorem names_6_0131 : ledger0131.coveredSlot ranks0131 6=true :=
  by decide +kernel

private theorem names_7_0131 : ledger0131.coveredSlot ranks0131 7=true :=
  by decide +kernel

private theorem checkedSlots0131 : ledger0131.slotChecks ranks0131=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0131.sortedSlot ranks0131 u && ledger0131.coveredSlot ranks0131 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0131,names_0_0131⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0131,names_1_0131⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0131,names_2_0131⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0131,names_3_0131⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0131,names_4_0131⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0131,names_5_0131⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0131,names_6_0131⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0131,names_7_0131⟩)

private theorem pair0_1_0131 : ledger0131.rawTestPair ranks0131 0 1=true :=
  by decide +kernel

private theorem pair0_2_0131 : ledger0131.rawTestPair ranks0131 0 2=true :=
  by decide +kernel

private theorem pair0_3_0131 : ledger0131.rawTestPair ranks0131 0 3=true :=
  by decide +kernel

private theorem pair0_4_0131 : ledger0131.rawTestPair ranks0131 0 4=true :=
  by decide +kernel

private theorem pair0_5_0131 : ledger0131.rawTestPair ranks0131 0 5=true :=
  by decide +kernel

private theorem pair0_6_0131 : ledger0131.rawTestPair ranks0131 0 6=true :=
  by decide +kernel

private theorem pair0_7_0131 : ledger0131.rawTestPair ranks0131 0 7=true :=
  by decide +kernel

private theorem pairs0_0131 : (List.finRange 8).all (ledger0131.rawTestPair ranks0131 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0131.rawTestPair ranks0131 0)
    (by decide +kernel) pair0_1_0131 pair0_2_0131 pair0_3_0131 pair0_4_0131 pair0_5_0131 pair0_6_0131 pair0_7_0131

private theorem pairs1_0131 : (List.finRange 8).all (ledger0131.rawTestPair ranks0131 1)=true :=
  by decide +kernel

private theorem pairs2_0131 : (List.finRange 8).all (ledger0131.rawTestPair ranks0131 2)=true :=
  by decide +kernel

private theorem pairs3_0131 : (List.finRange 8).all (ledger0131.rawTestPair ranks0131 3)=true :=
  by decide +kernel

private theorem pairs4_0131 : (List.finRange 8).all (ledger0131.rawTestPair ranks0131 4)=true :=
  by decide +kernel

private theorem pairs5_0131 : (List.finRange 8).all (ledger0131.rawTestPair ranks0131 5)=true :=
  by decide +kernel

private theorem pairs6_0131 : (List.finRange 8).all (ledger0131.rawTestPair ranks0131 6)=true :=
  by decide +kernel

private theorem pairs7_0131 : (List.finRange 8).all (ledger0131.rawTestPair ranks0131 7)=true :=
  by decide +kernel

private theorem tail_0_0131 : ledger0131.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0131 : ledger0131.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0131 : ledger0131.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0131 : ledger0131.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0131 : ledger0131.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0131 : ledger0131.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0131 : ledger0131.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0131 : ledger0131.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0131 : ledger0131.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0131 : ledger0131.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0131 : ledger0131.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0131 : ledger0131.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0131 : ledger0131.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0131 : ledger0131.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0131 : ledger0131.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0131 : ledger0131.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0131 : ledger0131.searchHeader ranks0131=true :=
  ledger0131.header_of_parts ranks0131 checkedSlots0131
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0131.rawTestPair ranks0131 u)) pairs0_0131 pairs1_0131 pairs2_0131 pairs3_0131 pairs4_0131 pairs5_0131 pairs6_0131 pairs7_0131)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0131.tailWindow) tail_0_0131 tail_1_0131 tail_2_0131 tail_3_0131 tail_4_0131 tail_5_0131 tail_6_0131 tail_7_0131 tail_8_0131 tail_9_0131 tail_10_0131 tail_11_0131 tail_12_0131 tail_13_0131 tail_14_0131 tail_15_0131)

private def state0131_0000 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(5,0,4),(4,1,3),(6,1,4),(7,0,3),(1,0,2)],[0,2],1363574784⟩

private theorem verified0131_0000 : state0131_0000.Tested ledger0131 ranks0131 :=
  by decide +kernel

private def state0131_0001 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(5,0,4),(4,1,3),(6,1,4),(7,0,3)],[0,1,2],1165246464⟩

private def saved0131_0001 : PriceSearch.Saved ledger0131 ranks0131 :=
  PriceSearch.Saved.insert state0131_0000 verified0131_0000 (
    PriceSearch.Saved.empty ledger0131 ranks0131)

private theorem verified0131_0001 : state0131_0001.Tested ledger0131 ranks0131 :=
  saved0131_0001.completes state0131_0001 (by decide +kernel)

private def state0131_0002 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,4),(4,1,3),(6,1,4)],[0,1,2,7],943079424⟩

private def saved0131_0002 : PriceSearch.Saved ledger0131 ranks0131 :=
  PriceSearch.Saved.insert state0131_0001 verified0131_0001 (
    PriceSearch.Saved.empty ledger0131 ranks0131)

private theorem verified0131_0002 : state0131_0002.Tested ledger0131 ranks0131 :=
  saved0131_0002.completes state0131_0002 (by decide +kernel)

private def state0131_0003 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,4),(4,1,3),(6,1,10)],[0,1,2,7],871317504⟩

private theorem verified0131_0003 : state0131_0003.Tested ledger0131 ranks0131 :=
  by decide +kernel

private def state0131_0004 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,4),(4,1,3),(6,1,7)],[0,1,2,7],872177664⟩

private theorem verified0131_0004 : state0131_0004.Tested ledger0131 ranks0131 :=
  by decide +kernel

private def state0131_0005 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(4,1,3)],[0,1,2,6,7],715849728⟩

private def saved0131_0005 : PriceSearch.Saved ledger0131 ranks0131 :=
  PriceSearch.Saved.insert state0131_0002 verified0131_0002 (
    PriceSearch.Saved.insert state0131_0003 verified0131_0003 (
    PriceSearch.Saved.insert state0131_0004 verified0131_0004 (
    PriceSearch.Saved.empty ledger0131 ranks0131)))

private theorem verified0131_0005 : state0131_0005.Tested ledger0131 ranks0131 :=
  saved0131_0005.completes state0131_0005 (by decide +kernel)

private def state0131_0006 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,4),(4,1,10)],[0,1,2,6,7],659263488⟩

private theorem verified0131_0006 : state0131_0006.Tested ledger0131 ranks0131 :=
  by decide +kernel

private def state0131_0007 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(4,1,4)],[0,1,2,6,7],656990208⟩

private theorem verified0131_0007 : state0131_0007.Tested ledger0131 ranks0131 :=
  by decide +kernel

private def state0131_0008 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(4,1,8)],[0,1,2,6,7],661905408⟩

private theorem verified0131_0008 : state0131_0008.Tested ledger0131 ranks0131 :=
  by decide +kernel

private def state0131_0009 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(4,1,6)],[0,1,2,6,7],656375808⟩

private theorem verified0131_0009 : state0131_0009.Tested ledger0131 ranks0131 :=
  by decide +kernel

private def state0131_0010 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(4,1,9)],[0,1,2,6,7],652013568⟩

private theorem verified0131_0010 : state0131_0010.Tested ledger0131 ranks0131 :=
  by decide +kernel

private def state0131_0011 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(4,1,5)],[0,1,2,6,7],653451264⟩

private theorem verified0131_0011 : state0131_0011.Tested ledger0131 ranks0131 :=
  by decide +kernel

private def state0131_0012 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,0,4)],[0,1,2,4,6,7],490463232⟩

private def saved0131_0012 : PriceSearch.Saved ledger0131 ranks0131 :=
  PriceSearch.Saved.insert state0131_0005 verified0131_0005 (
    PriceSearch.Saved.insert state0131_0006 verified0131_0006 (
    PriceSearch.Saved.insert state0131_0007 verified0131_0007 (
    PriceSearch.Saved.insert state0131_0008 verified0131_0008 (
    PriceSearch.Saved.insert state0131_0009 verified0131_0009 (
    PriceSearch.Saved.insert state0131_0010 verified0131_0010 (
    PriceSearch.Saved.insert state0131_0011 verified0131_0011 (
    PriceSearch.Saved.empty ledger0131 ranks0131)))))))

private theorem verified0131_0012 : state0131_0012.Tested ledger0131 ranks0131 :=
  saved0131_0012.completes state0131_0012 (by decide +kernel)

private def state0131_0013 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,0,7)],[0,1,2,4,6,7],442048512⟩

private theorem verified0131_0013 : state0131_0013.Tested ledger0131 ranks0131 :=
  by decide +kernel

private def state0131_0014 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,0,3)],[0,1,2,4,6,7],443516928⟩

private theorem verified0131_0014 : state0131_0014.Tested ledger0131 ranks0131 :=
  by decide +kernel

private def state0131_0015 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(5,0,10)],[0,1,2,4,6,7],440328192⟩

private theorem verified0131_0015 : state0131_0015.Tested ledger0131 ranks0131 :=
  by decide +kernel

private def state0131_0016 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,0,2)],[0,1,2,4,6,7],438970368⟩

private theorem verified0131_0016 : state0131_0016.Tested ledger0131 ranks0131 :=
  by decide +kernel

private def state0131_0017 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,0,6)],[0,1,2,4,6,7],436297728⟩

private theorem verified0131_0017 : state0131_0017.Tested ledger0131 ranks0131 :=
  by decide +kernel

private def state0131_0018 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,0,9)],[0,1,2,4,6,7],440512512⟩

private theorem verified0131_0018 : state0131_0018.Tested ledger0131 ranks0131 :=
  by decide +kernel

private def state0131_0019 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,0,5)],[0,1,2,4,6,7],428285952⟩

private theorem verified0131_0019 : state0131_0019.Tested ledger0131 ranks0131 :=
  by decide +kernel

private def state0131_0020 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],262766592⟩

private def saved0131_0020 : PriceSearch.Saved ledger0131 ranks0131 :=
  PriceSearch.Saved.insert state0131_0012 verified0131_0012 (
    PriceSearch.Saved.insert state0131_0013 verified0131_0013 (
    PriceSearch.Saved.insert state0131_0014 verified0131_0014 (
    PriceSearch.Saved.insert state0131_0015 verified0131_0015 (
    PriceSearch.Saved.insert state0131_0016 verified0131_0016 (
    PriceSearch.Saved.insert state0131_0017 verified0131_0017 (
    PriceSearch.Saved.insert state0131_0018 verified0131_0018 (
    PriceSearch.Saved.insert state0131_0019 verified0131_0019 (
    PriceSearch.Saved.empty ledger0131 ranks0131))))))))

private theorem verified0131_0020 : state0131_0020.Tested ledger0131 ranks0131 :=
  saved0131_0020.completes state0131_0020 (by decide +kernel)

private def state0131_0021 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,3)],[0,1,2,4,5,6,7],203784192⟩

private theorem verified0131_0021 : state0131_0021.Tested ledger0131 ranks0131 :=
  by decide +kernel

private def state0131_0022 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,4)],[0,1,2,4,5,6,7],203784192⟩

private theorem verified0131_0022 : state0131_0022.Tested ledger0131 ranks0131 :=
  by decide +kernel

private def state0131_0023 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,2)],[0,1,2,4,5,6,7],208945152⟩

private theorem verified0131_0023 : state0131_0023.Tested ledger0131 ranks0131 :=
  by decide +kernel

private def state0131_0024 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],196902912⟩

private theorem verified0131_0024 : state0131_0024.Tested ledger0131 ranks0131 :=
  by decide +kernel

private def state0131_0025 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,6)],[0,1,2,4,5,6,7],199852032⟩

private theorem verified0131_0025 : state0131_0025.Tested ledger0131 ranks0131 :=
  by decide +kernel

private def state0131_0026 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,8)],[0,1,2,4,5,6,7],194691072⟩

private theorem verified0131_0026 : state0131_0026.Tested ledger0131 ranks0131 :=
  by decide +kernel

private def state0131_0027 : PriceSearch.SearchPosition := ledger0131.rootPosition

private def saved0131_0027 : PriceSearch.Saved ledger0131 ranks0131 :=
  PriceSearch.Saved.insert state0131_0020 verified0131_0020 (
    PriceSearch.Saved.insert state0131_0021 verified0131_0021 (
    PriceSearch.Saved.insert state0131_0022 verified0131_0022 (
    PriceSearch.Saved.insert state0131_0023 verified0131_0023 (
    PriceSearch.Saved.insert state0131_0024 verified0131_0024 (
    PriceSearch.Saved.insert state0131_0025 verified0131_0025 (
    PriceSearch.Saved.insert state0131_0026 verified0131_0026 (
    PriceSearch.Saved.empty ledger0131 ranks0131)))))))

private theorem verified0131_0027 : state0131_0027.Tested ledger0131 ranks0131 :=
  saved0131_0027.completes state0131_0027 (by decide +kernel)

theorem covered0131 : ledger0131.Certificate :=
  ledger0131.certificate_search ranks0131 checkedHeader0131 verified0131_0027

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0135 : ledger0135.sortedSlot ranks0135 0=true :=
  by decide +kernel

private theorem ordered_1_0135 : ledger0135.sortedSlot ranks0135 1=true :=
  by decide +kernel

private theorem ordered_2_0135 : ledger0135.sortedSlot ranks0135 2=true :=
  by decide +kernel

private theorem ordered_3_0135 : ledger0135.sortedSlot ranks0135 3=true :=
  by decide +kernel

private theorem ordered_4_0135 : ledger0135.sortedSlot ranks0135 4=true :=
  by decide +kernel

private theorem ordered_5_0135 : ledger0135.sortedSlot ranks0135 5=true :=
  by decide +kernel

private theorem ordered_6_0135 : ledger0135.sortedSlot ranks0135 6=true :=
  by decide +kernel

private theorem ordered_7_0135 : ledger0135.sortedSlot ranks0135 7=true :=
  by decide +kernel

private theorem names_0_0135 : ledger0135.coveredSlot ranks0135 0=true :=
  by decide +kernel

private theorem names_1_0135 : ledger0135.coveredSlot ranks0135 1=true :=
  by decide +kernel

private theorem names_2_0135 : ledger0135.coveredSlot ranks0135 2=true :=
  by decide +kernel

private theorem names_3_0135 : ledger0135.coveredSlot ranks0135 3=true :=
  by decide +kernel

private theorem names_4_0135 : ledger0135.coveredSlot ranks0135 4=true :=
  by decide +kernel

private theorem names_5_0135 : ledger0135.coveredSlot ranks0135 5=true :=
  by decide +kernel

private theorem names_6_0135 : ledger0135.coveredSlot ranks0135 6=true :=
  by decide +kernel

private theorem names_7_0135 : ledger0135.coveredSlot ranks0135 7=true :=
  by decide +kernel

private theorem checkedSlots0135 : ledger0135.slotChecks ranks0135=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0135.sortedSlot ranks0135 u && ledger0135.coveredSlot ranks0135 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0135,names_0_0135⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0135,names_1_0135⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0135,names_2_0135⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0135,names_3_0135⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0135,names_4_0135⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0135,names_5_0135⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0135,names_6_0135⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0135,names_7_0135⟩)

theorem covered0135 : ledger0135.Certificate :=
  ledger0135.certificate_fixed ranks0135 checkedSlots0135 (by decide +kernel)

private theorem ordered_0_0132 : ledger0132.sortedSlot ranks0132 0=true :=
  by decide +kernel

private theorem ordered_1_0132 : ledger0132.sortedSlot ranks0132 1=true :=
  by decide +kernel

private theorem ordered_2_0132 : ledger0132.sortedSlot ranks0132 2=true :=
  by decide +kernel

private theorem ordered_3_0132 : ledger0132.sortedSlot ranks0132 3=true :=
  by decide +kernel

private theorem ordered_4_0132 : ledger0132.sortedSlot ranks0132 4=true :=
  by decide +kernel

private theorem ordered_5_0132 : ledger0132.sortedSlot ranks0132 5=true :=
  by decide +kernel

private theorem ordered_6_0132 : ledger0132.sortedSlot ranks0132 6=true :=
  by decide +kernel

private theorem ordered_7_0132 : ledger0132.sortedSlot ranks0132 7=true :=
  by decide +kernel

private theorem names_0_0132 : ledger0132.coveredSlot ranks0132 0=true :=
  by decide +kernel

private theorem names_1_0132 : ledger0132.coveredSlot ranks0132 1=true :=
  by decide +kernel

private theorem names_2_0132 : ledger0132.coveredSlot ranks0132 2=true :=
  by decide +kernel

private theorem names_3_0132 : ledger0132.coveredSlot ranks0132 3=true :=
  by decide +kernel

private theorem names_4_0132 : ledger0132.coveredSlot ranks0132 4=true :=
  by decide +kernel

private theorem names_5_0132 : ledger0132.coveredSlot ranks0132 5=true :=
  by decide +kernel

private theorem names_6_0132 : ledger0132.coveredSlot ranks0132 6=true :=
  by decide +kernel

private theorem names_7_0132 : ledger0132.coveredSlot ranks0132 7=true :=
  by decide +kernel

private theorem checkedSlots0132 : ledger0132.slotChecks ranks0132=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0132.sortedSlot ranks0132 u && ledger0132.coveredSlot ranks0132 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0132,names_0_0132⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0132,names_1_0132⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0132,names_2_0132⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0132,names_3_0132⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0132,names_4_0132⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0132,names_5_0132⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0132,names_6_0132⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0132,names_7_0132⟩)

theorem covered0132 : ledger0132.Certificate :=
  ledger0132.certificate_fixed ranks0132 checkedSlots0132 (by decide +kernel)

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0145 : ledger0145.sortedSlot ranks0145 0=true :=
  by decide +kernel

private theorem ordered_1_0145 : ledger0145.sortedSlot ranks0145 1=true :=
  by decide +kernel

private theorem ordered_2_0145 : ledger0145.sortedSlot ranks0145 2=true :=
  by decide +kernel

private theorem ordered_3_0145 : ledger0145.sortedSlot ranks0145 3=true :=
  by decide +kernel

private theorem ordered_4_0145 : ledger0145.sortedSlot ranks0145 4=true :=
  by decide +kernel

private theorem ordered_5_0145 : ledger0145.sortedSlot ranks0145 5=true :=
  by decide +kernel

private theorem ordered_6_0145 : ledger0145.sortedSlot ranks0145 6=true :=
  by decide +kernel

private theorem ordered_7_0145 : ledger0145.sortedSlot ranks0145 7=true :=
  by decide +kernel

private theorem names_0_0145 : ledger0145.coveredSlot ranks0145 0=true :=
  by decide +kernel

private theorem names_1_0145 : ledger0145.coveredSlot ranks0145 1=true :=
  by decide +kernel

private theorem names_2_0145 : ledger0145.coveredSlot ranks0145 2=true :=
  by decide +kernel

private theorem names_3_0145 : ledger0145.coveredSlot ranks0145 3=true :=
  by decide +kernel

private theorem names_4_0145 : ledger0145.coveredSlot ranks0145 4=true :=
  by decide +kernel

private theorem names_5_0145 : ledger0145.coveredSlot ranks0145 5=true :=
  by decide +kernel

private theorem names_6_0145 : ledger0145.coveredSlot ranks0145 6=true :=
  by decide +kernel

private theorem names_7_0145 : ledger0145.coveredSlot ranks0145 7=true :=
  by decide +kernel

private theorem checkedSlots0145 : ledger0145.slotChecks ranks0145=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0145.sortedSlot ranks0145 u && ledger0145.coveredSlot ranks0145 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0145,names_0_0145⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0145,names_1_0145⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0145,names_2_0145⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0145,names_3_0145⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0145,names_4_0145⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0145,names_5_0145⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0145,names_6_0145⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0145,names_7_0145⟩)

private theorem pair0_1_0145 : ledger0145.rawTestPair ranks0145 0 1=true :=
  by decide +kernel

private theorem pair0_2_0145 : ledger0145.rawTestPair ranks0145 0 2=true :=
  by decide +kernel

private theorem pair0_3_0145 : ledger0145.rawTestPair ranks0145 0 3=true :=
  by decide +kernel

private theorem pair0_4_0145 : ledger0145.rawTestPair ranks0145 0 4=true :=
  by decide +kernel

private theorem pair0_5_0145 : ledger0145.rawTestPair ranks0145 0 5=true :=
  by decide +kernel

private theorem pair0_6_0145 : ledger0145.rawTestPair ranks0145 0 6=true :=
  by decide +kernel

private theorem pair0_7_0145 : ledger0145.rawTestPair ranks0145 0 7=true :=
  by decide +kernel

private theorem pairs0_0145 : (List.finRange 8).all (ledger0145.rawTestPair ranks0145 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0145.rawTestPair ranks0145 0)
    (by decide +kernel) pair0_1_0145 pair0_2_0145 pair0_3_0145 pair0_4_0145 pair0_5_0145 pair0_6_0145 pair0_7_0145

private theorem pairs1_0145 : (List.finRange 8).all (ledger0145.rawTestPair ranks0145 1)=true :=
  by decide +kernel

private theorem pairs2_0145 : (List.finRange 8).all (ledger0145.rawTestPair ranks0145 2)=true :=
  by decide +kernel

private theorem pairs3_0145 : (List.finRange 8).all (ledger0145.rawTestPair ranks0145 3)=true :=
  by decide +kernel

private theorem pairs4_0145 : (List.finRange 8).all (ledger0145.rawTestPair ranks0145 4)=true :=
  by decide +kernel

private theorem pairs5_0145 : (List.finRange 8).all (ledger0145.rawTestPair ranks0145 5)=true :=
  by decide +kernel

private theorem pairs6_0145 : (List.finRange 8).all (ledger0145.rawTestPair ranks0145 6)=true :=
  by decide +kernel

private theorem pairs7_0145 : (List.finRange 8).all (ledger0145.rawTestPair ranks0145 7)=true :=
  by decide +kernel

private theorem tail_0_0145 : ledger0145.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0145 : ledger0145.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0145 : ledger0145.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0145 : ledger0145.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0145 : ledger0145.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0145 : ledger0145.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0145 : ledger0145.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0145 : ledger0145.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0145 : ledger0145.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0145 : ledger0145.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0145 : ledger0145.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0145 : ledger0145.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0145 : ledger0145.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0145 : ledger0145.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0145 : ledger0145.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0145 : ledger0145.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0145 : ledger0145.searchHeader ranks0145=true :=
  ledger0145.header_of_parts ranks0145 checkedSlots0145
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0145.rawTestPair ranks0145 u)) pairs0_0145 pairs1_0145 pairs2_0145 pairs3_0145 pairs4_0145 pairs5_0145 pairs6_0145 pairs7_0145)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0145.tailWindow) tail_0_0145 tail_1_0145 tail_2_0145 tail_3_0145 tail_4_0145 tail_5_0145 tail_6_0145 tail_7_0145 tail_8_0145 tail_9_0145 tail_10_0145 tail_11_0145 tail_12_0145 tail_13_0145 tail_14_0145 tail_15_0145)

private def state0145_0000 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(6,1,4),(7,0,3)],[0,2],1356939264⟩

private theorem verified0145_0000 : state0145_0000.Tested ledger0145 ranks0145 :=
  by decide +kernel

private def state0145_0001 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(4,1,3),(5,0,4)],[0,2,6,7],919584768⟩

private def saved0145_0001 : PriceSearch.Saved ledger0145 ranks0145 :=
  PriceSearch.Saved.insert state0145_0000 verified0145_0000 (
    PriceSearch.Saved.empty ledger0145 ranks0145)

private theorem verified0145_0001 : state0145_0001.Tested ledger0145 ranks0145 :=
  saved0145_0001.completes state0145_0001 (by decide +kernel)

private def state0145_0002 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,3)],[0,2,5,6,7],711303168⟩

private def saved0145_0002 : PriceSearch.Saved ledger0145 ranks0145 :=
  PriceSearch.Saved.insert state0145_0001 verified0145_0001 (
    PriceSearch.Saved.empty ledger0145 ranks0145)

private theorem verified0145_0002 : state0145_0002.Tested ledger0145 ranks0145 :=
  saved0145_0002.completes state0145_0002 (by decide +kernel)

private def state0145_0003 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(4,1,10)],[0,2,5,6,7],651915264⟩

private theorem verified0145_0003 : state0145_0003.Tested ledger0145 ranks0145 :=
  by decide +kernel

private def state0145_0004 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,6)],[0,2,5,6,7],650379264⟩

private theorem verified0145_0004 : state0145_0004.Tested ledger0145 ranks0145 :=
  by decide +kernel

private def state0145_0005 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,9)],[0,2,5,6,7],646692864⟩

private theorem verified0145_0005 : state0145_0005.Tested ledger0145 ranks0145 :=
  by decide +kernel

private def state0145_0006 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],485179392⟩

private def saved0145_0006 : PriceSearch.Saved ledger0145 ranks0145 :=
  PriceSearch.Saved.insert state0145_0002 verified0145_0002 (
    PriceSearch.Saved.insert state0145_0003 verified0145_0003 (
    PriceSearch.Saved.insert state0145_0004 verified0145_0004 (
    PriceSearch.Saved.insert state0145_0005 verified0145_0005 (
    PriceSearch.Saved.empty ledger0145 ranks0145))))

private theorem verified0145_0006 : state0145_0006.Tested ledger0145 ranks0145 :=
  saved0145_0006.completes state0145_0006 (by decide +kernel)

private def state0145_0007 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,10)],[0,2,4,5,6,7],436635648⟩

private theorem verified0145_0007 : state0145_0007.Tested ledger0145 ranks0145 :=
  by decide +kernel

private def state0145_0008 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],436482048⟩

private theorem verified0145_0008 : state0145_0008.Tested ledger0145 ranks0145 :=
  by decide +kernel

private def state0145_0009 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],430989312⟩

private theorem verified0145_0009 : state0145_0009.Tested ledger0145 ranks0145 :=
  by decide +kernel

private def state0145_0010 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],438110208⟩

private theorem verified0145_0010 : state0145_0010.Tested ledger0145 ranks0145 :=
  by decide +kernel

private def state0145_0011 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],430245888⟩

private theorem verified0145_0011 : state0145_0011.Tested ledger0145 ranks0145 :=
  by decide +kernel

private def state0145_0012 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],430245888⟩

private theorem verified0145_0012 : state0145_0012.Tested ledger0145 ranks0145 :=
  by decide +kernel

private def state0145_0013 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],423763968⟩

private theorem verified0145_0013 : state0145_0013.Tested ledger0145 ranks0145 :=
  by decide +kernel

private def state0145_0014 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],261906432⟩

private def saved0145_0014 : PriceSearch.Saved ledger0145 ranks0145 :=
  PriceSearch.Saved.insert state0145_0006 verified0145_0006 (
    PriceSearch.Saved.insert state0145_0007 verified0145_0007 (
    PriceSearch.Saved.insert state0145_0008 verified0145_0008 (
    PriceSearch.Saved.insert state0145_0009 verified0145_0009 (
    PriceSearch.Saved.insert state0145_0010 verified0145_0010 (
    PriceSearch.Saved.insert state0145_0011 verified0145_0011 (
    PriceSearch.Saved.insert state0145_0012 verified0145_0012 (
    PriceSearch.Saved.insert state0145_0013 verified0145_0013 (
    PriceSearch.Saved.empty ledger0145 ranks0145))))))))

private theorem verified0145_0014 : state0145_0014.Tested ledger0145 ranks0145 :=
  saved0145_0014.completes state0145_0014 (by decide +kernel)

private def state0145_0015 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,2)],[0,1,2,4,5,6,7],204767232⟩

private theorem verified0145_0015 : state0145_0015.Tested ledger0145 ranks0145 :=
  by decide +kernel

private def state0145_0016 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,6)],[0,1,2,4,5,6,7],203292672⟩

private theorem verified0145_0016 : state0145_0016.Tested ledger0145 ranks0145 :=
  by decide +kernel

private def state0145_0017 : PriceSearch.SearchPosition := ledger0145.rootPosition

private def saved0145_0017 : PriceSearch.Saved ledger0145 ranks0145 :=
  PriceSearch.Saved.insert state0145_0014 verified0145_0014 (
    PriceSearch.Saved.insert state0145_0015 verified0145_0015 (
    PriceSearch.Saved.insert state0145_0016 verified0145_0016 (
    PriceSearch.Saved.empty ledger0145 ranks0145)))

private theorem verified0145_0017 : state0145_0017.Tested ledger0145 ranks0145 :=
  saved0145_0017.completes state0145_0017 (by decide +kernel)

theorem covered0145 : ledger0145.Certificate :=
  ledger0145.certificate_search ranks0145 checkedHeader0145 verified0145_0017

end Levine.BookPair.PriceChecks
