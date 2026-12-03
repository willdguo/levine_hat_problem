import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceData.Part073
import Levine.BookPairPriceData.Part083
import Levine.BookPairPriceRankData.Part073
import Levine.BookPairPriceRankData.Part083
import Levine.BookPairPriceSlotChecks


namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8291 : ledger8291.sortedSlot ranks8291 0=true :=
  by decide +kernel

private theorem ordered_1_8291 : ledger8291.sortedSlot ranks8291 1=true :=
  by decide +kernel

private theorem ordered_2_8291 : ledger8291.sortedSlot ranks8291 2=true :=
  by decide +kernel

private theorem ordered_3_8291 : ledger8291.sortedSlot ranks8291 3=true :=
  by decide +kernel

private theorem ordered_4_8291 : ledger8291.sortedSlot ranks8291 4=true :=
  by decide +kernel

private theorem ordered_5_8291 : ledger8291.sortedSlot ranks8291 5=true :=
  by decide +kernel

private theorem ordered_6_8291 : ledger8291.sortedSlot ranks8291 6=true :=
  by decide +kernel

private theorem ordered_7_8291 : ledger8291.sortedSlot ranks8291 7=true :=
  by decide +kernel

private theorem names_0_8291 : ledger8291.coveredSlot ranks8291 0=true :=
  by decide +kernel

private theorem names_1_8291 : ledger8291.coveredSlot ranks8291 1=true :=
  by decide +kernel

private theorem names_2_8291 : ledger8291.coveredSlot ranks8291 2=true :=
  by decide +kernel

private theorem names_3_8291 : ledger8291.coveredSlot ranks8291 3=true :=
  by decide +kernel

private theorem names_4_8291 : ledger8291.coveredSlot ranks8291 4=true :=
  by decide +kernel

private theorem names_5_8291 : ledger8291.coveredSlot ranks8291 5=true :=
  by decide +kernel

private theorem names_6_8291 : ledger8291.coveredSlot ranks8291 6=true :=
  by decide +kernel

private theorem names_7_8291 : ledger8291.coveredSlot ranks8291 7=true :=
  by decide +kernel

private theorem checkedSlots8291 : ledger8291.slotChecks ranks8291=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8291.sortedSlot ranks8291 u && ledger8291.coveredSlot ranks8291 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8291,names_0_8291⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8291,names_1_8291⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8291,names_2_8291⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8291,names_3_8291⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8291,names_4_8291⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8291,names_5_8291⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8291,names_6_8291⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8291,names_7_8291⟩)

private theorem pair0_1_8291 : ledger8291.rawTestPair ranks8291 0 1=true :=
  by decide +kernel

private theorem pair0_2_8291 : ledger8291.rawTestPair ranks8291 0 2=true :=
  by decide +kernel

private theorem pair0_3_8291 : ledger8291.rawTestPair ranks8291 0 3=true :=
  by decide +kernel

private theorem pairs0_8291 : (List.finRange 8).all (ledger8291.rawTestPair ranks8291 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8291.rawTestPair ranks8291 0)
    (by decide +kernel) pair0_1_8291 pair0_2_8291 pair0_3_8291 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_8291 : (List.finRange 8).all (ledger8291.rawTestPair ranks8291 1)=true :=
  by decide +kernel

private theorem pairs2_8291 : (List.finRange 8).all (ledger8291.rawTestPair ranks8291 2)=true :=
  by decide +kernel

private theorem pairs3_8291 : (List.finRange 8).all (ledger8291.rawTestPair ranks8291 3)=true :=
  by decide +kernel

private theorem pairs4_8291 : (List.finRange 8).all (ledger8291.rawTestPair ranks8291 4)=true :=
  by decide +kernel

private theorem pairs5_8291 : (List.finRange 8).all (ledger8291.rawTestPair ranks8291 5)=true :=
  by decide +kernel

private theorem pairs6_8291 : (List.finRange 8).all (ledger8291.rawTestPair ranks8291 6)=true :=
  by decide +kernel

private theorem pairs7_8291 : (List.finRange 8).all (ledger8291.rawTestPair ranks8291 7)=true :=
  by decide +kernel

private theorem tail_0_8291 : ledger8291.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8291 : ledger8291.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8291 : ledger8291.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8291 : ledger8291.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8291 : ledger8291.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8291 : ledger8291.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8291 : ledger8291.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8291 : ledger8291.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8291 : ledger8291.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8291 : ledger8291.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8291 : ledger8291.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8291 : ledger8291.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8291 : ledger8291.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8291 : ledger8291.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8291 : ledger8291.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8291 : ledger8291.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8291 : ledger8291.searchHeader ranks8291=true :=
  ledger8291.header_of_parts ranks8291 checkedSlots8291
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8291.rawTestPair ranks8291 u)) pairs0_8291 pairs1_8291 pairs2_8291 pairs3_8291 pairs4_8291 pairs5_8291 pairs6_8291 pairs7_8291)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8291.tailWindow) tail_0_8291 tail_1_8291 tail_2_8291 tail_3_8291 tail_4_8291 tail_5_8291 tail_6_8291 tail_7_8291 tail_8_8291 tail_9_8291 tail_10_8291 tail_11_8291 tail_12_8291 tail_13_8291 tail_14_8291 tail_15_8291)

theorem covered8291 : ledger8291.Certificate :=
  ledger8291.certificate_search ranks8291 checkedHeader8291 (by decide +kernel)

private theorem ordered_0_8318 : ledger8318.sortedSlot ranks8318 0=true :=
  by decide +kernel

private theorem ordered_1_8318 : ledger8318.sortedSlot ranks8318 1=true :=
  by decide +kernel

private theorem ordered_2_8318 : ledger8318.sortedSlot ranks8318 2=true :=
  by decide +kernel

private theorem ordered_3_8318 : ledger8318.sortedSlot ranks8318 3=true :=
  by decide +kernel

private theorem ordered_4_8318 : ledger8318.sortedSlot ranks8318 4=true :=
  by decide +kernel

private theorem ordered_5_8318 : ledger8318.sortedSlot ranks8318 5=true :=
  by decide +kernel

private theorem ordered_6_8318 : ledger8318.sortedSlot ranks8318 6=true :=
  by decide +kernel

private theorem ordered_7_8318 : ledger8318.sortedSlot ranks8318 7=true :=
  by decide +kernel

private theorem names_0_8318 : ledger8318.coveredSlot ranks8318 0=true :=
  by decide +kernel

private theorem names_1_8318 : ledger8318.coveredSlot ranks8318 1=true :=
  by decide +kernel

private theorem names_2_8318 : ledger8318.coveredSlot ranks8318 2=true :=
  by decide +kernel

private theorem names_3_8318 : ledger8318.coveredSlot ranks8318 3=true :=
  by decide +kernel

private theorem names_4_8318 : ledger8318.coveredSlot ranks8318 4=true :=
  by decide +kernel

private theorem names_5_8318 : ledger8318.coveredSlot ranks8318 5=true :=
  by decide +kernel

private theorem names_6_8318 : ledger8318.coveredSlot ranks8318 6=true :=
  by decide +kernel

private theorem names_7_8318 : ledger8318.coveredSlot ranks8318 7=true :=
  by decide +kernel

private theorem checkedSlots8318 : ledger8318.slotChecks ranks8318=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8318.sortedSlot ranks8318 u && ledger8318.coveredSlot ranks8318 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8318,names_0_8318⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8318,names_1_8318⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8318,names_2_8318⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8318,names_3_8318⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8318,names_4_8318⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8318,names_5_8318⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8318,names_6_8318⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8318,names_7_8318⟩)

private theorem pair0_1_8318 : ledger8318.rawTestPair ranks8318 0 1=true :=
  by decide +kernel

private theorem pair0_2_8318 : ledger8318.rawTestPair ranks8318 0 2=true :=
  by decide +kernel

private theorem pair0_3_8318 : ledger8318.rawTestPair ranks8318 0 3=true :=
  by decide +kernel

private theorem pairs0_8318 : (List.finRange 8).all (ledger8318.rawTestPair ranks8318 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8318.rawTestPair ranks8318 0)
    (by decide +kernel) pair0_1_8318 pair0_2_8318 pair0_3_8318 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_8318 : (List.finRange 8).all (ledger8318.rawTestPair ranks8318 1)=true :=
  by decide +kernel

private theorem pairs2_8318 : (List.finRange 8).all (ledger8318.rawTestPair ranks8318 2)=true :=
  by decide +kernel

private theorem pairs3_8318 : (List.finRange 8).all (ledger8318.rawTestPair ranks8318 3)=true :=
  by decide +kernel

private theorem pairs4_8318 : (List.finRange 8).all (ledger8318.rawTestPair ranks8318 4)=true :=
  by decide +kernel

private theorem pairs5_8318 : (List.finRange 8).all (ledger8318.rawTestPair ranks8318 5)=true :=
  by decide +kernel

private theorem pairs6_8318 : (List.finRange 8).all (ledger8318.rawTestPair ranks8318 6)=true :=
  by decide +kernel

private theorem pairs7_8318 : (List.finRange 8).all (ledger8318.rawTestPair ranks8318 7)=true :=
  by decide +kernel

private theorem tail_0_8318 : ledger8318.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8318 : ledger8318.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8318 : ledger8318.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8318 : ledger8318.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8318 : ledger8318.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8318 : ledger8318.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8318 : ledger8318.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8318 : ledger8318.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8318 : ledger8318.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8318 : ledger8318.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8318 : ledger8318.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8318 : ledger8318.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8318 : ledger8318.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8318 : ledger8318.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8318 : ledger8318.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8318 : ledger8318.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8318 : ledger8318.searchHeader ranks8318=true :=
  ledger8318.header_of_parts ranks8318 checkedSlots8318
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8318.rawTestPair ranks8318 u)) pairs0_8318 pairs1_8318 pairs2_8318 pairs3_8318 pairs4_8318 pairs5_8318 pairs6_8318 pairs7_8318)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8318.tailWindow) tail_0_8318 tail_1_8318 tail_2_8318 tail_3_8318 tail_4_8318 tail_5_8318 tail_6_8318 tail_7_8318 tail_8_8318 tail_9_8318 tail_10_8318 tail_11_8318 tail_12_8318 tail_13_8318 tail_14_8318 tail_15_8318)

theorem covered8318 : ledger8318.Certificate :=
  ledger8318.certificate_search ranks8318 checkedHeader8318 (by decide +kernel)

private theorem ordered_0_8292 : ledger8292.sortedSlot ranks8292 0=true :=
  by decide +kernel

private theorem ordered_1_8292 : ledger8292.sortedSlot ranks8292 1=true :=
  by decide +kernel

private theorem ordered_2_8292 : ledger8292.sortedSlot ranks8292 2=true :=
  by decide +kernel

private theorem ordered_3_8292 : ledger8292.sortedSlot ranks8292 3=true :=
  by decide +kernel

private theorem ordered_4_8292 : ledger8292.sortedSlot ranks8292 4=true :=
  by decide +kernel

private theorem ordered_5_8292 : ledger8292.sortedSlot ranks8292 5=true :=
  by decide +kernel

private theorem ordered_6_8292 : ledger8292.sortedSlot ranks8292 6=true :=
  by decide +kernel

private theorem ordered_7_8292 : ledger8292.sortedSlot ranks8292 7=true :=
  by decide +kernel

private theorem names_0_8292 : ledger8292.coveredSlot ranks8292 0=true :=
  by decide +kernel

private theorem names_1_8292 : ledger8292.coveredSlot ranks8292 1=true :=
  by decide +kernel

private theorem names_2_8292 : ledger8292.coveredSlot ranks8292 2=true :=
  by decide +kernel

private theorem names_3_8292 : ledger8292.coveredSlot ranks8292 3=true :=
  by decide +kernel

private theorem names_4_8292 : ledger8292.coveredSlot ranks8292 4=true :=
  by decide +kernel

private theorem names_5_8292 : ledger8292.coveredSlot ranks8292 5=true :=
  by decide +kernel

private theorem names_6_8292 : ledger8292.coveredSlot ranks8292 6=true :=
  by decide +kernel

private theorem names_7_8292 : ledger8292.coveredSlot ranks8292 7=true :=
  by decide +kernel

private theorem checkedSlots8292 : ledger8292.slotChecks ranks8292=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8292.sortedSlot ranks8292 u && ledger8292.coveredSlot ranks8292 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8292,names_0_8292⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8292,names_1_8292⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8292,names_2_8292⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8292,names_3_8292⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8292,names_4_8292⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8292,names_5_8292⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8292,names_6_8292⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8292,names_7_8292⟩)

private theorem pairs0_8292 : (List.finRange 8).all (ledger8292.rawTestPair ranks8292 0)=true :=
  by decide +kernel

private theorem pairs1_8292 : (List.finRange 8).all (ledger8292.rawTestPair ranks8292 1)=true :=
  by decide +kernel

private theorem pairs2_8292 : (List.finRange 8).all (ledger8292.rawTestPair ranks8292 2)=true :=
  by decide +kernel

private theorem pairs3_8292 : (List.finRange 8).all (ledger8292.rawTestPair ranks8292 3)=true :=
  by decide +kernel

private theorem pairs4_8292 : (List.finRange 8).all (ledger8292.rawTestPair ranks8292 4)=true :=
  by decide +kernel

private theorem pairs5_8292 : (List.finRange 8).all (ledger8292.rawTestPair ranks8292 5)=true :=
  by decide +kernel

private theorem pairs6_8292 : (List.finRange 8).all (ledger8292.rawTestPair ranks8292 6)=true :=
  by decide +kernel

private theorem pairs7_8292 : (List.finRange 8).all (ledger8292.rawTestPair ranks8292 7)=true :=
  by decide +kernel

private theorem tail_0_8292 : ledger8292.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8292 : ledger8292.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8292 : ledger8292.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8292 : ledger8292.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8292 : ledger8292.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8292 : ledger8292.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8292 : ledger8292.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8292 : ledger8292.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8292 : ledger8292.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8292 : ledger8292.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8292 : ledger8292.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8292 : ledger8292.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8292 : ledger8292.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8292 : ledger8292.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8292 : ledger8292.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8292 : ledger8292.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8292 : ledger8292.searchHeader ranks8292=true :=
  ledger8292.header_of_parts ranks8292 checkedSlots8292
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8292.rawTestPair ranks8292 u)) pairs0_8292 pairs1_8292 pairs2_8292 pairs3_8292 pairs4_8292 pairs5_8292 pairs6_8292 pairs7_8292)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8292.tailWindow) tail_0_8292 tail_1_8292 tail_2_8292 tail_3_8292 tail_4_8292 tail_5_8292 tail_6_8292 tail_7_8292 tail_8_8292 tail_9_8292 tail_10_8292 tail_11_8292 tail_12_8292 tail_13_8292 tail_14_8292 tail_15_8292)

theorem covered8292 : ledger8292.Certificate :=
  ledger8292.certificate_search ranks8292 checkedHeader8292 (by decide +kernel)

private theorem ordered_0_8308 : ledger8308.sortedSlot ranks8308 0=true :=
  by decide +kernel

private theorem ordered_1_8308 : ledger8308.sortedSlot ranks8308 1=true :=
  by decide +kernel

private theorem ordered_2_8308 : ledger8308.sortedSlot ranks8308 2=true :=
  by decide +kernel

private theorem ordered_3_8308 : ledger8308.sortedSlot ranks8308 3=true :=
  by decide +kernel

private theorem ordered_4_8308 : ledger8308.sortedSlot ranks8308 4=true :=
  by decide +kernel

private theorem ordered_5_8308 : ledger8308.sortedSlot ranks8308 5=true :=
  by decide +kernel

private theorem ordered_6_8308 : ledger8308.sortedSlot ranks8308 6=true :=
  by decide +kernel

private theorem ordered_7_8308 : ledger8308.sortedSlot ranks8308 7=true :=
  by decide +kernel

private theorem names_0_8308 : ledger8308.coveredSlot ranks8308 0=true :=
  by decide +kernel

private theorem names_1_8308 : ledger8308.coveredSlot ranks8308 1=true :=
  by decide +kernel

private theorem names_2_8308 : ledger8308.coveredSlot ranks8308 2=true :=
  by decide +kernel

private theorem names_3_8308 : ledger8308.coveredSlot ranks8308 3=true :=
  by decide +kernel

private theorem names_4_8308 : ledger8308.coveredSlot ranks8308 4=true :=
  by decide +kernel

private theorem names_5_8308 : ledger8308.coveredSlot ranks8308 5=true :=
  by decide +kernel

private theorem names_6_8308 : ledger8308.coveredSlot ranks8308 6=true :=
  by decide +kernel

private theorem names_7_8308 : ledger8308.coveredSlot ranks8308 7=true :=
  by decide +kernel

private theorem checkedSlots8308 : ledger8308.slotChecks ranks8308=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8308.sortedSlot ranks8308 u && ledger8308.coveredSlot ranks8308 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8308,names_0_8308⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8308,names_1_8308⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8308,names_2_8308⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8308,names_3_8308⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8308,names_4_8308⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8308,names_5_8308⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8308,names_6_8308⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8308,names_7_8308⟩)

private theorem pairs0_8308 : (List.finRange 8).all (ledger8308.rawTestPair ranks8308 0)=true :=
  by decide +kernel

private theorem pairs1_8308 : (List.finRange 8).all (ledger8308.rawTestPair ranks8308 1)=true :=
  by decide +kernel

private theorem pairs2_8308 : (List.finRange 8).all (ledger8308.rawTestPair ranks8308 2)=true :=
  by decide +kernel

private theorem pairs3_8308 : (List.finRange 8).all (ledger8308.rawTestPair ranks8308 3)=true :=
  by decide +kernel

private theorem pairs4_8308 : (List.finRange 8).all (ledger8308.rawTestPair ranks8308 4)=true :=
  by decide +kernel

private theorem pairs5_8308 : (List.finRange 8).all (ledger8308.rawTestPair ranks8308 5)=true :=
  by decide +kernel

private theorem pairs6_8308 : (List.finRange 8).all (ledger8308.rawTestPair ranks8308 6)=true :=
  by decide +kernel

private theorem pairs7_8308 : (List.finRange 8).all (ledger8308.rawTestPair ranks8308 7)=true :=
  by decide +kernel

private theorem tail_0_8308 : ledger8308.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8308 : ledger8308.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8308 : ledger8308.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8308 : ledger8308.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8308 : ledger8308.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8308 : ledger8308.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8308 : ledger8308.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8308 : ledger8308.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8308 : ledger8308.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8308 : ledger8308.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8308 : ledger8308.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8308 : ledger8308.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8308 : ledger8308.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8308 : ledger8308.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8308 : ledger8308.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8308 : ledger8308.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8308 : ledger8308.searchHeader ranks8308=true :=
  ledger8308.header_of_parts ranks8308 checkedSlots8308
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8308.rawTestPair ranks8308 u)) pairs0_8308 pairs1_8308 pairs2_8308 pairs3_8308 pairs4_8308 pairs5_8308 pairs6_8308 pairs7_8308)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8308.tailWindow) tail_0_8308 tail_1_8308 tail_2_8308 tail_3_8308 tail_4_8308 tail_5_8308 tail_6_8308 tail_7_8308 tail_8_8308 tail_9_8308 tail_10_8308 tail_11_8308 tail_12_8308 tail_13_8308 tail_14_8308 tail_15_8308)

theorem covered8308 : ledger8308.Certificate :=
  ledger8308.certificate_search ranks8308 checkedHeader8308 (by decide +kernel)

private theorem ordered_0_8309 : ledger8309.sortedSlot ranks8309 0=true :=
  by decide +kernel

private theorem ordered_1_8309 : ledger8309.sortedSlot ranks8309 1=true :=
  by decide +kernel

private theorem ordered_2_8309 : ledger8309.sortedSlot ranks8309 2=true :=
  by decide +kernel

private theorem ordered_3_8309 : ledger8309.sortedSlot ranks8309 3=true :=
  by decide +kernel

private theorem ordered_4_8309 : ledger8309.sortedSlot ranks8309 4=true :=
  by decide +kernel

private theorem ordered_5_8309 : ledger8309.sortedSlot ranks8309 5=true :=
  by decide +kernel

private theorem ordered_6_8309 : ledger8309.sortedSlot ranks8309 6=true :=
  by decide +kernel

private theorem ordered_7_8309 : ledger8309.sortedSlot ranks8309 7=true :=
  by decide +kernel

private theorem names_0_8309 : ledger8309.coveredSlot ranks8309 0=true :=
  by decide +kernel

private theorem names_1_8309 : ledger8309.coveredSlot ranks8309 1=true :=
  by decide +kernel

private theorem names_2_8309 : ledger8309.coveredSlot ranks8309 2=true :=
  by decide +kernel

private theorem names_3_8309 : ledger8309.coveredSlot ranks8309 3=true :=
  by decide +kernel

private theorem names_4_8309 : ledger8309.coveredSlot ranks8309 4=true :=
  by decide +kernel

private theorem names_5_8309 : ledger8309.coveredSlot ranks8309 5=true :=
  by decide +kernel

private theorem names_6_8309 : ledger8309.coveredSlot ranks8309 6=true :=
  by decide +kernel

private theorem names_7_8309 : ledger8309.coveredSlot ranks8309 7=true :=
  by decide +kernel

private theorem checkedSlots8309 : ledger8309.slotChecks ranks8309=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8309.sortedSlot ranks8309 u && ledger8309.coveredSlot ranks8309 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8309,names_0_8309⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8309,names_1_8309⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8309,names_2_8309⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8309,names_3_8309⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8309,names_4_8309⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8309,names_5_8309⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8309,names_6_8309⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8309,names_7_8309⟩)

private theorem pairs0_8309 : (List.finRange 8).all (ledger8309.rawTestPair ranks8309 0)=true :=
  by decide +kernel

private theorem pairs1_8309 : (List.finRange 8).all (ledger8309.rawTestPair ranks8309 1)=true :=
  by decide +kernel

private theorem pairs2_8309 : (List.finRange 8).all (ledger8309.rawTestPair ranks8309 2)=true :=
  by decide +kernel

private theorem pairs3_8309 : (List.finRange 8).all (ledger8309.rawTestPair ranks8309 3)=true :=
  by decide +kernel

private theorem pairs4_8309 : (List.finRange 8).all (ledger8309.rawTestPair ranks8309 4)=true :=
  by decide +kernel

private theorem pairs5_8309 : (List.finRange 8).all (ledger8309.rawTestPair ranks8309 5)=true :=
  by decide +kernel

private theorem pairs6_8309 : (List.finRange 8).all (ledger8309.rawTestPair ranks8309 6)=true :=
  by decide +kernel

private theorem pairs7_8309 : (List.finRange 8).all (ledger8309.rawTestPair ranks8309 7)=true :=
  by decide +kernel

private theorem tail_0_8309 : ledger8309.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8309 : ledger8309.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8309 : ledger8309.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8309 : ledger8309.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8309 : ledger8309.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8309 : ledger8309.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8309 : ledger8309.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8309 : ledger8309.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8309 : ledger8309.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8309 : ledger8309.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8309 : ledger8309.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8309 : ledger8309.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8309 : ledger8309.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8309 : ledger8309.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8309 : ledger8309.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8309 : ledger8309.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8309 : ledger8309.searchHeader ranks8309=true :=
  ledger8309.header_of_parts ranks8309 checkedSlots8309
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8309.rawTestPair ranks8309 u)) pairs0_8309 pairs1_8309 pairs2_8309 pairs3_8309 pairs4_8309 pairs5_8309 pairs6_8309 pairs7_8309)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8309.tailWindow) tail_0_8309 tail_1_8309 tail_2_8309 tail_3_8309 tail_4_8309 tail_5_8309 tail_6_8309 tail_7_8309 tail_8_8309 tail_9_8309 tail_10_8309 tail_11_8309 tail_12_8309 tail_13_8309 tail_14_8309 tail_15_8309)

theorem covered8309 : ledger8309.Certificate :=
  ledger8309.certificate_search ranks8309 checkedHeader8309 (by decide +kernel)

private theorem ordered_0_8305 : ledger8305.sortedSlot ranks8305 0=true :=
  by decide +kernel

private theorem ordered_1_8305 : ledger8305.sortedSlot ranks8305 1=true :=
  by decide +kernel

private theorem ordered_2_8305 : ledger8305.sortedSlot ranks8305 2=true :=
  by decide +kernel

private theorem ordered_3_8305 : ledger8305.sortedSlot ranks8305 3=true :=
  by decide +kernel

private theorem ordered_4_8305 : ledger8305.sortedSlot ranks8305 4=true :=
  by decide +kernel

private theorem ordered_5_8305 : ledger8305.sortedSlot ranks8305 5=true :=
  by decide +kernel

private theorem ordered_6_8305 : ledger8305.sortedSlot ranks8305 6=true :=
  by decide +kernel

private theorem ordered_7_8305 : ledger8305.sortedSlot ranks8305 7=true :=
  by decide +kernel

private theorem names_0_8305 : ledger8305.coveredSlot ranks8305 0=true :=
  by decide +kernel

private theorem names_1_8305 : ledger8305.coveredSlot ranks8305 1=true :=
  by decide +kernel

private theorem names_2_8305 : ledger8305.coveredSlot ranks8305 2=true :=
  by decide +kernel

private theorem names_3_8305 : ledger8305.coveredSlot ranks8305 3=true :=
  by decide +kernel

private theorem names_4_8305 : ledger8305.coveredSlot ranks8305 4=true :=
  by decide +kernel

private theorem names_5_8305 : ledger8305.coveredSlot ranks8305 5=true :=
  by decide +kernel

private theorem names_6_8305 : ledger8305.coveredSlot ranks8305 6=true :=
  by decide +kernel

private theorem names_7_8305 : ledger8305.coveredSlot ranks8305 7=true :=
  by decide +kernel

private theorem checkedSlots8305 : ledger8305.slotChecks ranks8305=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8305.sortedSlot ranks8305 u && ledger8305.coveredSlot ranks8305 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8305,names_0_8305⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8305,names_1_8305⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8305,names_2_8305⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8305,names_3_8305⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8305,names_4_8305⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8305,names_5_8305⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8305,names_6_8305⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8305,names_7_8305⟩)

private theorem pair0_1_8305 : ledger8305.rawTestPair ranks8305 0 1=true :=
  by decide +kernel

private theorem pair0_2_8305 : ledger8305.rawTestPair ranks8305 0 2=true :=
  by decide +kernel

private theorem pair0_3_8305 : ledger8305.rawTestPair ranks8305 0 3=true :=
  by decide +kernel

private theorem pair0_4_8305 : ledger8305.rawTestPair ranks8305 0 4=true :=
  by decide +kernel

private theorem pair0_5_8305 : ledger8305.rawTestPair ranks8305 0 5=true :=
  by decide +kernel

private theorem pair0_6_8305 : ledger8305.rawTestPair ranks8305 0 6=true :=
  by decide +kernel

private theorem pair0_7_8305 : ledger8305.rawTestPair ranks8305 0 7=true :=
  by decide +kernel

private theorem pairs0_8305 : (List.finRange 8).all (ledger8305.rawTestPair ranks8305 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8305.rawTestPair ranks8305 0)
    (by decide +kernel) pair0_1_8305 pair0_2_8305 pair0_3_8305 pair0_4_8305 pair0_5_8305 pair0_6_8305 pair0_7_8305

private theorem pairs1_8305 : (List.finRange 8).all (ledger8305.rawTestPair ranks8305 1)=true :=
  by decide +kernel

private theorem pairs2_8305 : (List.finRange 8).all (ledger8305.rawTestPair ranks8305 2)=true :=
  by decide +kernel

private theorem pairs3_8305 : (List.finRange 8).all (ledger8305.rawTestPair ranks8305 3)=true :=
  by decide +kernel

private theorem pairs4_8305 : (List.finRange 8).all (ledger8305.rawTestPair ranks8305 4)=true :=
  by decide +kernel

private theorem pairs5_8305 : (List.finRange 8).all (ledger8305.rawTestPair ranks8305 5)=true :=
  by decide +kernel

private theorem pairs6_8305 : (List.finRange 8).all (ledger8305.rawTestPair ranks8305 6)=true :=
  by decide +kernel

private theorem pairs7_8305 : (List.finRange 8).all (ledger8305.rawTestPair ranks8305 7)=true :=
  by decide +kernel

private theorem tail_0_8305 : ledger8305.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8305 : ledger8305.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8305 : ledger8305.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8305 : ledger8305.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8305 : ledger8305.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8305 : ledger8305.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8305 : ledger8305.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8305 : ledger8305.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8305 : ledger8305.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8305 : ledger8305.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8305 : ledger8305.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8305 : ledger8305.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8305 : ledger8305.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8305 : ledger8305.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8305 : ledger8305.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8305 : ledger8305.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8305 : ledger8305.searchHeader ranks8305=true :=
  ledger8305.header_of_parts ranks8305 checkedSlots8305
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8305.rawTestPair ranks8305 u)) pairs0_8305 pairs1_8305 pairs2_8305 pairs3_8305 pairs4_8305 pairs5_8305 pairs6_8305 pairs7_8305)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8305.tailWindow) tail_0_8305 tail_1_8305 tail_2_8305 tail_3_8305 tail_4_8305 tail_5_8305 tail_6_8305 tail_7_8305 tail_8_8305 tail_9_8305 tail_10_8305 tail_11_8305 tail_12_8305 tail_13_8305 tail_14_8305 tail_15_8305)

private def state8305_0000 : PriceSearch.SearchPosition := ledger8305.rootPosition

private theorem verified8305_0000 : state8305_0000.Tested ledger8305 ranks8305 :=
  by decide +kernel

theorem covered8305 : ledger8305.Certificate :=
  ledger8305.certificate_search ranks8305 checkedHeader8305 verified8305_0000

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8296 : ledger8296.sortedSlot ranks8296 0=true :=
  by decide +kernel

private theorem ordered_1_8296 : ledger8296.sortedSlot ranks8296 1=true :=
  by decide +kernel

private theorem ordered_2_8296 : ledger8296.sortedSlot ranks8296 2=true :=
  by decide +kernel

private theorem ordered_3_8296 : ledger8296.sortedSlot ranks8296 3=true :=
  by decide +kernel

private theorem ordered_4_8296 : ledger8296.sortedSlot ranks8296 4=true :=
  by decide +kernel

private theorem ordered_5_8296 : ledger8296.sortedSlot ranks8296 5=true :=
  by decide +kernel

private theorem ordered_6_8296 : ledger8296.sortedSlot ranks8296 6=true :=
  by decide +kernel

private theorem ordered_7_8296 : ledger8296.sortedSlot ranks8296 7=true :=
  by decide +kernel

private theorem names_0_8296 : ledger8296.coveredSlot ranks8296 0=true :=
  by decide +kernel

private theorem names_1_8296 : ledger8296.coveredSlot ranks8296 1=true :=
  by decide +kernel

private theorem names_2_8296 : ledger8296.coveredSlot ranks8296 2=true :=
  by decide +kernel

private theorem names_3_8296 : ledger8296.coveredSlot ranks8296 3=true :=
  by decide +kernel

private theorem names_4_8296 : ledger8296.coveredSlot ranks8296 4=true :=
  by decide +kernel

private theorem names_5_8296 : ledger8296.coveredSlot ranks8296 5=true :=
  by decide +kernel

private theorem names_6_8296 : ledger8296.coveredSlot ranks8296 6=true :=
  by decide +kernel

private theorem names_7_8296 : ledger8296.coveredSlot ranks8296 7=true :=
  by decide +kernel

private theorem checkedSlots8296 : ledger8296.slotChecks ranks8296=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8296.sortedSlot ranks8296 u && ledger8296.coveredSlot ranks8296 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8296,names_0_8296⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8296,names_1_8296⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8296,names_2_8296⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8296,names_3_8296⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8296,names_4_8296⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8296,names_5_8296⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8296,names_6_8296⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8296,names_7_8296⟩)

theorem covered8296 : ledger8296.Certificate :=
  ledger8296.certificate_fixed ranks8296 checkedSlots8296 (by decide +kernel)

private theorem ordered_0_8298 : ledger8298.sortedSlot ranks8298 0=true :=
  by decide +kernel

private theorem ordered_1_8298 : ledger8298.sortedSlot ranks8298 1=true :=
  by decide +kernel

private theorem ordered_2_8298 : ledger8298.sortedSlot ranks8298 2=true :=
  by decide +kernel

private theorem ordered_3_8298 : ledger8298.sortedSlot ranks8298 3=true :=
  by decide +kernel

private theorem ordered_4_8298 : ledger8298.sortedSlot ranks8298 4=true :=
  by decide +kernel

private theorem ordered_5_8298 : ledger8298.sortedSlot ranks8298 5=true :=
  by decide +kernel

private theorem ordered_6_8298 : ledger8298.sortedSlot ranks8298 6=true :=
  by decide +kernel

private theorem ordered_7_8298 : ledger8298.sortedSlot ranks8298 7=true :=
  by decide +kernel

private theorem names_0_8298 : ledger8298.coveredSlot ranks8298 0=true :=
  by decide +kernel

private theorem names_1_8298 : ledger8298.coveredSlot ranks8298 1=true :=
  by decide +kernel

private theorem names_2_8298 : ledger8298.coveredSlot ranks8298 2=true :=
  by decide +kernel

private theorem names_3_8298 : ledger8298.coveredSlot ranks8298 3=true :=
  by decide +kernel

private theorem names_4_8298 : ledger8298.coveredSlot ranks8298 4=true :=
  by decide +kernel

private theorem names_5_8298 : ledger8298.coveredSlot ranks8298 5=true :=
  by decide +kernel

private theorem names_6_8298 : ledger8298.coveredSlot ranks8298 6=true :=
  by decide +kernel

private theorem names_7_8298 : ledger8298.coveredSlot ranks8298 7=true :=
  by decide +kernel

private theorem checkedSlots8298 : ledger8298.slotChecks ranks8298=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8298.sortedSlot ranks8298 u && ledger8298.coveredSlot ranks8298 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8298,names_0_8298⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8298,names_1_8298⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8298,names_2_8298⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8298,names_3_8298⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8298,names_4_8298⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8298,names_5_8298⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8298,names_6_8298⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8298,names_7_8298⟩)

theorem covered8298 : ledger8298.Certificate :=
  ledger8298.certificate_fixed ranks8298 checkedSlots8298 (by decide +kernel)

private theorem ordered_0_8300 : ledger8300.sortedSlot ranks8300 0=true :=
  by decide +kernel

private theorem ordered_1_8300 : ledger8300.sortedSlot ranks8300 1=true :=
  by decide +kernel

private theorem ordered_2_8300 : ledger8300.sortedSlot ranks8300 2=true :=
  by decide +kernel

private theorem ordered_3_8300 : ledger8300.sortedSlot ranks8300 3=true :=
  by decide +kernel

private theorem ordered_4_8300 : ledger8300.sortedSlot ranks8300 4=true :=
  by decide +kernel

private theorem ordered_5_8300 : ledger8300.sortedSlot ranks8300 5=true :=
  by decide +kernel

private theorem ordered_6_8300 : ledger8300.sortedSlot ranks8300 6=true :=
  by decide +kernel

private theorem ordered_7_8300 : ledger8300.sortedSlot ranks8300 7=true :=
  by decide +kernel

private theorem names_0_8300 : ledger8300.coveredSlot ranks8300 0=true :=
  by decide +kernel

private theorem names_1_8300 : ledger8300.coveredSlot ranks8300 1=true :=
  by decide +kernel

private theorem names_2_8300 : ledger8300.coveredSlot ranks8300 2=true :=
  by decide +kernel

private theorem names_3_8300 : ledger8300.coveredSlot ranks8300 3=true :=
  by decide +kernel

private theorem names_4_8300 : ledger8300.coveredSlot ranks8300 4=true :=
  by decide +kernel

private theorem names_5_8300 : ledger8300.coveredSlot ranks8300 5=true :=
  by decide +kernel

private theorem names_6_8300 : ledger8300.coveredSlot ranks8300 6=true :=
  by decide +kernel

private theorem names_7_8300 : ledger8300.coveredSlot ranks8300 7=true :=
  by decide +kernel

private theorem checkedSlots8300 : ledger8300.slotChecks ranks8300=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8300.sortedSlot ranks8300 u && ledger8300.coveredSlot ranks8300 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8300,names_0_8300⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8300,names_1_8300⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8300,names_2_8300⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8300,names_3_8300⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8300,names_4_8300⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8300,names_5_8300⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8300,names_6_8300⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8300,names_7_8300⟩)

theorem covered8300 : ledger8300.Certificate :=
  ledger8300.certificate_fixed ranks8300 checkedSlots8300 (by decide +kernel)

private theorem ordered_0_8306 : ledger8306.sortedSlot ranks8306 0=true :=
  by decide +kernel

private theorem ordered_1_8306 : ledger8306.sortedSlot ranks8306 1=true :=
  by decide +kernel

private theorem ordered_2_8306 : ledger8306.sortedSlot ranks8306 2=true :=
  by decide +kernel

private theorem ordered_3_8306 : ledger8306.sortedSlot ranks8306 3=true :=
  by decide +kernel

private theorem ordered_4_8306 : ledger8306.sortedSlot ranks8306 4=true :=
  by decide +kernel

private theorem ordered_5_8306 : ledger8306.sortedSlot ranks8306 5=true :=
  by decide +kernel

private theorem ordered_6_8306 : ledger8306.sortedSlot ranks8306 6=true :=
  by decide +kernel

private theorem ordered_7_8306 : ledger8306.sortedSlot ranks8306 7=true :=
  by decide +kernel

private theorem names_0_8306 : ledger8306.coveredSlot ranks8306 0=true :=
  by decide +kernel

private theorem names_1_8306 : ledger8306.coveredSlot ranks8306 1=true :=
  by decide +kernel

private theorem names_2_8306 : ledger8306.coveredSlot ranks8306 2=true :=
  by decide +kernel

private theorem names_3_8306 : ledger8306.coveredSlot ranks8306 3=true :=
  by decide +kernel

private theorem names_4_8306 : ledger8306.coveredSlot ranks8306 4=true :=
  by decide +kernel

private theorem names_5_8306 : ledger8306.coveredSlot ranks8306 5=true :=
  by decide +kernel

private theorem names_6_8306 : ledger8306.coveredSlot ranks8306 6=true :=
  by decide +kernel

private theorem names_7_8306 : ledger8306.coveredSlot ranks8306 7=true :=
  by decide +kernel

private theorem checkedSlots8306 : ledger8306.slotChecks ranks8306=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8306.sortedSlot ranks8306 u && ledger8306.coveredSlot ranks8306 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8306,names_0_8306⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8306,names_1_8306⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8306,names_2_8306⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8306,names_3_8306⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8306,names_4_8306⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8306,names_5_8306⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8306,names_6_8306⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8306,names_7_8306⟩)

theorem covered8306 : ledger8306.Certificate :=
  ledger8306.certificate_fixed ranks8306 checkedSlots8306 (by decide +kernel)

private theorem ordered_0_8304 : ledger8304.sortedSlot ranks8304 0=true :=
  by decide +kernel

private theorem ordered_1_8304 : ledger8304.sortedSlot ranks8304 1=true :=
  by decide +kernel

private theorem ordered_2_8304 : ledger8304.sortedSlot ranks8304 2=true :=
  by decide +kernel

private theorem ordered_3_8304 : ledger8304.sortedSlot ranks8304 3=true :=
  by decide +kernel

private theorem ordered_4_8304 : ledger8304.sortedSlot ranks8304 4=true :=
  by decide +kernel

private theorem ordered_5_8304 : ledger8304.sortedSlot ranks8304 5=true :=
  by decide +kernel

private theorem ordered_6_8304 : ledger8304.sortedSlot ranks8304 6=true :=
  by decide +kernel

private theorem ordered_7_8304 : ledger8304.sortedSlot ranks8304 7=true :=
  by decide +kernel

private theorem names_0_8304 : ledger8304.coveredSlot ranks8304 0=true :=
  by decide +kernel

private theorem names_1_8304 : ledger8304.coveredSlot ranks8304 1=true :=
  by decide +kernel

private theorem names_2_8304 : ledger8304.coveredSlot ranks8304 2=true :=
  by decide +kernel

private theorem names_3_8304 : ledger8304.coveredSlot ranks8304 3=true :=
  by decide +kernel

private theorem names_4_8304 : ledger8304.coveredSlot ranks8304 4=true :=
  by decide +kernel

private theorem names_5_8304 : ledger8304.coveredSlot ranks8304 5=true :=
  by decide +kernel

private theorem names_6_8304 : ledger8304.coveredSlot ranks8304 6=true :=
  by decide +kernel

private theorem names_7_8304 : ledger8304.coveredSlot ranks8304 7=true :=
  by decide +kernel

private theorem checkedSlots8304 : ledger8304.slotChecks ranks8304=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8304.sortedSlot ranks8304 u && ledger8304.coveredSlot ranks8304 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8304,names_0_8304⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8304,names_1_8304⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8304,names_2_8304⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8304,names_3_8304⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8304,names_4_8304⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8304,names_5_8304⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8304,names_6_8304⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8304,names_7_8304⟩)

theorem covered8304 : ledger8304.Certificate :=
  ledger8304.certificate_fixed ranks8304 checkedSlots8304 (by decide +kernel)

private theorem ordered_0_8311 : ledger8311.sortedSlot ranks8311 0=true :=
  by decide +kernel

private theorem ordered_1_8311 : ledger8311.sortedSlot ranks8311 1=true :=
  by decide +kernel

private theorem ordered_2_8311 : ledger8311.sortedSlot ranks8311 2=true :=
  by decide +kernel

private theorem ordered_3_8311 : ledger8311.sortedSlot ranks8311 3=true :=
  by decide +kernel

private theorem ordered_4_8311 : ledger8311.sortedSlot ranks8311 4=true :=
  by decide +kernel

private theorem ordered_5_8311 : ledger8311.sortedSlot ranks8311 5=true :=
  by decide +kernel

private theorem ordered_6_8311 : ledger8311.sortedSlot ranks8311 6=true :=
  by decide +kernel

private theorem ordered_7_8311 : ledger8311.sortedSlot ranks8311 7=true :=
  by decide +kernel

private theorem names_0_8311 : ledger8311.coveredSlot ranks8311 0=true :=
  by decide +kernel

private theorem names_1_8311 : ledger8311.coveredSlot ranks8311 1=true :=
  by decide +kernel

private theorem names_2_8311 : ledger8311.coveredSlot ranks8311 2=true :=
  by decide +kernel

private theorem names_3_8311 : ledger8311.coveredSlot ranks8311 3=true :=
  by decide +kernel

private theorem names_4_8311 : ledger8311.coveredSlot ranks8311 4=true :=
  by decide +kernel

private theorem names_5_8311 : ledger8311.coveredSlot ranks8311 5=true :=
  by decide +kernel

private theorem names_6_8311 : ledger8311.coveredSlot ranks8311 6=true :=
  by decide +kernel

private theorem names_7_8311 : ledger8311.coveredSlot ranks8311 7=true :=
  by decide +kernel

private theorem checkedSlots8311 : ledger8311.slotChecks ranks8311=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8311.sortedSlot ranks8311 u && ledger8311.coveredSlot ranks8311 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8311,names_0_8311⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8311,names_1_8311⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8311,names_2_8311⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8311,names_3_8311⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8311,names_4_8311⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8311,names_5_8311⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8311,names_6_8311⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8311,names_7_8311⟩)

theorem covered8311 : ledger8311.Certificate :=
  ledger8311.certificate_fixed ranks8311 checkedSlots8311 (by decide +kernel)

private theorem ordered_0_8290 : ledger8290.sortedSlot ranks8290 0=true :=
  by decide +kernel

private theorem ordered_1_8290 : ledger8290.sortedSlot ranks8290 1=true :=
  by decide +kernel

private theorem ordered_2_8290 : ledger8290.sortedSlot ranks8290 2=true :=
  by decide +kernel

private theorem ordered_3_8290 : ledger8290.sortedSlot ranks8290 3=true :=
  by decide +kernel

private theorem ordered_4_8290 : ledger8290.sortedSlot ranks8290 4=true :=
  by decide +kernel

private theorem ordered_5_8290 : ledger8290.sortedSlot ranks8290 5=true :=
  by decide +kernel

private theorem ordered_6_8290 : ledger8290.sortedSlot ranks8290 6=true :=
  by decide +kernel

private theorem ordered_7_8290 : ledger8290.sortedSlot ranks8290 7=true :=
  by decide +kernel

private theorem names_0_8290 : ledger8290.coveredSlot ranks8290 0=true :=
  by decide +kernel

private theorem names_1_8290 : ledger8290.coveredSlot ranks8290 1=true :=
  by decide +kernel

private theorem names_2_8290 : ledger8290.coveredSlot ranks8290 2=true :=
  by decide +kernel

private theorem names_3_8290 : ledger8290.coveredSlot ranks8290 3=true :=
  by decide +kernel

private theorem names_4_8290 : ledger8290.coveredSlot ranks8290 4=true :=
  by decide +kernel

private theorem names_5_8290 : ledger8290.coveredSlot ranks8290 5=true :=
  by decide +kernel

private theorem names_6_8290 : ledger8290.coveredSlot ranks8290 6=true :=
  by decide +kernel

private theorem names_7_8290 : ledger8290.coveredSlot ranks8290 7=true :=
  by decide +kernel

private theorem checkedSlots8290 : ledger8290.slotChecks ranks8290=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8290.sortedSlot ranks8290 u && ledger8290.coveredSlot ranks8290 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8290,names_0_8290⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8290,names_1_8290⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8290,names_2_8290⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8290,names_3_8290⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8290,names_4_8290⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8290,names_5_8290⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8290,names_6_8290⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8290,names_7_8290⟩)

theorem covered8290 : ledger8290.Certificate :=
  ledger8290.certificate_fixed ranks8290 checkedSlots8290 (by decide +kernel)

private theorem ordered_0_8315 : ledger8315.sortedSlot ranks8315 0=true :=
  by decide +kernel

private theorem ordered_1_8315 : ledger8315.sortedSlot ranks8315 1=true :=
  by decide +kernel

private theorem ordered_2_8315 : ledger8315.sortedSlot ranks8315 2=true :=
  by decide +kernel

private theorem ordered_3_8315 : ledger8315.sortedSlot ranks8315 3=true :=
  by decide +kernel

private theorem ordered_4_8315 : ledger8315.sortedSlot ranks8315 4=true :=
  by decide +kernel

private theorem ordered_5_8315 : ledger8315.sortedSlot ranks8315 5=true :=
  by decide +kernel

private theorem ordered_6_8315 : ledger8315.sortedSlot ranks8315 6=true :=
  by decide +kernel

private theorem ordered_7_8315 : ledger8315.sortedSlot ranks8315 7=true :=
  by decide +kernel

private theorem names_0_8315 : ledger8315.coveredSlot ranks8315 0=true :=
  by decide +kernel

private theorem names_1_8315 : ledger8315.coveredSlot ranks8315 1=true :=
  by decide +kernel

private theorem names_2_8315 : ledger8315.coveredSlot ranks8315 2=true :=
  by decide +kernel

private theorem names_3_8315 : ledger8315.coveredSlot ranks8315 3=true :=
  by decide +kernel

private theorem names_4_8315 : ledger8315.coveredSlot ranks8315 4=true :=
  by decide +kernel

private theorem names_5_8315 : ledger8315.coveredSlot ranks8315 5=true :=
  by decide +kernel

private theorem names_6_8315 : ledger8315.coveredSlot ranks8315 6=true :=
  by decide +kernel

private theorem names_7_8315 : ledger8315.coveredSlot ranks8315 7=true :=
  by decide +kernel

private theorem checkedSlots8315 : ledger8315.slotChecks ranks8315=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8315.sortedSlot ranks8315 u && ledger8315.coveredSlot ranks8315 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8315,names_0_8315⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8315,names_1_8315⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8315,names_2_8315⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8315,names_3_8315⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8315,names_4_8315⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8315,names_5_8315⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8315,names_6_8315⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8315,names_7_8315⟩)

theorem covered8315 : ledger8315.Certificate :=
  ledger8315.certificate_fixed ranks8315 checkedSlots8315 (by decide +kernel)

private theorem ordered_0_8297 : ledger8297.sortedSlot ranks8297 0=true :=
  by decide +kernel

private theorem ordered_1_8297 : ledger8297.sortedSlot ranks8297 1=true :=
  by decide +kernel

private theorem ordered_2_8297 : ledger8297.sortedSlot ranks8297 2=true :=
  by decide +kernel

private theorem ordered_3_8297 : ledger8297.sortedSlot ranks8297 3=true :=
  by decide +kernel

private theorem ordered_4_8297 : ledger8297.sortedSlot ranks8297 4=true :=
  by decide +kernel

private theorem ordered_5_8297 : ledger8297.sortedSlot ranks8297 5=true :=
  by decide +kernel

private theorem ordered_6_8297 : ledger8297.sortedSlot ranks8297 6=true :=
  by decide +kernel

private theorem ordered_7_8297 : ledger8297.sortedSlot ranks8297 7=true :=
  by decide +kernel

private theorem names_0_8297 : ledger8297.coveredSlot ranks8297 0=true :=
  by decide +kernel

private theorem names_1_8297 : ledger8297.coveredSlot ranks8297 1=true :=
  by decide +kernel

private theorem names_2_8297 : ledger8297.coveredSlot ranks8297 2=true :=
  by decide +kernel

private theorem names_3_8297 : ledger8297.coveredSlot ranks8297 3=true :=
  by decide +kernel

private theorem names_4_8297 : ledger8297.coveredSlot ranks8297 4=true :=
  by decide +kernel

private theorem names_5_8297 : ledger8297.coveredSlot ranks8297 5=true :=
  by decide +kernel

private theorem names_6_8297 : ledger8297.coveredSlot ranks8297 6=true :=
  by decide +kernel

private theorem names_7_8297 : ledger8297.coveredSlot ranks8297 7=true :=
  by decide +kernel

private theorem checkedSlots8297 : ledger8297.slotChecks ranks8297=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8297.sortedSlot ranks8297 u && ledger8297.coveredSlot ranks8297 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8297,names_0_8297⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8297,names_1_8297⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8297,names_2_8297⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8297,names_3_8297⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8297,names_4_8297⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8297,names_5_8297⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8297,names_6_8297⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8297,names_7_8297⟩)

theorem covered8297 : ledger8297.Certificate :=
  ledger8297.certificate_fixed ranks8297 checkedSlots8297 (by decide +kernel)

private theorem ordered_0_8293 : ledger8293.sortedSlot ranks8293 0=true :=
  by decide +kernel

private theorem ordered_1_8293 : ledger8293.sortedSlot ranks8293 1=true :=
  by decide +kernel

private theorem ordered_2_8293 : ledger8293.sortedSlot ranks8293 2=true :=
  by decide +kernel

private theorem ordered_3_8293 : ledger8293.sortedSlot ranks8293 3=true :=
  by decide +kernel

private theorem ordered_4_8293 : ledger8293.sortedSlot ranks8293 4=true :=
  by decide +kernel

private theorem ordered_5_8293 : ledger8293.sortedSlot ranks8293 5=true :=
  by decide +kernel

private theorem ordered_6_8293 : ledger8293.sortedSlot ranks8293 6=true :=
  by decide +kernel

private theorem ordered_7_8293 : ledger8293.sortedSlot ranks8293 7=true :=
  by decide +kernel

private theorem names_0_8293 : ledger8293.coveredSlot ranks8293 0=true :=
  by decide +kernel

private theorem names_1_8293 : ledger8293.coveredSlot ranks8293 1=true :=
  by decide +kernel

private theorem names_2_8293 : ledger8293.coveredSlot ranks8293 2=true :=
  by decide +kernel

private theorem names_3_8293 : ledger8293.coveredSlot ranks8293 3=true :=
  by decide +kernel

private theorem names_4_8293 : ledger8293.coveredSlot ranks8293 4=true :=
  by decide +kernel

private theorem names_5_8293 : ledger8293.coveredSlot ranks8293 5=true :=
  by decide +kernel

private theorem names_6_8293 : ledger8293.coveredSlot ranks8293 6=true :=
  by decide +kernel

private theorem names_7_8293 : ledger8293.coveredSlot ranks8293 7=true :=
  by decide +kernel

private theorem checkedSlots8293 : ledger8293.slotChecks ranks8293=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8293.sortedSlot ranks8293 u && ledger8293.coveredSlot ranks8293 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8293,names_0_8293⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8293,names_1_8293⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8293,names_2_8293⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8293,names_3_8293⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8293,names_4_8293⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8293,names_5_8293⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8293,names_6_8293⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8293,names_7_8293⟩)

theorem covered8293 : ledger8293.Certificate :=
  ledger8293.certificate_fixed ranks8293 checkedSlots8293 (by decide +kernel)

end Levine.BookPair.PriceChecks
