import Levine.BookPairPriceData.Part037
import Levine.BookPairPriceData.Part038
import Levine.BookPairPriceRankData.Part037
import Levine.BookPairPriceRankData.Part038
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0610 : ledger0610.sortedSlot ranks0610 0=true :=
  by decide +kernel

private theorem ordered_1_0610 : ledger0610.sortedSlot ranks0610 1=true :=
  by decide +kernel

private theorem ordered_2_0610 : ledger0610.sortedSlot ranks0610 2=true :=
  by decide +kernel

private theorem ordered_3_0610 : ledger0610.sortedSlot ranks0610 3=true :=
  by decide +kernel

private theorem ordered_4_0610 : ledger0610.sortedSlot ranks0610 4=true :=
  by decide +kernel

private theorem ordered_5_0610 : ledger0610.sortedSlot ranks0610 5=true :=
  by decide +kernel

private theorem ordered_6_0610 : ledger0610.sortedSlot ranks0610 6=true :=
  by decide +kernel

private theorem ordered_7_0610 : ledger0610.sortedSlot ranks0610 7=true :=
  by decide +kernel

private theorem names_0_0610 : ledger0610.coveredSlot ranks0610 0=true :=
  by decide +kernel

private theorem names_1_0610 : ledger0610.coveredSlot ranks0610 1=true :=
  by decide +kernel

private theorem names_2_0610 : ledger0610.coveredSlot ranks0610 2=true :=
  by decide +kernel

private theorem names_3_0610 : ledger0610.coveredSlot ranks0610 3=true :=
  by decide +kernel

private theorem names_4_0610 : ledger0610.coveredSlot ranks0610 4=true :=
  by decide +kernel

private theorem names_5_0610 : ledger0610.coveredSlot ranks0610 5=true :=
  by decide +kernel

private theorem names_6_0610 : ledger0610.coveredSlot ranks0610 6=true :=
  by decide +kernel

private theorem names_7_0610 : ledger0610.coveredSlot ranks0610 7=true :=
  by decide +kernel

private theorem checkedSlots0610 : ledger0610.slotChecks ranks0610=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0610.sortedSlot ranks0610 u && ledger0610.coveredSlot ranks0610 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0610,names_0_0610⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0610,names_1_0610⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0610,names_2_0610⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0610,names_3_0610⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0610,names_4_0610⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0610,names_5_0610⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0610,names_6_0610⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0610,names_7_0610⟩)

private theorem pair0_2_0610 : ledger0610.rawTestPair ranks0610 0 2=true :=
  by decide +kernel

private theorem pairs0_0610 : (List.finRange 8).all (ledger0610.rawTestPair ranks0610 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0610.rawTestPair ranks0610 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0610 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0610 : (List.finRange 8).all (ledger0610.rawTestPair ranks0610 1)=true :=
  by decide +kernel

private theorem pairs2_0610 : (List.finRange 8).all (ledger0610.rawTestPair ranks0610 2)=true :=
  by decide +kernel

private theorem pairs3_0610 : (List.finRange 8).all (ledger0610.rawTestPair ranks0610 3)=true :=
  by decide +kernel

private theorem pairs4_0610 : (List.finRange 8).all (ledger0610.rawTestPair ranks0610 4)=true :=
  by decide +kernel

private theorem pairs5_0610 : (List.finRange 8).all (ledger0610.rawTestPair ranks0610 5)=true :=
  by decide +kernel

private theorem pairs6_0610 : (List.finRange 8).all (ledger0610.rawTestPair ranks0610 6)=true :=
  by decide +kernel

private theorem pairs7_0610 : (List.finRange 8).all (ledger0610.rawTestPair ranks0610 7)=true :=
  by decide +kernel

private theorem tail_0_0610 : ledger0610.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0610 : ledger0610.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0610 : ledger0610.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0610 : ledger0610.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0610 : ledger0610.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0610 : ledger0610.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0610 : ledger0610.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0610 : ledger0610.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0610 : ledger0610.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0610 : ledger0610.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0610 : ledger0610.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0610 : ledger0610.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0610 : ledger0610.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0610 : ledger0610.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0610 : ledger0610.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0610 : ledger0610.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0610 : ledger0610.searchHeader ranks0610=true :=
  ledger0610.header_of_parts ranks0610 checkedSlots0610
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0610.rawTestPair ranks0610 u)) pairs0_0610 pairs1_0610 pairs2_0610 pairs3_0610 pairs4_0610 pairs5_0610 pairs6_0610 pairs7_0610)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0610.tailWindow) tail_0_0610 tail_1_0610 tail_2_0610 tail_3_0610 tail_4_0610 tail_5_0610 tail_6_0610 tail_7_0610 tail_8_0610 tail_9_0610 tail_10_0610 tail_11_0610 tail_12_0610 tail_13_0610 tail_14_0610 tail_15_0610)

theorem covered0610 : ledger0610.Certificate :=
  ledger0610.certificate_search ranks0610 checkedHeader0610 (by decide +kernel)

private theorem ordered_0_0558 : ledger0558.sortedSlot ranks0558 0=true :=
  by decide +kernel

private theorem ordered_1_0558 : ledger0558.sortedSlot ranks0558 1=true :=
  by decide +kernel

private theorem ordered_2_0558 : ledger0558.sortedSlot ranks0558 2=true :=
  by decide +kernel

private theorem ordered_3_0558 : ledger0558.sortedSlot ranks0558 3=true :=
  by decide +kernel

private theorem ordered_4_0558 : ledger0558.sortedSlot ranks0558 4=true :=
  by decide +kernel

private theorem ordered_5_0558 : ledger0558.sortedSlot ranks0558 5=true :=
  by decide +kernel

private theorem ordered_6_0558 : ledger0558.sortedSlot ranks0558 6=true :=
  by decide +kernel

private theorem ordered_7_0558 : ledger0558.sortedSlot ranks0558 7=true :=
  by decide +kernel

private theorem names_0_0558 : ledger0558.coveredSlot ranks0558 0=true :=
  by decide +kernel

private theorem names_1_0558 : ledger0558.coveredSlot ranks0558 1=true :=
  by decide +kernel

private theorem names_2_0558 : ledger0558.coveredSlot ranks0558 2=true :=
  by decide +kernel

private theorem names_3_0558 : ledger0558.coveredSlot ranks0558 3=true :=
  by decide +kernel

private theorem names_4_0558 : ledger0558.coveredSlot ranks0558 4=true :=
  by decide +kernel

private theorem names_5_0558 : ledger0558.coveredSlot ranks0558 5=true :=
  by decide +kernel

private theorem names_6_0558 : ledger0558.coveredSlot ranks0558 6=true :=
  by decide +kernel

private theorem names_7_0558 : ledger0558.coveredSlot ranks0558 7=true :=
  by decide +kernel

private theorem checkedSlots0558 : ledger0558.slotChecks ranks0558=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0558.sortedSlot ranks0558 u && ledger0558.coveredSlot ranks0558 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0558,names_0_0558⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0558,names_1_0558⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0558,names_2_0558⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0558,names_3_0558⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0558,names_4_0558⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0558,names_5_0558⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0558,names_6_0558⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0558,names_7_0558⟩)

private theorem pairs0_0558 : (List.finRange 8).all (ledger0558.rawTestPair ranks0558 0)=true :=
  by decide +kernel

private theorem pairs1_0558 : (List.finRange 8).all (ledger0558.rawTestPair ranks0558 1)=true :=
  by decide +kernel

private theorem pair2_3_0558 : ledger0558.rawTestPair ranks0558 2 3=true :=
  by decide +kernel

private theorem pair2_4_0558 : ledger0558.rawTestPair ranks0558 2 4=true :=
  by decide +kernel

private theorem pair2_5_0558 : ledger0558.rawTestPair ranks0558 2 5=true :=
  by decide +kernel

private theorem pair2_6_0558 : ledger0558.rawTestPair ranks0558 2 6=true :=
  by decide +kernel

private theorem pair2_7_0558 : ledger0558.rawTestPair ranks0558 2 7=true :=
  by decide +kernel

private theorem pairs2_0558 : (List.finRange 8).all (ledger0558.rawTestPair ranks0558 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0558.rawTestPair ranks0558 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0558 pair2_4_0558 pair2_5_0558 pair2_6_0558 pair2_7_0558

private theorem pairs3_0558 : (List.finRange 8).all (ledger0558.rawTestPair ranks0558 3)=true :=
  by decide +kernel

private theorem pairs4_0558 : (List.finRange 8).all (ledger0558.rawTestPair ranks0558 4)=true :=
  by decide +kernel

private theorem pairs5_0558 : (List.finRange 8).all (ledger0558.rawTestPair ranks0558 5)=true :=
  by decide +kernel

private theorem pairs6_0558 : (List.finRange 8).all (ledger0558.rawTestPair ranks0558 6)=true :=
  by decide +kernel

private theorem pairs7_0558 : (List.finRange 8).all (ledger0558.rawTestPair ranks0558 7)=true :=
  by decide +kernel

private theorem tail_0_0558 : ledger0558.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0558 : ledger0558.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0558 : ledger0558.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0558 : ledger0558.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0558 : ledger0558.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0558 : ledger0558.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0558 : ledger0558.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0558 : ledger0558.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0558 : ledger0558.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0558 : ledger0558.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0558 : ledger0558.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0558 : ledger0558.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0558 : ledger0558.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0558 : ledger0558.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0558 : ledger0558.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0558 : ledger0558.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0558 : ledger0558.searchHeader ranks0558=true :=
  ledger0558.header_of_parts ranks0558 checkedSlots0558
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0558.rawTestPair ranks0558 u)) pairs0_0558 pairs1_0558 pairs2_0558 pairs3_0558 pairs4_0558 pairs5_0558 pairs6_0558 pairs7_0558)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0558.tailWindow) tail_0_0558 tail_1_0558 tail_2_0558 tail_3_0558 tail_4_0558 tail_5_0558 tail_6_0558 tail_7_0558 tail_8_0558 tail_9_0558 tail_10_0558 tail_11_0558 tail_12_0558 tail_13_0558 tail_14_0558 tail_15_0558)

theorem covered0558 : ledger0558.Certificate :=
  ledger0558.certificate_search ranks0558 checkedHeader0558 (by decide +kernel)

private theorem ordered_0_0692 : ledger0692.sortedSlot ranks0692 0=true :=
  by decide +kernel

private theorem ordered_1_0692 : ledger0692.sortedSlot ranks0692 1=true :=
  by decide +kernel

private theorem ordered_2_0692 : ledger0692.sortedSlot ranks0692 2=true :=
  by decide +kernel

private theorem ordered_3_0692 : ledger0692.sortedSlot ranks0692 3=true :=
  by decide +kernel

private theorem ordered_4_0692 : ledger0692.sortedSlot ranks0692 4=true :=
  by decide +kernel

private theorem ordered_5_0692 : ledger0692.sortedSlot ranks0692 5=true :=
  by decide +kernel

private theorem ordered_6_0692 : ledger0692.sortedSlot ranks0692 6=true :=
  by decide +kernel

private theorem ordered_7_0692 : ledger0692.sortedSlot ranks0692 7=true :=
  by decide +kernel

private theorem names_0_0692 : ledger0692.coveredSlot ranks0692 0=true :=
  by decide +kernel

private theorem names_1_0692 : ledger0692.coveredSlot ranks0692 1=true :=
  by decide +kernel

private theorem names_2_0692 : ledger0692.coveredSlot ranks0692 2=true :=
  by decide +kernel

private theorem names_3_0692 : ledger0692.coveredSlot ranks0692 3=true :=
  by decide +kernel

private theorem names_4_0692 : ledger0692.coveredSlot ranks0692 4=true :=
  by decide +kernel

private theorem names_5_0692 : ledger0692.coveredSlot ranks0692 5=true :=
  by decide +kernel

private theorem names_6_0692 : ledger0692.coveredSlot ranks0692 6=true :=
  by decide +kernel

private theorem names_7_0692 : ledger0692.coveredSlot ranks0692 7=true :=
  by decide +kernel

private theorem checkedSlots0692 : ledger0692.slotChecks ranks0692=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0692.sortedSlot ranks0692 u && ledger0692.coveredSlot ranks0692 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0692,names_0_0692⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0692,names_1_0692⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0692,names_2_0692⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0692,names_3_0692⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0692,names_4_0692⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0692,names_5_0692⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0692,names_6_0692⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0692,names_7_0692⟩)

private theorem pair0_1_0692 : ledger0692.rawTestPair ranks0692 0 1=true :=
  by decide +kernel

private theorem pair0_2_0692 : ledger0692.rawTestPair ranks0692 0 2=true :=
  by decide +kernel

private theorem pair0_3_0692 : ledger0692.rawTestPair ranks0692 0 3=true :=
  by decide +kernel

private theorem pair0_4_0692 : ledger0692.rawTestPair ranks0692 0 4=true :=
  by decide +kernel

private theorem pair0_5_0692 : ledger0692.rawTestPair ranks0692 0 5=true :=
  by decide +kernel

private theorem pair0_6_0692 : ledger0692.rawTestPair ranks0692 0 6=true :=
  by decide +kernel

private theorem pair0_7_0692 : ledger0692.rawTestPair ranks0692 0 7=true :=
  by decide +kernel

private theorem pairs0_0692 : (List.finRange 8).all (ledger0692.rawTestPair ranks0692 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0692.rawTestPair ranks0692 0)
    (by decide +kernel) pair0_1_0692 pair0_2_0692 pair0_3_0692 pair0_4_0692 pair0_5_0692 pair0_6_0692 pair0_7_0692

private theorem pairs1_0692 : (List.finRange 8).all (ledger0692.rawTestPair ranks0692 1)=true :=
  by decide +kernel

private theorem pairs2_0692 : (List.finRange 8).all (ledger0692.rawTestPair ranks0692 2)=true :=
  by decide +kernel

private theorem pairs3_0692 : (List.finRange 8).all (ledger0692.rawTestPair ranks0692 3)=true :=
  by decide +kernel

private theorem pairs4_0692 : (List.finRange 8).all (ledger0692.rawTestPair ranks0692 4)=true :=
  by decide +kernel

private theorem pairs5_0692 : (List.finRange 8).all (ledger0692.rawTestPair ranks0692 5)=true :=
  by decide +kernel

private theorem pairs6_0692 : (List.finRange 8).all (ledger0692.rawTestPair ranks0692 6)=true :=
  by decide +kernel

private theorem pairs7_0692 : (List.finRange 8).all (ledger0692.rawTestPair ranks0692 7)=true :=
  by decide +kernel

private theorem tail_0_0692 : ledger0692.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0692 : ledger0692.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0692 : ledger0692.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0692 : ledger0692.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0692 : ledger0692.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0692 : ledger0692.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0692 : ledger0692.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0692 : ledger0692.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0692 : ledger0692.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0692 : ledger0692.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0692 : ledger0692.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0692 : ledger0692.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0692 : ledger0692.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0692 : ledger0692.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0692 : ledger0692.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0692 : ledger0692.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0692 : ledger0692.searchHeader ranks0692=true :=
  ledger0692.header_of_parts ranks0692 checkedSlots0692
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0692.rawTestPair ranks0692 u)) pairs0_0692 pairs1_0692 pairs2_0692 pairs3_0692 pairs4_0692 pairs5_0692 pairs6_0692 pairs7_0692)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0692.tailWindow) tail_0_0692 tail_1_0692 tail_2_0692 tail_3_0692 tail_4_0692 tail_5_0692 tail_6_0692 tail_7_0692 tail_8_0692 tail_9_0692 tail_10_0692 tail_11_0692 tail_12_0692 tail_13_0692 tail_14_0692 tail_15_0692)

theorem covered0692 : ledger0692.Certificate :=
  ledger0692.certificate_search ranks0692 checkedHeader0692 (by decide +kernel)

private theorem ordered_0_0694 : ledger0694.sortedSlot ranks0694 0=true :=
  by decide +kernel

private theorem ordered_1_0694 : ledger0694.sortedSlot ranks0694 1=true :=
  by decide +kernel

private theorem ordered_2_0694 : ledger0694.sortedSlot ranks0694 2=true :=
  by decide +kernel

private theorem ordered_3_0694 : ledger0694.sortedSlot ranks0694 3=true :=
  by decide +kernel

private theorem ordered_4_0694 : ledger0694.sortedSlot ranks0694 4=true :=
  by decide +kernel

private theorem ordered_5_0694 : ledger0694.sortedSlot ranks0694 5=true :=
  by decide +kernel

private theorem ordered_6_0694 : ledger0694.sortedSlot ranks0694 6=true :=
  by decide +kernel

private theorem ordered_7_0694 : ledger0694.sortedSlot ranks0694 7=true :=
  by decide +kernel

private theorem names_0_0694 : ledger0694.coveredSlot ranks0694 0=true :=
  by decide +kernel

private theorem names_1_0694 : ledger0694.coveredSlot ranks0694 1=true :=
  by decide +kernel

private theorem names_2_0694 : ledger0694.coveredSlot ranks0694 2=true :=
  by decide +kernel

private theorem names_3_0694 : ledger0694.coveredSlot ranks0694 3=true :=
  by decide +kernel

private theorem names_4_0694 : ledger0694.coveredSlot ranks0694 4=true :=
  by decide +kernel

private theorem names_5_0694 : ledger0694.coveredSlot ranks0694 5=true :=
  by decide +kernel

private theorem names_6_0694 : ledger0694.coveredSlot ranks0694 6=true :=
  by decide +kernel

private theorem names_7_0694 : ledger0694.coveredSlot ranks0694 7=true :=
  by decide +kernel

private theorem checkedSlots0694 : ledger0694.slotChecks ranks0694=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0694.sortedSlot ranks0694 u && ledger0694.coveredSlot ranks0694 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0694,names_0_0694⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0694,names_1_0694⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0694,names_2_0694⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0694,names_3_0694⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0694,names_4_0694⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0694,names_5_0694⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0694,names_6_0694⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0694,names_7_0694⟩)

private theorem pairs0_0694 : (List.finRange 8).all (ledger0694.rawTestPair ranks0694 0)=true :=
  by decide +kernel

private theorem pairs1_0694 : (List.finRange 8).all (ledger0694.rawTestPair ranks0694 1)=true :=
  by decide +kernel

private theorem pair2_3_0694 : ledger0694.rawTestPair ranks0694 2 3=true :=
  by decide +kernel

private theorem pair2_4_0694 : ledger0694.rawTestPair ranks0694 2 4=true :=
  by decide +kernel

private theorem pair2_5_0694 : ledger0694.rawTestPair ranks0694 2 5=true :=
  by decide +kernel

private theorem pair2_6_0694 : ledger0694.rawTestPair ranks0694 2 6=true :=
  by decide +kernel

private theorem pair2_7_0694 : ledger0694.rawTestPair ranks0694 2 7=true :=
  by decide +kernel

private theorem pairs2_0694 : (List.finRange 8).all (ledger0694.rawTestPair ranks0694 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0694.rawTestPair ranks0694 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0694 pair2_4_0694 pair2_5_0694 pair2_6_0694 pair2_7_0694

private theorem pairs3_0694 : (List.finRange 8).all (ledger0694.rawTestPair ranks0694 3)=true :=
  by decide +kernel

private theorem pairs4_0694 : (List.finRange 8).all (ledger0694.rawTestPair ranks0694 4)=true :=
  by decide +kernel

private theorem pairs5_0694 : (List.finRange 8).all (ledger0694.rawTestPair ranks0694 5)=true :=
  by decide +kernel

private theorem pairs6_0694 : (List.finRange 8).all (ledger0694.rawTestPair ranks0694 6)=true :=
  by decide +kernel

private theorem pairs7_0694 : (List.finRange 8).all (ledger0694.rawTestPair ranks0694 7)=true :=
  by decide +kernel

private theorem tail_0_0694 : ledger0694.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0694 : ledger0694.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0694 : ledger0694.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0694 : ledger0694.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0694 : ledger0694.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0694 : ledger0694.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0694 : ledger0694.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0694 : ledger0694.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0694 : ledger0694.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0694 : ledger0694.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0694 : ledger0694.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0694 : ledger0694.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0694 : ledger0694.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0694 : ledger0694.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0694 : ledger0694.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0694 : ledger0694.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0694 : ledger0694.searchHeader ranks0694=true :=
  ledger0694.header_of_parts ranks0694 checkedSlots0694
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0694.rawTestPair ranks0694 u)) pairs0_0694 pairs1_0694 pairs2_0694 pairs3_0694 pairs4_0694 pairs5_0694 pairs6_0694 pairs7_0694)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0694.tailWindow) tail_0_0694 tail_1_0694 tail_2_0694 tail_3_0694 tail_4_0694 tail_5_0694 tail_6_0694 tail_7_0694 tail_8_0694 tail_9_0694 tail_10_0694 tail_11_0694 tail_12_0694 tail_13_0694 tail_14_0694 tail_15_0694)

theorem covered0694 : ledger0694.Certificate :=
  ledger0694.certificate_search ranks0694 checkedHeader0694 (by decide +kernel)

private theorem ordered_0_0699 : ledger0699.sortedSlot ranks0699 0=true :=
  by decide +kernel

private theorem ordered_1_0699 : ledger0699.sortedSlot ranks0699 1=true :=
  by decide +kernel

private theorem ordered_2_0699 : ledger0699.sortedSlot ranks0699 2=true :=
  by decide +kernel

private theorem ordered_3_0699 : ledger0699.sortedSlot ranks0699 3=true :=
  by decide +kernel

private theorem ordered_4_0699 : ledger0699.sortedSlot ranks0699 4=true :=
  by decide +kernel

private theorem ordered_5_0699 : ledger0699.sortedSlot ranks0699 5=true :=
  by decide +kernel

private theorem ordered_6_0699 : ledger0699.sortedSlot ranks0699 6=true :=
  by decide +kernel

private theorem ordered_7_0699 : ledger0699.sortedSlot ranks0699 7=true :=
  by decide +kernel

private theorem names_0_0699 : ledger0699.coveredSlot ranks0699 0=true :=
  by decide +kernel

private theorem names_1_0699 : ledger0699.coveredSlot ranks0699 1=true :=
  by decide +kernel

private theorem names_2_0699 : ledger0699.coveredSlot ranks0699 2=true :=
  by decide +kernel

private theorem names_3_0699 : ledger0699.coveredSlot ranks0699 3=true :=
  by decide +kernel

private theorem names_4_0699 : ledger0699.coveredSlot ranks0699 4=true :=
  by decide +kernel

private theorem names_5_0699 : ledger0699.coveredSlot ranks0699 5=true :=
  by decide +kernel

private theorem names_6_0699 : ledger0699.coveredSlot ranks0699 6=true :=
  by decide +kernel

private theorem names_7_0699 : ledger0699.coveredSlot ranks0699 7=true :=
  by decide +kernel

private theorem checkedSlots0699 : ledger0699.slotChecks ranks0699=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0699.sortedSlot ranks0699 u && ledger0699.coveredSlot ranks0699 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0699,names_0_0699⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0699,names_1_0699⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0699,names_2_0699⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0699,names_3_0699⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0699,names_4_0699⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0699,names_5_0699⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0699,names_6_0699⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0699,names_7_0699⟩)

private theorem pairs0_0699 : (List.finRange 8).all (ledger0699.rawTestPair ranks0699 0)=true :=
  by decide +kernel

private theorem pairs1_0699 : (List.finRange 8).all (ledger0699.rawTestPair ranks0699 1)=true :=
  by decide +kernel

private theorem pair2_3_0699 : ledger0699.rawTestPair ranks0699 2 3=true :=
  by decide +kernel

private theorem pair2_4_0699 : ledger0699.rawTestPair ranks0699 2 4=true :=
  by decide +kernel

private theorem pair2_5_0699 : ledger0699.rawTestPair ranks0699 2 5=true :=
  by decide +kernel

private theorem pair2_6_0699 : ledger0699.rawTestPair ranks0699 2 6=true :=
  by decide +kernel

private theorem pair2_7_0699 : ledger0699.rawTestPair ranks0699 2 7=true :=
  by decide +kernel

private theorem pairs2_0699 : (List.finRange 8).all (ledger0699.rawTestPair ranks0699 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0699.rawTestPair ranks0699 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0699 pair2_4_0699 pair2_5_0699 pair2_6_0699 pair2_7_0699

private theorem pairs3_0699 : (List.finRange 8).all (ledger0699.rawTestPair ranks0699 3)=true :=
  by decide +kernel

private theorem pairs4_0699 : (List.finRange 8).all (ledger0699.rawTestPair ranks0699 4)=true :=
  by decide +kernel

private theorem pairs5_0699 : (List.finRange 8).all (ledger0699.rawTestPair ranks0699 5)=true :=
  by decide +kernel

private theorem pairs6_0699 : (List.finRange 8).all (ledger0699.rawTestPair ranks0699 6)=true :=
  by decide +kernel

private theorem pairs7_0699 : (List.finRange 8).all (ledger0699.rawTestPair ranks0699 7)=true :=
  by decide +kernel

private theorem tail_0_0699 : ledger0699.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0699 : ledger0699.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0699 : ledger0699.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0699 : ledger0699.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0699 : ledger0699.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0699 : ledger0699.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0699 : ledger0699.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0699 : ledger0699.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0699 : ledger0699.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0699 : ledger0699.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0699 : ledger0699.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0699 : ledger0699.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0699 : ledger0699.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0699 : ledger0699.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0699 : ledger0699.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0699 : ledger0699.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0699 : ledger0699.searchHeader ranks0699=true :=
  ledger0699.header_of_parts ranks0699 checkedSlots0699
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0699.rawTestPair ranks0699 u)) pairs0_0699 pairs1_0699 pairs2_0699 pairs3_0699 pairs4_0699 pairs5_0699 pairs6_0699 pairs7_0699)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0699.tailWindow) tail_0_0699 tail_1_0699 tail_2_0699 tail_3_0699 tail_4_0699 tail_5_0699 tail_6_0699 tail_7_0699 tail_8_0699 tail_9_0699 tail_10_0699 tail_11_0699 tail_12_0699 tail_13_0699 tail_14_0699 tail_15_0699)

theorem covered0699 : ledger0699.Certificate :=
  ledger0699.certificate_search ranks0699 checkedHeader0699 (by decide +kernel)

private theorem ordered_0_0567 : ledger0567.sortedSlot ranks0567 0=true :=
  by decide +kernel

private theorem ordered_1_0567 : ledger0567.sortedSlot ranks0567 1=true :=
  by decide +kernel

private theorem ordered_2_0567 : ledger0567.sortedSlot ranks0567 2=true :=
  by decide +kernel

private theorem ordered_3_0567 : ledger0567.sortedSlot ranks0567 3=true :=
  by decide +kernel

private theorem ordered_4_0567 : ledger0567.sortedSlot ranks0567 4=true :=
  by decide +kernel

private theorem ordered_5_0567 : ledger0567.sortedSlot ranks0567 5=true :=
  by decide +kernel

private theorem ordered_6_0567 : ledger0567.sortedSlot ranks0567 6=true :=
  by decide +kernel

private theorem ordered_7_0567 : ledger0567.sortedSlot ranks0567 7=true :=
  by decide +kernel

private theorem names_0_0567 : ledger0567.coveredSlot ranks0567 0=true :=
  by decide +kernel

private theorem names_1_0567 : ledger0567.coveredSlot ranks0567 1=true :=
  by decide +kernel

private theorem names_2_0567 : ledger0567.coveredSlot ranks0567 2=true :=
  by decide +kernel

private theorem names_3_0567 : ledger0567.coveredSlot ranks0567 3=true :=
  by decide +kernel

private theorem names_4_0567 : ledger0567.coveredSlot ranks0567 4=true :=
  by decide +kernel

private theorem names_5_0567 : ledger0567.coveredSlot ranks0567 5=true :=
  by decide +kernel

private theorem names_6_0567 : ledger0567.coveredSlot ranks0567 6=true :=
  by decide +kernel

private theorem names_7_0567 : ledger0567.coveredSlot ranks0567 7=true :=
  by decide +kernel

private theorem checkedSlots0567 : ledger0567.slotChecks ranks0567=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0567.sortedSlot ranks0567 u && ledger0567.coveredSlot ranks0567 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0567,names_0_0567⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0567,names_1_0567⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0567,names_2_0567⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0567,names_3_0567⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0567,names_4_0567⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0567,names_5_0567⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0567,names_6_0567⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0567,names_7_0567⟩)

private theorem pairs0_0567 : (List.finRange 8).all (ledger0567.rawTestPair ranks0567 0)=true :=
  by decide +kernel

private theorem pairs1_0567 : (List.finRange 8).all (ledger0567.rawTestPair ranks0567 1)=true :=
  by decide +kernel

private theorem pairs2_0567 : (List.finRange 8).all (ledger0567.rawTestPair ranks0567 2)=true :=
  by decide +kernel

private theorem pairs3_0567 : (List.finRange 8).all (ledger0567.rawTestPair ranks0567 3)=true :=
  by decide +kernel

private theorem pair4_5_0567 : ledger0567.rawTestPair ranks0567 4 5=true :=
  by decide +kernel

private theorem pair4_6_0567 : ledger0567.rawTestPair ranks0567 4 6=true :=
  by decide +kernel

private theorem pair4_7_0567 : ledger0567.rawTestPair ranks0567 4 7=true :=
  by decide +kernel

private theorem pairs4_0567 : (List.finRange 8).all (ledger0567.rawTestPair ranks0567 4)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0567.rawTestPair ranks0567 4)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair4_5_0567 pair4_6_0567 pair4_7_0567

private theorem pairs5_0567 : (List.finRange 8).all (ledger0567.rawTestPair ranks0567 5)=true :=
  by decide +kernel

private theorem pairs6_0567 : (List.finRange 8).all (ledger0567.rawTestPair ranks0567 6)=true :=
  by decide +kernel

private theorem pairs7_0567 : (List.finRange 8).all (ledger0567.rawTestPair ranks0567 7)=true :=
  by decide +kernel

private theorem tail_0_0567 : ledger0567.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0567 : ledger0567.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0567 : ledger0567.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0567 : ledger0567.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0567 : ledger0567.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0567 : ledger0567.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0567 : ledger0567.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0567 : ledger0567.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0567 : ledger0567.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0567 : ledger0567.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0567 : ledger0567.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0567 : ledger0567.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0567 : ledger0567.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0567 : ledger0567.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0567 : ledger0567.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0567 : ledger0567.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0567 : ledger0567.searchHeader ranks0567=true :=
  ledger0567.header_of_parts ranks0567 checkedSlots0567
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0567.rawTestPair ranks0567 u)) pairs0_0567 pairs1_0567 pairs2_0567 pairs3_0567 pairs4_0567 pairs5_0567 pairs6_0567 pairs7_0567)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0567.tailWindow) tail_0_0567 tail_1_0567 tail_2_0567 tail_3_0567 tail_4_0567 tail_5_0567 tail_6_0567 tail_7_0567 tail_8_0567 tail_9_0567 tail_10_0567 tail_11_0567 tail_12_0567 tail_13_0567 tail_14_0567 tail_15_0567)

theorem covered0567 : ledger0567.Certificate :=
  ledger0567.certificate_search ranks0567 checkedHeader0567 (by decide +kernel)

private theorem ordered_0_0621 : ledger0621.sortedSlot ranks0621 0=true :=
  by decide +kernel

private theorem ordered_1_0621 : ledger0621.sortedSlot ranks0621 1=true :=
  by decide +kernel

private theorem ordered_2_0621 : ledger0621.sortedSlot ranks0621 2=true :=
  by decide +kernel

private theorem ordered_3_0621 : ledger0621.sortedSlot ranks0621 3=true :=
  by decide +kernel

private theorem ordered_4_0621 : ledger0621.sortedSlot ranks0621 4=true :=
  by decide +kernel

private theorem ordered_5_0621 : ledger0621.sortedSlot ranks0621 5=true :=
  by decide +kernel

private theorem ordered_6_0621 : ledger0621.sortedSlot ranks0621 6=true :=
  by decide +kernel

private theorem ordered_7_0621 : ledger0621.sortedSlot ranks0621 7=true :=
  by decide +kernel

private theorem names_0_0621 : ledger0621.coveredSlot ranks0621 0=true :=
  by decide +kernel

private theorem names_1_0621 : ledger0621.coveredSlot ranks0621 1=true :=
  by decide +kernel

private theorem names_2_0621 : ledger0621.coveredSlot ranks0621 2=true :=
  by decide +kernel

private theorem names_3_0621 : ledger0621.coveredSlot ranks0621 3=true :=
  by decide +kernel

private theorem names_4_0621 : ledger0621.coveredSlot ranks0621 4=true :=
  by decide +kernel

private theorem names_5_0621 : ledger0621.coveredSlot ranks0621 5=true :=
  by decide +kernel

private theorem names_6_0621 : ledger0621.coveredSlot ranks0621 6=true :=
  by decide +kernel

private theorem names_7_0621 : ledger0621.coveredSlot ranks0621 7=true :=
  by decide +kernel

private theorem checkedSlots0621 : ledger0621.slotChecks ranks0621=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0621.sortedSlot ranks0621 u && ledger0621.coveredSlot ranks0621 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0621,names_0_0621⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0621,names_1_0621⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0621,names_2_0621⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0621,names_3_0621⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0621,names_4_0621⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0621,names_5_0621⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0621,names_6_0621⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0621,names_7_0621⟩)

private theorem pairs0_0621 : (List.finRange 8).all (ledger0621.rawTestPair ranks0621 0)=true :=
  by decide +kernel

private theorem pairs1_0621 : (List.finRange 8).all (ledger0621.rawTestPair ranks0621 1)=true :=
  by decide +kernel

private theorem pair2_3_0621 : ledger0621.rawTestPair ranks0621 2 3=true :=
  by decide +kernel

private theorem pair2_5_0621 : ledger0621.rawTestPair ranks0621 2 5=true :=
  by decide +kernel

private theorem pair2_6_0621 : ledger0621.rawTestPair ranks0621 2 6=true :=
  by decide +kernel

private theorem pairs2_0621 : (List.finRange 8).all (ledger0621.rawTestPair ranks0621 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0621.rawTestPair ranks0621 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0621 (by decide +kernel) pair2_5_0621 pair2_6_0621 (by decide +kernel)

private theorem pairs3_0621 : (List.finRange 8).all (ledger0621.rawTestPair ranks0621 3)=true :=
  by decide +kernel

private theorem pairs4_0621 : (List.finRange 8).all (ledger0621.rawTestPair ranks0621 4)=true :=
  by decide +kernel

private theorem pairs5_0621 : (List.finRange 8).all (ledger0621.rawTestPair ranks0621 5)=true :=
  by decide +kernel

private theorem pairs6_0621 : (List.finRange 8).all (ledger0621.rawTestPair ranks0621 6)=true :=
  by decide +kernel

private theorem pairs7_0621 : (List.finRange 8).all (ledger0621.rawTestPair ranks0621 7)=true :=
  by decide +kernel

private theorem tail_0_0621 : ledger0621.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0621 : ledger0621.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0621 : ledger0621.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0621 : ledger0621.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0621 : ledger0621.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0621 : ledger0621.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0621 : ledger0621.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0621 : ledger0621.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0621 : ledger0621.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0621 : ledger0621.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0621 : ledger0621.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0621 : ledger0621.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0621 : ledger0621.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0621 : ledger0621.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0621 : ledger0621.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0621 : ledger0621.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0621 : ledger0621.searchHeader ranks0621=true :=
  ledger0621.header_of_parts ranks0621 checkedSlots0621
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0621.rawTestPair ranks0621 u)) pairs0_0621 pairs1_0621 pairs2_0621 pairs3_0621 pairs4_0621 pairs5_0621 pairs6_0621 pairs7_0621)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0621.tailWindow) tail_0_0621 tail_1_0621 tail_2_0621 tail_3_0621 tail_4_0621 tail_5_0621 tail_6_0621 tail_7_0621 tail_8_0621 tail_9_0621 tail_10_0621 tail_11_0621 tail_12_0621 tail_13_0621 tail_14_0621 tail_15_0621)

theorem covered0621 : ledger0621.Certificate :=
  ledger0621.certificate_search ranks0621 checkedHeader0621 (by decide +kernel)

private theorem ordered_0_0687 : ledger0687.sortedSlot ranks0687 0=true :=
  by decide +kernel

private theorem ordered_1_0687 : ledger0687.sortedSlot ranks0687 1=true :=
  by decide +kernel

private theorem ordered_2_0687 : ledger0687.sortedSlot ranks0687 2=true :=
  by decide +kernel

private theorem ordered_3_0687 : ledger0687.sortedSlot ranks0687 3=true :=
  by decide +kernel

private theorem ordered_4_0687 : ledger0687.sortedSlot ranks0687 4=true :=
  by decide +kernel

private theorem ordered_5_0687 : ledger0687.sortedSlot ranks0687 5=true :=
  by decide +kernel

private theorem ordered_6_0687 : ledger0687.sortedSlot ranks0687 6=true :=
  by decide +kernel

private theorem ordered_7_0687 : ledger0687.sortedSlot ranks0687 7=true :=
  by decide +kernel

private theorem names_0_0687 : ledger0687.coveredSlot ranks0687 0=true :=
  by decide +kernel

private theorem names_1_0687 : ledger0687.coveredSlot ranks0687 1=true :=
  by decide +kernel

private theorem names_2_0687 : ledger0687.coveredSlot ranks0687 2=true :=
  by decide +kernel

private theorem names_3_0687 : ledger0687.coveredSlot ranks0687 3=true :=
  by decide +kernel

private theorem names_4_0687 : ledger0687.coveredSlot ranks0687 4=true :=
  by decide +kernel

private theorem names_5_0687 : ledger0687.coveredSlot ranks0687 5=true :=
  by decide +kernel

private theorem names_6_0687 : ledger0687.coveredSlot ranks0687 6=true :=
  by decide +kernel

private theorem names_7_0687 : ledger0687.coveredSlot ranks0687 7=true :=
  by decide +kernel

private theorem checkedSlots0687 : ledger0687.slotChecks ranks0687=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0687.sortedSlot ranks0687 u && ledger0687.coveredSlot ranks0687 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0687,names_0_0687⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0687,names_1_0687⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0687,names_2_0687⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0687,names_3_0687⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0687,names_4_0687⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0687,names_5_0687⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0687,names_6_0687⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0687,names_7_0687⟩)

private theorem pairs0_0687 : (List.finRange 8).all (ledger0687.rawTestPair ranks0687 0)=true :=
  by decide +kernel

private theorem pairs1_0687 : (List.finRange 8).all (ledger0687.rawTestPair ranks0687 1)=true :=
  by decide +kernel

private theorem pair2_3_0687 : ledger0687.rawTestPair ranks0687 2 3=true :=
  by decide +kernel

private theorem pair2_4_0687 : ledger0687.rawTestPair ranks0687 2 4=true :=
  by decide +kernel

private theorem pair2_5_0687 : ledger0687.rawTestPair ranks0687 2 5=true :=
  by decide +kernel

private theorem pair2_6_0687 : ledger0687.rawTestPair ranks0687 2 6=true :=
  by decide +kernel

private theorem pair2_7_0687 : ledger0687.rawTestPair ranks0687 2 7=true :=
  by decide +kernel

private theorem pairs2_0687 : (List.finRange 8).all (ledger0687.rawTestPair ranks0687 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0687.rawTestPair ranks0687 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0687 pair2_4_0687 pair2_5_0687 pair2_6_0687 pair2_7_0687

private theorem pairs3_0687 : (List.finRange 8).all (ledger0687.rawTestPair ranks0687 3)=true :=
  by decide +kernel

private theorem pairs4_0687 : (List.finRange 8).all (ledger0687.rawTestPair ranks0687 4)=true :=
  by decide +kernel

private theorem pairs5_0687 : (List.finRange 8).all (ledger0687.rawTestPair ranks0687 5)=true :=
  by decide +kernel

private theorem pairs6_0687 : (List.finRange 8).all (ledger0687.rawTestPair ranks0687 6)=true :=
  by decide +kernel

private theorem pairs7_0687 : (List.finRange 8).all (ledger0687.rawTestPair ranks0687 7)=true :=
  by decide +kernel

private theorem tail_0_0687 : ledger0687.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0687 : ledger0687.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0687 : ledger0687.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0687 : ledger0687.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0687 : ledger0687.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0687 : ledger0687.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0687 : ledger0687.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0687 : ledger0687.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0687 : ledger0687.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0687 : ledger0687.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0687 : ledger0687.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0687 : ledger0687.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0687 : ledger0687.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0687 : ledger0687.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0687 : ledger0687.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0687 : ledger0687.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0687 : ledger0687.searchHeader ranks0687=true :=
  ledger0687.header_of_parts ranks0687 checkedSlots0687
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0687.rawTestPair ranks0687 u)) pairs0_0687 pairs1_0687 pairs2_0687 pairs3_0687 pairs4_0687 pairs5_0687 pairs6_0687 pairs7_0687)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0687.tailWindow) tail_0_0687 tail_1_0687 tail_2_0687 tail_3_0687 tail_4_0687 tail_5_0687 tail_6_0687 tail_7_0687 tail_8_0687 tail_9_0687 tail_10_0687 tail_11_0687 tail_12_0687 tail_13_0687 tail_14_0687 tail_15_0687)

theorem covered0687 : ledger0687.Certificate :=
  ledger0687.certificate_search ranks0687 checkedHeader0687 (by decide +kernel)

private theorem ordered_0_0719 : ledger0719.sortedSlot ranks0719 0=true :=
  by decide +kernel

private theorem ordered_1_0719 : ledger0719.sortedSlot ranks0719 1=true :=
  by decide +kernel

private theorem ordered_2_0719 : ledger0719.sortedSlot ranks0719 2=true :=
  by decide +kernel

private theorem ordered_3_0719 : ledger0719.sortedSlot ranks0719 3=true :=
  by decide +kernel

private theorem ordered_4_0719 : ledger0719.sortedSlot ranks0719 4=true :=
  by decide +kernel

private theorem ordered_5_0719 : ledger0719.sortedSlot ranks0719 5=true :=
  by decide +kernel

private theorem ordered_6_0719 : ledger0719.sortedSlot ranks0719 6=true :=
  by decide +kernel

private theorem ordered_7_0719 : ledger0719.sortedSlot ranks0719 7=true :=
  by decide +kernel

private theorem names_0_0719 : ledger0719.coveredSlot ranks0719 0=true :=
  by decide +kernel

private theorem names_1_0719 : ledger0719.coveredSlot ranks0719 1=true :=
  by decide +kernel

private theorem names_2_0719 : ledger0719.coveredSlot ranks0719 2=true :=
  by decide +kernel

private theorem names_3_0719 : ledger0719.coveredSlot ranks0719 3=true :=
  by decide +kernel

private theorem names_4_0719 : ledger0719.coveredSlot ranks0719 4=true :=
  by decide +kernel

private theorem names_5_0719 : ledger0719.coveredSlot ranks0719 5=true :=
  by decide +kernel

private theorem names_6_0719 : ledger0719.coveredSlot ranks0719 6=true :=
  by decide +kernel

private theorem names_7_0719 : ledger0719.coveredSlot ranks0719 7=true :=
  by decide +kernel

private theorem checkedSlots0719 : ledger0719.slotChecks ranks0719=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0719.sortedSlot ranks0719 u && ledger0719.coveredSlot ranks0719 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0719,names_0_0719⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0719,names_1_0719⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0719,names_2_0719⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0719,names_3_0719⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0719,names_4_0719⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0719,names_5_0719⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0719,names_6_0719⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0719,names_7_0719⟩)

private theorem pairs0_0719 : (List.finRange 8).all (ledger0719.rawTestPair ranks0719 0)=true :=
  by decide +kernel

private theorem pairs1_0719 : (List.finRange 8).all (ledger0719.rawTestPair ranks0719 1)=true :=
  by decide +kernel

private theorem pair2_3_0719 : ledger0719.rawTestPair ranks0719 2 3=true :=
  by decide +kernel

private theorem pair2_4_0719 : ledger0719.rawTestPair ranks0719 2 4=true :=
  by decide +kernel

private theorem pair2_5_0719 : ledger0719.rawTestPair ranks0719 2 5=true :=
  by decide +kernel

private theorem pair2_6_0719 : ledger0719.rawTestPair ranks0719 2 6=true :=
  by decide +kernel

private theorem pair2_7_0719 : ledger0719.rawTestPair ranks0719 2 7=true :=
  by decide +kernel

private theorem pairs2_0719 : (List.finRange 8).all (ledger0719.rawTestPair ranks0719 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0719.rawTestPair ranks0719 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0719 pair2_4_0719 pair2_5_0719 pair2_6_0719 pair2_7_0719

private theorem pairs3_0719 : (List.finRange 8).all (ledger0719.rawTestPair ranks0719 3)=true :=
  by decide +kernel

private theorem pairs4_0719 : (List.finRange 8).all (ledger0719.rawTestPair ranks0719 4)=true :=
  by decide +kernel

private theorem pairs5_0719 : (List.finRange 8).all (ledger0719.rawTestPair ranks0719 5)=true :=
  by decide +kernel

private theorem pairs6_0719 : (List.finRange 8).all (ledger0719.rawTestPair ranks0719 6)=true :=
  by decide +kernel

private theorem pairs7_0719 : (List.finRange 8).all (ledger0719.rawTestPair ranks0719 7)=true :=
  by decide +kernel

private theorem tail_0_0719 : ledger0719.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0719 : ledger0719.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0719 : ledger0719.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0719 : ledger0719.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0719 : ledger0719.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0719 : ledger0719.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0719 : ledger0719.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0719 : ledger0719.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0719 : ledger0719.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0719 : ledger0719.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0719 : ledger0719.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0719 : ledger0719.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0719 : ledger0719.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0719 : ledger0719.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0719 : ledger0719.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0719 : ledger0719.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0719 : ledger0719.searchHeader ranks0719=true :=
  ledger0719.header_of_parts ranks0719 checkedSlots0719
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0719.rawTestPair ranks0719 u)) pairs0_0719 pairs1_0719 pairs2_0719 pairs3_0719 pairs4_0719 pairs5_0719 pairs6_0719 pairs7_0719)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0719.tailWindow) tail_0_0719 tail_1_0719 tail_2_0719 tail_3_0719 tail_4_0719 tail_5_0719 tail_6_0719 tail_7_0719 tail_8_0719 tail_9_0719 tail_10_0719 tail_11_0719 tail_12_0719 tail_13_0719 tail_14_0719 tail_15_0719)

private def state0719_0000 : PriceSearch.SearchPosition := ledger0719.rootPosition

private theorem verified0719_0000 : state0719_0000.Tested ledger0719 ranks0719 :=
  by decide +kernel

theorem covered0719 : ledger0719.Certificate :=
  ledger0719.certificate_search ranks0719 checkedHeader0719 verified0719_0000

private theorem ordered_0_0626 : ledger0626.sortedSlot ranks0626 0=true :=
  by decide +kernel

private theorem ordered_1_0626 : ledger0626.sortedSlot ranks0626 1=true :=
  by decide +kernel

private theorem ordered_2_0626 : ledger0626.sortedSlot ranks0626 2=true :=
  by decide +kernel

private theorem ordered_3_0626 : ledger0626.sortedSlot ranks0626 3=true :=
  by decide +kernel

private theorem ordered_4_0626 : ledger0626.sortedSlot ranks0626 4=true :=
  by decide +kernel

private theorem ordered_5_0626 : ledger0626.sortedSlot ranks0626 5=true :=
  by decide +kernel

private theorem ordered_6_0626 : ledger0626.sortedSlot ranks0626 6=true :=
  by decide +kernel

private theorem ordered_7_0626 : ledger0626.sortedSlot ranks0626 7=true :=
  by decide +kernel

private theorem names_0_0626 : ledger0626.coveredSlot ranks0626 0=true :=
  by decide +kernel

private theorem names_1_0626 : ledger0626.coveredSlot ranks0626 1=true :=
  by decide +kernel

private theorem names_2_0626 : ledger0626.coveredSlot ranks0626 2=true :=
  by decide +kernel

private theorem names_3_0626 : ledger0626.coveredSlot ranks0626 3=true :=
  by decide +kernel

private theorem names_4_0626 : ledger0626.coveredSlot ranks0626 4=true :=
  by decide +kernel

private theorem names_5_0626 : ledger0626.coveredSlot ranks0626 5=true :=
  by decide +kernel

private theorem names_6_0626 : ledger0626.coveredSlot ranks0626 6=true :=
  by decide +kernel

private theorem names_7_0626 : ledger0626.coveredSlot ranks0626 7=true :=
  by decide +kernel

private theorem checkedSlots0626 : ledger0626.slotChecks ranks0626=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0626.sortedSlot ranks0626 u && ledger0626.coveredSlot ranks0626 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0626,names_0_0626⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0626,names_1_0626⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0626,names_2_0626⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0626,names_3_0626⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0626,names_4_0626⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0626,names_5_0626⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0626,names_6_0626⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0626,names_7_0626⟩)

private theorem pairs0_0626 : (List.finRange 8).all (ledger0626.rawTestPair ranks0626 0)=true :=
  by decide +kernel

private theorem pairs1_0626 : (List.finRange 8).all (ledger0626.rawTestPair ranks0626 1)=true :=
  by decide +kernel

private theorem pair2_3_0626 : ledger0626.rawTestPair ranks0626 2 3=true :=
  by decide +kernel

private theorem pair2_4_0626 : ledger0626.rawTestPair ranks0626 2 4=true :=
  by decide +kernel

private theorem pair2_5_0626 : ledger0626.rawTestPair ranks0626 2 5=true :=
  by decide +kernel

private theorem pair2_6_0626 : ledger0626.rawTestPair ranks0626 2 6=true :=
  by decide +kernel

private theorem pair2_7_0626 : ledger0626.rawTestPair ranks0626 2 7=true :=
  by decide +kernel

private theorem pairs2_0626 : (List.finRange 8).all (ledger0626.rawTestPair ranks0626 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0626.rawTestPair ranks0626 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0626 pair2_4_0626 pair2_5_0626 pair2_6_0626 pair2_7_0626

private theorem pairs3_0626 : (List.finRange 8).all (ledger0626.rawTestPair ranks0626 3)=true :=
  by decide +kernel

private theorem pairs4_0626 : (List.finRange 8).all (ledger0626.rawTestPair ranks0626 4)=true :=
  by decide +kernel

private theorem pairs5_0626 : (List.finRange 8).all (ledger0626.rawTestPair ranks0626 5)=true :=
  by decide +kernel

private theorem pairs6_0626 : (List.finRange 8).all (ledger0626.rawTestPair ranks0626 6)=true :=
  by decide +kernel

private theorem pairs7_0626 : (List.finRange 8).all (ledger0626.rawTestPair ranks0626 7)=true :=
  by decide +kernel

private theorem tail_0_0626 : ledger0626.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0626 : ledger0626.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0626 : ledger0626.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0626 : ledger0626.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0626 : ledger0626.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0626 : ledger0626.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0626 : ledger0626.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0626 : ledger0626.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0626 : ledger0626.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0626 : ledger0626.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0626 : ledger0626.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0626 : ledger0626.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0626 : ledger0626.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0626 : ledger0626.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0626 : ledger0626.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0626 : ledger0626.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0626 : ledger0626.searchHeader ranks0626=true :=
  ledger0626.header_of_parts ranks0626 checkedSlots0626
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0626.rawTestPair ranks0626 u)) pairs0_0626 pairs1_0626 pairs2_0626 pairs3_0626 pairs4_0626 pairs5_0626 pairs6_0626 pairs7_0626)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0626.tailWindow) tail_0_0626 tail_1_0626 tail_2_0626 tail_3_0626 tail_4_0626 tail_5_0626 tail_6_0626 tail_7_0626 tail_8_0626 tail_9_0626 tail_10_0626 tail_11_0626 tail_12_0626 tail_13_0626 tail_14_0626 tail_15_0626)

private def state0626_0000 : PriceSearch.SearchPosition := ledger0626.rootPosition

private theorem verified0626_0000 : state0626_0000.Tested ledger0626 ranks0626 :=
  by decide +kernel

theorem covered0626 : ledger0626.Certificate :=
  ledger0626.certificate_search ranks0626 checkedHeader0626 verified0626_0000

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0860 : ledger0860.sortedSlot ranks0860 0=true :=
  by decide +kernel

private theorem ordered_1_0860 : ledger0860.sortedSlot ranks0860 1=true :=
  by decide +kernel

private theorem ordered_2_0860 : ledger0860.sortedSlot ranks0860 2=true :=
  by decide +kernel

private theorem ordered_3_0860 : ledger0860.sortedSlot ranks0860 3=true :=
  by decide +kernel

private theorem ordered_4_0860 : ledger0860.sortedSlot ranks0860 4=true :=
  by decide +kernel

private theorem ordered_5_0860 : ledger0860.sortedSlot ranks0860 5=true :=
  by decide +kernel

private theorem ordered_6_0860 : ledger0860.sortedSlot ranks0860 6=true :=
  by decide +kernel

private theorem ordered_7_0860 : ledger0860.sortedSlot ranks0860 7=true :=
  by decide +kernel

private theorem names_0_0860 : ledger0860.coveredSlot ranks0860 0=true :=
  by decide +kernel

private theorem names_1_0860 : ledger0860.coveredSlot ranks0860 1=true :=
  by decide +kernel

private theorem names_2_0860 : ledger0860.coveredSlot ranks0860 2=true :=
  by decide +kernel

private theorem names_3_0860 : ledger0860.coveredSlot ranks0860 3=true :=
  by decide +kernel

private theorem names_4_0860 : ledger0860.coveredSlot ranks0860 4=true :=
  by decide +kernel

private theorem names_5_0860 : ledger0860.coveredSlot ranks0860 5=true :=
  by decide +kernel

private theorem names_6_0860 : ledger0860.coveredSlot ranks0860 6=true :=
  by decide +kernel

private theorem names_7_0860 : ledger0860.coveredSlot ranks0860 7=true :=
  by decide +kernel

private theorem checkedSlots0860 : ledger0860.slotChecks ranks0860=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0860.sortedSlot ranks0860 u && ledger0860.coveredSlot ranks0860 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0860,names_0_0860⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0860,names_1_0860⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0860,names_2_0860⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0860,names_3_0860⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0860,names_4_0860⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0860,names_5_0860⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0860,names_6_0860⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0860,names_7_0860⟩)

private theorem pair0_1_0860 : ledger0860.rawTestPair ranks0860 0 1=true :=
  by decide +kernel

private theorem pair0_2_0860 : ledger0860.rawTestPair ranks0860 0 2=true :=
  by decide +kernel

private theorem pair0_3_0860 : ledger0860.rawTestPair ranks0860 0 3=true :=
  by decide +kernel

private theorem pair0_4_0860 : ledger0860.rawTestPair ranks0860 0 4=true :=
  by decide +kernel

private theorem pair0_5_0860 : ledger0860.rawTestPair ranks0860 0 5=true :=
  by decide +kernel

private theorem pair0_6_0860 : ledger0860.rawTestPair ranks0860 0 6=true :=
  by decide +kernel

private theorem pair0_7_0860 : ledger0860.rawTestPair ranks0860 0 7=true :=
  by decide +kernel

private theorem pairs0_0860 : (List.finRange 8).all (ledger0860.rawTestPair ranks0860 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0860.rawTestPair ranks0860 0)
    (by decide +kernel) pair0_1_0860 pair0_2_0860 pair0_3_0860 pair0_4_0860 pair0_5_0860 pair0_6_0860 pair0_7_0860

private theorem pairs1_0860 : (List.finRange 8).all (ledger0860.rawTestPair ranks0860 1)=true :=
  by decide +kernel

private theorem pairs2_0860 : (List.finRange 8).all (ledger0860.rawTestPair ranks0860 2)=true :=
  by decide +kernel

private theorem pairs3_0860 : (List.finRange 8).all (ledger0860.rawTestPair ranks0860 3)=true :=
  by decide +kernel

private theorem pairs4_0860 : (List.finRange 8).all (ledger0860.rawTestPair ranks0860 4)=true :=
  by decide +kernel

private theorem pairs5_0860 : (List.finRange 8).all (ledger0860.rawTestPair ranks0860 5)=true :=
  by decide +kernel

private theorem pairs6_0860 : (List.finRange 8).all (ledger0860.rawTestPair ranks0860 6)=true :=
  by decide +kernel

private theorem pairs7_0860 : (List.finRange 8).all (ledger0860.rawTestPair ranks0860 7)=true :=
  by decide +kernel

private theorem tail_0_0860 : ledger0860.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0860 : ledger0860.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0860 : ledger0860.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0860 : ledger0860.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0860 : ledger0860.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0860 : ledger0860.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0860 : ledger0860.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0860 : ledger0860.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0860 : ledger0860.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0860 : ledger0860.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0860 : ledger0860.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0860 : ledger0860.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0860 : ledger0860.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0860 : ledger0860.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0860 : ledger0860.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0860 : ledger0860.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0860 : ledger0860.searchHeader ranks0860=true :=
  ledger0860.header_of_parts ranks0860 checkedSlots0860
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0860.rawTestPair ranks0860 u)) pairs0_0860 pairs1_0860 pairs2_0860 pairs3_0860 pairs4_0860 pairs5_0860 pairs6_0860 pairs7_0860)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0860.tailWindow) tail_0_0860 tail_1_0860 tail_2_0860 tail_3_0860 tail_4_0860 tail_5_0860 tail_6_0860 tail_7_0860 tail_8_0860 tail_9_0860 tail_10_0860 tail_11_0860 tail_12_0860 tail_13_0860 tail_14_0860 tail_15_0860)

private def state0860_0000 : PriceSearch.SearchPosition := ⟨2,8,[(3,0,1),(7,0,3),(4,1,3),(1,0,2),(5,0,4),(6,1,4)],[0,2],1391132672⟩

private theorem verified0860_0000 : state0860_0000.Tested ledger0860 ranks0860 :=
  by decide +kernel

private def state0860_0001 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(7,0,3),(4,1,3),(1,0,2),(5,0,4)],[0,2,6],1168637952⟩

private def saved0860_0001 : PriceSearch.Saved ledger0860 ranks0860 :=
  PriceSearch.Saved.insert state0860_0000 verified0860_0000 (
    PriceSearch.Saved.empty ledger0860 ranks0860)

private theorem verified0860_0001 : state0860_0001.Tested ledger0860 ranks0860 :=
  saved0860_0001.completes state0860_0001 (by decide +kernel)

private def state0860_0002 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(7,0,3),(4,1,3),(1,0,2),(5,0,8)],[0,2,6],1126883328⟩

private theorem verified0860_0002 : state0860_0002.Tested ledger0860 ranks0860 :=
  by decide +kernel

private def state0860_0003 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(7,0,3),(4,1,3),(1,0,2)],[0,2,5,6],968736768⟩

private def saved0860_0003 : PriceSearch.Saved ledger0860 ranks0860 :=
  PriceSearch.Saved.insert state0860_0001 verified0860_0001 (
    PriceSearch.Saved.insert state0860_0002 verified0860_0002 (
    PriceSearch.Saved.empty ledger0860 ranks0860))

private theorem verified0860_0003 : state0860_0003.Tested ledger0860 ranks0860 :=
  saved0860_0003.completes state0860_0003 (by decide +kernel)

private def state0860_0004 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(7,0,3),(4,1,3),(1,0,8)],[0,2,5,6],913809408⟩

private theorem verified0860_0004 : state0860_0004.Tested ledger0860 ranks0860 :=
  by decide +kernel

private def state0860_0005 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(7,0,3),(4,1,3),(1,0,7)],[0,2,5,6],907542528⟩

private theorem verified0860_0005 : state0860_0005.Tested ledger0860 ranks0860 :=
  by decide +kernel

private def state0860_0006 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(7,0,3),(4,1,3),(1,0,5)],[0,2,5,6],902627328⟩

private theorem verified0860_0006 : state0860_0006.Tested ledger0860 ranks0860 :=
  by decide +kernel

private def state0860_0007 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(7,0,3),(4,1,3),(1,0,1)],[0,2,5,6],902135808⟩

private theorem verified0860_0007 : state0860_0007.Tested ledger0860 ranks0860 :=
  by decide +kernel

private def state0860_0008 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(7,0,3),(4,1,3),(1,0,6)],[0,2,5,6],903856128⟩

private theorem verified0860_0008 : state0860_0008.Tested ledger0860 ranks0860 :=
  by decide +kernel

private def state0860_0009 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,3),(4,1,3)],[0,1,2,5,6],737738752⟩

private def saved0860_0009 : PriceSearch.Saved ledger0860 ranks0860 :=
  PriceSearch.Saved.insert state0860_0003 verified0860_0003 (
    PriceSearch.Saved.insert state0860_0004 verified0860_0004 (
    PriceSearch.Saved.insert state0860_0005 verified0860_0005 (
    PriceSearch.Saved.insert state0860_0006 verified0860_0006 (
    PriceSearch.Saved.insert state0860_0007 verified0860_0007 (
    PriceSearch.Saved.insert state0860_0008 verified0860_0008 (
    PriceSearch.Saved.empty ledger0860 ranks0860))))))

private theorem verified0860_0009 : state0860_0009.Tested ledger0860 ranks0860 :=
  saved0860_0009.completes state0860_0009 (by decide +kernel)

private def state0860_0010 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,3),(4,1,8)],[0,1,2,5,6],663134208⟩

private theorem verified0860_0010 : state0860_0010.Tested ledger0860 ranks0860 :=
  by decide +kernel

private def state0860_0011 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,3),(4,1,7)],[0,1,2,5,6],660307968⟩

private theorem verified0860_0011 : state0860_0011.Tested ledger0860 ranks0860 :=
  by decide +kernel

private def state0860_0012 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,3),(4,1,4)],[0,1,2,5,6],665468928⟩

private theorem verified0860_0012 : state0860_0012.Tested ledger0860 ranks0860 :=
  by decide +kernel

private def state0860_0013 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,3),(4,1,5)],[0,1,2,5,6],658587648⟩

private theorem verified0860_0013 : state0860_0013.Tested ledger0860 ranks0860 :=
  by decide +kernel

private def state0860_0014 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(7,0,3),(4,1,2)],[0,1,2,5,6],661389312⟩

private theorem verified0860_0014 : state0860_0014.Tested ledger0860 ranks0860 :=
  by decide +kernel

private def state0860_0015 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,0,3)],[0,1,2,4,5,6],501972992⟩

private def saved0860_0015 : PriceSearch.Saved ledger0860 ranks0860 :=
  PriceSearch.Saved.insert state0860_0009 verified0860_0009 (
    PriceSearch.Saved.insert state0860_0010 verified0860_0010 (
    PriceSearch.Saved.insert state0860_0011 verified0860_0011 (
    PriceSearch.Saved.insert state0860_0012 verified0860_0012 (
    PriceSearch.Saved.insert state0860_0013 verified0860_0013 (
    PriceSearch.Saved.insert state0860_0014 verified0860_0014 (
    PriceSearch.Saved.empty ledger0860 ranks0860))))))

private theorem verified0860_0015 : state0860_0015.Tested ledger0860 ranks0860 :=
  saved0860_0015.completes state0860_0015 (by decide +kernel)

private def state0860_0016 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,0,8)],[0,1,2,4,5,6],446251008⟩

private theorem verified0860_0016 : state0860_0016.Tested ledger0860 ranks0860 :=
  by decide +kernel

private def state0860_0017 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,0,4)],[0,1,2,4,5,6],447971328⟩

private theorem verified0860_0017 : state0860_0017.Tested ledger0860 ranks0860 :=
  by decide +kernel

private def state0860_0018 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,0,7)],[0,1,2,4,5,6],440598528⟩

private theorem verified0860_0018 : state0860_0018.Tested ledger0860 ranks0860 :=
  by decide +kernel

private def state0860_0019 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,0,5)],[0,1,2,4,5,6],436174848⟩

private theorem verified0860_0019 : state0860_0019.Tested ledger0860 ranks0860 :=
  by decide +kernel

private def state0860_0020 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,0,2)],[0,1,2,4,5,6],440107008⟩

private theorem verified0860_0020 : state0860_0020.Tested ledger0860 ranks0860 :=
  by decide +kernel

private def state0860_0021 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(7,0,1)],[0,1,2,4,5,6],434454528⟩

private theorem verified0860_0021 : state0860_0021.Tested ledger0860 ranks0860 :=
  by decide +kernel

private def state0860_0022 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,1)],[0,1,2,4,5,6,7],265551872⟩

private def saved0860_0022 : PriceSearch.Saved ledger0860 ranks0860 :=
  PriceSearch.Saved.insert state0860_0015 verified0860_0015 (
    PriceSearch.Saved.insert state0860_0016 verified0860_0016 (
    PriceSearch.Saved.insert state0860_0017 verified0860_0017 (
    PriceSearch.Saved.insert state0860_0018 verified0860_0018 (
    PriceSearch.Saved.insert state0860_0019 verified0860_0019 (
    PriceSearch.Saved.insert state0860_0020 verified0860_0020 (
    PriceSearch.Saved.insert state0860_0021 verified0860_0021 (
    PriceSearch.Saved.empty ledger0860 ranks0860)))))))

private theorem verified0860_0022 : state0860_0022.Tested ledger0860 ranks0860 :=
  saved0860_0022.completes state0860_0022 (by decide +kernel)

private def state0860_0023 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,2)],[0,1,2,4,5,6,7],190169088⟩

private theorem verified0860_0023 : state0860_0023.Tested ledger0860 ranks0860 :=
  by decide +kernel

private def state0860_0024 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,3)],[0,1,2,4,5,6,7],198033408⟩

private theorem verified0860_0024 : state0860_0024.Tested ledger0860 ranks0860 :=
  by decide +kernel

private def state0860_0025 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,8)],[0,1,2,4,5,6,7],191152128⟩

private theorem verified0860_0025 : state0860_0025.Tested ledger0860 ranks0860 :=
  by decide +kernel

private def state0860_0026 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,5)],[0,1,2,4,5,6,7],190906368⟩

private theorem verified0860_0026 : state0860_0026.Tested ledger0860 ranks0860 :=
  by decide +kernel

private def state0860_0027 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,6)],[0,1,2,4,5,6,7],182157312⟩

private theorem verified0860_0027 : state0860_0027.Tested ledger0860 ranks0860 :=
  by decide +kernel

private def state0860_0028 : PriceSearch.SearchPosition := ledger0860.rootPosition

private def saved0860_0028 : PriceSearch.Saved ledger0860 ranks0860 :=
  PriceSearch.Saved.insert state0860_0022 verified0860_0022 (
    PriceSearch.Saved.insert state0860_0023 verified0860_0023 (
    PriceSearch.Saved.insert state0860_0024 verified0860_0024 (
    PriceSearch.Saved.insert state0860_0025 verified0860_0025 (
    PriceSearch.Saved.insert state0860_0026 verified0860_0026 (
    PriceSearch.Saved.insert state0860_0027 verified0860_0027 (
    PriceSearch.Saved.empty ledger0860 ranks0860))))))

private theorem verified0860_0028 : state0860_0028.Tested ledger0860 ranks0860 :=
  saved0860_0028.completes state0860_0028 (by decide +kernel)

theorem covered0860 : ledger0860.Certificate :=
  ledger0860.certificate_search ranks0860 checkedHeader0860 verified0860_0028

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0833 : ledger0833.sortedSlot ranks0833 0=true :=
  by decide +kernel

private theorem ordered_1_0833 : ledger0833.sortedSlot ranks0833 1=true :=
  by decide +kernel

private theorem ordered_2_0833 : ledger0833.sortedSlot ranks0833 2=true :=
  by decide +kernel

private theorem ordered_3_0833 : ledger0833.sortedSlot ranks0833 3=true :=
  by decide +kernel

private theorem ordered_4_0833 : ledger0833.sortedSlot ranks0833 4=true :=
  by decide +kernel

private theorem ordered_5_0833 : ledger0833.sortedSlot ranks0833 5=true :=
  by decide +kernel

private theorem ordered_6_0833 : ledger0833.sortedSlot ranks0833 6=true :=
  by decide +kernel

private theorem ordered_7_0833 : ledger0833.sortedSlot ranks0833 7=true :=
  by decide +kernel

private theorem names_0_0833 : ledger0833.coveredSlot ranks0833 0=true :=
  by decide +kernel

private theorem names_1_0833 : ledger0833.coveredSlot ranks0833 1=true :=
  by decide +kernel

private theorem names_2_0833 : ledger0833.coveredSlot ranks0833 2=true :=
  by decide +kernel

private theorem names_3_0833 : ledger0833.coveredSlot ranks0833 3=true :=
  by decide +kernel

private theorem names_4_0833 : ledger0833.coveredSlot ranks0833 4=true :=
  by decide +kernel

private theorem names_5_0833 : ledger0833.coveredSlot ranks0833 5=true :=
  by decide +kernel

private theorem names_6_0833 : ledger0833.coveredSlot ranks0833 6=true :=
  by decide +kernel

private theorem names_7_0833 : ledger0833.coveredSlot ranks0833 7=true :=
  by decide +kernel

private theorem checkedSlots0833 : ledger0833.slotChecks ranks0833=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0833.sortedSlot ranks0833 u && ledger0833.coveredSlot ranks0833 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0833,names_0_0833⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0833,names_1_0833⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0833,names_2_0833⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0833,names_3_0833⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0833,names_4_0833⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0833,names_5_0833⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0833,names_6_0833⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0833,names_7_0833⟩)

private theorem pair0_1_0833 : ledger0833.rawTestPair ranks0833 0 1=true :=
  by decide +kernel

private theorem pair0_2_0833 : ledger0833.rawTestPair ranks0833 0 2=true :=
  by decide +kernel

private theorem pair0_3_0833 : ledger0833.rawTestPair ranks0833 0 3=true :=
  by decide +kernel

private theorem pair0_4_0833 : ledger0833.rawTestPair ranks0833 0 4=true :=
  by decide +kernel

private theorem pair0_5_0833 : ledger0833.rawTestPair ranks0833 0 5=true :=
  by decide +kernel

private theorem pair0_6_0833 : ledger0833.rawTestPair ranks0833 0 6=true :=
  by decide +kernel

private theorem pair0_7_0833 : ledger0833.rawTestPair ranks0833 0 7=true :=
  by decide +kernel

private theorem pairs0_0833 : (List.finRange 8).all (ledger0833.rawTestPair ranks0833 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0833.rawTestPair ranks0833 0)
    (by decide +kernel) pair0_1_0833 pair0_2_0833 pair0_3_0833 pair0_4_0833 pair0_5_0833 pair0_6_0833 pair0_7_0833

private theorem pairs1_0833 : (List.finRange 8).all (ledger0833.rawTestPair ranks0833 1)=true :=
  by decide +kernel

private theorem pairs2_0833 : (List.finRange 8).all (ledger0833.rawTestPair ranks0833 2)=true :=
  by decide +kernel

private theorem pairs3_0833 : (List.finRange 8).all (ledger0833.rawTestPair ranks0833 3)=true :=
  by decide +kernel

private theorem pairs4_0833 : (List.finRange 8).all (ledger0833.rawTestPair ranks0833 4)=true :=
  by decide +kernel

private theorem pairs5_0833 : (List.finRange 8).all (ledger0833.rawTestPair ranks0833 5)=true :=
  by decide +kernel

private theorem pairs6_0833 : (List.finRange 8).all (ledger0833.rawTestPair ranks0833 6)=true :=
  by decide +kernel

private theorem pairs7_0833 : (List.finRange 8).all (ledger0833.rawTestPair ranks0833 7)=true :=
  by decide +kernel

private theorem tail_0_0833 : ledger0833.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0833 : ledger0833.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0833 : ledger0833.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0833 : ledger0833.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0833 : ledger0833.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0833 : ledger0833.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0833 : ledger0833.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0833 : ledger0833.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0833 : ledger0833.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0833 : ledger0833.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0833 : ledger0833.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0833 : ledger0833.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0833 : ledger0833.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0833 : ledger0833.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0833 : ledger0833.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0833 : ledger0833.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0833 : ledger0833.searchHeader ranks0833=true :=
  ledger0833.header_of_parts ranks0833 checkedSlots0833
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0833.rawTestPair ranks0833 u)) pairs0_0833 pairs1_0833 pairs2_0833 pairs3_0833 pairs4_0833 pairs5_0833 pairs6_0833 pairs7_0833)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0833.tailWindow) tail_0_0833 tail_1_0833 tail_2_0833 tail_3_0833 tail_4_0833 tail_5_0833 tail_6_0833 tail_7_0833 tail_8_0833 tail_9_0833 tail_10_0833 tail_11_0833 tail_12_0833 tail_13_0833 tail_14_0833 tail_15_0833)

private def state0833_0000 : PriceSearch.SearchPosition := ⟨2,8,[(3,0,1),(2,1,2),(1,0,2),(4,1,3),(5,0,4),(6,1,4)],[0,7],1392771072⟩

private theorem verified0833_0000 : state0833_0000.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0001 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(2,1,2),(1,0,2),(4,1,3),(5,0,4)],[0,6,7],1173716992⟩

private def saved0833_0001 : PriceSearch.Saved ledger0833 ranks0833 :=
  PriceSearch.Saved.insert state0833_0000 verified0833_0000 (
    PriceSearch.Saved.empty ledger0833 ranks0833)

private theorem verified0833_0001 : state0833_0001.Tested ledger0833 ranks0833 :=
  saved0833_0001.completes state0833_0001 (by decide +kernel)

private def state0833_0002 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(2,1,2),(1,0,2),(4,1,3),(5,0,8)],[0,6,7],1135853568⟩

private theorem verified0833_0002 : state0833_0002.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0003 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(2,1,2),(1,0,2),(4,1,3)],[0,5,6,7],973668352⟩

private def saved0833_0003 : PriceSearch.Saved ledger0833 ranks0833 :=
  PriceSearch.Saved.insert state0833_0001 verified0833_0001 (
    PriceSearch.Saved.insert state0833_0002 verified0833_0002 (
    PriceSearch.Saved.empty ledger0833 ranks0833))

private theorem verified0833_0003 : state0833_0003.Tested ledger0833 ranks0833 :=
  saved0833_0003.completes state0833_0003 (by decide +kernel)

private def state0833_0004 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(2,1,2),(1,0,2),(4,1,8)],[0,5,6,7],921059328⟩

private theorem verified0833_0004 : state0833_0004.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0005 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(2,1,2),(1,0,2),(4,1,7)],[0,5,6,7],920322048⟩

private theorem verified0833_0005 : state0833_0005.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0006 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(2,1,2),(1,0,2),(4,1,5)],[0,5,6,7],908525568⟩

private theorem verified0833_0006 : state0833_0006.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0007 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(2,1,2),(1,0,2),(4,1,6)],[0,5,6,7],908279808⟩

private theorem verified0833_0007 : state0833_0007.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0008 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(2,1,2),(1,0,2),(4,1,2)],[0,5,6,7],913539072⟩

private theorem verified0833_0008 : state0833_0008.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0009 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(2,1,2),(1,0,2)],[0,4,5,6,7],738394112⟩

private def saved0833_0009 : PriceSearch.Saved ledger0833 ranks0833 :=
  PriceSearch.Saved.insert state0833_0003 verified0833_0003 (
    PriceSearch.Saved.insert state0833_0004 verified0833_0004 (
    PriceSearch.Saved.insert state0833_0005 verified0833_0005 (
    PriceSearch.Saved.insert state0833_0006 verified0833_0006 (
    PriceSearch.Saved.insert state0833_0007 verified0833_0007 (
    PriceSearch.Saved.insert state0833_0008 verified0833_0008 (
    PriceSearch.Saved.empty ledger0833 ranks0833))))))

private theorem verified0833_0009 : state0833_0009.Tested ledger0833 ranks0833 :=
  saved0833_0009.completes state0833_0009 (by decide +kernel)

private def state0833_0010 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(2,1,2),(1,0,8)],[0,4,5,6,7],672104448⟩

private theorem verified0833_0010 : state0833_0010.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0011 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(2,1,2),(1,0,6)],[0,4,5,6,7],665960448⟩

private theorem verified0833_0011 : state0833_0011.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0012 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(2,1,2),(1,0,3)],[0,4,5,6,7],673185792⟩

private theorem verified0833_0012 : state0833_0012.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0013 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(2,1,2),(1,0,4)],[0,4,5,6,7],673185792⟩

private theorem verified0833_0013 : state0833_0013.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0014 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(2,1,2),(1,0,7)],[0,4,5,6,7],665960448⟩

private theorem verified0833_0014 : state0833_0014.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0015 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(2,1,2)],[0,1,4,5,6,7],501481472⟩

private def saved0833_0015 : PriceSearch.Saved ledger0833 ranks0833 :=
  PriceSearch.Saved.insert state0833_0009 verified0833_0009 (
    PriceSearch.Saved.insert state0833_0010 verified0833_0010 (
    PriceSearch.Saved.insert state0833_0011 verified0833_0011 (
    PriceSearch.Saved.insert state0833_0012 verified0833_0012 (
    PriceSearch.Saved.insert state0833_0013 verified0833_0013 (
    PriceSearch.Saved.insert state0833_0014 verified0833_0014 (
    PriceSearch.Saved.empty ledger0833 ranks0833))))))

private theorem verified0833_0015 : state0833_0015.Tested ledger0833 ranks0833 :=
  saved0833_0015.completes state0833_0015 (by decide +kernel)

private def state0833_0016 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(2,1,8)],[0,1,4,5,6,7],439861248⟩

private theorem verified0833_0016 : state0833_0016.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0017 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(2,1,3)],[0,1,4,5,6,7],441090048⟩

private theorem verified0833_0017 : state0833_0017.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0018 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(2,1,4)],[0,1,4,5,6,7],441090048⟩

private theorem verified0833_0018 : state0833_0018.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0019 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(2,1,6)],[0,1,4,5,6,7],433717248⟩

private theorem verified0833_0019 : state0833_0019.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0020 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(2,1,7)],[0,1,4,5,6,7],433717248⟩

private theorem verified0833_0020 : state0833_0020.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0021 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(2,1,5)],[0,1,4,5,6,7],432799744⟩

private theorem verified0833_0021 : state0833_0021.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0022 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(2,8,2)],[0,1,4,5,6,7],402685952⟩

private theorem verified0833_0022 : state0833_0022.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0023 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(2,3,2)],[0,1,4,5,6,7],396787712⟩

private theorem verified0833_0023 : state0833_0023.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0024 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,1)],[0,1,2,4,5,6,7],267845632⟩

private def saved0833_0024 : PriceSearch.Saved ledger0833 ranks0833 :=
  PriceSearch.Saved.insert state0833_0015 verified0833_0015 (
    PriceSearch.Saved.insert state0833_0016 verified0833_0016 (
    PriceSearch.Saved.insert state0833_0017 verified0833_0017 (
    PriceSearch.Saved.insert state0833_0018 verified0833_0018 (
    PriceSearch.Saved.insert state0833_0019 verified0833_0019 (
    PriceSearch.Saved.insert state0833_0020 verified0833_0020 (
    PriceSearch.Saved.insert state0833_0021 verified0833_0021 (
    PriceSearch.Saved.insert state0833_0022 verified0833_0022 (
    PriceSearch.Saved.insert state0833_0023 verified0833_0023 (
    PriceSearch.Saved.empty ledger0833 ranks0833)))))))))

private theorem verified0833_0024 : state0833_0024.Tested ledger0833 ranks0833 :=
  saved0833_0024.completes state0833_0024 (by decide +kernel)

private def state0833_0025 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,5)],[0,1,2,4,5,6,7],190185472⟩

private theorem verified0833_0025 : state0833_0025.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0026 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,3)],[0,1,2,4,5,6,7],191397888⟩

private theorem verified0833_0026 : state0833_0026.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0027 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,8)],[0,1,2,4,5,6,7],185499648⟩

private theorem verified0833_0027 : state0833_0027.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0028 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,4)],[0,1,2,4,5,6,7],191397888⟩

private theorem verified0833_0028 : state0833_0028.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0029 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,2)],[0,1,2,4,5,6,7],185499648⟩

private theorem verified0833_0029 : state0833_0029.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0030 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,7)],[0,1,2,4,5,6,7],179601408⟩

private theorem verified0833_0030 : state0833_0030.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0031 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,6)],[0,1,2,4,5,6,7],179601408⟩

private theorem verified0833_0031 : state0833_0031.Tested ledger0833 ranks0833 :=
  by decide +kernel

private def state0833_0032 : PriceSearch.SearchPosition := ledger0833.rootPosition

private def saved0833_0032 : PriceSearch.Saved ledger0833 ranks0833 :=
  PriceSearch.Saved.insert state0833_0024 verified0833_0024 (
    PriceSearch.Saved.insert state0833_0025 verified0833_0025 (
    PriceSearch.Saved.insert state0833_0026 verified0833_0026 (
    PriceSearch.Saved.insert state0833_0027 verified0833_0027 (
    PriceSearch.Saved.insert state0833_0028 verified0833_0028 (
    PriceSearch.Saved.insert state0833_0029 verified0833_0029 (
    PriceSearch.Saved.insert state0833_0030 verified0833_0030 (
    PriceSearch.Saved.insert state0833_0031 verified0833_0031 (
    PriceSearch.Saved.empty ledger0833 ranks0833))))))))

private theorem verified0833_0032 : state0833_0032.Tested ledger0833 ranks0833 :=
  saved0833_0032.completes state0833_0032 (by decide +kernel)

theorem covered0833 : ledger0833.Certificate :=
  ledger0833.certificate_search ranks0833 checkedHeader0833 verified0833_0032

end Levine.BookPair.PriceChecks
