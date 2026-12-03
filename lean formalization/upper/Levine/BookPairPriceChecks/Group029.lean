import Levine.BookPairPriceData.Part046
import Levine.BookPairPriceData.Part048
import Levine.BookPairPriceData.Part051
import Levine.BookPairPriceRankData.Part046
import Levine.BookPairPriceRankData.Part048
import Levine.BookPairPriceRankData.Part051
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1164 : ledger1164.sortedSlot ranks1164 0=true :=
  by decide +kernel

private theorem ordered_1_1164 : ledger1164.sortedSlot ranks1164 1=true :=
  by decide +kernel

private theorem ordered_2_1164 : ledger1164.sortedSlot ranks1164 2=true :=
  by decide +kernel

private theorem ordered_3_1164 : ledger1164.sortedSlot ranks1164 3=true :=
  by decide +kernel

private theorem ordered_4_1164 : ledger1164.sortedSlot ranks1164 4=true :=
  by decide +kernel

private theorem ordered_5_1164 : ledger1164.sortedSlot ranks1164 5=true :=
  by decide +kernel

private theorem ordered_6_1164 : ledger1164.sortedSlot ranks1164 6=true :=
  by decide +kernel

private theorem ordered_7_1164 : ledger1164.sortedSlot ranks1164 7=true :=
  by decide +kernel

private theorem names_0_1164 : ledger1164.coveredSlot ranks1164 0=true :=
  by decide +kernel

private theorem names_1_1164 : ledger1164.coveredSlot ranks1164 1=true :=
  by decide +kernel

private theorem names_2_1164 : ledger1164.coveredSlot ranks1164 2=true :=
  by decide +kernel

private theorem names_3_1164 : ledger1164.coveredSlot ranks1164 3=true :=
  by decide +kernel

private theorem names_4_1164 : ledger1164.coveredSlot ranks1164 4=true :=
  by decide +kernel

private theorem names_5_1164 : ledger1164.coveredSlot ranks1164 5=true :=
  by decide +kernel

private theorem names_6_1164 : ledger1164.coveredSlot ranks1164 6=true :=
  by decide +kernel

private theorem names_7_1164 : ledger1164.coveredSlot ranks1164 7=true :=
  by decide +kernel

private theorem checkedSlots1164 : ledger1164.slotChecks ranks1164=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1164.sortedSlot ranks1164 u && ledger1164.coveredSlot ranks1164 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1164,names_0_1164⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1164,names_1_1164⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1164,names_2_1164⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1164,names_3_1164⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1164,names_4_1164⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1164,names_5_1164⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1164,names_6_1164⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1164,names_7_1164⟩)

private theorem pairs0_1164 : (List.finRange 8).all (ledger1164.rawTestPair ranks1164 0)=true :=
  by decide +kernel

private theorem pairs1_1164 : (List.finRange 8).all (ledger1164.rawTestPair ranks1164 1)=true :=
  by decide +kernel

private theorem pairs2_1164 : (List.finRange 8).all (ledger1164.rawTestPair ranks1164 2)=true :=
  by decide +kernel

private theorem pairs3_1164 : (List.finRange 8).all (ledger1164.rawTestPair ranks1164 3)=true :=
  by decide +kernel

private theorem pairs4_1164 : (List.finRange 8).all (ledger1164.rawTestPair ranks1164 4)=true :=
  by decide +kernel

private theorem pairs5_1164 : (List.finRange 8).all (ledger1164.rawTestPair ranks1164 5)=true :=
  by decide +kernel

private theorem pairs6_1164 : (List.finRange 8).all (ledger1164.rawTestPair ranks1164 6)=true :=
  by decide +kernel

private theorem pairs7_1164 : (List.finRange 8).all (ledger1164.rawTestPair ranks1164 7)=true :=
  by decide +kernel

private theorem tail_0_1164 : ledger1164.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1164 : ledger1164.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1164 : ledger1164.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1164 : ledger1164.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1164 : ledger1164.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1164 : ledger1164.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1164 : ledger1164.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1164 : ledger1164.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1164 : ledger1164.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1164 : ledger1164.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1164 : ledger1164.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1164 : ledger1164.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1164 : ledger1164.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1164 : ledger1164.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1164 : ledger1164.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1164 : ledger1164.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1164 : ledger1164.searchHeader ranks1164=true :=
  ledger1164.header_of_parts ranks1164 checkedSlots1164
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1164.rawTestPair ranks1164 u)) pairs0_1164 pairs1_1164 pairs2_1164 pairs3_1164 pairs4_1164 pairs5_1164 pairs6_1164 pairs7_1164)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1164.tailWindow) tail_0_1164 tail_1_1164 tail_2_1164 tail_3_1164 tail_4_1164 tail_5_1164 tail_6_1164 tail_7_1164 tail_8_1164 tail_9_1164 tail_10_1164 tail_11_1164 tail_12_1164 tail_13_1164 tail_14_1164 tail_15_1164)

theorem covered1164 : ledger1164.Certificate :=
  ledger1164.certificate_search ranks1164 checkedHeader1164 (by decide +kernel)

private theorem ordered_0_1137 : ledger1137.sortedSlot ranks1137 0=true :=
  by decide +kernel

private theorem ordered_1_1137 : ledger1137.sortedSlot ranks1137 1=true :=
  by decide +kernel

private theorem ordered_2_1137 : ledger1137.sortedSlot ranks1137 2=true :=
  by decide +kernel

private theorem ordered_3_1137 : ledger1137.sortedSlot ranks1137 3=true :=
  by decide +kernel

private theorem ordered_4_1137 : ledger1137.sortedSlot ranks1137 4=true :=
  by decide +kernel

private theorem ordered_5_1137 : ledger1137.sortedSlot ranks1137 5=true :=
  by decide +kernel

private theorem ordered_6_1137 : ledger1137.sortedSlot ranks1137 6=true :=
  by decide +kernel

private theorem ordered_7_1137 : ledger1137.sortedSlot ranks1137 7=true :=
  by decide +kernel

private theorem names_0_1137 : ledger1137.coveredSlot ranks1137 0=true :=
  by decide +kernel

private theorem names_1_1137 : ledger1137.coveredSlot ranks1137 1=true :=
  by decide +kernel

private theorem names_2_1137 : ledger1137.coveredSlot ranks1137 2=true :=
  by decide +kernel

private theorem names_3_1137 : ledger1137.coveredSlot ranks1137 3=true :=
  by decide +kernel

private theorem names_4_1137 : ledger1137.coveredSlot ranks1137 4=true :=
  by decide +kernel

private theorem names_5_1137 : ledger1137.coveredSlot ranks1137 5=true :=
  by decide +kernel

private theorem names_6_1137 : ledger1137.coveredSlot ranks1137 6=true :=
  by decide +kernel

private theorem names_7_1137 : ledger1137.coveredSlot ranks1137 7=true :=
  by decide +kernel

private theorem checkedSlots1137 : ledger1137.slotChecks ranks1137=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1137.sortedSlot ranks1137 u && ledger1137.coveredSlot ranks1137 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1137,names_0_1137⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1137,names_1_1137⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1137,names_2_1137⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1137,names_3_1137⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1137,names_4_1137⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1137,names_5_1137⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1137,names_6_1137⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1137,names_7_1137⟩)

private theorem pair0_1_1137 : ledger1137.rawTestPair ranks1137 0 1=true :=
  by decide +kernel

private theorem pair0_2_1137 : ledger1137.rawTestPair ranks1137 0 2=true :=
  by decide +kernel

private theorem pair0_3_1137 : ledger1137.rawTestPair ranks1137 0 3=true :=
  by decide +kernel

private theorem pair0_4_1137 : ledger1137.rawTestPair ranks1137 0 4=true :=
  by decide +kernel

private theorem pair0_5_1137 : ledger1137.rawTestPair ranks1137 0 5=true :=
  by decide +kernel

private theorem pair0_6_1137 : ledger1137.rawTestPair ranks1137 0 6=true :=
  by decide +kernel

private theorem pair0_7_1137 : ledger1137.rawTestPair ranks1137 0 7=true :=
  by decide +kernel

private theorem pairs0_1137 : (List.finRange 8).all (ledger1137.rawTestPair ranks1137 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1137.rawTestPair ranks1137 0)
    (by decide +kernel) pair0_1_1137 pair0_2_1137 pair0_3_1137 pair0_4_1137 pair0_5_1137 pair0_6_1137 pair0_7_1137

private theorem pairs1_1137 : (List.finRange 8).all (ledger1137.rawTestPair ranks1137 1)=true :=
  by decide +kernel

private theorem pairs2_1137 : (List.finRange 8).all (ledger1137.rawTestPair ranks1137 2)=true :=
  by decide +kernel

private theorem pairs3_1137 : (List.finRange 8).all (ledger1137.rawTestPair ranks1137 3)=true :=
  by decide +kernel

private theorem pairs4_1137 : (List.finRange 8).all (ledger1137.rawTestPair ranks1137 4)=true :=
  by decide +kernel

private theorem pairs5_1137 : (List.finRange 8).all (ledger1137.rawTestPair ranks1137 5)=true :=
  by decide +kernel

private theorem pairs6_1137 : (List.finRange 8).all (ledger1137.rawTestPair ranks1137 6)=true :=
  by decide +kernel

private theorem pairs7_1137 : (List.finRange 8).all (ledger1137.rawTestPair ranks1137 7)=true :=
  by decide +kernel

private theorem tail_0_1137 : ledger1137.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1137 : ledger1137.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1137 : ledger1137.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1137 : ledger1137.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1137 : ledger1137.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1137 : ledger1137.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1137 : ledger1137.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1137 : ledger1137.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1137 : ledger1137.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1137 : ledger1137.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1137 : ledger1137.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1137 : ledger1137.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1137 : ledger1137.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1137 : ledger1137.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1137 : ledger1137.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1137 : ledger1137.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1137 : ledger1137.searchHeader ranks1137=true :=
  ledger1137.header_of_parts ranks1137 checkedSlots1137
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1137.rawTestPair ranks1137 u)) pairs0_1137 pairs1_1137 pairs2_1137 pairs3_1137 pairs4_1137 pairs5_1137 pairs6_1137 pairs7_1137)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1137.tailWindow) tail_0_1137 tail_1_1137 tail_2_1137 tail_3_1137 tail_4_1137 tail_5_1137 tail_6_1137 tail_7_1137 tail_8_1137 tail_9_1137 tail_10_1137 tail_11_1137 tail_12_1137 tail_13_1137 tail_14_1137 tail_15_1137)

theorem covered1137 : ledger1137.Certificate :=
  ledger1137.certificate_search ranks1137 checkedHeader1137 (by decide +kernel)

private theorem ordered_0_1141 : ledger1141.sortedSlot ranks1141 0=true :=
  by decide +kernel

private theorem ordered_1_1141 : ledger1141.sortedSlot ranks1141 1=true :=
  by decide +kernel

private theorem ordered_2_1141 : ledger1141.sortedSlot ranks1141 2=true :=
  by decide +kernel

private theorem ordered_3_1141 : ledger1141.sortedSlot ranks1141 3=true :=
  by decide +kernel

private theorem ordered_4_1141 : ledger1141.sortedSlot ranks1141 4=true :=
  by decide +kernel

private theorem ordered_5_1141 : ledger1141.sortedSlot ranks1141 5=true :=
  by decide +kernel

private theorem ordered_6_1141 : ledger1141.sortedSlot ranks1141 6=true :=
  by decide +kernel

private theorem ordered_7_1141 : ledger1141.sortedSlot ranks1141 7=true :=
  by decide +kernel

private theorem names_0_1141 : ledger1141.coveredSlot ranks1141 0=true :=
  by decide +kernel

private theorem names_1_1141 : ledger1141.coveredSlot ranks1141 1=true :=
  by decide +kernel

private theorem names_2_1141 : ledger1141.coveredSlot ranks1141 2=true :=
  by decide +kernel

private theorem names_3_1141 : ledger1141.coveredSlot ranks1141 3=true :=
  by decide +kernel

private theorem names_4_1141 : ledger1141.coveredSlot ranks1141 4=true :=
  by decide +kernel

private theorem names_5_1141 : ledger1141.coveredSlot ranks1141 5=true :=
  by decide +kernel

private theorem names_6_1141 : ledger1141.coveredSlot ranks1141 6=true :=
  by decide +kernel

private theorem names_7_1141 : ledger1141.coveredSlot ranks1141 7=true :=
  by decide +kernel

private theorem checkedSlots1141 : ledger1141.slotChecks ranks1141=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1141.sortedSlot ranks1141 u && ledger1141.coveredSlot ranks1141 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1141,names_0_1141⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1141,names_1_1141⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1141,names_2_1141⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1141,names_3_1141⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1141,names_4_1141⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1141,names_5_1141⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1141,names_6_1141⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1141,names_7_1141⟩)

private theorem pair0_1_1141 : ledger1141.rawTestPair ranks1141 0 1=true :=
  by decide +kernel

private theorem pair0_2_1141 : ledger1141.rawTestPair ranks1141 0 2=true :=
  by decide +kernel

private theorem pair0_3_1141 : ledger1141.rawTestPair ranks1141 0 3=true :=
  by decide +kernel

private theorem pair0_4_1141 : ledger1141.rawTestPair ranks1141 0 4=true :=
  by decide +kernel

private theorem pair0_5_1141 : ledger1141.rawTestPair ranks1141 0 5=true :=
  by decide +kernel

private theorem pair0_6_1141 : ledger1141.rawTestPair ranks1141 0 6=true :=
  by decide +kernel

private theorem pair0_7_1141 : ledger1141.rawTestPair ranks1141 0 7=true :=
  by decide +kernel

private theorem pairs0_1141 : (List.finRange 8).all (ledger1141.rawTestPair ranks1141 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1141.rawTestPair ranks1141 0)
    (by decide +kernel) pair0_1_1141 pair0_2_1141 pair0_3_1141 pair0_4_1141 pair0_5_1141 pair0_6_1141 pair0_7_1141

private theorem pairs1_1141 : (List.finRange 8).all (ledger1141.rawTestPair ranks1141 1)=true :=
  by decide +kernel

private theorem pairs2_1141 : (List.finRange 8).all (ledger1141.rawTestPair ranks1141 2)=true :=
  by decide +kernel

private theorem pairs3_1141 : (List.finRange 8).all (ledger1141.rawTestPair ranks1141 3)=true :=
  by decide +kernel

private theorem pairs4_1141 : (List.finRange 8).all (ledger1141.rawTestPair ranks1141 4)=true :=
  by decide +kernel

private theorem pairs5_1141 : (List.finRange 8).all (ledger1141.rawTestPair ranks1141 5)=true :=
  by decide +kernel

private theorem pairs6_1141 : (List.finRange 8).all (ledger1141.rawTestPair ranks1141 6)=true :=
  by decide +kernel

private theorem pairs7_1141 : (List.finRange 8).all (ledger1141.rawTestPair ranks1141 7)=true :=
  by decide +kernel

private theorem tail_0_1141 : ledger1141.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1141 : ledger1141.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1141 : ledger1141.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1141 : ledger1141.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1141 : ledger1141.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1141 : ledger1141.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1141 : ledger1141.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1141 : ledger1141.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1141 : ledger1141.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1141 : ledger1141.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1141 : ledger1141.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1141 : ledger1141.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1141 : ledger1141.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1141 : ledger1141.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1141 : ledger1141.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1141 : ledger1141.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1141 : ledger1141.searchHeader ranks1141=true :=
  ledger1141.header_of_parts ranks1141 checkedSlots1141
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1141.rawTestPair ranks1141 u)) pairs0_1141 pairs1_1141 pairs2_1141 pairs3_1141 pairs4_1141 pairs5_1141 pairs6_1141 pairs7_1141)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1141.tailWindow) tail_0_1141 tail_1_1141 tail_2_1141 tail_3_1141 tail_4_1141 tail_5_1141 tail_6_1141 tail_7_1141 tail_8_1141 tail_9_1141 tail_10_1141 tail_11_1141 tail_12_1141 tail_13_1141 tail_14_1141 tail_15_1141)

theorem covered1141 : ledger1141.Certificate :=
  ledger1141.certificate_search ranks1141 checkedHeader1141 (by decide +kernel)

private theorem ordered_0_1203 : ledger1203.sortedSlot ranks1203 0=true :=
  by decide +kernel

private theorem ordered_1_1203 : ledger1203.sortedSlot ranks1203 1=true :=
  by decide +kernel

private theorem ordered_2_1203 : ledger1203.sortedSlot ranks1203 2=true :=
  by decide +kernel

private theorem ordered_3_1203 : ledger1203.sortedSlot ranks1203 3=true :=
  by decide +kernel

private theorem ordered_4_1203 : ledger1203.sortedSlot ranks1203 4=true :=
  by decide +kernel

private theorem ordered_5_1203 : ledger1203.sortedSlot ranks1203 5=true :=
  by decide +kernel

private theorem ordered_6_1203 : ledger1203.sortedSlot ranks1203 6=true :=
  by decide +kernel

private theorem ordered_7_1203 : ledger1203.sortedSlot ranks1203 7=true :=
  by decide +kernel

private theorem names_0_1203 : ledger1203.coveredSlot ranks1203 0=true :=
  by decide +kernel

private theorem names_1_1203 : ledger1203.coveredSlot ranks1203 1=true :=
  by decide +kernel

private theorem names_2_1203 : ledger1203.coveredSlot ranks1203 2=true :=
  by decide +kernel

private theorem names_3_1203 : ledger1203.coveredSlot ranks1203 3=true :=
  by decide +kernel

private theorem names_4_1203 : ledger1203.coveredSlot ranks1203 4=true :=
  by decide +kernel

private theorem names_5_1203 : ledger1203.coveredSlot ranks1203 5=true :=
  by decide +kernel

private theorem names_6_1203 : ledger1203.coveredSlot ranks1203 6=true :=
  by decide +kernel

private theorem names_7_1203 : ledger1203.coveredSlot ranks1203 7=true :=
  by decide +kernel

private theorem checkedSlots1203 : ledger1203.slotChecks ranks1203=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1203.sortedSlot ranks1203 u && ledger1203.coveredSlot ranks1203 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1203,names_0_1203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1203,names_1_1203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1203,names_2_1203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1203,names_3_1203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1203,names_4_1203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1203,names_5_1203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1203,names_6_1203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1203,names_7_1203⟩)

private theorem pairs0_1203 : (List.finRange 8).all (ledger1203.rawTestPair ranks1203 0)=true :=
  by decide +kernel

private theorem pairs1_1203 : (List.finRange 8).all (ledger1203.rawTestPair ranks1203 1)=true :=
  by decide +kernel

private theorem pairs2_1203 : (List.finRange 8).all (ledger1203.rawTestPair ranks1203 2)=true :=
  by decide +kernel

private theorem pairs3_1203 : (List.finRange 8).all (ledger1203.rawTestPair ranks1203 3)=true :=
  by decide +kernel

private theorem pairs4_1203 : (List.finRange 8).all (ledger1203.rawTestPair ranks1203 4)=true :=
  by decide +kernel

private theorem pairs5_1203 : (List.finRange 8).all (ledger1203.rawTestPair ranks1203 5)=true :=
  by decide +kernel

private theorem pairs6_1203 : (List.finRange 8).all (ledger1203.rawTestPair ranks1203 6)=true :=
  by decide +kernel

private theorem pairs7_1203 : (List.finRange 8).all (ledger1203.rawTestPair ranks1203 7)=true :=
  by decide +kernel

private theorem tail_0_1203 : ledger1203.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1203 : ledger1203.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1203 : ledger1203.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1203 : ledger1203.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1203 : ledger1203.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1203 : ledger1203.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1203 : ledger1203.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1203 : ledger1203.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1203 : ledger1203.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1203 : ledger1203.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1203 : ledger1203.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1203 : ledger1203.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1203 : ledger1203.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1203 : ledger1203.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1203 : ledger1203.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1203 : ledger1203.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1203 : ledger1203.searchHeader ranks1203=true :=
  ledger1203.header_of_parts ranks1203 checkedSlots1203
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1203.rawTestPair ranks1203 u)) pairs0_1203 pairs1_1203 pairs2_1203 pairs3_1203 pairs4_1203 pairs5_1203 pairs6_1203 pairs7_1203)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1203.tailWindow) tail_0_1203 tail_1_1203 tail_2_1203 tail_3_1203 tail_4_1203 tail_5_1203 tail_6_1203 tail_7_1203 tail_8_1203 tail_9_1203 tail_10_1203 tail_11_1203 tail_12_1203 tail_13_1203 tail_14_1203 tail_15_1203)

theorem covered1203 : ledger1203.Certificate :=
  ledger1203.certificate_search ranks1203 checkedHeader1203 (by decide +kernel)

private theorem ordered_0_1158 : ledger1158.sortedSlot ranks1158 0=true :=
  by decide +kernel

private theorem ordered_1_1158 : ledger1158.sortedSlot ranks1158 1=true :=
  by decide +kernel

private theorem ordered_2_1158 : ledger1158.sortedSlot ranks1158 2=true :=
  by decide +kernel

private theorem ordered_3_1158 : ledger1158.sortedSlot ranks1158 3=true :=
  by decide +kernel

private theorem ordered_4_1158 : ledger1158.sortedSlot ranks1158 4=true :=
  by decide +kernel

private theorem ordered_5_1158 : ledger1158.sortedSlot ranks1158 5=true :=
  by decide +kernel

private theorem ordered_6_1158 : ledger1158.sortedSlot ranks1158 6=true :=
  by decide +kernel

private theorem ordered_7_1158 : ledger1158.sortedSlot ranks1158 7=true :=
  by decide +kernel

private theorem names_0_1158 : ledger1158.coveredSlot ranks1158 0=true :=
  by decide +kernel

private theorem names_1_1158 : ledger1158.coveredSlot ranks1158 1=true :=
  by decide +kernel

private theorem names_2_1158 : ledger1158.coveredSlot ranks1158 2=true :=
  by decide +kernel

private theorem names_3_1158 : ledger1158.coveredSlot ranks1158 3=true :=
  by decide +kernel

private theorem names_4_1158 : ledger1158.coveredSlot ranks1158 4=true :=
  by decide +kernel

private theorem names_5_1158 : ledger1158.coveredSlot ranks1158 5=true :=
  by decide +kernel

private theorem names_6_1158 : ledger1158.coveredSlot ranks1158 6=true :=
  by decide +kernel

private theorem names_7_1158 : ledger1158.coveredSlot ranks1158 7=true :=
  by decide +kernel

private theorem checkedSlots1158 : ledger1158.slotChecks ranks1158=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1158.sortedSlot ranks1158 u && ledger1158.coveredSlot ranks1158 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1158,names_0_1158⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1158,names_1_1158⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1158,names_2_1158⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1158,names_3_1158⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1158,names_4_1158⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1158,names_5_1158⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1158,names_6_1158⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1158,names_7_1158⟩)

private theorem pair0_1_1158 : ledger1158.rawTestPair ranks1158 0 1=true :=
  by decide +kernel

private theorem pair0_2_1158 : ledger1158.rawTestPair ranks1158 0 2=true :=
  by decide +kernel

private theorem pair0_3_1158 : ledger1158.rawTestPair ranks1158 0 3=true :=
  by decide +kernel

private theorem pair0_4_1158 : ledger1158.rawTestPair ranks1158 0 4=true :=
  by decide +kernel

private theorem pair0_5_1158 : ledger1158.rawTestPair ranks1158 0 5=true :=
  by decide +kernel

private theorem pair0_6_1158 : ledger1158.rawTestPair ranks1158 0 6=true :=
  by decide +kernel

private theorem pair0_7_1158 : ledger1158.rawTestPair ranks1158 0 7=true :=
  by decide +kernel

private theorem pairs0_1158 : (List.finRange 8).all (ledger1158.rawTestPair ranks1158 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1158.rawTestPair ranks1158 0)
    (by decide +kernel) pair0_1_1158 pair0_2_1158 pair0_3_1158 pair0_4_1158 pair0_5_1158 pair0_6_1158 pair0_7_1158

private theorem pairs1_1158 : (List.finRange 8).all (ledger1158.rawTestPair ranks1158 1)=true :=
  by decide +kernel

private theorem pairs2_1158 : (List.finRange 8).all (ledger1158.rawTestPair ranks1158 2)=true :=
  by decide +kernel

private theorem pairs3_1158 : (List.finRange 8).all (ledger1158.rawTestPair ranks1158 3)=true :=
  by decide +kernel

private theorem pairs4_1158 : (List.finRange 8).all (ledger1158.rawTestPair ranks1158 4)=true :=
  by decide +kernel

private theorem pairs5_1158 : (List.finRange 8).all (ledger1158.rawTestPair ranks1158 5)=true :=
  by decide +kernel

private theorem pairs6_1158 : (List.finRange 8).all (ledger1158.rawTestPair ranks1158 6)=true :=
  by decide +kernel

private theorem pairs7_1158 : (List.finRange 8).all (ledger1158.rawTestPair ranks1158 7)=true :=
  by decide +kernel

private theorem tail_0_1158 : ledger1158.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1158 : ledger1158.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1158 : ledger1158.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1158 : ledger1158.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1158 : ledger1158.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1158 : ledger1158.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1158 : ledger1158.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1158 : ledger1158.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1158 : ledger1158.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1158 : ledger1158.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1158 : ledger1158.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1158 : ledger1158.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1158 : ledger1158.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1158 : ledger1158.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1158 : ledger1158.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1158 : ledger1158.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1158 : ledger1158.searchHeader ranks1158=true :=
  ledger1158.header_of_parts ranks1158 checkedSlots1158
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1158.rawTestPair ranks1158 u)) pairs0_1158 pairs1_1158 pairs2_1158 pairs3_1158 pairs4_1158 pairs5_1158 pairs6_1158 pairs7_1158)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1158.tailWindow) tail_0_1158 tail_1_1158 tail_2_1158 tail_3_1158 tail_4_1158 tail_5_1158 tail_6_1158 tail_7_1158 tail_8_1158 tail_9_1158 tail_10_1158 tail_11_1158 tail_12_1158 tail_13_1158 tail_14_1158 tail_15_1158)

theorem covered1158 : ledger1158.Certificate :=
  ledger1158.certificate_search ranks1158 checkedHeader1158 (by decide +kernel)

private theorem ordered_0_1194 : ledger1194.sortedSlot ranks1194 0=true :=
  by decide +kernel

private theorem ordered_1_1194 : ledger1194.sortedSlot ranks1194 1=true :=
  by decide +kernel

private theorem ordered_2_1194 : ledger1194.sortedSlot ranks1194 2=true :=
  by decide +kernel

private theorem ordered_3_1194 : ledger1194.sortedSlot ranks1194 3=true :=
  by decide +kernel

private theorem ordered_4_1194 : ledger1194.sortedSlot ranks1194 4=true :=
  by decide +kernel

private theorem ordered_5_1194 : ledger1194.sortedSlot ranks1194 5=true :=
  by decide +kernel

private theorem ordered_6_1194 : ledger1194.sortedSlot ranks1194 6=true :=
  by decide +kernel

private theorem ordered_7_1194 : ledger1194.sortedSlot ranks1194 7=true :=
  by decide +kernel

private theorem names_0_1194 : ledger1194.coveredSlot ranks1194 0=true :=
  by decide +kernel

private theorem names_1_1194 : ledger1194.coveredSlot ranks1194 1=true :=
  by decide +kernel

private theorem names_2_1194 : ledger1194.coveredSlot ranks1194 2=true :=
  by decide +kernel

private theorem names_3_1194 : ledger1194.coveredSlot ranks1194 3=true :=
  by decide +kernel

private theorem names_4_1194 : ledger1194.coveredSlot ranks1194 4=true :=
  by decide +kernel

private theorem names_5_1194 : ledger1194.coveredSlot ranks1194 5=true :=
  by decide +kernel

private theorem names_6_1194 : ledger1194.coveredSlot ranks1194 6=true :=
  by decide +kernel

private theorem names_7_1194 : ledger1194.coveredSlot ranks1194 7=true :=
  by decide +kernel

private theorem checkedSlots1194 : ledger1194.slotChecks ranks1194=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1194.sortedSlot ranks1194 u && ledger1194.coveredSlot ranks1194 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1194,names_0_1194⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1194,names_1_1194⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1194,names_2_1194⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1194,names_3_1194⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1194,names_4_1194⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1194,names_5_1194⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1194,names_6_1194⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1194,names_7_1194⟩)

private theorem pair0_1_1194 : ledger1194.rawTestPair ranks1194 0 1=true :=
  by decide +kernel

private theorem pair0_2_1194 : ledger1194.rawTestPair ranks1194 0 2=true :=
  by decide +kernel

private theorem pair0_3_1194 : ledger1194.rawTestPair ranks1194 0 3=true :=
  by decide +kernel

private theorem pair0_4_1194 : ledger1194.rawTestPair ranks1194 0 4=true :=
  by decide +kernel

private theorem pair0_5_1194 : ledger1194.rawTestPair ranks1194 0 5=true :=
  by decide +kernel

private theorem pair0_6_1194 : ledger1194.rawTestPair ranks1194 0 6=true :=
  by decide +kernel

private theorem pair0_7_1194 : ledger1194.rawTestPair ranks1194 0 7=true :=
  by decide +kernel

private theorem pairs0_1194 : (List.finRange 8).all (ledger1194.rawTestPair ranks1194 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1194.rawTestPair ranks1194 0)
    (by decide +kernel) pair0_1_1194 pair0_2_1194 pair0_3_1194 pair0_4_1194 pair0_5_1194 pair0_6_1194 pair0_7_1194

private theorem pairs1_1194 : (List.finRange 8).all (ledger1194.rawTestPair ranks1194 1)=true :=
  by decide +kernel

private theorem pairs2_1194 : (List.finRange 8).all (ledger1194.rawTestPair ranks1194 2)=true :=
  by decide +kernel

private theorem pairs3_1194 : (List.finRange 8).all (ledger1194.rawTestPair ranks1194 3)=true :=
  by decide +kernel

private theorem pairs4_1194 : (List.finRange 8).all (ledger1194.rawTestPair ranks1194 4)=true :=
  by decide +kernel

private theorem pairs5_1194 : (List.finRange 8).all (ledger1194.rawTestPair ranks1194 5)=true :=
  by decide +kernel

private theorem pairs6_1194 : (List.finRange 8).all (ledger1194.rawTestPair ranks1194 6)=true :=
  by decide +kernel

private theorem pairs7_1194 : (List.finRange 8).all (ledger1194.rawTestPair ranks1194 7)=true :=
  by decide +kernel

private theorem tail_0_1194 : ledger1194.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1194 : ledger1194.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1194 : ledger1194.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1194 : ledger1194.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1194 : ledger1194.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1194 : ledger1194.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1194 : ledger1194.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1194 : ledger1194.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1194 : ledger1194.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1194 : ledger1194.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1194 : ledger1194.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1194 : ledger1194.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1194 : ledger1194.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1194 : ledger1194.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1194 : ledger1194.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1194 : ledger1194.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1194 : ledger1194.searchHeader ranks1194=true :=
  ledger1194.header_of_parts ranks1194 checkedSlots1194
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1194.rawTestPair ranks1194 u)) pairs0_1194 pairs1_1194 pairs2_1194 pairs3_1194 pairs4_1194 pairs5_1194 pairs6_1194 pairs7_1194)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1194.tailWindow) tail_0_1194 tail_1_1194 tail_2_1194 tail_3_1194 tail_4_1194 tail_5_1194 tail_6_1194 tail_7_1194 tail_8_1194 tail_9_1194 tail_10_1194 tail_11_1194 tail_12_1194 tail_13_1194 tail_14_1194 tail_15_1194)

private def state1194_0000 : PriceSearch.SearchPosition := ledger1194.rootPosition

private theorem verified1194_0000 : state1194_0000.Tested ledger1194 ranks1194 :=
  by decide +kernel

theorem covered1194 : ledger1194.Certificate :=
  ledger1194.certificate_search ranks1194 checkedHeader1194 verified1194_0000

private theorem ordered_0_1147 : ledger1147.sortedSlot ranks1147 0=true :=
  by decide +kernel

private theorem ordered_1_1147 : ledger1147.sortedSlot ranks1147 1=true :=
  by decide +kernel

private theorem ordered_2_1147 : ledger1147.sortedSlot ranks1147 2=true :=
  by decide +kernel

private theorem ordered_3_1147 : ledger1147.sortedSlot ranks1147 3=true :=
  by decide +kernel

private theorem ordered_4_1147 : ledger1147.sortedSlot ranks1147 4=true :=
  by decide +kernel

private theorem ordered_5_1147 : ledger1147.sortedSlot ranks1147 5=true :=
  by decide +kernel

private theorem ordered_6_1147 : ledger1147.sortedSlot ranks1147 6=true :=
  by decide +kernel

private theorem ordered_7_1147 : ledger1147.sortedSlot ranks1147 7=true :=
  by decide +kernel

private theorem names_0_1147 : ledger1147.coveredSlot ranks1147 0=true :=
  by decide +kernel

private theorem names_1_1147 : ledger1147.coveredSlot ranks1147 1=true :=
  by decide +kernel

private theorem names_2_1147 : ledger1147.coveredSlot ranks1147 2=true :=
  by decide +kernel

private theorem names_3_1147 : ledger1147.coveredSlot ranks1147 3=true :=
  by decide +kernel

private theorem names_4_1147 : ledger1147.coveredSlot ranks1147 4=true :=
  by decide +kernel

private theorem names_5_1147 : ledger1147.coveredSlot ranks1147 5=true :=
  by decide +kernel

private theorem names_6_1147 : ledger1147.coveredSlot ranks1147 6=true :=
  by decide +kernel

private theorem names_7_1147 : ledger1147.coveredSlot ranks1147 7=true :=
  by decide +kernel

private theorem checkedSlots1147 : ledger1147.slotChecks ranks1147=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1147.sortedSlot ranks1147 u && ledger1147.coveredSlot ranks1147 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1147,names_0_1147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1147,names_1_1147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1147,names_2_1147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1147,names_3_1147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1147,names_4_1147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1147,names_5_1147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1147,names_6_1147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1147,names_7_1147⟩)

private theorem pair0_1_1147 : ledger1147.rawTestPair ranks1147 0 1=true :=
  by decide +kernel

private theorem pair0_2_1147 : ledger1147.rawTestPair ranks1147 0 2=true :=
  by decide +kernel

private theorem pair0_3_1147 : ledger1147.rawTestPair ranks1147 0 3=true :=
  by decide +kernel

private theorem pair0_4_1147 : ledger1147.rawTestPair ranks1147 0 4=true :=
  by decide +kernel

private theorem pair0_5_1147 : ledger1147.rawTestPair ranks1147 0 5=true :=
  by decide +kernel

private theorem pair0_6_1147 : ledger1147.rawTestPair ranks1147 0 6=true :=
  by decide +kernel

private theorem pair0_7_1147 : ledger1147.rawTestPair ranks1147 0 7=true :=
  by decide +kernel

private theorem pairs0_1147 : (List.finRange 8).all (ledger1147.rawTestPair ranks1147 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1147.rawTestPair ranks1147 0)
    (by decide +kernel) pair0_1_1147 pair0_2_1147 pair0_3_1147 pair0_4_1147 pair0_5_1147 pair0_6_1147 pair0_7_1147

private theorem pairs1_1147 : (List.finRange 8).all (ledger1147.rawTestPair ranks1147 1)=true :=
  by decide +kernel

private theorem pairs2_1147 : (List.finRange 8).all (ledger1147.rawTestPair ranks1147 2)=true :=
  by decide +kernel

private theorem pairs3_1147 : (List.finRange 8).all (ledger1147.rawTestPair ranks1147 3)=true :=
  by decide +kernel

private theorem pairs4_1147 : (List.finRange 8).all (ledger1147.rawTestPair ranks1147 4)=true :=
  by decide +kernel

private theorem pairs5_1147 : (List.finRange 8).all (ledger1147.rawTestPair ranks1147 5)=true :=
  by decide +kernel

private theorem pairs6_1147 : (List.finRange 8).all (ledger1147.rawTestPair ranks1147 6)=true :=
  by decide +kernel

private theorem pairs7_1147 : (List.finRange 8).all (ledger1147.rawTestPair ranks1147 7)=true :=
  by decide +kernel

private theorem tail_0_1147 : ledger1147.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1147 : ledger1147.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1147 : ledger1147.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1147 : ledger1147.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1147 : ledger1147.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1147 : ledger1147.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1147 : ledger1147.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1147 : ledger1147.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1147 : ledger1147.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1147 : ledger1147.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1147 : ledger1147.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1147 : ledger1147.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1147 : ledger1147.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1147 : ledger1147.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1147 : ledger1147.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1147 : ledger1147.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1147 : ledger1147.searchHeader ranks1147=true :=
  ledger1147.header_of_parts ranks1147 checkedSlots1147
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1147.rawTestPair ranks1147 u)) pairs0_1147 pairs1_1147 pairs2_1147 pairs3_1147 pairs4_1147 pairs5_1147 pairs6_1147 pairs7_1147)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1147.tailWindow) tail_0_1147 tail_1_1147 tail_2_1147 tail_3_1147 tail_4_1147 tail_5_1147 tail_6_1147 tail_7_1147 tail_8_1147 tail_9_1147 tail_10_1147 tail_11_1147 tail_12_1147 tail_13_1147 tail_14_1147 tail_15_1147)

private def state1147_0000 : PriceSearch.SearchPosition := ledger1147.rootPosition

private theorem verified1147_0000 : state1147_0000.Tested ledger1147 ranks1147 :=
  by decide +kernel

theorem covered1147 : ledger1147.Certificate :=
  ledger1147.certificate_search ranks1147 checkedHeader1147 verified1147_0000

private theorem ordered_0_1226 : ledger1226.sortedSlot ranks1226 0=true :=
  by decide +kernel

private theorem ordered_1_1226 : ledger1226.sortedSlot ranks1226 1=true :=
  by decide +kernel

private theorem ordered_2_1226 : ledger1226.sortedSlot ranks1226 2=true :=
  by decide +kernel

private theorem ordered_3_1226 : ledger1226.sortedSlot ranks1226 3=true :=
  by decide +kernel

private theorem ordered_4_1226 : ledger1226.sortedSlot ranks1226 4=true :=
  by decide +kernel

private theorem ordered_5_1226 : ledger1226.sortedSlot ranks1226 5=true :=
  by decide +kernel

private theorem ordered_6_1226 : ledger1226.sortedSlot ranks1226 6=true :=
  by decide +kernel

private theorem ordered_7_1226 : ledger1226.sortedSlot ranks1226 7=true :=
  by decide +kernel

private theorem names_0_1226 : ledger1226.coveredSlot ranks1226 0=true :=
  by decide +kernel

private theorem names_1_1226 : ledger1226.coveredSlot ranks1226 1=true :=
  by decide +kernel

private theorem names_2_1226 : ledger1226.coveredSlot ranks1226 2=true :=
  by decide +kernel

private theorem names_3_1226 : ledger1226.coveredSlot ranks1226 3=true :=
  by decide +kernel

private theorem names_4_1226 : ledger1226.coveredSlot ranks1226 4=true :=
  by decide +kernel

private theorem names_5_1226 : ledger1226.coveredSlot ranks1226 5=true :=
  by decide +kernel

private theorem names_6_1226 : ledger1226.coveredSlot ranks1226 6=true :=
  by decide +kernel

private theorem names_7_1226 : ledger1226.coveredSlot ranks1226 7=true :=
  by decide +kernel

private theorem checkedSlots1226 : ledger1226.slotChecks ranks1226=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1226.sortedSlot ranks1226 u && ledger1226.coveredSlot ranks1226 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1226,names_0_1226⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1226,names_1_1226⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1226,names_2_1226⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1226,names_3_1226⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1226,names_4_1226⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1226,names_5_1226⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1226,names_6_1226⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1226,names_7_1226⟩)

private theorem pair0_1_1226 : ledger1226.rawTestPair ranks1226 0 1=true :=
  by decide +kernel

private theorem pair0_2_1226 : ledger1226.rawTestPair ranks1226 0 2=true :=
  by decide +kernel

private theorem pair0_3_1226 : ledger1226.rawTestPair ranks1226 0 3=true :=
  by decide +kernel

private theorem pair0_4_1226 : ledger1226.rawTestPair ranks1226 0 4=true :=
  by decide +kernel

private theorem pair0_5_1226 : ledger1226.rawTestPair ranks1226 0 5=true :=
  by decide +kernel

private theorem pair0_6_1226 : ledger1226.rawTestPair ranks1226 0 6=true :=
  by decide +kernel

private theorem pair0_7_1226 : ledger1226.rawTestPair ranks1226 0 7=true :=
  by decide +kernel

private theorem pairs0_1226 : (List.finRange 8).all (ledger1226.rawTestPair ranks1226 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1226.rawTestPair ranks1226 0)
    (by decide +kernel) pair0_1_1226 pair0_2_1226 pair0_3_1226 pair0_4_1226 pair0_5_1226 pair0_6_1226 pair0_7_1226

private theorem pairs1_1226 : (List.finRange 8).all (ledger1226.rawTestPair ranks1226 1)=true :=
  by decide +kernel

private theorem pairs2_1226 : (List.finRange 8).all (ledger1226.rawTestPair ranks1226 2)=true :=
  by decide +kernel

private theorem pairs3_1226 : (List.finRange 8).all (ledger1226.rawTestPair ranks1226 3)=true :=
  by decide +kernel

private theorem pairs4_1226 : (List.finRange 8).all (ledger1226.rawTestPair ranks1226 4)=true :=
  by decide +kernel

private theorem pairs5_1226 : (List.finRange 8).all (ledger1226.rawTestPair ranks1226 5)=true :=
  by decide +kernel

private theorem pairs6_1226 : (List.finRange 8).all (ledger1226.rawTestPair ranks1226 6)=true :=
  by decide +kernel

private theorem pairs7_1226 : (List.finRange 8).all (ledger1226.rawTestPair ranks1226 7)=true :=
  by decide +kernel

private theorem tail_0_1226 : ledger1226.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1226 : ledger1226.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1226 : ledger1226.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1226 : ledger1226.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1226 : ledger1226.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1226 : ledger1226.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1226 : ledger1226.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1226 : ledger1226.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1226 : ledger1226.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1226 : ledger1226.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1226 : ledger1226.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1226 : ledger1226.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1226 : ledger1226.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1226 : ledger1226.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1226 : ledger1226.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1226 : ledger1226.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1226 : ledger1226.searchHeader ranks1226=true :=
  ledger1226.header_of_parts ranks1226 checkedSlots1226
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1226.rawTestPair ranks1226 u)) pairs0_1226 pairs1_1226 pairs2_1226 pairs3_1226 pairs4_1226 pairs5_1226 pairs6_1226 pairs7_1226)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1226.tailWindow) tail_0_1226 tail_1_1226 tail_2_1226 tail_3_1226 tail_4_1226 tail_5_1226 tail_6_1226 tail_7_1226 tail_8_1226 tail_9_1226 tail_10_1226 tail_11_1226 tail_12_1226 tail_13_1226 tail_14_1226 tail_15_1226)

private def state1226_0000 : PriceSearch.SearchPosition := ledger1226.rootPosition

private theorem verified1226_0000 : state1226_0000.Tested ledger1226 ranks1226 :=
  by decide +kernel

theorem covered1226 : ledger1226.Certificate :=
  ledger1226.certificate_search ranks1226 checkedHeader1226 verified1226_0000

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1214 : ledger1214.sortedSlot ranks1214 0=true :=
  by decide +kernel

private theorem ordered_1_1214 : ledger1214.sortedSlot ranks1214 1=true :=
  by decide +kernel

private theorem ordered_2_1214 : ledger1214.sortedSlot ranks1214 2=true :=
  by decide +kernel

private theorem ordered_3_1214 : ledger1214.sortedSlot ranks1214 3=true :=
  by decide +kernel

private theorem ordered_4_1214 : ledger1214.sortedSlot ranks1214 4=true :=
  by decide +kernel

private theorem ordered_5_1214 : ledger1214.sortedSlot ranks1214 5=true :=
  by decide +kernel

private theorem ordered_6_1214 : ledger1214.sortedSlot ranks1214 6=true :=
  by decide +kernel

private theorem ordered_7_1214 : ledger1214.sortedSlot ranks1214 7=true :=
  by decide +kernel

private theorem names_0_1214 : ledger1214.coveredSlot ranks1214 0=true :=
  by decide +kernel

private theorem names_1_1214 : ledger1214.coveredSlot ranks1214 1=true :=
  by decide +kernel

private theorem names_2_1214 : ledger1214.coveredSlot ranks1214 2=true :=
  by decide +kernel

private theorem names_3_1214 : ledger1214.coveredSlot ranks1214 3=true :=
  by decide +kernel

private theorem names_4_1214 : ledger1214.coveredSlot ranks1214 4=true :=
  by decide +kernel

private theorem names_5_1214 : ledger1214.coveredSlot ranks1214 5=true :=
  by decide +kernel

private theorem names_6_1214 : ledger1214.coveredSlot ranks1214 6=true :=
  by decide +kernel

private theorem names_7_1214 : ledger1214.coveredSlot ranks1214 7=true :=
  by decide +kernel

private theorem checkedSlots1214 : ledger1214.slotChecks ranks1214=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1214.sortedSlot ranks1214 u && ledger1214.coveredSlot ranks1214 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1214,names_0_1214⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1214,names_1_1214⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1214,names_2_1214⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1214,names_3_1214⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1214,names_4_1214⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1214,names_5_1214⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1214,names_6_1214⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1214,names_7_1214⟩)

private theorem pairs0_1214 : (List.finRange 8).all (ledger1214.rawTestPair ranks1214 0)=true :=
  by decide +kernel

private theorem pairs1_1214 : (List.finRange 8).all (ledger1214.rawTestPair ranks1214 1)=true :=
  by decide +kernel

private theorem pair2_3_1214 : ledger1214.rawTestPair ranks1214 2 3=true :=
  by decide +kernel

private theorem pair2_4_1214 : ledger1214.rawTestPair ranks1214 2 4=true :=
  by decide +kernel

private theorem pair2_5_1214 : ledger1214.rawTestPair ranks1214 2 5=true :=
  by decide +kernel

private theorem pair2_6_1214 : ledger1214.rawTestPair ranks1214 2 6=true :=
  by decide +kernel

private theorem pair2_7_1214 : ledger1214.rawTestPair ranks1214 2 7=true :=
  by decide +kernel

private theorem pairs2_1214 : (List.finRange 8).all (ledger1214.rawTestPair ranks1214 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1214.rawTestPair ranks1214 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_1214 pair2_4_1214 pair2_5_1214 pair2_6_1214 pair2_7_1214

private theorem pairs3_1214 : (List.finRange 8).all (ledger1214.rawTestPair ranks1214 3)=true :=
  by decide +kernel

private theorem pairs4_1214 : (List.finRange 8).all (ledger1214.rawTestPair ranks1214 4)=true :=
  by decide +kernel

private theorem pairs5_1214 : (List.finRange 8).all (ledger1214.rawTestPair ranks1214 5)=true :=
  by decide +kernel

private theorem pairs6_1214 : (List.finRange 8).all (ledger1214.rawTestPair ranks1214 6)=true :=
  by decide +kernel

private theorem pairs7_1214 : (List.finRange 8).all (ledger1214.rawTestPair ranks1214 7)=true :=
  by decide +kernel

private theorem tail_0_1214 : ledger1214.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1214 : ledger1214.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1214 : ledger1214.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1214 : ledger1214.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1214 : ledger1214.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1214 : ledger1214.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1214 : ledger1214.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1214 : ledger1214.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1214 : ledger1214.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1214 : ledger1214.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1214 : ledger1214.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1214 : ledger1214.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1214 : ledger1214.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1214 : ledger1214.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1214 : ledger1214.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1214 : ledger1214.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1214 : ledger1214.searchHeader ranks1214=true :=
  ledger1214.header_of_parts ranks1214 checkedSlots1214
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1214.rawTestPair ranks1214 u)) pairs0_1214 pairs1_1214 pairs2_1214 pairs3_1214 pairs4_1214 pairs5_1214 pairs6_1214 pairs7_1214)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1214.tailWindow) tail_0_1214 tail_1_1214 tail_2_1214 tail_3_1214 tail_4_1214 tail_5_1214 tail_6_1214 tail_7_1214 tail_8_1214 tail_9_1214 tail_10_1214 tail_11_1214 tail_12_1214 tail_13_1214 tail_14_1214 tail_15_1214)

private def state1214_0000 : PriceSearch.SearchPosition := ledger1214.rootPosition

private theorem verified1214_0000 : state1214_0000.Tested ledger1214 ranks1214 :=
  by decide +kernel

theorem covered1214 : ledger1214.Certificate :=
  ledger1214.certificate_search ranks1214 checkedHeader1214 verified1214_0000

private theorem ordered_0_1145 : ledger1145.sortedSlot ranks1145 0=true :=
  by decide +kernel

private theorem ordered_1_1145 : ledger1145.sortedSlot ranks1145 1=true :=
  by decide +kernel

private theorem ordered_2_1145 : ledger1145.sortedSlot ranks1145 2=true :=
  by decide +kernel

private theorem ordered_3_1145 : ledger1145.sortedSlot ranks1145 3=true :=
  by decide +kernel

private theorem ordered_4_1145 : ledger1145.sortedSlot ranks1145 4=true :=
  by decide +kernel

private theorem ordered_5_1145 : ledger1145.sortedSlot ranks1145 5=true :=
  by decide +kernel

private theorem ordered_6_1145 : ledger1145.sortedSlot ranks1145 6=true :=
  by decide +kernel

private theorem ordered_7_1145 : ledger1145.sortedSlot ranks1145 7=true :=
  by decide +kernel

private theorem names_0_1145 : ledger1145.coveredSlot ranks1145 0=true :=
  by decide +kernel

private theorem names_1_1145 : ledger1145.coveredSlot ranks1145 1=true :=
  by decide +kernel

private theorem names_2_1145 : ledger1145.coveredSlot ranks1145 2=true :=
  by decide +kernel

private theorem names_3_1145 : ledger1145.coveredSlot ranks1145 3=true :=
  by decide +kernel

private theorem names_4_1145 : ledger1145.coveredSlot ranks1145 4=true :=
  by decide +kernel

private theorem names_5_1145 : ledger1145.coveredSlot ranks1145 5=true :=
  by decide +kernel

private theorem names_6_1145 : ledger1145.coveredSlot ranks1145 6=true :=
  by decide +kernel

private theorem names_7_1145 : ledger1145.coveredSlot ranks1145 7=true :=
  by decide +kernel

private theorem checkedSlots1145 : ledger1145.slotChecks ranks1145=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1145.sortedSlot ranks1145 u && ledger1145.coveredSlot ranks1145 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1145,names_0_1145⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1145,names_1_1145⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1145,names_2_1145⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1145,names_3_1145⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1145,names_4_1145⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1145,names_5_1145⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1145,names_6_1145⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1145,names_7_1145⟩)

private theorem pair0_2_1145 : ledger1145.rawTestPair ranks1145 0 2=true :=
  by decide +kernel

private theorem pair0_3_1145 : ledger1145.rawTestPair ranks1145 0 3=true :=
  by decide +kernel

private theorem pair0_4_1145 : ledger1145.rawTestPair ranks1145 0 4=true :=
  by decide +kernel

private theorem pair0_7_1145 : ledger1145.rawTestPair ranks1145 0 7=true :=
  by decide +kernel

private theorem pairs0_1145 : (List.finRange 8).all (ledger1145.rawTestPair ranks1145 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1145.rawTestPair ranks1145 0)
    (by decide +kernel) (by decide +kernel) pair0_2_1145 pair0_3_1145 pair0_4_1145 (by decide +kernel) (by decide +kernel) pair0_7_1145

private theorem pairs1_1145 : (List.finRange 8).all (ledger1145.rawTestPair ranks1145 1)=true :=
  by decide +kernel

private theorem pairs2_1145 : (List.finRange 8).all (ledger1145.rawTestPair ranks1145 2)=true :=
  by decide +kernel

private theorem pairs3_1145 : (List.finRange 8).all (ledger1145.rawTestPair ranks1145 3)=true :=
  by decide +kernel

private theorem pairs4_1145 : (List.finRange 8).all (ledger1145.rawTestPair ranks1145 4)=true :=
  by decide +kernel

private theorem pairs5_1145 : (List.finRange 8).all (ledger1145.rawTestPair ranks1145 5)=true :=
  by decide +kernel

private theorem pairs6_1145 : (List.finRange 8).all (ledger1145.rawTestPair ranks1145 6)=true :=
  by decide +kernel

private theorem pairs7_1145 : (List.finRange 8).all (ledger1145.rawTestPair ranks1145 7)=true :=
  by decide +kernel

private theorem tail_0_1145 : ledger1145.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1145 : ledger1145.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1145 : ledger1145.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1145 : ledger1145.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1145 : ledger1145.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1145 : ledger1145.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1145 : ledger1145.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1145 : ledger1145.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1145 : ledger1145.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1145 : ledger1145.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1145 : ledger1145.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1145 : ledger1145.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1145 : ledger1145.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1145 : ledger1145.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1145 : ledger1145.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1145 : ledger1145.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1145 : ledger1145.searchHeader ranks1145=true :=
  ledger1145.header_of_parts ranks1145 checkedSlots1145
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1145.rawTestPair ranks1145 u)) pairs0_1145 pairs1_1145 pairs2_1145 pairs3_1145 pairs4_1145 pairs5_1145 pairs6_1145 pairs7_1145)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1145.tailWindow) tail_0_1145 tail_1_1145 tail_2_1145 tail_3_1145 tail_4_1145 tail_5_1145 tail_6_1145 tail_7_1145 tail_8_1145 tail_9_1145 tail_10_1145 tail_11_1145 tail_12_1145 tail_13_1145 tail_14_1145 tail_15_1145)

private def state1145_0000 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,1,3)],[0,1,2,5,6,7],479305728⟩

private theorem verified1145_0000 : state1145_0000.Tested ledger1145 ranks1145 :=
  by decide +kernel

private def state1145_0001 : PriceSearch.SearchPosition := ledger1145.rootPosition

private def saved1145_0001 : PriceSearch.Saved ledger1145 ranks1145 :=
  PriceSearch.Saved.insert state1145_0000 verified1145_0000 (
    PriceSearch.Saved.empty ledger1145 ranks1145)

private theorem verified1145_0001 : state1145_0001.Tested ledger1145 ranks1145 :=
  saved1145_0001.completes state1145_0001 (by decide +kernel)

theorem covered1145 : ledger1145.Certificate :=
  ledger1145.certificate_search ranks1145 checkedHeader1145 verified1145_0001

private theorem ordered_0_1188 : ledger1188.sortedSlot ranks1188 0=true :=
  by decide +kernel

private theorem ordered_1_1188 : ledger1188.sortedSlot ranks1188 1=true :=
  by decide +kernel

private theorem ordered_2_1188 : ledger1188.sortedSlot ranks1188 2=true :=
  by decide +kernel

private theorem ordered_3_1188 : ledger1188.sortedSlot ranks1188 3=true :=
  by decide +kernel

private theorem ordered_4_1188 : ledger1188.sortedSlot ranks1188 4=true :=
  by decide +kernel

private theorem ordered_5_1188 : ledger1188.sortedSlot ranks1188 5=true :=
  by decide +kernel

private theorem ordered_6_1188 : ledger1188.sortedSlot ranks1188 6=true :=
  by decide +kernel

private theorem ordered_7_1188 : ledger1188.sortedSlot ranks1188 7=true :=
  by decide +kernel

private theorem names_0_1188 : ledger1188.coveredSlot ranks1188 0=true :=
  by decide +kernel

private theorem names_1_1188 : ledger1188.coveredSlot ranks1188 1=true :=
  by decide +kernel

private theorem names_2_1188 : ledger1188.coveredSlot ranks1188 2=true :=
  by decide +kernel

private theorem names_3_1188 : ledger1188.coveredSlot ranks1188 3=true :=
  by decide +kernel

private theorem names_4_1188 : ledger1188.coveredSlot ranks1188 4=true :=
  by decide +kernel

private theorem names_5_1188 : ledger1188.coveredSlot ranks1188 5=true :=
  by decide +kernel

private theorem names_6_1188 : ledger1188.coveredSlot ranks1188 6=true :=
  by decide +kernel

private theorem names_7_1188 : ledger1188.coveredSlot ranks1188 7=true :=
  by decide +kernel

private theorem checkedSlots1188 : ledger1188.slotChecks ranks1188=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1188.sortedSlot ranks1188 u && ledger1188.coveredSlot ranks1188 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1188,names_0_1188⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1188,names_1_1188⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1188,names_2_1188⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1188,names_3_1188⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1188,names_4_1188⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1188,names_5_1188⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1188,names_6_1188⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1188,names_7_1188⟩)

private theorem pair0_1_1188 : ledger1188.rawTestPair ranks1188 0 1=true :=
  by decide +kernel

private theorem pair0_2_1188 : ledger1188.rawTestPair ranks1188 0 2=true :=
  by decide +kernel

private theorem pair0_3_1188 : ledger1188.rawTestPair ranks1188 0 3=true :=
  by decide +kernel

private theorem pair0_4_1188 : ledger1188.rawTestPair ranks1188 0 4=true :=
  by decide +kernel

private theorem pair0_5_1188 : ledger1188.rawTestPair ranks1188 0 5=true :=
  by decide +kernel

private theorem pair0_6_1188 : ledger1188.rawTestPair ranks1188 0 6=true :=
  by decide +kernel

private theorem pair0_7_1188 : ledger1188.rawTestPair ranks1188 0 7=true :=
  by decide +kernel

private theorem pairs0_1188 : (List.finRange 8).all (ledger1188.rawTestPair ranks1188 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1188.rawTestPair ranks1188 0)
    (by decide +kernel) pair0_1_1188 pair0_2_1188 pair0_3_1188 pair0_4_1188 pair0_5_1188 pair0_6_1188 pair0_7_1188

private theorem pairs1_1188 : (List.finRange 8).all (ledger1188.rawTestPair ranks1188 1)=true :=
  by decide +kernel

private theorem pairs2_1188 : (List.finRange 8).all (ledger1188.rawTestPair ranks1188 2)=true :=
  by decide +kernel

private theorem pairs3_1188 : (List.finRange 8).all (ledger1188.rawTestPair ranks1188 3)=true :=
  by decide +kernel

private theorem pairs4_1188 : (List.finRange 8).all (ledger1188.rawTestPair ranks1188 4)=true :=
  by decide +kernel

private theorem pairs5_1188 : (List.finRange 8).all (ledger1188.rawTestPair ranks1188 5)=true :=
  by decide +kernel

private theorem pairs6_1188 : (List.finRange 8).all (ledger1188.rawTestPair ranks1188 6)=true :=
  by decide +kernel

private theorem pairs7_1188 : (List.finRange 8).all (ledger1188.rawTestPair ranks1188 7)=true :=
  by decide +kernel

private theorem tail_0_1188 : ledger1188.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1188 : ledger1188.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1188 : ledger1188.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1188 : ledger1188.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1188 : ledger1188.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1188 : ledger1188.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1188 : ledger1188.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1188 : ledger1188.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1188 : ledger1188.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1188 : ledger1188.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1188 : ledger1188.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1188 : ledger1188.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1188 : ledger1188.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1188 : ledger1188.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1188 : ledger1188.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1188 : ledger1188.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1188 : ledger1188.searchHeader ranks1188=true :=
  ledger1188.header_of_parts ranks1188 checkedSlots1188
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1188.rawTestPair ranks1188 u)) pairs0_1188 pairs1_1188 pairs2_1188 pairs3_1188 pairs4_1188 pairs5_1188 pairs6_1188 pairs7_1188)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1188.tailWindow) tail_0_1188 tail_1_1188 tail_2_1188 tail_3_1188 tail_4_1188 tail_5_1188 tail_6_1188 tail_7_1188 tail_8_1188 tail_9_1188 tail_10_1188 tail_11_1188 tail_12_1188 tail_13_1188 tail_14_1188 tail_15_1188)

private def state1188_0000 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],481787904⟩

private theorem verified1188_0000 : state1188_0000.Tested ledger1188 ranks1188 :=
  by decide +kernel

private def state1188_0001 : PriceSearch.SearchPosition := ledger1188.rootPosition

private def saved1188_0001 : PriceSearch.Saved ledger1188 ranks1188 :=
  PriceSearch.Saved.insert state1188_0000 verified1188_0000 (
    PriceSearch.Saved.empty ledger1188 ranks1188)

private theorem verified1188_0001 : state1188_0001.Tested ledger1188 ranks1188 :=
  saved1188_0001.completes state1188_0001 (by decide +kernel)

theorem covered1188 : ledger1188.Certificate :=
  ledger1188.certificate_search ranks1188 checkedHeader1188 verified1188_0001

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1330 : ledger1330.sortedSlot ranks1330 0=true :=
  by decide +kernel

private theorem ordered_1_1330 : ledger1330.sortedSlot ranks1330 1=true :=
  by decide +kernel

private theorem ordered_2_1330 : ledger1330.sortedSlot ranks1330 2=true :=
  by decide +kernel

private theorem ordered_3_1330 : ledger1330.sortedSlot ranks1330 3=true :=
  by decide +kernel

private theorem ordered_4_1330 : ledger1330.sortedSlot ranks1330 4=true :=
  by decide +kernel

private theorem ordered_5_1330 : ledger1330.sortedSlot ranks1330 5=true :=
  by decide +kernel

private theorem ordered_6_1330 : ledger1330.sortedSlot ranks1330 6=true :=
  by decide +kernel

private theorem ordered_7_1330 : ledger1330.sortedSlot ranks1330 7=true :=
  by decide +kernel

private theorem names_0_1330 : ledger1330.coveredSlot ranks1330 0=true :=
  by decide +kernel

private theorem names_1_1330 : ledger1330.coveredSlot ranks1330 1=true :=
  by decide +kernel

private theorem names_2_1330 : ledger1330.coveredSlot ranks1330 2=true :=
  by decide +kernel

private theorem names_3_1330 : ledger1330.coveredSlot ranks1330 3=true :=
  by decide +kernel

private theorem names_4_1330 : ledger1330.coveredSlot ranks1330 4=true :=
  by decide +kernel

private theorem names_5_1330 : ledger1330.coveredSlot ranks1330 5=true :=
  by decide +kernel

private theorem names_6_1330 : ledger1330.coveredSlot ranks1330 6=true :=
  by decide +kernel

private theorem names_7_1330 : ledger1330.coveredSlot ranks1330 7=true :=
  by decide +kernel

private theorem checkedSlots1330 : ledger1330.slotChecks ranks1330=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1330.sortedSlot ranks1330 u && ledger1330.coveredSlot ranks1330 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1330,names_0_1330⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1330,names_1_1330⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1330,names_2_1330⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1330,names_3_1330⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1330,names_4_1330⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1330,names_5_1330⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1330,names_6_1330⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1330,names_7_1330⟩)

private theorem pair0_1_1330 : ledger1330.rawTestPair ranks1330 0 1=true :=
  by decide +kernel

private theorem pair0_2_1330 : ledger1330.rawTestPair ranks1330 0 2=true :=
  by decide +kernel

private theorem pair0_3_1330 : ledger1330.rawTestPair ranks1330 0 3=true :=
  by decide +kernel

private theorem pair0_4_1330 : ledger1330.rawTestPair ranks1330 0 4=true :=
  by decide +kernel

private theorem pair0_5_1330 : ledger1330.rawTestPair ranks1330 0 5=true :=
  by decide +kernel

private theorem pair0_6_1330 : ledger1330.rawTestPair ranks1330 0 6=true :=
  by decide +kernel

private theorem pair0_7_1330 : ledger1330.rawTestPair ranks1330 0 7=true :=
  by decide +kernel

private theorem pairs0_1330 : (List.finRange 8).all (ledger1330.rawTestPair ranks1330 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1330.rawTestPair ranks1330 0)
    (by decide +kernel) pair0_1_1330 pair0_2_1330 pair0_3_1330 pair0_4_1330 pair0_5_1330 pair0_6_1330 pair0_7_1330

private theorem pairs1_1330 : (List.finRange 8).all (ledger1330.rawTestPair ranks1330 1)=true :=
  by decide +kernel

private theorem pairs2_1330 : (List.finRange 8).all (ledger1330.rawTestPair ranks1330 2)=true :=
  by decide +kernel

private theorem pairs3_1330 : (List.finRange 8).all (ledger1330.rawTestPair ranks1330 3)=true :=
  by decide +kernel

private theorem pairs4_1330 : (List.finRange 8).all (ledger1330.rawTestPair ranks1330 4)=true :=
  by decide +kernel

private theorem pairs5_1330 : (List.finRange 8).all (ledger1330.rawTestPair ranks1330 5)=true :=
  by decide +kernel

private theorem pairs6_1330 : (List.finRange 8).all (ledger1330.rawTestPair ranks1330 6)=true :=
  by decide +kernel

private theorem pairs7_1330 : (List.finRange 8).all (ledger1330.rawTestPair ranks1330 7)=true :=
  by decide +kernel

private theorem tail_0_1330 : ledger1330.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1330 : ledger1330.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1330 : ledger1330.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1330 : ledger1330.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1330 : ledger1330.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1330 : ledger1330.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1330 : ledger1330.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1330 : ledger1330.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1330 : ledger1330.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1330 : ledger1330.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1330 : ledger1330.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1330 : ledger1330.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1330 : ledger1330.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1330 : ledger1330.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1330 : ledger1330.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1330 : ledger1330.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1330 : ledger1330.searchHeader ranks1330=true :=
  ledger1330.header_of_parts ranks1330 checkedSlots1330
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1330.rawTestPair ranks1330 u)) pairs0_1330 pairs1_1330 pairs2_1330 pairs3_1330 pairs4_1330 pairs5_1330 pairs6_1330 pairs7_1330)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1330.tailWindow) tail_0_1330 tail_1_1330 tail_2_1330 tail_3_1330 tail_4_1330 tail_5_1330 tail_6_1330 tail_7_1330 tail_8_1330 tail_9_1330 tail_10_1330 tail_11_1330 tail_12_1330 tail_13_1330 tail_14_1330 tail_15_1330)

private def state1330_0000 : PriceSearch.SearchPosition := ⟨2,8,[(3,0,1),(7,0,3),(4,1,3),(6,1,4),(1,0,2),(2,1,2)],[0,5],1381466112⟩

private theorem verified1330_0000 : state1330_0000.Tested ledger1330 ranks1330 :=
  by decide +kernel

private def state1330_0001 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(7,0,3),(4,1,3),(6,1,4),(1,0,2)],[0,2,5],1172406272⟩

private def saved1330_0001 : PriceSearch.Saved ledger1330 ranks1330 :=
  PriceSearch.Saved.insert state1330_0000 verified1330_0000 (
    PriceSearch.Saved.empty ledger1330 ranks1330)

private theorem verified1330_0001 : state1330_0001.Tested ledger1330 ranks1330 :=
  saved1330_0001.completes state1330_0001 (by decide +kernel)

private def state1330_0002 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(7,0,3),(4,1,3),(6,1,4)],[0,1,2,5],972668928⟩

private def saved1330_0002 : PriceSearch.Saved ledger1330 ranks1330 :=
  PriceSearch.Saved.insert state1330_0001 verified1330_0001 (
    PriceSearch.Saved.empty ledger1330 ranks1330)

private theorem verified1330_0002 : state1330_0002.Tested ledger1330 ranks1330 :=
  saved1330_0002.completes state1330_0002 (by decide +kernel)

private def state1330_0003 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(7,0,3),(4,1,3),(6,1,8)],[0,1,2,5],913809408⟩

private theorem verified1330_0003 : state1330_0003.Tested ledger1330 ranks1330 :=
  by decide +kernel

private def state1330_0004 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(7,0,3),(4,1,3),(6,1,6)],[0,1,2,5],908279808⟩

private theorem verified1330_0004 : state1330_0004.Tested ledger1330 ranks1330 :=
  by decide +kernel

private def state1330_0005 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(7,0,3),(4,1,3),(6,1,2)],[0,1,2,5],912457728⟩

private theorem verified1330_0005 : state1330_0005.Tested ledger1330 ranks1330 :=
  by decide +kernel

private def state1330_0006 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,3),(4,1,3)],[0,1,2,5,6],737738752⟩

private def saved1330_0006 : PriceSearch.Saved ledger1330 ranks1330 :=
  PriceSearch.Saved.insert state1330_0002 verified1330_0002 (
    PriceSearch.Saved.insert state1330_0003 verified1330_0003 (
    PriceSearch.Saved.insert state1330_0004 verified1330_0004 (
    PriceSearch.Saved.insert state1330_0005 verified1330_0005 (
    PriceSearch.Saved.empty ledger1330 ranks1330))))

private theorem verified1330_0006 : state1330_0006.Tested ledger1330 ranks1330 :=
  saved1330_0006.completes state1330_0006 (by decide +kernel)

private def state1330_0007 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,3),(4,1,8)],[0,1,2,5,6],662888448⟩

private theorem verified1330_0007 : state1330_0007.Tested ledger1330 ranks1330 :=
  by decide +kernel

private def state1330_0008 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,3),(4,1,4)],[0,1,2,5,6],667680768⟩

private theorem verified1330_0008 : state1330_0008.Tested ledger1330 ranks1330 :=
  by decide +kernel

private def state1330_0009 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,3),(4,1,7)],[0,1,2,5,6],656637952⟩

private theorem verified1330_0009 : state1330_0009.Tested ledger1330 ranks1330 :=
  by decide +kernel

private def state1330_0010 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,3),(4,1,2)],[0,1,2,5,6],665960448⟩

private theorem verified1330_0010 : state1330_0010.Tested ledger1330 ranks1330 :=
  by decide +kernel

private def state1330_0011 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,3),(4,1,5)],[0,1,2,5,6],653524992⟩

private theorem verified1330_0011 : state1330_0011.Tested ledger1330 ranks1330 :=
  by decide +kernel

private def state1330_0012 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,3),(4,1,6)],[0,1,2,5,6],651214848⟩

private theorem verified1330_0012 : state1330_0012.Tested ledger1330 ranks1330 :=
  by decide +kernel

private def state1330_0013 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,0,3)],[0,1,2,4,5,6],501972992⟩

private def saved1330_0013 : PriceSearch.Saved ledger1330 ranks1330 :=
  PriceSearch.Saved.insert state1330_0006 verified1330_0006 (
    PriceSearch.Saved.insert state1330_0007 verified1330_0007 (
    PriceSearch.Saved.insert state1330_0008 verified1330_0008 (
    PriceSearch.Saved.insert state1330_0009 verified1330_0009 (
    PriceSearch.Saved.insert state1330_0010 verified1330_0010 (
    PriceSearch.Saved.insert state1330_0011 verified1330_0011 (
    PriceSearch.Saved.insert state1330_0012 verified1330_0012 (
    PriceSearch.Saved.empty ledger1330 ranks1330)))))))

private theorem verified1330_0013 : state1330_0013.Tested ledger1330 ranks1330 :=
  saved1330_0013.completes state1330_0013 (by decide +kernel)

private def state1330_0014 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,0,4)],[0,1,2,4,5,6],447971328⟩

private theorem verified1330_0014 : state1330_0014.Tested ledger1330 ranks1330 :=
  by decide +kernel

private def state1330_0015 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,0,8)],[0,1,2,4,5,6],446005248⟩

private theorem verified1330_0015 : state1330_0015.Tested ledger1330 ranks1330 :=
  by decide +kernel

private def state1330_0016 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,0,1)],[0,1,2,4,5,6],434454528⟩

private theorem verified1330_0016 : state1330_0016.Tested ledger1330 ranks1330 :=
  by decide +kernel

private def state1330_0017 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,0,7)],[0,1,2,4,5,6],439615488⟩

private theorem verified1330_0017 : state1330_0017.Tested ledger1330 ranks1330 :=
  by decide +kernel

private def state1330_0018 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,0,5)],[0,1,2,4,5,6],432242688⟩

private theorem verified1330_0018 : state1330_0018.Tested ledger1330 ranks1330 :=
  by decide +kernel

private def state1330_0019 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,0,2)],[0,1,2,4,5,6],443547648⟩

private theorem verified1330_0019 : state1330_0019.Tested ledger1330 ranks1330 :=
  by decide +kernel

private def state1330_0020 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,1)],[0,1,2,4,5,6,7],265551872⟩

private def saved1330_0020 : PriceSearch.Saved ledger1330 ranks1330 :=
  PriceSearch.Saved.insert state1330_0013 verified1330_0013 (
    PriceSearch.Saved.insert state1330_0014 verified1330_0014 (
    PriceSearch.Saved.insert state1330_0015 verified1330_0015 (
    PriceSearch.Saved.insert state1330_0016 verified1330_0016 (
    PriceSearch.Saved.insert state1330_0017 verified1330_0017 (
    PriceSearch.Saved.insert state1330_0018 verified1330_0018 (
    PriceSearch.Saved.insert state1330_0019 verified1330_0019 (
    PriceSearch.Saved.empty ledger1330 ranks1330)))))))

private theorem verified1330_0020 : state1330_0020.Tested ledger1330 ranks1330 :=
  saved1330_0020.completes state1330_0020 (by decide +kernel)

private def state1330_0021 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,2)],[0,1,2,4,5,6,7],202473472⟩

private theorem verified1330_0021 : state1330_0021.Tested ledger1330 ranks1330 :=
  by decide +kernel

private def state1330_0022 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,3)],[0,1,2,4,5,6,7],198033408⟩

private theorem verified1330_0022 : state1330_0022.Tested ledger1330 ranks1330 :=
  by decide +kernel

private def state1330_0023 : PriceSearch.SearchPosition := ledger1330.rootPosition

private def saved1330_0023 : PriceSearch.Saved ledger1330 ranks1330 :=
  PriceSearch.Saved.insert state1330_0020 verified1330_0020 (
    PriceSearch.Saved.insert state1330_0021 verified1330_0021 (
    PriceSearch.Saved.insert state1330_0022 verified1330_0022 (
    PriceSearch.Saved.empty ledger1330 ranks1330)))

private theorem verified1330_0023 : state1330_0023.Tested ledger1330 ranks1330 :=
  saved1330_0023.completes state1330_0023 (by decide +kernel)

theorem covered1330 : ledger1330.Certificate :=
  ledger1330.certificate_search ranks1330 checkedHeader1330 verified1330_0023

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1434 : ledger1434.sortedSlot ranks1434 0=true :=
  by decide +kernel

private theorem ordered_1_1434 : ledger1434.sortedSlot ranks1434 1=true :=
  by decide +kernel

private theorem ordered_2_1434 : ledger1434.sortedSlot ranks1434 2=true :=
  by decide +kernel

private theorem ordered_3_1434 : ledger1434.sortedSlot ranks1434 3=true :=
  by decide +kernel

private theorem ordered_4_1434 : ledger1434.sortedSlot ranks1434 4=true :=
  by decide +kernel

private theorem ordered_5_1434 : ledger1434.sortedSlot ranks1434 5=true :=
  by decide +kernel

private theorem ordered_6_1434 : ledger1434.sortedSlot ranks1434 6=true :=
  by decide +kernel

private theorem ordered_7_1434 : ledger1434.sortedSlot ranks1434 7=true :=
  by decide +kernel

private theorem names_0_1434 : ledger1434.coveredSlot ranks1434 0=true :=
  by decide +kernel

private theorem names_1_1434 : ledger1434.coveredSlot ranks1434 1=true :=
  by decide +kernel

private theorem names_2_1434 : ledger1434.coveredSlot ranks1434 2=true :=
  by decide +kernel

private theorem names_3_1434 : ledger1434.coveredSlot ranks1434 3=true :=
  by decide +kernel

private theorem names_4_1434 : ledger1434.coveredSlot ranks1434 4=true :=
  by decide +kernel

private theorem names_5_1434 : ledger1434.coveredSlot ranks1434 5=true :=
  by decide +kernel

private theorem names_6_1434 : ledger1434.coveredSlot ranks1434 6=true :=
  by decide +kernel

private theorem names_7_1434 : ledger1434.coveredSlot ranks1434 7=true :=
  by decide +kernel

private theorem checkedSlots1434 : ledger1434.slotChecks ranks1434=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1434.sortedSlot ranks1434 u && ledger1434.coveredSlot ranks1434 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1434,names_0_1434⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1434,names_1_1434⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1434,names_2_1434⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1434,names_3_1434⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1434,names_4_1434⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1434,names_5_1434⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1434,names_6_1434⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1434,names_7_1434⟩)

private theorem pair0_1_1434 : ledger1434.rawTestPair ranks1434 0 1=true :=
  by decide +kernel

private theorem pair0_2_1434 : ledger1434.rawTestPair ranks1434 0 2=true :=
  by decide +kernel

private theorem pair0_3_1434 : ledger1434.rawTestPair ranks1434 0 3=true :=
  by decide +kernel

private theorem pair0_4_1434 : ledger1434.rawTestPair ranks1434 0 4=true :=
  by decide +kernel

private theorem pair0_5_1434 : ledger1434.rawTestPair ranks1434 0 5=true :=
  by decide +kernel

private theorem pair0_6_1434 : ledger1434.rawTestPair ranks1434 0 6=true :=
  by decide +kernel

private theorem pair0_7_1434 : ledger1434.rawTestPair ranks1434 0 7=true :=
  by decide +kernel

private theorem pairs0_1434 : (List.finRange 8).all (ledger1434.rawTestPair ranks1434 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1434.rawTestPair ranks1434 0)
    (by decide +kernel) pair0_1_1434 pair0_2_1434 pair0_3_1434 pair0_4_1434 pair0_5_1434 pair0_6_1434 pair0_7_1434

private theorem pairs1_1434 : (List.finRange 8).all (ledger1434.rawTestPair ranks1434 1)=true :=
  by decide +kernel

private theorem pairs2_1434 : (List.finRange 8).all (ledger1434.rawTestPair ranks1434 2)=true :=
  by decide +kernel

private theorem pairs3_1434 : (List.finRange 8).all (ledger1434.rawTestPair ranks1434 3)=true :=
  by decide +kernel

private theorem pairs4_1434 : (List.finRange 8).all (ledger1434.rawTestPair ranks1434 4)=true :=
  by decide +kernel

private theorem pairs5_1434 : (List.finRange 8).all (ledger1434.rawTestPair ranks1434 5)=true :=
  by decide +kernel

private theorem pairs6_1434 : (List.finRange 8).all (ledger1434.rawTestPair ranks1434 6)=true :=
  by decide +kernel

private theorem pairs7_1434 : (List.finRange 8).all (ledger1434.rawTestPair ranks1434 7)=true :=
  by decide +kernel

private theorem tail_0_1434 : ledger1434.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1434 : ledger1434.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1434 : ledger1434.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1434 : ledger1434.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1434 : ledger1434.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1434 : ledger1434.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1434 : ledger1434.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1434 : ledger1434.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1434 : ledger1434.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1434 : ledger1434.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1434 : ledger1434.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1434 : ledger1434.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1434 : ledger1434.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1434 : ledger1434.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1434 : ledger1434.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1434 : ledger1434.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1434 : ledger1434.searchHeader ranks1434=true :=
  ledger1434.header_of_parts ranks1434 checkedSlots1434
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1434.rawTestPair ranks1434 u)) pairs0_1434 pairs1_1434 pairs2_1434 pairs3_1434 pairs4_1434 pairs5_1434 pairs6_1434 pairs7_1434)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1434.tailWindow) tail_0_1434 tail_1_1434 tail_2_1434 tail_3_1434 tail_4_1434 tail_5_1434 tail_6_1434 tail_7_1434 tail_8_1434 tail_9_1434 tail_10_1434 tail_11_1434 tail_12_1434 tail_13_1434 tail_14_1434 tail_15_1434)

private def state1434_0000 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],482279424⟩

private theorem verified1434_0000 : state1434_0000.Tested ledger1434 ranks1434 :=
  by decide +kernel

private def state1434_0001 : PriceSearch.SearchPosition := ledger1434.rootPosition

private def saved1434_0001 : PriceSearch.Saved ledger1434 ranks1434 :=
  PriceSearch.Saved.insert state1434_0000 verified1434_0000 (
    PriceSearch.Saved.empty ledger1434 ranks1434)

private theorem verified1434_0001 : state1434_0001.Tested ledger1434 ranks1434 :=
  saved1434_0001.completes state1434_0001 (by decide +kernel)

theorem covered1434 : ledger1434.Certificate :=
  ledger1434.certificate_search ranks1434 checkedHeader1434 verified1434_0001

end Levine.BookPair.PriceChecks
