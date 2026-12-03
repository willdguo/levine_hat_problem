import Levine.BookPairPriceData.Part060
import Levine.BookPairPriceData.Part062
import Levine.BookPairPriceRankData.Part060
import Levine.BookPairPriceRankData.Part062
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_5553 : ledger5553.sortedSlot ranks5553 0=true :=
  by decide +kernel

private theorem ordered_1_5553 : ledger5553.sortedSlot ranks5553 1=true :=
  by decide +kernel

private theorem ordered_2_5553 : ledger5553.sortedSlot ranks5553 2=true :=
  by decide +kernel

private theorem ordered_3_5553 : ledger5553.sortedSlot ranks5553 3=true :=
  by decide +kernel

private theorem ordered_4_5553 : ledger5553.sortedSlot ranks5553 4=true :=
  by decide +kernel

private theorem ordered_5_5553 : ledger5553.sortedSlot ranks5553 5=true :=
  by decide +kernel

private theorem ordered_6_5553 : ledger5553.sortedSlot ranks5553 6=true :=
  by decide +kernel

private theorem ordered_7_5553 : ledger5553.sortedSlot ranks5553 7=true :=
  by decide +kernel

private theorem names_0_5553 : ledger5553.coveredSlot ranks5553 0=true :=
  by decide +kernel

private theorem names_1_5553 : ledger5553.coveredSlot ranks5553 1=true :=
  by decide +kernel

private theorem names_2_5553 : ledger5553.coveredSlot ranks5553 2=true :=
  by decide +kernel

private theorem names_3_5553 : ledger5553.coveredSlot ranks5553 3=true :=
  by decide +kernel

private theorem names_4_5553 : ledger5553.coveredSlot ranks5553 4=true :=
  by decide +kernel

private theorem names_5_5553 : ledger5553.coveredSlot ranks5553 5=true :=
  by decide +kernel

private theorem names_6_5553 : ledger5553.coveredSlot ranks5553 6=true :=
  by decide +kernel

private theorem names_7_5553 : ledger5553.coveredSlot ranks5553 7=true :=
  by decide +kernel

private theorem checkedSlots5553 : ledger5553.slotChecks ranks5553=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger5553.sortedSlot ranks5553 u && ledger5553.coveredSlot ranks5553 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_5553,names_0_5553⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_5553,names_1_5553⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_5553,names_2_5553⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_5553,names_3_5553⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_5553,names_4_5553⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_5553,names_5_5553⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_5553,names_6_5553⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_5553,names_7_5553⟩)

private theorem pairs0_5553 : (List.finRange 8).all (ledger5553.rawTestPair ranks5553 0)=true :=
  by decide +kernel

private theorem pairs1_5553 : (List.finRange 8).all (ledger5553.rawTestPair ranks5553 1)=true :=
  by decide +kernel

private theorem pair2_3_5553 : ledger5553.rawTestPair ranks5553 2 3=true :=
  by decide +kernel

private theorem pair2_4_5553 : ledger5553.rawTestPair ranks5553 2 4=true :=
  by decide +kernel

private theorem pair2_5_5553 : ledger5553.rawTestPair ranks5553 2 5=true :=
  by decide +kernel

private theorem pair2_6_5553 : ledger5553.rawTestPair ranks5553 2 6=true :=
  by decide +kernel

private theorem pair2_7_5553 : ledger5553.rawTestPair ranks5553 2 7=true :=
  by decide +kernel

private theorem pairs2_5553 : (List.finRange 8).all (ledger5553.rawTestPair ranks5553 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger5553.rawTestPair ranks5553 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_5553 pair2_4_5553 pair2_5_5553 pair2_6_5553 pair2_7_5553

private theorem pairs3_5553 : (List.finRange 8).all (ledger5553.rawTestPair ranks5553 3)=true :=
  by decide +kernel

private theorem pairs4_5553 : (List.finRange 8).all (ledger5553.rawTestPair ranks5553 4)=true :=
  by decide +kernel

private theorem pairs5_5553 : (List.finRange 8).all (ledger5553.rawTestPair ranks5553 5)=true :=
  by decide +kernel

private theorem pairs6_5553 : (List.finRange 8).all (ledger5553.rawTestPair ranks5553 6)=true :=
  by decide +kernel

private theorem pairs7_5553 : (List.finRange 8).all (ledger5553.rawTestPair ranks5553 7)=true :=
  by decide +kernel

private theorem tail_0_5553 : ledger5553.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_5553 : ledger5553.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_5553 : ledger5553.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_5553 : ledger5553.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_5553 : ledger5553.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_5553 : ledger5553.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_5553 : ledger5553.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_5553 : ledger5553.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_5553 : ledger5553.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_5553 : ledger5553.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_5553 : ledger5553.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_5553 : ledger5553.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_5553 : ledger5553.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_5553 : ledger5553.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_5553 : ledger5553.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_5553 : ledger5553.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader5553 : ledger5553.searchHeader ranks5553=true :=
  ledger5553.header_of_parts ranks5553 checkedSlots5553
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger5553.rawTestPair ranks5553 u)) pairs0_5553 pairs1_5553 pairs2_5553 pairs3_5553 pairs4_5553 pairs5_5553 pairs6_5553 pairs7_5553)
    (PriceSearch.PriceLedger.sixteen (p:=ledger5553.tailWindow) tail_0_5553 tail_1_5553 tail_2_5553 tail_3_5553 tail_4_5553 tail_5_5553 tail_6_5553 tail_7_5553 tail_8_5553 tail_9_5553 tail_10_5553 tail_11_5553 tail_12_5553 tail_13_5553 tail_14_5553 tail_15_5553)

theorem covered5553 : ledger5553.Certificate :=
  ledger5553.certificate_search ranks5553 checkedHeader5553 (by decide +kernel)

private theorem ordered_0_5563 : ledger5563.sortedSlot ranks5563 0=true :=
  by decide +kernel

private theorem ordered_1_5563 : ledger5563.sortedSlot ranks5563 1=true :=
  by decide +kernel

private theorem ordered_2_5563 : ledger5563.sortedSlot ranks5563 2=true :=
  by decide +kernel

private theorem ordered_3_5563 : ledger5563.sortedSlot ranks5563 3=true :=
  by decide +kernel

private theorem ordered_4_5563 : ledger5563.sortedSlot ranks5563 4=true :=
  by decide +kernel

private theorem ordered_5_5563 : ledger5563.sortedSlot ranks5563 5=true :=
  by decide +kernel

private theorem ordered_6_5563 : ledger5563.sortedSlot ranks5563 6=true :=
  by decide +kernel

private theorem ordered_7_5563 : ledger5563.sortedSlot ranks5563 7=true :=
  by decide +kernel

private theorem names_0_5563 : ledger5563.coveredSlot ranks5563 0=true :=
  by decide +kernel

private theorem names_1_5563 : ledger5563.coveredSlot ranks5563 1=true :=
  by decide +kernel

private theorem names_2_5563 : ledger5563.coveredSlot ranks5563 2=true :=
  by decide +kernel

private theorem names_3_5563 : ledger5563.coveredSlot ranks5563 3=true :=
  by decide +kernel

private theorem names_4_5563 : ledger5563.coveredSlot ranks5563 4=true :=
  by decide +kernel

private theorem names_5_5563 : ledger5563.coveredSlot ranks5563 5=true :=
  by decide +kernel

private theorem names_6_5563 : ledger5563.coveredSlot ranks5563 6=true :=
  by decide +kernel

private theorem names_7_5563 : ledger5563.coveredSlot ranks5563 7=true :=
  by decide +kernel

private theorem checkedSlots5563 : ledger5563.slotChecks ranks5563=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger5563.sortedSlot ranks5563 u && ledger5563.coveredSlot ranks5563 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_5563,names_0_5563⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_5563,names_1_5563⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_5563,names_2_5563⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_5563,names_3_5563⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_5563,names_4_5563⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_5563,names_5_5563⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_5563,names_6_5563⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_5563,names_7_5563⟩)

private theorem pair0_1_5563 : ledger5563.rawTestPair ranks5563 0 1=true :=
  by decide +kernel

private theorem pair0_2_5563 : ledger5563.rawTestPair ranks5563 0 2=true :=
  by decide +kernel

private theorem pair0_4_5563 : ledger5563.rawTestPair ranks5563 0 4=true :=
  by decide +kernel

private theorem pair0_5_5563 : ledger5563.rawTestPair ranks5563 0 5=true :=
  by decide +kernel

private theorem pair0_6_5563 : ledger5563.rawTestPair ranks5563 0 6=true :=
  by decide +kernel

private theorem pair0_7_5563 : ledger5563.rawTestPair ranks5563 0 7=true :=
  by decide +kernel

private theorem pairs0_5563 : (List.finRange 8).all (ledger5563.rawTestPair ranks5563 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger5563.rawTestPair ranks5563 0)
    (by decide +kernel) pair0_1_5563 pair0_2_5563 (by decide +kernel) pair0_4_5563 pair0_5_5563 pair0_6_5563 pair0_7_5563

private theorem pairs1_5563 : (List.finRange 8).all (ledger5563.rawTestPair ranks5563 1)=true :=
  by decide +kernel

private theorem pairs2_5563 : (List.finRange 8).all (ledger5563.rawTestPair ranks5563 2)=true :=
  by decide +kernel

private theorem pairs3_5563 : (List.finRange 8).all (ledger5563.rawTestPair ranks5563 3)=true :=
  by decide +kernel

private theorem pairs4_5563 : (List.finRange 8).all (ledger5563.rawTestPair ranks5563 4)=true :=
  by decide +kernel

private theorem pairs5_5563 : (List.finRange 8).all (ledger5563.rawTestPair ranks5563 5)=true :=
  by decide +kernel

private theorem pairs6_5563 : (List.finRange 8).all (ledger5563.rawTestPair ranks5563 6)=true :=
  by decide +kernel

private theorem pairs7_5563 : (List.finRange 8).all (ledger5563.rawTestPair ranks5563 7)=true :=
  by decide +kernel

private theorem tail_0_5563 : ledger5563.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_5563 : ledger5563.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_5563 : ledger5563.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_5563 : ledger5563.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_5563 : ledger5563.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_5563 : ledger5563.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_5563 : ledger5563.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_5563 : ledger5563.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_5563 : ledger5563.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_5563 : ledger5563.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_5563 : ledger5563.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_5563 : ledger5563.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_5563 : ledger5563.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_5563 : ledger5563.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_5563 : ledger5563.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_5563 : ledger5563.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader5563 : ledger5563.searchHeader ranks5563=true :=
  ledger5563.header_of_parts ranks5563 checkedSlots5563
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger5563.rawTestPair ranks5563 u)) pairs0_5563 pairs1_5563 pairs2_5563 pairs3_5563 pairs4_5563 pairs5_5563 pairs6_5563 pairs7_5563)
    (PriceSearch.PriceLedger.sixteen (p:=ledger5563.tailWindow) tail_0_5563 tail_1_5563 tail_2_5563 tail_3_5563 tail_4_5563 tail_5_5563 tail_6_5563 tail_7_5563 tail_8_5563 tail_9_5563 tail_10_5563 tail_11_5563 tail_12_5563 tail_13_5563 tail_14_5563 tail_15_5563)

theorem covered5563 : ledger5563.Certificate :=
  ledger5563.certificate_search ranks5563 checkedHeader5563 (by decide +kernel)

private theorem ordered_0_5264 : ledger5264.sortedSlot ranks5264 0=true :=
  by decide +kernel

private theorem ordered_1_5264 : ledger5264.sortedSlot ranks5264 1=true :=
  by decide +kernel

private theorem ordered_2_5264 : ledger5264.sortedSlot ranks5264 2=true :=
  by decide +kernel

private theorem ordered_3_5264 : ledger5264.sortedSlot ranks5264 3=true :=
  by decide +kernel

private theorem ordered_4_5264 : ledger5264.sortedSlot ranks5264 4=true :=
  by decide +kernel

private theorem ordered_5_5264 : ledger5264.sortedSlot ranks5264 5=true :=
  by decide +kernel

private theorem ordered_6_5264 : ledger5264.sortedSlot ranks5264 6=true :=
  by decide +kernel

private theorem ordered_7_5264 : ledger5264.sortedSlot ranks5264 7=true :=
  by decide +kernel

private theorem names_0_5264 : ledger5264.coveredSlot ranks5264 0=true :=
  by decide +kernel

private theorem names_1_5264 : ledger5264.coveredSlot ranks5264 1=true :=
  by decide +kernel

private theorem names_2_5264 : ledger5264.coveredSlot ranks5264 2=true :=
  by decide +kernel

private theorem names_3_5264 : ledger5264.coveredSlot ranks5264 3=true :=
  by decide +kernel

private theorem names_4_5264 : ledger5264.coveredSlot ranks5264 4=true :=
  by decide +kernel

private theorem names_5_5264 : ledger5264.coveredSlot ranks5264 5=true :=
  by decide +kernel

private theorem names_6_5264 : ledger5264.coveredSlot ranks5264 6=true :=
  by decide +kernel

private theorem names_7_5264 : ledger5264.coveredSlot ranks5264 7=true :=
  by decide +kernel

private theorem checkedSlots5264 : ledger5264.slotChecks ranks5264=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger5264.sortedSlot ranks5264 u && ledger5264.coveredSlot ranks5264 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_5264,names_0_5264⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_5264,names_1_5264⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_5264,names_2_5264⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_5264,names_3_5264⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_5264,names_4_5264⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_5264,names_5_5264⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_5264,names_6_5264⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_5264,names_7_5264⟩)

private theorem pair0_1_5264 : ledger5264.rawTestPair ranks5264 0 1=true :=
  by decide +kernel

private theorem pair0_2_5264 : ledger5264.rawTestPair ranks5264 0 2=true :=
  by decide +kernel

private theorem pair0_3_5264 : ledger5264.rawTestPair ranks5264 0 3=true :=
  by decide +kernel

private theorem pair0_4_5264 : ledger5264.rawTestPair ranks5264 0 4=true :=
  by decide +kernel

private theorem pair0_5_5264 : ledger5264.rawTestPair ranks5264 0 5=true :=
  by decide +kernel

private theorem pair0_6_5264 : ledger5264.rawTestPair ranks5264 0 6=true :=
  by decide +kernel

private theorem pair0_7_5264 : ledger5264.rawTestPair ranks5264 0 7=true :=
  by decide +kernel

private theorem pairs0_5264 : (List.finRange 8).all (ledger5264.rawTestPair ranks5264 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger5264.rawTestPair ranks5264 0)
    (by decide +kernel) pair0_1_5264 pair0_2_5264 pair0_3_5264 pair0_4_5264 pair0_5_5264 pair0_6_5264 pair0_7_5264

private theorem pairs1_5264 : (List.finRange 8).all (ledger5264.rawTestPair ranks5264 1)=true :=
  by decide +kernel

private theorem pairs2_5264 : (List.finRange 8).all (ledger5264.rawTestPair ranks5264 2)=true :=
  by decide +kernel

private theorem pairs3_5264 : (List.finRange 8).all (ledger5264.rawTestPair ranks5264 3)=true :=
  by decide +kernel

private theorem pairs4_5264 : (List.finRange 8).all (ledger5264.rawTestPair ranks5264 4)=true :=
  by decide +kernel

private theorem pairs5_5264 : (List.finRange 8).all (ledger5264.rawTestPair ranks5264 5)=true :=
  by decide +kernel

private theorem pairs6_5264 : (List.finRange 8).all (ledger5264.rawTestPair ranks5264 6)=true :=
  by decide +kernel

private theorem pairs7_5264 : (List.finRange 8).all (ledger5264.rawTestPair ranks5264 7)=true :=
  by decide +kernel

private theorem tail_0_5264 : ledger5264.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_5264 : ledger5264.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_5264 : ledger5264.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_5264 : ledger5264.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_5264 : ledger5264.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_5264 : ledger5264.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_5264 : ledger5264.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_5264 : ledger5264.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_5264 : ledger5264.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_5264 : ledger5264.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_5264 : ledger5264.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_5264 : ledger5264.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_5264 : ledger5264.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_5264 : ledger5264.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_5264 : ledger5264.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_5264 : ledger5264.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader5264 : ledger5264.searchHeader ranks5264=true :=
  ledger5264.header_of_parts ranks5264 checkedSlots5264
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger5264.rawTestPair ranks5264 u)) pairs0_5264 pairs1_5264 pairs2_5264 pairs3_5264 pairs4_5264 pairs5_5264 pairs6_5264 pairs7_5264)
    (PriceSearch.PriceLedger.sixteen (p:=ledger5264.tailWindow) tail_0_5264 tail_1_5264 tail_2_5264 tail_3_5264 tail_4_5264 tail_5_5264 tail_6_5264 tail_7_5264 tail_8_5264 tail_9_5264 tail_10_5264 tail_11_5264 tail_12_5264 tail_13_5264 tail_14_5264 tail_15_5264)

theorem covered5264 : ledger5264.Certificate :=
  ledger5264.certificate_search ranks5264 checkedHeader5264 (by decide +kernel)

private theorem ordered_0_5205 : ledger5205.sortedSlot ranks5205 0=true :=
  by decide +kernel

private theorem ordered_1_5205 : ledger5205.sortedSlot ranks5205 1=true :=
  by decide +kernel

private theorem ordered_2_5205 : ledger5205.sortedSlot ranks5205 2=true :=
  by decide +kernel

private theorem ordered_3_5205 : ledger5205.sortedSlot ranks5205 3=true :=
  by decide +kernel

private theorem ordered_4_5205 : ledger5205.sortedSlot ranks5205 4=true :=
  by decide +kernel

private theorem ordered_5_5205 : ledger5205.sortedSlot ranks5205 5=true :=
  by decide +kernel

private theorem ordered_6_5205 : ledger5205.sortedSlot ranks5205 6=true :=
  by decide +kernel

private theorem ordered_7_5205 : ledger5205.sortedSlot ranks5205 7=true :=
  by decide +kernel

private theorem names_0_5205 : ledger5205.coveredSlot ranks5205 0=true :=
  by decide +kernel

private theorem names_1_5205 : ledger5205.coveredSlot ranks5205 1=true :=
  by decide +kernel

private theorem names_2_5205 : ledger5205.coveredSlot ranks5205 2=true :=
  by decide +kernel

private theorem names_3_5205 : ledger5205.coveredSlot ranks5205 3=true :=
  by decide +kernel

private theorem names_4_5205 : ledger5205.coveredSlot ranks5205 4=true :=
  by decide +kernel

private theorem names_5_5205 : ledger5205.coveredSlot ranks5205 5=true :=
  by decide +kernel

private theorem names_6_5205 : ledger5205.coveredSlot ranks5205 6=true :=
  by decide +kernel

private theorem names_7_5205 : ledger5205.coveredSlot ranks5205 7=true :=
  by decide +kernel

private theorem checkedSlots5205 : ledger5205.slotChecks ranks5205=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger5205.sortedSlot ranks5205 u && ledger5205.coveredSlot ranks5205 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_5205,names_0_5205⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_5205,names_1_5205⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_5205,names_2_5205⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_5205,names_3_5205⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_5205,names_4_5205⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_5205,names_5_5205⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_5205,names_6_5205⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_5205,names_7_5205⟩)

private theorem pair0_1_5205 : ledger5205.rawTestPair ranks5205 0 1=true :=
  by decide +kernel

private theorem pair0_2_5205 : ledger5205.rawTestPair ranks5205 0 2=true :=
  by decide +kernel

private theorem pair0_4_5205 : ledger5205.rawTestPair ranks5205 0 4=true :=
  by decide +kernel

private theorem pair0_5_5205 : ledger5205.rawTestPair ranks5205 0 5=true :=
  by decide +kernel

private theorem pair0_6_5205 : ledger5205.rawTestPair ranks5205 0 6=true :=
  by decide +kernel

private theorem pair0_7_5205 : ledger5205.rawTestPair ranks5205 0 7=true :=
  by decide +kernel

private theorem pairs0_5205 : (List.finRange 8).all (ledger5205.rawTestPair ranks5205 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger5205.rawTestPair ranks5205 0)
    (by decide +kernel) pair0_1_5205 pair0_2_5205 (by decide +kernel) pair0_4_5205 pair0_5_5205 pair0_6_5205 pair0_7_5205

private theorem pairs1_5205 : (List.finRange 8).all (ledger5205.rawTestPair ranks5205 1)=true :=
  by decide +kernel

private theorem pairs2_5205 : (List.finRange 8).all (ledger5205.rawTestPair ranks5205 2)=true :=
  by decide +kernel

private theorem pairs3_5205 : (List.finRange 8).all (ledger5205.rawTestPair ranks5205 3)=true :=
  by decide +kernel

private theorem pairs4_5205 : (List.finRange 8).all (ledger5205.rawTestPair ranks5205 4)=true :=
  by decide +kernel

private theorem pairs5_5205 : (List.finRange 8).all (ledger5205.rawTestPair ranks5205 5)=true :=
  by decide +kernel

private theorem pairs6_5205 : (List.finRange 8).all (ledger5205.rawTestPair ranks5205 6)=true :=
  by decide +kernel

private theorem pairs7_5205 : (List.finRange 8).all (ledger5205.rawTestPair ranks5205 7)=true :=
  by decide +kernel

private theorem tail_0_5205 : ledger5205.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_5205 : ledger5205.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_5205 : ledger5205.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_5205 : ledger5205.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_5205 : ledger5205.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_5205 : ledger5205.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_5205 : ledger5205.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_5205 : ledger5205.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_5205 : ledger5205.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_5205 : ledger5205.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_5205 : ledger5205.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_5205 : ledger5205.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_5205 : ledger5205.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_5205 : ledger5205.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_5205 : ledger5205.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_5205 : ledger5205.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader5205 : ledger5205.searchHeader ranks5205=true :=
  ledger5205.header_of_parts ranks5205 checkedSlots5205
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger5205.rawTestPair ranks5205 u)) pairs0_5205 pairs1_5205 pairs2_5205 pairs3_5205 pairs4_5205 pairs5_5205 pairs6_5205 pairs7_5205)
    (PriceSearch.PriceLedger.sixteen (p:=ledger5205.tailWindow) tail_0_5205 tail_1_5205 tail_2_5205 tail_3_5205 tail_4_5205 tail_5_5205 tail_6_5205 tail_7_5205 tail_8_5205 tail_9_5205 tail_10_5205 tail_11_5205 tail_12_5205 tail_13_5205 tail_14_5205 tail_15_5205)

theorem covered5205 : ledger5205.Certificate :=
  ledger5205.certificate_search ranks5205 checkedHeader5205 (by decide +kernel)

private theorem ordered_0_5251 : ledger5251.sortedSlot ranks5251 0=true :=
  by decide +kernel

private theorem ordered_1_5251 : ledger5251.sortedSlot ranks5251 1=true :=
  by decide +kernel

private theorem ordered_2_5251 : ledger5251.sortedSlot ranks5251 2=true :=
  by decide +kernel

private theorem ordered_3_5251 : ledger5251.sortedSlot ranks5251 3=true :=
  by decide +kernel

private theorem ordered_4_5251 : ledger5251.sortedSlot ranks5251 4=true :=
  by decide +kernel

private theorem ordered_5_5251 : ledger5251.sortedSlot ranks5251 5=true :=
  by decide +kernel

private theorem ordered_6_5251 : ledger5251.sortedSlot ranks5251 6=true :=
  by decide +kernel

private theorem ordered_7_5251 : ledger5251.sortedSlot ranks5251 7=true :=
  by decide +kernel

private theorem names_0_5251 : ledger5251.coveredSlot ranks5251 0=true :=
  by decide +kernel

private theorem names_1_5251 : ledger5251.coveredSlot ranks5251 1=true :=
  by decide +kernel

private theorem names_2_5251 : ledger5251.coveredSlot ranks5251 2=true :=
  by decide +kernel

private theorem names_3_5251 : ledger5251.coveredSlot ranks5251 3=true :=
  by decide +kernel

private theorem names_4_5251 : ledger5251.coveredSlot ranks5251 4=true :=
  by decide +kernel

private theorem names_5_5251 : ledger5251.coveredSlot ranks5251 5=true :=
  by decide +kernel

private theorem names_6_5251 : ledger5251.coveredSlot ranks5251 6=true :=
  by decide +kernel

private theorem names_7_5251 : ledger5251.coveredSlot ranks5251 7=true :=
  by decide +kernel

private theorem checkedSlots5251 : ledger5251.slotChecks ranks5251=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger5251.sortedSlot ranks5251 u && ledger5251.coveredSlot ranks5251 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_5251,names_0_5251⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_5251,names_1_5251⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_5251,names_2_5251⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_5251,names_3_5251⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_5251,names_4_5251⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_5251,names_5_5251⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_5251,names_6_5251⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_5251,names_7_5251⟩)

private theorem pair0_1_5251 : ledger5251.rawTestPair ranks5251 0 1=true :=
  by decide +kernel

private theorem pair0_2_5251 : ledger5251.rawTestPair ranks5251 0 2=true :=
  by decide +kernel

private theorem pair0_4_5251 : ledger5251.rawTestPair ranks5251 0 4=true :=
  by decide +kernel

private theorem pair0_5_5251 : ledger5251.rawTestPair ranks5251 0 5=true :=
  by decide +kernel

private theorem pair0_6_5251 : ledger5251.rawTestPair ranks5251 0 6=true :=
  by decide +kernel

private theorem pair0_7_5251 : ledger5251.rawTestPair ranks5251 0 7=true :=
  by decide +kernel

private theorem pairs0_5251 : (List.finRange 8).all (ledger5251.rawTestPair ranks5251 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger5251.rawTestPair ranks5251 0)
    (by decide +kernel) pair0_1_5251 pair0_2_5251 (by decide +kernel) pair0_4_5251 pair0_5_5251 pair0_6_5251 pair0_7_5251

private theorem pairs1_5251 : (List.finRange 8).all (ledger5251.rawTestPair ranks5251 1)=true :=
  by decide +kernel

private theorem pairs2_5251 : (List.finRange 8).all (ledger5251.rawTestPair ranks5251 2)=true :=
  by decide +kernel

private theorem pairs3_5251 : (List.finRange 8).all (ledger5251.rawTestPair ranks5251 3)=true :=
  by decide +kernel

private theorem pairs4_5251 : (List.finRange 8).all (ledger5251.rawTestPair ranks5251 4)=true :=
  by decide +kernel

private theorem pairs5_5251 : (List.finRange 8).all (ledger5251.rawTestPair ranks5251 5)=true :=
  by decide +kernel

private theorem pairs6_5251 : (List.finRange 8).all (ledger5251.rawTestPair ranks5251 6)=true :=
  by decide +kernel

private theorem pairs7_5251 : (List.finRange 8).all (ledger5251.rawTestPair ranks5251 7)=true :=
  by decide +kernel

private theorem tail_0_5251 : ledger5251.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_5251 : ledger5251.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_5251 : ledger5251.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_5251 : ledger5251.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_5251 : ledger5251.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_5251 : ledger5251.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_5251 : ledger5251.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_5251 : ledger5251.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_5251 : ledger5251.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_5251 : ledger5251.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_5251 : ledger5251.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_5251 : ledger5251.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_5251 : ledger5251.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_5251 : ledger5251.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_5251 : ledger5251.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_5251 : ledger5251.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader5251 : ledger5251.searchHeader ranks5251=true :=
  ledger5251.header_of_parts ranks5251 checkedSlots5251
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger5251.rawTestPair ranks5251 u)) pairs0_5251 pairs1_5251 pairs2_5251 pairs3_5251 pairs4_5251 pairs5_5251 pairs6_5251 pairs7_5251)
    (PriceSearch.PriceLedger.sixteen (p:=ledger5251.tailWindow) tail_0_5251 tail_1_5251 tail_2_5251 tail_3_5251 tail_4_5251 tail_5_5251 tail_6_5251 tail_7_5251 tail_8_5251 tail_9_5251 tail_10_5251 tail_11_5251 tail_12_5251 tail_13_5251 tail_14_5251 tail_15_5251)

private def state5251_0000 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(2,1,2)],[0,1,4,5,6,7],491814912⟩

private theorem verified5251_0000 : state5251_0000.Tested ledger5251 ranks5251 :=
  by decide +kernel

private def state5251_0001 : PriceSearch.SearchPosition := ledger5251.rootPosition

private def saved5251_0001 : PriceSearch.Saved ledger5251 ranks5251 :=
  PriceSearch.Saved.insert state5251_0000 verified5251_0000 (
    PriceSearch.Saved.empty ledger5251 ranks5251)

private theorem verified5251_0001 : state5251_0001.Tested ledger5251 ranks5251 :=
  saved5251_0001.completes state5251_0001 (by decide +kernel)

theorem covered5251 : ledger5251.Certificate :=
  ledger5251.certificate_search ranks5251 checkedHeader5251 verified5251_0001

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_4881 : ledger4881.sortedSlot ranks4881 0=true :=
  by decide +kernel

private theorem ordered_1_4881 : ledger4881.sortedSlot ranks4881 1=true :=
  by decide +kernel

private theorem ordered_2_4881 : ledger4881.sortedSlot ranks4881 2=true :=
  by decide +kernel

private theorem ordered_3_4881 : ledger4881.sortedSlot ranks4881 3=true :=
  by decide +kernel

private theorem ordered_4_4881 : ledger4881.sortedSlot ranks4881 4=true :=
  by decide +kernel

private theorem ordered_5_4881 : ledger4881.sortedSlot ranks4881 5=true :=
  by decide +kernel

private theorem ordered_6_4881 : ledger4881.sortedSlot ranks4881 6=true :=
  by decide +kernel

private theorem ordered_7_4881 : ledger4881.sortedSlot ranks4881 7=true :=
  by decide +kernel

private theorem names_0_4881 : ledger4881.coveredSlot ranks4881 0=true :=
  by decide +kernel

private theorem names_1_4881 : ledger4881.coveredSlot ranks4881 1=true :=
  by decide +kernel

private theorem names_2_4881 : ledger4881.coveredSlot ranks4881 2=true :=
  by decide +kernel

private theorem names_3_4881 : ledger4881.coveredSlot ranks4881 3=true :=
  by decide +kernel

private theorem names_4_4881 : ledger4881.coveredSlot ranks4881 4=true :=
  by decide +kernel

private theorem names_5_4881 : ledger4881.coveredSlot ranks4881 5=true :=
  by decide +kernel

private theorem names_6_4881 : ledger4881.coveredSlot ranks4881 6=true :=
  by decide +kernel

private theorem names_7_4881 : ledger4881.coveredSlot ranks4881 7=true :=
  by decide +kernel

private theorem checkedSlots4881 : ledger4881.slotChecks ranks4881=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger4881.sortedSlot ranks4881 u && ledger4881.coveredSlot ranks4881 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_4881,names_0_4881⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_4881,names_1_4881⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_4881,names_2_4881⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_4881,names_3_4881⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_4881,names_4_4881⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_4881,names_5_4881⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_4881,names_6_4881⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_4881,names_7_4881⟩)

theorem covered4881 : ledger4881.Certificate :=
  ledger4881.certificate_fixed ranks4881 checkedSlots4881 (by decide +kernel)

private theorem ordered_0_4888 : ledger4888.sortedSlot ranks4888 0=true :=
  by decide +kernel

private theorem ordered_1_4888 : ledger4888.sortedSlot ranks4888 1=true :=
  by decide +kernel

private theorem ordered_2_4888 : ledger4888.sortedSlot ranks4888 2=true :=
  by decide +kernel

private theorem ordered_3_4888 : ledger4888.sortedSlot ranks4888 3=true :=
  by decide +kernel

private theorem ordered_4_4888 : ledger4888.sortedSlot ranks4888 4=true :=
  by decide +kernel

private theorem ordered_5_4888 : ledger4888.sortedSlot ranks4888 5=true :=
  by decide +kernel

private theorem ordered_6_4888 : ledger4888.sortedSlot ranks4888 6=true :=
  by decide +kernel

private theorem ordered_7_4888 : ledger4888.sortedSlot ranks4888 7=true :=
  by decide +kernel

private theorem names_0_4888 : ledger4888.coveredSlot ranks4888 0=true :=
  by decide +kernel

private theorem names_1_4888 : ledger4888.coveredSlot ranks4888 1=true :=
  by decide +kernel

private theorem names_2_4888 : ledger4888.coveredSlot ranks4888 2=true :=
  by decide +kernel

private theorem names_3_4888 : ledger4888.coveredSlot ranks4888 3=true :=
  by decide +kernel

private theorem names_4_4888 : ledger4888.coveredSlot ranks4888 4=true :=
  by decide +kernel

private theorem names_5_4888 : ledger4888.coveredSlot ranks4888 5=true :=
  by decide +kernel

private theorem names_6_4888 : ledger4888.coveredSlot ranks4888 6=true :=
  by decide +kernel

private theorem names_7_4888 : ledger4888.coveredSlot ranks4888 7=true :=
  by decide +kernel

private theorem checkedSlots4888 : ledger4888.slotChecks ranks4888=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger4888.sortedSlot ranks4888 u && ledger4888.coveredSlot ranks4888 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_4888,names_0_4888⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_4888,names_1_4888⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_4888,names_2_4888⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_4888,names_3_4888⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_4888,names_4_4888⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_4888,names_5_4888⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_4888,names_6_4888⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_4888,names_7_4888⟩)

theorem covered4888 : ledger4888.Certificate :=
  ledger4888.certificate_fixed ranks4888 checkedSlots4888 (by decide +kernel)

private theorem ordered_0_5039 : ledger5039.sortedSlot ranks5039 0=true :=
  by decide +kernel

private theorem ordered_1_5039 : ledger5039.sortedSlot ranks5039 1=true :=
  by decide +kernel

private theorem ordered_2_5039 : ledger5039.sortedSlot ranks5039 2=true :=
  by decide +kernel

private theorem ordered_3_5039 : ledger5039.sortedSlot ranks5039 3=true :=
  by decide +kernel

private theorem ordered_4_5039 : ledger5039.sortedSlot ranks5039 4=true :=
  by decide +kernel

private theorem ordered_5_5039 : ledger5039.sortedSlot ranks5039 5=true :=
  by decide +kernel

private theorem ordered_6_5039 : ledger5039.sortedSlot ranks5039 6=true :=
  by decide +kernel

private theorem ordered_7_5039 : ledger5039.sortedSlot ranks5039 7=true :=
  by decide +kernel

private theorem names_0_5039 : ledger5039.coveredSlot ranks5039 0=true :=
  by decide +kernel

private theorem names_1_5039 : ledger5039.coveredSlot ranks5039 1=true :=
  by decide +kernel

private theorem names_2_5039 : ledger5039.coveredSlot ranks5039 2=true :=
  by decide +kernel

private theorem names_3_5039 : ledger5039.coveredSlot ranks5039 3=true :=
  by decide +kernel

private theorem names_4_5039 : ledger5039.coveredSlot ranks5039 4=true :=
  by decide +kernel

private theorem names_5_5039 : ledger5039.coveredSlot ranks5039 5=true :=
  by decide +kernel

private theorem names_6_5039 : ledger5039.coveredSlot ranks5039 6=true :=
  by decide +kernel

private theorem names_7_5039 : ledger5039.coveredSlot ranks5039 7=true :=
  by decide +kernel

private theorem checkedSlots5039 : ledger5039.slotChecks ranks5039=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger5039.sortedSlot ranks5039 u && ledger5039.coveredSlot ranks5039 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_5039,names_0_5039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_5039,names_1_5039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_5039,names_2_5039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_5039,names_3_5039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_5039,names_4_5039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_5039,names_5_5039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_5039,names_6_5039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_5039,names_7_5039⟩)

theorem covered5039 : ledger5039.Certificate :=
  ledger5039.certificate_fixed ranks5039 checkedSlots5039 (by decide +kernel)

private theorem ordered_0_5256 : ledger5256.sortedSlot ranks5256 0=true :=
  by decide +kernel

private theorem ordered_1_5256 : ledger5256.sortedSlot ranks5256 1=true :=
  by decide +kernel

private theorem ordered_2_5256 : ledger5256.sortedSlot ranks5256 2=true :=
  by decide +kernel

private theorem ordered_3_5256 : ledger5256.sortedSlot ranks5256 3=true :=
  by decide +kernel

private theorem ordered_4_5256 : ledger5256.sortedSlot ranks5256 4=true :=
  by decide +kernel

private theorem ordered_5_5256 : ledger5256.sortedSlot ranks5256 5=true :=
  by decide +kernel

private theorem ordered_6_5256 : ledger5256.sortedSlot ranks5256 6=true :=
  by decide +kernel

private theorem ordered_7_5256 : ledger5256.sortedSlot ranks5256 7=true :=
  by decide +kernel

private theorem names_0_5256 : ledger5256.coveredSlot ranks5256 0=true :=
  by decide +kernel

private theorem names_1_5256 : ledger5256.coveredSlot ranks5256 1=true :=
  by decide +kernel

private theorem names_2_5256 : ledger5256.coveredSlot ranks5256 2=true :=
  by decide +kernel

private theorem names_3_5256 : ledger5256.coveredSlot ranks5256 3=true :=
  by decide +kernel

private theorem names_4_5256 : ledger5256.coveredSlot ranks5256 4=true :=
  by decide +kernel

private theorem names_5_5256 : ledger5256.coveredSlot ranks5256 5=true :=
  by decide +kernel

private theorem names_6_5256 : ledger5256.coveredSlot ranks5256 6=true :=
  by decide +kernel

private theorem names_7_5256 : ledger5256.coveredSlot ranks5256 7=true :=
  by decide +kernel

private theorem checkedSlots5256 : ledger5256.slotChecks ranks5256=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger5256.sortedSlot ranks5256 u && ledger5256.coveredSlot ranks5256 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_5256,names_0_5256⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_5256,names_1_5256⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_5256,names_2_5256⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_5256,names_3_5256⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_5256,names_4_5256⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_5256,names_5_5256⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_5256,names_6_5256⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_5256,names_7_5256⟩)

theorem covered5256 : ledger5256.Certificate :=
  ledger5256.certificate_fixed ranks5256 checkedSlots5256 (by decide +kernel)

private theorem ordered_0_5258 : ledger5258.sortedSlot ranks5258 0=true :=
  by decide +kernel

private theorem ordered_1_5258 : ledger5258.sortedSlot ranks5258 1=true :=
  by decide +kernel

private theorem ordered_2_5258 : ledger5258.sortedSlot ranks5258 2=true :=
  by decide +kernel

private theorem ordered_3_5258 : ledger5258.sortedSlot ranks5258 3=true :=
  by decide +kernel

private theorem ordered_4_5258 : ledger5258.sortedSlot ranks5258 4=true :=
  by decide +kernel

private theorem ordered_5_5258 : ledger5258.sortedSlot ranks5258 5=true :=
  by decide +kernel

private theorem ordered_6_5258 : ledger5258.sortedSlot ranks5258 6=true :=
  by decide +kernel

private theorem ordered_7_5258 : ledger5258.sortedSlot ranks5258 7=true :=
  by decide +kernel

private theorem names_0_5258 : ledger5258.coveredSlot ranks5258 0=true :=
  by decide +kernel

private theorem names_1_5258 : ledger5258.coveredSlot ranks5258 1=true :=
  by decide +kernel

private theorem names_2_5258 : ledger5258.coveredSlot ranks5258 2=true :=
  by decide +kernel

private theorem names_3_5258 : ledger5258.coveredSlot ranks5258 3=true :=
  by decide +kernel

private theorem names_4_5258 : ledger5258.coveredSlot ranks5258 4=true :=
  by decide +kernel

private theorem names_5_5258 : ledger5258.coveredSlot ranks5258 5=true :=
  by decide +kernel

private theorem names_6_5258 : ledger5258.coveredSlot ranks5258 6=true :=
  by decide +kernel

private theorem names_7_5258 : ledger5258.coveredSlot ranks5258 7=true :=
  by decide +kernel

private theorem checkedSlots5258 : ledger5258.slotChecks ranks5258=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger5258.sortedSlot ranks5258 u && ledger5258.coveredSlot ranks5258 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_5258,names_0_5258⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_5258,names_1_5258⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_5258,names_2_5258⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_5258,names_3_5258⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_5258,names_4_5258⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_5258,names_5_5258⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_5258,names_6_5258⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_5258,names_7_5258⟩)

theorem covered5258 : ledger5258.Certificate :=
  ledger5258.certificate_fixed ranks5258 checkedSlots5258 (by decide +kernel)

private theorem ordered_0_4878 : ledger4878.sortedSlot ranks4878 0=true :=
  by decide +kernel

private theorem ordered_1_4878 : ledger4878.sortedSlot ranks4878 1=true :=
  by decide +kernel

private theorem ordered_2_4878 : ledger4878.sortedSlot ranks4878 2=true :=
  by decide +kernel

private theorem ordered_3_4878 : ledger4878.sortedSlot ranks4878 3=true :=
  by decide +kernel

private theorem ordered_4_4878 : ledger4878.sortedSlot ranks4878 4=true :=
  by decide +kernel

private theorem ordered_5_4878 : ledger4878.sortedSlot ranks4878 5=true :=
  by decide +kernel

private theorem ordered_6_4878 : ledger4878.sortedSlot ranks4878 6=true :=
  by decide +kernel

private theorem ordered_7_4878 : ledger4878.sortedSlot ranks4878 7=true :=
  by decide +kernel

private theorem names_0_4878 : ledger4878.coveredSlot ranks4878 0=true :=
  by decide +kernel

private theorem names_1_4878 : ledger4878.coveredSlot ranks4878 1=true :=
  by decide +kernel

private theorem names_2_4878 : ledger4878.coveredSlot ranks4878 2=true :=
  by decide +kernel

private theorem names_3_4878 : ledger4878.coveredSlot ranks4878 3=true :=
  by decide +kernel

private theorem names_4_4878 : ledger4878.coveredSlot ranks4878 4=true :=
  by decide +kernel

private theorem names_5_4878 : ledger4878.coveredSlot ranks4878 5=true :=
  by decide +kernel

private theorem names_6_4878 : ledger4878.coveredSlot ranks4878 6=true :=
  by decide +kernel

private theorem names_7_4878 : ledger4878.coveredSlot ranks4878 7=true :=
  by decide +kernel

private theorem checkedSlots4878 : ledger4878.slotChecks ranks4878=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger4878.sortedSlot ranks4878 u && ledger4878.coveredSlot ranks4878 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_4878,names_0_4878⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_4878,names_1_4878⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_4878,names_2_4878⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_4878,names_3_4878⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_4878,names_4_4878⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_4878,names_5_4878⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_4878,names_6_4878⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_4878,names_7_4878⟩)

theorem covered4878 : ledger4878.Certificate :=
  ledger4878.certificate_fixed ranks4878 checkedSlots4878 (by decide +kernel)

private theorem ordered_0_4895 : ledger4895.sortedSlot ranks4895 0=true :=
  by decide +kernel

private theorem ordered_1_4895 : ledger4895.sortedSlot ranks4895 1=true :=
  by decide +kernel

private theorem ordered_2_4895 : ledger4895.sortedSlot ranks4895 2=true :=
  by decide +kernel

private theorem ordered_3_4895 : ledger4895.sortedSlot ranks4895 3=true :=
  by decide +kernel

private theorem ordered_4_4895 : ledger4895.sortedSlot ranks4895 4=true :=
  by decide +kernel

private theorem ordered_5_4895 : ledger4895.sortedSlot ranks4895 5=true :=
  by decide +kernel

private theorem ordered_6_4895 : ledger4895.sortedSlot ranks4895 6=true :=
  by decide +kernel

private theorem ordered_7_4895 : ledger4895.sortedSlot ranks4895 7=true :=
  by decide +kernel

private theorem names_0_4895 : ledger4895.coveredSlot ranks4895 0=true :=
  by decide +kernel

private theorem names_1_4895 : ledger4895.coveredSlot ranks4895 1=true :=
  by decide +kernel

private theorem names_2_4895 : ledger4895.coveredSlot ranks4895 2=true :=
  by decide +kernel

private theorem names_3_4895 : ledger4895.coveredSlot ranks4895 3=true :=
  by decide +kernel

private theorem names_4_4895 : ledger4895.coveredSlot ranks4895 4=true :=
  by decide +kernel

private theorem names_5_4895 : ledger4895.coveredSlot ranks4895 5=true :=
  by decide +kernel

private theorem names_6_4895 : ledger4895.coveredSlot ranks4895 6=true :=
  by decide +kernel

private theorem names_7_4895 : ledger4895.coveredSlot ranks4895 7=true :=
  by decide +kernel

private theorem checkedSlots4895 : ledger4895.slotChecks ranks4895=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger4895.sortedSlot ranks4895 u && ledger4895.coveredSlot ranks4895 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_4895,names_0_4895⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_4895,names_1_4895⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_4895,names_2_4895⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_4895,names_3_4895⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_4895,names_4_4895⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_4895,names_5_4895⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_4895,names_6_4895⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_4895,names_7_4895⟩)

theorem covered4895 : ledger4895.Certificate :=
  ledger4895.certificate_fixed ranks4895 checkedSlots4895 (by decide +kernel)

private theorem ordered_0_5185 : ledger5185.sortedSlot ranks5185 0=true :=
  by decide +kernel

private theorem ordered_1_5185 : ledger5185.sortedSlot ranks5185 1=true :=
  by decide +kernel

private theorem ordered_2_5185 : ledger5185.sortedSlot ranks5185 2=true :=
  by decide +kernel

private theorem ordered_3_5185 : ledger5185.sortedSlot ranks5185 3=true :=
  by decide +kernel

private theorem ordered_4_5185 : ledger5185.sortedSlot ranks5185 4=true :=
  by decide +kernel

private theorem ordered_5_5185 : ledger5185.sortedSlot ranks5185 5=true :=
  by decide +kernel

private theorem ordered_6_5185 : ledger5185.sortedSlot ranks5185 6=true :=
  by decide +kernel

private theorem ordered_7_5185 : ledger5185.sortedSlot ranks5185 7=true :=
  by decide +kernel

private theorem names_0_5185 : ledger5185.coveredSlot ranks5185 0=true :=
  by decide +kernel

private theorem names_1_5185 : ledger5185.coveredSlot ranks5185 1=true :=
  by decide +kernel

private theorem names_2_5185 : ledger5185.coveredSlot ranks5185 2=true :=
  by decide +kernel

private theorem names_3_5185 : ledger5185.coveredSlot ranks5185 3=true :=
  by decide +kernel

private theorem names_4_5185 : ledger5185.coveredSlot ranks5185 4=true :=
  by decide +kernel

private theorem names_5_5185 : ledger5185.coveredSlot ranks5185 5=true :=
  by decide +kernel

private theorem names_6_5185 : ledger5185.coveredSlot ranks5185 6=true :=
  by decide +kernel

private theorem names_7_5185 : ledger5185.coveredSlot ranks5185 7=true :=
  by decide +kernel

private theorem checkedSlots5185 : ledger5185.slotChecks ranks5185=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger5185.sortedSlot ranks5185 u && ledger5185.coveredSlot ranks5185 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_5185,names_0_5185⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_5185,names_1_5185⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_5185,names_2_5185⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_5185,names_3_5185⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_5185,names_4_5185⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_5185,names_5_5185⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_5185,names_6_5185⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_5185,names_7_5185⟩)

theorem covered5185 : ledger5185.Certificate :=
  ledger5185.certificate_fixed ranks5185 checkedSlots5185 (by decide +kernel)

private theorem ordered_0_5266 : ledger5266.sortedSlot ranks5266 0=true :=
  by decide +kernel

private theorem ordered_1_5266 : ledger5266.sortedSlot ranks5266 1=true :=
  by decide +kernel

private theorem ordered_2_5266 : ledger5266.sortedSlot ranks5266 2=true :=
  by decide +kernel

private theorem ordered_3_5266 : ledger5266.sortedSlot ranks5266 3=true :=
  by decide +kernel

private theorem ordered_4_5266 : ledger5266.sortedSlot ranks5266 4=true :=
  by decide +kernel

private theorem ordered_5_5266 : ledger5266.sortedSlot ranks5266 5=true :=
  by decide +kernel

private theorem ordered_6_5266 : ledger5266.sortedSlot ranks5266 6=true :=
  by decide +kernel

private theorem ordered_7_5266 : ledger5266.sortedSlot ranks5266 7=true :=
  by decide +kernel

private theorem names_0_5266 : ledger5266.coveredSlot ranks5266 0=true :=
  by decide +kernel

private theorem names_1_5266 : ledger5266.coveredSlot ranks5266 1=true :=
  by decide +kernel

private theorem names_2_5266 : ledger5266.coveredSlot ranks5266 2=true :=
  by decide +kernel

private theorem names_3_5266 : ledger5266.coveredSlot ranks5266 3=true :=
  by decide +kernel

private theorem names_4_5266 : ledger5266.coveredSlot ranks5266 4=true :=
  by decide +kernel

private theorem names_5_5266 : ledger5266.coveredSlot ranks5266 5=true :=
  by decide +kernel

private theorem names_6_5266 : ledger5266.coveredSlot ranks5266 6=true :=
  by decide +kernel

private theorem names_7_5266 : ledger5266.coveredSlot ranks5266 7=true :=
  by decide +kernel

private theorem checkedSlots5266 : ledger5266.slotChecks ranks5266=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger5266.sortedSlot ranks5266 u && ledger5266.coveredSlot ranks5266 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_5266,names_0_5266⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_5266,names_1_5266⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_5266,names_2_5266⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_5266,names_3_5266⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_5266,names_4_5266⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_5266,names_5_5266⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_5266,names_6_5266⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_5266,names_7_5266⟩)

theorem covered5266 : ledger5266.Certificate :=
  ledger5266.certificate_fixed ranks5266 checkedSlots5266 (by decide +kernel)

private theorem ordered_0_5551 : ledger5551.sortedSlot ranks5551 0=true :=
  by decide +kernel

private theorem ordered_1_5551 : ledger5551.sortedSlot ranks5551 1=true :=
  by decide +kernel

private theorem ordered_2_5551 : ledger5551.sortedSlot ranks5551 2=true :=
  by decide +kernel

private theorem ordered_3_5551 : ledger5551.sortedSlot ranks5551 3=true :=
  by decide +kernel

private theorem ordered_4_5551 : ledger5551.sortedSlot ranks5551 4=true :=
  by decide +kernel

private theorem ordered_5_5551 : ledger5551.sortedSlot ranks5551 5=true :=
  by decide +kernel

private theorem ordered_6_5551 : ledger5551.sortedSlot ranks5551 6=true :=
  by decide +kernel

private theorem ordered_7_5551 : ledger5551.sortedSlot ranks5551 7=true :=
  by decide +kernel

private theorem names_0_5551 : ledger5551.coveredSlot ranks5551 0=true :=
  by decide +kernel

private theorem names_1_5551 : ledger5551.coveredSlot ranks5551 1=true :=
  by decide +kernel

private theorem names_2_5551 : ledger5551.coveredSlot ranks5551 2=true :=
  by decide +kernel

private theorem names_3_5551 : ledger5551.coveredSlot ranks5551 3=true :=
  by decide +kernel

private theorem names_4_5551 : ledger5551.coveredSlot ranks5551 4=true :=
  by decide +kernel

private theorem names_5_5551 : ledger5551.coveredSlot ranks5551 5=true :=
  by decide +kernel

private theorem names_6_5551 : ledger5551.coveredSlot ranks5551 6=true :=
  by decide +kernel

private theorem names_7_5551 : ledger5551.coveredSlot ranks5551 7=true :=
  by decide +kernel

private theorem checkedSlots5551 : ledger5551.slotChecks ranks5551=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger5551.sortedSlot ranks5551 u && ledger5551.coveredSlot ranks5551 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_5551,names_0_5551⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_5551,names_1_5551⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_5551,names_2_5551⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_5551,names_3_5551⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_5551,names_4_5551⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_5551,names_5_5551⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_5551,names_6_5551⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_5551,names_7_5551⟩)

theorem covered5551 : ledger5551.Certificate :=
  ledger5551.certificate_fixed ranks5551 checkedSlots5551 (by decide +kernel)

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_6771 : ledger6771.sortedSlot ranks6771 0=true :=
  by decide +kernel

private theorem ordered_1_6771 : ledger6771.sortedSlot ranks6771 1=true :=
  by decide +kernel

private theorem ordered_2_6771 : ledger6771.sortedSlot ranks6771 2=true :=
  by decide +kernel

private theorem ordered_3_6771 : ledger6771.sortedSlot ranks6771 3=true :=
  by decide +kernel

private theorem ordered_4_6771 : ledger6771.sortedSlot ranks6771 4=true :=
  by decide +kernel

private theorem ordered_5_6771 : ledger6771.sortedSlot ranks6771 5=true :=
  by decide +kernel

private theorem ordered_6_6771 : ledger6771.sortedSlot ranks6771 6=true :=
  by decide +kernel

private theorem ordered_7_6771 : ledger6771.sortedSlot ranks6771 7=true :=
  by decide +kernel

private theorem names_0_6771 : ledger6771.coveredSlot ranks6771 0=true :=
  by decide +kernel

private theorem names_1_6771 : ledger6771.coveredSlot ranks6771 1=true :=
  by decide +kernel

private theorem names_2_6771 : ledger6771.coveredSlot ranks6771 2=true :=
  by decide +kernel

private theorem names_3_6771 : ledger6771.coveredSlot ranks6771 3=true :=
  by decide +kernel

private theorem names_4_6771 : ledger6771.coveredSlot ranks6771 4=true :=
  by decide +kernel

private theorem names_5_6771 : ledger6771.coveredSlot ranks6771 5=true :=
  by decide +kernel

private theorem names_6_6771 : ledger6771.coveredSlot ranks6771 6=true :=
  by decide +kernel

private theorem names_7_6771 : ledger6771.coveredSlot ranks6771 7=true :=
  by decide +kernel

private theorem checkedSlots6771 : ledger6771.slotChecks ranks6771=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger6771.sortedSlot ranks6771 u && ledger6771.coveredSlot ranks6771 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_6771,names_0_6771⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_6771,names_1_6771⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_6771,names_2_6771⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_6771,names_3_6771⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_6771,names_4_6771⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_6771,names_5_6771⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_6771,names_6_6771⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_6771,names_7_6771⟩)

private theorem pair0_1_6771 : ledger6771.rawTestPair ranks6771 0 1=true :=
  by decide +kernel

private theorem pair0_2_6771 : ledger6771.rawTestPair ranks6771 0 2=true :=
  by decide +kernel

private theorem pair0_3_6771 : ledger6771.rawTestPair ranks6771 0 3=true :=
  by decide +kernel

private theorem pair0_4_6771 : ledger6771.rawTestPair ranks6771 0 4=true :=
  by decide +kernel

private theorem pair0_5_6771 : ledger6771.rawTestPair ranks6771 0 5=true :=
  by decide +kernel

private theorem pair0_6_6771 : ledger6771.rawTestPair ranks6771 0 6=true :=
  by decide +kernel

private theorem pair0_7_6771 : ledger6771.rawTestPair ranks6771 0 7=true :=
  by decide +kernel

private theorem pairs0_6771 : (List.finRange 8).all (ledger6771.rawTestPair ranks6771 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger6771.rawTestPair ranks6771 0)
    (by decide +kernel) pair0_1_6771 pair0_2_6771 pair0_3_6771 pair0_4_6771 pair0_5_6771 pair0_6_6771 pair0_7_6771

private theorem pairs1_6771 : (List.finRange 8).all (ledger6771.rawTestPair ranks6771 1)=true :=
  by decide +kernel

private theorem pairs2_6771 : (List.finRange 8).all (ledger6771.rawTestPair ranks6771 2)=true :=
  by decide +kernel

private theorem pairs3_6771 : (List.finRange 8).all (ledger6771.rawTestPair ranks6771 3)=true :=
  by decide +kernel

private theorem pairs4_6771 : (List.finRange 8).all (ledger6771.rawTestPair ranks6771 4)=true :=
  by decide +kernel

private theorem pairs5_6771 : (List.finRange 8).all (ledger6771.rawTestPair ranks6771 5)=true :=
  by decide +kernel

private theorem pairs6_6771 : (List.finRange 8).all (ledger6771.rawTestPair ranks6771 6)=true :=
  by decide +kernel

private theorem pairs7_6771 : (List.finRange 8).all (ledger6771.rawTestPair ranks6771 7)=true :=
  by decide +kernel

private theorem tail_0_6771 : ledger6771.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_6771 : ledger6771.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_6771 : ledger6771.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_6771 : ledger6771.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_6771 : ledger6771.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_6771 : ledger6771.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_6771 : ledger6771.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_6771 : ledger6771.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_6771 : ledger6771.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_6771 : ledger6771.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_6771 : ledger6771.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_6771 : ledger6771.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_6771 : ledger6771.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_6771 : ledger6771.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_6771 : ledger6771.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_6771 : ledger6771.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader6771 : ledger6771.searchHeader ranks6771=true :=
  ledger6771.header_of_parts ranks6771 checkedSlots6771
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger6771.rawTestPair ranks6771 u)) pairs0_6771 pairs1_6771 pairs2_6771 pairs3_6771 pairs4_6771 pairs5_6771 pairs6_6771 pairs7_6771)
    (PriceSearch.PriceLedger.sixteen (p:=ledger6771.tailWindow) tail_0_6771 tail_1_6771 tail_2_6771 tail_3_6771 tail_4_6771 tail_5_6771 tail_6_6771 tail_7_6771 tail_8_6771 tail_9_6771 tail_10_6771 tail_11_6771 tail_12_6771 tail_13_6771 tail_14_6771 tail_15_6771)

theorem covered6771 : ledger6771.Certificate :=
  ledger6771.certificate_search ranks6771 checkedHeader6771 (by decide +kernel)

private theorem ordered_0_6934 : ledger6934.sortedSlot ranks6934 0=true :=
  by decide +kernel

private theorem ordered_1_6934 : ledger6934.sortedSlot ranks6934 1=true :=
  by decide +kernel

private theorem ordered_2_6934 : ledger6934.sortedSlot ranks6934 2=true :=
  by decide +kernel

private theorem ordered_3_6934 : ledger6934.sortedSlot ranks6934 3=true :=
  by decide +kernel

private theorem ordered_4_6934 : ledger6934.sortedSlot ranks6934 4=true :=
  by decide +kernel

private theorem ordered_5_6934 : ledger6934.sortedSlot ranks6934 5=true :=
  by decide +kernel

private theorem ordered_6_6934 : ledger6934.sortedSlot ranks6934 6=true :=
  by decide +kernel

private theorem ordered_7_6934 : ledger6934.sortedSlot ranks6934 7=true :=
  by decide +kernel

private theorem names_0_6934 : ledger6934.coveredSlot ranks6934 0=true :=
  by decide +kernel

private theorem names_1_6934 : ledger6934.coveredSlot ranks6934 1=true :=
  by decide +kernel

private theorem names_2_6934 : ledger6934.coveredSlot ranks6934 2=true :=
  by decide +kernel

private theorem names_3_6934 : ledger6934.coveredSlot ranks6934 3=true :=
  by decide +kernel

private theorem names_4_6934 : ledger6934.coveredSlot ranks6934 4=true :=
  by decide +kernel

private theorem names_5_6934 : ledger6934.coveredSlot ranks6934 5=true :=
  by decide +kernel

private theorem names_6_6934 : ledger6934.coveredSlot ranks6934 6=true :=
  by decide +kernel

private theorem names_7_6934 : ledger6934.coveredSlot ranks6934 7=true :=
  by decide +kernel

private theorem checkedSlots6934 : ledger6934.slotChecks ranks6934=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger6934.sortedSlot ranks6934 u && ledger6934.coveredSlot ranks6934 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_6934,names_0_6934⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_6934,names_1_6934⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_6934,names_2_6934⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_6934,names_3_6934⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_6934,names_4_6934⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_6934,names_5_6934⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_6934,names_6_6934⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_6934,names_7_6934⟩)

private theorem pair0_1_6934 : ledger6934.rawTestPair ranks6934 0 1=true :=
  by decide +kernel

private theorem pair0_2_6934 : ledger6934.rawTestPair ranks6934 0 2=true :=
  by decide +kernel

private theorem pair0_3_6934 : ledger6934.rawTestPair ranks6934 0 3=true :=
  by decide +kernel

private theorem pair0_4_6934 : ledger6934.rawTestPair ranks6934 0 4=true :=
  by decide +kernel

private theorem pair0_5_6934 : ledger6934.rawTestPair ranks6934 0 5=true :=
  by decide +kernel

private theorem pair0_6_6934 : ledger6934.rawTestPair ranks6934 0 6=true :=
  by decide +kernel

private theorem pair0_7_6934 : ledger6934.rawTestPair ranks6934 0 7=true :=
  by decide +kernel

private theorem pairs0_6934 : (List.finRange 8).all (ledger6934.rawTestPair ranks6934 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger6934.rawTestPair ranks6934 0)
    (by decide +kernel) pair0_1_6934 pair0_2_6934 pair0_3_6934 pair0_4_6934 pair0_5_6934 pair0_6_6934 pair0_7_6934

private theorem pairs1_6934 : (List.finRange 8).all (ledger6934.rawTestPair ranks6934 1)=true :=
  by decide +kernel

private theorem pairs2_6934 : (List.finRange 8).all (ledger6934.rawTestPair ranks6934 2)=true :=
  by decide +kernel

private theorem pairs3_6934 : (List.finRange 8).all (ledger6934.rawTestPair ranks6934 3)=true :=
  by decide +kernel

private theorem pairs4_6934 : (List.finRange 8).all (ledger6934.rawTestPair ranks6934 4)=true :=
  by decide +kernel

private theorem pairs5_6934 : (List.finRange 8).all (ledger6934.rawTestPair ranks6934 5)=true :=
  by decide +kernel

private theorem pairs6_6934 : (List.finRange 8).all (ledger6934.rawTestPair ranks6934 6)=true :=
  by decide +kernel

private theorem pairs7_6934 : (List.finRange 8).all (ledger6934.rawTestPair ranks6934 7)=true :=
  by decide +kernel

private theorem tail_0_6934 : ledger6934.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_6934 : ledger6934.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_6934 : ledger6934.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_6934 : ledger6934.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_6934 : ledger6934.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_6934 : ledger6934.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_6934 : ledger6934.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_6934 : ledger6934.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_6934 : ledger6934.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_6934 : ledger6934.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_6934 : ledger6934.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_6934 : ledger6934.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_6934 : ledger6934.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_6934 : ledger6934.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_6934 : ledger6934.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_6934 : ledger6934.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader6934 : ledger6934.searchHeader ranks6934=true :=
  ledger6934.header_of_parts ranks6934 checkedSlots6934
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger6934.rawTestPair ranks6934 u)) pairs0_6934 pairs1_6934 pairs2_6934 pairs3_6934 pairs4_6934 pairs5_6934 pairs6_6934 pairs7_6934)
    (PriceSearch.PriceLedger.sixteen (p:=ledger6934.tailWindow) tail_0_6934 tail_1_6934 tail_2_6934 tail_3_6934 tail_4_6934 tail_5_6934 tail_6_6934 tail_7_6934 tail_8_6934 tail_9_6934 tail_10_6934 tail_11_6934 tail_12_6934 tail_13_6934 tail_14_6934 tail_15_6934)

theorem covered6934 : ledger6934.Certificate :=
  ledger6934.certificate_search ranks6934 checkedHeader6934 (by decide +kernel)

private theorem ordered_0_7055 : ledger7055.sortedSlot ranks7055 0=true :=
  by decide +kernel

private theorem ordered_1_7055 : ledger7055.sortedSlot ranks7055 1=true :=
  by decide +kernel

private theorem ordered_2_7055 : ledger7055.sortedSlot ranks7055 2=true :=
  by decide +kernel

private theorem ordered_3_7055 : ledger7055.sortedSlot ranks7055 3=true :=
  by decide +kernel

private theorem ordered_4_7055 : ledger7055.sortedSlot ranks7055 4=true :=
  by decide +kernel

private theorem ordered_5_7055 : ledger7055.sortedSlot ranks7055 5=true :=
  by decide +kernel

private theorem ordered_6_7055 : ledger7055.sortedSlot ranks7055 6=true :=
  by decide +kernel

private theorem ordered_7_7055 : ledger7055.sortedSlot ranks7055 7=true :=
  by decide +kernel

private theorem names_0_7055 : ledger7055.coveredSlot ranks7055 0=true :=
  by decide +kernel

private theorem names_1_7055 : ledger7055.coveredSlot ranks7055 1=true :=
  by decide +kernel

private theorem names_2_7055 : ledger7055.coveredSlot ranks7055 2=true :=
  by decide +kernel

private theorem names_3_7055 : ledger7055.coveredSlot ranks7055 3=true :=
  by decide +kernel

private theorem names_4_7055 : ledger7055.coveredSlot ranks7055 4=true :=
  by decide +kernel

private theorem names_5_7055 : ledger7055.coveredSlot ranks7055 5=true :=
  by decide +kernel

private theorem names_6_7055 : ledger7055.coveredSlot ranks7055 6=true :=
  by decide +kernel

private theorem names_7_7055 : ledger7055.coveredSlot ranks7055 7=true :=
  by decide +kernel

private theorem checkedSlots7055 : ledger7055.slotChecks ranks7055=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger7055.sortedSlot ranks7055 u && ledger7055.coveredSlot ranks7055 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_7055,names_0_7055⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_7055,names_1_7055⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_7055,names_2_7055⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_7055,names_3_7055⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_7055,names_4_7055⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_7055,names_5_7055⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_7055,names_6_7055⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_7055,names_7_7055⟩)

private theorem pair0_1_7055 : ledger7055.rawTestPair ranks7055 0 1=true :=
  by decide +kernel

private theorem pair0_2_7055 : ledger7055.rawTestPair ranks7055 0 2=true :=
  by decide +kernel

private theorem pair0_4_7055 : ledger7055.rawTestPair ranks7055 0 4=true :=
  by decide +kernel

private theorem pair0_5_7055 : ledger7055.rawTestPair ranks7055 0 5=true :=
  by decide +kernel

private theorem pair0_6_7055 : ledger7055.rawTestPair ranks7055 0 6=true :=
  by decide +kernel

private theorem pair0_7_7055 : ledger7055.rawTestPair ranks7055 0 7=true :=
  by decide +kernel

private theorem pairs0_7055 : (List.finRange 8).all (ledger7055.rawTestPair ranks7055 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger7055.rawTestPair ranks7055 0)
    (by decide +kernel) pair0_1_7055 pair0_2_7055 (by decide +kernel) pair0_4_7055 pair0_5_7055 pair0_6_7055 pair0_7_7055

private theorem pairs1_7055 : (List.finRange 8).all (ledger7055.rawTestPair ranks7055 1)=true :=
  by decide +kernel

private theorem pairs2_7055 : (List.finRange 8).all (ledger7055.rawTestPair ranks7055 2)=true :=
  by decide +kernel

private theorem pairs3_7055 : (List.finRange 8).all (ledger7055.rawTestPair ranks7055 3)=true :=
  by decide +kernel

private theorem pairs4_7055 : (List.finRange 8).all (ledger7055.rawTestPair ranks7055 4)=true :=
  by decide +kernel

private theorem pairs5_7055 : (List.finRange 8).all (ledger7055.rawTestPair ranks7055 5)=true :=
  by decide +kernel

private theorem pairs6_7055 : (List.finRange 8).all (ledger7055.rawTestPair ranks7055 6)=true :=
  by decide +kernel

private theorem pairs7_7055 : (List.finRange 8).all (ledger7055.rawTestPair ranks7055 7)=true :=
  by decide +kernel

private theorem tail_0_7055 : ledger7055.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_7055 : ledger7055.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_7055 : ledger7055.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_7055 : ledger7055.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_7055 : ledger7055.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_7055 : ledger7055.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_7055 : ledger7055.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_7055 : ledger7055.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_7055 : ledger7055.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_7055 : ledger7055.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_7055 : ledger7055.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_7055 : ledger7055.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_7055 : ledger7055.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_7055 : ledger7055.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_7055 : ledger7055.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_7055 : ledger7055.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader7055 : ledger7055.searchHeader ranks7055=true :=
  ledger7055.header_of_parts ranks7055 checkedSlots7055
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger7055.rawTestPair ranks7055 u)) pairs0_7055 pairs1_7055 pairs2_7055 pairs3_7055 pairs4_7055 pairs5_7055 pairs6_7055 pairs7_7055)
    (PriceSearch.PriceLedger.sixteen (p:=ledger7055.tailWindow) tail_0_7055 tail_1_7055 tail_2_7055 tail_3_7055 tail_4_7055 tail_5_7055 tail_6_7055 tail_7_7055 tail_8_7055 tail_9_7055 tail_10_7055 tail_11_7055 tail_12_7055 tail_13_7055 tail_14_7055 tail_15_7055)

theorem covered7055 : ledger7055.Certificate :=
  ledger7055.certificate_search ranks7055 checkedHeader7055 (by decide +kernel)

private theorem ordered_0_7054 : ledger7054.sortedSlot ranks7054 0=true :=
  by decide +kernel

private theorem ordered_1_7054 : ledger7054.sortedSlot ranks7054 1=true :=
  by decide +kernel

private theorem ordered_2_7054 : ledger7054.sortedSlot ranks7054 2=true :=
  by decide +kernel

private theorem ordered_3_7054 : ledger7054.sortedSlot ranks7054 3=true :=
  by decide +kernel

private theorem ordered_4_7054 : ledger7054.sortedSlot ranks7054 4=true :=
  by decide +kernel

private theorem ordered_5_7054 : ledger7054.sortedSlot ranks7054 5=true :=
  by decide +kernel

private theorem ordered_6_7054 : ledger7054.sortedSlot ranks7054 6=true :=
  by decide +kernel

private theorem ordered_7_7054 : ledger7054.sortedSlot ranks7054 7=true :=
  by decide +kernel

private theorem names_0_7054 : ledger7054.coveredSlot ranks7054 0=true :=
  by decide +kernel

private theorem names_1_7054 : ledger7054.coveredSlot ranks7054 1=true :=
  by decide +kernel

private theorem names_2_7054 : ledger7054.coveredSlot ranks7054 2=true :=
  by decide +kernel

private theorem names_3_7054 : ledger7054.coveredSlot ranks7054 3=true :=
  by decide +kernel

private theorem names_4_7054 : ledger7054.coveredSlot ranks7054 4=true :=
  by decide +kernel

private theorem names_5_7054 : ledger7054.coveredSlot ranks7054 5=true :=
  by decide +kernel

private theorem names_6_7054 : ledger7054.coveredSlot ranks7054 6=true :=
  by decide +kernel

private theorem names_7_7054 : ledger7054.coveredSlot ranks7054 7=true :=
  by decide +kernel

private theorem checkedSlots7054 : ledger7054.slotChecks ranks7054=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger7054.sortedSlot ranks7054 u && ledger7054.coveredSlot ranks7054 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_7054,names_0_7054⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_7054,names_1_7054⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_7054,names_2_7054⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_7054,names_3_7054⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_7054,names_4_7054⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_7054,names_5_7054⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_7054,names_6_7054⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_7054,names_7_7054⟩)

private theorem pair0_1_7054 : ledger7054.rawTestPair ranks7054 0 1=true :=
  by decide +kernel

private theorem pair0_2_7054 : ledger7054.rawTestPair ranks7054 0 2=true :=
  by decide +kernel

private theorem pair0_3_7054 : ledger7054.rawTestPair ranks7054 0 3=true :=
  by decide +kernel

private theorem pair0_4_7054 : ledger7054.rawTestPair ranks7054 0 4=true :=
  by decide +kernel

private theorem pair0_5_7054 : ledger7054.rawTestPair ranks7054 0 5=true :=
  by decide +kernel

private theorem pair0_6_7054 : ledger7054.rawTestPair ranks7054 0 6=true :=
  by decide +kernel

private theorem pair0_7_7054 : ledger7054.rawTestPair ranks7054 0 7=true :=
  by decide +kernel

private theorem pairs0_7054 : (List.finRange 8).all (ledger7054.rawTestPair ranks7054 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger7054.rawTestPair ranks7054 0)
    (by decide +kernel) pair0_1_7054 pair0_2_7054 pair0_3_7054 pair0_4_7054 pair0_5_7054 pair0_6_7054 pair0_7_7054

private theorem pairs1_7054 : (List.finRange 8).all (ledger7054.rawTestPair ranks7054 1)=true :=
  by decide +kernel

private theorem pairs2_7054 : (List.finRange 8).all (ledger7054.rawTestPair ranks7054 2)=true :=
  by decide +kernel

private theorem pairs3_7054 : (List.finRange 8).all (ledger7054.rawTestPair ranks7054 3)=true :=
  by decide +kernel

private theorem pairs4_7054 : (List.finRange 8).all (ledger7054.rawTestPair ranks7054 4)=true :=
  by decide +kernel

private theorem pairs5_7054 : (List.finRange 8).all (ledger7054.rawTestPair ranks7054 5)=true :=
  by decide +kernel

private theorem pairs6_7054 : (List.finRange 8).all (ledger7054.rawTestPair ranks7054 6)=true :=
  by decide +kernel

private theorem pairs7_7054 : (List.finRange 8).all (ledger7054.rawTestPair ranks7054 7)=true :=
  by decide +kernel

private theorem tail_0_7054 : ledger7054.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_7054 : ledger7054.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_7054 : ledger7054.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_7054 : ledger7054.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_7054 : ledger7054.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_7054 : ledger7054.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_7054 : ledger7054.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_7054 : ledger7054.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_7054 : ledger7054.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_7054 : ledger7054.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_7054 : ledger7054.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_7054 : ledger7054.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_7054 : ledger7054.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_7054 : ledger7054.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_7054 : ledger7054.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_7054 : ledger7054.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader7054 : ledger7054.searchHeader ranks7054=true :=
  ledger7054.header_of_parts ranks7054 checkedSlots7054
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger7054.rawTestPair ranks7054 u)) pairs0_7054 pairs1_7054 pairs2_7054 pairs3_7054 pairs4_7054 pairs5_7054 pairs6_7054 pairs7_7054)
    (PriceSearch.PriceLedger.sixteen (p:=ledger7054.tailWindow) tail_0_7054 tail_1_7054 tail_2_7054 tail_3_7054 tail_4_7054 tail_5_7054 tail_6_7054 tail_7_7054 tail_8_7054 tail_9_7054 tail_10_7054 tail_11_7054 tail_12_7054 tail_13_7054 tail_14_7054 tail_15_7054)

private def state7054_0000 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],254410752⟩

private theorem verified7054_0000 : state7054_0000.Tested ledger7054 ranks7054 :=
  by decide +kernel

private def state7054_0001 : PriceSearch.SearchPosition := ledger7054.rootPosition

private def saved7054_0001 : PriceSearch.Saved ledger7054 ranks7054 :=
  PriceSearch.Saved.insert state7054_0000 verified7054_0000 (
    PriceSearch.Saved.empty ledger7054 ranks7054)

private theorem verified7054_0001 : state7054_0001.Tested ledger7054 ranks7054 :=
  saved7054_0001.completes state7054_0001 (by decide +kernel)

theorem covered7054 : ledger7054.Certificate :=
  ledger7054.certificate_search ranks7054 checkedHeader7054 verified7054_0001

end Levine.BookPair.PriceChecks
