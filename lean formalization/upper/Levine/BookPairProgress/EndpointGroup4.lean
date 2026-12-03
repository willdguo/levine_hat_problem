import Levine.BookPairPriceArithmetic.Part070
import Levine.BookPairPriceData.Part065
import Levine.BookPairPriceData.Part070
import Levine.BookPairPriceProgramSound
import Levine.BookPairPriceRankData.Part065
import Levine.BookPairPriceRankData.Part070
import Levine.BookPairPriceSlotChecks
import Levine.BookPairProgress.Lists
import Levine.Quotient.CensusBoolean

namespace Levine.BookPair.Verified.EndpointGroup4
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8159 : ledger8159.sortedSlot ranks8159 0=true :=
  by kernel_check_true

private theorem ordered_1_8159 : ledger8159.sortedSlot ranks8159 1=true :=
  by kernel_check_true

private theorem ordered_2_8159 : ledger8159.sortedSlot ranks8159 2=true :=
  by kernel_check_true

private theorem ordered_3_8159 : ledger8159.sortedSlot ranks8159 3=true :=
  by kernel_check_true

private theorem ordered_4_8159 : ledger8159.sortedSlot ranks8159 4=true :=
  by kernel_check_true

private theorem ordered_5_8159 : ledger8159.sortedSlot ranks8159 5=true :=
  by kernel_check_true

private theorem ordered_6_8159 : ledger8159.sortedSlot ranks8159 6=true :=
  by kernel_check_true

private theorem ordered_7_8159 : ledger8159.sortedSlot ranks8159 7=true :=
  by kernel_check_true

private theorem names_0_8159 : ledger8159.coveredSlot ranks8159 0=true :=
  by kernel_check_true

private theorem names_1_8159 : ledger8159.coveredSlot ranks8159 1=true :=
  by kernel_check_true

private theorem names_2_8159 : ledger8159.coveredSlot ranks8159 2=true :=
  by kernel_check_true

private theorem names_3_8159 : ledger8159.coveredSlot ranks8159 3=true :=
  by kernel_check_true

private theorem names_4_8159 : ledger8159.coveredSlot ranks8159 4=true :=
  by kernel_check_true

private theorem names_5_8159 : ledger8159.coveredSlot ranks8159 5=true :=
  by kernel_check_true

private theorem names_6_8159 : ledger8159.coveredSlot ranks8159 6=true :=
  by kernel_check_true

private theorem names_7_8159 : ledger8159.coveredSlot ranks8159 7=true :=
  by kernel_check_true

private theorem checkedSlots8159 : ledger8159.slotChecks ranks8159=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8159.sortedSlot ranks8159 u && ledger8159.coveredSlot ranks8159 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8159,names_0_8159⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8159,names_1_8159⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8159,names_2_8159⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8159,names_3_8159⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8159,names_4_8159⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8159,names_5_8159⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8159,names_6_8159⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8159,names_7_8159⟩)

private theorem pairs0_8159 : (List.finRange 8).all (ledger8159.rawTestPair ranks8159 0)=true :=
  by kernel_check_true

private theorem pairs1_8159 : (List.finRange 8).all (ledger8159.rawTestPair ranks8159 1)=true :=
  by kernel_check_true

private theorem pairs2_8159 : (List.finRange 8).all (ledger8159.rawTestPair ranks8159 2)=true :=
  by kernel_check_true

private theorem pairs3_8159 : (List.finRange 8).all (ledger8159.rawTestPair ranks8159 3)=true :=
  by kernel_check_true

private theorem pairs4_8159 : (List.finRange 8).all (ledger8159.rawTestPair ranks8159 4)=true :=
  by kernel_check_true

private theorem pairs5_8159 : (List.finRange 8).all (ledger8159.rawTestPair ranks8159 5)=true :=
  by kernel_check_true

private theorem pairs6_8159 : (List.finRange 8).all (ledger8159.rawTestPair ranks8159 6)=true :=
  by kernel_check_true

private theorem pairs7_8159 : (List.finRange 8).all (ledger8159.rawTestPair ranks8159 7)=true :=
  by kernel_check_true

private theorem tail_0_8159 : ledger8159.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8159 : ledger8159.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8159 : ledger8159.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8159 : ledger8159.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8159 : ledger8159.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8159 : ledger8159.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8159 : ledger8159.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8159 : ledger8159.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8159 : ledger8159.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8159 : ledger8159.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8159 : ledger8159.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8159 : ledger8159.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8159 : ledger8159.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8159 : ledger8159.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8159 : ledger8159.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8159 : ledger8159.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8159 : ledger8159.searchHeader ranks8159=true :=
  ledger8159.header_of_parts ranks8159 checkedSlots8159
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8159.rawTestPair ranks8159 u)) pairs0_8159 pairs1_8159 pairs2_8159 pairs3_8159 pairs4_8159 pairs5_8159 pairs6_8159 pairs7_8159)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8159.tailWindow) tail_0_8159 tail_1_8159 tail_2_8159 tail_3_8159 tail_4_8159 tail_5_8159 tail_6_8159 tail_7_8159 tail_8_8159 tail_9_8159 tail_10_8159 tail_11_8159 tail_12_8159 tail_13_8159 tail_14_8159 tail_15_8159)

private theorem covered8159 : ledger8159.Certificate :=
  ledger8159.certificate_search ranks8159 checkedHeader8159 (by decide +kernel)

private theorem ordered_0_8161 : ledger8161.sortedSlot ranks8161 0=true :=
  by kernel_check_true

private theorem ordered_1_8161 : ledger8161.sortedSlot ranks8161 1=true :=
  by kernel_check_true

private theorem ordered_2_8161 : ledger8161.sortedSlot ranks8161 2=true :=
  by kernel_check_true

private theorem ordered_3_8161 : ledger8161.sortedSlot ranks8161 3=true :=
  by kernel_check_true

private theorem ordered_4_8161 : ledger8161.sortedSlot ranks8161 4=true :=
  by kernel_check_true

private theorem ordered_5_8161 : ledger8161.sortedSlot ranks8161 5=true :=
  by kernel_check_true

private theorem ordered_6_8161 : ledger8161.sortedSlot ranks8161 6=true :=
  by kernel_check_true

private theorem ordered_7_8161 : ledger8161.sortedSlot ranks8161 7=true :=
  by kernel_check_true

private theorem names_0_8161 : ledger8161.coveredSlot ranks8161 0=true :=
  by kernel_check_true

private theorem names_1_8161 : ledger8161.coveredSlot ranks8161 1=true :=
  by kernel_check_true

private theorem names_2_8161 : ledger8161.coveredSlot ranks8161 2=true :=
  by kernel_check_true

private theorem names_3_8161 : ledger8161.coveredSlot ranks8161 3=true :=
  by kernel_check_true

private theorem names_4_8161 : ledger8161.coveredSlot ranks8161 4=true :=
  by kernel_check_true

private theorem names_5_8161 : ledger8161.coveredSlot ranks8161 5=true :=
  by kernel_check_true

private theorem names_6_8161 : ledger8161.coveredSlot ranks8161 6=true :=
  by kernel_check_true

private theorem names_7_8161 : ledger8161.coveredSlot ranks8161 7=true :=
  by kernel_check_true

private theorem checkedSlots8161 : ledger8161.slotChecks ranks8161=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8161.sortedSlot ranks8161 u && ledger8161.coveredSlot ranks8161 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8161,names_0_8161⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8161,names_1_8161⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8161,names_2_8161⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8161,names_3_8161⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8161,names_4_8161⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8161,names_5_8161⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8161,names_6_8161⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8161,names_7_8161⟩)

private theorem pairs0_8161 : (List.finRange 8).all (ledger8161.rawTestPair ranks8161 0)=true :=
  by kernel_check_true

private theorem pairs1_8161 : (List.finRange 8).all (ledger8161.rawTestPair ranks8161 1)=true :=
  by kernel_check_true

private theorem pairs2_8161 : (List.finRange 8).all (ledger8161.rawTestPair ranks8161 2)=true :=
  by kernel_check_true

private theorem pairs3_8161 : (List.finRange 8).all (ledger8161.rawTestPair ranks8161 3)=true :=
  by kernel_check_true

private theorem pairs4_8161 : (List.finRange 8).all (ledger8161.rawTestPair ranks8161 4)=true :=
  by kernel_check_true

private theorem pairs5_8161 : (List.finRange 8).all (ledger8161.rawTestPair ranks8161 5)=true :=
  by kernel_check_true

private theorem pairs6_8161 : (List.finRange 8).all (ledger8161.rawTestPair ranks8161 6)=true :=
  by kernel_check_true

private theorem pairs7_8161 : (List.finRange 8).all (ledger8161.rawTestPair ranks8161 7)=true :=
  by kernel_check_true

private theorem tail_0_8161 : ledger8161.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8161 : ledger8161.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8161 : ledger8161.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8161 : ledger8161.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8161 : ledger8161.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8161 : ledger8161.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8161 : ledger8161.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8161 : ledger8161.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8161 : ledger8161.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8161 : ledger8161.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8161 : ledger8161.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8161 : ledger8161.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8161 : ledger8161.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8161 : ledger8161.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8161 : ledger8161.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8161 : ledger8161.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8161 : ledger8161.searchHeader ranks8161=true :=
  ledger8161.header_of_parts ranks8161 checkedSlots8161
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8161.rawTestPair ranks8161 u)) pairs0_8161 pairs1_8161 pairs2_8161 pairs3_8161 pairs4_8161 pairs5_8161 pairs6_8161 pairs7_8161)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8161.tailWindow) tail_0_8161 tail_1_8161 tail_2_8161 tail_3_8161 tail_4_8161 tail_5_8161 tail_6_8161 tail_7_8161 tail_8_8161 tail_9_8161 tail_10_8161 tail_11_8161 tail_12_8161 tail_13_8161 tail_14_8161 tail_15_8161)

private theorem covered8161 : ledger8161.Certificate :=
  ledger8161.certificate_search ranks8161 checkedHeader8161 (by decide +kernel)

private theorem ordered_0_8162 : ledger8162.sortedSlot ranks8162 0=true :=
  by kernel_check_true

private theorem ordered_1_8162 : ledger8162.sortedSlot ranks8162 1=true :=
  by kernel_check_true

private theorem ordered_2_8162 : ledger8162.sortedSlot ranks8162 2=true :=
  by kernel_check_true

private theorem ordered_3_8162 : ledger8162.sortedSlot ranks8162 3=true :=
  by kernel_check_true

private theorem ordered_4_8162 : ledger8162.sortedSlot ranks8162 4=true :=
  by kernel_check_true

private theorem ordered_5_8162 : ledger8162.sortedSlot ranks8162 5=true :=
  by kernel_check_true

private theorem ordered_6_8162 : ledger8162.sortedSlot ranks8162 6=true :=
  by kernel_check_true

private theorem ordered_7_8162 : ledger8162.sortedSlot ranks8162 7=true :=
  by kernel_check_true

private theorem names_0_8162 : ledger8162.coveredSlot ranks8162 0=true :=
  by kernel_check_true

private theorem names_1_8162 : ledger8162.coveredSlot ranks8162 1=true :=
  by kernel_check_true

private theorem names_2_8162 : ledger8162.coveredSlot ranks8162 2=true :=
  by kernel_check_true

private theorem names_3_8162 : ledger8162.coveredSlot ranks8162 3=true :=
  by kernel_check_true

private theorem names_4_8162 : ledger8162.coveredSlot ranks8162 4=true :=
  by kernel_check_true

private theorem names_5_8162 : ledger8162.coveredSlot ranks8162 5=true :=
  by kernel_check_true

private theorem names_6_8162 : ledger8162.coveredSlot ranks8162 6=true :=
  by kernel_check_true

private theorem names_7_8162 : ledger8162.coveredSlot ranks8162 7=true :=
  by kernel_check_true

private theorem checkedSlots8162 : ledger8162.slotChecks ranks8162=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8162.sortedSlot ranks8162 u && ledger8162.coveredSlot ranks8162 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8162,names_0_8162⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8162,names_1_8162⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8162,names_2_8162⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8162,names_3_8162⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8162,names_4_8162⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8162,names_5_8162⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8162,names_6_8162⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8162,names_7_8162⟩)

private theorem pair0_1_8162 : ledger8162.rawTestPair ranks8162 0 1=true :=
  by kernel_check_true

private theorem pair0_2_8162 : ledger8162.rawTestPair ranks8162 0 2=true :=
  by kernel_check_true

private theorem pair0_3_8162 : ledger8162.rawTestPair ranks8162 0 3=true :=
  by kernel_check_true

private theorem pair0_4_8162 : ledger8162.rawTestPair ranks8162 0 4=true :=
  by kernel_check_true

private theorem pair0_5_8162 : ledger8162.rawTestPair ranks8162 0 5=true :=
  by kernel_check_true

private theorem pair0_6_8162 : ledger8162.rawTestPair ranks8162 0 6=true :=
  by kernel_check_true

private theorem pair0_7_8162 : ledger8162.rawTestPair ranks8162 0 7=true :=
  by kernel_check_true

private theorem pairs0_8162 : (List.finRange 8).all (ledger8162.rawTestPair ranks8162 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8162.rawTestPair ranks8162 0)
    (by decide +kernel) pair0_1_8162 pair0_2_8162 pair0_3_8162 pair0_4_8162 pair0_5_8162 pair0_6_8162 pair0_7_8162

private theorem pairs1_8162 : (List.finRange 8).all (ledger8162.rawTestPair ranks8162 1)=true :=
  by kernel_check_true

private theorem pairs2_8162 : (List.finRange 8).all (ledger8162.rawTestPair ranks8162 2)=true :=
  by kernel_check_true

private theorem pairs3_8162 : (List.finRange 8).all (ledger8162.rawTestPair ranks8162 3)=true :=
  by kernel_check_true

private theorem pairs4_8162 : (List.finRange 8).all (ledger8162.rawTestPair ranks8162 4)=true :=
  by kernel_check_true

private theorem pairs5_8162 : (List.finRange 8).all (ledger8162.rawTestPair ranks8162 5)=true :=
  by kernel_check_true

private theorem pairs6_8162 : (List.finRange 8).all (ledger8162.rawTestPair ranks8162 6)=true :=
  by kernel_check_true

private theorem pairs7_8162 : (List.finRange 8).all (ledger8162.rawTestPair ranks8162 7)=true :=
  by kernel_check_true

private theorem tail_0_8162 : ledger8162.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8162 : ledger8162.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8162 : ledger8162.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8162 : ledger8162.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8162 : ledger8162.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8162 : ledger8162.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8162 : ledger8162.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8162 : ledger8162.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8162 : ledger8162.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8162 : ledger8162.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8162 : ledger8162.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8162 : ledger8162.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8162 : ledger8162.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8162 : ledger8162.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8162 : ledger8162.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8162 : ledger8162.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8162 : ledger8162.searchHeader ranks8162=true :=
  ledger8162.header_of_parts ranks8162 checkedSlots8162
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8162.rawTestPair ranks8162 u)) pairs0_8162 pairs1_8162 pairs2_8162 pairs3_8162 pairs4_8162 pairs5_8162 pairs6_8162 pairs7_8162)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8162.tailWindow) tail_0_8162 tail_1_8162 tail_2_8162 tail_3_8162 tail_4_8162 tail_5_8162 tail_6_8162 tail_7_8162 tail_8_8162 tail_9_8162 tail_10_8162 tail_11_8162 tail_12_8162 tail_13_8162 tail_14_8162 tail_15_8162)

private def state8162_0000 : PriceSearch.SearchPosition := ledger8162.rootPosition

private theorem verified8162_0000 : state8162_0000.Tested ledger8162 ranks8162 :=
  by decide +kernel

private theorem covered8162 : ledger8162.Certificate :=
  ledger8162.certificate_search ranks8162 checkedHeader8162 verified8162_0000

private theorem ordered_0_8171 : ledger8171.sortedSlot ranks8171 0=true :=
  by kernel_check_true

private theorem ordered_1_8171 : ledger8171.sortedSlot ranks8171 1=true :=
  by kernel_check_true

private theorem ordered_2_8171 : ledger8171.sortedSlot ranks8171 2=true :=
  by kernel_check_true

private theorem ordered_3_8171 : ledger8171.sortedSlot ranks8171 3=true :=
  by kernel_check_true

private theorem ordered_4_8171 : ledger8171.sortedSlot ranks8171 4=true :=
  by kernel_check_true

private theorem ordered_5_8171 : ledger8171.sortedSlot ranks8171 5=true :=
  by kernel_check_true

private theorem ordered_6_8171 : ledger8171.sortedSlot ranks8171 6=true :=
  by kernel_check_true

private theorem ordered_7_8171 : ledger8171.sortedSlot ranks8171 7=true :=
  by kernel_check_true

private theorem names_0_8171 : ledger8171.coveredSlot ranks8171 0=true :=
  by kernel_check_true

private theorem names_1_8171 : ledger8171.coveredSlot ranks8171 1=true :=
  by kernel_check_true

private theorem names_2_8171 : ledger8171.coveredSlot ranks8171 2=true :=
  by kernel_check_true

private theorem names_3_8171 : ledger8171.coveredSlot ranks8171 3=true :=
  by kernel_check_true

private theorem names_4_8171 : ledger8171.coveredSlot ranks8171 4=true :=
  by kernel_check_true

private theorem names_5_8171 : ledger8171.coveredSlot ranks8171 5=true :=
  by kernel_check_true

private theorem names_6_8171 : ledger8171.coveredSlot ranks8171 6=true :=
  by kernel_check_true

private theorem names_7_8171 : ledger8171.coveredSlot ranks8171 7=true :=
  by kernel_check_true

private theorem checkedSlots8171 : ledger8171.slotChecks ranks8171=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8171.sortedSlot ranks8171 u && ledger8171.coveredSlot ranks8171 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8171,names_0_8171⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8171,names_1_8171⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8171,names_2_8171⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8171,names_3_8171⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8171,names_4_8171⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8171,names_5_8171⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8171,names_6_8171⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8171,names_7_8171⟩)

private theorem pair0_1_8171 : ledger8171.rawTestPair ranks8171 0 1=true :=
  by kernel_check_true

private theorem pair0_2_8171 : ledger8171.rawTestPair ranks8171 0 2=true :=
  by kernel_check_true

private theorem pair0_3_8171 : ledger8171.rawTestPair ranks8171 0 3=true :=
  by kernel_check_true

private theorem pair0_4_8171 : ledger8171.rawTestPair ranks8171 0 4=true :=
  by kernel_check_true

private theorem pair0_5_8171 : ledger8171.rawTestPair ranks8171 0 5=true :=
  by kernel_check_true

private theorem pair0_6_8171 : ledger8171.rawTestPair ranks8171 0 6=true :=
  by kernel_check_true

private theorem pair0_7_8171 : ledger8171.rawTestPair ranks8171 0 7=true :=
  by kernel_check_true

private theorem pairs0_8171 : (List.finRange 8).all (ledger8171.rawTestPair ranks8171 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8171.rawTestPair ranks8171 0)
    (by decide +kernel) pair0_1_8171 pair0_2_8171 pair0_3_8171 pair0_4_8171 pair0_5_8171 pair0_6_8171 pair0_7_8171

private theorem pairs1_8171 : (List.finRange 8).all (ledger8171.rawTestPair ranks8171 1)=true :=
  by kernel_check_true

private theorem pairs2_8171 : (List.finRange 8).all (ledger8171.rawTestPair ranks8171 2)=true :=
  by kernel_check_true

private theorem pairs3_8171 : (List.finRange 8).all (ledger8171.rawTestPair ranks8171 3)=true :=
  by kernel_check_true

private theorem pairs4_8171 : (List.finRange 8).all (ledger8171.rawTestPair ranks8171 4)=true :=
  by kernel_check_true

private theorem pairs5_8171 : (List.finRange 8).all (ledger8171.rawTestPair ranks8171 5)=true :=
  by kernel_check_true

private theorem pairs6_8171 : (List.finRange 8).all (ledger8171.rawTestPair ranks8171 6)=true :=
  by kernel_check_true

private theorem pairs7_8171 : (List.finRange 8).all (ledger8171.rawTestPair ranks8171 7)=true :=
  by kernel_check_true

private theorem tail_0_8171 : ledger8171.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8171 : ledger8171.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8171 : ledger8171.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8171 : ledger8171.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8171 : ledger8171.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8171 : ledger8171.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8171 : ledger8171.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8171 : ledger8171.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8171 : ledger8171.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8171 : ledger8171.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8171 : ledger8171.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8171 : ledger8171.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8171 : ledger8171.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8171 : ledger8171.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8171 : ledger8171.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8171 : ledger8171.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8171 : ledger8171.searchHeader ranks8171=true :=
  ledger8171.header_of_parts ranks8171 checkedSlots8171
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8171.rawTestPair ranks8171 u)) pairs0_8171 pairs1_8171 pairs2_8171 pairs3_8171 pairs4_8171 pairs5_8171 pairs6_8171 pairs7_8171)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8171.tailWindow) tail_0_8171 tail_1_8171 tail_2_8171 tail_3_8171 tail_4_8171 tail_5_8171 tail_6_8171 tail_7_8171 tail_8_8171 tail_9_8171 tail_10_8171 tail_11_8171 tail_12_8171 tail_13_8171 tail_14_8171 tail_15_8171)

private def state8171_0000 : PriceSearch.SearchPosition := ledger8171.rootPosition

private theorem verified8171_0000 : state8171_0000.Tested ledger8171 ranks8171 :=
  by decide +kernel

private theorem covered8171 : ledger8171.Certificate :=
  ledger8171.certificate_search ranks8171 checkedHeader8171 verified8171_0000

private theorem ordered_0_8148 : ledger8148.sortedSlot ranks8148 0=true :=
  by kernel_check_true

private theorem ordered_1_8148 : ledger8148.sortedSlot ranks8148 1=true :=
  by kernel_check_true

private theorem ordered_2_8148 : ledger8148.sortedSlot ranks8148 2=true :=
  by kernel_check_true

private theorem ordered_3_8148 : ledger8148.sortedSlot ranks8148 3=true :=
  by kernel_check_true

private theorem ordered_4_8148 : ledger8148.sortedSlot ranks8148 4=true :=
  by kernel_check_true

private theorem ordered_5_8148 : ledger8148.sortedSlot ranks8148 5=true :=
  by kernel_check_true

private theorem ordered_6_8148 : ledger8148.sortedSlot ranks8148 6=true :=
  by kernel_check_true

private theorem ordered_7_8148 : ledger8148.sortedSlot ranks8148 7=true :=
  by kernel_check_true

private theorem names_0_8148 : ledger8148.coveredSlot ranks8148 0=true :=
  by kernel_check_true

private theorem names_1_8148 : ledger8148.coveredSlot ranks8148 1=true :=
  by kernel_check_true

private theorem names_2_8148 : ledger8148.coveredSlot ranks8148 2=true :=
  by kernel_check_true

private theorem names_3_8148 : ledger8148.coveredSlot ranks8148 3=true :=
  by kernel_check_true

private theorem names_4_8148 : ledger8148.coveredSlot ranks8148 4=true :=
  by kernel_check_true

private theorem names_5_8148 : ledger8148.coveredSlot ranks8148 5=true :=
  by kernel_check_true

private theorem names_6_8148 : ledger8148.coveredSlot ranks8148 6=true :=
  by kernel_check_true

private theorem names_7_8148 : ledger8148.coveredSlot ranks8148 7=true :=
  by kernel_check_true

private theorem checkedSlots8148 : ledger8148.slotChecks ranks8148=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8148.sortedSlot ranks8148 u && ledger8148.coveredSlot ranks8148 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8148,names_0_8148⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8148,names_1_8148⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8148,names_2_8148⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8148,names_3_8148⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8148,names_4_8148⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8148,names_5_8148⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8148,names_6_8148⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8148,names_7_8148⟩)

private theorem pair0_1_8148 : ledger8148.rawTestPair ranks8148 0 1=true :=
  by kernel_check_true

private theorem pair0_2_8148 : ledger8148.rawTestPair ranks8148 0 2=true :=
  by kernel_check_true

private theorem pair0_3_8148 : ledger8148.rawTestPair ranks8148 0 3=true :=
  by kernel_check_true

private theorem pair0_4_8148 : ledger8148.rawTestPair ranks8148 0 4=true :=
  by kernel_check_true

private theorem pair0_5_8148 : ledger8148.rawTestPair ranks8148 0 5=true :=
  by kernel_check_true

private theorem pair0_6_8148 : ledger8148.rawTestPair ranks8148 0 6=true :=
  by kernel_check_true

private theorem pair0_7_8148 : ledger8148.rawTestPair ranks8148 0 7=true :=
  by kernel_check_true

private theorem pairs0_8148 : (List.finRange 8).all (ledger8148.rawTestPair ranks8148 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8148.rawTestPair ranks8148 0)
    (by decide +kernel) pair0_1_8148 pair0_2_8148 pair0_3_8148 pair0_4_8148 pair0_5_8148 pair0_6_8148 pair0_7_8148

private theorem pairs1_8148 : (List.finRange 8).all (ledger8148.rawTestPair ranks8148 1)=true :=
  by kernel_check_true

private theorem pairs2_8148 : (List.finRange 8).all (ledger8148.rawTestPair ranks8148 2)=true :=
  by kernel_check_true

private theorem pairs3_8148 : (List.finRange 8).all (ledger8148.rawTestPair ranks8148 3)=true :=
  by kernel_check_true

private theorem pairs4_8148 : (List.finRange 8).all (ledger8148.rawTestPair ranks8148 4)=true :=
  by kernel_check_true

private theorem pairs5_8148 : (List.finRange 8).all (ledger8148.rawTestPair ranks8148 5)=true :=
  by kernel_check_true

private theorem pairs6_8148 : (List.finRange 8).all (ledger8148.rawTestPair ranks8148 6)=true :=
  by kernel_check_true

private theorem pairs7_8148 : (List.finRange 8).all (ledger8148.rawTestPair ranks8148 7)=true :=
  by kernel_check_true

private theorem tail_0_8148 : ledger8148.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8148 : ledger8148.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8148 : ledger8148.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8148 : ledger8148.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8148 : ledger8148.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8148 : ledger8148.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8148 : ledger8148.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8148 : ledger8148.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8148 : ledger8148.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8148 : ledger8148.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8148 : ledger8148.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8148 : ledger8148.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8148 : ledger8148.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8148 : ledger8148.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8148 : ledger8148.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8148 : ledger8148.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8148 : ledger8148.searchHeader ranks8148=true :=
  ledger8148.header_of_parts ranks8148 checkedSlots8148
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8148.rawTestPair ranks8148 u)) pairs0_8148 pairs1_8148 pairs2_8148 pairs3_8148 pairs4_8148 pairs5_8148 pairs6_8148 pairs7_8148)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8148.tailWindow) tail_0_8148 tail_1_8148 tail_2_8148 tail_3_8148 tail_4_8148 tail_5_8148 tail_6_8148 tail_7_8148 tail_8_8148 tail_9_8148 tail_10_8148 tail_11_8148 tail_12_8148 tail_13_8148 tail_14_8148 tail_15_8148)

private def state8148_0000 : PriceSearch.SearchPosition := ⟨5,11,[(6,0,6),(1,0,1),(2,0,2)],[0,3,4,5,7],671576064⟩

private theorem verified8148_0000 : state8148_0000.Tested ledger8148 ranks8148 :=
  by decide +kernel

private def state8148_0001 : PriceSearch.SearchPosition := ⟨6,11,[(6,0,6),(1,0,1)],[0,2,3,4,5,7],443756544⟩

private def saved8148_0001 : PriceSearch.Saved ledger8148 ranks8148 :=
  PriceSearch.Saved.insert state8148_0000 verified8148_0000 (
    PriceSearch.Saved.empty ledger8148 ranks8148)

private theorem verified8148_0001 : state8148_0001.Tested ledger8148 ranks8148 :=
  saved8148_0001.completes state8148_0001 (by decide +kernel)

private def state8148_0002 : PriceSearch.SearchPosition := ⟨6,12,[(6,0,6),(1,0,11)],[0,2,3,4,5,7],395065344⟩

private theorem verified8148_0002 : state8148_0002.Tested ledger8148 ranks8148 :=
  by decide +kernel

private def state8148_0003 : PriceSearch.SearchPosition := ⟨6,11,[(6,0,6),(1,0,4)],[0,2,3,4,5,7],392269824⟩

private theorem verified8148_0003 : state8148_0003.Tested ledger8148 ranks8148 :=
  by decide +kernel

private def state8148_0004 : PriceSearch.SearchPosition := ⟨7,11,[(6,0,6)],[0,1,2,3,4,5,7],242393088⟩

private def saved8148_0004 : PriceSearch.Saved ledger8148 ranks8148 :=
  PriceSearch.Saved.insert state8148_0001 verified8148_0001 (
    PriceSearch.Saved.insert state8148_0002 verified8148_0002 (
    PriceSearch.Saved.insert state8148_0003 verified8148_0003 (
    PriceSearch.Saved.empty ledger8148 ranks8148)))

private theorem verified8148_0004 : state8148_0004.Tested ledger8148 ranks8148 :=
  saved8148_0004.completes state8148_0004 (by decide +kernel)

private def state8148_0005 : PriceSearch.SearchPosition := ⟨7,11,[(6,0,10)],[0,1,2,3,4,5,7],224538624⟩

private theorem verified8148_0005 : state8148_0005.Tested ledger8148 ranks8148 :=
  by decide +kernel

private def state8148_0006 : PriceSearch.SearchPosition := ⟨7,12,[(6,0,11)],[0,1,2,3,4,5,7],203126784⟩

private theorem verified8148_0006 : state8148_0006.Tested ledger8148 ranks8148 :=
  by decide +kernel

private def state8148_0007 : PriceSearch.SearchPosition := ⟨7,11,[(6,0,3)],[0,1,2,3,4,5,7],199163904⟩

private theorem verified8148_0007 : state8148_0007.Tested ledger8148 ranks8148 :=
  by decide +kernel

private def state8148_0008 : PriceSearch.SearchPosition := ⟨7,11,[(6,0,2)],[0,1,2,3,4,5,7],199163904⟩

private theorem verified8148_0008 : state8148_0008.Tested ledger8148 ranks8148 :=
  by decide +kernel

private def state8148_0009 : PriceSearch.SearchPosition := ⟨7,11,[(6,0,5)],[0,1,2,3,4,5,7],199163904⟩

private theorem verified8148_0009 : state8148_0009.Tested ledger8148 ranks8148 :=
  by decide +kernel

private def state8148_0010 : PriceSearch.SearchPosition := ledger8148.rootPosition

private def saved8148_0010 : PriceSearch.Saved ledger8148 ranks8148 :=
  PriceSearch.Saved.insert state8148_0004 verified8148_0004 (
    PriceSearch.Saved.insert state8148_0005 verified8148_0005 (
    PriceSearch.Saved.insert state8148_0006 verified8148_0006 (
    PriceSearch.Saved.insert state8148_0007 verified8148_0007 (
    PriceSearch.Saved.insert state8148_0008 verified8148_0008 (
    PriceSearch.Saved.insert state8148_0009 verified8148_0009 (
    PriceSearch.Saved.empty ledger8148 ranks8148))))))

private theorem verified8148_0010 : state8148_0010.Tested ledger8148 ranks8148 :=
  saved8148_0010.completes state8148_0010 (by decide +kernel)

private theorem covered8148 : ledger8148.Certificate :=
  ledger8148.certificate_search ranks8148 checkedHeader8148 verified8148_0010

def rows : List (Fin 8371) := [8159,8161,8162,8171,8148]

theorem prices : AllPriced rows :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate ledger8159 (catalogue 8159) (by decide +kernel) covered8159 PriceArithmetic.numeric8159,
    PriceSearch.PriceLedger.priced_of_certificate ledger8161 (catalogue 8161) (by decide +kernel) covered8161 PriceArithmetic.numeric8161,
    PriceSearch.PriceLedger.priced_of_certificate ledger8162 (catalogue 8162) (by decide +kernel) covered8162 PriceArithmetic.numeric8162,
    PriceSearch.PriceLedger.priced_of_certificate ledger8171 (catalogue 8171) (by decide +kernel) covered8171 PriceArithmetic.numeric8171,
    PriceSearch.PriceLedger.priced_of_certificate ledger8148 (catalogue 8148) (by decide +kernel) covered8148 PriceArithmetic.numeric8148,
    True.intro⟩

end Levine.BookPair.Verified.EndpointGroup4
