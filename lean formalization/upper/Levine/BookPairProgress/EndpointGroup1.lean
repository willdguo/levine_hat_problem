import Levine.BookPairPriceArithmetic.Part082
import Levine.BookPairPriceData.Part072
import Levine.BookPairPriceData.Part082
import Levine.BookPairPriceProgramSound
import Levine.BookPairPriceRankData.Part072
import Levine.BookPairPriceRankData.Part082
import Levine.BookPairPriceSlotChecks
import Levine.BookPairProgress.Lists
import Levine.Quotient.CensusBoolean

namespace Levine.BookPair.Verified.EndpointGroup1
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

private theorem covered8265 : ledger8265.Certificate :=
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

private theorem covered8272 : ledger8272.Certificate :=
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

private theorem covered8266 : ledger8266.Certificate :=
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

private theorem covered8269 : ledger8269.Certificate :=
  ledger8269.certificate_search ranks8269 checkedHeader8269 (by decide +kernel)

def rows : List (Fin 8371) := [8265,8272,8266,8269]

theorem prices : AllPriced rows :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate ledger8265 (catalogue 8265) (by decide +kernel) covered8265 PriceArithmetic.numeric8265,
    PriceSearch.PriceLedger.priced_of_certificate ledger8272 (catalogue 8272) (by decide +kernel) covered8272 PriceArithmetic.numeric8272,
    PriceSearch.PriceLedger.priced_of_certificate ledger8266 (catalogue 8266) (by decide +kernel) covered8266 PriceArithmetic.numeric8266,
    PriceSearch.PriceLedger.priced_of_certificate ledger8269 (catalogue 8269) (by decide +kernel) covered8269 PriceArithmetic.numeric8269,
    True.intro⟩

end Levine.BookPair.Verified.EndpointGroup1
