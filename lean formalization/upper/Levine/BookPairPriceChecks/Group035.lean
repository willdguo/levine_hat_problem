import Levine.BookPairPriceData.Part054
import Levine.BookPairPriceRankData.Part054
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_2362 : ledger2362.sortedSlot ranks2362 0=true :=
  by decide +kernel

private theorem ordered_1_2362 : ledger2362.sortedSlot ranks2362 1=true :=
  by decide +kernel

private theorem ordered_2_2362 : ledger2362.sortedSlot ranks2362 2=true :=
  by decide +kernel

private theorem ordered_3_2362 : ledger2362.sortedSlot ranks2362 3=true :=
  by decide +kernel

private theorem ordered_4_2362 : ledger2362.sortedSlot ranks2362 4=true :=
  by decide +kernel

private theorem ordered_5_2362 : ledger2362.sortedSlot ranks2362 5=true :=
  by decide +kernel

private theorem ordered_6_2362 : ledger2362.sortedSlot ranks2362 6=true :=
  by decide +kernel

private theorem ordered_7_2362 : ledger2362.sortedSlot ranks2362 7=true :=
  by decide +kernel

private theorem names_0_2362 : ledger2362.coveredSlot ranks2362 0=true :=
  by decide +kernel

private theorem names_1_2362 : ledger2362.coveredSlot ranks2362 1=true :=
  by decide +kernel

private theorem names_2_2362 : ledger2362.coveredSlot ranks2362 2=true :=
  by decide +kernel

private theorem names_3_2362 : ledger2362.coveredSlot ranks2362 3=true :=
  by decide +kernel

private theorem names_4_2362 : ledger2362.coveredSlot ranks2362 4=true :=
  by decide +kernel

private theorem names_5_2362 : ledger2362.coveredSlot ranks2362 5=true :=
  by decide +kernel

private theorem names_6_2362 : ledger2362.coveredSlot ranks2362 6=true :=
  by decide +kernel

private theorem names_7_2362 : ledger2362.coveredSlot ranks2362 7=true :=
  by decide +kernel

private theorem checkedSlots2362 : ledger2362.slotChecks ranks2362=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2362.sortedSlot ranks2362 u && ledger2362.coveredSlot ranks2362 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2362,names_0_2362⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2362,names_1_2362⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2362,names_2_2362⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2362,names_3_2362⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2362,names_4_2362⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2362,names_5_2362⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2362,names_6_2362⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2362,names_7_2362⟩)

private theorem pair0_1_2362 : ledger2362.rawTestPair ranks2362 0 1=true :=
  by decide +kernel

private theorem pair0_2_2362 : ledger2362.rawTestPair ranks2362 0 2=true :=
  by decide +kernel

private theorem pair0_4_2362 : ledger2362.rawTestPair ranks2362 0 4=true :=
  by decide +kernel

private theorem pair0_5_2362 : ledger2362.rawTestPair ranks2362 0 5=true :=
  by decide +kernel

private theorem pair0_6_2362 : ledger2362.rawTestPair ranks2362 0 6=true :=
  by decide +kernel

private theorem pair0_7_2362 : ledger2362.rawTestPair ranks2362 0 7=true :=
  by decide +kernel

private theorem pairs0_2362 : (List.finRange 8).all (ledger2362.rawTestPair ranks2362 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger2362.rawTestPair ranks2362 0)
    (by decide +kernel) pair0_1_2362 pair0_2_2362 (by decide +kernel) pair0_4_2362 pair0_5_2362 pair0_6_2362 pair0_7_2362

private theorem pairs1_2362 : (List.finRange 8).all (ledger2362.rawTestPair ranks2362 1)=true :=
  by decide +kernel

private theorem pairs2_2362 : (List.finRange 8).all (ledger2362.rawTestPair ranks2362 2)=true :=
  by decide +kernel

private theorem pairs3_2362 : (List.finRange 8).all (ledger2362.rawTestPair ranks2362 3)=true :=
  by decide +kernel

private theorem pairs4_2362 : (List.finRange 8).all (ledger2362.rawTestPair ranks2362 4)=true :=
  by decide +kernel

private theorem pairs5_2362 : (List.finRange 8).all (ledger2362.rawTestPair ranks2362 5)=true :=
  by decide +kernel

private theorem pairs6_2362 : (List.finRange 8).all (ledger2362.rawTestPair ranks2362 6)=true :=
  by decide +kernel

private theorem pairs7_2362 : (List.finRange 8).all (ledger2362.rawTestPair ranks2362 7)=true :=
  by decide +kernel

private theorem tail_0_2362 : ledger2362.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_2362 : ledger2362.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_2362 : ledger2362.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_2362 : ledger2362.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_2362 : ledger2362.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_2362 : ledger2362.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_2362 : ledger2362.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_2362 : ledger2362.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_2362 : ledger2362.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_2362 : ledger2362.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_2362 : ledger2362.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_2362 : ledger2362.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_2362 : ledger2362.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_2362 : ledger2362.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_2362 : ledger2362.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_2362 : ledger2362.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader2362 : ledger2362.searchHeader ranks2362=true :=
  ledger2362.header_of_parts ranks2362 checkedSlots2362
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger2362.rawTestPair ranks2362 u)) pairs0_2362 pairs1_2362 pairs2_2362 pairs3_2362 pairs4_2362 pairs5_2362 pairs6_2362 pairs7_2362)
    (PriceSearch.PriceLedger.sixteen (p:=ledger2362.tailWindow) tail_0_2362 tail_1_2362 tail_2_2362 tail_3_2362 tail_4_2362 tail_5_2362 tail_6_2362 tail_7_2362 tail_8_2362 tail_9_2362 tail_10_2362 tail_11_2362 tail_12_2362 tail_13_2362 tail_14_2362 tail_15_2362)

theorem covered2362 : ledger2362.Certificate :=
  ledger2362.certificate_search ranks2362 checkedHeader2362 (by decide +kernel)

private theorem ordered_0_2308 : ledger2308.sortedSlot ranks2308 0=true :=
  by decide +kernel

private theorem ordered_1_2308 : ledger2308.sortedSlot ranks2308 1=true :=
  by decide +kernel

private theorem ordered_2_2308 : ledger2308.sortedSlot ranks2308 2=true :=
  by decide +kernel

private theorem ordered_3_2308 : ledger2308.sortedSlot ranks2308 3=true :=
  by decide +kernel

private theorem ordered_4_2308 : ledger2308.sortedSlot ranks2308 4=true :=
  by decide +kernel

private theorem ordered_5_2308 : ledger2308.sortedSlot ranks2308 5=true :=
  by decide +kernel

private theorem ordered_6_2308 : ledger2308.sortedSlot ranks2308 6=true :=
  by decide +kernel

private theorem ordered_7_2308 : ledger2308.sortedSlot ranks2308 7=true :=
  by decide +kernel

private theorem names_0_2308 : ledger2308.coveredSlot ranks2308 0=true :=
  by decide +kernel

private theorem names_1_2308 : ledger2308.coveredSlot ranks2308 1=true :=
  by decide +kernel

private theorem names_2_2308 : ledger2308.coveredSlot ranks2308 2=true :=
  by decide +kernel

private theorem names_3_2308 : ledger2308.coveredSlot ranks2308 3=true :=
  by decide +kernel

private theorem names_4_2308 : ledger2308.coveredSlot ranks2308 4=true :=
  by decide +kernel

private theorem names_5_2308 : ledger2308.coveredSlot ranks2308 5=true :=
  by decide +kernel

private theorem names_6_2308 : ledger2308.coveredSlot ranks2308 6=true :=
  by decide +kernel

private theorem names_7_2308 : ledger2308.coveredSlot ranks2308 7=true :=
  by decide +kernel

private theorem checkedSlots2308 : ledger2308.slotChecks ranks2308=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2308.sortedSlot ranks2308 u && ledger2308.coveredSlot ranks2308 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2308,names_0_2308⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2308,names_1_2308⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2308,names_2_2308⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2308,names_3_2308⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2308,names_4_2308⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2308,names_5_2308⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2308,names_6_2308⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2308,names_7_2308⟩)

private theorem pair0_1_2308 : ledger2308.rawTestPair ranks2308 0 1=true :=
  by decide +kernel

private theorem pair0_2_2308 : ledger2308.rawTestPair ranks2308 0 2=true :=
  by decide +kernel

private theorem pair0_4_2308 : ledger2308.rawTestPair ranks2308 0 4=true :=
  by decide +kernel

private theorem pair0_5_2308 : ledger2308.rawTestPair ranks2308 0 5=true :=
  by decide +kernel

private theorem pair0_6_2308 : ledger2308.rawTestPair ranks2308 0 6=true :=
  by decide +kernel

private theorem pair0_7_2308 : ledger2308.rawTestPair ranks2308 0 7=true :=
  by decide +kernel

private theorem pairs0_2308 : (List.finRange 8).all (ledger2308.rawTestPair ranks2308 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger2308.rawTestPair ranks2308 0)
    (by decide +kernel) pair0_1_2308 pair0_2_2308 (by decide +kernel) pair0_4_2308 pair0_5_2308 pair0_6_2308 pair0_7_2308

private theorem pairs1_2308 : (List.finRange 8).all (ledger2308.rawTestPair ranks2308 1)=true :=
  by decide +kernel

private theorem pairs2_2308 : (List.finRange 8).all (ledger2308.rawTestPair ranks2308 2)=true :=
  by decide +kernel

private theorem pairs3_2308 : (List.finRange 8).all (ledger2308.rawTestPair ranks2308 3)=true :=
  by decide +kernel

private theorem pairs4_2308 : (List.finRange 8).all (ledger2308.rawTestPair ranks2308 4)=true :=
  by decide +kernel

private theorem pairs5_2308 : (List.finRange 8).all (ledger2308.rawTestPair ranks2308 5)=true :=
  by decide +kernel

private theorem pairs6_2308 : (List.finRange 8).all (ledger2308.rawTestPair ranks2308 6)=true :=
  by decide +kernel

private theorem pairs7_2308 : (List.finRange 8).all (ledger2308.rawTestPair ranks2308 7)=true :=
  by decide +kernel

private theorem tail_0_2308 : ledger2308.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_2308 : ledger2308.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_2308 : ledger2308.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_2308 : ledger2308.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_2308 : ledger2308.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_2308 : ledger2308.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_2308 : ledger2308.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_2308 : ledger2308.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_2308 : ledger2308.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_2308 : ledger2308.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_2308 : ledger2308.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_2308 : ledger2308.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_2308 : ledger2308.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_2308 : ledger2308.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_2308 : ledger2308.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_2308 : ledger2308.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader2308 : ledger2308.searchHeader ranks2308=true :=
  ledger2308.header_of_parts ranks2308 checkedSlots2308
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger2308.rawTestPair ranks2308 u)) pairs0_2308 pairs1_2308 pairs2_2308 pairs3_2308 pairs4_2308 pairs5_2308 pairs6_2308 pairs7_2308)
    (PriceSearch.PriceLedger.sixteen (p:=ledger2308.tailWindow) tail_0_2308 tail_1_2308 tail_2_2308 tail_3_2308 tail_4_2308 tail_5_2308 tail_6_2308 tail_7_2308 tail_8_2308 tail_9_2308 tail_10_2308 tail_11_2308 tail_12_2308 tail_13_2308 tail_14_2308 tail_15_2308)

theorem covered2308 : ledger2308.Certificate :=
  ledger2308.certificate_search ranks2308 checkedHeader2308 (by decide +kernel)

private theorem ordered_0_2364 : ledger2364.sortedSlot ranks2364 0=true :=
  by decide +kernel

private theorem ordered_1_2364 : ledger2364.sortedSlot ranks2364 1=true :=
  by decide +kernel

private theorem ordered_2_2364 : ledger2364.sortedSlot ranks2364 2=true :=
  by decide +kernel

private theorem ordered_3_2364 : ledger2364.sortedSlot ranks2364 3=true :=
  by decide +kernel

private theorem ordered_4_2364 : ledger2364.sortedSlot ranks2364 4=true :=
  by decide +kernel

private theorem ordered_5_2364 : ledger2364.sortedSlot ranks2364 5=true :=
  by decide +kernel

private theorem ordered_6_2364 : ledger2364.sortedSlot ranks2364 6=true :=
  by decide +kernel

private theorem ordered_7_2364 : ledger2364.sortedSlot ranks2364 7=true :=
  by decide +kernel

private theorem names_0_2364 : ledger2364.coveredSlot ranks2364 0=true :=
  by decide +kernel

private theorem names_1_2364 : ledger2364.coveredSlot ranks2364 1=true :=
  by decide +kernel

private theorem names_2_2364 : ledger2364.coveredSlot ranks2364 2=true :=
  by decide +kernel

private theorem names_3_2364 : ledger2364.coveredSlot ranks2364 3=true :=
  by decide +kernel

private theorem names_4_2364 : ledger2364.coveredSlot ranks2364 4=true :=
  by decide +kernel

private theorem names_5_2364 : ledger2364.coveredSlot ranks2364 5=true :=
  by decide +kernel

private theorem names_6_2364 : ledger2364.coveredSlot ranks2364 6=true :=
  by decide +kernel

private theorem names_7_2364 : ledger2364.coveredSlot ranks2364 7=true :=
  by decide +kernel

private theorem checkedSlots2364 : ledger2364.slotChecks ranks2364=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2364.sortedSlot ranks2364 u && ledger2364.coveredSlot ranks2364 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2364,names_0_2364⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2364,names_1_2364⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2364,names_2_2364⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2364,names_3_2364⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2364,names_4_2364⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2364,names_5_2364⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2364,names_6_2364⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2364,names_7_2364⟩)

private theorem pair0_1_2364 : ledger2364.rawTestPair ranks2364 0 1=true :=
  by decide +kernel

private theorem pair0_2_2364 : ledger2364.rawTestPair ranks2364 0 2=true :=
  by decide +kernel

private theorem pair0_4_2364 : ledger2364.rawTestPair ranks2364 0 4=true :=
  by decide +kernel

private theorem pair0_5_2364 : ledger2364.rawTestPair ranks2364 0 5=true :=
  by decide +kernel

private theorem pair0_6_2364 : ledger2364.rawTestPair ranks2364 0 6=true :=
  by decide +kernel

private theorem pair0_7_2364 : ledger2364.rawTestPair ranks2364 0 7=true :=
  by decide +kernel

private theorem pairs0_2364 : (List.finRange 8).all (ledger2364.rawTestPair ranks2364 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger2364.rawTestPair ranks2364 0)
    (by decide +kernel) pair0_1_2364 pair0_2_2364 (by decide +kernel) pair0_4_2364 pair0_5_2364 pair0_6_2364 pair0_7_2364

private theorem pairs1_2364 : (List.finRange 8).all (ledger2364.rawTestPair ranks2364 1)=true :=
  by decide +kernel

private theorem pairs2_2364 : (List.finRange 8).all (ledger2364.rawTestPair ranks2364 2)=true :=
  by decide +kernel

private theorem pairs3_2364 : (List.finRange 8).all (ledger2364.rawTestPair ranks2364 3)=true :=
  by decide +kernel

private theorem pairs4_2364 : (List.finRange 8).all (ledger2364.rawTestPair ranks2364 4)=true :=
  by decide +kernel

private theorem pairs5_2364 : (List.finRange 8).all (ledger2364.rawTestPair ranks2364 5)=true :=
  by decide +kernel

private theorem pairs6_2364 : (List.finRange 8).all (ledger2364.rawTestPair ranks2364 6)=true :=
  by decide +kernel

private theorem pairs7_2364 : (List.finRange 8).all (ledger2364.rawTestPair ranks2364 7)=true :=
  by decide +kernel

private theorem tail_0_2364 : ledger2364.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_2364 : ledger2364.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_2364 : ledger2364.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_2364 : ledger2364.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_2364 : ledger2364.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_2364 : ledger2364.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_2364 : ledger2364.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_2364 : ledger2364.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_2364 : ledger2364.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_2364 : ledger2364.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_2364 : ledger2364.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_2364 : ledger2364.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_2364 : ledger2364.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_2364 : ledger2364.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_2364 : ledger2364.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_2364 : ledger2364.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader2364 : ledger2364.searchHeader ranks2364=true :=
  ledger2364.header_of_parts ranks2364 checkedSlots2364
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger2364.rawTestPair ranks2364 u)) pairs0_2364 pairs1_2364 pairs2_2364 pairs3_2364 pairs4_2364 pairs5_2364 pairs6_2364 pairs7_2364)
    (PriceSearch.PriceLedger.sixteen (p:=ledger2364.tailWindow) tail_0_2364 tail_1_2364 tail_2_2364 tail_3_2364 tail_4_2364 tail_5_2364 tail_6_2364 tail_7_2364 tail_8_2364 tail_9_2364 tail_10_2364 tail_11_2364 tail_12_2364 tail_13_2364 tail_14_2364 tail_15_2364)

theorem covered2364 : ledger2364.Certificate :=
  ledger2364.certificate_search ranks2364 checkedHeader2364 (by decide +kernel)

private theorem ordered_0_2361 : ledger2361.sortedSlot ranks2361 0=true :=
  by decide +kernel

private theorem ordered_1_2361 : ledger2361.sortedSlot ranks2361 1=true :=
  by decide +kernel

private theorem ordered_2_2361 : ledger2361.sortedSlot ranks2361 2=true :=
  by decide +kernel

private theorem ordered_3_2361 : ledger2361.sortedSlot ranks2361 3=true :=
  by decide +kernel

private theorem ordered_4_2361 : ledger2361.sortedSlot ranks2361 4=true :=
  by decide +kernel

private theorem ordered_5_2361 : ledger2361.sortedSlot ranks2361 5=true :=
  by decide +kernel

private theorem ordered_6_2361 : ledger2361.sortedSlot ranks2361 6=true :=
  by decide +kernel

private theorem ordered_7_2361 : ledger2361.sortedSlot ranks2361 7=true :=
  by decide +kernel

private theorem names_0_2361 : ledger2361.coveredSlot ranks2361 0=true :=
  by decide +kernel

private theorem names_1_2361 : ledger2361.coveredSlot ranks2361 1=true :=
  by decide +kernel

private theorem names_2_2361 : ledger2361.coveredSlot ranks2361 2=true :=
  by decide +kernel

private theorem names_3_2361 : ledger2361.coveredSlot ranks2361 3=true :=
  by decide +kernel

private theorem names_4_2361 : ledger2361.coveredSlot ranks2361 4=true :=
  by decide +kernel

private theorem names_5_2361 : ledger2361.coveredSlot ranks2361 5=true :=
  by decide +kernel

private theorem names_6_2361 : ledger2361.coveredSlot ranks2361 6=true :=
  by decide +kernel

private theorem names_7_2361 : ledger2361.coveredSlot ranks2361 7=true :=
  by decide +kernel

private theorem checkedSlots2361 : ledger2361.slotChecks ranks2361=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2361.sortedSlot ranks2361 u && ledger2361.coveredSlot ranks2361 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2361,names_0_2361⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2361,names_1_2361⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2361,names_2_2361⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2361,names_3_2361⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2361,names_4_2361⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2361,names_5_2361⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2361,names_6_2361⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2361,names_7_2361⟩)

private theorem pair0_1_2361 : ledger2361.rawTestPair ranks2361 0 1=true :=
  by decide +kernel

private theorem pair0_2_2361 : ledger2361.rawTestPair ranks2361 0 2=true :=
  by decide +kernel

private theorem pair0_4_2361 : ledger2361.rawTestPair ranks2361 0 4=true :=
  by decide +kernel

private theorem pair0_5_2361 : ledger2361.rawTestPair ranks2361 0 5=true :=
  by decide +kernel

private theorem pair0_6_2361 : ledger2361.rawTestPair ranks2361 0 6=true :=
  by decide +kernel

private theorem pair0_7_2361 : ledger2361.rawTestPair ranks2361 0 7=true :=
  by decide +kernel

private theorem pairs0_2361 : (List.finRange 8).all (ledger2361.rawTestPair ranks2361 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger2361.rawTestPair ranks2361 0)
    (by decide +kernel) pair0_1_2361 pair0_2_2361 (by decide +kernel) pair0_4_2361 pair0_5_2361 pair0_6_2361 pair0_7_2361

private theorem pairs1_2361 : (List.finRange 8).all (ledger2361.rawTestPair ranks2361 1)=true :=
  by decide +kernel

private theorem pairs2_2361 : (List.finRange 8).all (ledger2361.rawTestPair ranks2361 2)=true :=
  by decide +kernel

private theorem pairs3_2361 : (List.finRange 8).all (ledger2361.rawTestPair ranks2361 3)=true :=
  by decide +kernel

private theorem pairs4_2361 : (List.finRange 8).all (ledger2361.rawTestPair ranks2361 4)=true :=
  by decide +kernel

private theorem pairs5_2361 : (List.finRange 8).all (ledger2361.rawTestPair ranks2361 5)=true :=
  by decide +kernel

private theorem pairs6_2361 : (List.finRange 8).all (ledger2361.rawTestPair ranks2361 6)=true :=
  by decide +kernel

private theorem pairs7_2361 : (List.finRange 8).all (ledger2361.rawTestPair ranks2361 7)=true :=
  by decide +kernel

private theorem tail_0_2361 : ledger2361.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_2361 : ledger2361.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_2361 : ledger2361.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_2361 : ledger2361.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_2361 : ledger2361.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_2361 : ledger2361.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_2361 : ledger2361.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_2361 : ledger2361.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_2361 : ledger2361.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_2361 : ledger2361.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_2361 : ledger2361.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_2361 : ledger2361.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_2361 : ledger2361.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_2361 : ledger2361.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_2361 : ledger2361.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_2361 : ledger2361.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader2361 : ledger2361.searchHeader ranks2361=true :=
  ledger2361.header_of_parts ranks2361 checkedSlots2361
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger2361.rawTestPair ranks2361 u)) pairs0_2361 pairs1_2361 pairs2_2361 pairs3_2361 pairs4_2361 pairs5_2361 pairs6_2361 pairs7_2361)
    (PriceSearch.PriceLedger.sixteen (p:=ledger2361.tailWindow) tail_0_2361 tail_1_2361 tail_2_2361 tail_3_2361 tail_4_2361 tail_5_2361 tail_6_2361 tail_7_2361 tail_8_2361 tail_9_2361 tail_10_2361 tail_11_2361 tail_12_2361 tail_13_2361 tail_14_2361 tail_15_2361)

theorem covered2361 : ledger2361.Certificate :=
  ledger2361.certificate_search ranks2361 checkedHeader2361 (by decide +kernel)

private theorem ordered_0_2363 : ledger2363.sortedSlot ranks2363 0=true :=
  by decide +kernel

private theorem ordered_1_2363 : ledger2363.sortedSlot ranks2363 1=true :=
  by decide +kernel

private theorem ordered_2_2363 : ledger2363.sortedSlot ranks2363 2=true :=
  by decide +kernel

private theorem ordered_3_2363 : ledger2363.sortedSlot ranks2363 3=true :=
  by decide +kernel

private theorem ordered_4_2363 : ledger2363.sortedSlot ranks2363 4=true :=
  by decide +kernel

private theorem ordered_5_2363 : ledger2363.sortedSlot ranks2363 5=true :=
  by decide +kernel

private theorem ordered_6_2363 : ledger2363.sortedSlot ranks2363 6=true :=
  by decide +kernel

private theorem ordered_7_2363 : ledger2363.sortedSlot ranks2363 7=true :=
  by decide +kernel

private theorem names_0_2363 : ledger2363.coveredSlot ranks2363 0=true :=
  by decide +kernel

private theorem names_1_2363 : ledger2363.coveredSlot ranks2363 1=true :=
  by decide +kernel

private theorem names_2_2363 : ledger2363.coveredSlot ranks2363 2=true :=
  by decide +kernel

private theorem names_3_2363 : ledger2363.coveredSlot ranks2363 3=true :=
  by decide +kernel

private theorem names_4_2363 : ledger2363.coveredSlot ranks2363 4=true :=
  by decide +kernel

private theorem names_5_2363 : ledger2363.coveredSlot ranks2363 5=true :=
  by decide +kernel

private theorem names_6_2363 : ledger2363.coveredSlot ranks2363 6=true :=
  by decide +kernel

private theorem names_7_2363 : ledger2363.coveredSlot ranks2363 7=true :=
  by decide +kernel

private theorem checkedSlots2363 : ledger2363.slotChecks ranks2363=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2363.sortedSlot ranks2363 u && ledger2363.coveredSlot ranks2363 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2363,names_0_2363⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2363,names_1_2363⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2363,names_2_2363⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2363,names_3_2363⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2363,names_4_2363⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2363,names_5_2363⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2363,names_6_2363⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2363,names_7_2363⟩)

private theorem pair0_1_2363 : ledger2363.rawTestPair ranks2363 0 1=true :=
  by decide +kernel

private theorem pair0_2_2363 : ledger2363.rawTestPair ranks2363 0 2=true :=
  by decide +kernel

private theorem pair0_4_2363 : ledger2363.rawTestPair ranks2363 0 4=true :=
  by decide +kernel

private theorem pair0_5_2363 : ledger2363.rawTestPair ranks2363 0 5=true :=
  by decide +kernel

private theorem pair0_6_2363 : ledger2363.rawTestPair ranks2363 0 6=true :=
  by decide +kernel

private theorem pair0_7_2363 : ledger2363.rawTestPair ranks2363 0 7=true :=
  by decide +kernel

private theorem pairs0_2363 : (List.finRange 8).all (ledger2363.rawTestPair ranks2363 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger2363.rawTestPair ranks2363 0)
    (by decide +kernel) pair0_1_2363 pair0_2_2363 (by decide +kernel) pair0_4_2363 pair0_5_2363 pair0_6_2363 pair0_7_2363

private theorem pairs1_2363 : (List.finRange 8).all (ledger2363.rawTestPair ranks2363 1)=true :=
  by decide +kernel

private theorem pairs2_2363 : (List.finRange 8).all (ledger2363.rawTestPair ranks2363 2)=true :=
  by decide +kernel

private theorem pairs3_2363 : (List.finRange 8).all (ledger2363.rawTestPair ranks2363 3)=true :=
  by decide +kernel

private theorem pairs4_2363 : (List.finRange 8).all (ledger2363.rawTestPair ranks2363 4)=true :=
  by decide +kernel

private theorem pairs5_2363 : (List.finRange 8).all (ledger2363.rawTestPair ranks2363 5)=true :=
  by decide +kernel

private theorem pairs6_2363 : (List.finRange 8).all (ledger2363.rawTestPair ranks2363 6)=true :=
  by decide +kernel

private theorem pairs7_2363 : (List.finRange 8).all (ledger2363.rawTestPair ranks2363 7)=true :=
  by decide +kernel

private theorem tail_0_2363 : ledger2363.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_2363 : ledger2363.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_2363 : ledger2363.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_2363 : ledger2363.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_2363 : ledger2363.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_2363 : ledger2363.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_2363 : ledger2363.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_2363 : ledger2363.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_2363 : ledger2363.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_2363 : ledger2363.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_2363 : ledger2363.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_2363 : ledger2363.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_2363 : ledger2363.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_2363 : ledger2363.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_2363 : ledger2363.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_2363 : ledger2363.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader2363 : ledger2363.searchHeader ranks2363=true :=
  ledger2363.header_of_parts ranks2363 checkedSlots2363
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger2363.rawTestPair ranks2363 u)) pairs0_2363 pairs1_2363 pairs2_2363 pairs3_2363 pairs4_2363 pairs5_2363 pairs6_2363 pairs7_2363)
    (PriceSearch.PriceLedger.sixteen (p:=ledger2363.tailWindow) tail_0_2363 tail_1_2363 tail_2_2363 tail_3_2363 tail_4_2363 tail_5_2363 tail_6_2363 tail_7_2363 tail_8_2363 tail_9_2363 tail_10_2363 tail_11_2363 tail_12_2363 tail_13_2363 tail_14_2363 tail_15_2363)

theorem covered2363 : ledger2363.Certificate :=
  ledger2363.certificate_search ranks2363 checkedHeader2363 (by decide +kernel)

private theorem ordered_0_2385 : ledger2385.sortedSlot ranks2385 0=true :=
  by decide +kernel

private theorem ordered_1_2385 : ledger2385.sortedSlot ranks2385 1=true :=
  by decide +kernel

private theorem ordered_2_2385 : ledger2385.sortedSlot ranks2385 2=true :=
  by decide +kernel

private theorem ordered_3_2385 : ledger2385.sortedSlot ranks2385 3=true :=
  by decide +kernel

private theorem ordered_4_2385 : ledger2385.sortedSlot ranks2385 4=true :=
  by decide +kernel

private theorem ordered_5_2385 : ledger2385.sortedSlot ranks2385 5=true :=
  by decide +kernel

private theorem ordered_6_2385 : ledger2385.sortedSlot ranks2385 6=true :=
  by decide +kernel

private theorem ordered_7_2385 : ledger2385.sortedSlot ranks2385 7=true :=
  by decide +kernel

private theorem names_0_2385 : ledger2385.coveredSlot ranks2385 0=true :=
  by decide +kernel

private theorem names_1_2385 : ledger2385.coveredSlot ranks2385 1=true :=
  by decide +kernel

private theorem names_2_2385 : ledger2385.coveredSlot ranks2385 2=true :=
  by decide +kernel

private theorem names_3_2385 : ledger2385.coveredSlot ranks2385 3=true :=
  by decide +kernel

private theorem names_4_2385 : ledger2385.coveredSlot ranks2385 4=true :=
  by decide +kernel

private theorem names_5_2385 : ledger2385.coveredSlot ranks2385 5=true :=
  by decide +kernel

private theorem names_6_2385 : ledger2385.coveredSlot ranks2385 6=true :=
  by decide +kernel

private theorem names_7_2385 : ledger2385.coveredSlot ranks2385 7=true :=
  by decide +kernel

private theorem checkedSlots2385 : ledger2385.slotChecks ranks2385=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2385.sortedSlot ranks2385 u && ledger2385.coveredSlot ranks2385 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2385,names_0_2385⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2385,names_1_2385⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2385,names_2_2385⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2385,names_3_2385⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2385,names_4_2385⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2385,names_5_2385⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2385,names_6_2385⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2385,names_7_2385⟩)

private theorem pair0_1_2385 : ledger2385.rawTestPair ranks2385 0 1=true :=
  by decide +kernel

private theorem pair0_2_2385 : ledger2385.rawTestPair ranks2385 0 2=true :=
  by decide +kernel

private theorem pair0_3_2385 : ledger2385.rawTestPair ranks2385 0 3=true :=
  by decide +kernel

private theorem pair0_4_2385 : ledger2385.rawTestPair ranks2385 0 4=true :=
  by decide +kernel

private theorem pair0_5_2385 : ledger2385.rawTestPair ranks2385 0 5=true :=
  by decide +kernel

private theorem pair0_6_2385 : ledger2385.rawTestPair ranks2385 0 6=true :=
  by decide +kernel

private theorem pair0_7_2385 : ledger2385.rawTestPair ranks2385 0 7=true :=
  by decide +kernel

private theorem pairs0_2385 : (List.finRange 8).all (ledger2385.rawTestPair ranks2385 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger2385.rawTestPair ranks2385 0)
    (by decide +kernel) pair0_1_2385 pair0_2_2385 pair0_3_2385 pair0_4_2385 pair0_5_2385 pair0_6_2385 pair0_7_2385

private theorem pairs1_2385 : (List.finRange 8).all (ledger2385.rawTestPair ranks2385 1)=true :=
  by decide +kernel

private theorem pairs2_2385 : (List.finRange 8).all (ledger2385.rawTestPair ranks2385 2)=true :=
  by decide +kernel

private theorem pairs3_2385 : (List.finRange 8).all (ledger2385.rawTestPair ranks2385 3)=true :=
  by decide +kernel

private theorem pairs4_2385 : (List.finRange 8).all (ledger2385.rawTestPair ranks2385 4)=true :=
  by decide +kernel

private theorem pairs5_2385 : (List.finRange 8).all (ledger2385.rawTestPair ranks2385 5)=true :=
  by decide +kernel

private theorem pairs6_2385 : (List.finRange 8).all (ledger2385.rawTestPair ranks2385 6)=true :=
  by decide +kernel

private theorem pairs7_2385 : (List.finRange 8).all (ledger2385.rawTestPair ranks2385 7)=true :=
  by decide +kernel

private theorem tail_0_2385 : ledger2385.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_2385 : ledger2385.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_2385 : ledger2385.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_2385 : ledger2385.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_2385 : ledger2385.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_2385 : ledger2385.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_2385 : ledger2385.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_2385 : ledger2385.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_2385 : ledger2385.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_2385 : ledger2385.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_2385 : ledger2385.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_2385 : ledger2385.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_2385 : ledger2385.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_2385 : ledger2385.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_2385 : ledger2385.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_2385 : ledger2385.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader2385 : ledger2385.searchHeader ranks2385=true :=
  ledger2385.header_of_parts ranks2385 checkedSlots2385
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger2385.rawTestPair ranks2385 u)) pairs0_2385 pairs1_2385 pairs2_2385 pairs3_2385 pairs4_2385 pairs5_2385 pairs6_2385 pairs7_2385)
    (PriceSearch.PriceLedger.sixteen (p:=ledger2385.tailWindow) tail_0_2385 tail_1_2385 tail_2_2385 tail_3_2385 tail_4_2385 tail_5_2385 tail_6_2385 tail_7_2385 tail_8_2385 tail_9_2385 tail_10_2385 tail_11_2385 tail_12_2385 tail_13_2385 tail_14_2385 tail_15_2385)

theorem covered2385 : ledger2385.Certificate :=
  ledger2385.certificate_search ranks2385 checkedHeader2385 (by decide +kernel)

private theorem ordered_0_2367 : ledger2367.sortedSlot ranks2367 0=true :=
  by decide +kernel

private theorem ordered_1_2367 : ledger2367.sortedSlot ranks2367 1=true :=
  by decide +kernel

private theorem ordered_2_2367 : ledger2367.sortedSlot ranks2367 2=true :=
  by decide +kernel

private theorem ordered_3_2367 : ledger2367.sortedSlot ranks2367 3=true :=
  by decide +kernel

private theorem ordered_4_2367 : ledger2367.sortedSlot ranks2367 4=true :=
  by decide +kernel

private theorem ordered_5_2367 : ledger2367.sortedSlot ranks2367 5=true :=
  by decide +kernel

private theorem ordered_6_2367 : ledger2367.sortedSlot ranks2367 6=true :=
  by decide +kernel

private theorem ordered_7_2367 : ledger2367.sortedSlot ranks2367 7=true :=
  by decide +kernel

private theorem names_0_2367 : ledger2367.coveredSlot ranks2367 0=true :=
  by decide +kernel

private theorem names_1_2367 : ledger2367.coveredSlot ranks2367 1=true :=
  by decide +kernel

private theorem names_2_2367 : ledger2367.coveredSlot ranks2367 2=true :=
  by decide +kernel

private theorem names_3_2367 : ledger2367.coveredSlot ranks2367 3=true :=
  by decide +kernel

private theorem names_4_2367 : ledger2367.coveredSlot ranks2367 4=true :=
  by decide +kernel

private theorem names_5_2367 : ledger2367.coveredSlot ranks2367 5=true :=
  by decide +kernel

private theorem names_6_2367 : ledger2367.coveredSlot ranks2367 6=true :=
  by decide +kernel

private theorem names_7_2367 : ledger2367.coveredSlot ranks2367 7=true :=
  by decide +kernel

private theorem checkedSlots2367 : ledger2367.slotChecks ranks2367=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2367.sortedSlot ranks2367 u && ledger2367.coveredSlot ranks2367 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2367,names_0_2367⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2367,names_1_2367⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2367,names_2_2367⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2367,names_3_2367⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2367,names_4_2367⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2367,names_5_2367⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2367,names_6_2367⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2367,names_7_2367⟩)

private theorem pair0_1_2367 : ledger2367.rawTestPair ranks2367 0 1=true :=
  by decide +kernel

private theorem pair0_2_2367 : ledger2367.rawTestPair ranks2367 0 2=true :=
  by decide +kernel

private theorem pair0_3_2367 : ledger2367.rawTestPair ranks2367 0 3=true :=
  by decide +kernel

private theorem pair0_4_2367 : ledger2367.rawTestPair ranks2367 0 4=true :=
  by decide +kernel

private theorem pair0_5_2367 : ledger2367.rawTestPair ranks2367 0 5=true :=
  by decide +kernel

private theorem pair0_6_2367 : ledger2367.rawTestPair ranks2367 0 6=true :=
  by decide +kernel

private theorem pair0_7_2367 : ledger2367.rawTestPair ranks2367 0 7=true :=
  by decide +kernel

private theorem pairs0_2367 : (List.finRange 8).all (ledger2367.rawTestPair ranks2367 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger2367.rawTestPair ranks2367 0)
    (by decide +kernel) pair0_1_2367 pair0_2_2367 pair0_3_2367 pair0_4_2367 pair0_5_2367 pair0_6_2367 pair0_7_2367

private theorem pairs1_2367 : (List.finRange 8).all (ledger2367.rawTestPair ranks2367 1)=true :=
  by decide +kernel

private theorem pairs2_2367 : (List.finRange 8).all (ledger2367.rawTestPair ranks2367 2)=true :=
  by decide +kernel

private theorem pairs3_2367 : (List.finRange 8).all (ledger2367.rawTestPair ranks2367 3)=true :=
  by decide +kernel

private theorem pairs4_2367 : (List.finRange 8).all (ledger2367.rawTestPair ranks2367 4)=true :=
  by decide +kernel

private theorem pairs5_2367 : (List.finRange 8).all (ledger2367.rawTestPair ranks2367 5)=true :=
  by decide +kernel

private theorem pairs6_2367 : (List.finRange 8).all (ledger2367.rawTestPair ranks2367 6)=true :=
  by decide +kernel

private theorem pairs7_2367 : (List.finRange 8).all (ledger2367.rawTestPair ranks2367 7)=true :=
  by decide +kernel

private theorem tail_0_2367 : ledger2367.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_2367 : ledger2367.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_2367 : ledger2367.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_2367 : ledger2367.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_2367 : ledger2367.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_2367 : ledger2367.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_2367 : ledger2367.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_2367 : ledger2367.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_2367 : ledger2367.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_2367 : ledger2367.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_2367 : ledger2367.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_2367 : ledger2367.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_2367 : ledger2367.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_2367 : ledger2367.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_2367 : ledger2367.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_2367 : ledger2367.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader2367 : ledger2367.searchHeader ranks2367=true :=
  ledger2367.header_of_parts ranks2367 checkedSlots2367
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger2367.rawTestPair ranks2367 u)) pairs0_2367 pairs1_2367 pairs2_2367 pairs3_2367 pairs4_2367 pairs5_2367 pairs6_2367 pairs7_2367)
    (PriceSearch.PriceLedger.sixteen (p:=ledger2367.tailWindow) tail_0_2367 tail_1_2367 tail_2_2367 tail_3_2367 tail_4_2367 tail_5_2367 tail_6_2367 tail_7_2367 tail_8_2367 tail_9_2367 tail_10_2367 tail_11_2367 tail_12_2367 tail_13_2367 tail_14_2367 tail_15_2367)

theorem covered2367 : ledger2367.Certificate :=
  ledger2367.certificate_search ranks2367 checkedHeader2367 (by decide +kernel)

private theorem ordered_0_2348 : ledger2348.sortedSlot ranks2348 0=true :=
  by decide +kernel

private theorem ordered_1_2348 : ledger2348.sortedSlot ranks2348 1=true :=
  by decide +kernel

private theorem ordered_2_2348 : ledger2348.sortedSlot ranks2348 2=true :=
  by decide +kernel

private theorem ordered_3_2348 : ledger2348.sortedSlot ranks2348 3=true :=
  by decide +kernel

private theorem ordered_4_2348 : ledger2348.sortedSlot ranks2348 4=true :=
  by decide +kernel

private theorem ordered_5_2348 : ledger2348.sortedSlot ranks2348 5=true :=
  by decide +kernel

private theorem ordered_6_2348 : ledger2348.sortedSlot ranks2348 6=true :=
  by decide +kernel

private theorem ordered_7_2348 : ledger2348.sortedSlot ranks2348 7=true :=
  by decide +kernel

private theorem names_0_2348 : ledger2348.coveredSlot ranks2348 0=true :=
  by decide +kernel

private theorem names_1_2348 : ledger2348.coveredSlot ranks2348 1=true :=
  by decide +kernel

private theorem names_2_2348 : ledger2348.coveredSlot ranks2348 2=true :=
  by decide +kernel

private theorem names_3_2348 : ledger2348.coveredSlot ranks2348 3=true :=
  by decide +kernel

private theorem names_4_2348 : ledger2348.coveredSlot ranks2348 4=true :=
  by decide +kernel

private theorem names_5_2348 : ledger2348.coveredSlot ranks2348 5=true :=
  by decide +kernel

private theorem names_6_2348 : ledger2348.coveredSlot ranks2348 6=true :=
  by decide +kernel

private theorem names_7_2348 : ledger2348.coveredSlot ranks2348 7=true :=
  by decide +kernel

private theorem checkedSlots2348 : ledger2348.slotChecks ranks2348=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2348.sortedSlot ranks2348 u && ledger2348.coveredSlot ranks2348 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2348,names_0_2348⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2348,names_1_2348⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2348,names_2_2348⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2348,names_3_2348⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2348,names_4_2348⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2348,names_5_2348⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2348,names_6_2348⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2348,names_7_2348⟩)

private theorem pair0_1_2348 : ledger2348.rawTestPair ranks2348 0 1=true :=
  by decide +kernel

private theorem pair0_2_2348 : ledger2348.rawTestPair ranks2348 0 2=true :=
  by decide +kernel

private theorem pair0_3_2348 : ledger2348.rawTestPair ranks2348 0 3=true :=
  by decide +kernel

private theorem pair0_4_2348 : ledger2348.rawTestPair ranks2348 0 4=true :=
  by decide +kernel

private theorem pair0_5_2348 : ledger2348.rawTestPair ranks2348 0 5=true :=
  by decide +kernel

private theorem pair0_6_2348 : ledger2348.rawTestPair ranks2348 0 6=true :=
  by decide +kernel

private theorem pair0_7_2348 : ledger2348.rawTestPair ranks2348 0 7=true :=
  by decide +kernel

private theorem pairs0_2348 : (List.finRange 8).all (ledger2348.rawTestPair ranks2348 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger2348.rawTestPair ranks2348 0)
    (by decide +kernel) pair0_1_2348 pair0_2_2348 pair0_3_2348 pair0_4_2348 pair0_5_2348 pair0_6_2348 pair0_7_2348

private theorem pairs1_2348 : (List.finRange 8).all (ledger2348.rawTestPair ranks2348 1)=true :=
  by decide +kernel

private theorem pairs2_2348 : (List.finRange 8).all (ledger2348.rawTestPair ranks2348 2)=true :=
  by decide +kernel

private theorem pairs3_2348 : (List.finRange 8).all (ledger2348.rawTestPair ranks2348 3)=true :=
  by decide +kernel

private theorem pairs4_2348 : (List.finRange 8).all (ledger2348.rawTestPair ranks2348 4)=true :=
  by decide +kernel

private theorem pairs5_2348 : (List.finRange 8).all (ledger2348.rawTestPair ranks2348 5)=true :=
  by decide +kernel

private theorem pairs6_2348 : (List.finRange 8).all (ledger2348.rawTestPair ranks2348 6)=true :=
  by decide +kernel

private theorem pairs7_2348 : (List.finRange 8).all (ledger2348.rawTestPair ranks2348 7)=true :=
  by decide +kernel

private theorem tail_0_2348 : ledger2348.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_2348 : ledger2348.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_2348 : ledger2348.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_2348 : ledger2348.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_2348 : ledger2348.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_2348 : ledger2348.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_2348 : ledger2348.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_2348 : ledger2348.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_2348 : ledger2348.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_2348 : ledger2348.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_2348 : ledger2348.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_2348 : ledger2348.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_2348 : ledger2348.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_2348 : ledger2348.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_2348 : ledger2348.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_2348 : ledger2348.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader2348 : ledger2348.searchHeader ranks2348=true :=
  ledger2348.header_of_parts ranks2348 checkedSlots2348
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger2348.rawTestPair ranks2348 u)) pairs0_2348 pairs1_2348 pairs2_2348 pairs3_2348 pairs4_2348 pairs5_2348 pairs6_2348 pairs7_2348)
    (PriceSearch.PriceLedger.sixteen (p:=ledger2348.tailWindow) tail_0_2348 tail_1_2348 tail_2_2348 tail_3_2348 tail_4_2348 tail_5_2348 tail_6_2348 tail_7_2348 tail_8_2348 tail_9_2348 tail_10_2348 tail_11_2348 tail_12_2348 tail_13_2348 tail_14_2348 tail_15_2348)

theorem covered2348 : ledger2348.Certificate :=
  ledger2348.certificate_search ranks2348 checkedHeader2348 (by decide +kernel)

private theorem ordered_0_2349 : ledger2349.sortedSlot ranks2349 0=true :=
  by decide +kernel

private theorem ordered_1_2349 : ledger2349.sortedSlot ranks2349 1=true :=
  by decide +kernel

private theorem ordered_2_2349 : ledger2349.sortedSlot ranks2349 2=true :=
  by decide +kernel

private theorem ordered_3_2349 : ledger2349.sortedSlot ranks2349 3=true :=
  by decide +kernel

private theorem ordered_4_2349 : ledger2349.sortedSlot ranks2349 4=true :=
  by decide +kernel

private theorem ordered_5_2349 : ledger2349.sortedSlot ranks2349 5=true :=
  by decide +kernel

private theorem ordered_6_2349 : ledger2349.sortedSlot ranks2349 6=true :=
  by decide +kernel

private theorem ordered_7_2349 : ledger2349.sortedSlot ranks2349 7=true :=
  by decide +kernel

private theorem names_0_2349 : ledger2349.coveredSlot ranks2349 0=true :=
  by decide +kernel

private theorem names_1_2349 : ledger2349.coveredSlot ranks2349 1=true :=
  by decide +kernel

private theorem names_2_2349 : ledger2349.coveredSlot ranks2349 2=true :=
  by decide +kernel

private theorem names_3_2349 : ledger2349.coveredSlot ranks2349 3=true :=
  by decide +kernel

private theorem names_4_2349 : ledger2349.coveredSlot ranks2349 4=true :=
  by decide +kernel

private theorem names_5_2349 : ledger2349.coveredSlot ranks2349 5=true :=
  by decide +kernel

private theorem names_6_2349 : ledger2349.coveredSlot ranks2349 6=true :=
  by decide +kernel

private theorem names_7_2349 : ledger2349.coveredSlot ranks2349 7=true :=
  by decide +kernel

private theorem checkedSlots2349 : ledger2349.slotChecks ranks2349=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2349.sortedSlot ranks2349 u && ledger2349.coveredSlot ranks2349 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2349,names_0_2349⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2349,names_1_2349⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2349,names_2_2349⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2349,names_3_2349⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2349,names_4_2349⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2349,names_5_2349⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2349,names_6_2349⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2349,names_7_2349⟩)

private theorem pair0_1_2349 : ledger2349.rawTestPair ranks2349 0 1=true :=
  by decide +kernel

private theorem pair0_2_2349 : ledger2349.rawTestPair ranks2349 0 2=true :=
  by decide +kernel

private theorem pair0_3_2349 : ledger2349.rawTestPair ranks2349 0 3=true :=
  by decide +kernel

private theorem pair0_4_2349 : ledger2349.rawTestPair ranks2349 0 4=true :=
  by decide +kernel

private theorem pair0_5_2349 : ledger2349.rawTestPair ranks2349 0 5=true :=
  by decide +kernel

private theorem pair0_6_2349 : ledger2349.rawTestPair ranks2349 0 6=true :=
  by decide +kernel

private theorem pair0_7_2349 : ledger2349.rawTestPair ranks2349 0 7=true :=
  by decide +kernel

private theorem pairs0_2349 : (List.finRange 8).all (ledger2349.rawTestPair ranks2349 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger2349.rawTestPair ranks2349 0)
    (by decide +kernel) pair0_1_2349 pair0_2_2349 pair0_3_2349 pair0_4_2349 pair0_5_2349 pair0_6_2349 pair0_7_2349

private theorem pairs1_2349 : (List.finRange 8).all (ledger2349.rawTestPair ranks2349 1)=true :=
  by decide +kernel

private theorem pairs2_2349 : (List.finRange 8).all (ledger2349.rawTestPair ranks2349 2)=true :=
  by decide +kernel

private theorem pairs3_2349 : (List.finRange 8).all (ledger2349.rawTestPair ranks2349 3)=true :=
  by decide +kernel

private theorem pairs4_2349 : (List.finRange 8).all (ledger2349.rawTestPair ranks2349 4)=true :=
  by decide +kernel

private theorem pairs5_2349 : (List.finRange 8).all (ledger2349.rawTestPair ranks2349 5)=true :=
  by decide +kernel

private theorem pairs6_2349 : (List.finRange 8).all (ledger2349.rawTestPair ranks2349 6)=true :=
  by decide +kernel

private theorem pairs7_2349 : (List.finRange 8).all (ledger2349.rawTestPair ranks2349 7)=true :=
  by decide +kernel

private theorem tail_0_2349 : ledger2349.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_2349 : ledger2349.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_2349 : ledger2349.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_2349 : ledger2349.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_2349 : ledger2349.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_2349 : ledger2349.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_2349 : ledger2349.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_2349 : ledger2349.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_2349 : ledger2349.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_2349 : ledger2349.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_2349 : ledger2349.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_2349 : ledger2349.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_2349 : ledger2349.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_2349 : ledger2349.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_2349 : ledger2349.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_2349 : ledger2349.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader2349 : ledger2349.searchHeader ranks2349=true :=
  ledger2349.header_of_parts ranks2349 checkedSlots2349
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger2349.rawTestPair ranks2349 u)) pairs0_2349 pairs1_2349 pairs2_2349 pairs3_2349 pairs4_2349 pairs5_2349 pairs6_2349 pairs7_2349)
    (PriceSearch.PriceLedger.sixteen (p:=ledger2349.tailWindow) tail_0_2349 tail_1_2349 tail_2_2349 tail_3_2349 tail_4_2349 tail_5_2349 tail_6_2349 tail_7_2349 tail_8_2349 tail_9_2349 tail_10_2349 tail_11_2349 tail_12_2349 tail_13_2349 tail_14_2349 tail_15_2349)

theorem covered2349 : ledger2349.Certificate :=
  ledger2349.certificate_search ranks2349 checkedHeader2349 (by decide +kernel)

private theorem ordered_0_2234 : ledger2234.sortedSlot ranks2234 0=true :=
  by decide +kernel

private theorem ordered_1_2234 : ledger2234.sortedSlot ranks2234 1=true :=
  by decide +kernel

private theorem ordered_2_2234 : ledger2234.sortedSlot ranks2234 2=true :=
  by decide +kernel

private theorem ordered_3_2234 : ledger2234.sortedSlot ranks2234 3=true :=
  by decide +kernel

private theorem ordered_4_2234 : ledger2234.sortedSlot ranks2234 4=true :=
  by decide +kernel

private theorem ordered_5_2234 : ledger2234.sortedSlot ranks2234 5=true :=
  by decide +kernel

private theorem ordered_6_2234 : ledger2234.sortedSlot ranks2234 6=true :=
  by decide +kernel

private theorem ordered_7_2234 : ledger2234.sortedSlot ranks2234 7=true :=
  by decide +kernel

private theorem names_0_2234 : ledger2234.coveredSlot ranks2234 0=true :=
  by decide +kernel

private theorem names_1_2234 : ledger2234.coveredSlot ranks2234 1=true :=
  by decide +kernel

private theorem names_2_2234 : ledger2234.coveredSlot ranks2234 2=true :=
  by decide +kernel

private theorem names_3_2234 : ledger2234.coveredSlot ranks2234 3=true :=
  by decide +kernel

private theorem names_4_2234 : ledger2234.coveredSlot ranks2234 4=true :=
  by decide +kernel

private theorem names_5_2234 : ledger2234.coveredSlot ranks2234 5=true :=
  by decide +kernel

private theorem names_6_2234 : ledger2234.coveredSlot ranks2234 6=true :=
  by decide +kernel

private theorem names_7_2234 : ledger2234.coveredSlot ranks2234 7=true :=
  by decide +kernel

private theorem checkedSlots2234 : ledger2234.slotChecks ranks2234=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2234.sortedSlot ranks2234 u && ledger2234.coveredSlot ranks2234 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2234,names_0_2234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2234,names_1_2234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2234,names_2_2234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2234,names_3_2234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2234,names_4_2234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2234,names_5_2234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2234,names_6_2234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2234,names_7_2234⟩)

private theorem pair0_1_2234 : ledger2234.rawTestPair ranks2234 0 1=true :=
  by decide +kernel

private theorem pair0_2_2234 : ledger2234.rawTestPair ranks2234 0 2=true :=
  by decide +kernel

private theorem pair0_3_2234 : ledger2234.rawTestPair ranks2234 0 3=true :=
  by decide +kernel

private theorem pair0_4_2234 : ledger2234.rawTestPair ranks2234 0 4=true :=
  by decide +kernel

private theorem pair0_5_2234 : ledger2234.rawTestPair ranks2234 0 5=true :=
  by decide +kernel

private theorem pair0_6_2234 : ledger2234.rawTestPair ranks2234 0 6=true :=
  by decide +kernel

private theorem pair0_7_2234 : ledger2234.rawTestPair ranks2234 0 7=true :=
  by decide +kernel

private theorem pairs0_2234 : (List.finRange 8).all (ledger2234.rawTestPair ranks2234 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger2234.rawTestPair ranks2234 0)
    (by decide +kernel) pair0_1_2234 pair0_2_2234 pair0_3_2234 pair0_4_2234 pair0_5_2234 pair0_6_2234 pair0_7_2234

private theorem pairs1_2234 : (List.finRange 8).all (ledger2234.rawTestPair ranks2234 1)=true :=
  by decide +kernel

private theorem pairs2_2234 : (List.finRange 8).all (ledger2234.rawTestPair ranks2234 2)=true :=
  by decide +kernel

private theorem pairs3_2234 : (List.finRange 8).all (ledger2234.rawTestPair ranks2234 3)=true :=
  by decide +kernel

private theorem pairs4_2234 : (List.finRange 8).all (ledger2234.rawTestPair ranks2234 4)=true :=
  by decide +kernel

private theorem pairs5_2234 : (List.finRange 8).all (ledger2234.rawTestPair ranks2234 5)=true :=
  by decide +kernel

private theorem pairs6_2234 : (List.finRange 8).all (ledger2234.rawTestPair ranks2234 6)=true :=
  by decide +kernel

private theorem pairs7_2234 : (List.finRange 8).all (ledger2234.rawTestPair ranks2234 7)=true :=
  by decide +kernel

private theorem tail_0_2234 : ledger2234.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_2234 : ledger2234.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_2234 : ledger2234.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_2234 : ledger2234.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_2234 : ledger2234.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_2234 : ledger2234.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_2234 : ledger2234.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_2234 : ledger2234.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_2234 : ledger2234.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_2234 : ledger2234.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_2234 : ledger2234.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_2234 : ledger2234.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_2234 : ledger2234.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_2234 : ledger2234.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_2234 : ledger2234.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_2234 : ledger2234.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader2234 : ledger2234.searchHeader ranks2234=true :=
  ledger2234.header_of_parts ranks2234 checkedSlots2234
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger2234.rawTestPair ranks2234 u)) pairs0_2234 pairs1_2234 pairs2_2234 pairs3_2234 pairs4_2234 pairs5_2234 pairs6_2234 pairs7_2234)
    (PriceSearch.PriceLedger.sixteen (p:=ledger2234.tailWindow) tail_0_2234 tail_1_2234 tail_2_2234 tail_3_2234 tail_4_2234 tail_5_2234 tail_6_2234 tail_7_2234 tail_8_2234 tail_9_2234 tail_10_2234 tail_11_2234 tail_12_2234 tail_13_2234 tail_14_2234 tail_15_2234)

theorem covered2234 : ledger2234.Certificate :=
  ledger2234.certificate_search ranks2234 checkedHeader2234 (by decide +kernel)

private theorem ordered_0_2235 : ledger2235.sortedSlot ranks2235 0=true :=
  by decide +kernel

private theorem ordered_1_2235 : ledger2235.sortedSlot ranks2235 1=true :=
  by decide +kernel

private theorem ordered_2_2235 : ledger2235.sortedSlot ranks2235 2=true :=
  by decide +kernel

private theorem ordered_3_2235 : ledger2235.sortedSlot ranks2235 3=true :=
  by decide +kernel

private theorem ordered_4_2235 : ledger2235.sortedSlot ranks2235 4=true :=
  by decide +kernel

private theorem ordered_5_2235 : ledger2235.sortedSlot ranks2235 5=true :=
  by decide +kernel

private theorem ordered_6_2235 : ledger2235.sortedSlot ranks2235 6=true :=
  by decide +kernel

private theorem ordered_7_2235 : ledger2235.sortedSlot ranks2235 7=true :=
  by decide +kernel

private theorem names_0_2235 : ledger2235.coveredSlot ranks2235 0=true :=
  by decide +kernel

private theorem names_1_2235 : ledger2235.coveredSlot ranks2235 1=true :=
  by decide +kernel

private theorem names_2_2235 : ledger2235.coveredSlot ranks2235 2=true :=
  by decide +kernel

private theorem names_3_2235 : ledger2235.coveredSlot ranks2235 3=true :=
  by decide +kernel

private theorem names_4_2235 : ledger2235.coveredSlot ranks2235 4=true :=
  by decide +kernel

private theorem names_5_2235 : ledger2235.coveredSlot ranks2235 5=true :=
  by decide +kernel

private theorem names_6_2235 : ledger2235.coveredSlot ranks2235 6=true :=
  by decide +kernel

private theorem names_7_2235 : ledger2235.coveredSlot ranks2235 7=true :=
  by decide +kernel

private theorem checkedSlots2235 : ledger2235.slotChecks ranks2235=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2235.sortedSlot ranks2235 u && ledger2235.coveredSlot ranks2235 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2235,names_0_2235⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2235,names_1_2235⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2235,names_2_2235⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2235,names_3_2235⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2235,names_4_2235⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2235,names_5_2235⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2235,names_6_2235⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2235,names_7_2235⟩)

private theorem pair0_1_2235 : ledger2235.rawTestPair ranks2235 0 1=true :=
  by decide +kernel

private theorem pair0_2_2235 : ledger2235.rawTestPair ranks2235 0 2=true :=
  by decide +kernel

private theorem pair0_3_2235 : ledger2235.rawTestPair ranks2235 0 3=true :=
  by decide +kernel

private theorem pair0_4_2235 : ledger2235.rawTestPair ranks2235 0 4=true :=
  by decide +kernel

private theorem pair0_5_2235 : ledger2235.rawTestPair ranks2235 0 5=true :=
  by decide +kernel

private theorem pair0_6_2235 : ledger2235.rawTestPair ranks2235 0 6=true :=
  by decide +kernel

private theorem pair0_7_2235 : ledger2235.rawTestPair ranks2235 0 7=true :=
  by decide +kernel

private theorem pairs0_2235 : (List.finRange 8).all (ledger2235.rawTestPair ranks2235 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger2235.rawTestPair ranks2235 0)
    (by decide +kernel) pair0_1_2235 pair0_2_2235 pair0_3_2235 pair0_4_2235 pair0_5_2235 pair0_6_2235 pair0_7_2235

private theorem pairs1_2235 : (List.finRange 8).all (ledger2235.rawTestPair ranks2235 1)=true :=
  by decide +kernel

private theorem pairs2_2235 : (List.finRange 8).all (ledger2235.rawTestPair ranks2235 2)=true :=
  by decide +kernel

private theorem pairs3_2235 : (List.finRange 8).all (ledger2235.rawTestPair ranks2235 3)=true :=
  by decide +kernel

private theorem pairs4_2235 : (List.finRange 8).all (ledger2235.rawTestPair ranks2235 4)=true :=
  by decide +kernel

private theorem pairs5_2235 : (List.finRange 8).all (ledger2235.rawTestPair ranks2235 5)=true :=
  by decide +kernel

private theorem pairs6_2235 : (List.finRange 8).all (ledger2235.rawTestPair ranks2235 6)=true :=
  by decide +kernel

private theorem pairs7_2235 : (List.finRange 8).all (ledger2235.rawTestPair ranks2235 7)=true :=
  by decide +kernel

private theorem tail_0_2235 : ledger2235.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_2235 : ledger2235.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_2235 : ledger2235.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_2235 : ledger2235.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_2235 : ledger2235.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_2235 : ledger2235.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_2235 : ledger2235.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_2235 : ledger2235.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_2235 : ledger2235.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_2235 : ledger2235.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_2235 : ledger2235.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_2235 : ledger2235.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_2235 : ledger2235.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_2235 : ledger2235.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_2235 : ledger2235.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_2235 : ledger2235.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader2235 : ledger2235.searchHeader ranks2235=true :=
  ledger2235.header_of_parts ranks2235 checkedSlots2235
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger2235.rawTestPair ranks2235 u)) pairs0_2235 pairs1_2235 pairs2_2235 pairs3_2235 pairs4_2235 pairs5_2235 pairs6_2235 pairs7_2235)
    (PriceSearch.PriceLedger.sixteen (p:=ledger2235.tailWindow) tail_0_2235 tail_1_2235 tail_2_2235 tail_3_2235 tail_4_2235 tail_5_2235 tail_6_2235 tail_7_2235 tail_8_2235 tail_9_2235 tail_10_2235 tail_11_2235 tail_12_2235 tail_13_2235 tail_14_2235 tail_15_2235)

theorem covered2235 : ledger2235.Certificate :=
  ledger2235.certificate_search ranks2235 checkedHeader2235 (by decide +kernel)

private theorem ordered_0_2368 : ledger2368.sortedSlot ranks2368 0=true :=
  by decide +kernel

private theorem ordered_1_2368 : ledger2368.sortedSlot ranks2368 1=true :=
  by decide +kernel

private theorem ordered_2_2368 : ledger2368.sortedSlot ranks2368 2=true :=
  by decide +kernel

private theorem ordered_3_2368 : ledger2368.sortedSlot ranks2368 3=true :=
  by decide +kernel

private theorem ordered_4_2368 : ledger2368.sortedSlot ranks2368 4=true :=
  by decide +kernel

private theorem ordered_5_2368 : ledger2368.sortedSlot ranks2368 5=true :=
  by decide +kernel

private theorem ordered_6_2368 : ledger2368.sortedSlot ranks2368 6=true :=
  by decide +kernel

private theorem ordered_7_2368 : ledger2368.sortedSlot ranks2368 7=true :=
  by decide +kernel

private theorem names_0_2368 : ledger2368.coveredSlot ranks2368 0=true :=
  by decide +kernel

private theorem names_1_2368 : ledger2368.coveredSlot ranks2368 1=true :=
  by decide +kernel

private theorem names_2_2368 : ledger2368.coveredSlot ranks2368 2=true :=
  by decide +kernel

private theorem names_3_2368 : ledger2368.coveredSlot ranks2368 3=true :=
  by decide +kernel

private theorem names_4_2368 : ledger2368.coveredSlot ranks2368 4=true :=
  by decide +kernel

private theorem names_5_2368 : ledger2368.coveredSlot ranks2368 5=true :=
  by decide +kernel

private theorem names_6_2368 : ledger2368.coveredSlot ranks2368 6=true :=
  by decide +kernel

private theorem names_7_2368 : ledger2368.coveredSlot ranks2368 7=true :=
  by decide +kernel

private theorem checkedSlots2368 : ledger2368.slotChecks ranks2368=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2368.sortedSlot ranks2368 u && ledger2368.coveredSlot ranks2368 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2368,names_0_2368⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2368,names_1_2368⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2368,names_2_2368⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2368,names_3_2368⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2368,names_4_2368⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2368,names_5_2368⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2368,names_6_2368⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2368,names_7_2368⟩)

private theorem pair0_1_2368 : ledger2368.rawTestPair ranks2368 0 1=true :=
  by decide +kernel

private theorem pair0_2_2368 : ledger2368.rawTestPair ranks2368 0 2=true :=
  by decide +kernel

private theorem pair0_3_2368 : ledger2368.rawTestPair ranks2368 0 3=true :=
  by decide +kernel

private theorem pair0_4_2368 : ledger2368.rawTestPair ranks2368 0 4=true :=
  by decide +kernel

private theorem pair0_5_2368 : ledger2368.rawTestPair ranks2368 0 5=true :=
  by decide +kernel

private theorem pair0_6_2368 : ledger2368.rawTestPair ranks2368 0 6=true :=
  by decide +kernel

private theorem pair0_7_2368 : ledger2368.rawTestPair ranks2368 0 7=true :=
  by decide +kernel

private theorem pairs0_2368 : (List.finRange 8).all (ledger2368.rawTestPair ranks2368 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger2368.rawTestPair ranks2368 0)
    (by decide +kernel) pair0_1_2368 pair0_2_2368 pair0_3_2368 pair0_4_2368 pair0_5_2368 pair0_6_2368 pair0_7_2368

private theorem pairs1_2368 : (List.finRange 8).all (ledger2368.rawTestPair ranks2368 1)=true :=
  by decide +kernel

private theorem pairs2_2368 : (List.finRange 8).all (ledger2368.rawTestPair ranks2368 2)=true :=
  by decide +kernel

private theorem pairs3_2368 : (List.finRange 8).all (ledger2368.rawTestPair ranks2368 3)=true :=
  by decide +kernel

private theorem pairs4_2368 : (List.finRange 8).all (ledger2368.rawTestPair ranks2368 4)=true :=
  by decide +kernel

private theorem pairs5_2368 : (List.finRange 8).all (ledger2368.rawTestPair ranks2368 5)=true :=
  by decide +kernel

private theorem pairs6_2368 : (List.finRange 8).all (ledger2368.rawTestPair ranks2368 6)=true :=
  by decide +kernel

private theorem pairs7_2368 : (List.finRange 8).all (ledger2368.rawTestPair ranks2368 7)=true :=
  by decide +kernel

private theorem tail_0_2368 : ledger2368.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_2368 : ledger2368.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_2368 : ledger2368.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_2368 : ledger2368.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_2368 : ledger2368.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_2368 : ledger2368.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_2368 : ledger2368.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_2368 : ledger2368.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_2368 : ledger2368.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_2368 : ledger2368.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_2368 : ledger2368.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_2368 : ledger2368.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_2368 : ledger2368.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_2368 : ledger2368.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_2368 : ledger2368.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_2368 : ledger2368.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader2368 : ledger2368.searchHeader ranks2368=true :=
  ledger2368.header_of_parts ranks2368 checkedSlots2368
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger2368.rawTestPair ranks2368 u)) pairs0_2368 pairs1_2368 pairs2_2368 pairs3_2368 pairs4_2368 pairs5_2368 pairs6_2368 pairs7_2368)
    (PriceSearch.PriceLedger.sixteen (p:=ledger2368.tailWindow) tail_0_2368 tail_1_2368 tail_2_2368 tail_3_2368 tail_4_2368 tail_5_2368 tail_6_2368 tail_7_2368 tail_8_2368 tail_9_2368 tail_10_2368 tail_11_2368 tail_12_2368 tail_13_2368 tail_14_2368 tail_15_2368)

theorem covered2368 : ledger2368.Certificate :=
  ledger2368.certificate_search ranks2368 checkedHeader2368 (by decide +kernel)

private theorem ordered_0_2408 : ledger2408.sortedSlot ranks2408 0=true :=
  by decide +kernel

private theorem ordered_1_2408 : ledger2408.sortedSlot ranks2408 1=true :=
  by decide +kernel

private theorem ordered_2_2408 : ledger2408.sortedSlot ranks2408 2=true :=
  by decide +kernel

private theorem ordered_3_2408 : ledger2408.sortedSlot ranks2408 3=true :=
  by decide +kernel

private theorem ordered_4_2408 : ledger2408.sortedSlot ranks2408 4=true :=
  by decide +kernel

private theorem ordered_5_2408 : ledger2408.sortedSlot ranks2408 5=true :=
  by decide +kernel

private theorem ordered_6_2408 : ledger2408.sortedSlot ranks2408 6=true :=
  by decide +kernel

private theorem ordered_7_2408 : ledger2408.sortedSlot ranks2408 7=true :=
  by decide +kernel

private theorem names_0_2408 : ledger2408.coveredSlot ranks2408 0=true :=
  by decide +kernel

private theorem names_1_2408 : ledger2408.coveredSlot ranks2408 1=true :=
  by decide +kernel

private theorem names_2_2408 : ledger2408.coveredSlot ranks2408 2=true :=
  by decide +kernel

private theorem names_3_2408 : ledger2408.coveredSlot ranks2408 3=true :=
  by decide +kernel

private theorem names_4_2408 : ledger2408.coveredSlot ranks2408 4=true :=
  by decide +kernel

private theorem names_5_2408 : ledger2408.coveredSlot ranks2408 5=true :=
  by decide +kernel

private theorem names_6_2408 : ledger2408.coveredSlot ranks2408 6=true :=
  by decide +kernel

private theorem names_7_2408 : ledger2408.coveredSlot ranks2408 7=true :=
  by decide +kernel

private theorem checkedSlots2408 : ledger2408.slotChecks ranks2408=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2408.sortedSlot ranks2408 u && ledger2408.coveredSlot ranks2408 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2408,names_0_2408⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2408,names_1_2408⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2408,names_2_2408⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2408,names_3_2408⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2408,names_4_2408⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2408,names_5_2408⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2408,names_6_2408⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2408,names_7_2408⟩)

private theorem pair0_1_2408 : ledger2408.rawTestPair ranks2408 0 1=true :=
  by decide +kernel

private theorem pair0_2_2408 : ledger2408.rawTestPair ranks2408 0 2=true :=
  by decide +kernel

private theorem pair0_3_2408 : ledger2408.rawTestPair ranks2408 0 3=true :=
  by decide +kernel

private theorem pair0_4_2408 : ledger2408.rawTestPair ranks2408 0 4=true :=
  by decide +kernel

private theorem pair0_5_2408 : ledger2408.rawTestPair ranks2408 0 5=true :=
  by decide +kernel

private theorem pair0_6_2408 : ledger2408.rawTestPair ranks2408 0 6=true :=
  by decide +kernel

private theorem pair0_7_2408 : ledger2408.rawTestPair ranks2408 0 7=true :=
  by decide +kernel

private theorem pairs0_2408 : (List.finRange 8).all (ledger2408.rawTestPair ranks2408 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger2408.rawTestPair ranks2408 0)
    (by decide +kernel) pair0_1_2408 pair0_2_2408 pair0_3_2408 pair0_4_2408 pair0_5_2408 pair0_6_2408 pair0_7_2408

private theorem pairs1_2408 : (List.finRange 8).all (ledger2408.rawTestPair ranks2408 1)=true :=
  by decide +kernel

private theorem pairs2_2408 : (List.finRange 8).all (ledger2408.rawTestPair ranks2408 2)=true :=
  by decide +kernel

private theorem pairs3_2408 : (List.finRange 8).all (ledger2408.rawTestPair ranks2408 3)=true :=
  by decide +kernel

private theorem pairs4_2408 : (List.finRange 8).all (ledger2408.rawTestPair ranks2408 4)=true :=
  by decide +kernel

private theorem pairs5_2408 : (List.finRange 8).all (ledger2408.rawTestPair ranks2408 5)=true :=
  by decide +kernel

private theorem pairs6_2408 : (List.finRange 8).all (ledger2408.rawTestPair ranks2408 6)=true :=
  by decide +kernel

private theorem pairs7_2408 : (List.finRange 8).all (ledger2408.rawTestPair ranks2408 7)=true :=
  by decide +kernel

private theorem tail_0_2408 : ledger2408.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_2408 : ledger2408.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_2408 : ledger2408.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_2408 : ledger2408.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_2408 : ledger2408.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_2408 : ledger2408.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_2408 : ledger2408.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_2408 : ledger2408.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_2408 : ledger2408.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_2408 : ledger2408.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_2408 : ledger2408.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_2408 : ledger2408.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_2408 : ledger2408.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_2408 : ledger2408.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_2408 : ledger2408.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_2408 : ledger2408.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader2408 : ledger2408.searchHeader ranks2408=true :=
  ledger2408.header_of_parts ranks2408 checkedSlots2408
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger2408.rawTestPair ranks2408 u)) pairs0_2408 pairs1_2408 pairs2_2408 pairs3_2408 pairs4_2408 pairs5_2408 pairs6_2408 pairs7_2408)
    (PriceSearch.PriceLedger.sixteen (p:=ledger2408.tailWindow) tail_0_2408 tail_1_2408 tail_2_2408 tail_3_2408 tail_4_2408 tail_5_2408 tail_6_2408 tail_7_2408 tail_8_2408 tail_9_2408 tail_10_2408 tail_11_2408 tail_12_2408 tail_13_2408 tail_14_2408 tail_15_2408)

theorem covered2408 : ledger2408.Certificate :=
  ledger2408.certificate_search ranks2408 checkedHeader2408 (by decide +kernel)

end Levine.BookPair.PriceChecks
