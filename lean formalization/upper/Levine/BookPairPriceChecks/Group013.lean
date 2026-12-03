import Levine.BookPairPriceData.Part026
import Levine.BookPairPriceData.Part027
import Levine.BookPairPriceData.Part028
import Levine.BookPairPriceRankData.Part026
import Levine.BookPairPriceRankData.Part027
import Levine.BookPairPriceRankData.Part028
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0177 : ledger0177.sortedSlot ranks0177 0=true :=
  by decide +kernel

private theorem ordered_1_0177 : ledger0177.sortedSlot ranks0177 1=true :=
  by decide +kernel

private theorem ordered_2_0177 : ledger0177.sortedSlot ranks0177 2=true :=
  by decide +kernel

private theorem ordered_3_0177 : ledger0177.sortedSlot ranks0177 3=true :=
  by decide +kernel

private theorem ordered_4_0177 : ledger0177.sortedSlot ranks0177 4=true :=
  by decide +kernel

private theorem ordered_5_0177 : ledger0177.sortedSlot ranks0177 5=true :=
  by decide +kernel

private theorem ordered_6_0177 : ledger0177.sortedSlot ranks0177 6=true :=
  by decide +kernel

private theorem ordered_7_0177 : ledger0177.sortedSlot ranks0177 7=true :=
  by decide +kernel

private theorem names_0_0177 : ledger0177.coveredSlot ranks0177 0=true :=
  by decide +kernel

private theorem names_1_0177 : ledger0177.coveredSlot ranks0177 1=true :=
  by decide +kernel

private theorem names_2_0177 : ledger0177.coveredSlot ranks0177 2=true :=
  by decide +kernel

private theorem names_3_0177 : ledger0177.coveredSlot ranks0177 3=true :=
  by decide +kernel

private theorem names_4_0177 : ledger0177.coveredSlot ranks0177 4=true :=
  by decide +kernel

private theorem names_5_0177 : ledger0177.coveredSlot ranks0177 5=true :=
  by decide +kernel

private theorem names_6_0177 : ledger0177.coveredSlot ranks0177 6=true :=
  by decide +kernel

private theorem names_7_0177 : ledger0177.coveredSlot ranks0177 7=true :=
  by decide +kernel

private theorem checkedSlots0177 : ledger0177.slotChecks ranks0177=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0177.sortedSlot ranks0177 u && ledger0177.coveredSlot ranks0177 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0177,names_0_0177⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0177,names_1_0177⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0177,names_2_0177⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0177,names_3_0177⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0177,names_4_0177⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0177,names_5_0177⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0177,names_6_0177⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0177,names_7_0177⟩)

private theorem pairs0_0177 : (List.finRange 8).all (ledger0177.rawTestPair ranks0177 0)=true :=
  by decide +kernel

private theorem pairs1_0177 : (List.finRange 8).all (ledger0177.rawTestPair ranks0177 1)=true :=
  by decide +kernel

private theorem pairs2_0177 : (List.finRange 8).all (ledger0177.rawTestPair ranks0177 2)=true :=
  by decide +kernel

private theorem pairs3_0177 : (List.finRange 8).all (ledger0177.rawTestPair ranks0177 3)=true :=
  by decide +kernel

private theorem pairs4_0177 : (List.finRange 8).all (ledger0177.rawTestPair ranks0177 4)=true :=
  by decide +kernel

private theorem pairs5_0177 : (List.finRange 8).all (ledger0177.rawTestPair ranks0177 5)=true :=
  by decide +kernel

private theorem pairs6_0177 : (List.finRange 8).all (ledger0177.rawTestPair ranks0177 6)=true :=
  by decide +kernel

private theorem pairs7_0177 : (List.finRange 8).all (ledger0177.rawTestPair ranks0177 7)=true :=
  by decide +kernel

private theorem tail_0_0177 : ledger0177.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0177 : ledger0177.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0177 : ledger0177.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0177 : ledger0177.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0177 : ledger0177.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0177 : ledger0177.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0177 : ledger0177.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0177 : ledger0177.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0177 : ledger0177.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0177 : ledger0177.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0177 : ledger0177.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0177 : ledger0177.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0177 : ledger0177.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0177 : ledger0177.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0177 : ledger0177.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0177 : ledger0177.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0177 : ledger0177.searchHeader ranks0177=true :=
  ledger0177.header_of_parts ranks0177 checkedSlots0177
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0177.rawTestPair ranks0177 u)) pairs0_0177 pairs1_0177 pairs2_0177 pairs3_0177 pairs4_0177 pairs5_0177 pairs6_0177 pairs7_0177)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0177.tailWindow) tail_0_0177 tail_1_0177 tail_2_0177 tail_3_0177 tail_4_0177 tail_5_0177 tail_6_0177 tail_7_0177 tail_8_0177 tail_9_0177 tail_10_0177 tail_11_0177 tail_12_0177 tail_13_0177 tail_14_0177 tail_15_0177)

theorem covered0177 : ledger0177.Certificate :=
  ledger0177.certificate_search ranks0177 checkedHeader0177 (by decide +kernel)

private theorem ordered_0_0173 : ledger0173.sortedSlot ranks0173 0=true :=
  by decide +kernel

private theorem ordered_1_0173 : ledger0173.sortedSlot ranks0173 1=true :=
  by decide +kernel

private theorem ordered_2_0173 : ledger0173.sortedSlot ranks0173 2=true :=
  by decide +kernel

private theorem ordered_3_0173 : ledger0173.sortedSlot ranks0173 3=true :=
  by decide +kernel

private theorem ordered_4_0173 : ledger0173.sortedSlot ranks0173 4=true :=
  by decide +kernel

private theorem ordered_5_0173 : ledger0173.sortedSlot ranks0173 5=true :=
  by decide +kernel

private theorem ordered_6_0173 : ledger0173.sortedSlot ranks0173 6=true :=
  by decide +kernel

private theorem ordered_7_0173 : ledger0173.sortedSlot ranks0173 7=true :=
  by decide +kernel

private theorem names_0_0173 : ledger0173.coveredSlot ranks0173 0=true :=
  by decide +kernel

private theorem names_1_0173 : ledger0173.coveredSlot ranks0173 1=true :=
  by decide +kernel

private theorem names_2_0173 : ledger0173.coveredSlot ranks0173 2=true :=
  by decide +kernel

private theorem names_3_0173 : ledger0173.coveredSlot ranks0173 3=true :=
  by decide +kernel

private theorem names_4_0173 : ledger0173.coveredSlot ranks0173 4=true :=
  by decide +kernel

private theorem names_5_0173 : ledger0173.coveredSlot ranks0173 5=true :=
  by decide +kernel

private theorem names_6_0173 : ledger0173.coveredSlot ranks0173 6=true :=
  by decide +kernel

private theorem names_7_0173 : ledger0173.coveredSlot ranks0173 7=true :=
  by decide +kernel

private theorem checkedSlots0173 : ledger0173.slotChecks ranks0173=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0173.sortedSlot ranks0173 u && ledger0173.coveredSlot ranks0173 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0173,names_0_0173⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0173,names_1_0173⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0173,names_2_0173⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0173,names_3_0173⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0173,names_4_0173⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0173,names_5_0173⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0173,names_6_0173⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0173,names_7_0173⟩)

private theorem pairs0_0173 : (List.finRange 8).all (ledger0173.rawTestPair ranks0173 0)=true :=
  by decide +kernel

private theorem pairs1_0173 : (List.finRange 8).all (ledger0173.rawTestPair ranks0173 1)=true :=
  by decide +kernel

private theorem pair2_3_0173 : ledger0173.rawTestPair ranks0173 2 3=true :=
  by decide +kernel

private theorem pair2_4_0173 : ledger0173.rawTestPair ranks0173 2 4=true :=
  by decide +kernel

private theorem pair2_5_0173 : ledger0173.rawTestPair ranks0173 2 5=true :=
  by decide +kernel

private theorem pair2_6_0173 : ledger0173.rawTestPair ranks0173 2 6=true :=
  by decide +kernel

private theorem pair2_7_0173 : ledger0173.rawTestPair ranks0173 2 7=true :=
  by decide +kernel

private theorem pairs2_0173 : (List.finRange 8).all (ledger0173.rawTestPair ranks0173 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0173.rawTestPair ranks0173 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0173 pair2_4_0173 pair2_5_0173 pair2_6_0173 pair2_7_0173

private theorem pairs3_0173 : (List.finRange 8).all (ledger0173.rawTestPair ranks0173 3)=true :=
  by decide +kernel

private theorem pairs4_0173 : (List.finRange 8).all (ledger0173.rawTestPair ranks0173 4)=true :=
  by decide +kernel

private theorem pairs5_0173 : (List.finRange 8).all (ledger0173.rawTestPair ranks0173 5)=true :=
  by decide +kernel

private theorem pairs6_0173 : (List.finRange 8).all (ledger0173.rawTestPair ranks0173 6)=true :=
  by decide +kernel

private theorem pairs7_0173 : (List.finRange 8).all (ledger0173.rawTestPair ranks0173 7)=true :=
  by decide +kernel

private theorem tail_0_0173 : ledger0173.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0173 : ledger0173.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0173 : ledger0173.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0173 : ledger0173.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0173 : ledger0173.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0173 : ledger0173.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0173 : ledger0173.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0173 : ledger0173.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0173 : ledger0173.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0173 : ledger0173.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0173 : ledger0173.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0173 : ledger0173.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0173 : ledger0173.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0173 : ledger0173.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0173 : ledger0173.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0173 : ledger0173.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0173 : ledger0173.searchHeader ranks0173=true :=
  ledger0173.header_of_parts ranks0173 checkedSlots0173
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0173.rawTestPair ranks0173 u)) pairs0_0173 pairs1_0173 pairs2_0173 pairs3_0173 pairs4_0173 pairs5_0173 pairs6_0173 pairs7_0173)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0173.tailWindow) tail_0_0173 tail_1_0173 tail_2_0173 tail_3_0173 tail_4_0173 tail_5_0173 tail_6_0173 tail_7_0173 tail_8_0173 tail_9_0173 tail_10_0173 tail_11_0173 tail_12_0173 tail_13_0173 tail_14_0173 tail_15_0173)

theorem covered0173 : ledger0173.Certificate :=
  ledger0173.certificate_search ranks0173 checkedHeader0173 (by decide +kernel)

private theorem ordered_0_0183 : ledger0183.sortedSlot ranks0183 0=true :=
  by decide +kernel

private theorem ordered_1_0183 : ledger0183.sortedSlot ranks0183 1=true :=
  by decide +kernel

private theorem ordered_2_0183 : ledger0183.sortedSlot ranks0183 2=true :=
  by decide +kernel

private theorem ordered_3_0183 : ledger0183.sortedSlot ranks0183 3=true :=
  by decide +kernel

private theorem ordered_4_0183 : ledger0183.sortedSlot ranks0183 4=true :=
  by decide +kernel

private theorem ordered_5_0183 : ledger0183.sortedSlot ranks0183 5=true :=
  by decide +kernel

private theorem ordered_6_0183 : ledger0183.sortedSlot ranks0183 6=true :=
  by decide +kernel

private theorem ordered_7_0183 : ledger0183.sortedSlot ranks0183 7=true :=
  by decide +kernel

private theorem names_0_0183 : ledger0183.coveredSlot ranks0183 0=true :=
  by decide +kernel

private theorem names_1_0183 : ledger0183.coveredSlot ranks0183 1=true :=
  by decide +kernel

private theorem names_2_0183 : ledger0183.coveredSlot ranks0183 2=true :=
  by decide +kernel

private theorem names_3_0183 : ledger0183.coveredSlot ranks0183 3=true :=
  by decide +kernel

private theorem names_4_0183 : ledger0183.coveredSlot ranks0183 4=true :=
  by decide +kernel

private theorem names_5_0183 : ledger0183.coveredSlot ranks0183 5=true :=
  by decide +kernel

private theorem names_6_0183 : ledger0183.coveredSlot ranks0183 6=true :=
  by decide +kernel

private theorem names_7_0183 : ledger0183.coveredSlot ranks0183 7=true :=
  by decide +kernel

private theorem checkedSlots0183 : ledger0183.slotChecks ranks0183=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0183.sortedSlot ranks0183 u && ledger0183.coveredSlot ranks0183 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0183,names_0_0183⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0183,names_1_0183⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0183,names_2_0183⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0183,names_3_0183⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0183,names_4_0183⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0183,names_5_0183⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0183,names_6_0183⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0183,names_7_0183⟩)

private theorem pair0_1_0183 : ledger0183.rawTestPair ranks0183 0 1=true :=
  by decide +kernel

private theorem pair0_2_0183 : ledger0183.rawTestPair ranks0183 0 2=true :=
  by decide +kernel

private theorem pair0_3_0183 : ledger0183.rawTestPair ranks0183 0 3=true :=
  by decide +kernel

private theorem pair0_4_0183 : ledger0183.rawTestPair ranks0183 0 4=true :=
  by decide +kernel

private theorem pair0_6_0183 : ledger0183.rawTestPair ranks0183 0 6=true :=
  by decide +kernel

private theorem pair0_7_0183 : ledger0183.rawTestPair ranks0183 0 7=true :=
  by decide +kernel

private theorem pairs0_0183 : (List.finRange 8).all (ledger0183.rawTestPair ranks0183 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0183.rawTestPair ranks0183 0)
    (by decide +kernel) pair0_1_0183 pair0_2_0183 pair0_3_0183 pair0_4_0183 (by decide +kernel) pair0_6_0183 pair0_7_0183

private theorem pairs1_0183 : (List.finRange 8).all (ledger0183.rawTestPair ranks0183 1)=true :=
  by decide +kernel

private theorem pairs2_0183 : (List.finRange 8).all (ledger0183.rawTestPair ranks0183 2)=true :=
  by decide +kernel

private theorem pairs3_0183 : (List.finRange 8).all (ledger0183.rawTestPair ranks0183 3)=true :=
  by decide +kernel

private theorem pairs4_0183 : (List.finRange 8).all (ledger0183.rawTestPair ranks0183 4)=true :=
  by decide +kernel

private theorem pairs5_0183 : (List.finRange 8).all (ledger0183.rawTestPair ranks0183 5)=true :=
  by decide +kernel

private theorem pairs6_0183 : (List.finRange 8).all (ledger0183.rawTestPair ranks0183 6)=true :=
  by decide +kernel

private theorem pairs7_0183 : (List.finRange 8).all (ledger0183.rawTestPair ranks0183 7)=true :=
  by decide +kernel

private theorem tail_0_0183 : ledger0183.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0183 : ledger0183.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0183 : ledger0183.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0183 : ledger0183.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0183 : ledger0183.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0183 : ledger0183.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0183 : ledger0183.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0183 : ledger0183.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0183 : ledger0183.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0183 : ledger0183.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0183 : ledger0183.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0183 : ledger0183.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0183 : ledger0183.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0183 : ledger0183.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0183 : ledger0183.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0183 : ledger0183.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0183 : ledger0183.searchHeader ranks0183=true :=
  ledger0183.header_of_parts ranks0183 checkedSlots0183
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0183.rawTestPair ranks0183 u)) pairs0_0183 pairs1_0183 pairs2_0183 pairs3_0183 pairs4_0183 pairs5_0183 pairs6_0183 pairs7_0183)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0183.tailWindow) tail_0_0183 tail_1_0183 tail_2_0183 tail_3_0183 tail_4_0183 tail_5_0183 tail_6_0183 tail_7_0183 tail_8_0183 tail_9_0183 tail_10_0183 tail_11_0183 tail_12_0183 tail_13_0183 tail_14_0183 tail_15_0183)

theorem covered0183 : ledger0183.Certificate :=
  ledger0183.certificate_search ranks0183 checkedHeader0183 (by decide +kernel)

private theorem ordered_0_0171 : ledger0171.sortedSlot ranks0171 0=true :=
  by decide +kernel

private theorem ordered_1_0171 : ledger0171.sortedSlot ranks0171 1=true :=
  by decide +kernel

private theorem ordered_2_0171 : ledger0171.sortedSlot ranks0171 2=true :=
  by decide +kernel

private theorem ordered_3_0171 : ledger0171.sortedSlot ranks0171 3=true :=
  by decide +kernel

private theorem ordered_4_0171 : ledger0171.sortedSlot ranks0171 4=true :=
  by decide +kernel

private theorem ordered_5_0171 : ledger0171.sortedSlot ranks0171 5=true :=
  by decide +kernel

private theorem ordered_6_0171 : ledger0171.sortedSlot ranks0171 6=true :=
  by decide +kernel

private theorem ordered_7_0171 : ledger0171.sortedSlot ranks0171 7=true :=
  by decide +kernel

private theorem names_0_0171 : ledger0171.coveredSlot ranks0171 0=true :=
  by decide +kernel

private theorem names_1_0171 : ledger0171.coveredSlot ranks0171 1=true :=
  by decide +kernel

private theorem names_2_0171 : ledger0171.coveredSlot ranks0171 2=true :=
  by decide +kernel

private theorem names_3_0171 : ledger0171.coveredSlot ranks0171 3=true :=
  by decide +kernel

private theorem names_4_0171 : ledger0171.coveredSlot ranks0171 4=true :=
  by decide +kernel

private theorem names_5_0171 : ledger0171.coveredSlot ranks0171 5=true :=
  by decide +kernel

private theorem names_6_0171 : ledger0171.coveredSlot ranks0171 6=true :=
  by decide +kernel

private theorem names_7_0171 : ledger0171.coveredSlot ranks0171 7=true :=
  by decide +kernel

private theorem checkedSlots0171 : ledger0171.slotChecks ranks0171=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0171.sortedSlot ranks0171 u && ledger0171.coveredSlot ranks0171 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0171,names_0_0171⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0171,names_1_0171⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0171,names_2_0171⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0171,names_3_0171⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0171,names_4_0171⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0171,names_5_0171⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0171,names_6_0171⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0171,names_7_0171⟩)

private theorem pair0_1_0171 : ledger0171.rawTestPair ranks0171 0 1=true :=
  by decide +kernel

private theorem pair0_2_0171 : ledger0171.rawTestPair ranks0171 0 2=true :=
  by decide +kernel

private theorem pair0_3_0171 : ledger0171.rawTestPair ranks0171 0 3=true :=
  by decide +kernel

private theorem pair0_4_0171 : ledger0171.rawTestPair ranks0171 0 4=true :=
  by decide +kernel

private theorem pair0_5_0171 : ledger0171.rawTestPair ranks0171 0 5=true :=
  by decide +kernel

private theorem pair0_6_0171 : ledger0171.rawTestPair ranks0171 0 6=true :=
  by decide +kernel

private theorem pair0_7_0171 : ledger0171.rawTestPair ranks0171 0 7=true :=
  by decide +kernel

private theorem pairs0_0171 : (List.finRange 8).all (ledger0171.rawTestPair ranks0171 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0171.rawTestPair ranks0171 0)
    (by decide +kernel) pair0_1_0171 pair0_2_0171 pair0_3_0171 pair0_4_0171 pair0_5_0171 pair0_6_0171 pair0_7_0171

private theorem pairs1_0171 : (List.finRange 8).all (ledger0171.rawTestPair ranks0171 1)=true :=
  by decide +kernel

private theorem pairs2_0171 : (List.finRange 8).all (ledger0171.rawTestPair ranks0171 2)=true :=
  by decide +kernel

private theorem pairs3_0171 : (List.finRange 8).all (ledger0171.rawTestPair ranks0171 3)=true :=
  by decide +kernel

private theorem pairs4_0171 : (List.finRange 8).all (ledger0171.rawTestPair ranks0171 4)=true :=
  by decide +kernel

private theorem pairs5_0171 : (List.finRange 8).all (ledger0171.rawTestPair ranks0171 5)=true :=
  by decide +kernel

private theorem pairs6_0171 : (List.finRange 8).all (ledger0171.rawTestPair ranks0171 6)=true :=
  by decide +kernel

private theorem pairs7_0171 : (List.finRange 8).all (ledger0171.rawTestPair ranks0171 7)=true :=
  by decide +kernel

private theorem tail_0_0171 : ledger0171.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0171 : ledger0171.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0171 : ledger0171.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0171 : ledger0171.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0171 : ledger0171.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0171 : ledger0171.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0171 : ledger0171.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0171 : ledger0171.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0171 : ledger0171.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0171 : ledger0171.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0171 : ledger0171.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0171 : ledger0171.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0171 : ledger0171.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0171 : ledger0171.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0171 : ledger0171.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0171 : ledger0171.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0171 : ledger0171.searchHeader ranks0171=true :=
  ledger0171.header_of_parts ranks0171 checkedSlots0171
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0171.rawTestPair ranks0171 u)) pairs0_0171 pairs1_0171 pairs2_0171 pairs3_0171 pairs4_0171 pairs5_0171 pairs6_0171 pairs7_0171)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0171.tailWindow) tail_0_0171 tail_1_0171 tail_2_0171 tail_3_0171 tail_4_0171 tail_5_0171 tail_6_0171 tail_7_0171 tail_8_0171 tail_9_0171 tail_10_0171 tail_11_0171 tail_12_0171 tail_13_0171 tail_14_0171 tail_15_0171)

theorem covered0171 : ledger0171.Certificate :=
  ledger0171.certificate_search ranks0171 checkedHeader0171 (by decide +kernel)

private theorem ordered_0_0197 : ledger0197.sortedSlot ranks0197 0=true :=
  by decide +kernel

private theorem ordered_1_0197 : ledger0197.sortedSlot ranks0197 1=true :=
  by decide +kernel

private theorem ordered_2_0197 : ledger0197.sortedSlot ranks0197 2=true :=
  by decide +kernel

private theorem ordered_3_0197 : ledger0197.sortedSlot ranks0197 3=true :=
  by decide +kernel

private theorem ordered_4_0197 : ledger0197.sortedSlot ranks0197 4=true :=
  by decide +kernel

private theorem ordered_5_0197 : ledger0197.sortedSlot ranks0197 5=true :=
  by decide +kernel

private theorem ordered_6_0197 : ledger0197.sortedSlot ranks0197 6=true :=
  by decide +kernel

private theorem ordered_7_0197 : ledger0197.sortedSlot ranks0197 7=true :=
  by decide +kernel

private theorem names_0_0197 : ledger0197.coveredSlot ranks0197 0=true :=
  by decide +kernel

private theorem names_1_0197 : ledger0197.coveredSlot ranks0197 1=true :=
  by decide +kernel

private theorem names_2_0197 : ledger0197.coveredSlot ranks0197 2=true :=
  by decide +kernel

private theorem names_3_0197 : ledger0197.coveredSlot ranks0197 3=true :=
  by decide +kernel

private theorem names_4_0197 : ledger0197.coveredSlot ranks0197 4=true :=
  by decide +kernel

private theorem names_5_0197 : ledger0197.coveredSlot ranks0197 5=true :=
  by decide +kernel

private theorem names_6_0197 : ledger0197.coveredSlot ranks0197 6=true :=
  by decide +kernel

private theorem names_7_0197 : ledger0197.coveredSlot ranks0197 7=true :=
  by decide +kernel

private theorem checkedSlots0197 : ledger0197.slotChecks ranks0197=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0197.sortedSlot ranks0197 u && ledger0197.coveredSlot ranks0197 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0197,names_0_0197⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0197,names_1_0197⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0197,names_2_0197⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0197,names_3_0197⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0197,names_4_0197⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0197,names_5_0197⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0197,names_6_0197⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0197,names_7_0197⟩)

private theorem pair0_1_0197 : ledger0197.rawTestPair ranks0197 0 1=true :=
  by decide +kernel

private theorem pair0_2_0197 : ledger0197.rawTestPair ranks0197 0 2=true :=
  by decide +kernel

private theorem pair0_3_0197 : ledger0197.rawTestPair ranks0197 0 3=true :=
  by decide +kernel

private theorem pair0_4_0197 : ledger0197.rawTestPair ranks0197 0 4=true :=
  by decide +kernel

private theorem pair0_5_0197 : ledger0197.rawTestPair ranks0197 0 5=true :=
  by decide +kernel

private theorem pair0_6_0197 : ledger0197.rawTestPair ranks0197 0 6=true :=
  by decide +kernel

private theorem pair0_7_0197 : ledger0197.rawTestPair ranks0197 0 7=true :=
  by decide +kernel

private theorem pairs0_0197 : (List.finRange 8).all (ledger0197.rawTestPair ranks0197 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0197.rawTestPair ranks0197 0)
    (by decide +kernel) pair0_1_0197 pair0_2_0197 pair0_3_0197 pair0_4_0197 pair0_5_0197 pair0_6_0197 pair0_7_0197

private theorem pairs1_0197 : (List.finRange 8).all (ledger0197.rawTestPair ranks0197 1)=true :=
  by decide +kernel

private theorem pairs2_0197 : (List.finRange 8).all (ledger0197.rawTestPair ranks0197 2)=true :=
  by decide +kernel

private theorem pairs3_0197 : (List.finRange 8).all (ledger0197.rawTestPair ranks0197 3)=true :=
  by decide +kernel

private theorem pairs4_0197 : (List.finRange 8).all (ledger0197.rawTestPair ranks0197 4)=true :=
  by decide +kernel

private theorem pairs5_0197 : (List.finRange 8).all (ledger0197.rawTestPair ranks0197 5)=true :=
  by decide +kernel

private theorem pairs6_0197 : (List.finRange 8).all (ledger0197.rawTestPair ranks0197 6)=true :=
  by decide +kernel

private theorem pairs7_0197 : (List.finRange 8).all (ledger0197.rawTestPair ranks0197 7)=true :=
  by decide +kernel

private theorem tail_0_0197 : ledger0197.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0197 : ledger0197.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0197 : ledger0197.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0197 : ledger0197.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0197 : ledger0197.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0197 : ledger0197.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0197 : ledger0197.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0197 : ledger0197.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0197 : ledger0197.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0197 : ledger0197.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0197 : ledger0197.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0197 : ledger0197.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0197 : ledger0197.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0197 : ledger0197.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0197 : ledger0197.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0197 : ledger0197.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0197 : ledger0197.searchHeader ranks0197=true :=
  ledger0197.header_of_parts ranks0197 checkedSlots0197
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0197.rawTestPair ranks0197 u)) pairs0_0197 pairs1_0197 pairs2_0197 pairs3_0197 pairs4_0197 pairs5_0197 pairs6_0197 pairs7_0197)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0197.tailWindow) tail_0_0197 tail_1_0197 tail_2_0197 tail_3_0197 tail_4_0197 tail_5_0197 tail_6_0197 tail_7_0197 tail_8_0197 tail_9_0197 tail_10_0197 tail_11_0197 tail_12_0197 tail_13_0197 tail_14_0197 tail_15_0197)

private def state0197_0000 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],478199808⟩

private theorem verified0197_0000 : state0197_0000.Tested ledger0197 ranks0197 :=
  by decide +kernel

private def state0197_0001 : PriceSearch.SearchPosition := ledger0197.rootPosition

private def saved0197_0001 : PriceSearch.Saved ledger0197 ranks0197 :=
  PriceSearch.Saved.insert state0197_0000 verified0197_0000 (
    PriceSearch.Saved.empty ledger0197 ranks0197)

private theorem verified0197_0001 : state0197_0001.Tested ledger0197 ranks0197 :=
  saved0197_0001.completes state0197_0001 (by decide +kernel)

theorem covered0197 : ledger0197.Certificate :=
  ledger0197.certificate_search ranks0197 checkedHeader0197 verified0197_0001

private theorem ordered_0_0194 : ledger0194.sortedSlot ranks0194 0=true :=
  by decide +kernel

private theorem ordered_1_0194 : ledger0194.sortedSlot ranks0194 1=true :=
  by decide +kernel

private theorem ordered_2_0194 : ledger0194.sortedSlot ranks0194 2=true :=
  by decide +kernel

private theorem ordered_3_0194 : ledger0194.sortedSlot ranks0194 3=true :=
  by decide +kernel

private theorem ordered_4_0194 : ledger0194.sortedSlot ranks0194 4=true :=
  by decide +kernel

private theorem ordered_5_0194 : ledger0194.sortedSlot ranks0194 5=true :=
  by decide +kernel

private theorem ordered_6_0194 : ledger0194.sortedSlot ranks0194 6=true :=
  by decide +kernel

private theorem ordered_7_0194 : ledger0194.sortedSlot ranks0194 7=true :=
  by decide +kernel

private theorem names_0_0194 : ledger0194.coveredSlot ranks0194 0=true :=
  by decide +kernel

private theorem names_1_0194 : ledger0194.coveredSlot ranks0194 1=true :=
  by decide +kernel

private theorem names_2_0194 : ledger0194.coveredSlot ranks0194 2=true :=
  by decide +kernel

private theorem names_3_0194 : ledger0194.coveredSlot ranks0194 3=true :=
  by decide +kernel

private theorem names_4_0194 : ledger0194.coveredSlot ranks0194 4=true :=
  by decide +kernel

private theorem names_5_0194 : ledger0194.coveredSlot ranks0194 5=true :=
  by decide +kernel

private theorem names_6_0194 : ledger0194.coveredSlot ranks0194 6=true :=
  by decide +kernel

private theorem names_7_0194 : ledger0194.coveredSlot ranks0194 7=true :=
  by decide +kernel

private theorem checkedSlots0194 : ledger0194.slotChecks ranks0194=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0194.sortedSlot ranks0194 u && ledger0194.coveredSlot ranks0194 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0194,names_0_0194⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0194,names_1_0194⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0194,names_2_0194⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0194,names_3_0194⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0194,names_4_0194⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0194,names_5_0194⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0194,names_6_0194⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0194,names_7_0194⟩)

private theorem pairs0_0194 : (List.finRange 8).all (ledger0194.rawTestPair ranks0194 0)=true :=
  by decide +kernel

private theorem pairs1_0194 : (List.finRange 8).all (ledger0194.rawTestPair ranks0194 1)=true :=
  by decide +kernel

private theorem pair2_3_0194 : ledger0194.rawTestPair ranks0194 2 3=true :=
  by decide +kernel

private theorem pair2_6_0194 : ledger0194.rawTestPair ranks0194 2 6=true :=
  by decide +kernel

private theorem pair2_7_0194 : ledger0194.rawTestPair ranks0194 2 7=true :=
  by decide +kernel

private theorem pairs2_0194 : (List.finRange 8).all (ledger0194.rawTestPair ranks0194 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0194.rawTestPair ranks0194 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0194 (by decide +kernel) (by decide +kernel) pair2_6_0194 pair2_7_0194

private theorem pairs3_0194 : (List.finRange 8).all (ledger0194.rawTestPair ranks0194 3)=true :=
  by decide +kernel

private theorem pairs4_0194 : (List.finRange 8).all (ledger0194.rawTestPair ranks0194 4)=true :=
  by decide +kernel

private theorem pairs5_0194 : (List.finRange 8).all (ledger0194.rawTestPair ranks0194 5)=true :=
  by decide +kernel

private theorem pairs6_0194 : (List.finRange 8).all (ledger0194.rawTestPair ranks0194 6)=true :=
  by decide +kernel

private theorem pairs7_0194 : (List.finRange 8).all (ledger0194.rawTestPair ranks0194 7)=true :=
  by decide +kernel

private theorem tail_0_0194 : ledger0194.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0194 : ledger0194.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0194 : ledger0194.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0194 : ledger0194.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0194 : ledger0194.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0194 : ledger0194.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0194 : ledger0194.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0194 : ledger0194.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0194 : ledger0194.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0194 : ledger0194.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0194 : ledger0194.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0194 : ledger0194.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0194 : ledger0194.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0194 : ledger0194.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0194 : ledger0194.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0194 : ledger0194.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0194 : ledger0194.searchHeader ranks0194=true :=
  ledger0194.header_of_parts ranks0194 checkedSlots0194
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0194.rawTestPair ranks0194 u)) pairs0_0194 pairs1_0194 pairs2_0194 pairs3_0194 pairs4_0194 pairs5_0194 pairs6_0194 pairs7_0194)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0194.tailWindow) tail_0_0194 tail_1_0194 tail_2_0194 tail_3_0194 tail_4_0194 tail_5_0194 tail_6_0194 tail_7_0194 tail_8_0194 tail_9_0194 tail_10_0194 tail_11_0194 tail_12_0194 tail_13_0194 tail_14_0194 tail_15_0194)

private def state0194_0000 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,4),(3,0,2),(7,0,4)],[0,1,2,5,6],689537024⟩

private theorem verified0194_0000 : state0194_0000.Tested ledger0194 ranks0194 :=
  by decide +kernel

private def state0194_0001 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,4)],[0,1,2,3,5,6,7],240893952⟩

private def saved0194_0001 : PriceSearch.Saved ledger0194 ranks0194 :=
  PriceSearch.Saved.insert state0194_0000 verified0194_0000 (
    PriceSearch.Saved.empty ledger0194 ranks0194)

private theorem verified0194_0001 : state0194_0001.Tested ledger0194 ranks0194 :=
  saved0194_0001.completes state0194_0001 (by decide +kernel)

private def state0194_0002 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,2)],[0,1,2,3,5,6,7],229613568⟩

private theorem verified0194_0002 : state0194_0002.Tested ledger0194 ranks0194 :=
  by decide +kernel

private def state0194_0003 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,3)],[0,1,2,3,5,6,7],220643328⟩

private theorem verified0194_0003 : state0194_0003.Tested ledger0194 ranks0194 :=
  by decide +kernel

private def state0194_0004 : PriceSearch.SearchPosition := ⟨7,10,[(4,1,9)],[0,1,2,3,5,6,7],213086208⟩

private theorem verified0194_0004 : state0194_0004.Tested ledger0194 ranks0194 :=
  by decide +kernel

private def state0194_0005 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,8)],[0,1,2,3,5,6,7],218062848⟩

private theorem verified0194_0005 : state0194_0005.Tested ledger0194 ranks0194 :=
  by decide +kernel

private def state0194_0006 : PriceSearch.SearchPosition := ledger0194.rootPosition

private def saved0194_0006 : PriceSearch.Saved ledger0194 ranks0194 :=
  PriceSearch.Saved.insert state0194_0001 verified0194_0001 (
    PriceSearch.Saved.insert state0194_0002 verified0194_0002 (
    PriceSearch.Saved.insert state0194_0003 verified0194_0003 (
    PriceSearch.Saved.insert state0194_0004 verified0194_0004 (
    PriceSearch.Saved.insert state0194_0005 verified0194_0005 (
    PriceSearch.Saved.empty ledger0194 ranks0194)))))

private theorem verified0194_0006 : state0194_0006.Tested ledger0194 ranks0194 :=
  saved0194_0006.completes state0194_0006 (by decide +kernel)

theorem covered0194 : ledger0194.Certificate :=
  ledger0194.certificate_search ranks0194 checkedHeader0194 verified0194_0006

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0196 : ledger0196.sortedSlot ranks0196 0=true :=
  by decide +kernel

private theorem ordered_1_0196 : ledger0196.sortedSlot ranks0196 1=true :=
  by decide +kernel

private theorem ordered_2_0196 : ledger0196.sortedSlot ranks0196 2=true :=
  by decide +kernel

private theorem ordered_3_0196 : ledger0196.sortedSlot ranks0196 3=true :=
  by decide +kernel

private theorem ordered_4_0196 : ledger0196.sortedSlot ranks0196 4=true :=
  by decide +kernel

private theorem ordered_5_0196 : ledger0196.sortedSlot ranks0196 5=true :=
  by decide +kernel

private theorem ordered_6_0196 : ledger0196.sortedSlot ranks0196 6=true :=
  by decide +kernel

private theorem ordered_7_0196 : ledger0196.sortedSlot ranks0196 7=true :=
  by decide +kernel

private theorem names_0_0196 : ledger0196.coveredSlot ranks0196 0=true :=
  by decide +kernel

private theorem names_1_0196 : ledger0196.coveredSlot ranks0196 1=true :=
  by decide +kernel

private theorem names_2_0196 : ledger0196.coveredSlot ranks0196 2=true :=
  by decide +kernel

private theorem names_3_0196 : ledger0196.coveredSlot ranks0196 3=true :=
  by decide +kernel

private theorem names_4_0196 : ledger0196.coveredSlot ranks0196 4=true :=
  by decide +kernel

private theorem names_5_0196 : ledger0196.coveredSlot ranks0196 5=true :=
  by decide +kernel

private theorem names_6_0196 : ledger0196.coveredSlot ranks0196 6=true :=
  by decide +kernel

private theorem names_7_0196 : ledger0196.coveredSlot ranks0196 7=true :=
  by decide +kernel

private theorem checkedSlots0196 : ledger0196.slotChecks ranks0196=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0196.sortedSlot ranks0196 u && ledger0196.coveredSlot ranks0196 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0196,names_0_0196⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0196,names_1_0196⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0196,names_2_0196⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0196,names_3_0196⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0196,names_4_0196⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0196,names_5_0196⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0196,names_6_0196⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0196,names_7_0196⟩)

theorem covered0196 : ledger0196.Certificate :=
  ledger0196.certificate_fixed ranks0196 checkedSlots0196 (by decide +kernel)

private theorem ordered_0_0195 : ledger0195.sortedSlot ranks0195 0=true :=
  by decide +kernel

private theorem ordered_1_0195 : ledger0195.sortedSlot ranks0195 1=true :=
  by decide +kernel

private theorem ordered_2_0195 : ledger0195.sortedSlot ranks0195 2=true :=
  by decide +kernel

private theorem ordered_3_0195 : ledger0195.sortedSlot ranks0195 3=true :=
  by decide +kernel

private theorem ordered_4_0195 : ledger0195.sortedSlot ranks0195 4=true :=
  by decide +kernel

private theorem ordered_5_0195 : ledger0195.sortedSlot ranks0195 5=true :=
  by decide +kernel

private theorem ordered_6_0195 : ledger0195.sortedSlot ranks0195 6=true :=
  by decide +kernel

private theorem ordered_7_0195 : ledger0195.sortedSlot ranks0195 7=true :=
  by decide +kernel

private theorem names_0_0195 : ledger0195.coveredSlot ranks0195 0=true :=
  by decide +kernel

private theorem names_1_0195 : ledger0195.coveredSlot ranks0195 1=true :=
  by decide +kernel

private theorem names_2_0195 : ledger0195.coveredSlot ranks0195 2=true :=
  by decide +kernel

private theorem names_3_0195 : ledger0195.coveredSlot ranks0195 3=true :=
  by decide +kernel

private theorem names_4_0195 : ledger0195.coveredSlot ranks0195 4=true :=
  by decide +kernel

private theorem names_5_0195 : ledger0195.coveredSlot ranks0195 5=true :=
  by decide +kernel

private theorem names_6_0195 : ledger0195.coveredSlot ranks0195 6=true :=
  by decide +kernel

private theorem names_7_0195 : ledger0195.coveredSlot ranks0195 7=true :=
  by decide +kernel

private theorem checkedSlots0195 : ledger0195.slotChecks ranks0195=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0195.sortedSlot ranks0195 u && ledger0195.coveredSlot ranks0195 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0195,names_0_0195⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0195,names_1_0195⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0195,names_2_0195⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0195,names_3_0195⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0195,names_4_0195⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0195,names_5_0195⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0195,names_6_0195⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0195,names_7_0195⟩)

theorem covered0195 : ledger0195.Certificate :=
  ledger0195.certificate_fixed ranks0195 checkedSlots0195 (by decide +kernel)

private theorem ordered_0_0198 : ledger0198.sortedSlot ranks0198 0=true :=
  by decide +kernel

private theorem ordered_1_0198 : ledger0198.sortedSlot ranks0198 1=true :=
  by decide +kernel

private theorem ordered_2_0198 : ledger0198.sortedSlot ranks0198 2=true :=
  by decide +kernel

private theorem ordered_3_0198 : ledger0198.sortedSlot ranks0198 3=true :=
  by decide +kernel

private theorem ordered_4_0198 : ledger0198.sortedSlot ranks0198 4=true :=
  by decide +kernel

private theorem ordered_5_0198 : ledger0198.sortedSlot ranks0198 5=true :=
  by decide +kernel

private theorem ordered_6_0198 : ledger0198.sortedSlot ranks0198 6=true :=
  by decide +kernel

private theorem ordered_7_0198 : ledger0198.sortedSlot ranks0198 7=true :=
  by decide +kernel

private theorem names_0_0198 : ledger0198.coveredSlot ranks0198 0=true :=
  by decide +kernel

private theorem names_1_0198 : ledger0198.coveredSlot ranks0198 1=true :=
  by decide +kernel

private theorem names_2_0198 : ledger0198.coveredSlot ranks0198 2=true :=
  by decide +kernel

private theorem names_3_0198 : ledger0198.coveredSlot ranks0198 3=true :=
  by decide +kernel

private theorem names_4_0198 : ledger0198.coveredSlot ranks0198 4=true :=
  by decide +kernel

private theorem names_5_0198 : ledger0198.coveredSlot ranks0198 5=true :=
  by decide +kernel

private theorem names_6_0198 : ledger0198.coveredSlot ranks0198 6=true :=
  by decide +kernel

private theorem names_7_0198 : ledger0198.coveredSlot ranks0198 7=true :=
  by decide +kernel

private theorem checkedSlots0198 : ledger0198.slotChecks ranks0198=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0198.sortedSlot ranks0198 u && ledger0198.coveredSlot ranks0198 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0198,names_0_0198⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0198,names_1_0198⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0198,names_2_0198⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0198,names_3_0198⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0198,names_4_0198⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0198,names_5_0198⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0198,names_6_0198⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0198,names_7_0198⟩)

theorem covered0198 : ledger0198.Certificate :=
  ledger0198.certificate_fixed ranks0198 checkedSlots0198 (by decide +kernel)

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0202 : ledger0202.sortedSlot ranks0202 0=true :=
  by decide +kernel

private theorem ordered_1_0202 : ledger0202.sortedSlot ranks0202 1=true :=
  by decide +kernel

private theorem ordered_2_0202 : ledger0202.sortedSlot ranks0202 2=true :=
  by decide +kernel

private theorem ordered_3_0202 : ledger0202.sortedSlot ranks0202 3=true :=
  by decide +kernel

private theorem ordered_4_0202 : ledger0202.sortedSlot ranks0202 4=true :=
  by decide +kernel

private theorem ordered_5_0202 : ledger0202.sortedSlot ranks0202 5=true :=
  by decide +kernel

private theorem ordered_6_0202 : ledger0202.sortedSlot ranks0202 6=true :=
  by decide +kernel

private theorem ordered_7_0202 : ledger0202.sortedSlot ranks0202 7=true :=
  by decide +kernel

private theorem names_0_0202 : ledger0202.coveredSlot ranks0202 0=true :=
  by decide +kernel

private theorem names_1_0202 : ledger0202.coveredSlot ranks0202 1=true :=
  by decide +kernel

private theorem names_2_0202 : ledger0202.coveredSlot ranks0202 2=true :=
  by decide +kernel

private theorem names_3_0202 : ledger0202.coveredSlot ranks0202 3=true :=
  by decide +kernel

private theorem names_4_0202 : ledger0202.coveredSlot ranks0202 4=true :=
  by decide +kernel

private theorem names_5_0202 : ledger0202.coveredSlot ranks0202 5=true :=
  by decide +kernel

private theorem names_6_0202 : ledger0202.coveredSlot ranks0202 6=true :=
  by decide +kernel

private theorem names_7_0202 : ledger0202.coveredSlot ranks0202 7=true :=
  by decide +kernel

private theorem checkedSlots0202 : ledger0202.slotChecks ranks0202=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0202.sortedSlot ranks0202 u && ledger0202.coveredSlot ranks0202 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0202,names_0_0202⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0202,names_1_0202⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0202,names_2_0202⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0202,names_3_0202⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0202,names_4_0202⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0202,names_5_0202⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0202,names_6_0202⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0202,names_7_0202⟩)

private theorem pair0_4_0202 : ledger0202.rawTestPair ranks0202 0 4=true :=
  by decide +kernel

private theorem pairs0_0202 : (List.finRange 8).all (ledger0202.rawTestPair ranks0202 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0202.rawTestPair ranks0202 0)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair0_4_0202 (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0202 : (List.finRange 8).all (ledger0202.rawTestPair ranks0202 1)=true :=
  by decide +kernel

private theorem pair2_4_0202 : ledger0202.rawTestPair ranks0202 2 4=true :=
  by decide +kernel

private theorem pairs2_0202 : (List.finRange 8).all (ledger0202.rawTestPair ranks0202 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0202.rawTestPair ranks0202 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_4_0202 (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs3_0202 : (List.finRange 8).all (ledger0202.rawTestPair ranks0202 3)=true :=
  by decide +kernel

private theorem pair4_5_0202 : ledger0202.rawTestPair ranks0202 4 5=true :=
  by decide +kernel

private theorem pair4_6_0202 : ledger0202.rawTestPair ranks0202 4 6=true :=
  by decide +kernel

private theorem pair4_7_0202 : ledger0202.rawTestPair ranks0202 4 7=true :=
  by decide +kernel

private theorem pairs4_0202 : (List.finRange 8).all (ledger0202.rawTestPair ranks0202 4)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0202.rawTestPair ranks0202 4)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair4_5_0202 pair4_6_0202 pair4_7_0202

private theorem pairs5_0202 : (List.finRange 8).all (ledger0202.rawTestPair ranks0202 5)=true :=
  by decide +kernel

private theorem pairs6_0202 : (List.finRange 8).all (ledger0202.rawTestPair ranks0202 6)=true :=
  by decide +kernel

private theorem pairs7_0202 : (List.finRange 8).all (ledger0202.rawTestPair ranks0202 7)=true :=
  by decide +kernel

private theorem tail_0_0202 : ledger0202.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0202 : ledger0202.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0202 : ledger0202.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0202 : ledger0202.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0202 : ledger0202.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0202 : ledger0202.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0202 : ledger0202.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0202 : ledger0202.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0202 : ledger0202.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0202 : ledger0202.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0202 : ledger0202.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0202 : ledger0202.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0202 : ledger0202.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0202 : ledger0202.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0202 : ledger0202.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0202 : ledger0202.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0202 : ledger0202.searchHeader ranks0202=true :=
  ledger0202.header_of_parts ranks0202 checkedSlots0202
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0202.rawTestPair ranks0202 u)) pairs0_0202 pairs1_0202 pairs2_0202 pairs3_0202 pairs4_0202 pairs5_0202 pairs6_0202 pairs7_0202)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0202.tailWindow) tail_0_0202 tail_1_0202 tail_2_0202 tail_3_0202 tail_4_0202 tail_5_0202 tail_6_0202 tail_7_0202 tail_8_0202 tail_9_0202 tail_10_0202 tail_11_0202 tail_12_0202 tail_13_0202 tail_14_0202 tail_15_0202)

theorem covered0202 : ledger0202.Certificate :=
  ledger0202.certificate_search ranks0202 checkedHeader0202 (by decide +kernel)

private theorem ordered_0_0200 : ledger0200.sortedSlot ranks0200 0=true :=
  by decide +kernel

private theorem ordered_1_0200 : ledger0200.sortedSlot ranks0200 1=true :=
  by decide +kernel

private theorem ordered_2_0200 : ledger0200.sortedSlot ranks0200 2=true :=
  by decide +kernel

private theorem ordered_3_0200 : ledger0200.sortedSlot ranks0200 3=true :=
  by decide +kernel

private theorem ordered_4_0200 : ledger0200.sortedSlot ranks0200 4=true :=
  by decide +kernel

private theorem ordered_5_0200 : ledger0200.sortedSlot ranks0200 5=true :=
  by decide +kernel

private theorem ordered_6_0200 : ledger0200.sortedSlot ranks0200 6=true :=
  by decide +kernel

private theorem ordered_7_0200 : ledger0200.sortedSlot ranks0200 7=true :=
  by decide +kernel

private theorem names_0_0200 : ledger0200.coveredSlot ranks0200 0=true :=
  by decide +kernel

private theorem names_1_0200 : ledger0200.coveredSlot ranks0200 1=true :=
  by decide +kernel

private theorem names_2_0200 : ledger0200.coveredSlot ranks0200 2=true :=
  by decide +kernel

private theorem names_3_0200 : ledger0200.coveredSlot ranks0200 3=true :=
  by decide +kernel

private theorem names_4_0200 : ledger0200.coveredSlot ranks0200 4=true :=
  by decide +kernel

private theorem names_5_0200 : ledger0200.coveredSlot ranks0200 5=true :=
  by decide +kernel

private theorem names_6_0200 : ledger0200.coveredSlot ranks0200 6=true :=
  by decide +kernel

private theorem names_7_0200 : ledger0200.coveredSlot ranks0200 7=true :=
  by decide +kernel

private theorem checkedSlots0200 : ledger0200.slotChecks ranks0200=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0200.sortedSlot ranks0200 u && ledger0200.coveredSlot ranks0200 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0200,names_0_0200⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0200,names_1_0200⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0200,names_2_0200⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0200,names_3_0200⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0200,names_4_0200⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0200,names_5_0200⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0200,names_6_0200⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0200,names_7_0200⟩)

private theorem pair0_2_0200 : ledger0200.rawTestPair ranks0200 0 2=true :=
  by decide +kernel

private theorem pairs0_0200 : (List.finRange 8).all (ledger0200.rawTestPair ranks0200 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0200.rawTestPair ranks0200 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0200 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0200 : (List.finRange 8).all (ledger0200.rawTestPair ranks0200 1)=true :=
  by decide +kernel

private theorem pair2_3_0200 : ledger0200.rawTestPair ranks0200 2 3=true :=
  by decide +kernel

private theorem pair2_4_0200 : ledger0200.rawTestPair ranks0200 2 4=true :=
  by decide +kernel

private theorem pair2_5_0200 : ledger0200.rawTestPair ranks0200 2 5=true :=
  by decide +kernel

private theorem pair2_6_0200 : ledger0200.rawTestPair ranks0200 2 6=true :=
  by decide +kernel

private theorem pair2_7_0200 : ledger0200.rawTestPair ranks0200 2 7=true :=
  by decide +kernel

private theorem pairs2_0200 : (List.finRange 8).all (ledger0200.rawTestPair ranks0200 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0200.rawTestPair ranks0200 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0200 pair2_4_0200 pair2_5_0200 pair2_6_0200 pair2_7_0200

private theorem pairs3_0200 : (List.finRange 8).all (ledger0200.rawTestPair ranks0200 3)=true :=
  by decide +kernel

private theorem pairs4_0200 : (List.finRange 8).all (ledger0200.rawTestPair ranks0200 4)=true :=
  by decide +kernel

private theorem pairs5_0200 : (List.finRange 8).all (ledger0200.rawTestPair ranks0200 5)=true :=
  by decide +kernel

private theorem pairs6_0200 : (List.finRange 8).all (ledger0200.rawTestPair ranks0200 6)=true :=
  by decide +kernel

private theorem pairs7_0200 : (List.finRange 8).all (ledger0200.rawTestPair ranks0200 7)=true :=
  by decide +kernel

private theorem tail_0_0200 : ledger0200.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0200 : ledger0200.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0200 : ledger0200.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0200 : ledger0200.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0200 : ledger0200.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0200 : ledger0200.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0200 : ledger0200.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0200 : ledger0200.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0200 : ledger0200.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0200 : ledger0200.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0200 : ledger0200.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0200 : ledger0200.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0200 : ledger0200.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0200 : ledger0200.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0200 : ledger0200.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0200 : ledger0200.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0200 : ledger0200.searchHeader ranks0200=true :=
  ledger0200.header_of_parts ranks0200 checkedSlots0200
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0200.rawTestPair ranks0200 u)) pairs0_0200 pairs1_0200 pairs2_0200 pairs3_0200 pairs4_0200 pairs5_0200 pairs6_0200 pairs7_0200)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0200.tailWindow) tail_0_0200 tail_1_0200 tail_2_0200 tail_3_0200 tail_4_0200 tail_5_0200 tail_6_0200 tail_7_0200 tail_8_0200 tail_9_0200 tail_10_0200 tail_11_0200 tail_12_0200 tail_13_0200 tail_14_0200 tail_15_0200)

private def state0200_0000 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(3,0,2),(4,1,4)],[0,2,5,6,7],705634304⟩

private theorem verified0200_0000 : state0200_0000.Tested ledger0200 ranks0200 :=
  by decide +kernel

private def state0200_0001 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,0,2)],[0,2,4,5,6,7],491528192⟩

private def saved0200_0001 : PriceSearch.Saved ledger0200 ranks0200 :=
  PriceSearch.Saved.insert state0200_0000 verified0200_0000 (
    PriceSearch.Saved.empty ledger0200 ranks0200)

private theorem verified0200_0001 : state0200_0001.Tested ledger0200 ranks0200 :=
  saved0200_0001.completes state0200_0001 (by decide +kernel)

private def state0200_0002 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(3,0,10)],[0,2,4,5,6,7],430952448⟩

private theorem verified0200_0002 : state0200_0002.Tested ledger0200 ranks0200 :=
  by decide +kernel

private def state0200_0003 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,0,4)],[0,2,4,5,6,7],434485248⟩

private theorem verified0200_0003 : state0200_0003.Tested ledger0200 ranks0200 :=
  by decide +kernel

private def state0200_0004 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,0,3)],[0,2,4,5,6,7],433502208⟩

private theorem verified0200_0004 : state0200_0004.Tested ledger0200 ranks0200 :=
  by decide +kernel

private def state0200_0005 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,0,6)],[0,2,4,5,6,7],426651648⟩

private theorem verified0200_0005 : state0200_0005.Tested ledger0200 ranks0200 :=
  by decide +kernel

private def state0200_0006 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,1)],[0,2,3,4,5,6,7],257114112⟩

private def saved0200_0006 : PriceSearch.Saved ledger0200 ranks0200 :=
  PriceSearch.Saved.insert state0200_0001 verified0200_0001 (
    PriceSearch.Saved.insert state0200_0002 verified0200_0002 (
    PriceSearch.Saved.insert state0200_0003 verified0200_0003 (
    PriceSearch.Saved.insert state0200_0004 verified0200_0004 (
    PriceSearch.Saved.insert state0200_0005 verified0200_0005 (
    PriceSearch.Saved.empty ledger0200 ranks0200)))))

private theorem verified0200_0006 : state0200_0006.Tested ledger0200 ranks0200 :=
  saved0200_0006.completes state0200_0006 (by decide +kernel)

private def state0200_0007 : PriceSearch.SearchPosition := ledger0200.rootPosition

private def saved0200_0007 : PriceSearch.Saved ledger0200 ranks0200 :=
  PriceSearch.Saved.insert state0200_0006 verified0200_0006 (
    PriceSearch.Saved.empty ledger0200 ranks0200)

private theorem verified0200_0007 : state0200_0007.Tested ledger0200 ranks0200 :=
  saved0200_0007.completes state0200_0007 (by decide +kernel)

theorem covered0200 : ledger0200.Certificate :=
  ledger0200.certificate_search ranks0200 checkedHeader0200 verified0200_0007

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0209 : ledger0209.sortedSlot ranks0209 0=true :=
  by decide +kernel

private theorem ordered_1_0209 : ledger0209.sortedSlot ranks0209 1=true :=
  by decide +kernel

private theorem ordered_2_0209 : ledger0209.sortedSlot ranks0209 2=true :=
  by decide +kernel

private theorem ordered_3_0209 : ledger0209.sortedSlot ranks0209 3=true :=
  by decide +kernel

private theorem ordered_4_0209 : ledger0209.sortedSlot ranks0209 4=true :=
  by decide +kernel

private theorem ordered_5_0209 : ledger0209.sortedSlot ranks0209 5=true :=
  by decide +kernel

private theorem ordered_6_0209 : ledger0209.sortedSlot ranks0209 6=true :=
  by decide +kernel

private theorem ordered_7_0209 : ledger0209.sortedSlot ranks0209 7=true :=
  by decide +kernel

private theorem names_0_0209 : ledger0209.coveredSlot ranks0209 0=true :=
  by decide +kernel

private theorem names_1_0209 : ledger0209.coveredSlot ranks0209 1=true :=
  by decide +kernel

private theorem names_2_0209 : ledger0209.coveredSlot ranks0209 2=true :=
  by decide +kernel

private theorem names_3_0209 : ledger0209.coveredSlot ranks0209 3=true :=
  by decide +kernel

private theorem names_4_0209 : ledger0209.coveredSlot ranks0209 4=true :=
  by decide +kernel

private theorem names_5_0209 : ledger0209.coveredSlot ranks0209 5=true :=
  by decide +kernel

private theorem names_6_0209 : ledger0209.coveredSlot ranks0209 6=true :=
  by decide +kernel

private theorem names_7_0209 : ledger0209.coveredSlot ranks0209 7=true :=
  by decide +kernel

private theorem checkedSlots0209 : ledger0209.slotChecks ranks0209=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0209.sortedSlot ranks0209 u && ledger0209.coveredSlot ranks0209 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0209,names_0_0209⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0209,names_1_0209⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0209,names_2_0209⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0209,names_3_0209⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0209,names_4_0209⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0209,names_5_0209⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0209,names_6_0209⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0209,names_7_0209⟩)

private theorem pair0_1_0209 : ledger0209.rawTestPair ranks0209 0 1=true :=
  by decide +kernel

private theorem pair0_2_0209 : ledger0209.rawTestPair ranks0209 0 2=true :=
  by decide +kernel

private theorem pair0_3_0209 : ledger0209.rawTestPair ranks0209 0 3=true :=
  by decide +kernel

private theorem pair0_4_0209 : ledger0209.rawTestPair ranks0209 0 4=true :=
  by decide +kernel

private theorem pair0_5_0209 : ledger0209.rawTestPair ranks0209 0 5=true :=
  by decide +kernel

private theorem pair0_6_0209 : ledger0209.rawTestPair ranks0209 0 6=true :=
  by decide +kernel

private theorem pair0_7_0209 : ledger0209.rawTestPair ranks0209 0 7=true :=
  by decide +kernel

private theorem pairs0_0209 : (List.finRange 8).all (ledger0209.rawTestPair ranks0209 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0209.rawTestPair ranks0209 0)
    (by decide +kernel) pair0_1_0209 pair0_2_0209 pair0_3_0209 pair0_4_0209 pair0_5_0209 pair0_6_0209 pair0_7_0209

private theorem pairs1_0209 : (List.finRange 8).all (ledger0209.rawTestPair ranks0209 1)=true :=
  by decide +kernel

private theorem pairs2_0209 : (List.finRange 8).all (ledger0209.rawTestPair ranks0209 2)=true :=
  by decide +kernel

private theorem pairs3_0209 : (List.finRange 8).all (ledger0209.rawTestPair ranks0209 3)=true :=
  by decide +kernel

private theorem pairs4_0209 : (List.finRange 8).all (ledger0209.rawTestPair ranks0209 4)=true :=
  by decide +kernel

private theorem pairs5_0209 : (List.finRange 8).all (ledger0209.rawTestPair ranks0209 5)=true :=
  by decide +kernel

private theorem pairs6_0209 : (List.finRange 8).all (ledger0209.rawTestPair ranks0209 6)=true :=
  by decide +kernel

private theorem pairs7_0209 : (List.finRange 8).all (ledger0209.rawTestPair ranks0209 7)=true :=
  by decide +kernel

private theorem tail_0_0209 : ledger0209.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0209 : ledger0209.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0209 : ledger0209.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0209 : ledger0209.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0209 : ledger0209.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0209 : ledger0209.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0209 : ledger0209.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0209 : ledger0209.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0209 : ledger0209.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0209 : ledger0209.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0209 : ledger0209.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0209 : ledger0209.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0209 : ledger0209.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0209 : ledger0209.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0209 : ledger0209.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0209 : ledger0209.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0209 : ledger0209.searchHeader ranks0209=true :=
  ledger0209.header_of_parts ranks0209 checkedSlots0209
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0209.rawTestPair ranks0209 u)) pairs0_0209 pairs1_0209 pairs2_0209 pairs3_0209 pairs4_0209 pairs5_0209 pairs6_0209 pairs7_0209)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0209.tailWindow) tail_0_0209 tail_1_0209 tail_2_0209 tail_3_0209 tail_4_0209 tail_5_0209 tail_6_0209 tail_7_0209 tail_8_0209 tail_9_0209 tail_10_0209 tail_11_0209 tail_12_0209 tail_13_0209 tail_14_0209 tail_15_0209)

private def state0209_0000 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,1,3)],[0,1,2,5,6,7],488644608⟩

private theorem verified0209_0000 : state0209_0000.Tested ledger0209 ranks0209 :=
  by decide +kernel

private def state0209_0001 : PriceSearch.SearchPosition := ledger0209.rootPosition

private def saved0209_0001 : PriceSearch.Saved ledger0209 ranks0209 :=
  PriceSearch.Saved.insert state0209_0000 verified0209_0000 (
    PriceSearch.Saved.empty ledger0209 ranks0209)

private theorem verified0209_0001 : state0209_0001.Tested ledger0209 ranks0209 :=
  saved0209_0001.completes state0209_0001 (by decide +kernel)

theorem covered0209 : ledger0209.Certificate :=
  ledger0209.certificate_search ranks0209 checkedHeader0209 verified0209_0001

private theorem ordered_0_0212 : ledger0212.sortedSlot ranks0212 0=true :=
  by decide +kernel

private theorem ordered_1_0212 : ledger0212.sortedSlot ranks0212 1=true :=
  by decide +kernel

private theorem ordered_2_0212 : ledger0212.sortedSlot ranks0212 2=true :=
  by decide +kernel

private theorem ordered_3_0212 : ledger0212.sortedSlot ranks0212 3=true :=
  by decide +kernel

private theorem ordered_4_0212 : ledger0212.sortedSlot ranks0212 4=true :=
  by decide +kernel

private theorem ordered_5_0212 : ledger0212.sortedSlot ranks0212 5=true :=
  by decide +kernel

private theorem ordered_6_0212 : ledger0212.sortedSlot ranks0212 6=true :=
  by decide +kernel

private theorem ordered_7_0212 : ledger0212.sortedSlot ranks0212 7=true :=
  by decide +kernel

private theorem names_0_0212 : ledger0212.coveredSlot ranks0212 0=true :=
  by decide +kernel

private theorem names_1_0212 : ledger0212.coveredSlot ranks0212 1=true :=
  by decide +kernel

private theorem names_2_0212 : ledger0212.coveredSlot ranks0212 2=true :=
  by decide +kernel

private theorem names_3_0212 : ledger0212.coveredSlot ranks0212 3=true :=
  by decide +kernel

private theorem names_4_0212 : ledger0212.coveredSlot ranks0212 4=true :=
  by decide +kernel

private theorem names_5_0212 : ledger0212.coveredSlot ranks0212 5=true :=
  by decide +kernel

private theorem names_6_0212 : ledger0212.coveredSlot ranks0212 6=true :=
  by decide +kernel

private theorem names_7_0212 : ledger0212.coveredSlot ranks0212 7=true :=
  by decide +kernel

private theorem checkedSlots0212 : ledger0212.slotChecks ranks0212=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0212.sortedSlot ranks0212 u && ledger0212.coveredSlot ranks0212 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0212,names_0_0212⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0212,names_1_0212⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0212,names_2_0212⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0212,names_3_0212⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0212,names_4_0212⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0212,names_5_0212⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0212,names_6_0212⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0212,names_7_0212⟩)

private theorem pair0_2_0212 : ledger0212.rawTestPair ranks0212 0 2=true :=
  by decide +kernel

private theorem pairs0_0212 : (List.finRange 8).all (ledger0212.rawTestPair ranks0212 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0212.rawTestPair ranks0212 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0212 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0212 : (List.finRange 8).all (ledger0212.rawTestPair ranks0212 1)=true :=
  by decide +kernel

private theorem pair2_3_0212 : ledger0212.rawTestPair ranks0212 2 3=true :=
  by decide +kernel

private theorem pair2_4_0212 : ledger0212.rawTestPair ranks0212 2 4=true :=
  by decide +kernel

private theorem pair2_5_0212 : ledger0212.rawTestPair ranks0212 2 5=true :=
  by decide +kernel

private theorem pair2_6_0212 : ledger0212.rawTestPair ranks0212 2 6=true :=
  by decide +kernel

private theorem pair2_7_0212 : ledger0212.rawTestPair ranks0212 2 7=true :=
  by decide +kernel

private theorem pairs2_0212 : (List.finRange 8).all (ledger0212.rawTestPair ranks0212 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0212.rawTestPair ranks0212 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0212 pair2_4_0212 pair2_5_0212 pair2_6_0212 pair2_7_0212

private theorem pairs3_0212 : (List.finRange 8).all (ledger0212.rawTestPair ranks0212 3)=true :=
  by decide +kernel

private theorem pairs4_0212 : (List.finRange 8).all (ledger0212.rawTestPair ranks0212 4)=true :=
  by decide +kernel

private theorem pairs5_0212 : (List.finRange 8).all (ledger0212.rawTestPair ranks0212 5)=true :=
  by decide +kernel

private theorem pairs6_0212 : (List.finRange 8).all (ledger0212.rawTestPair ranks0212 6)=true :=
  by decide +kernel

private theorem pairs7_0212 : (List.finRange 8).all (ledger0212.rawTestPair ranks0212 7)=true :=
  by decide +kernel

private theorem tail_0_0212 : ledger0212.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0212 : ledger0212.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0212 : ledger0212.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0212 : ledger0212.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0212 : ledger0212.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0212 : ledger0212.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0212 : ledger0212.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0212 : ledger0212.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0212 : ledger0212.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0212 : ledger0212.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0212 : ledger0212.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0212 : ledger0212.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0212 : ledger0212.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0212 : ledger0212.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0212 : ledger0212.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0212 : ledger0212.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0212 : ledger0212.searchHeader ranks0212=true :=
  ledger0212.header_of_parts ranks0212 checkedSlots0212
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0212.rawTestPair ranks0212 u)) pairs0_0212 pairs1_0212 pairs2_0212 pairs3_0212 pairs4_0212 pairs5_0212 pairs6_0212 pairs7_0212)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0212.tailWindow) tail_0_0212 tail_1_0212 tail_2_0212 tail_3_0212 tail_4_0212 tail_5_0212 tail_6_0212 tail_7_0212 tail_8_0212 tail_9_0212 tail_10_0212 tail_11_0212 tail_12_0212 tail_13_0212 tail_14_0212 tail_15_0212)

private def state0212_0000 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(5,0,3)],[0,2,3,6,7],694001664⟩

private theorem verified0212_0000 : state0212_0000.Tested ledger0212 ranks0212 :=
  by decide +kernel

private def state0212_0001 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,4)],[0,2,3,5,6,7],475803648⟩

private def saved0212_0001 : PriceSearch.Saved ledger0212 ranks0212 :=
  PriceSearch.Saved.insert state0212_0000 verified0212_0000 (
    PriceSearch.Saved.empty ledger0212 ranks0212)

private theorem verified0212_0001 : state0212_0001.Tested ledger0212 ranks0212 :=
  saved0212_0001.completes state0212_0001 (by decide +kernel)

private def state0212_0002 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(4,1,10)],[0,2,3,5,6,7],428740608⟩

private theorem verified0212_0002 : state0212_0002.Tested ledger0212 ranks0212 :=
  by decide +kernel

private def state0212_0003 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,6)],[0,2,3,5,6,7],425422848⟩

private theorem verified0212_0003 : state0212_0003.Tested ledger0212 ranks0212 :=
  by decide +kernel

private def state0212_0004 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,8)],[0,2,3,5,6,7],425883648⟩

private theorem verified0212_0004 : state0212_0004.Tested ledger0212 ranks0212 :=
  by decide +kernel

private def state0212_0005 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,5)],[0,2,3,5,6,7],423180288⟩

private theorem verified0212_0005 : state0212_0005.Tested ledger0212 ranks0212 :=
  by decide +kernel

private def state0212_0006 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,1)],[0,2,3,4,5,6,7],257114112⟩

private def saved0212_0006 : PriceSearch.Saved ledger0212 ranks0212 :=
  PriceSearch.Saved.insert state0212_0001 verified0212_0001 (
    PriceSearch.Saved.insert state0212_0002 verified0212_0002 (
    PriceSearch.Saved.insert state0212_0003 verified0212_0003 (
    PriceSearch.Saved.insert state0212_0004 verified0212_0004 (
    PriceSearch.Saved.insert state0212_0005 verified0212_0005 (
    PriceSearch.Saved.empty ledger0212 ranks0212)))))

private theorem verified0212_0006 : state0212_0006.Tested ledger0212 ranks0212 :=
  saved0212_0006.completes state0212_0006 (by decide +kernel)

private def state0212_0007 : PriceSearch.SearchPosition := ledger0212.rootPosition

private def saved0212_0007 : PriceSearch.Saved ledger0212 ranks0212 :=
  PriceSearch.Saved.insert state0212_0006 verified0212_0006 (
    PriceSearch.Saved.empty ledger0212 ranks0212)

private theorem verified0212_0007 : state0212_0007.Tested ledger0212 ranks0212 :=
  saved0212_0007.completes state0212_0007 (by decide +kernel)

theorem covered0212 : ledger0212.Certificate :=
  ledger0212.certificate_search ranks0212 checkedHeader0212 verified0212_0007

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0206 : ledger0206.sortedSlot ranks0206 0=true :=
  by decide +kernel

private theorem ordered_1_0206 : ledger0206.sortedSlot ranks0206 1=true :=
  by decide +kernel

private theorem ordered_2_0206 : ledger0206.sortedSlot ranks0206 2=true :=
  by decide +kernel

private theorem ordered_3_0206 : ledger0206.sortedSlot ranks0206 3=true :=
  by decide +kernel

private theorem ordered_4_0206 : ledger0206.sortedSlot ranks0206 4=true :=
  by decide +kernel

private theorem ordered_5_0206 : ledger0206.sortedSlot ranks0206 5=true :=
  by decide +kernel

private theorem ordered_6_0206 : ledger0206.sortedSlot ranks0206 6=true :=
  by decide +kernel

private theorem ordered_7_0206 : ledger0206.sortedSlot ranks0206 7=true :=
  by decide +kernel

private theorem names_0_0206 : ledger0206.coveredSlot ranks0206 0=true :=
  by decide +kernel

private theorem names_1_0206 : ledger0206.coveredSlot ranks0206 1=true :=
  by decide +kernel

private theorem names_2_0206 : ledger0206.coveredSlot ranks0206 2=true :=
  by decide +kernel

private theorem names_3_0206 : ledger0206.coveredSlot ranks0206 3=true :=
  by decide +kernel

private theorem names_4_0206 : ledger0206.coveredSlot ranks0206 4=true :=
  by decide +kernel

private theorem names_5_0206 : ledger0206.coveredSlot ranks0206 5=true :=
  by decide +kernel

private theorem names_6_0206 : ledger0206.coveredSlot ranks0206 6=true :=
  by decide +kernel

private theorem names_7_0206 : ledger0206.coveredSlot ranks0206 7=true :=
  by decide +kernel

private theorem checkedSlots0206 : ledger0206.slotChecks ranks0206=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0206.sortedSlot ranks0206 u && ledger0206.coveredSlot ranks0206 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0206,names_0_0206⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0206,names_1_0206⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0206,names_2_0206⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0206,names_3_0206⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0206,names_4_0206⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0206,names_5_0206⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0206,names_6_0206⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0206,names_7_0206⟩)

private theorem pairs0_0206 : (List.finRange 8).all (ledger0206.rawTestPair ranks0206 0)=true :=
  by decide +kernel

private theorem pairs1_0206 : (List.finRange 8).all (ledger0206.rawTestPair ranks0206 1)=true :=
  by decide +kernel

private theorem pair2_3_0206 : ledger0206.rawTestPair ranks0206 2 3=true :=
  by decide +kernel

private theorem pair2_6_0206 : ledger0206.rawTestPair ranks0206 2 6=true :=
  by decide +kernel

private theorem pair2_7_0206 : ledger0206.rawTestPair ranks0206 2 7=true :=
  by decide +kernel

private theorem pairs2_0206 : (List.finRange 8).all (ledger0206.rawTestPair ranks0206 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0206.rawTestPair ranks0206 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0206 (by decide +kernel) (by decide +kernel) pair2_6_0206 pair2_7_0206

private theorem pairs3_0206 : (List.finRange 8).all (ledger0206.rawTestPair ranks0206 3)=true :=
  by decide +kernel

private theorem pairs4_0206 : (List.finRange 8).all (ledger0206.rawTestPair ranks0206 4)=true :=
  by decide +kernel

private theorem pairs5_0206 : (List.finRange 8).all (ledger0206.rawTestPair ranks0206 5)=true :=
  by decide +kernel

private theorem pairs6_0206 : (List.finRange 8).all (ledger0206.rawTestPair ranks0206 6)=true :=
  by decide +kernel

private theorem pairs7_0206 : (List.finRange 8).all (ledger0206.rawTestPair ranks0206 7)=true :=
  by decide +kernel

private theorem tail_0_0206 : ledger0206.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0206 : ledger0206.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0206 : ledger0206.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0206 : ledger0206.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0206 : ledger0206.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0206 : ledger0206.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0206 : ledger0206.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0206 : ledger0206.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0206 : ledger0206.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0206 : ledger0206.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0206 : ledger0206.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0206 : ledger0206.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0206 : ledger0206.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0206 : ledger0206.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0206 : ledger0206.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0206 : ledger0206.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0206 : ledger0206.searchHeader ranks0206=true :=
  ledger0206.header_of_parts ranks0206 checkedSlots0206
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0206.rawTestPair ranks0206 u)) pairs0_0206 pairs1_0206 pairs2_0206 pairs3_0206 pairs4_0206 pairs5_0206 pairs6_0206 pairs7_0206)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0206.tailWindow) tail_0_0206 tail_1_0206 tail_2_0206 tail_3_0206 tail_4_0206 tail_5_0206 tail_6_0206 tail_7_0206 tail_8_0206 tail_9_0206 tail_10_0206 tail_11_0206 tail_12_0206 tail_13_0206 tail_14_0206 tail_15_0206)

private def state0206_0000 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,4),(3,0,2)],[0,1,2,5,6,7],465174528⟩

private theorem verified0206_0000 : state0206_0000.Tested ledger0206 ranks0206 :=
  by decide +kernel

private def state0206_0001 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,4)],[0,1,2,3,5,6,7],240893952⟩

private def saved0206_0001 : PriceSearch.Saved ledger0206 ranks0206 :=
  PriceSearch.Saved.insert state0206_0000 verified0206_0000 (
    PriceSearch.Saved.empty ledger0206 ranks0206)

private theorem verified0206_0001 : state0206_0001.Tested ledger0206 ranks0206 :=
  saved0206_0001.completes state0206_0001 (by decide +kernel)

private def state0206_0002 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,2)],[0,1,2,3,5,6,7],229613568⟩

private theorem verified0206_0002 : state0206_0002.Tested ledger0206 ranks0206 :=
  by decide +kernel

private def state0206_0003 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,3)],[0,1,2,3,5,6,7],220643328⟩

private theorem verified0206_0003 : state0206_0003.Tested ledger0206 ranks0206 :=
  by decide +kernel

private def state0206_0004 : PriceSearch.SearchPosition := ⟨7,10,[(4,1,9)],[0,1,2,3,5,6,7],213086208⟩

private theorem verified0206_0004 : state0206_0004.Tested ledger0206 ranks0206 :=
  by decide +kernel

private def state0206_0005 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,8)],[0,1,2,3,5,6,7],218062848⟩

private theorem verified0206_0005 : state0206_0005.Tested ledger0206 ranks0206 :=
  by decide +kernel

private def state0206_0006 : PriceSearch.SearchPosition := ledger0206.rootPosition

private def saved0206_0006 : PriceSearch.Saved ledger0206 ranks0206 :=
  PriceSearch.Saved.insert state0206_0001 verified0206_0001 (
    PriceSearch.Saved.insert state0206_0002 verified0206_0002 (
    PriceSearch.Saved.insert state0206_0003 verified0206_0003 (
    PriceSearch.Saved.insert state0206_0004 verified0206_0004 (
    PriceSearch.Saved.insert state0206_0005 verified0206_0005 (
    PriceSearch.Saved.empty ledger0206 ranks0206)))))

private theorem verified0206_0006 : state0206_0006.Tested ledger0206 ranks0206 :=
  saved0206_0006.completes state0206_0006 (by decide +kernel)

theorem covered0206 : ledger0206.Certificate :=
  ledger0206.certificate_search ranks0206 checkedHeader0206 verified0206_0006

end Levine.BookPair.PriceChecks
