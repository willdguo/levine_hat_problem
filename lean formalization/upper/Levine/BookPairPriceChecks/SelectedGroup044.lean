import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceData.Part072
import Levine.BookPairPriceData.Part082
import Levine.BookPairPriceRankData.Part072
import Levine.BookPairPriceRankData.Part082
import Levine.BookPairPriceSlotChecks


namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8265 : ledger8265.sortedSlot ranks8265 0=true :=
  by kernel_check_true

private theorem ordered_1_8265 : ledger8265.sortedSlot ranks8265 1=true :=
  by kernel_check_true

private theorem ordered_2_8265 : ledger8265.sortedSlot ranks8265 2=true :=
  by kernel_check_true

private theorem ordered_3_8265 : ledger8265.sortedSlot ranks8265 3=true :=
  by kernel_check_true

private theorem ordered_4_8265 : ledger8265.sortedSlot ranks8265 4=true :=
  by kernel_check_true

private theorem ordered_5_8265 : ledger8265.sortedSlot ranks8265 5=true :=
  by kernel_check_true

private theorem ordered_6_8265 : ledger8265.sortedSlot ranks8265 6=true :=
  by kernel_check_true

private theorem ordered_7_8265 : ledger8265.sortedSlot ranks8265 7=true :=
  by kernel_check_true

private theorem names_0_8265 : ledger8265.coveredSlot ranks8265 0=true :=
  by kernel_check_true

private theorem names_1_8265 : ledger8265.coveredSlot ranks8265 1=true :=
  by kernel_check_true

private theorem names_2_8265 : ledger8265.coveredSlot ranks8265 2=true :=
  by kernel_check_true

private theorem names_3_8265 : ledger8265.coveredSlot ranks8265 3=true :=
  by kernel_check_true

private theorem names_4_8265 : ledger8265.coveredSlot ranks8265 4=true :=
  by kernel_check_true

private theorem names_5_8265 : ledger8265.coveredSlot ranks8265 5=true :=
  by kernel_check_true

private theorem names_6_8265 : ledger8265.coveredSlot ranks8265 6=true :=
  by kernel_check_true

private theorem names_7_8265 : ledger8265.coveredSlot ranks8265 7=true :=
  by kernel_check_true

private theorem checkedSlots8265 : ledger8265.slotChecks ranks8265=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8265.sortedSlot ranks8265 u && ledger8265.coveredSlot ranks8265 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8265,names_0_8265⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8265,names_1_8265⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8265,names_2_8265⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8265,names_3_8265⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8265,names_4_8265⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8265,names_5_8265⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8265,names_6_8265⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8265,names_7_8265⟩)

private theorem pairs0_8265 : (List.finRange 8).all (ledger8265.rawTestPair ranks8265 0)=true :=
  by kernel_check_true

private theorem pairs1_8265 : (List.finRange 8).all (ledger8265.rawTestPair ranks8265 1)=true :=
  by kernel_check_true

private theorem pairs2_8265 : (List.finRange 8).all (ledger8265.rawTestPair ranks8265 2)=true :=
  by kernel_check_true

private theorem pairs3_8265 : (List.finRange 8).all (ledger8265.rawTestPair ranks8265 3)=true :=
  by kernel_check_true

private theorem pairs4_8265 : (List.finRange 8).all (ledger8265.rawTestPair ranks8265 4)=true :=
  by kernel_check_true

private theorem pairs5_8265 : (List.finRange 8).all (ledger8265.rawTestPair ranks8265 5)=true :=
  by kernel_check_true

private theorem pairs6_8265 : (List.finRange 8).all (ledger8265.rawTestPair ranks8265 6)=true :=
  by kernel_check_true

private theorem pairs7_8265 : (List.finRange 8).all (ledger8265.rawTestPair ranks8265 7)=true :=
  by kernel_check_true

private theorem tail_0_8265 : ledger8265.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8265 : ledger8265.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8265 : ledger8265.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8265 : ledger8265.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8265 : ledger8265.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8265 : ledger8265.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8265 : ledger8265.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8265 : ledger8265.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8265 : ledger8265.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8265 : ledger8265.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8265 : ledger8265.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8265 : ledger8265.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8265 : ledger8265.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8265 : ledger8265.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8265 : ledger8265.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8265 : ledger8265.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8265 : ledger8265.searchHeader ranks8265=true :=
  ledger8265.header_of_parts ranks8265 checkedSlots8265
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8265.rawTestPair ranks8265 u)) pairs0_8265 pairs1_8265 pairs2_8265 pairs3_8265 pairs4_8265 pairs5_8265 pairs6_8265 pairs7_8265)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8265.tailWindow) tail_0_8265 tail_1_8265 tail_2_8265 tail_3_8265 tail_4_8265 tail_5_8265 tail_6_8265 tail_7_8265 tail_8_8265 tail_9_8265 tail_10_8265 tail_11_8265 tail_12_8265 tail_13_8265 tail_14_8265 tail_15_8265)

theorem covered8265 : ledger8265.Certificate :=
  ledger8265.certificate_search ranks8265 checkedHeader8265 (by decide +kernel)

private theorem ordered_0_8272 : ledger8272.sortedSlot ranks8272 0=true :=
  by kernel_check_true

private theorem ordered_1_8272 : ledger8272.sortedSlot ranks8272 1=true :=
  by kernel_check_true

private theorem ordered_2_8272 : ledger8272.sortedSlot ranks8272 2=true :=
  by kernel_check_true

private theorem ordered_3_8272 : ledger8272.sortedSlot ranks8272 3=true :=
  by kernel_check_true

private theorem ordered_4_8272 : ledger8272.sortedSlot ranks8272 4=true :=
  by kernel_check_true

private theorem ordered_5_8272 : ledger8272.sortedSlot ranks8272 5=true :=
  by kernel_check_true

private theorem ordered_6_8272 : ledger8272.sortedSlot ranks8272 6=true :=
  by kernel_check_true

private theorem ordered_7_8272 : ledger8272.sortedSlot ranks8272 7=true :=
  by kernel_check_true

private theorem names_0_8272 : ledger8272.coveredSlot ranks8272 0=true :=
  by kernel_check_true

private theorem names_1_8272 : ledger8272.coveredSlot ranks8272 1=true :=
  by kernel_check_true

private theorem names_2_8272 : ledger8272.coveredSlot ranks8272 2=true :=
  by kernel_check_true

private theorem names_3_8272 : ledger8272.coveredSlot ranks8272 3=true :=
  by kernel_check_true

private theorem names_4_8272 : ledger8272.coveredSlot ranks8272 4=true :=
  by kernel_check_true

private theorem names_5_8272 : ledger8272.coveredSlot ranks8272 5=true :=
  by kernel_check_true

private theorem names_6_8272 : ledger8272.coveredSlot ranks8272 6=true :=
  by kernel_check_true

private theorem names_7_8272 : ledger8272.coveredSlot ranks8272 7=true :=
  by kernel_check_true

private theorem checkedSlots8272 : ledger8272.slotChecks ranks8272=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8272.sortedSlot ranks8272 u && ledger8272.coveredSlot ranks8272 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8272,names_0_8272⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8272,names_1_8272⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8272,names_2_8272⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8272,names_3_8272⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8272,names_4_8272⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8272,names_5_8272⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8272,names_6_8272⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8272,names_7_8272⟩)

private theorem pairs0_8272 : (List.finRange 8).all (ledger8272.rawTestPair ranks8272 0)=true :=
  by kernel_check_true

private theorem pairs1_8272 : (List.finRange 8).all (ledger8272.rawTestPair ranks8272 1)=true :=
  by kernel_check_true

private theorem pairs2_8272 : (List.finRange 8).all (ledger8272.rawTestPair ranks8272 2)=true :=
  by kernel_check_true

private theorem pairs3_8272 : (List.finRange 8).all (ledger8272.rawTestPair ranks8272 3)=true :=
  by kernel_check_true

private theorem pairs4_8272 : (List.finRange 8).all (ledger8272.rawTestPair ranks8272 4)=true :=
  by kernel_check_true

private theorem pairs5_8272 : (List.finRange 8).all (ledger8272.rawTestPair ranks8272 5)=true :=
  by kernel_check_true

private theorem pairs6_8272 : (List.finRange 8).all (ledger8272.rawTestPair ranks8272 6)=true :=
  by kernel_check_true

private theorem pairs7_8272 : (List.finRange 8).all (ledger8272.rawTestPair ranks8272 7)=true :=
  by kernel_check_true

private theorem tail_0_8272 : ledger8272.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8272 : ledger8272.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8272 : ledger8272.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8272 : ledger8272.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8272 : ledger8272.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8272 : ledger8272.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8272 : ledger8272.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8272 : ledger8272.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8272 : ledger8272.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8272 : ledger8272.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8272 : ledger8272.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8272 : ledger8272.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8272 : ledger8272.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8272 : ledger8272.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8272 : ledger8272.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8272 : ledger8272.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8272 : ledger8272.searchHeader ranks8272=true :=
  ledger8272.header_of_parts ranks8272 checkedSlots8272
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8272.rawTestPair ranks8272 u)) pairs0_8272 pairs1_8272 pairs2_8272 pairs3_8272 pairs4_8272 pairs5_8272 pairs6_8272 pairs7_8272)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8272.tailWindow) tail_0_8272 tail_1_8272 tail_2_8272 tail_3_8272 tail_4_8272 tail_5_8272 tail_6_8272 tail_7_8272 tail_8_8272 tail_9_8272 tail_10_8272 tail_11_8272 tail_12_8272 tail_13_8272 tail_14_8272 tail_15_8272)

theorem covered8272 : ledger8272.Certificate :=
  ledger8272.certificate_search ranks8272 checkedHeader8272 (by decide +kernel)

private theorem ordered_0_8266 : ledger8266.sortedSlot ranks8266 0=true :=
  by kernel_check_true

private theorem ordered_1_8266 : ledger8266.sortedSlot ranks8266 1=true :=
  by kernel_check_true

private theorem ordered_2_8266 : ledger8266.sortedSlot ranks8266 2=true :=
  by kernel_check_true

private theorem ordered_3_8266 : ledger8266.sortedSlot ranks8266 3=true :=
  by kernel_check_true

private theorem ordered_4_8266 : ledger8266.sortedSlot ranks8266 4=true :=
  by kernel_check_true

private theorem ordered_5_8266 : ledger8266.sortedSlot ranks8266 5=true :=
  by kernel_check_true

private theorem ordered_6_8266 : ledger8266.sortedSlot ranks8266 6=true :=
  by kernel_check_true

private theorem ordered_7_8266 : ledger8266.sortedSlot ranks8266 7=true :=
  by kernel_check_true

private theorem names_0_8266 : ledger8266.coveredSlot ranks8266 0=true :=
  by kernel_check_true

private theorem names_1_8266 : ledger8266.coveredSlot ranks8266 1=true :=
  by kernel_check_true

private theorem names_2_8266 : ledger8266.coveredSlot ranks8266 2=true :=
  by kernel_check_true

private theorem names_3_8266 : ledger8266.coveredSlot ranks8266 3=true :=
  by kernel_check_true

private theorem names_4_8266 : ledger8266.coveredSlot ranks8266 4=true :=
  by kernel_check_true

private theorem names_5_8266 : ledger8266.coveredSlot ranks8266 5=true :=
  by kernel_check_true

private theorem names_6_8266 : ledger8266.coveredSlot ranks8266 6=true :=
  by kernel_check_true

private theorem names_7_8266 : ledger8266.coveredSlot ranks8266 7=true :=
  by kernel_check_true

private theorem checkedSlots8266 : ledger8266.slotChecks ranks8266=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8266.sortedSlot ranks8266 u && ledger8266.coveredSlot ranks8266 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8266,names_0_8266⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8266,names_1_8266⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8266,names_2_8266⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8266,names_3_8266⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8266,names_4_8266⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8266,names_5_8266⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8266,names_6_8266⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8266,names_7_8266⟩)

private theorem pair0_1_8266 : ledger8266.rawTestPair ranks8266 0 1=true :=
  by kernel_check_true

private theorem pair0_2_8266 : ledger8266.rawTestPair ranks8266 0 2=true :=
  by kernel_check_true

private theorem pair0_6_8266 : ledger8266.rawTestPair ranks8266 0 6=true :=
  by kernel_check_true

private theorem pairs0_8266 : (List.finRange 8).all (ledger8266.rawTestPair ranks8266 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8266.rawTestPair ranks8266 0)
    (by decide +kernel) pair0_1_8266 pair0_2_8266 (by decide +kernel) (by decide +kernel) (by decide +kernel) pair0_6_8266 (by decide +kernel)

private theorem pairs1_8266 : (List.finRange 8).all (ledger8266.rawTestPair ranks8266 1)=true :=
  by kernel_check_true

private theorem pairs2_8266 : (List.finRange 8).all (ledger8266.rawTestPair ranks8266 2)=true :=
  by kernel_check_true

private theorem pairs3_8266 : (List.finRange 8).all (ledger8266.rawTestPair ranks8266 3)=true :=
  by kernel_check_true

private theorem pairs4_8266 : (List.finRange 8).all (ledger8266.rawTestPair ranks8266 4)=true :=
  by kernel_check_true

private theorem pairs5_8266 : (List.finRange 8).all (ledger8266.rawTestPair ranks8266 5)=true :=
  by kernel_check_true

private theorem pairs6_8266 : (List.finRange 8).all (ledger8266.rawTestPair ranks8266 6)=true :=
  by kernel_check_true

private theorem pairs7_8266 : (List.finRange 8).all (ledger8266.rawTestPair ranks8266 7)=true :=
  by kernel_check_true

private theorem tail_0_8266 : ledger8266.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8266 : ledger8266.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8266 : ledger8266.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8266 : ledger8266.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8266 : ledger8266.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8266 : ledger8266.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8266 : ledger8266.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8266 : ledger8266.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8266 : ledger8266.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8266 : ledger8266.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8266 : ledger8266.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8266 : ledger8266.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8266 : ledger8266.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8266 : ledger8266.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8266 : ledger8266.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8266 : ledger8266.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8266 : ledger8266.searchHeader ranks8266=true :=
  ledger8266.header_of_parts ranks8266 checkedSlots8266
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8266.rawTestPair ranks8266 u)) pairs0_8266 pairs1_8266 pairs2_8266 pairs3_8266 pairs4_8266 pairs5_8266 pairs6_8266 pairs7_8266)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8266.tailWindow) tail_0_8266 tail_1_8266 tail_2_8266 tail_3_8266 tail_4_8266 tail_5_8266 tail_6_8266 tail_7_8266 tail_8_8266 tail_9_8266 tail_10_8266 tail_11_8266 tail_12_8266 tail_13_8266 tail_14_8266 tail_15_8266)

theorem covered8266 : ledger8266.Certificate :=
  ledger8266.certificate_search ranks8266 checkedHeader8266 (by decide +kernel)

private theorem ordered_0_8269 : ledger8269.sortedSlot ranks8269 0=true :=
  by kernel_check_true

private theorem ordered_1_8269 : ledger8269.sortedSlot ranks8269 1=true :=
  by kernel_check_true

private theorem ordered_2_8269 : ledger8269.sortedSlot ranks8269 2=true :=
  by kernel_check_true

private theorem ordered_3_8269 : ledger8269.sortedSlot ranks8269 3=true :=
  by kernel_check_true

private theorem ordered_4_8269 : ledger8269.sortedSlot ranks8269 4=true :=
  by kernel_check_true

private theorem ordered_5_8269 : ledger8269.sortedSlot ranks8269 5=true :=
  by kernel_check_true

private theorem ordered_6_8269 : ledger8269.sortedSlot ranks8269 6=true :=
  by kernel_check_true

private theorem ordered_7_8269 : ledger8269.sortedSlot ranks8269 7=true :=
  by kernel_check_true

private theorem names_0_8269 : ledger8269.coveredSlot ranks8269 0=true :=
  by kernel_check_true

private theorem names_1_8269 : ledger8269.coveredSlot ranks8269 1=true :=
  by kernel_check_true

private theorem names_2_8269 : ledger8269.coveredSlot ranks8269 2=true :=
  by kernel_check_true

private theorem names_3_8269 : ledger8269.coveredSlot ranks8269 3=true :=
  by kernel_check_true

private theorem names_4_8269 : ledger8269.coveredSlot ranks8269 4=true :=
  by kernel_check_true

private theorem names_5_8269 : ledger8269.coveredSlot ranks8269 5=true :=
  by kernel_check_true

private theorem names_6_8269 : ledger8269.coveredSlot ranks8269 6=true :=
  by kernel_check_true

private theorem names_7_8269 : ledger8269.coveredSlot ranks8269 7=true :=
  by kernel_check_true

private theorem checkedSlots8269 : ledger8269.slotChecks ranks8269=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8269.sortedSlot ranks8269 u && ledger8269.coveredSlot ranks8269 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8269,names_0_8269⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8269,names_1_8269⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8269,names_2_8269⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8269,names_3_8269⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8269,names_4_8269⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8269,names_5_8269⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8269,names_6_8269⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8269,names_7_8269⟩)

private theorem pair0_2_8269 : ledger8269.rawTestPair ranks8269 0 2=true :=
  by kernel_check_true

private theorem pair0_3_8269 : ledger8269.rawTestPair ranks8269 0 3=true :=
  by kernel_check_true

private theorem pair0_6_8269 : ledger8269.rawTestPair ranks8269 0 6=true :=
  by kernel_check_true

private theorem pairs0_8269 : (List.finRange 8).all (ledger8269.rawTestPair ranks8269 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8269.rawTestPair ranks8269 0)
    (by decide +kernel) (by decide +kernel) pair0_2_8269 pair0_3_8269 (by decide +kernel) (by decide +kernel) pair0_6_8269 (by decide +kernel)

private theorem pairs1_8269 : (List.finRange 8).all (ledger8269.rawTestPair ranks8269 1)=true :=
  by kernel_check_true

private theorem pairs2_8269 : (List.finRange 8).all (ledger8269.rawTestPair ranks8269 2)=true :=
  by kernel_check_true

private theorem pairs3_8269 : (List.finRange 8).all (ledger8269.rawTestPair ranks8269 3)=true :=
  by kernel_check_true

private theorem pairs4_8269 : (List.finRange 8).all (ledger8269.rawTestPair ranks8269 4)=true :=
  by kernel_check_true

private theorem pairs5_8269 : (List.finRange 8).all (ledger8269.rawTestPair ranks8269 5)=true :=
  by kernel_check_true

private theorem pairs6_8269 : (List.finRange 8).all (ledger8269.rawTestPair ranks8269 6)=true :=
  by kernel_check_true

private theorem pairs7_8269 : (List.finRange 8).all (ledger8269.rawTestPair ranks8269 7)=true :=
  by kernel_check_true

private theorem tail_0_8269 : ledger8269.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8269 : ledger8269.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8269 : ledger8269.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8269 : ledger8269.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8269 : ledger8269.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8269 : ledger8269.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8269 : ledger8269.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8269 : ledger8269.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8269 : ledger8269.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8269 : ledger8269.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8269 : ledger8269.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8269 : ledger8269.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8269 : ledger8269.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8269 : ledger8269.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8269 : ledger8269.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8269 : ledger8269.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8269 : ledger8269.searchHeader ranks8269=true :=
  ledger8269.header_of_parts ranks8269 checkedSlots8269
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8269.rawTestPair ranks8269 u)) pairs0_8269 pairs1_8269 pairs2_8269 pairs3_8269 pairs4_8269 pairs5_8269 pairs6_8269 pairs7_8269)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8269.tailWindow) tail_0_8269 tail_1_8269 tail_2_8269 tail_3_8269 tail_4_8269 tail_5_8269 tail_6_8269 tail_7_8269 tail_8_8269 tail_9_8269 tail_10_8269 tail_11_8269 tail_12_8269 tail_13_8269 tail_14_8269 tail_15_8269)

theorem covered8269 : ledger8269.Certificate :=
  ledger8269.certificate_search ranks8269 checkedHeader8269 (by decide +kernel)

private theorem ordered_0_8273 : ledger8273.sortedSlot ranks8273 0=true :=
  by kernel_check_true

private theorem ordered_1_8273 : ledger8273.sortedSlot ranks8273 1=true :=
  by kernel_check_true

private theorem ordered_2_8273 : ledger8273.sortedSlot ranks8273 2=true :=
  by kernel_check_true

private theorem ordered_3_8273 : ledger8273.sortedSlot ranks8273 3=true :=
  by kernel_check_true

private theorem ordered_4_8273 : ledger8273.sortedSlot ranks8273 4=true :=
  by kernel_check_true

private theorem ordered_5_8273 : ledger8273.sortedSlot ranks8273 5=true :=
  by kernel_check_true

private theorem ordered_6_8273 : ledger8273.sortedSlot ranks8273 6=true :=
  by kernel_check_true

private theorem ordered_7_8273 : ledger8273.sortedSlot ranks8273 7=true :=
  by kernel_check_true

private theorem names_0_8273 : ledger8273.coveredSlot ranks8273 0=true :=
  by kernel_check_true

private theorem names_1_8273 : ledger8273.coveredSlot ranks8273 1=true :=
  by kernel_check_true

private theorem names_2_8273 : ledger8273.coveredSlot ranks8273 2=true :=
  by kernel_check_true

private theorem names_3_8273 : ledger8273.coveredSlot ranks8273 3=true :=
  by kernel_check_true

private theorem names_4_8273 : ledger8273.coveredSlot ranks8273 4=true :=
  by kernel_check_true

private theorem names_5_8273 : ledger8273.coveredSlot ranks8273 5=true :=
  by kernel_check_true

private theorem names_6_8273 : ledger8273.coveredSlot ranks8273 6=true :=
  by kernel_check_true

private theorem names_7_8273 : ledger8273.coveredSlot ranks8273 7=true :=
  by kernel_check_true

private theorem checkedSlots8273 : ledger8273.slotChecks ranks8273=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8273.sortedSlot ranks8273 u && ledger8273.coveredSlot ranks8273 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8273,names_0_8273⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8273,names_1_8273⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8273,names_2_8273⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8273,names_3_8273⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8273,names_4_8273⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8273,names_5_8273⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8273,names_6_8273⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8273,names_7_8273⟩)

private theorem pair0_1_8273 : ledger8273.rawTestPair ranks8273 0 1=true :=
  by kernel_check_true

private theorem pair0_2_8273 : ledger8273.rawTestPair ranks8273 0 2=true :=
  by kernel_check_true

private theorem pair0_3_8273 : ledger8273.rawTestPair ranks8273 0 3=true :=
  by kernel_check_true

private theorem pair0_4_8273 : ledger8273.rawTestPair ranks8273 0 4=true :=
  by kernel_check_true

private theorem pair0_5_8273 : ledger8273.rawTestPair ranks8273 0 5=true :=
  by kernel_check_true

private theorem pair0_6_8273 : ledger8273.rawTestPair ranks8273 0 6=true :=
  by kernel_check_true

private theorem pair0_7_8273 : ledger8273.rawTestPair ranks8273 0 7=true :=
  by kernel_check_true

private theorem pairs0_8273 : (List.finRange 8).all (ledger8273.rawTestPair ranks8273 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8273.rawTestPair ranks8273 0)
    (by decide +kernel) pair0_1_8273 pair0_2_8273 pair0_3_8273 pair0_4_8273 pair0_5_8273 pair0_6_8273 pair0_7_8273

private theorem pairs1_8273 : (List.finRange 8).all (ledger8273.rawTestPair ranks8273 1)=true :=
  by kernel_check_true

private theorem pairs2_8273 : (List.finRange 8).all (ledger8273.rawTestPair ranks8273 2)=true :=
  by kernel_check_true

private theorem pairs3_8273 : (List.finRange 8).all (ledger8273.rawTestPair ranks8273 3)=true :=
  by kernel_check_true

private theorem pairs4_8273 : (List.finRange 8).all (ledger8273.rawTestPair ranks8273 4)=true :=
  by kernel_check_true

private theorem pairs5_8273 : (List.finRange 8).all (ledger8273.rawTestPair ranks8273 5)=true :=
  by kernel_check_true

private theorem pairs6_8273 : (List.finRange 8).all (ledger8273.rawTestPair ranks8273 6)=true :=
  by kernel_check_true

private theorem pairs7_8273 : (List.finRange 8).all (ledger8273.rawTestPair ranks8273 7)=true :=
  by kernel_check_true

private theorem tail_0_8273 : ledger8273.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8273 : ledger8273.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8273 : ledger8273.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8273 : ledger8273.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8273 : ledger8273.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8273 : ledger8273.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8273 : ledger8273.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8273 : ledger8273.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8273 : ledger8273.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8273 : ledger8273.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8273 : ledger8273.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8273 : ledger8273.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8273 : ledger8273.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8273 : ledger8273.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8273 : ledger8273.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8273 : ledger8273.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8273 : ledger8273.searchHeader ranks8273=true :=
  ledger8273.header_of_parts ranks8273 checkedSlots8273
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8273.rawTestPair ranks8273 u)) pairs0_8273 pairs1_8273 pairs2_8273 pairs3_8273 pairs4_8273 pairs5_8273 pairs6_8273 pairs7_8273)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8273.tailWindow) tail_0_8273 tail_1_8273 tail_2_8273 tail_3_8273 tail_4_8273 tail_5_8273 tail_6_8273 tail_7_8273 tail_8_8273 tail_9_8273 tail_10_8273 tail_11_8273 tail_12_8273 tail_13_8273 tail_14_8273 tail_15_8273)

private def state8273_0000 : PriceSearch.SearchPosition := ledger8273.rootPosition

private theorem verified8273_0000 : state8273_0000.Tested ledger8273 ranks8273 :=
  by decide +kernel

theorem covered8273 : ledger8273.Certificate :=
  ledger8273.certificate_search ranks8273 checkedHeader8273 verified8273_0000

private theorem ordered_0_8268 : ledger8268.sortedSlot ranks8268 0=true :=
  by kernel_check_true

private theorem ordered_1_8268 : ledger8268.sortedSlot ranks8268 1=true :=
  by kernel_check_true

private theorem ordered_2_8268 : ledger8268.sortedSlot ranks8268 2=true :=
  by kernel_check_true

private theorem ordered_3_8268 : ledger8268.sortedSlot ranks8268 3=true :=
  by kernel_check_true

private theorem ordered_4_8268 : ledger8268.sortedSlot ranks8268 4=true :=
  by kernel_check_true

private theorem ordered_5_8268 : ledger8268.sortedSlot ranks8268 5=true :=
  by kernel_check_true

private theorem ordered_6_8268 : ledger8268.sortedSlot ranks8268 6=true :=
  by kernel_check_true

private theorem ordered_7_8268 : ledger8268.sortedSlot ranks8268 7=true :=
  by kernel_check_true

private theorem names_0_8268 : ledger8268.coveredSlot ranks8268 0=true :=
  by kernel_check_true

private theorem names_1_8268 : ledger8268.coveredSlot ranks8268 1=true :=
  by kernel_check_true

private theorem names_2_8268 : ledger8268.coveredSlot ranks8268 2=true :=
  by kernel_check_true

private theorem names_3_8268 : ledger8268.coveredSlot ranks8268 3=true :=
  by kernel_check_true

private theorem names_4_8268 : ledger8268.coveredSlot ranks8268 4=true :=
  by kernel_check_true

private theorem names_5_8268 : ledger8268.coveredSlot ranks8268 5=true :=
  by kernel_check_true

private theorem names_6_8268 : ledger8268.coveredSlot ranks8268 6=true :=
  by kernel_check_true

private theorem names_7_8268 : ledger8268.coveredSlot ranks8268 7=true :=
  by kernel_check_true

private theorem checkedSlots8268 : ledger8268.slotChecks ranks8268=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8268.sortedSlot ranks8268 u && ledger8268.coveredSlot ranks8268 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8268,names_0_8268⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8268,names_1_8268⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8268,names_2_8268⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8268,names_3_8268⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8268,names_4_8268⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8268,names_5_8268⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8268,names_6_8268⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8268,names_7_8268⟩)

private theorem pair0_5_8268 : ledger8268.rawTestPair ranks8268 0 5=true :=
  by kernel_check_true

private theorem pair0_6_8268 : ledger8268.rawTestPair ranks8268 0 6=true :=
  by kernel_check_true

private theorem pairs0_8268 : (List.finRange 8).all (ledger8268.rawTestPair ranks8268 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8268.rawTestPair ranks8268 0)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair0_5_8268 pair0_6_8268 (by decide +kernel)

private theorem pairs1_8268 : (List.finRange 8).all (ledger8268.rawTestPair ranks8268 1)=true :=
  by kernel_check_true

private theorem pairs2_8268 : (List.finRange 8).all (ledger8268.rawTestPair ranks8268 2)=true :=
  by kernel_check_true

private theorem pairs3_8268 : (List.finRange 8).all (ledger8268.rawTestPair ranks8268 3)=true :=
  by kernel_check_true

private theorem pairs4_8268 : (List.finRange 8).all (ledger8268.rawTestPair ranks8268 4)=true :=
  by kernel_check_true

private theorem pairs5_8268 : (List.finRange 8).all (ledger8268.rawTestPair ranks8268 5)=true :=
  by kernel_check_true

private theorem pairs6_8268 : (List.finRange 8).all (ledger8268.rawTestPair ranks8268 6)=true :=
  by kernel_check_true

private theorem pairs7_8268 : (List.finRange 8).all (ledger8268.rawTestPair ranks8268 7)=true :=
  by kernel_check_true

private theorem tail_0_8268 : ledger8268.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8268 : ledger8268.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8268 : ledger8268.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8268 : ledger8268.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8268 : ledger8268.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8268 : ledger8268.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8268 : ledger8268.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8268 : ledger8268.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8268 : ledger8268.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8268 : ledger8268.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8268 : ledger8268.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8268 : ledger8268.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8268 : ledger8268.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8268 : ledger8268.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8268 : ledger8268.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8268 : ledger8268.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8268 : ledger8268.searchHeader ranks8268=true :=
  ledger8268.header_of_parts ranks8268 checkedSlots8268
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8268.rawTestPair ranks8268 u)) pairs0_8268 pairs1_8268 pairs2_8268 pairs3_8268 pairs4_8268 pairs5_8268 pairs6_8268 pairs7_8268)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8268.tailWindow) tail_0_8268 tail_1_8268 tail_2_8268 tail_3_8268 tail_4_8268 tail_5_8268 tail_6_8268 tail_7_8268 tail_8_8268 tail_9_8268 tail_10_8268 tail_11_8268 tail_12_8268 tail_13_8268 tail_14_8268 tail_15_8268)

theorem covered8268 : ledger8268.Certificate :=
  ledger8268.certificate_search ranks8268 checkedHeader8268 (by decide +kernel)

private theorem ordered_0_8271 : ledger8271.sortedSlot ranks8271 0=true :=
  by kernel_check_true

private theorem ordered_1_8271 : ledger8271.sortedSlot ranks8271 1=true :=
  by kernel_check_true

private theorem ordered_2_8271 : ledger8271.sortedSlot ranks8271 2=true :=
  by kernel_check_true

private theorem ordered_3_8271 : ledger8271.sortedSlot ranks8271 3=true :=
  by kernel_check_true

private theorem ordered_4_8271 : ledger8271.sortedSlot ranks8271 4=true :=
  by kernel_check_true

private theorem ordered_5_8271 : ledger8271.sortedSlot ranks8271 5=true :=
  by kernel_check_true

private theorem ordered_6_8271 : ledger8271.sortedSlot ranks8271 6=true :=
  by kernel_check_true

private theorem ordered_7_8271 : ledger8271.sortedSlot ranks8271 7=true :=
  by kernel_check_true

private theorem names_0_8271 : ledger8271.coveredSlot ranks8271 0=true :=
  by kernel_check_true

private theorem names_1_8271 : ledger8271.coveredSlot ranks8271 1=true :=
  by kernel_check_true

private theorem names_2_8271 : ledger8271.coveredSlot ranks8271 2=true :=
  by kernel_check_true

private theorem names_3_8271 : ledger8271.coveredSlot ranks8271 3=true :=
  by kernel_check_true

private theorem names_4_8271 : ledger8271.coveredSlot ranks8271 4=true :=
  by kernel_check_true

private theorem names_5_8271 : ledger8271.coveredSlot ranks8271 5=true :=
  by kernel_check_true

private theorem names_6_8271 : ledger8271.coveredSlot ranks8271 6=true :=
  by kernel_check_true

private theorem names_7_8271 : ledger8271.coveredSlot ranks8271 7=true :=
  by kernel_check_true

private theorem checkedSlots8271 : ledger8271.slotChecks ranks8271=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8271.sortedSlot ranks8271 u && ledger8271.coveredSlot ranks8271 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8271,names_0_8271⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8271,names_1_8271⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8271,names_2_8271⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8271,names_3_8271⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8271,names_4_8271⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8271,names_5_8271⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8271,names_6_8271⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8271,names_7_8271⟩)

private theorem pairs0_8271 : (List.finRange 8).all (ledger8271.rawTestPair ranks8271 0)=true :=
  by kernel_check_true

private theorem pairs1_8271 : (List.finRange 8).all (ledger8271.rawTestPair ranks8271 1)=true :=
  by kernel_check_true

private theorem pairs2_8271 : (List.finRange 8).all (ledger8271.rawTestPair ranks8271 2)=true :=
  by kernel_check_true

private theorem pairs3_8271 : (List.finRange 8).all (ledger8271.rawTestPair ranks8271 3)=true :=
  by kernel_check_true

private theorem pairs4_8271 : (List.finRange 8).all (ledger8271.rawTestPair ranks8271 4)=true :=
  by kernel_check_true

private theorem pairs5_8271 : (List.finRange 8).all (ledger8271.rawTestPair ranks8271 5)=true :=
  by kernel_check_true

private theorem pairs6_8271 : (List.finRange 8).all (ledger8271.rawTestPair ranks8271 6)=true :=
  by kernel_check_true

private theorem pairs7_8271 : (List.finRange 8).all (ledger8271.rawTestPair ranks8271 7)=true :=
  by kernel_check_true

private theorem tail_0_8271 : ledger8271.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8271 : ledger8271.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8271 : ledger8271.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8271 : ledger8271.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8271 : ledger8271.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8271 : ledger8271.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8271 : ledger8271.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8271 : ledger8271.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8271 : ledger8271.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8271 : ledger8271.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8271 : ledger8271.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8271 : ledger8271.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8271 : ledger8271.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8271 : ledger8271.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8271 : ledger8271.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8271 : ledger8271.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8271 : ledger8271.searchHeader ranks8271=true :=
  ledger8271.header_of_parts ranks8271 checkedSlots8271
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8271.rawTestPair ranks8271 u)) pairs0_8271 pairs1_8271 pairs2_8271 pairs3_8271 pairs4_8271 pairs5_8271 pairs6_8271 pairs7_8271)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8271.tailWindow) tail_0_8271 tail_1_8271 tail_2_8271 tail_3_8271 tail_4_8271 tail_5_8271 tail_6_8271 tail_7_8271 tail_8_8271 tail_9_8271 tail_10_8271 tail_11_8271 tail_12_8271 tail_13_8271 tail_14_8271 tail_15_8271)

private def state8271_0000 : PriceSearch.SearchPosition := ledger8271.rootPosition

private theorem verified8271_0000 : state8271_0000.Tested ledger8271 ranks8271 :=
  by decide +kernel

theorem covered8271 : ledger8271.Certificate :=
  ledger8271.certificate_search ranks8271 checkedHeader8271 verified8271_0000

private theorem ordered_0_8280 : ledger8280.sortedSlot ranks8280 0=true :=
  by kernel_check_true

private theorem ordered_1_8280 : ledger8280.sortedSlot ranks8280 1=true :=
  by kernel_check_true

private theorem ordered_2_8280 : ledger8280.sortedSlot ranks8280 2=true :=
  by kernel_check_true

private theorem ordered_3_8280 : ledger8280.sortedSlot ranks8280 3=true :=
  by kernel_check_true

private theorem ordered_4_8280 : ledger8280.sortedSlot ranks8280 4=true :=
  by kernel_check_true

private theorem ordered_5_8280 : ledger8280.sortedSlot ranks8280 5=true :=
  by kernel_check_true

private theorem ordered_6_8280 : ledger8280.sortedSlot ranks8280 6=true :=
  by kernel_check_true

private theorem ordered_7_8280 : ledger8280.sortedSlot ranks8280 7=true :=
  by kernel_check_true

private theorem names_0_8280 : ledger8280.coveredSlot ranks8280 0=true :=
  by kernel_check_true

private theorem names_1_8280 : ledger8280.coveredSlot ranks8280 1=true :=
  by kernel_check_true

private theorem names_2_8280 : ledger8280.coveredSlot ranks8280 2=true :=
  by kernel_check_true

private theorem names_3_8280 : ledger8280.coveredSlot ranks8280 3=true :=
  by kernel_check_true

private theorem names_4_8280 : ledger8280.coveredSlot ranks8280 4=true :=
  by kernel_check_true

private theorem names_5_8280 : ledger8280.coveredSlot ranks8280 5=true :=
  by kernel_check_true

private theorem names_6_8280 : ledger8280.coveredSlot ranks8280 6=true :=
  by kernel_check_true

private theorem names_7_8280 : ledger8280.coveredSlot ranks8280 7=true :=
  by kernel_check_true

private theorem checkedSlots8280 : ledger8280.slotChecks ranks8280=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8280.sortedSlot ranks8280 u && ledger8280.coveredSlot ranks8280 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8280,names_0_8280⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8280,names_1_8280⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8280,names_2_8280⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8280,names_3_8280⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8280,names_4_8280⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8280,names_5_8280⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8280,names_6_8280⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8280,names_7_8280⟩)

private theorem pair0_1_8280 : ledger8280.rawTestPair ranks8280 0 1=true :=
  by kernel_check_true

private theorem pair0_2_8280 : ledger8280.rawTestPair ranks8280 0 2=true :=
  by kernel_check_true

private theorem pair0_3_8280 : ledger8280.rawTestPair ranks8280 0 3=true :=
  by kernel_check_true

private theorem pair0_4_8280 : ledger8280.rawTestPair ranks8280 0 4=true :=
  by kernel_check_true

private theorem pair0_5_8280 : ledger8280.rawTestPair ranks8280 0 5=true :=
  by kernel_check_true

private theorem pair0_6_8280 : ledger8280.rawTestPair ranks8280 0 6=true :=
  by kernel_check_true

private theorem pair0_7_8280 : ledger8280.rawTestPair ranks8280 0 7=true :=
  by kernel_check_true

private theorem pairs0_8280 : (List.finRange 8).all (ledger8280.rawTestPair ranks8280 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8280.rawTestPair ranks8280 0)
    (by decide +kernel) pair0_1_8280 pair0_2_8280 pair0_3_8280 pair0_4_8280 pair0_5_8280 pair0_6_8280 pair0_7_8280

private theorem pairs1_8280 : (List.finRange 8).all (ledger8280.rawTestPair ranks8280 1)=true :=
  by kernel_check_true

private theorem pairs2_8280 : (List.finRange 8).all (ledger8280.rawTestPair ranks8280 2)=true :=
  by kernel_check_true

private theorem pairs3_8280 : (List.finRange 8).all (ledger8280.rawTestPair ranks8280 3)=true :=
  by kernel_check_true

private theorem pairs4_8280 : (List.finRange 8).all (ledger8280.rawTestPair ranks8280 4)=true :=
  by kernel_check_true

private theorem pairs5_8280 : (List.finRange 8).all (ledger8280.rawTestPair ranks8280 5)=true :=
  by kernel_check_true

private theorem pairs6_8280 : (List.finRange 8).all (ledger8280.rawTestPair ranks8280 6)=true :=
  by kernel_check_true

private theorem pairs7_8280 : (List.finRange 8).all (ledger8280.rawTestPair ranks8280 7)=true :=
  by kernel_check_true

private theorem tail_0_8280 : ledger8280.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8280 : ledger8280.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8280 : ledger8280.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8280 : ledger8280.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8280 : ledger8280.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8280 : ledger8280.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8280 : ledger8280.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8280 : ledger8280.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8280 : ledger8280.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8280 : ledger8280.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8280 : ledger8280.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8280 : ledger8280.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8280 : ledger8280.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8280 : ledger8280.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8280 : ledger8280.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8280 : ledger8280.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8280 : ledger8280.searchHeader ranks8280=true :=
  ledger8280.header_of_parts ranks8280 checkedSlots8280
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8280.rawTestPair ranks8280 u)) pairs0_8280 pairs1_8280 pairs2_8280 pairs3_8280 pairs4_8280 pairs5_8280 pairs6_8280 pairs7_8280)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8280.tailWindow) tail_0_8280 tail_1_8280 tail_2_8280 tail_3_8280 tail_4_8280 tail_5_8280 tail_6_8280 tail_7_8280 tail_8_8280 tail_9_8280 tail_10_8280 tail_11_8280 tail_12_8280 tail_13_8280 tail_14_8280 tail_15_8280)

private def state8280_0000 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,4)],[0,2,3,4,5,6,7],252444672⟩

private theorem verified8280_0000 : state8280_0000.Tested ledger8280 ranks8280 :=
  by decide +kernel

private def state8280_0001 : PriceSearch.SearchPosition := ledger8280.rootPosition

private def saved8280_0001 : PriceSearch.Saved ledger8280 ranks8280 :=
  PriceSearch.Saved.insert state8280_0000 verified8280_0000 (
    PriceSearch.Saved.empty ledger8280 ranks8280)

private theorem verified8280_0001 : state8280_0001.Tested ledger8280 ranks8280 :=
  saved8280_0001.completes state8280_0001 (by decide +kernel)

theorem covered8280 : ledger8280.Certificate :=
  ledger8280.certificate_search ranks8280 checkedHeader8280 verified8280_0001

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8274 : ledger8274.sortedSlot ranks8274 0=true :=
  by kernel_check_true

private theorem ordered_1_8274 : ledger8274.sortedSlot ranks8274 1=true :=
  by kernel_check_true

private theorem ordered_2_8274 : ledger8274.sortedSlot ranks8274 2=true :=
  by kernel_check_true

private theorem ordered_3_8274 : ledger8274.sortedSlot ranks8274 3=true :=
  by kernel_check_true

private theorem ordered_4_8274 : ledger8274.sortedSlot ranks8274 4=true :=
  by kernel_check_true

private theorem ordered_5_8274 : ledger8274.sortedSlot ranks8274 5=true :=
  by kernel_check_true

private theorem ordered_6_8274 : ledger8274.sortedSlot ranks8274 6=true :=
  by kernel_check_true

private theorem ordered_7_8274 : ledger8274.sortedSlot ranks8274 7=true :=
  by kernel_check_true

private theorem names_0_8274 : ledger8274.coveredSlot ranks8274 0=true :=
  by kernel_check_true

private theorem names_1_8274 : ledger8274.coveredSlot ranks8274 1=true :=
  by kernel_check_true

private theorem names_2_8274 : ledger8274.coveredSlot ranks8274 2=true :=
  by kernel_check_true

private theorem names_3_8274 : ledger8274.coveredSlot ranks8274 3=true :=
  by kernel_check_true

private theorem names_4_8274 : ledger8274.coveredSlot ranks8274 4=true :=
  by kernel_check_true

private theorem names_5_8274 : ledger8274.coveredSlot ranks8274 5=true :=
  by kernel_check_true

private theorem names_6_8274 : ledger8274.coveredSlot ranks8274 6=true :=
  by kernel_check_true

private theorem names_7_8274 : ledger8274.coveredSlot ranks8274 7=true :=
  by kernel_check_true

private theorem checkedSlots8274 : ledger8274.slotChecks ranks8274=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8274.sortedSlot ranks8274 u && ledger8274.coveredSlot ranks8274 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8274,names_0_8274⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8274,names_1_8274⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8274,names_2_8274⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8274,names_3_8274⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8274,names_4_8274⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8274,names_5_8274⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8274,names_6_8274⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8274,names_7_8274⟩)

private theorem pair0_1_8274 : ledger8274.rawTestPair ranks8274 0 1=true :=
  by kernel_check_true

private theorem pair0_2_8274 : ledger8274.rawTestPair ranks8274 0 2=true :=
  by kernel_check_true

private theorem pair0_4_8274 : ledger8274.rawTestPair ranks8274 0 4=true :=
  by kernel_check_true

private theorem pair0_5_8274 : ledger8274.rawTestPair ranks8274 0 5=true :=
  by kernel_check_true

private theorem pair0_6_8274 : ledger8274.rawTestPair ranks8274 0 6=true :=
  by kernel_check_true

private theorem pair0_7_8274 : ledger8274.rawTestPair ranks8274 0 7=true :=
  by kernel_check_true

private theorem pairs0_8274 : (List.finRange 8).all (ledger8274.rawTestPair ranks8274 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8274.rawTestPair ranks8274 0)
    (by decide +kernel) pair0_1_8274 pair0_2_8274 (by decide +kernel) pair0_4_8274 pair0_5_8274 pair0_6_8274 pair0_7_8274

private theorem pairs1_8274 : (List.finRange 8).all (ledger8274.rawTestPair ranks8274 1)=true :=
  by kernel_check_true

private theorem pairs2_8274 : (List.finRange 8).all (ledger8274.rawTestPair ranks8274 2)=true :=
  by kernel_check_true

private theorem pairs3_8274 : (List.finRange 8).all (ledger8274.rawTestPair ranks8274 3)=true :=
  by kernel_check_true

private theorem pairs4_8274 : (List.finRange 8).all (ledger8274.rawTestPair ranks8274 4)=true :=
  by kernel_check_true

private theorem pairs5_8274 : (List.finRange 8).all (ledger8274.rawTestPair ranks8274 5)=true :=
  by kernel_check_true

private theorem pairs6_8274 : (List.finRange 8).all (ledger8274.rawTestPair ranks8274 6)=true :=
  by kernel_check_true

private theorem pairs7_8274 : (List.finRange 8).all (ledger8274.rawTestPair ranks8274 7)=true :=
  by kernel_check_true

private theorem tail_0_8274 : ledger8274.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8274 : ledger8274.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8274 : ledger8274.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8274 : ledger8274.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8274 : ledger8274.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8274 : ledger8274.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8274 : ledger8274.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8274 : ledger8274.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8274 : ledger8274.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8274 : ledger8274.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8274 : ledger8274.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8274 : ledger8274.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8274 : ledger8274.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8274 : ledger8274.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8274 : ledger8274.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8274 : ledger8274.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8274 : ledger8274.searchHeader ranks8274=true :=
  ledger8274.header_of_parts ranks8274 checkedSlots8274
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8274.rawTestPair ranks8274 u)) pairs0_8274 pairs1_8274 pairs2_8274 pairs3_8274 pairs4_8274 pairs5_8274 pairs6_8274 pairs7_8274)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8274.tailWindow) tail_0_8274 tail_1_8274 tail_2_8274 tail_3_8274 tail_4_8274 tail_5_8274 tail_6_8274 tail_7_8274 tail_8_8274 tail_9_8274 tail_10_8274 tail_11_8274 tail_12_8274 tail_13_8274 tail_14_8274 tail_15_8274)

private def state8274_0000 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(2,1,2)],[0,1,4,5,6,7],484319232⟩

private theorem verified8274_0000 : state8274_0000.Tested ledger8274 ranks8274 :=
  by decide +kernel

private def state8274_0001 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,2)],[0,1,2,4,5,6,7],243965952⟩

private def saved8274_0001 : PriceSearch.Saved ledger8274 ranks8274 :=
  PriceSearch.Saved.insert state8274_0000 verified8274_0000 (
    PriceSearch.Saved.empty ledger8274 ranks8274)

private theorem verified8274_0001 : state8274_0001.Tested ledger8274 ranks8274 :=
  saved8274_0001.completes state8274_0001 (by decide +kernel)

private def state8274_0002 : PriceSearch.SearchPosition := ledger8274.rootPosition

private def saved8274_0002 : PriceSearch.Saved ledger8274 ranks8274 :=
  PriceSearch.Saved.insert state8274_0001 verified8274_0001 (
    PriceSearch.Saved.empty ledger8274 ranks8274)

private theorem verified8274_0002 : state8274_0002.Tested ledger8274 ranks8274 :=
  saved8274_0002.completes state8274_0002 (by decide +kernel)

theorem covered8274 : ledger8274.Certificate :=
  ledger8274.certificate_search ranks8274 checkedHeader8274 verified8274_0002

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8264 : ledger8264.sortedSlot ranks8264 0=true :=
  by kernel_check_true

private theorem ordered_1_8264 : ledger8264.sortedSlot ranks8264 1=true :=
  by kernel_check_true

private theorem ordered_2_8264 : ledger8264.sortedSlot ranks8264 2=true :=
  by kernel_check_true

private theorem ordered_3_8264 : ledger8264.sortedSlot ranks8264 3=true :=
  by kernel_check_true

private theorem ordered_4_8264 : ledger8264.sortedSlot ranks8264 4=true :=
  by kernel_check_true

private theorem ordered_5_8264 : ledger8264.sortedSlot ranks8264 5=true :=
  by kernel_check_true

private theorem ordered_6_8264 : ledger8264.sortedSlot ranks8264 6=true :=
  by kernel_check_true

private theorem ordered_7_8264 : ledger8264.sortedSlot ranks8264 7=true :=
  by kernel_check_true

private theorem names_0_8264 : ledger8264.coveredSlot ranks8264 0=true :=
  by kernel_check_true

private theorem names_1_8264 : ledger8264.coveredSlot ranks8264 1=true :=
  by kernel_check_true

private theorem names_2_8264 : ledger8264.coveredSlot ranks8264 2=true :=
  by kernel_check_true

private theorem names_3_8264 : ledger8264.coveredSlot ranks8264 3=true :=
  by kernel_check_true

private theorem names_4_8264 : ledger8264.coveredSlot ranks8264 4=true :=
  by kernel_check_true

private theorem names_5_8264 : ledger8264.coveredSlot ranks8264 5=true :=
  by kernel_check_true

private theorem names_6_8264 : ledger8264.coveredSlot ranks8264 6=true :=
  by kernel_check_true

private theorem names_7_8264 : ledger8264.coveredSlot ranks8264 7=true :=
  by kernel_check_true

private theorem checkedSlots8264 : ledger8264.slotChecks ranks8264=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8264.sortedSlot ranks8264 u && ledger8264.coveredSlot ranks8264 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8264,names_0_8264⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8264,names_1_8264⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8264,names_2_8264⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8264,names_3_8264⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8264,names_4_8264⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8264,names_5_8264⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8264,names_6_8264⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8264,names_7_8264⟩)

private theorem pair0_1_8264 : ledger8264.rawTestPair ranks8264 0 1=true :=
  by kernel_check_true

private theorem pair0_2_8264 : ledger8264.rawTestPair ranks8264 0 2=true :=
  by kernel_check_true

private theorem pair0_3_8264 : ledger8264.rawTestPair ranks8264 0 3=true :=
  by kernel_check_true

private theorem pair0_4_8264 : ledger8264.rawTestPair ranks8264 0 4=true :=
  by kernel_check_true

private theorem pair0_5_8264 : ledger8264.rawTestPair ranks8264 0 5=true :=
  by kernel_check_true

private theorem pair0_6_8264 : ledger8264.rawTestPair ranks8264 0 6=true :=
  by kernel_check_true

private theorem pair0_7_8264 : ledger8264.rawTestPair ranks8264 0 7=true :=
  by kernel_check_true

private theorem pairs0_8264 : (List.finRange 8).all (ledger8264.rawTestPair ranks8264 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8264.rawTestPair ranks8264 0)
    (by decide +kernel) pair0_1_8264 pair0_2_8264 pair0_3_8264 pair0_4_8264 pair0_5_8264 pair0_6_8264 pair0_7_8264

private theorem pairs1_8264 : (List.finRange 8).all (ledger8264.rawTestPair ranks8264 1)=true :=
  by kernel_check_true

private theorem pairs2_8264 : (List.finRange 8).all (ledger8264.rawTestPair ranks8264 2)=true :=
  by kernel_check_true

private theorem pairs3_8264 : (List.finRange 8).all (ledger8264.rawTestPair ranks8264 3)=true :=
  by kernel_check_true

private theorem pairs4_8264 : (List.finRange 8).all (ledger8264.rawTestPair ranks8264 4)=true :=
  by kernel_check_true

private theorem pairs5_8264 : (List.finRange 8).all (ledger8264.rawTestPair ranks8264 5)=true :=
  by kernel_check_true

private theorem pairs6_8264 : (List.finRange 8).all (ledger8264.rawTestPair ranks8264 6)=true :=
  by kernel_check_true

private theorem pairs7_8264 : (List.finRange 8).all (ledger8264.rawTestPair ranks8264 7)=true :=
  by kernel_check_true

private theorem tail_0_8264 : ledger8264.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8264 : ledger8264.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8264 : ledger8264.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8264 : ledger8264.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8264 : ledger8264.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8264 : ledger8264.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8264 : ledger8264.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8264 : ledger8264.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8264 : ledger8264.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8264 : ledger8264.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8264 : ledger8264.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8264 : ledger8264.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8264 : ledger8264.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8264 : ledger8264.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8264 : ledger8264.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8264 : ledger8264.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8264 : ledger8264.searchHeader ranks8264=true :=
  ledger8264.header_of_parts ranks8264 checkedSlots8264
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8264.rawTestPair ranks8264 u)) pairs0_8264 pairs1_8264 pairs2_8264 pairs3_8264 pairs4_8264 pairs5_8264 pairs6_8264 pairs7_8264)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8264.tailWindow) tail_0_8264 tail_1_8264 tail_2_8264 tail_3_8264 tail_4_8264 tail_5_8264 tail_6_8264 tail_7_8264 tail_8_8264 tail_9_8264 tail_10_8264 tail_11_8264 tail_12_8264 tail_13_8264 tail_14_8264 tail_15_8264)

private def state8264_0000 : PriceSearch.SearchPosition := ⟨5,11,[(4,1,5),(2,1,3),(1,0,4)],[0,3,5,6,7],671576064⟩

private theorem verified8264_0000 : state8264_0000.Tested ledger8264 ranks8264 :=
  by decide +kernel

private def state8264_0001 : PriceSearch.SearchPosition := ⟨6,11,[(4,1,5),(2,1,3)],[0,1,3,5,6,7],443756544⟩

private def saved8264_0001 : PriceSearch.Saved ledger8264 ranks8264 :=
  PriceSearch.Saved.insert state8264_0000 verified8264_0000 (
    PriceSearch.Saved.empty ledger8264 ranks8264)

private theorem verified8264_0001 : state8264_0001.Tested ledger8264 ranks8264 :=
  saved8264_0001.completes state8264_0001 (by decide +kernel)

private def state8264_0002 : PriceSearch.SearchPosition := ⟨6,12,[(4,1,5),(2,1,11)],[0,1,3,5,6,7],395065344⟩

private theorem verified8264_0002 : state8264_0002.Tested ledger8264 ranks8264 :=
  by decide +kernel

private def state8264_0003 : PriceSearch.SearchPosition := ⟨6,11,[(4,1,5),(2,1,6)],[0,1,3,5,6,7],390733824⟩

private theorem verified8264_0003 : state8264_0003.Tested ledger8264 ranks8264 :=
  by decide +kernel

private def state8264_0004 : PriceSearch.SearchPosition := ⟨7,11,[(4,1,10)],[0,1,2,3,5,6,7],224538624⟩

private theorem verified8264_0004 : state8264_0004.Tested ledger8264 ranks8264 :=
  by decide +kernel

private def state8264_0005 : PriceSearch.SearchPosition := ⟨7,11,[(4,1,5)],[0,1,2,3,5,6,7],242393088⟩

private def saved8264_0005 : PriceSearch.Saved ledger8264 ranks8264 :=
  PriceSearch.Saved.insert state8264_0001 verified8264_0001 (
    PriceSearch.Saved.insert state8264_0002 verified8264_0002 (
    PriceSearch.Saved.insert state8264_0003 verified8264_0003 (
    PriceSearch.Saved.empty ledger8264 ranks8264)))

private theorem verified8264_0005 : state8264_0005.Tested ledger8264 ranks8264 :=
  saved8264_0005.completes state8264_0005 (by decide +kernel)

private def state8264_0006 : PriceSearch.SearchPosition := ⟨7,12,[(4,1,11)],[0,1,2,3,5,6,7],203126784⟩

private theorem verified8264_0006 : state8264_0006.Tested ledger8264 ranks8264 :=
  by decide +kernel

private def state8264_0007 : PriceSearch.SearchPosition := ⟨7,11,[(4,1,4)],[0,1,2,3,5,6,7],198242304⟩

private theorem verified8264_0007 : state8264_0007.Tested ledger8264 ranks8264 :=
  by decide +kernel

private def state8264_0008 : PriceSearch.SearchPosition := ⟨7,11,[(4,1,6)],[0,1,2,3,5,6,7],198242304⟩

private theorem verified8264_0008 : state8264_0008.Tested ledger8264 ranks8264 :=
  by decide +kernel

private def state8264_0009 : PriceSearch.SearchPosition := ledger8264.rootPosition

private def saved8264_0009 : PriceSearch.Saved ledger8264 ranks8264 :=
  PriceSearch.Saved.insert state8264_0004 verified8264_0004 (
    PriceSearch.Saved.insert state8264_0005 verified8264_0005 (
    PriceSearch.Saved.insert state8264_0006 verified8264_0006 (
    PriceSearch.Saved.insert state8264_0007 verified8264_0007 (
    PriceSearch.Saved.insert state8264_0008 verified8264_0008 (
    PriceSearch.Saved.empty ledger8264 ranks8264)))))

private theorem verified8264_0009 : state8264_0009.Tested ledger8264 ranks8264 :=
  saved8264_0009.completes state8264_0009 (by decide +kernel)

theorem covered8264 : ledger8264.Certificate :=
  ledger8264.certificate_search ranks8264 checkedHeader8264 verified8264_0009

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8277 : ledger8277.sortedSlot ranks8277 0=true :=
  by kernel_check_true

private theorem ordered_1_8277 : ledger8277.sortedSlot ranks8277 1=true :=
  by kernel_check_true

private theorem ordered_2_8277 : ledger8277.sortedSlot ranks8277 2=true :=
  by kernel_check_true

private theorem ordered_3_8277 : ledger8277.sortedSlot ranks8277 3=true :=
  by kernel_check_true

private theorem ordered_4_8277 : ledger8277.sortedSlot ranks8277 4=true :=
  by kernel_check_true

private theorem ordered_5_8277 : ledger8277.sortedSlot ranks8277 5=true :=
  by kernel_check_true

private theorem ordered_6_8277 : ledger8277.sortedSlot ranks8277 6=true :=
  by kernel_check_true

private theorem ordered_7_8277 : ledger8277.sortedSlot ranks8277 7=true :=
  by kernel_check_true

private theorem names_0_8277 : ledger8277.coveredSlot ranks8277 0=true :=
  by kernel_check_true

private theorem names_1_8277 : ledger8277.coveredSlot ranks8277 1=true :=
  by kernel_check_true

private theorem names_2_8277 : ledger8277.coveredSlot ranks8277 2=true :=
  by kernel_check_true

private theorem names_3_8277 : ledger8277.coveredSlot ranks8277 3=true :=
  by kernel_check_true

private theorem names_4_8277 : ledger8277.coveredSlot ranks8277 4=true :=
  by kernel_check_true

private theorem names_5_8277 : ledger8277.coveredSlot ranks8277 5=true :=
  by kernel_check_true

private theorem names_6_8277 : ledger8277.coveredSlot ranks8277 6=true :=
  by kernel_check_true

private theorem names_7_8277 : ledger8277.coveredSlot ranks8277 7=true :=
  by kernel_check_true

private theorem checkedSlots8277 : ledger8277.slotChecks ranks8277=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8277.sortedSlot ranks8277 u && ledger8277.coveredSlot ranks8277 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8277,names_0_8277⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8277,names_1_8277⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8277,names_2_8277⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8277,names_3_8277⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8277,names_4_8277⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8277,names_5_8277⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8277,names_6_8277⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8277,names_7_8277⟩)

theorem covered8277 : ledger8277.Certificate :=
  ledger8277.certificate_fixed ranks8277 checkedSlots8277 (by decide +kernel)

private theorem ordered_0_8287 : ledger8287.sortedSlot ranks8287 0=true :=
  by kernel_check_true

private theorem ordered_1_8287 : ledger8287.sortedSlot ranks8287 1=true :=
  by kernel_check_true

private theorem ordered_2_8287 : ledger8287.sortedSlot ranks8287 2=true :=
  by kernel_check_true

private theorem ordered_3_8287 : ledger8287.sortedSlot ranks8287 3=true :=
  by kernel_check_true

private theorem ordered_4_8287 : ledger8287.sortedSlot ranks8287 4=true :=
  by kernel_check_true

private theorem ordered_5_8287 : ledger8287.sortedSlot ranks8287 5=true :=
  by kernel_check_true

private theorem ordered_6_8287 : ledger8287.sortedSlot ranks8287 6=true :=
  by kernel_check_true

private theorem ordered_7_8287 : ledger8287.sortedSlot ranks8287 7=true :=
  by kernel_check_true

private theorem names_0_8287 : ledger8287.coveredSlot ranks8287 0=true :=
  by kernel_check_true

private theorem names_1_8287 : ledger8287.coveredSlot ranks8287 1=true :=
  by kernel_check_true

private theorem names_2_8287 : ledger8287.coveredSlot ranks8287 2=true :=
  by kernel_check_true

private theorem names_3_8287 : ledger8287.coveredSlot ranks8287 3=true :=
  by kernel_check_true

private theorem names_4_8287 : ledger8287.coveredSlot ranks8287 4=true :=
  by kernel_check_true

private theorem names_5_8287 : ledger8287.coveredSlot ranks8287 5=true :=
  by kernel_check_true

private theorem names_6_8287 : ledger8287.coveredSlot ranks8287 6=true :=
  by kernel_check_true

private theorem names_7_8287 : ledger8287.coveredSlot ranks8287 7=true :=
  by kernel_check_true

private theorem checkedSlots8287 : ledger8287.slotChecks ranks8287=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8287.sortedSlot ranks8287 u && ledger8287.coveredSlot ranks8287 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8287,names_0_8287⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8287,names_1_8287⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8287,names_2_8287⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8287,names_3_8287⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8287,names_4_8287⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8287,names_5_8287⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8287,names_6_8287⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8287,names_7_8287⟩)

theorem covered8287 : ledger8287.Certificate :=
  ledger8287.certificate_fixed ranks8287 checkedSlots8287 (by decide +kernel)

private theorem ordered_0_8283 : ledger8283.sortedSlot ranks8283 0=true :=
  by kernel_check_true

private theorem ordered_1_8283 : ledger8283.sortedSlot ranks8283 1=true :=
  by kernel_check_true

private theorem ordered_2_8283 : ledger8283.sortedSlot ranks8283 2=true :=
  by kernel_check_true

private theorem ordered_3_8283 : ledger8283.sortedSlot ranks8283 3=true :=
  by kernel_check_true

private theorem ordered_4_8283 : ledger8283.sortedSlot ranks8283 4=true :=
  by kernel_check_true

private theorem ordered_5_8283 : ledger8283.sortedSlot ranks8283 5=true :=
  by kernel_check_true

private theorem ordered_6_8283 : ledger8283.sortedSlot ranks8283 6=true :=
  by kernel_check_true

private theorem ordered_7_8283 : ledger8283.sortedSlot ranks8283 7=true :=
  by kernel_check_true

private theorem names_0_8283 : ledger8283.coveredSlot ranks8283 0=true :=
  by kernel_check_true

private theorem names_1_8283 : ledger8283.coveredSlot ranks8283 1=true :=
  by kernel_check_true

private theorem names_2_8283 : ledger8283.coveredSlot ranks8283 2=true :=
  by kernel_check_true

private theorem names_3_8283 : ledger8283.coveredSlot ranks8283 3=true :=
  by kernel_check_true

private theorem names_4_8283 : ledger8283.coveredSlot ranks8283 4=true :=
  by kernel_check_true

private theorem names_5_8283 : ledger8283.coveredSlot ranks8283 5=true :=
  by kernel_check_true

private theorem names_6_8283 : ledger8283.coveredSlot ranks8283 6=true :=
  by kernel_check_true

private theorem names_7_8283 : ledger8283.coveredSlot ranks8283 7=true :=
  by kernel_check_true

private theorem checkedSlots8283 : ledger8283.slotChecks ranks8283=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8283.sortedSlot ranks8283 u && ledger8283.coveredSlot ranks8283 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8283,names_0_8283⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8283,names_1_8283⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8283,names_2_8283⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8283,names_3_8283⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8283,names_4_8283⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8283,names_5_8283⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8283,names_6_8283⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8283,names_7_8283⟩)

theorem covered8283 : ledger8283.Certificate :=
  ledger8283.certificate_fixed ranks8283 checkedSlots8283 (by decide +kernel)

private theorem ordered_0_8285 : ledger8285.sortedSlot ranks8285 0=true :=
  by kernel_check_true

private theorem ordered_1_8285 : ledger8285.sortedSlot ranks8285 1=true :=
  by kernel_check_true

private theorem ordered_2_8285 : ledger8285.sortedSlot ranks8285 2=true :=
  by kernel_check_true

private theorem ordered_3_8285 : ledger8285.sortedSlot ranks8285 3=true :=
  by kernel_check_true

private theorem ordered_4_8285 : ledger8285.sortedSlot ranks8285 4=true :=
  by kernel_check_true

private theorem ordered_5_8285 : ledger8285.sortedSlot ranks8285 5=true :=
  by kernel_check_true

private theorem ordered_6_8285 : ledger8285.sortedSlot ranks8285 6=true :=
  by kernel_check_true

private theorem ordered_7_8285 : ledger8285.sortedSlot ranks8285 7=true :=
  by kernel_check_true

private theorem names_0_8285 : ledger8285.coveredSlot ranks8285 0=true :=
  by kernel_check_true

private theorem names_1_8285 : ledger8285.coveredSlot ranks8285 1=true :=
  by kernel_check_true

private theorem names_2_8285 : ledger8285.coveredSlot ranks8285 2=true :=
  by kernel_check_true

private theorem names_3_8285 : ledger8285.coveredSlot ranks8285 3=true :=
  by kernel_check_true

private theorem names_4_8285 : ledger8285.coveredSlot ranks8285 4=true :=
  by kernel_check_true

private theorem names_5_8285 : ledger8285.coveredSlot ranks8285 5=true :=
  by kernel_check_true

private theorem names_6_8285 : ledger8285.coveredSlot ranks8285 6=true :=
  by kernel_check_true

private theorem names_7_8285 : ledger8285.coveredSlot ranks8285 7=true :=
  by kernel_check_true

private theorem checkedSlots8285 : ledger8285.slotChecks ranks8285=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8285.sortedSlot ranks8285 u && ledger8285.coveredSlot ranks8285 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8285,names_0_8285⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8285,names_1_8285⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8285,names_2_8285⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8285,names_3_8285⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8285,names_4_8285⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8285,names_5_8285⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8285,names_6_8285⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8285,names_7_8285⟩)

theorem covered8285 : ledger8285.Certificate :=
  ledger8285.certificate_fixed ranks8285 checkedSlots8285 (by decide +kernel)

private theorem ordered_0_8281 : ledger8281.sortedSlot ranks8281 0=true :=
  by kernel_check_true

private theorem ordered_1_8281 : ledger8281.sortedSlot ranks8281 1=true :=
  by kernel_check_true

private theorem ordered_2_8281 : ledger8281.sortedSlot ranks8281 2=true :=
  by kernel_check_true

private theorem ordered_3_8281 : ledger8281.sortedSlot ranks8281 3=true :=
  by kernel_check_true

private theorem ordered_4_8281 : ledger8281.sortedSlot ranks8281 4=true :=
  by kernel_check_true

private theorem ordered_5_8281 : ledger8281.sortedSlot ranks8281 5=true :=
  by kernel_check_true

private theorem ordered_6_8281 : ledger8281.sortedSlot ranks8281 6=true :=
  by kernel_check_true

private theorem ordered_7_8281 : ledger8281.sortedSlot ranks8281 7=true :=
  by kernel_check_true

private theorem names_0_8281 : ledger8281.coveredSlot ranks8281 0=true :=
  by kernel_check_true

private theorem names_1_8281 : ledger8281.coveredSlot ranks8281 1=true :=
  by kernel_check_true

private theorem names_2_8281 : ledger8281.coveredSlot ranks8281 2=true :=
  by kernel_check_true

private theorem names_3_8281 : ledger8281.coveredSlot ranks8281 3=true :=
  by kernel_check_true

private theorem names_4_8281 : ledger8281.coveredSlot ranks8281 4=true :=
  by kernel_check_true

private theorem names_5_8281 : ledger8281.coveredSlot ranks8281 5=true :=
  by kernel_check_true

private theorem names_6_8281 : ledger8281.coveredSlot ranks8281 6=true :=
  by kernel_check_true

private theorem names_7_8281 : ledger8281.coveredSlot ranks8281 7=true :=
  by kernel_check_true

private theorem checkedSlots8281 : ledger8281.slotChecks ranks8281=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8281.sortedSlot ranks8281 u && ledger8281.coveredSlot ranks8281 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8281,names_0_8281⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8281,names_1_8281⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8281,names_2_8281⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8281,names_3_8281⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8281,names_4_8281⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8281,names_5_8281⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8281,names_6_8281⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8281,names_7_8281⟩)

theorem covered8281 : ledger8281.Certificate :=
  ledger8281.certificate_fixed ranks8281 checkedSlots8281 (by decide +kernel)

private theorem ordered_0_8284 : ledger8284.sortedSlot ranks8284 0=true :=
  by kernel_check_true

private theorem ordered_1_8284 : ledger8284.sortedSlot ranks8284 1=true :=
  by kernel_check_true

private theorem ordered_2_8284 : ledger8284.sortedSlot ranks8284 2=true :=
  by kernel_check_true

private theorem ordered_3_8284 : ledger8284.sortedSlot ranks8284 3=true :=
  by kernel_check_true

private theorem ordered_4_8284 : ledger8284.sortedSlot ranks8284 4=true :=
  by kernel_check_true

private theorem ordered_5_8284 : ledger8284.sortedSlot ranks8284 5=true :=
  by kernel_check_true

private theorem ordered_6_8284 : ledger8284.sortedSlot ranks8284 6=true :=
  by kernel_check_true

private theorem ordered_7_8284 : ledger8284.sortedSlot ranks8284 7=true :=
  by kernel_check_true

private theorem names_0_8284 : ledger8284.coveredSlot ranks8284 0=true :=
  by kernel_check_true

private theorem names_1_8284 : ledger8284.coveredSlot ranks8284 1=true :=
  by kernel_check_true

private theorem names_2_8284 : ledger8284.coveredSlot ranks8284 2=true :=
  by kernel_check_true

private theorem names_3_8284 : ledger8284.coveredSlot ranks8284 3=true :=
  by kernel_check_true

private theorem names_4_8284 : ledger8284.coveredSlot ranks8284 4=true :=
  by kernel_check_true

private theorem names_5_8284 : ledger8284.coveredSlot ranks8284 5=true :=
  by kernel_check_true

private theorem names_6_8284 : ledger8284.coveredSlot ranks8284 6=true :=
  by kernel_check_true

private theorem names_7_8284 : ledger8284.coveredSlot ranks8284 7=true :=
  by kernel_check_true

private theorem checkedSlots8284 : ledger8284.slotChecks ranks8284=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8284.sortedSlot ranks8284 u && ledger8284.coveredSlot ranks8284 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8284,names_0_8284⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8284,names_1_8284⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8284,names_2_8284⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8284,names_3_8284⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8284,names_4_8284⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8284,names_5_8284⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8284,names_6_8284⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8284,names_7_8284⟩)

theorem covered8284 : ledger8284.Certificate :=
  ledger8284.certificate_fixed ranks8284 checkedSlots8284 (by decide +kernel)

end Levine.BookPair.PriceChecks
