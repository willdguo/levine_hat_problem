import Levine.BookPairPriceData.Part048
import Levine.BookPairPriceRankData.Part048
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1356 : ledger1356.sortedSlot ranks1356 0=true :=
  by decide +kernel

private theorem ordered_1_1356 : ledger1356.sortedSlot ranks1356 1=true :=
  by decide +kernel

private theorem ordered_2_1356 : ledger1356.sortedSlot ranks1356 2=true :=
  by decide +kernel

private theorem ordered_3_1356 : ledger1356.sortedSlot ranks1356 3=true :=
  by decide +kernel

private theorem ordered_4_1356 : ledger1356.sortedSlot ranks1356 4=true :=
  by decide +kernel

private theorem ordered_5_1356 : ledger1356.sortedSlot ranks1356 5=true :=
  by decide +kernel

private theorem ordered_6_1356 : ledger1356.sortedSlot ranks1356 6=true :=
  by decide +kernel

private theorem ordered_7_1356 : ledger1356.sortedSlot ranks1356 7=true :=
  by decide +kernel

private theorem names_0_1356 : ledger1356.coveredSlot ranks1356 0=true :=
  by decide +kernel

private theorem names_1_1356 : ledger1356.coveredSlot ranks1356 1=true :=
  by decide +kernel

private theorem names_2_1356 : ledger1356.coveredSlot ranks1356 2=true :=
  by decide +kernel

private theorem names_3_1356 : ledger1356.coveredSlot ranks1356 3=true :=
  by decide +kernel

private theorem names_4_1356 : ledger1356.coveredSlot ranks1356 4=true :=
  by decide +kernel

private theorem names_5_1356 : ledger1356.coveredSlot ranks1356 5=true :=
  by decide +kernel

private theorem names_6_1356 : ledger1356.coveredSlot ranks1356 6=true :=
  by decide +kernel

private theorem names_7_1356 : ledger1356.coveredSlot ranks1356 7=true :=
  by decide +kernel

private theorem checkedSlots1356 : ledger1356.slotChecks ranks1356=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1356.sortedSlot ranks1356 u && ledger1356.coveredSlot ranks1356 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1356,names_0_1356⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1356,names_1_1356⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1356,names_2_1356⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1356,names_3_1356⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1356,names_4_1356⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1356,names_5_1356⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1356,names_6_1356⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1356,names_7_1356⟩)

private theorem pair0_2_1356 : ledger1356.rawTestPair ranks1356 0 2=true :=
  by decide +kernel

private theorem pairs0_1356 : (List.finRange 8).all (ledger1356.rawTestPair ranks1356 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1356.rawTestPair ranks1356 0)
    (by decide +kernel) (by decide +kernel) pair0_2_1356 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_1356 : (List.finRange 8).all (ledger1356.rawTestPair ranks1356 1)=true :=
  by decide +kernel

private theorem pairs2_1356 : (List.finRange 8).all (ledger1356.rawTestPair ranks1356 2)=true :=
  by decide +kernel

private theorem pairs3_1356 : (List.finRange 8).all (ledger1356.rawTestPair ranks1356 3)=true :=
  by decide +kernel

private theorem pairs4_1356 : (List.finRange 8).all (ledger1356.rawTestPair ranks1356 4)=true :=
  by decide +kernel

private theorem pairs5_1356 : (List.finRange 8).all (ledger1356.rawTestPair ranks1356 5)=true :=
  by decide +kernel

private theorem pairs6_1356 : (List.finRange 8).all (ledger1356.rawTestPair ranks1356 6)=true :=
  by decide +kernel

private theorem pairs7_1356 : (List.finRange 8).all (ledger1356.rawTestPair ranks1356 7)=true :=
  by decide +kernel

private theorem tail_0_1356 : ledger1356.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1356 : ledger1356.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1356 : ledger1356.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1356 : ledger1356.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1356 : ledger1356.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1356 : ledger1356.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1356 : ledger1356.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1356 : ledger1356.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1356 : ledger1356.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1356 : ledger1356.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1356 : ledger1356.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1356 : ledger1356.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1356 : ledger1356.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1356 : ledger1356.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1356 : ledger1356.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1356 : ledger1356.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1356 : ledger1356.searchHeader ranks1356=true :=
  ledger1356.header_of_parts ranks1356 checkedSlots1356
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1356.rawTestPair ranks1356 u)) pairs0_1356 pairs1_1356 pairs2_1356 pairs3_1356 pairs4_1356 pairs5_1356 pairs6_1356 pairs7_1356)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1356.tailWindow) tail_0_1356 tail_1_1356 tail_2_1356 tail_3_1356 tail_4_1356 tail_5_1356 tail_6_1356 tail_7_1356 tail_8_1356 tail_9_1356 tail_10_1356 tail_11_1356 tail_12_1356 tail_13_1356 tail_14_1356 tail_15_1356)

theorem covered1356 : ledger1356.Certificate :=
  ledger1356.certificate_search ranks1356 checkedHeader1356 (by decide +kernel)

private theorem ordered_0_1354 : ledger1354.sortedSlot ranks1354 0=true :=
  by decide +kernel

private theorem ordered_1_1354 : ledger1354.sortedSlot ranks1354 1=true :=
  by decide +kernel

private theorem ordered_2_1354 : ledger1354.sortedSlot ranks1354 2=true :=
  by decide +kernel

private theorem ordered_3_1354 : ledger1354.sortedSlot ranks1354 3=true :=
  by decide +kernel

private theorem ordered_4_1354 : ledger1354.sortedSlot ranks1354 4=true :=
  by decide +kernel

private theorem ordered_5_1354 : ledger1354.sortedSlot ranks1354 5=true :=
  by decide +kernel

private theorem ordered_6_1354 : ledger1354.sortedSlot ranks1354 6=true :=
  by decide +kernel

private theorem ordered_7_1354 : ledger1354.sortedSlot ranks1354 7=true :=
  by decide +kernel

private theorem names_0_1354 : ledger1354.coveredSlot ranks1354 0=true :=
  by decide +kernel

private theorem names_1_1354 : ledger1354.coveredSlot ranks1354 1=true :=
  by decide +kernel

private theorem names_2_1354 : ledger1354.coveredSlot ranks1354 2=true :=
  by decide +kernel

private theorem names_3_1354 : ledger1354.coveredSlot ranks1354 3=true :=
  by decide +kernel

private theorem names_4_1354 : ledger1354.coveredSlot ranks1354 4=true :=
  by decide +kernel

private theorem names_5_1354 : ledger1354.coveredSlot ranks1354 5=true :=
  by decide +kernel

private theorem names_6_1354 : ledger1354.coveredSlot ranks1354 6=true :=
  by decide +kernel

private theorem names_7_1354 : ledger1354.coveredSlot ranks1354 7=true :=
  by decide +kernel

private theorem checkedSlots1354 : ledger1354.slotChecks ranks1354=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1354.sortedSlot ranks1354 u && ledger1354.coveredSlot ranks1354 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1354,names_0_1354⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1354,names_1_1354⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1354,names_2_1354⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1354,names_3_1354⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1354,names_4_1354⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1354,names_5_1354⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1354,names_6_1354⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1354,names_7_1354⟩)

private theorem pair0_2_1354 : ledger1354.rawTestPair ranks1354 0 2=true :=
  by decide +kernel

private theorem pair0_3_1354 : ledger1354.rawTestPair ranks1354 0 3=true :=
  by decide +kernel

private theorem pair0_6_1354 : ledger1354.rawTestPair ranks1354 0 6=true :=
  by decide +kernel

private theorem pair0_7_1354 : ledger1354.rawTestPair ranks1354 0 7=true :=
  by decide +kernel

private theorem pairs0_1354 : (List.finRange 8).all (ledger1354.rawTestPair ranks1354 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1354.rawTestPair ranks1354 0)
    (by decide +kernel) (by decide +kernel) pair0_2_1354 pair0_3_1354 (by decide +kernel) (by decide +kernel) pair0_6_1354 pair0_7_1354

private theorem pairs1_1354 : (List.finRange 8).all (ledger1354.rawTestPair ranks1354 1)=true :=
  by decide +kernel

private theorem pairs2_1354 : (List.finRange 8).all (ledger1354.rawTestPair ranks1354 2)=true :=
  by decide +kernel

private theorem pairs3_1354 : (List.finRange 8).all (ledger1354.rawTestPair ranks1354 3)=true :=
  by decide +kernel

private theorem pairs4_1354 : (List.finRange 8).all (ledger1354.rawTestPair ranks1354 4)=true :=
  by decide +kernel

private theorem pairs5_1354 : (List.finRange 8).all (ledger1354.rawTestPair ranks1354 5)=true :=
  by decide +kernel

private theorem pairs6_1354 : (List.finRange 8).all (ledger1354.rawTestPair ranks1354 6)=true :=
  by decide +kernel

private theorem pairs7_1354 : (List.finRange 8).all (ledger1354.rawTestPair ranks1354 7)=true :=
  by decide +kernel

private theorem tail_0_1354 : ledger1354.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1354 : ledger1354.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1354 : ledger1354.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1354 : ledger1354.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1354 : ledger1354.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1354 : ledger1354.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1354 : ledger1354.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1354 : ledger1354.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1354 : ledger1354.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1354 : ledger1354.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1354 : ledger1354.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1354 : ledger1354.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1354 : ledger1354.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1354 : ledger1354.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1354 : ledger1354.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1354 : ledger1354.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1354 : ledger1354.searchHeader ranks1354=true :=
  ledger1354.header_of_parts ranks1354 checkedSlots1354
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1354.rawTestPair ranks1354 u)) pairs0_1354 pairs1_1354 pairs2_1354 pairs3_1354 pairs4_1354 pairs5_1354 pairs6_1354 pairs7_1354)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1354.tailWindow) tail_0_1354 tail_1_1354 tail_2_1354 tail_3_1354 tail_4_1354 tail_5_1354 tail_6_1354 tail_7_1354 tail_8_1354 tail_9_1354 tail_10_1354 tail_11_1354 tail_12_1354 tail_13_1354 tail_14_1354 tail_15_1354)

theorem covered1354 : ledger1354.Certificate :=
  ledger1354.certificate_search ranks1354 checkedHeader1354 (by decide +kernel)

private theorem ordered_0_1332 : ledger1332.sortedSlot ranks1332 0=true :=
  by decide +kernel

private theorem ordered_1_1332 : ledger1332.sortedSlot ranks1332 1=true :=
  by decide +kernel

private theorem ordered_2_1332 : ledger1332.sortedSlot ranks1332 2=true :=
  by decide +kernel

private theorem ordered_3_1332 : ledger1332.sortedSlot ranks1332 3=true :=
  by decide +kernel

private theorem ordered_4_1332 : ledger1332.sortedSlot ranks1332 4=true :=
  by decide +kernel

private theorem ordered_5_1332 : ledger1332.sortedSlot ranks1332 5=true :=
  by decide +kernel

private theorem ordered_6_1332 : ledger1332.sortedSlot ranks1332 6=true :=
  by decide +kernel

private theorem ordered_7_1332 : ledger1332.sortedSlot ranks1332 7=true :=
  by decide +kernel

private theorem names_0_1332 : ledger1332.coveredSlot ranks1332 0=true :=
  by decide +kernel

private theorem names_1_1332 : ledger1332.coveredSlot ranks1332 1=true :=
  by decide +kernel

private theorem names_2_1332 : ledger1332.coveredSlot ranks1332 2=true :=
  by decide +kernel

private theorem names_3_1332 : ledger1332.coveredSlot ranks1332 3=true :=
  by decide +kernel

private theorem names_4_1332 : ledger1332.coveredSlot ranks1332 4=true :=
  by decide +kernel

private theorem names_5_1332 : ledger1332.coveredSlot ranks1332 5=true :=
  by decide +kernel

private theorem names_6_1332 : ledger1332.coveredSlot ranks1332 6=true :=
  by decide +kernel

private theorem names_7_1332 : ledger1332.coveredSlot ranks1332 7=true :=
  by decide +kernel

private theorem checkedSlots1332 : ledger1332.slotChecks ranks1332=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1332.sortedSlot ranks1332 u && ledger1332.coveredSlot ranks1332 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1332,names_0_1332⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1332,names_1_1332⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1332,names_2_1332⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1332,names_3_1332⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1332,names_4_1332⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1332,names_5_1332⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1332,names_6_1332⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1332,names_7_1332⟩)

private theorem pairs0_1332 : (List.finRange 8).all (ledger1332.rawTestPair ranks1332 0)=true :=
  by decide +kernel

private theorem pairs1_1332 : (List.finRange 8).all (ledger1332.rawTestPair ranks1332 1)=true :=
  by decide +kernel

private theorem pairs2_1332 : (List.finRange 8).all (ledger1332.rawTestPair ranks1332 2)=true :=
  by decide +kernel

private theorem pairs3_1332 : (List.finRange 8).all (ledger1332.rawTestPair ranks1332 3)=true :=
  by decide +kernel

private theorem pairs4_1332 : (List.finRange 8).all (ledger1332.rawTestPair ranks1332 4)=true :=
  by decide +kernel

private theorem pairs5_1332 : (List.finRange 8).all (ledger1332.rawTestPair ranks1332 5)=true :=
  by decide +kernel

private theorem pairs6_1332 : (List.finRange 8).all (ledger1332.rawTestPair ranks1332 6)=true :=
  by decide +kernel

private theorem pairs7_1332 : (List.finRange 8).all (ledger1332.rawTestPair ranks1332 7)=true :=
  by decide +kernel

private theorem tail_0_1332 : ledger1332.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1332 : ledger1332.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1332 : ledger1332.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1332 : ledger1332.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1332 : ledger1332.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1332 : ledger1332.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1332 : ledger1332.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1332 : ledger1332.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1332 : ledger1332.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1332 : ledger1332.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1332 : ledger1332.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1332 : ledger1332.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1332 : ledger1332.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1332 : ledger1332.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1332 : ledger1332.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1332 : ledger1332.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1332 : ledger1332.searchHeader ranks1332=true :=
  ledger1332.header_of_parts ranks1332 checkedSlots1332
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1332.rawTestPair ranks1332 u)) pairs0_1332 pairs1_1332 pairs2_1332 pairs3_1332 pairs4_1332 pairs5_1332 pairs6_1332 pairs7_1332)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1332.tailWindow) tail_0_1332 tail_1_1332 tail_2_1332 tail_3_1332 tail_4_1332 tail_5_1332 tail_6_1332 tail_7_1332 tail_8_1332 tail_9_1332 tail_10_1332 tail_11_1332 tail_12_1332 tail_13_1332 tail_14_1332 tail_15_1332)

theorem covered1332 : ledger1332.Certificate :=
  ledger1332.certificate_search ranks1332 checkedHeader1332 (by decide +kernel)

private theorem ordered_0_1327 : ledger1327.sortedSlot ranks1327 0=true :=
  by decide +kernel

private theorem ordered_1_1327 : ledger1327.sortedSlot ranks1327 1=true :=
  by decide +kernel

private theorem ordered_2_1327 : ledger1327.sortedSlot ranks1327 2=true :=
  by decide +kernel

private theorem ordered_3_1327 : ledger1327.sortedSlot ranks1327 3=true :=
  by decide +kernel

private theorem ordered_4_1327 : ledger1327.sortedSlot ranks1327 4=true :=
  by decide +kernel

private theorem ordered_5_1327 : ledger1327.sortedSlot ranks1327 5=true :=
  by decide +kernel

private theorem ordered_6_1327 : ledger1327.sortedSlot ranks1327 6=true :=
  by decide +kernel

private theorem ordered_7_1327 : ledger1327.sortedSlot ranks1327 7=true :=
  by decide +kernel

private theorem names_0_1327 : ledger1327.coveredSlot ranks1327 0=true :=
  by decide +kernel

private theorem names_1_1327 : ledger1327.coveredSlot ranks1327 1=true :=
  by decide +kernel

private theorem names_2_1327 : ledger1327.coveredSlot ranks1327 2=true :=
  by decide +kernel

private theorem names_3_1327 : ledger1327.coveredSlot ranks1327 3=true :=
  by decide +kernel

private theorem names_4_1327 : ledger1327.coveredSlot ranks1327 4=true :=
  by decide +kernel

private theorem names_5_1327 : ledger1327.coveredSlot ranks1327 5=true :=
  by decide +kernel

private theorem names_6_1327 : ledger1327.coveredSlot ranks1327 6=true :=
  by decide +kernel

private theorem names_7_1327 : ledger1327.coveredSlot ranks1327 7=true :=
  by decide +kernel

private theorem checkedSlots1327 : ledger1327.slotChecks ranks1327=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1327.sortedSlot ranks1327 u && ledger1327.coveredSlot ranks1327 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1327,names_0_1327⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1327,names_1_1327⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1327,names_2_1327⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1327,names_3_1327⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1327,names_4_1327⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1327,names_5_1327⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1327,names_6_1327⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1327,names_7_1327⟩)

private theorem pairs0_1327 : (List.finRange 8).all (ledger1327.rawTestPair ranks1327 0)=true :=
  by decide +kernel

private theorem pairs1_1327 : (List.finRange 8).all (ledger1327.rawTestPair ranks1327 1)=true :=
  by decide +kernel

private theorem pairs2_1327 : (List.finRange 8).all (ledger1327.rawTestPair ranks1327 2)=true :=
  by decide +kernel

private theorem pairs3_1327 : (List.finRange 8).all (ledger1327.rawTestPair ranks1327 3)=true :=
  by decide +kernel

private theorem pairs4_1327 : (List.finRange 8).all (ledger1327.rawTestPair ranks1327 4)=true :=
  by decide +kernel

private theorem pairs5_1327 : (List.finRange 8).all (ledger1327.rawTestPair ranks1327 5)=true :=
  by decide +kernel

private theorem pairs6_1327 : (List.finRange 8).all (ledger1327.rawTestPair ranks1327 6)=true :=
  by decide +kernel

private theorem pairs7_1327 : (List.finRange 8).all (ledger1327.rawTestPair ranks1327 7)=true :=
  by decide +kernel

private theorem tail_0_1327 : ledger1327.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1327 : ledger1327.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1327 : ledger1327.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1327 : ledger1327.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1327 : ledger1327.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1327 : ledger1327.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1327 : ledger1327.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1327 : ledger1327.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1327 : ledger1327.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1327 : ledger1327.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1327 : ledger1327.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1327 : ledger1327.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1327 : ledger1327.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1327 : ledger1327.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1327 : ledger1327.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1327 : ledger1327.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1327 : ledger1327.searchHeader ranks1327=true :=
  ledger1327.header_of_parts ranks1327 checkedSlots1327
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1327.rawTestPair ranks1327 u)) pairs0_1327 pairs1_1327 pairs2_1327 pairs3_1327 pairs4_1327 pairs5_1327 pairs6_1327 pairs7_1327)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1327.tailWindow) tail_0_1327 tail_1_1327 tail_2_1327 tail_3_1327 tail_4_1327 tail_5_1327 tail_6_1327 tail_7_1327 tail_8_1327 tail_9_1327 tail_10_1327 tail_11_1327 tail_12_1327 tail_13_1327 tail_14_1327 tail_15_1327)

theorem covered1327 : ledger1327.Certificate :=
  ledger1327.certificate_search ranks1327 checkedHeader1327 (by decide +kernel)

private theorem ordered_0_1349 : ledger1349.sortedSlot ranks1349 0=true :=
  by decide +kernel

private theorem ordered_1_1349 : ledger1349.sortedSlot ranks1349 1=true :=
  by decide +kernel

private theorem ordered_2_1349 : ledger1349.sortedSlot ranks1349 2=true :=
  by decide +kernel

private theorem ordered_3_1349 : ledger1349.sortedSlot ranks1349 3=true :=
  by decide +kernel

private theorem ordered_4_1349 : ledger1349.sortedSlot ranks1349 4=true :=
  by decide +kernel

private theorem ordered_5_1349 : ledger1349.sortedSlot ranks1349 5=true :=
  by decide +kernel

private theorem ordered_6_1349 : ledger1349.sortedSlot ranks1349 6=true :=
  by decide +kernel

private theorem ordered_7_1349 : ledger1349.sortedSlot ranks1349 7=true :=
  by decide +kernel

private theorem names_0_1349 : ledger1349.coveredSlot ranks1349 0=true :=
  by decide +kernel

private theorem names_1_1349 : ledger1349.coveredSlot ranks1349 1=true :=
  by decide +kernel

private theorem names_2_1349 : ledger1349.coveredSlot ranks1349 2=true :=
  by decide +kernel

private theorem names_3_1349 : ledger1349.coveredSlot ranks1349 3=true :=
  by decide +kernel

private theorem names_4_1349 : ledger1349.coveredSlot ranks1349 4=true :=
  by decide +kernel

private theorem names_5_1349 : ledger1349.coveredSlot ranks1349 5=true :=
  by decide +kernel

private theorem names_6_1349 : ledger1349.coveredSlot ranks1349 6=true :=
  by decide +kernel

private theorem names_7_1349 : ledger1349.coveredSlot ranks1349 7=true :=
  by decide +kernel

private theorem checkedSlots1349 : ledger1349.slotChecks ranks1349=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1349.sortedSlot ranks1349 u && ledger1349.coveredSlot ranks1349 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1349,names_0_1349⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1349,names_1_1349⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1349,names_2_1349⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1349,names_3_1349⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1349,names_4_1349⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1349,names_5_1349⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1349,names_6_1349⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1349,names_7_1349⟩)

private theorem pairs0_1349 : (List.finRange 8).all (ledger1349.rawTestPair ranks1349 0)=true :=
  by decide +kernel

private theorem pairs1_1349 : (List.finRange 8).all (ledger1349.rawTestPair ranks1349 1)=true :=
  by decide +kernel

private theorem pairs2_1349 : (List.finRange 8).all (ledger1349.rawTestPair ranks1349 2)=true :=
  by decide +kernel

private theorem pairs3_1349 : (List.finRange 8).all (ledger1349.rawTestPair ranks1349 3)=true :=
  by decide +kernel

private theorem pairs4_1349 : (List.finRange 8).all (ledger1349.rawTestPair ranks1349 4)=true :=
  by decide +kernel

private theorem pairs5_1349 : (List.finRange 8).all (ledger1349.rawTestPair ranks1349 5)=true :=
  by decide +kernel

private theorem pairs6_1349 : (List.finRange 8).all (ledger1349.rawTestPair ranks1349 6)=true :=
  by decide +kernel

private theorem pairs7_1349 : (List.finRange 8).all (ledger1349.rawTestPair ranks1349 7)=true :=
  by decide +kernel

private theorem tail_0_1349 : ledger1349.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1349 : ledger1349.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1349 : ledger1349.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1349 : ledger1349.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1349 : ledger1349.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1349 : ledger1349.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1349 : ledger1349.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1349 : ledger1349.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1349 : ledger1349.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1349 : ledger1349.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1349 : ledger1349.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1349 : ledger1349.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1349 : ledger1349.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1349 : ledger1349.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1349 : ledger1349.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1349 : ledger1349.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1349 : ledger1349.searchHeader ranks1349=true :=
  ledger1349.header_of_parts ranks1349 checkedSlots1349
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1349.rawTestPair ranks1349 u)) pairs0_1349 pairs1_1349 pairs2_1349 pairs3_1349 pairs4_1349 pairs5_1349 pairs6_1349 pairs7_1349)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1349.tailWindow) tail_0_1349 tail_1_1349 tail_2_1349 tail_3_1349 tail_4_1349 tail_5_1349 tail_6_1349 tail_7_1349 tail_8_1349 tail_9_1349 tail_10_1349 tail_11_1349 tail_12_1349 tail_13_1349 tail_14_1349 tail_15_1349)

theorem covered1349 : ledger1349.Certificate :=
  ledger1349.certificate_search ranks1349 checkedHeader1349 (by decide +kernel)

private theorem ordered_0_1318 : ledger1318.sortedSlot ranks1318 0=true :=
  by decide +kernel

private theorem ordered_1_1318 : ledger1318.sortedSlot ranks1318 1=true :=
  by decide +kernel

private theorem ordered_2_1318 : ledger1318.sortedSlot ranks1318 2=true :=
  by decide +kernel

private theorem ordered_3_1318 : ledger1318.sortedSlot ranks1318 3=true :=
  by decide +kernel

private theorem ordered_4_1318 : ledger1318.sortedSlot ranks1318 4=true :=
  by decide +kernel

private theorem ordered_5_1318 : ledger1318.sortedSlot ranks1318 5=true :=
  by decide +kernel

private theorem ordered_6_1318 : ledger1318.sortedSlot ranks1318 6=true :=
  by decide +kernel

private theorem ordered_7_1318 : ledger1318.sortedSlot ranks1318 7=true :=
  by decide +kernel

private theorem names_0_1318 : ledger1318.coveredSlot ranks1318 0=true :=
  by decide +kernel

private theorem names_1_1318 : ledger1318.coveredSlot ranks1318 1=true :=
  by decide +kernel

private theorem names_2_1318 : ledger1318.coveredSlot ranks1318 2=true :=
  by decide +kernel

private theorem names_3_1318 : ledger1318.coveredSlot ranks1318 3=true :=
  by decide +kernel

private theorem names_4_1318 : ledger1318.coveredSlot ranks1318 4=true :=
  by decide +kernel

private theorem names_5_1318 : ledger1318.coveredSlot ranks1318 5=true :=
  by decide +kernel

private theorem names_6_1318 : ledger1318.coveredSlot ranks1318 6=true :=
  by decide +kernel

private theorem names_7_1318 : ledger1318.coveredSlot ranks1318 7=true :=
  by decide +kernel

private theorem checkedSlots1318 : ledger1318.slotChecks ranks1318=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1318.sortedSlot ranks1318 u && ledger1318.coveredSlot ranks1318 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1318,names_0_1318⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1318,names_1_1318⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1318,names_2_1318⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1318,names_3_1318⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1318,names_4_1318⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1318,names_5_1318⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1318,names_6_1318⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1318,names_7_1318⟩)

private theorem pairs0_1318 : (List.finRange 8).all (ledger1318.rawTestPair ranks1318 0)=true :=
  by decide +kernel

private theorem pairs1_1318 : (List.finRange 8).all (ledger1318.rawTestPair ranks1318 1)=true :=
  by decide +kernel

private theorem pairs2_1318 : (List.finRange 8).all (ledger1318.rawTestPair ranks1318 2)=true :=
  by decide +kernel

private theorem pairs3_1318 : (List.finRange 8).all (ledger1318.rawTestPair ranks1318 3)=true :=
  by decide +kernel

private theorem pair4_6_1318 : ledger1318.rawTestPair ranks1318 4 6=true :=
  by decide +kernel

private theorem pairs4_1318 : (List.finRange 8).all (ledger1318.rawTestPair ranks1318 4)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1318.rawTestPair ranks1318 4)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair4_6_1318 (by decide +kernel)

private theorem pairs5_1318 : (List.finRange 8).all (ledger1318.rawTestPair ranks1318 5)=true :=
  by decide +kernel

private theorem pairs6_1318 : (List.finRange 8).all (ledger1318.rawTestPair ranks1318 6)=true :=
  by decide +kernel

private theorem pairs7_1318 : (List.finRange 8).all (ledger1318.rawTestPair ranks1318 7)=true :=
  by decide +kernel

private theorem tail_0_1318 : ledger1318.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1318 : ledger1318.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1318 : ledger1318.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1318 : ledger1318.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1318 : ledger1318.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1318 : ledger1318.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1318 : ledger1318.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1318 : ledger1318.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1318 : ledger1318.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1318 : ledger1318.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1318 : ledger1318.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1318 : ledger1318.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1318 : ledger1318.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1318 : ledger1318.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1318 : ledger1318.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1318 : ledger1318.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1318 : ledger1318.searchHeader ranks1318=true :=
  ledger1318.header_of_parts ranks1318 checkedSlots1318
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1318.rawTestPair ranks1318 u)) pairs0_1318 pairs1_1318 pairs2_1318 pairs3_1318 pairs4_1318 pairs5_1318 pairs6_1318 pairs7_1318)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1318.tailWindow) tail_0_1318 tail_1_1318 tail_2_1318 tail_3_1318 tail_4_1318 tail_5_1318 tail_6_1318 tail_7_1318 tail_8_1318 tail_9_1318 tail_10_1318 tail_11_1318 tail_12_1318 tail_13_1318 tail_14_1318 tail_15_1318)

theorem covered1318 : ledger1318.Certificate :=
  ledger1318.certificate_search ranks1318 checkedHeader1318 (by decide +kernel)

private theorem ordered_0_1360 : ledger1360.sortedSlot ranks1360 0=true :=
  by decide +kernel

private theorem ordered_1_1360 : ledger1360.sortedSlot ranks1360 1=true :=
  by decide +kernel

private theorem ordered_2_1360 : ledger1360.sortedSlot ranks1360 2=true :=
  by decide +kernel

private theorem ordered_3_1360 : ledger1360.sortedSlot ranks1360 3=true :=
  by decide +kernel

private theorem ordered_4_1360 : ledger1360.sortedSlot ranks1360 4=true :=
  by decide +kernel

private theorem ordered_5_1360 : ledger1360.sortedSlot ranks1360 5=true :=
  by decide +kernel

private theorem ordered_6_1360 : ledger1360.sortedSlot ranks1360 6=true :=
  by decide +kernel

private theorem ordered_7_1360 : ledger1360.sortedSlot ranks1360 7=true :=
  by decide +kernel

private theorem names_0_1360 : ledger1360.coveredSlot ranks1360 0=true :=
  by decide +kernel

private theorem names_1_1360 : ledger1360.coveredSlot ranks1360 1=true :=
  by decide +kernel

private theorem names_2_1360 : ledger1360.coveredSlot ranks1360 2=true :=
  by decide +kernel

private theorem names_3_1360 : ledger1360.coveredSlot ranks1360 3=true :=
  by decide +kernel

private theorem names_4_1360 : ledger1360.coveredSlot ranks1360 4=true :=
  by decide +kernel

private theorem names_5_1360 : ledger1360.coveredSlot ranks1360 5=true :=
  by decide +kernel

private theorem names_6_1360 : ledger1360.coveredSlot ranks1360 6=true :=
  by decide +kernel

private theorem names_7_1360 : ledger1360.coveredSlot ranks1360 7=true :=
  by decide +kernel

private theorem checkedSlots1360 : ledger1360.slotChecks ranks1360=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1360.sortedSlot ranks1360 u && ledger1360.coveredSlot ranks1360 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1360,names_0_1360⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1360,names_1_1360⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1360,names_2_1360⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1360,names_3_1360⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1360,names_4_1360⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1360,names_5_1360⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1360,names_6_1360⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1360,names_7_1360⟩)

private theorem pair0_2_1360 : ledger1360.rawTestPair ranks1360 0 2=true :=
  by decide +kernel

private theorem pairs0_1360 : (List.finRange 8).all (ledger1360.rawTestPair ranks1360 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1360.rawTestPair ranks1360 0)
    (by decide +kernel) (by decide +kernel) pair0_2_1360 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_1360 : (List.finRange 8).all (ledger1360.rawTestPair ranks1360 1)=true :=
  by decide +kernel

private theorem pairs2_1360 : (List.finRange 8).all (ledger1360.rawTestPair ranks1360 2)=true :=
  by decide +kernel

private theorem pairs3_1360 : (List.finRange 8).all (ledger1360.rawTestPair ranks1360 3)=true :=
  by decide +kernel

private theorem pairs4_1360 : (List.finRange 8).all (ledger1360.rawTestPair ranks1360 4)=true :=
  by decide +kernel

private theorem pairs5_1360 : (List.finRange 8).all (ledger1360.rawTestPair ranks1360 5)=true :=
  by decide +kernel

private theorem pairs6_1360 : (List.finRange 8).all (ledger1360.rawTestPair ranks1360 6)=true :=
  by decide +kernel

private theorem pairs7_1360 : (List.finRange 8).all (ledger1360.rawTestPair ranks1360 7)=true :=
  by decide +kernel

private theorem tail_0_1360 : ledger1360.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1360 : ledger1360.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1360 : ledger1360.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1360 : ledger1360.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1360 : ledger1360.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1360 : ledger1360.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1360 : ledger1360.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1360 : ledger1360.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1360 : ledger1360.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1360 : ledger1360.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1360 : ledger1360.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1360 : ledger1360.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1360 : ledger1360.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1360 : ledger1360.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1360 : ledger1360.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1360 : ledger1360.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1360 : ledger1360.searchHeader ranks1360=true :=
  ledger1360.header_of_parts ranks1360 checkedSlots1360
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1360.rawTestPair ranks1360 u)) pairs0_1360 pairs1_1360 pairs2_1360 pairs3_1360 pairs4_1360 pairs5_1360 pairs6_1360 pairs7_1360)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1360.tailWindow) tail_0_1360 tail_1_1360 tail_2_1360 tail_3_1360 tail_4_1360 tail_5_1360 tail_6_1360 tail_7_1360 tail_8_1360 tail_9_1360 tail_10_1360 tail_11_1360 tail_12_1360 tail_13_1360 tail_14_1360 tail_15_1360)

theorem covered1360 : ledger1360.Certificate :=
  ledger1360.certificate_search ranks1360 checkedHeader1360 (by decide +kernel)

private theorem ordered_0_1331 : ledger1331.sortedSlot ranks1331 0=true :=
  by decide +kernel

private theorem ordered_1_1331 : ledger1331.sortedSlot ranks1331 1=true :=
  by decide +kernel

private theorem ordered_2_1331 : ledger1331.sortedSlot ranks1331 2=true :=
  by decide +kernel

private theorem ordered_3_1331 : ledger1331.sortedSlot ranks1331 3=true :=
  by decide +kernel

private theorem ordered_4_1331 : ledger1331.sortedSlot ranks1331 4=true :=
  by decide +kernel

private theorem ordered_5_1331 : ledger1331.sortedSlot ranks1331 5=true :=
  by decide +kernel

private theorem ordered_6_1331 : ledger1331.sortedSlot ranks1331 6=true :=
  by decide +kernel

private theorem ordered_7_1331 : ledger1331.sortedSlot ranks1331 7=true :=
  by decide +kernel

private theorem names_0_1331 : ledger1331.coveredSlot ranks1331 0=true :=
  by decide +kernel

private theorem names_1_1331 : ledger1331.coveredSlot ranks1331 1=true :=
  by decide +kernel

private theorem names_2_1331 : ledger1331.coveredSlot ranks1331 2=true :=
  by decide +kernel

private theorem names_3_1331 : ledger1331.coveredSlot ranks1331 3=true :=
  by decide +kernel

private theorem names_4_1331 : ledger1331.coveredSlot ranks1331 4=true :=
  by decide +kernel

private theorem names_5_1331 : ledger1331.coveredSlot ranks1331 5=true :=
  by decide +kernel

private theorem names_6_1331 : ledger1331.coveredSlot ranks1331 6=true :=
  by decide +kernel

private theorem names_7_1331 : ledger1331.coveredSlot ranks1331 7=true :=
  by decide +kernel

private theorem checkedSlots1331 : ledger1331.slotChecks ranks1331=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1331.sortedSlot ranks1331 u && ledger1331.coveredSlot ranks1331 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1331,names_0_1331⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1331,names_1_1331⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1331,names_2_1331⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1331,names_3_1331⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1331,names_4_1331⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1331,names_5_1331⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1331,names_6_1331⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1331,names_7_1331⟩)

private theorem pair0_2_1331 : ledger1331.rawTestPair ranks1331 0 2=true :=
  by decide +kernel

private theorem pair0_3_1331 : ledger1331.rawTestPair ranks1331 0 3=true :=
  by decide +kernel

private theorem pair0_4_1331 : ledger1331.rawTestPair ranks1331 0 4=true :=
  by decide +kernel

private theorem pair0_7_1331 : ledger1331.rawTestPair ranks1331 0 7=true :=
  by decide +kernel

private theorem pairs0_1331 : (List.finRange 8).all (ledger1331.rawTestPair ranks1331 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1331.rawTestPair ranks1331 0)
    (by decide +kernel) (by decide +kernel) pair0_2_1331 pair0_3_1331 pair0_4_1331 (by decide +kernel) (by decide +kernel) pair0_7_1331

private theorem pairs1_1331 : (List.finRange 8).all (ledger1331.rawTestPair ranks1331 1)=true :=
  by decide +kernel

private theorem pairs2_1331 : (List.finRange 8).all (ledger1331.rawTestPair ranks1331 2)=true :=
  by decide +kernel

private theorem pairs3_1331 : (List.finRange 8).all (ledger1331.rawTestPair ranks1331 3)=true :=
  by decide +kernel

private theorem pairs4_1331 : (List.finRange 8).all (ledger1331.rawTestPair ranks1331 4)=true :=
  by decide +kernel

private theorem pairs5_1331 : (List.finRange 8).all (ledger1331.rawTestPair ranks1331 5)=true :=
  by decide +kernel

private theorem pairs6_1331 : (List.finRange 8).all (ledger1331.rawTestPair ranks1331 6)=true :=
  by decide +kernel

private theorem pairs7_1331 : (List.finRange 8).all (ledger1331.rawTestPair ranks1331 7)=true :=
  by decide +kernel

private theorem tail_0_1331 : ledger1331.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1331 : ledger1331.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1331 : ledger1331.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1331 : ledger1331.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1331 : ledger1331.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1331 : ledger1331.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1331 : ledger1331.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1331 : ledger1331.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1331 : ledger1331.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1331 : ledger1331.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1331 : ledger1331.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1331 : ledger1331.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1331 : ledger1331.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1331 : ledger1331.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1331 : ledger1331.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1331 : ledger1331.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1331 : ledger1331.searchHeader ranks1331=true :=
  ledger1331.header_of_parts ranks1331 checkedSlots1331
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1331.rawTestPair ranks1331 u)) pairs0_1331 pairs1_1331 pairs2_1331 pairs3_1331 pairs4_1331 pairs5_1331 pairs6_1331 pairs7_1331)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1331.tailWindow) tail_0_1331 tail_1_1331 tail_2_1331 tail_3_1331 tail_4_1331 tail_5_1331 tail_6_1331 tail_7_1331 tail_8_1331 tail_9_1331 tail_10_1331 tail_11_1331 tail_12_1331 tail_13_1331 tail_14_1331 tail_15_1331)

theorem covered1331 : ledger1331.Certificate :=
  ledger1331.certificate_search ranks1331 checkedHeader1331 (by decide +kernel)

private theorem ordered_0_1335 : ledger1335.sortedSlot ranks1335 0=true :=
  by decide +kernel

private theorem ordered_1_1335 : ledger1335.sortedSlot ranks1335 1=true :=
  by decide +kernel

private theorem ordered_2_1335 : ledger1335.sortedSlot ranks1335 2=true :=
  by decide +kernel

private theorem ordered_3_1335 : ledger1335.sortedSlot ranks1335 3=true :=
  by decide +kernel

private theorem ordered_4_1335 : ledger1335.sortedSlot ranks1335 4=true :=
  by decide +kernel

private theorem ordered_5_1335 : ledger1335.sortedSlot ranks1335 5=true :=
  by decide +kernel

private theorem ordered_6_1335 : ledger1335.sortedSlot ranks1335 6=true :=
  by decide +kernel

private theorem ordered_7_1335 : ledger1335.sortedSlot ranks1335 7=true :=
  by decide +kernel

private theorem names_0_1335 : ledger1335.coveredSlot ranks1335 0=true :=
  by decide +kernel

private theorem names_1_1335 : ledger1335.coveredSlot ranks1335 1=true :=
  by decide +kernel

private theorem names_2_1335 : ledger1335.coveredSlot ranks1335 2=true :=
  by decide +kernel

private theorem names_3_1335 : ledger1335.coveredSlot ranks1335 3=true :=
  by decide +kernel

private theorem names_4_1335 : ledger1335.coveredSlot ranks1335 4=true :=
  by decide +kernel

private theorem names_5_1335 : ledger1335.coveredSlot ranks1335 5=true :=
  by decide +kernel

private theorem names_6_1335 : ledger1335.coveredSlot ranks1335 6=true :=
  by decide +kernel

private theorem names_7_1335 : ledger1335.coveredSlot ranks1335 7=true :=
  by decide +kernel

private theorem checkedSlots1335 : ledger1335.slotChecks ranks1335=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1335.sortedSlot ranks1335 u && ledger1335.coveredSlot ranks1335 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1335,names_0_1335⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1335,names_1_1335⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1335,names_2_1335⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1335,names_3_1335⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1335,names_4_1335⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1335,names_5_1335⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1335,names_6_1335⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1335,names_7_1335⟩)

private theorem pair0_1_1335 : ledger1335.rawTestPair ranks1335 0 1=true :=
  by decide +kernel

private theorem pair0_2_1335 : ledger1335.rawTestPair ranks1335 0 2=true :=
  by decide +kernel

private theorem pair0_3_1335 : ledger1335.rawTestPair ranks1335 0 3=true :=
  by decide +kernel

private theorem pair0_4_1335 : ledger1335.rawTestPair ranks1335 0 4=true :=
  by decide +kernel

private theorem pair0_5_1335 : ledger1335.rawTestPair ranks1335 0 5=true :=
  by decide +kernel

private theorem pair0_6_1335 : ledger1335.rawTestPair ranks1335 0 6=true :=
  by decide +kernel

private theorem pair0_7_1335 : ledger1335.rawTestPair ranks1335 0 7=true :=
  by decide +kernel

private theorem pairs0_1335 : (List.finRange 8).all (ledger1335.rawTestPair ranks1335 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1335.rawTestPair ranks1335 0)
    (by decide +kernel) pair0_1_1335 pair0_2_1335 pair0_3_1335 pair0_4_1335 pair0_5_1335 pair0_6_1335 pair0_7_1335

private theorem pairs1_1335 : (List.finRange 8).all (ledger1335.rawTestPair ranks1335 1)=true :=
  by decide +kernel

private theorem pairs2_1335 : (List.finRange 8).all (ledger1335.rawTestPair ranks1335 2)=true :=
  by decide +kernel

private theorem pairs3_1335 : (List.finRange 8).all (ledger1335.rawTestPair ranks1335 3)=true :=
  by decide +kernel

private theorem pairs4_1335 : (List.finRange 8).all (ledger1335.rawTestPair ranks1335 4)=true :=
  by decide +kernel

private theorem pairs5_1335 : (List.finRange 8).all (ledger1335.rawTestPair ranks1335 5)=true :=
  by decide +kernel

private theorem pairs6_1335 : (List.finRange 8).all (ledger1335.rawTestPair ranks1335 6)=true :=
  by decide +kernel

private theorem pairs7_1335 : (List.finRange 8).all (ledger1335.rawTestPair ranks1335 7)=true :=
  by decide +kernel

private theorem tail_0_1335 : ledger1335.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1335 : ledger1335.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1335 : ledger1335.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1335 : ledger1335.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1335 : ledger1335.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1335 : ledger1335.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1335 : ledger1335.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1335 : ledger1335.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1335 : ledger1335.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1335 : ledger1335.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1335 : ledger1335.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1335 : ledger1335.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1335 : ledger1335.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1335 : ledger1335.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1335 : ledger1335.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1335 : ledger1335.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1335 : ledger1335.searchHeader ranks1335=true :=
  ledger1335.header_of_parts ranks1335 checkedSlots1335
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1335.rawTestPair ranks1335 u)) pairs0_1335 pairs1_1335 pairs2_1335 pairs3_1335 pairs4_1335 pairs5_1335 pairs6_1335 pairs7_1335)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1335.tailWindow) tail_0_1335 tail_1_1335 tail_2_1335 tail_3_1335 tail_4_1335 tail_5_1335 tail_6_1335 tail_7_1335 tail_8_1335 tail_9_1335 tail_10_1335 tail_11_1335 tail_12_1335 tail_13_1335 tail_14_1335 tail_15_1335)

theorem covered1335 : ledger1335.Certificate :=
  ledger1335.certificate_search ranks1335 checkedHeader1335 (by decide +kernel)

private theorem ordered_0_1367 : ledger1367.sortedSlot ranks1367 0=true :=
  by decide +kernel

private theorem ordered_1_1367 : ledger1367.sortedSlot ranks1367 1=true :=
  by decide +kernel

private theorem ordered_2_1367 : ledger1367.sortedSlot ranks1367 2=true :=
  by decide +kernel

private theorem ordered_3_1367 : ledger1367.sortedSlot ranks1367 3=true :=
  by decide +kernel

private theorem ordered_4_1367 : ledger1367.sortedSlot ranks1367 4=true :=
  by decide +kernel

private theorem ordered_5_1367 : ledger1367.sortedSlot ranks1367 5=true :=
  by decide +kernel

private theorem ordered_6_1367 : ledger1367.sortedSlot ranks1367 6=true :=
  by decide +kernel

private theorem ordered_7_1367 : ledger1367.sortedSlot ranks1367 7=true :=
  by decide +kernel

private theorem names_0_1367 : ledger1367.coveredSlot ranks1367 0=true :=
  by decide +kernel

private theorem names_1_1367 : ledger1367.coveredSlot ranks1367 1=true :=
  by decide +kernel

private theorem names_2_1367 : ledger1367.coveredSlot ranks1367 2=true :=
  by decide +kernel

private theorem names_3_1367 : ledger1367.coveredSlot ranks1367 3=true :=
  by decide +kernel

private theorem names_4_1367 : ledger1367.coveredSlot ranks1367 4=true :=
  by decide +kernel

private theorem names_5_1367 : ledger1367.coveredSlot ranks1367 5=true :=
  by decide +kernel

private theorem names_6_1367 : ledger1367.coveredSlot ranks1367 6=true :=
  by decide +kernel

private theorem names_7_1367 : ledger1367.coveredSlot ranks1367 7=true :=
  by decide +kernel

private theorem checkedSlots1367 : ledger1367.slotChecks ranks1367=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1367.sortedSlot ranks1367 u && ledger1367.coveredSlot ranks1367 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1367,names_0_1367⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1367,names_1_1367⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1367,names_2_1367⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1367,names_3_1367⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1367,names_4_1367⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1367,names_5_1367⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1367,names_6_1367⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1367,names_7_1367⟩)

private theorem pair0_1_1367 : ledger1367.rawTestPair ranks1367 0 1=true :=
  by decide +kernel

private theorem pair0_2_1367 : ledger1367.rawTestPair ranks1367 0 2=true :=
  by decide +kernel

private theorem pair0_3_1367 : ledger1367.rawTestPair ranks1367 0 3=true :=
  by decide +kernel

private theorem pair0_4_1367 : ledger1367.rawTestPair ranks1367 0 4=true :=
  by decide +kernel

private theorem pair0_5_1367 : ledger1367.rawTestPair ranks1367 0 5=true :=
  by decide +kernel

private theorem pair0_6_1367 : ledger1367.rawTestPair ranks1367 0 6=true :=
  by decide +kernel

private theorem pair0_7_1367 : ledger1367.rawTestPair ranks1367 0 7=true :=
  by decide +kernel

private theorem pairs0_1367 : (List.finRange 8).all (ledger1367.rawTestPair ranks1367 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1367.rawTestPair ranks1367 0)
    (by decide +kernel) pair0_1_1367 pair0_2_1367 pair0_3_1367 pair0_4_1367 pair0_5_1367 pair0_6_1367 pair0_7_1367

private theorem pairs1_1367 : (List.finRange 8).all (ledger1367.rawTestPair ranks1367 1)=true :=
  by decide +kernel

private theorem pairs2_1367 : (List.finRange 8).all (ledger1367.rawTestPair ranks1367 2)=true :=
  by decide +kernel

private theorem pairs3_1367 : (List.finRange 8).all (ledger1367.rawTestPair ranks1367 3)=true :=
  by decide +kernel

private theorem pairs4_1367 : (List.finRange 8).all (ledger1367.rawTestPair ranks1367 4)=true :=
  by decide +kernel

private theorem pairs5_1367 : (List.finRange 8).all (ledger1367.rawTestPair ranks1367 5)=true :=
  by decide +kernel

private theorem pairs6_1367 : (List.finRange 8).all (ledger1367.rawTestPair ranks1367 6)=true :=
  by decide +kernel

private theorem pairs7_1367 : (List.finRange 8).all (ledger1367.rawTestPair ranks1367 7)=true :=
  by decide +kernel

private theorem tail_0_1367 : ledger1367.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1367 : ledger1367.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1367 : ledger1367.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1367 : ledger1367.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1367 : ledger1367.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1367 : ledger1367.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1367 : ledger1367.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1367 : ledger1367.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1367 : ledger1367.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1367 : ledger1367.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1367 : ledger1367.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1367 : ledger1367.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1367 : ledger1367.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1367 : ledger1367.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1367 : ledger1367.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1367 : ledger1367.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1367 : ledger1367.searchHeader ranks1367=true :=
  ledger1367.header_of_parts ranks1367 checkedSlots1367
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1367.rawTestPair ranks1367 u)) pairs0_1367 pairs1_1367 pairs2_1367 pairs3_1367 pairs4_1367 pairs5_1367 pairs6_1367 pairs7_1367)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1367.tailWindow) tail_0_1367 tail_1_1367 tail_2_1367 tail_3_1367 tail_4_1367 tail_5_1367 tail_6_1367 tail_7_1367 tail_8_1367 tail_9_1367 tail_10_1367 tail_11_1367 tail_12_1367 tail_13_1367 tail_14_1367 tail_15_1367)

theorem covered1367 : ledger1367.Certificate :=
  ledger1367.certificate_search ranks1367 checkedHeader1367 (by decide +kernel)

private theorem ordered_0_1353 : ledger1353.sortedSlot ranks1353 0=true :=
  by decide +kernel

private theorem ordered_1_1353 : ledger1353.sortedSlot ranks1353 1=true :=
  by decide +kernel

private theorem ordered_2_1353 : ledger1353.sortedSlot ranks1353 2=true :=
  by decide +kernel

private theorem ordered_3_1353 : ledger1353.sortedSlot ranks1353 3=true :=
  by decide +kernel

private theorem ordered_4_1353 : ledger1353.sortedSlot ranks1353 4=true :=
  by decide +kernel

private theorem ordered_5_1353 : ledger1353.sortedSlot ranks1353 5=true :=
  by decide +kernel

private theorem ordered_6_1353 : ledger1353.sortedSlot ranks1353 6=true :=
  by decide +kernel

private theorem ordered_7_1353 : ledger1353.sortedSlot ranks1353 7=true :=
  by decide +kernel

private theorem names_0_1353 : ledger1353.coveredSlot ranks1353 0=true :=
  by decide +kernel

private theorem names_1_1353 : ledger1353.coveredSlot ranks1353 1=true :=
  by decide +kernel

private theorem names_2_1353 : ledger1353.coveredSlot ranks1353 2=true :=
  by decide +kernel

private theorem names_3_1353 : ledger1353.coveredSlot ranks1353 3=true :=
  by decide +kernel

private theorem names_4_1353 : ledger1353.coveredSlot ranks1353 4=true :=
  by decide +kernel

private theorem names_5_1353 : ledger1353.coveredSlot ranks1353 5=true :=
  by decide +kernel

private theorem names_6_1353 : ledger1353.coveredSlot ranks1353 6=true :=
  by decide +kernel

private theorem names_7_1353 : ledger1353.coveredSlot ranks1353 7=true :=
  by decide +kernel

private theorem checkedSlots1353 : ledger1353.slotChecks ranks1353=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1353.sortedSlot ranks1353 u && ledger1353.coveredSlot ranks1353 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1353,names_0_1353⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1353,names_1_1353⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1353,names_2_1353⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1353,names_3_1353⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1353,names_4_1353⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1353,names_5_1353⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1353,names_6_1353⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1353,names_7_1353⟩)

private theorem pairs0_1353 : (List.finRange 8).all (ledger1353.rawTestPair ranks1353 0)=true :=
  by decide +kernel

private theorem pairs1_1353 : (List.finRange 8).all (ledger1353.rawTestPair ranks1353 1)=true :=
  by decide +kernel

private theorem pair2_5_1353 : ledger1353.rawTestPair ranks1353 2 5=true :=
  by decide +kernel

private theorem pair2_6_1353 : ledger1353.rawTestPair ranks1353 2 6=true :=
  by decide +kernel

private theorem pairs2_1353 : (List.finRange 8).all (ledger1353.rawTestPair ranks1353 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1353.rawTestPair ranks1353 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_5_1353 pair2_6_1353 (by decide +kernel)

private theorem pairs3_1353 : (List.finRange 8).all (ledger1353.rawTestPair ranks1353 3)=true :=
  by decide +kernel

private theorem pairs4_1353 : (List.finRange 8).all (ledger1353.rawTestPair ranks1353 4)=true :=
  by decide +kernel

private theorem pairs5_1353 : (List.finRange 8).all (ledger1353.rawTestPair ranks1353 5)=true :=
  by decide +kernel

private theorem pairs6_1353 : (List.finRange 8).all (ledger1353.rawTestPair ranks1353 6)=true :=
  by decide +kernel

private theorem pairs7_1353 : (List.finRange 8).all (ledger1353.rawTestPair ranks1353 7)=true :=
  by decide +kernel

private theorem tail_0_1353 : ledger1353.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1353 : ledger1353.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1353 : ledger1353.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1353 : ledger1353.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1353 : ledger1353.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1353 : ledger1353.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1353 : ledger1353.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1353 : ledger1353.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1353 : ledger1353.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1353 : ledger1353.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1353 : ledger1353.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1353 : ledger1353.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1353 : ledger1353.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1353 : ledger1353.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1353 : ledger1353.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1353 : ledger1353.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1353 : ledger1353.searchHeader ranks1353=true :=
  ledger1353.header_of_parts ranks1353 checkedSlots1353
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1353.rawTestPair ranks1353 u)) pairs0_1353 pairs1_1353 pairs2_1353 pairs3_1353 pairs4_1353 pairs5_1353 pairs6_1353 pairs7_1353)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1353.tailWindow) tail_0_1353 tail_1_1353 tail_2_1353 tail_3_1353 tail_4_1353 tail_5_1353 tail_6_1353 tail_7_1353 tail_8_1353 tail_9_1353 tail_10_1353 tail_11_1353 tail_12_1353 tail_13_1353 tail_14_1353 tail_15_1353)

theorem covered1353 : ledger1353.Certificate :=
  ledger1353.certificate_search ranks1353 checkedHeader1353 (by decide +kernel)

private theorem ordered_0_1346 : ledger1346.sortedSlot ranks1346 0=true :=
  by decide +kernel

private theorem ordered_1_1346 : ledger1346.sortedSlot ranks1346 1=true :=
  by decide +kernel

private theorem ordered_2_1346 : ledger1346.sortedSlot ranks1346 2=true :=
  by decide +kernel

private theorem ordered_3_1346 : ledger1346.sortedSlot ranks1346 3=true :=
  by decide +kernel

private theorem ordered_4_1346 : ledger1346.sortedSlot ranks1346 4=true :=
  by decide +kernel

private theorem ordered_5_1346 : ledger1346.sortedSlot ranks1346 5=true :=
  by decide +kernel

private theorem ordered_6_1346 : ledger1346.sortedSlot ranks1346 6=true :=
  by decide +kernel

private theorem ordered_7_1346 : ledger1346.sortedSlot ranks1346 7=true :=
  by decide +kernel

private theorem names_0_1346 : ledger1346.coveredSlot ranks1346 0=true :=
  by decide +kernel

private theorem names_1_1346 : ledger1346.coveredSlot ranks1346 1=true :=
  by decide +kernel

private theorem names_2_1346 : ledger1346.coveredSlot ranks1346 2=true :=
  by decide +kernel

private theorem names_3_1346 : ledger1346.coveredSlot ranks1346 3=true :=
  by decide +kernel

private theorem names_4_1346 : ledger1346.coveredSlot ranks1346 4=true :=
  by decide +kernel

private theorem names_5_1346 : ledger1346.coveredSlot ranks1346 5=true :=
  by decide +kernel

private theorem names_6_1346 : ledger1346.coveredSlot ranks1346 6=true :=
  by decide +kernel

private theorem names_7_1346 : ledger1346.coveredSlot ranks1346 7=true :=
  by decide +kernel

private theorem checkedSlots1346 : ledger1346.slotChecks ranks1346=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1346.sortedSlot ranks1346 u && ledger1346.coveredSlot ranks1346 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1346,names_0_1346⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1346,names_1_1346⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1346,names_2_1346⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1346,names_3_1346⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1346,names_4_1346⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1346,names_5_1346⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1346,names_6_1346⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1346,names_7_1346⟩)

private theorem pair0_2_1346 : ledger1346.rawTestPair ranks1346 0 2=true :=
  by decide +kernel

private theorem pairs0_1346 : (List.finRange 8).all (ledger1346.rawTestPair ranks1346 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1346.rawTestPair ranks1346 0)
    (by decide +kernel) (by decide +kernel) pair0_2_1346 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_1346 : (List.finRange 8).all (ledger1346.rawTestPair ranks1346 1)=true :=
  by decide +kernel

private theorem pairs2_1346 : (List.finRange 8).all (ledger1346.rawTestPair ranks1346 2)=true :=
  by decide +kernel

private theorem pairs3_1346 : (List.finRange 8).all (ledger1346.rawTestPair ranks1346 3)=true :=
  by decide +kernel

private theorem pairs4_1346 : (List.finRange 8).all (ledger1346.rawTestPair ranks1346 4)=true :=
  by decide +kernel

private theorem pairs5_1346 : (List.finRange 8).all (ledger1346.rawTestPair ranks1346 5)=true :=
  by decide +kernel

private theorem pairs6_1346 : (List.finRange 8).all (ledger1346.rawTestPair ranks1346 6)=true :=
  by decide +kernel

private theorem pairs7_1346 : (List.finRange 8).all (ledger1346.rawTestPair ranks1346 7)=true :=
  by decide +kernel

private theorem tail_0_1346 : ledger1346.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1346 : ledger1346.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1346 : ledger1346.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1346 : ledger1346.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1346 : ledger1346.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1346 : ledger1346.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1346 : ledger1346.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1346 : ledger1346.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1346 : ledger1346.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1346 : ledger1346.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1346 : ledger1346.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1346 : ledger1346.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1346 : ledger1346.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1346 : ledger1346.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1346 : ledger1346.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1346 : ledger1346.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1346 : ledger1346.searchHeader ranks1346=true :=
  ledger1346.header_of_parts ranks1346 checkedSlots1346
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1346.rawTestPair ranks1346 u)) pairs0_1346 pairs1_1346 pairs2_1346 pairs3_1346 pairs4_1346 pairs5_1346 pairs6_1346 pairs7_1346)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1346.tailWindow) tail_0_1346 tail_1_1346 tail_2_1346 tail_3_1346 tail_4_1346 tail_5_1346 tail_6_1346 tail_7_1346 tail_8_1346 tail_9_1346 tail_10_1346 tail_11_1346 tail_12_1346 tail_13_1346 tail_14_1346 tail_15_1346)

private def state1346_0000 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,1,3)],[0,1,2,5,6,7],490610688⟩

private theorem verified1346_0000 : state1346_0000.Tested ledger1346 ranks1346 :=
  by decide +kernel

private def state1346_0001 : PriceSearch.SearchPosition := ledger1346.rootPosition

private def saved1346_0001 : PriceSearch.Saved ledger1346 ranks1346 :=
  PriceSearch.Saved.insert state1346_0000 verified1346_0000 (
    PriceSearch.Saved.empty ledger1346 ranks1346)

private theorem verified1346_0001 : state1346_0001.Tested ledger1346 ranks1346 :=
  saved1346_0001.completes state1346_0001 (by decide +kernel)

theorem covered1346 : ledger1346.Certificate :=
  ledger1346.certificate_search ranks1346 checkedHeader1346 verified1346_0001

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1345 : ledger1345.sortedSlot ranks1345 0=true :=
  by decide +kernel

private theorem ordered_1_1345 : ledger1345.sortedSlot ranks1345 1=true :=
  by decide +kernel

private theorem ordered_2_1345 : ledger1345.sortedSlot ranks1345 2=true :=
  by decide +kernel

private theorem ordered_3_1345 : ledger1345.sortedSlot ranks1345 3=true :=
  by decide +kernel

private theorem ordered_4_1345 : ledger1345.sortedSlot ranks1345 4=true :=
  by decide +kernel

private theorem ordered_5_1345 : ledger1345.sortedSlot ranks1345 5=true :=
  by decide +kernel

private theorem ordered_6_1345 : ledger1345.sortedSlot ranks1345 6=true :=
  by decide +kernel

private theorem ordered_7_1345 : ledger1345.sortedSlot ranks1345 7=true :=
  by decide +kernel

private theorem names_0_1345 : ledger1345.coveredSlot ranks1345 0=true :=
  by decide +kernel

private theorem names_1_1345 : ledger1345.coveredSlot ranks1345 1=true :=
  by decide +kernel

private theorem names_2_1345 : ledger1345.coveredSlot ranks1345 2=true :=
  by decide +kernel

private theorem names_3_1345 : ledger1345.coveredSlot ranks1345 3=true :=
  by decide +kernel

private theorem names_4_1345 : ledger1345.coveredSlot ranks1345 4=true :=
  by decide +kernel

private theorem names_5_1345 : ledger1345.coveredSlot ranks1345 5=true :=
  by decide +kernel

private theorem names_6_1345 : ledger1345.coveredSlot ranks1345 6=true :=
  by decide +kernel

private theorem names_7_1345 : ledger1345.coveredSlot ranks1345 7=true :=
  by decide +kernel

private theorem checkedSlots1345 : ledger1345.slotChecks ranks1345=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1345.sortedSlot ranks1345 u && ledger1345.coveredSlot ranks1345 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1345,names_0_1345⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1345,names_1_1345⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1345,names_2_1345⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1345,names_3_1345⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1345,names_4_1345⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1345,names_5_1345⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1345,names_6_1345⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1345,names_7_1345⟩)

private theorem pair0_2_1345 : ledger1345.rawTestPair ranks1345 0 2=true :=
  by decide +kernel

private theorem pair0_3_1345 : ledger1345.rawTestPair ranks1345 0 3=true :=
  by decide +kernel

private theorem pair0_4_1345 : ledger1345.rawTestPair ranks1345 0 4=true :=
  by decide +kernel

private theorem pair0_5_1345 : ledger1345.rawTestPair ranks1345 0 5=true :=
  by decide +kernel

private theorem pair0_6_1345 : ledger1345.rawTestPair ranks1345 0 6=true :=
  by decide +kernel

private theorem pair0_7_1345 : ledger1345.rawTestPair ranks1345 0 7=true :=
  by decide +kernel

private theorem pairs0_1345 : (List.finRange 8).all (ledger1345.rawTestPair ranks1345 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1345.rawTestPair ranks1345 0)
    (by decide +kernel) (by decide +kernel) pair0_2_1345 pair0_3_1345 pair0_4_1345 pair0_5_1345 pair0_6_1345 pair0_7_1345

private theorem pairs1_1345 : (List.finRange 8).all (ledger1345.rawTestPair ranks1345 1)=true :=
  by decide +kernel

private theorem pairs2_1345 : (List.finRange 8).all (ledger1345.rawTestPair ranks1345 2)=true :=
  by decide +kernel

private theorem pairs3_1345 : (List.finRange 8).all (ledger1345.rawTestPair ranks1345 3)=true :=
  by decide +kernel

private theorem pairs4_1345 : (List.finRange 8).all (ledger1345.rawTestPair ranks1345 4)=true :=
  by decide +kernel

private theorem pairs5_1345 : (List.finRange 8).all (ledger1345.rawTestPair ranks1345 5)=true :=
  by decide +kernel

private theorem pairs6_1345 : (List.finRange 8).all (ledger1345.rawTestPair ranks1345 6)=true :=
  by decide +kernel

private theorem pairs7_1345 : (List.finRange 8).all (ledger1345.rawTestPair ranks1345 7)=true :=
  by decide +kernel

private theorem tail_0_1345 : ledger1345.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1345 : ledger1345.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1345 : ledger1345.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1345 : ledger1345.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1345 : ledger1345.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1345 : ledger1345.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1345 : ledger1345.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1345 : ledger1345.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1345 : ledger1345.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1345 : ledger1345.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1345 : ledger1345.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1345 : ledger1345.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1345 : ledger1345.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1345 : ledger1345.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1345 : ledger1345.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1345 : ledger1345.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1345 : ledger1345.searchHeader ranks1345=true :=
  ledger1345.header_of_parts ranks1345 checkedSlots1345
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1345.rawTestPair ranks1345 u)) pairs0_1345 pairs1_1345 pairs2_1345 pairs3_1345 pairs4_1345 pairs5_1345 pairs6_1345 pairs7_1345)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1345.tailWindow) tail_0_1345 tail_1_1345 tail_2_1345 tail_3_1345 tail_4_1345 tail_5_1345 tail_6_1345 tail_7_1345 tail_8_1345 tail_9_1345 tail_10_1345 tail_11_1345 tail_12_1345 tail_13_1345 tail_14_1345 tail_15_1345)

private def state1345_0000 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(6,1,4)],[0,2,7],1178140672⟩

private theorem verified1345_0000 : state1345_0000.Tested ledger1345 ranks1345 :=
  by decide +kernel

private def state1345_0001 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(1,0,2),(4,1,3),(5,0,4)],[0,2,6,7],942374912⟩

private def saved1345_0001 : PriceSearch.Saved ledger1345 ranks1345 :=
  PriceSearch.Saved.insert state1345_0000 verified1345_0000 (
    PriceSearch.Saved.empty ledger1345 ranks1345)

private theorem verified1345_0001 : state1345_0001.Tested ledger1345 ranks1345 :=
  saved1345_0001.completes state1345_0001 (by decide +kernel)

private def state1345_0002 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(4,1,3)],[0,2,5,6,7],740687872⟩

private def saved1345_0002 : PriceSearch.Saved ledger1345 ranks1345 :=
  PriceSearch.Saved.insert state1345_0001 verified1345_0001 (
    PriceSearch.Saved.empty ledger1345 ranks1345)

private theorem verified1345_0002 : state1345_0002.Tested ledger1345 ranks1345 :=
  saved1345_0002.completes state1345_0002 (by decide +kernel)

private def state1345_0003 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,8)],[0,2,5,6,7],687767552⟩

private theorem verified1345_0003 : state1345_0003.Tested ledger1345 ranks1345 :=
  by decide +kernel

private def state1345_0004 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(4,1,7)],[0,2,5,6,7],683589632⟩

private theorem verified1345_0004 : state1345_0004.Tested ledger1345 ranks1345 :=
  by decide +kernel

private def state1345_0005 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],505413632⟩

private def saved1345_0005 : PriceSearch.Saved ledger1345 ranks1345 :=
  PriceSearch.Saved.insert state1345_0002 verified1345_0002 (
    PriceSearch.Saved.insert state1345_0003 verified1345_0003 (
    PriceSearch.Saved.insert state1345_0004 verified1345_0004 (
    PriceSearch.Saved.empty ledger1345 ranks1345)))

private theorem verified1345_0005 : state1345_0005.Tested ledger1345 ranks1345 :=
  saved1345_0005.completes state1345_0005 (by decide +kernel)

private def state1345_0006 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],461733888⟩

private theorem verified1345_0006 : state1345_0006.Tested ledger1345 ranks1345 :=
  by decide +kernel

private def state1345_0007 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],452820992⟩

private theorem verified1345_0007 : state1345_0007.Tested ledger1345 ranks1345 :=
  by decide +kernel

private def state1345_0008 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],444956672⟩

private theorem verified1345_0008 : state1345_0008.Tested ledger1345 ranks1345 :=
  by decide +kernel

private def state1345_0009 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],444956672⟩

private theorem verified1345_0009 : state1345_0009.Tested ledger1345 ranks1345 :=
  by decide +kernel

private def state1345_0010 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,1)],[0,1,2,4,5,6,7],267845632⟩

private def saved1345_0010 : PriceSearch.Saved ledger1345 ranks1345 :=
  PriceSearch.Saved.insert state1345_0005 verified1345_0005 (
    PriceSearch.Saved.insert state1345_0006 verified1345_0006 (
    PriceSearch.Saved.insert state1345_0007 verified1345_0007 (
    PriceSearch.Saved.insert state1345_0008 verified1345_0008 (
    PriceSearch.Saved.insert state1345_0009 verified1345_0009 (
    PriceSearch.Saved.empty ledger1345 ranks1345)))))

private theorem verified1345_0010 : state1345_0010.Tested ledger1345 ranks1345 :=
  saved1345_0010.completes state1345_0010 (by decide +kernel)

private def state1345_0011 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,2)],[0,1,2,4,5,6,7],204603392⟩

private theorem verified1345_0011 : state1345_0011.Tested ledger1345 ranks1345 :=
  by decide +kernel

private def state1345_0012 : PriceSearch.SearchPosition := ledger1345.rootPosition

private def saved1345_0012 : PriceSearch.Saved ledger1345 ranks1345 :=
  PriceSearch.Saved.insert state1345_0010 verified1345_0010 (
    PriceSearch.Saved.insert state1345_0011 verified1345_0011 (
    PriceSearch.Saved.empty ledger1345 ranks1345))

private theorem verified1345_0012 : state1345_0012.Tested ledger1345 ranks1345 :=
  saved1345_0012.completes state1345_0012 (by decide +kernel)

theorem covered1345 : ledger1345.Certificate :=
  ledger1345.certificate_search ranks1345 checkedHeader1345 verified1345_0012

end Levine.BookPair.PriceChecks
