import Levine.BookPairPriceData.Part025
import Levine.BookPairPriceData.Part042
import Levine.BookPairPriceRankData.Part025
import Levine.BookPairPriceRankData.Part042
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0169 : ledger0169.sortedSlot ranks0169 0=true :=
  by decide +kernel

private theorem ordered_1_0169 : ledger0169.sortedSlot ranks0169 1=true :=
  by decide +kernel

private theorem ordered_2_0169 : ledger0169.sortedSlot ranks0169 2=true :=
  by decide +kernel

private theorem ordered_3_0169 : ledger0169.sortedSlot ranks0169 3=true :=
  by decide +kernel

private theorem ordered_4_0169 : ledger0169.sortedSlot ranks0169 4=true :=
  by decide +kernel

private theorem ordered_5_0169 : ledger0169.sortedSlot ranks0169 5=true :=
  by decide +kernel

private theorem ordered_6_0169 : ledger0169.sortedSlot ranks0169 6=true :=
  by decide +kernel

private theorem ordered_7_0169 : ledger0169.sortedSlot ranks0169 7=true :=
  by decide +kernel

private theorem names_0_0169 : ledger0169.coveredSlot ranks0169 0=true :=
  by decide +kernel

private theorem names_1_0169 : ledger0169.coveredSlot ranks0169 1=true :=
  by decide +kernel

private theorem names_2_0169 : ledger0169.coveredSlot ranks0169 2=true :=
  by decide +kernel

private theorem names_3_0169 : ledger0169.coveredSlot ranks0169 3=true :=
  by decide +kernel

private theorem names_4_0169 : ledger0169.coveredSlot ranks0169 4=true :=
  by decide +kernel

private theorem names_5_0169 : ledger0169.coveredSlot ranks0169 5=true :=
  by decide +kernel

private theorem names_6_0169 : ledger0169.coveredSlot ranks0169 6=true :=
  by decide +kernel

private theorem names_7_0169 : ledger0169.coveredSlot ranks0169 7=true :=
  by decide +kernel

private theorem checkedSlots0169 : ledger0169.slotChecks ranks0169=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0169.sortedSlot ranks0169 u && ledger0169.coveredSlot ranks0169 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0169,names_0_0169⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0169,names_1_0169⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0169,names_2_0169⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0169,names_3_0169⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0169,names_4_0169⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0169,names_5_0169⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0169,names_6_0169⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0169,names_7_0169⟩)

private theorem pair0_2_0169 : ledger0169.rawTestPair ranks0169 0 2=true :=
  by decide +kernel

private theorem pair0_3_0169 : ledger0169.rawTestPair ranks0169 0 3=true :=
  by decide +kernel

private theorem pair0_4_0169 : ledger0169.rawTestPair ranks0169 0 4=true :=
  by decide +kernel

private theorem pair0_5_0169 : ledger0169.rawTestPair ranks0169 0 5=true :=
  by decide +kernel

private theorem pair0_6_0169 : ledger0169.rawTestPair ranks0169 0 6=true :=
  by decide +kernel

private theorem pair0_7_0169 : ledger0169.rawTestPair ranks0169 0 7=true :=
  by decide +kernel

private theorem pairs0_0169 : (List.finRange 8).all (ledger0169.rawTestPair ranks0169 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0169.rawTestPair ranks0169 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0169 pair0_3_0169 pair0_4_0169 pair0_5_0169 pair0_6_0169 pair0_7_0169

private theorem pairs1_0169 : (List.finRange 8).all (ledger0169.rawTestPair ranks0169 1)=true :=
  by decide +kernel

private theorem pairs2_0169 : (List.finRange 8).all (ledger0169.rawTestPair ranks0169 2)=true :=
  by decide +kernel

private theorem pairs3_0169 : (List.finRange 8).all (ledger0169.rawTestPair ranks0169 3)=true :=
  by decide +kernel

private theorem pairs4_0169 : (List.finRange 8).all (ledger0169.rawTestPair ranks0169 4)=true :=
  by decide +kernel

private theorem pairs5_0169 : (List.finRange 8).all (ledger0169.rawTestPair ranks0169 5)=true :=
  by decide +kernel

private theorem pairs6_0169 : (List.finRange 8).all (ledger0169.rawTestPair ranks0169 6)=true :=
  by decide +kernel

private theorem pairs7_0169 : (List.finRange 8).all (ledger0169.rawTestPair ranks0169 7)=true :=
  by decide +kernel

private theorem tail_0_0169 : ledger0169.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0169 : ledger0169.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0169 : ledger0169.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0169 : ledger0169.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0169 : ledger0169.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0169 : ledger0169.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0169 : ledger0169.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0169 : ledger0169.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0169 : ledger0169.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0169 : ledger0169.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0169 : ledger0169.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0169 : ledger0169.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0169 : ledger0169.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0169 : ledger0169.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0169 : ledger0169.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0169 : ledger0169.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0169 : ledger0169.searchHeader ranks0169=true :=
  ledger0169.header_of_parts ranks0169 checkedSlots0169
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0169.rawTestPair ranks0169 u)) pairs0_0169 pairs1_0169 pairs2_0169 pairs3_0169 pairs4_0169 pairs5_0169 pairs6_0169 pairs7_0169)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0169.tailWindow) tail_0_0169 tail_1_0169 tail_2_0169 tail_3_0169 tail_4_0169 tail_5_0169 tail_6_0169 tail_7_0169 tail_8_0169 tail_9_0169 tail_10_0169 tail_11_0169 tail_12_0169 tail_13_0169 tail_14_0169 tail_15_0169)

theorem covered0169 : ledger0169.Certificate :=
  ledger0169.certificate_search ranks0169 checkedHeader0169 (by decide +kernel)

private theorem ordered_0_0165 : ledger0165.sortedSlot ranks0165 0=true :=
  by decide +kernel

private theorem ordered_1_0165 : ledger0165.sortedSlot ranks0165 1=true :=
  by decide +kernel

private theorem ordered_2_0165 : ledger0165.sortedSlot ranks0165 2=true :=
  by decide +kernel

private theorem ordered_3_0165 : ledger0165.sortedSlot ranks0165 3=true :=
  by decide +kernel

private theorem ordered_4_0165 : ledger0165.sortedSlot ranks0165 4=true :=
  by decide +kernel

private theorem ordered_5_0165 : ledger0165.sortedSlot ranks0165 5=true :=
  by decide +kernel

private theorem ordered_6_0165 : ledger0165.sortedSlot ranks0165 6=true :=
  by decide +kernel

private theorem ordered_7_0165 : ledger0165.sortedSlot ranks0165 7=true :=
  by decide +kernel

private theorem names_0_0165 : ledger0165.coveredSlot ranks0165 0=true :=
  by decide +kernel

private theorem names_1_0165 : ledger0165.coveredSlot ranks0165 1=true :=
  by decide +kernel

private theorem names_2_0165 : ledger0165.coveredSlot ranks0165 2=true :=
  by decide +kernel

private theorem names_3_0165 : ledger0165.coveredSlot ranks0165 3=true :=
  by decide +kernel

private theorem names_4_0165 : ledger0165.coveredSlot ranks0165 4=true :=
  by decide +kernel

private theorem names_5_0165 : ledger0165.coveredSlot ranks0165 5=true :=
  by decide +kernel

private theorem names_6_0165 : ledger0165.coveredSlot ranks0165 6=true :=
  by decide +kernel

private theorem names_7_0165 : ledger0165.coveredSlot ranks0165 7=true :=
  by decide +kernel

private theorem checkedSlots0165 : ledger0165.slotChecks ranks0165=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0165.sortedSlot ranks0165 u && ledger0165.coveredSlot ranks0165 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0165,names_0_0165⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0165,names_1_0165⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0165,names_2_0165⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0165,names_3_0165⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0165,names_4_0165⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0165,names_5_0165⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0165,names_6_0165⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0165,names_7_0165⟩)

private theorem pair0_1_0165 : ledger0165.rawTestPair ranks0165 0 1=true :=
  by decide +kernel

private theorem pair0_2_0165 : ledger0165.rawTestPair ranks0165 0 2=true :=
  by decide +kernel

private theorem pair0_3_0165 : ledger0165.rawTestPair ranks0165 0 3=true :=
  by decide +kernel

private theorem pair0_4_0165 : ledger0165.rawTestPair ranks0165 0 4=true :=
  by decide +kernel

private theorem pair0_5_0165 : ledger0165.rawTestPair ranks0165 0 5=true :=
  by decide +kernel

private theorem pair0_6_0165 : ledger0165.rawTestPair ranks0165 0 6=true :=
  by decide +kernel

private theorem pair0_7_0165 : ledger0165.rawTestPair ranks0165 0 7=true :=
  by decide +kernel

private theorem pairs0_0165 : (List.finRange 8).all (ledger0165.rawTestPair ranks0165 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0165.rawTestPair ranks0165 0)
    (by decide +kernel) pair0_1_0165 pair0_2_0165 pair0_3_0165 pair0_4_0165 pair0_5_0165 pair0_6_0165 pair0_7_0165

private theorem pairs1_0165 : (List.finRange 8).all (ledger0165.rawTestPair ranks0165 1)=true :=
  by decide +kernel

private theorem pairs2_0165 : (List.finRange 8).all (ledger0165.rawTestPair ranks0165 2)=true :=
  by decide +kernel

private theorem pairs3_0165 : (List.finRange 8).all (ledger0165.rawTestPair ranks0165 3)=true :=
  by decide +kernel

private theorem pairs4_0165 : (List.finRange 8).all (ledger0165.rawTestPair ranks0165 4)=true :=
  by decide +kernel

private theorem pairs5_0165 : (List.finRange 8).all (ledger0165.rawTestPair ranks0165 5)=true :=
  by decide +kernel

private theorem pairs6_0165 : (List.finRange 8).all (ledger0165.rawTestPair ranks0165 6)=true :=
  by decide +kernel

private theorem pairs7_0165 : (List.finRange 8).all (ledger0165.rawTestPair ranks0165 7)=true :=
  by decide +kernel

private theorem tail_0_0165 : ledger0165.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0165 : ledger0165.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0165 : ledger0165.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0165 : ledger0165.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0165 : ledger0165.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0165 : ledger0165.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0165 : ledger0165.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0165 : ledger0165.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0165 : ledger0165.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0165 : ledger0165.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0165 : ledger0165.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0165 : ledger0165.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0165 : ledger0165.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0165 : ledger0165.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0165 : ledger0165.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0165 : ledger0165.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0165 : ledger0165.searchHeader ranks0165=true :=
  ledger0165.header_of_parts ranks0165 checkedSlots0165
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0165.rawTestPair ranks0165 u)) pairs0_0165 pairs1_0165 pairs2_0165 pairs3_0165 pairs4_0165 pairs5_0165 pairs6_0165 pairs7_0165)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0165.tailWindow) tail_0_0165 tail_1_0165 tail_2_0165 tail_3_0165 tail_4_0165 tail_5_0165 tail_6_0165 tail_7_0165 tail_8_0165 tail_9_0165 tail_10_0165 tail_11_0165 tail_12_0165 tail_13_0165 tail_14_0165 tail_15_0165)

theorem covered0165 : ledger0165.Certificate :=
  ledger0165.certificate_search ranks0165 checkedHeader0165 (by decide +kernel)

private theorem ordered_0_0167 : ledger0167.sortedSlot ranks0167 0=true :=
  by decide +kernel

private theorem ordered_1_0167 : ledger0167.sortedSlot ranks0167 1=true :=
  by decide +kernel

private theorem ordered_2_0167 : ledger0167.sortedSlot ranks0167 2=true :=
  by decide +kernel

private theorem ordered_3_0167 : ledger0167.sortedSlot ranks0167 3=true :=
  by decide +kernel

private theorem ordered_4_0167 : ledger0167.sortedSlot ranks0167 4=true :=
  by decide +kernel

private theorem ordered_5_0167 : ledger0167.sortedSlot ranks0167 5=true :=
  by decide +kernel

private theorem ordered_6_0167 : ledger0167.sortedSlot ranks0167 6=true :=
  by decide +kernel

private theorem ordered_7_0167 : ledger0167.sortedSlot ranks0167 7=true :=
  by decide +kernel

private theorem names_0_0167 : ledger0167.coveredSlot ranks0167 0=true :=
  by decide +kernel

private theorem names_1_0167 : ledger0167.coveredSlot ranks0167 1=true :=
  by decide +kernel

private theorem names_2_0167 : ledger0167.coveredSlot ranks0167 2=true :=
  by decide +kernel

private theorem names_3_0167 : ledger0167.coveredSlot ranks0167 3=true :=
  by decide +kernel

private theorem names_4_0167 : ledger0167.coveredSlot ranks0167 4=true :=
  by decide +kernel

private theorem names_5_0167 : ledger0167.coveredSlot ranks0167 5=true :=
  by decide +kernel

private theorem names_6_0167 : ledger0167.coveredSlot ranks0167 6=true :=
  by decide +kernel

private theorem names_7_0167 : ledger0167.coveredSlot ranks0167 7=true :=
  by decide +kernel

private theorem checkedSlots0167 : ledger0167.slotChecks ranks0167=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0167.sortedSlot ranks0167 u && ledger0167.coveredSlot ranks0167 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0167,names_0_0167⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0167,names_1_0167⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0167,names_2_0167⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0167,names_3_0167⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0167,names_4_0167⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0167,names_5_0167⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0167,names_6_0167⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0167,names_7_0167⟩)

private theorem pair0_1_0167 : ledger0167.rawTestPair ranks0167 0 1=true :=
  by decide +kernel

private theorem pair0_2_0167 : ledger0167.rawTestPair ranks0167 0 2=true :=
  by decide +kernel

private theorem pair0_3_0167 : ledger0167.rawTestPair ranks0167 0 3=true :=
  by decide +kernel

private theorem pair0_4_0167 : ledger0167.rawTestPair ranks0167 0 4=true :=
  by decide +kernel

private theorem pair0_5_0167 : ledger0167.rawTestPair ranks0167 0 5=true :=
  by decide +kernel

private theorem pair0_6_0167 : ledger0167.rawTestPair ranks0167 0 6=true :=
  by decide +kernel

private theorem pairs0_0167 : (List.finRange 8).all (ledger0167.rawTestPair ranks0167 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0167.rawTestPair ranks0167 0)
    (by decide +kernel) pair0_1_0167 pair0_2_0167 pair0_3_0167 pair0_4_0167 pair0_5_0167 pair0_6_0167 (by decide +kernel)

private theorem pairs1_0167 : (List.finRange 8).all (ledger0167.rawTestPair ranks0167 1)=true :=
  by decide +kernel

private theorem pairs2_0167 : (List.finRange 8).all (ledger0167.rawTestPair ranks0167 2)=true :=
  by decide +kernel

private theorem pairs3_0167 : (List.finRange 8).all (ledger0167.rawTestPair ranks0167 3)=true :=
  by decide +kernel

private theorem pairs4_0167 : (List.finRange 8).all (ledger0167.rawTestPair ranks0167 4)=true :=
  by decide +kernel

private theorem pairs5_0167 : (List.finRange 8).all (ledger0167.rawTestPair ranks0167 5)=true :=
  by decide +kernel

private theorem pairs6_0167 : (List.finRange 8).all (ledger0167.rawTestPair ranks0167 6)=true :=
  by decide +kernel

private theorem pairs7_0167 : (List.finRange 8).all (ledger0167.rawTestPair ranks0167 7)=true :=
  by decide +kernel

private theorem tail_0_0167 : ledger0167.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0167 : ledger0167.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0167 : ledger0167.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0167 : ledger0167.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0167 : ledger0167.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0167 : ledger0167.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0167 : ledger0167.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0167 : ledger0167.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0167 : ledger0167.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0167 : ledger0167.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0167 : ledger0167.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0167 : ledger0167.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0167 : ledger0167.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0167 : ledger0167.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0167 : ledger0167.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0167 : ledger0167.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0167 : ledger0167.searchHeader ranks0167=true :=
  ledger0167.header_of_parts ranks0167 checkedSlots0167
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0167.rawTestPair ranks0167 u)) pairs0_0167 pairs1_0167 pairs2_0167 pairs3_0167 pairs4_0167 pairs5_0167 pairs6_0167 pairs7_0167)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0167.tailWindow) tail_0_0167 tail_1_0167 tail_2_0167 tail_3_0167 tail_4_0167 tail_5_0167 tail_6_0167 tail_7_0167 tail_8_0167 tail_9_0167 tail_10_0167 tail_11_0167 tail_12_0167 tail_13_0167 tail_14_0167 tail_15_0167)

theorem covered0167 : ledger0167.Certificate :=
  ledger0167.certificate_search ranks0167 checkedHeader0167 (by decide +kernel)

private theorem ordered_0_0168 : ledger0168.sortedSlot ranks0168 0=true :=
  by decide +kernel

private theorem ordered_1_0168 : ledger0168.sortedSlot ranks0168 1=true :=
  by decide +kernel

private theorem ordered_2_0168 : ledger0168.sortedSlot ranks0168 2=true :=
  by decide +kernel

private theorem ordered_3_0168 : ledger0168.sortedSlot ranks0168 3=true :=
  by decide +kernel

private theorem ordered_4_0168 : ledger0168.sortedSlot ranks0168 4=true :=
  by decide +kernel

private theorem ordered_5_0168 : ledger0168.sortedSlot ranks0168 5=true :=
  by decide +kernel

private theorem ordered_6_0168 : ledger0168.sortedSlot ranks0168 6=true :=
  by decide +kernel

private theorem ordered_7_0168 : ledger0168.sortedSlot ranks0168 7=true :=
  by decide +kernel

private theorem names_0_0168 : ledger0168.coveredSlot ranks0168 0=true :=
  by decide +kernel

private theorem names_1_0168 : ledger0168.coveredSlot ranks0168 1=true :=
  by decide +kernel

private theorem names_2_0168 : ledger0168.coveredSlot ranks0168 2=true :=
  by decide +kernel

private theorem names_3_0168 : ledger0168.coveredSlot ranks0168 3=true :=
  by decide +kernel

private theorem names_4_0168 : ledger0168.coveredSlot ranks0168 4=true :=
  by decide +kernel

private theorem names_5_0168 : ledger0168.coveredSlot ranks0168 5=true :=
  by decide +kernel

private theorem names_6_0168 : ledger0168.coveredSlot ranks0168 6=true :=
  by decide +kernel

private theorem names_7_0168 : ledger0168.coveredSlot ranks0168 7=true :=
  by decide +kernel

private theorem checkedSlots0168 : ledger0168.slotChecks ranks0168=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0168.sortedSlot ranks0168 u && ledger0168.coveredSlot ranks0168 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0168,names_0_0168⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0168,names_1_0168⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0168,names_2_0168⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0168,names_3_0168⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0168,names_4_0168⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0168,names_5_0168⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0168,names_6_0168⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0168,names_7_0168⟩)

private theorem pair0_1_0168 : ledger0168.rawTestPair ranks0168 0 1=true :=
  by decide +kernel

private theorem pair0_2_0168 : ledger0168.rawTestPair ranks0168 0 2=true :=
  by decide +kernel

private theorem pair0_3_0168 : ledger0168.rawTestPair ranks0168 0 3=true :=
  by decide +kernel

private theorem pair0_4_0168 : ledger0168.rawTestPair ranks0168 0 4=true :=
  by decide +kernel

private theorem pair0_5_0168 : ledger0168.rawTestPair ranks0168 0 5=true :=
  by decide +kernel

private theorem pair0_6_0168 : ledger0168.rawTestPair ranks0168 0 6=true :=
  by decide +kernel

private theorem pair0_7_0168 : ledger0168.rawTestPair ranks0168 0 7=true :=
  by decide +kernel

private theorem pairs0_0168 : (List.finRange 8).all (ledger0168.rawTestPair ranks0168 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0168.rawTestPair ranks0168 0)
    (by decide +kernel) pair0_1_0168 pair0_2_0168 pair0_3_0168 pair0_4_0168 pair0_5_0168 pair0_6_0168 pair0_7_0168

private theorem pairs1_0168 : (List.finRange 8).all (ledger0168.rawTestPair ranks0168 1)=true :=
  by decide +kernel

private theorem pairs2_0168 : (List.finRange 8).all (ledger0168.rawTestPair ranks0168 2)=true :=
  by decide +kernel

private theorem pairs3_0168 : (List.finRange 8).all (ledger0168.rawTestPair ranks0168 3)=true :=
  by decide +kernel

private theorem pairs4_0168 : (List.finRange 8).all (ledger0168.rawTestPair ranks0168 4)=true :=
  by decide +kernel

private theorem pairs5_0168 : (List.finRange 8).all (ledger0168.rawTestPair ranks0168 5)=true :=
  by decide +kernel

private theorem pairs6_0168 : (List.finRange 8).all (ledger0168.rawTestPair ranks0168 6)=true :=
  by decide +kernel

private theorem pairs7_0168 : (List.finRange 8).all (ledger0168.rawTestPair ranks0168 7)=true :=
  by decide +kernel

private theorem tail_0_0168 : ledger0168.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0168 : ledger0168.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0168 : ledger0168.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0168 : ledger0168.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0168 : ledger0168.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0168 : ledger0168.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0168 : ledger0168.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0168 : ledger0168.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0168 : ledger0168.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0168 : ledger0168.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0168 : ledger0168.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0168 : ledger0168.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0168 : ledger0168.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0168 : ledger0168.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0168 : ledger0168.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0168 : ledger0168.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0168 : ledger0168.searchHeader ranks0168=true :=
  ledger0168.header_of_parts ranks0168 checkedSlots0168
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0168.rawTestPair ranks0168 u)) pairs0_0168 pairs1_0168 pairs2_0168 pairs3_0168 pairs4_0168 pairs5_0168 pairs6_0168 pairs7_0168)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0168.tailWindow) tail_0_0168 tail_1_0168 tail_2_0168 tail_3_0168 tail_4_0168 tail_5_0168 tail_6_0168 tail_7_0168 tail_8_0168 tail_9_0168 tail_10_0168 tail_11_0168 tail_12_0168 tail_13_0168 tail_14_0168 tail_15_0168)

theorem covered0168 : ledger0168.Certificate :=
  ledger0168.certificate_search ranks0168 checkedHeader0168 (by decide +kernel)

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0155 : ledger0155.sortedSlot ranks0155 0=true :=
  by decide +kernel

private theorem ordered_1_0155 : ledger0155.sortedSlot ranks0155 1=true :=
  by decide +kernel

private theorem ordered_2_0155 : ledger0155.sortedSlot ranks0155 2=true :=
  by decide +kernel

private theorem ordered_3_0155 : ledger0155.sortedSlot ranks0155 3=true :=
  by decide +kernel

private theorem ordered_4_0155 : ledger0155.sortedSlot ranks0155 4=true :=
  by decide +kernel

private theorem ordered_5_0155 : ledger0155.sortedSlot ranks0155 5=true :=
  by decide +kernel

private theorem ordered_6_0155 : ledger0155.sortedSlot ranks0155 6=true :=
  by decide +kernel

private theorem ordered_7_0155 : ledger0155.sortedSlot ranks0155 7=true :=
  by decide +kernel

private theorem names_0_0155 : ledger0155.coveredSlot ranks0155 0=true :=
  by decide +kernel

private theorem names_1_0155 : ledger0155.coveredSlot ranks0155 1=true :=
  by decide +kernel

private theorem names_2_0155 : ledger0155.coveredSlot ranks0155 2=true :=
  by decide +kernel

private theorem names_3_0155 : ledger0155.coveredSlot ranks0155 3=true :=
  by decide +kernel

private theorem names_4_0155 : ledger0155.coveredSlot ranks0155 4=true :=
  by decide +kernel

private theorem names_5_0155 : ledger0155.coveredSlot ranks0155 5=true :=
  by decide +kernel

private theorem names_6_0155 : ledger0155.coveredSlot ranks0155 6=true :=
  by decide +kernel

private theorem names_7_0155 : ledger0155.coveredSlot ranks0155 7=true :=
  by decide +kernel

private theorem checkedSlots0155 : ledger0155.slotChecks ranks0155=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0155.sortedSlot ranks0155 u && ledger0155.coveredSlot ranks0155 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0155,names_0_0155⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0155,names_1_0155⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0155,names_2_0155⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0155,names_3_0155⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0155,names_4_0155⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0155,names_5_0155⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0155,names_6_0155⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0155,names_7_0155⟩)

private theorem pair0_1_0155 : ledger0155.rawTestPair ranks0155 0 1=true :=
  by decide +kernel

private theorem pair0_2_0155 : ledger0155.rawTestPair ranks0155 0 2=true :=
  by decide +kernel

private theorem pair0_3_0155 : ledger0155.rawTestPair ranks0155 0 3=true :=
  by decide +kernel

private theorem pair0_4_0155 : ledger0155.rawTestPair ranks0155 0 4=true :=
  by decide +kernel

private theorem pair0_5_0155 : ledger0155.rawTestPair ranks0155 0 5=true :=
  by decide +kernel

private theorem pair0_6_0155 : ledger0155.rawTestPair ranks0155 0 6=true :=
  by decide +kernel

private theorem pair0_7_0155 : ledger0155.rawTestPair ranks0155 0 7=true :=
  by decide +kernel

private theorem pairs0_0155 : (List.finRange 8).all (ledger0155.rawTestPair ranks0155 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0155.rawTestPair ranks0155 0)
    (by decide +kernel) pair0_1_0155 pair0_2_0155 pair0_3_0155 pair0_4_0155 pair0_5_0155 pair0_6_0155 pair0_7_0155

private theorem pairs1_0155 : (List.finRange 8).all (ledger0155.rawTestPair ranks0155 1)=true :=
  by decide +kernel

private theorem pairs2_0155 : (List.finRange 8).all (ledger0155.rawTestPair ranks0155 2)=true :=
  by decide +kernel

private theorem pairs3_0155 : (List.finRange 8).all (ledger0155.rawTestPair ranks0155 3)=true :=
  by decide +kernel

private theorem pairs4_0155 : (List.finRange 8).all (ledger0155.rawTestPair ranks0155 4)=true :=
  by decide +kernel

private theorem pairs5_0155 : (List.finRange 8).all (ledger0155.rawTestPair ranks0155 5)=true :=
  by decide +kernel

private theorem pairs6_0155 : (List.finRange 8).all (ledger0155.rawTestPair ranks0155 6)=true :=
  by decide +kernel

private theorem pairs7_0155 : (List.finRange 8).all (ledger0155.rawTestPair ranks0155 7)=true :=
  by decide +kernel

private theorem tail_0_0155 : ledger0155.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0155 : ledger0155.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0155 : ledger0155.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0155 : ledger0155.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0155 : ledger0155.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0155 : ledger0155.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0155 : ledger0155.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0155 : ledger0155.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0155 : ledger0155.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0155 : ledger0155.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0155 : ledger0155.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0155 : ledger0155.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0155 : ledger0155.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0155 : ledger0155.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0155 : ledger0155.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0155 : ledger0155.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0155 : ledger0155.searchHeader ranks0155=true :=
  ledger0155.header_of_parts ranks0155 checkedSlots0155
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0155.rawTestPair ranks0155 u)) pairs0_0155 pairs1_0155 pairs2_0155 pairs3_0155 pairs4_0155 pairs5_0155 pairs6_0155 pairs7_0155)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0155.tailWindow) tail_0_0155 tail_1_0155 tail_2_0155 tail_3_0155 tail_4_0155 tail_5_0155 tail_6_0155 tail_7_0155 tail_8_0155 tail_9_0155 tail_10_0155 tail_11_0155 tail_12_0155 tail_13_0155 tail_14_0155 tail_15_0155)

private def state0155_0000 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2)],[0,2],1356865536⟩

private theorem verified0155_0000 : state0155_0000.Tested ledger0155 ranks0155 :=
  by decide +kernel

private def state0155_0001 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3)],[0,1,2],1167212544⟩

private def saved0155_0001 : PriceSearch.Saved ledger0155 ranks0155 :=
  PriceSearch.Saved.insert state0155_0000 verified0155_0000 (
    PriceSearch.Saved.empty ledger0155 ranks0155)

private theorem verified0155_0001 : state0155_0001.Tested ledger0155 ranks0155 :=
  saved0155_0001.completes state0155_0001 (by decide +kernel)

private def state0155_0002 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(4,1,3),(5,0,4),(6,1,4)],[0,1,2,7],943325184⟩

private def saved0155_0002 : PriceSearch.Saved ledger0155 ranks0155 :=
  PriceSearch.Saved.insert state0155_0001 verified0155_0001 (
    PriceSearch.Saved.empty ledger0155 ranks0155)

private theorem verified0155_0002 : state0155_0002.Tested ledger0155 ranks0155 :=
  saved0155_0002.completes state0155_0002 (by decide +kernel)

private def state0155_0003 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,3),(5,0,4)],[0,1,2,6,7],715081728⟩

private def saved0155_0003 : PriceSearch.Saved ledger0155 ranks0155 :=
  PriceSearch.Saved.insert state0155_0002 verified0155_0002 (
    PriceSearch.Saved.empty ledger0155 ranks0155)

private theorem verified0155_0003 : state0155_0003.Tested ledger0155 ranks0155 :=
  saved0155_0003.completes state0155_0003 (by decide +kernel)

private def state0155_0004 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,0,10)],[0,1,2,6,7],657936384⟩

private theorem verified0155_0004 : state0155_0004.Tested ledger0155 ranks0155 :=
  by decide +kernel

private def state0155_0005 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,3),(5,0,3)],[0,1,2,6,7],654802944⟩

private theorem verified0155_0005 : state0155_0005.Tested ledger0155 ranks0155 :=
  by decide +kernel

private def state0155_0006 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,1,3)],[0,1,2,5,6,7],489357312⟩

private def saved0155_0006 : PriceSearch.Saved ledger0155 ranks0155 :=
  PriceSearch.Saved.insert state0155_0003 verified0155_0003 (
    PriceSearch.Saved.insert state0155_0004 verified0155_0004 (
    PriceSearch.Saved.insert state0155_0005 verified0155_0005 (
    PriceSearch.Saved.empty ledger0155 ranks0155)))

private theorem verified0155_0006 : state0155_0006.Tested ledger0155 ranks0155 :=
  saved0155_0006.completes state0155_0006 (by decide +kernel)

private def state0155_0007 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,1,10)],[0,1,2,5,6,7],439769088⟩

private theorem verified0155_0007 : state0155_0007.Tested ledger0155 ranks0155 :=
  by decide +kernel

private def state0155_0008 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,1,4)],[0,1,2,5,6,7],442963968⟩

private theorem verified0155_0008 : state0155_0008.Tested ledger0155 ranks0155 :=
  by decide +kernel

private def state0155_0009 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,1,8)],[0,1,2,5,6,7],436328448⟩

private theorem verified0155_0009 : state0155_0009.Tested ledger0155 ranks0155 :=
  by decide +kernel

private def state0155_0010 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,1,5)],[0,1,2,5,6,7],440721408⟩

private theorem verified0155_0010 : state0155_0010.Tested ledger0155 ranks0155 :=
  by decide +kernel

private def state0155_0011 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,1,7)],[0,1,2,5,6,7],437465088⟩

private theorem verified0155_0011 : state0155_0011.Tested ledger0155 ranks0155 :=
  by decide +kernel

private def state0155_0012 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],258465792⟩

private def saved0155_0012 : PriceSearch.Saved ledger0155 ranks0155 :=
  PriceSearch.Saved.insert state0155_0006 verified0155_0006 (
    PriceSearch.Saved.insert state0155_0007 verified0155_0007 (
    PriceSearch.Saved.insert state0155_0008 verified0155_0008 (
    PriceSearch.Saved.insert state0155_0009 verified0155_0009 (
    PriceSearch.Saved.insert state0155_0010 verified0155_0010 (
    PriceSearch.Saved.insert state0155_0011 verified0155_0011 (
    PriceSearch.Saved.empty ledger0155 ranks0155))))))

private theorem verified0155_0012 : state0155_0012.Tested ledger0155 ranks0155 :=
  saved0155_0012.completes state0155_0012 (by decide +kernel)

private def state0155_0013 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,2)],[0,1,2,4,5,6,7],198991872⟩

private theorem verified0155_0013 : state0155_0013.Tested ledger0155 ranks0155 :=
  by decide +kernel

private def state0155_0014 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,4)],[0,1,2,4,5,6,7],196251648⟩

private theorem verified0155_0014 : state0155_0014.Tested ledger0155 ranks0155 :=
  by decide +kernel

private def state0155_0015 : PriceSearch.SearchPosition := ledger0155.rootPosition

private def saved0155_0015 : PriceSearch.Saved ledger0155 ranks0155 :=
  PriceSearch.Saved.insert state0155_0012 verified0155_0012 (
    PriceSearch.Saved.insert state0155_0013 verified0155_0013 (
    PriceSearch.Saved.insert state0155_0014 verified0155_0014 (
    PriceSearch.Saved.empty ledger0155 ranks0155)))

private theorem verified0155_0015 : state0155_0015.Tested ledger0155 ranks0155 :=
  saved0155_0015.completes state0155_0015 (by decide +kernel)

theorem covered0155 : ledger0155.Certificate :=
  ledger0155.certificate_search ranks0155 checkedHeader0155 verified0155_0015

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0156 : ledger0156.sortedSlot ranks0156 0=true :=
  by decide +kernel

private theorem ordered_1_0156 : ledger0156.sortedSlot ranks0156 1=true :=
  by decide +kernel

private theorem ordered_2_0156 : ledger0156.sortedSlot ranks0156 2=true :=
  by decide +kernel

private theorem ordered_3_0156 : ledger0156.sortedSlot ranks0156 3=true :=
  by decide +kernel

private theorem ordered_4_0156 : ledger0156.sortedSlot ranks0156 4=true :=
  by decide +kernel

private theorem ordered_5_0156 : ledger0156.sortedSlot ranks0156 5=true :=
  by decide +kernel

private theorem ordered_6_0156 : ledger0156.sortedSlot ranks0156 6=true :=
  by decide +kernel

private theorem ordered_7_0156 : ledger0156.sortedSlot ranks0156 7=true :=
  by decide +kernel

private theorem names_0_0156 : ledger0156.coveredSlot ranks0156 0=true :=
  by decide +kernel

private theorem names_1_0156 : ledger0156.coveredSlot ranks0156 1=true :=
  by decide +kernel

private theorem names_2_0156 : ledger0156.coveredSlot ranks0156 2=true :=
  by decide +kernel

private theorem names_3_0156 : ledger0156.coveredSlot ranks0156 3=true :=
  by decide +kernel

private theorem names_4_0156 : ledger0156.coveredSlot ranks0156 4=true :=
  by decide +kernel

private theorem names_5_0156 : ledger0156.coveredSlot ranks0156 5=true :=
  by decide +kernel

private theorem names_6_0156 : ledger0156.coveredSlot ranks0156 6=true :=
  by decide +kernel

private theorem names_7_0156 : ledger0156.coveredSlot ranks0156 7=true :=
  by decide +kernel

private theorem checkedSlots0156 : ledger0156.slotChecks ranks0156=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0156.sortedSlot ranks0156 u && ledger0156.coveredSlot ranks0156 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0156,names_0_0156⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0156,names_1_0156⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0156,names_2_0156⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0156,names_3_0156⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0156,names_4_0156⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0156,names_5_0156⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0156,names_6_0156⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0156,names_7_0156⟩)

private theorem pair0_1_0156 : ledger0156.rawTestPair ranks0156 0 1=true :=
  by decide +kernel

private theorem pair0_2_0156 : ledger0156.rawTestPair ranks0156 0 2=true :=
  by decide +kernel

private theorem pair0_3_0156 : ledger0156.rawTestPair ranks0156 0 3=true :=
  by decide +kernel

private theorem pair0_4_0156 : ledger0156.rawTestPair ranks0156 0 4=true :=
  by decide +kernel

private theorem pair0_5_0156 : ledger0156.rawTestPair ranks0156 0 5=true :=
  by decide +kernel

private theorem pair0_6_0156 : ledger0156.rawTestPair ranks0156 0 6=true :=
  by decide +kernel

private theorem pair0_7_0156 : ledger0156.rawTestPair ranks0156 0 7=true :=
  by decide +kernel

private theorem pairs0_0156 : (List.finRange 8).all (ledger0156.rawTestPair ranks0156 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0156.rawTestPair ranks0156 0)
    (by decide +kernel) pair0_1_0156 pair0_2_0156 pair0_3_0156 pair0_4_0156 pair0_5_0156 pair0_6_0156 pair0_7_0156

private theorem pairs1_0156 : (List.finRange 8).all (ledger0156.rawTestPair ranks0156 1)=true :=
  by decide +kernel

private theorem pairs2_0156 : (List.finRange 8).all (ledger0156.rawTestPair ranks0156 2)=true :=
  by decide +kernel

private theorem pairs3_0156 : (List.finRange 8).all (ledger0156.rawTestPair ranks0156 3)=true :=
  by decide +kernel

private theorem pairs4_0156 : (List.finRange 8).all (ledger0156.rawTestPair ranks0156 4)=true :=
  by decide +kernel

private theorem pairs5_0156 : (List.finRange 8).all (ledger0156.rawTestPair ranks0156 5)=true :=
  by decide +kernel

private theorem pairs6_0156 : (List.finRange 8).all (ledger0156.rawTestPair ranks0156 6)=true :=
  by decide +kernel

private theorem pairs7_0156 : (List.finRange 8).all (ledger0156.rawTestPair ranks0156 7)=true :=
  by decide +kernel

private theorem tail_0_0156 : ledger0156.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0156 : ledger0156.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0156 : ledger0156.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0156 : ledger0156.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0156 : ledger0156.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0156 : ledger0156.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0156 : ledger0156.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0156 : ledger0156.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0156 : ledger0156.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0156 : ledger0156.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0156 : ledger0156.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0156 : ledger0156.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0156 : ledger0156.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0156 : ledger0156.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0156 : ledger0156.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0156 : ledger0156.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0156 : ledger0156.searchHeader ranks0156=true :=
  ledger0156.header_of_parts ranks0156 checkedSlots0156
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0156.rawTestPair ranks0156 u)) pairs0_0156 pairs1_0156 pairs2_0156 pairs3_0156 pairs4_0156 pairs5_0156 pairs6_0156 pairs7_0156)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0156.tailWindow) tail_0_0156 tail_1_0156 tail_2_0156 tail_3_0156 tail_4_0156 tail_5_0156 tail_6_0156 tail_7_0156 tail_8_0156 tail_9_0156 tail_10_0156 tail_11_0156 tail_12_0156 tail_13_0156 tail_14_0156 tail_15_0156)

private def state0156_0000 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(7,0,3),(5,0,4)],[0,2,4,6],924278784⟩

private theorem verified0156_0000 : state0156_0000.Tested ledger0156 ranks0156 :=
  by decide +kernel

private def state0156_0001 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(7,0,3)],[0,2,4,5,6],716611584⟩

private def saved0156_0001 : PriceSearch.Saved ledger0156 ranks0156 :=
  PriceSearch.Saved.insert state0156_0000 verified0156_0000 (
    PriceSearch.Saved.empty ledger0156 ranks0156)

private theorem verified0156_0001 : state0156_0001.Tested ledger0156 ranks0156 :=
  saved0156_0001.completes state0156_0001 (by decide +kernel)

private def state0156_0002 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(7,0,10)],[0,2,4,5,6],657260544⟩

private theorem verified0156_0002 : state0156_0002.Tested ledger0156 ranks0156 :=
  by decide +kernel

private def state0156_0003 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(7,0,8)],[0,2,4,5,6],657383424⟩

private theorem verified0156_0003 : state0156_0003.Tested ledger0156 ranks0156 :=
  by decide +kernel

private def state0156_0004 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(7,0,9)],[0,2,4,5,6],654802944⟩

private theorem verified0156_0004 : state0156_0004.Tested ledger0156 ranks0156 :=
  by decide +kernel

private def state0156_0005 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],488620032⟩

private def saved0156_0005 : PriceSearch.Saved ledger0156 ranks0156 :=
  PriceSearch.Saved.insert state0156_0001 verified0156_0001 (
    PriceSearch.Saved.insert state0156_0002 verified0156_0002 (
    PriceSearch.Saved.insert state0156_0003 verified0156_0003 (
    PriceSearch.Saved.insert state0156_0004 verified0156_0004 (
    PriceSearch.Saved.empty ledger0156 ranks0156))))

private theorem verified0156_0005 : state0156_0005.Tested ledger0156 ranks0156 :=
  saved0156_0005.completes state0156_0005 (by decide +kernel)

private def state0156_0006 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,10)],[0,2,4,5,6,7],439461888⟩

private theorem verified0156_0006 : state0156_0006.Tested ledger0156 ranks0156 :=
  by decide +kernel

private def state0156_0007 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],437987328⟩

private theorem verified0156_0007 : state0156_0007.Tested ledger0156 ranks0156 :=
  by decide +kernel

private def state0156_0008 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],436758528⟩

private theorem verified0156_0008 : state0156_0008.Tested ledger0156 ranks0156 :=
  by decide +kernel

private def state0156_0009 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],446312448⟩

private theorem verified0156_0009 : state0156_0009.Tested ledger0156 ranks0156 :=
  by decide +kernel

private def state0156_0010 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],440782848⟩

private theorem verified0156_0010 : state0156_0010.Tested ledger0156 ranks0156 :=
  by decide +kernel

private def state0156_0011 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],435775488⟩

private theorem verified0156_0011 : state0156_0011.Tested ledger0156 ranks0156 :=
  by decide +kernel

private def state0156_0012 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],257605632⟩

private def saved0156_0012 : PriceSearch.Saved ledger0156 ranks0156 :=
  PriceSearch.Saved.insert state0156_0005 verified0156_0005 (
    PriceSearch.Saved.insert state0156_0006 verified0156_0006 (
    PriceSearch.Saved.insert state0156_0007 verified0156_0007 (
    PriceSearch.Saved.insert state0156_0008 verified0156_0008 (
    PriceSearch.Saved.insert state0156_0009 verified0156_0009 (
    PriceSearch.Saved.insert state0156_0010 verified0156_0010 (
    PriceSearch.Saved.insert state0156_0011 verified0156_0011 (
    PriceSearch.Saved.empty ledger0156 ranks0156)))))))

private theorem verified0156_0012 : state0156_0012.Tested ledger0156 ranks0156 :=
  saved0156_0012.completes state0156_0012 (by decide +kernel)

private def state0156_0013 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,3)],[0,1,2,4,5,6,7],194961408⟩

private theorem verified0156_0013 : state0156_0013.Tested ledger0156 ranks0156 :=
  by decide +kernel

private def state0156_0014 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,2)],[0,1,2,4,5,6,7],194961408⟩

private theorem verified0156_0014 : state0156_0014.Tested ledger0156 ranks0156 :=
  by decide +kernel

private def state0156_0015 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],192258048⟩

private theorem verified0156_0015 : state0156_0015.Tested ledger0156 ranks0156 :=
  by decide +kernel

private def state0156_0016 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],189677568⟩

private theorem verified0156_0016 : state0156_0016.Tested ledger0156 ranks0156 :=
  by decide +kernel

private def state0156_0017 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,5)],[0,1,2,4,5,6,7],189063168⟩

private theorem verified0156_0017 : state0156_0017.Tested ledger0156 ranks0156 :=
  by decide +kernel

private def state0156_0018 : PriceSearch.SearchPosition := ledger0156.rootPosition

private def saved0156_0018 : PriceSearch.Saved ledger0156 ranks0156 :=
  PriceSearch.Saved.insert state0156_0012 verified0156_0012 (
    PriceSearch.Saved.insert state0156_0013 verified0156_0013 (
    PriceSearch.Saved.insert state0156_0014 verified0156_0014 (
    PriceSearch.Saved.insert state0156_0015 verified0156_0015 (
    PriceSearch.Saved.insert state0156_0016 verified0156_0016 (
    PriceSearch.Saved.insert state0156_0017 verified0156_0017 (
    PriceSearch.Saved.empty ledger0156 ranks0156))))))

private theorem verified0156_0018 : state0156_0018.Tested ledger0156 ranks0156 :=
  saved0156_0018.completes state0156_0018 (by decide +kernel)

theorem covered0156 : ledger0156.Certificate :=
  ledger0156.certificate_search ranks0156 checkedHeader0156 verified0156_0018

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0157 : ledger0157.sortedSlot ranks0157 0=true :=
  by decide +kernel

private theorem ordered_1_0157 : ledger0157.sortedSlot ranks0157 1=true :=
  by decide +kernel

private theorem ordered_2_0157 : ledger0157.sortedSlot ranks0157 2=true :=
  by decide +kernel

private theorem ordered_3_0157 : ledger0157.sortedSlot ranks0157 3=true :=
  by decide +kernel

private theorem ordered_4_0157 : ledger0157.sortedSlot ranks0157 4=true :=
  by decide +kernel

private theorem ordered_5_0157 : ledger0157.sortedSlot ranks0157 5=true :=
  by decide +kernel

private theorem ordered_6_0157 : ledger0157.sortedSlot ranks0157 6=true :=
  by decide +kernel

private theorem ordered_7_0157 : ledger0157.sortedSlot ranks0157 7=true :=
  by decide +kernel

private theorem names_0_0157 : ledger0157.coveredSlot ranks0157 0=true :=
  by decide +kernel

private theorem names_1_0157 : ledger0157.coveredSlot ranks0157 1=true :=
  by decide +kernel

private theorem names_2_0157 : ledger0157.coveredSlot ranks0157 2=true :=
  by decide +kernel

private theorem names_3_0157 : ledger0157.coveredSlot ranks0157 3=true :=
  by decide +kernel

private theorem names_4_0157 : ledger0157.coveredSlot ranks0157 4=true :=
  by decide +kernel

private theorem names_5_0157 : ledger0157.coveredSlot ranks0157 5=true :=
  by decide +kernel

private theorem names_6_0157 : ledger0157.coveredSlot ranks0157 6=true :=
  by decide +kernel

private theorem names_7_0157 : ledger0157.coveredSlot ranks0157 7=true :=
  by decide +kernel

private theorem checkedSlots0157 : ledger0157.slotChecks ranks0157=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0157.sortedSlot ranks0157 u && ledger0157.coveredSlot ranks0157 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0157,names_0_0157⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0157,names_1_0157⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0157,names_2_0157⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0157,names_3_0157⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0157,names_4_0157⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0157,names_5_0157⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0157,names_6_0157⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0157,names_7_0157⟩)

private theorem pair0_1_0157 : ledger0157.rawTestPair ranks0157 0 1=true :=
  by decide +kernel

private theorem pair0_2_0157 : ledger0157.rawTestPair ranks0157 0 2=true :=
  by decide +kernel

private theorem pair0_3_0157 : ledger0157.rawTestPair ranks0157 0 3=true :=
  by decide +kernel

private theorem pair0_4_0157 : ledger0157.rawTestPair ranks0157 0 4=true :=
  by decide +kernel

private theorem pair0_5_0157 : ledger0157.rawTestPair ranks0157 0 5=true :=
  by decide +kernel

private theorem pair0_6_0157 : ledger0157.rawTestPair ranks0157 0 6=true :=
  by decide +kernel

private theorem pair0_7_0157 : ledger0157.rawTestPair ranks0157 0 7=true :=
  by decide +kernel

private theorem pairs0_0157 : (List.finRange 8).all (ledger0157.rawTestPair ranks0157 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0157.rawTestPair ranks0157 0)
    (by decide +kernel) pair0_1_0157 pair0_2_0157 pair0_3_0157 pair0_4_0157 pair0_5_0157 pair0_6_0157 pair0_7_0157

private theorem pairs1_0157 : (List.finRange 8).all (ledger0157.rawTestPair ranks0157 1)=true :=
  by decide +kernel

private theorem pairs2_0157 : (List.finRange 8).all (ledger0157.rawTestPair ranks0157 2)=true :=
  by decide +kernel

private theorem pairs3_0157 : (List.finRange 8).all (ledger0157.rawTestPair ranks0157 3)=true :=
  by decide +kernel

private theorem pairs4_0157 : (List.finRange 8).all (ledger0157.rawTestPair ranks0157 4)=true :=
  by decide +kernel

private theorem pairs5_0157 : (List.finRange 8).all (ledger0157.rawTestPair ranks0157 5)=true :=
  by decide +kernel

private theorem pairs6_0157 : (List.finRange 8).all (ledger0157.rawTestPair ranks0157 6)=true :=
  by decide +kernel

private theorem pairs7_0157 : (List.finRange 8).all (ledger0157.rawTestPair ranks0157 7)=true :=
  by decide +kernel

private theorem tail_0_0157 : ledger0157.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0157 : ledger0157.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0157 : ledger0157.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0157 : ledger0157.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0157 : ledger0157.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0157 : ledger0157.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0157 : ledger0157.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0157 : ledger0157.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0157 : ledger0157.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0157 : ledger0157.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0157 : ledger0157.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0157 : ledger0157.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0157 : ledger0157.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0157 : ledger0157.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0157 : ledger0157.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0157 : ledger0157.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0157 : ledger0157.searchHeader ranks0157=true :=
  ledger0157.header_of_parts ranks0157 checkedSlots0157
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0157.rawTestPair ranks0157 u)) pairs0_0157 pairs1_0157 pairs2_0157 pairs3_0157 pairs4_0157 pairs5_0157 pairs6_0157 pairs7_0157)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0157.tailWindow) tail_0_0157 tail_1_0157 tail_2_0157 tail_3_0157 tail_4_0157 tail_5_0157 tail_6_0157 tail_7_0157 tail_8_0157 tail_9_0157 tail_10_0157 tail_11_0157 tail_12_0157 tail_13_0157 tail_14_0157 tail_15_0157)

private def state0157_0000 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,3),(4,1,3)],[0,6],1366523904⟩

private theorem verified0157_0000 : state0157_0000.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0001 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,3)],[0,4,6],1148657664⟩

private def saved0157_0001 : PriceSearch.Saved ledger0157 ranks0157 :=
  PriceSearch.Saved.insert state0157_0000 verified0157_0000 (
    PriceSearch.Saved.empty ledger0157 ranks0157)

private theorem verified0157_0001 : state0157_0001.Tested ledger0157 ranks0157 :=
  saved0157_0001.completes state0157_0001 (by decide +kernel)

private def state0157_0002 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,10)],[0,4,6],1098153984⟩

private theorem verified0157_0002 : state0157_0002.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0003 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,2)],[0,4,6],1092132864⟩

private theorem verified0157_0003 : state0157_0003.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0004 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,8)],[0,4,6],1097170944⟩

private theorem verified0157_0004 : state0157_0004.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0005 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,2)],[0,4,6,7],947503104⟩

private def saved0157_0005 : PriceSearch.Saved ledger0157 ranks0157 :=
  PriceSearch.Saved.insert state0157_0001 verified0157_0001 (
    PriceSearch.Saved.insert state0157_0002 verified0157_0002 (
    PriceSearch.Saved.insert state0157_0003 verified0157_0003 (
    PriceSearch.Saved.insert state0157_0004 verified0157_0004 (
    PriceSearch.Saved.empty ledger0157 ranks0157))))

private theorem verified0157_0005 : state0157_0005.Tested ledger0157 ranks0157 :=
  saved0157_0005.completes state0157_0005 (by decide +kernel)

private def state0157_0006 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(2,1,2),(5,0,4),(1,0,10)],[0,4,6,7],872054784⟩

private theorem verified0157_0006 : state0157_0006.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0007 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,3)],[0,4,6,7],868958208⟩

private theorem verified0157_0007 : state0157_0007.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0008 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,4)],[0,4,6,7],865671168⟩

private theorem verified0157_0008 : state0157_0008.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0009 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,0,4)],[0,1,4,6,7],717815808⟩

private def saved0157_0009 : PriceSearch.Saved ledger0157 ranks0157 :=
  PriceSearch.Saved.insert state0157_0005 verified0157_0005 (
    PriceSearch.Saved.insert state0157_0006 verified0157_0006 (
    PriceSearch.Saved.insert state0157_0007 verified0157_0007 (
    PriceSearch.Saved.insert state0157_0008 verified0157_0008 (
    PriceSearch.Saved.empty ledger0157 ranks0157))))

private theorem verified0157_0009 : state0157_0009.Tested ledger0157 ranks0157 :=
  saved0157_0009.completes state0157_0009 (by decide +kernel)

private def state0157_0010 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(2,1,2),(5,0,10)],[0,1,4,6,7],659171328⟩

private theorem verified0157_0010 : state0157_0010.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0011 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,0,2)],[0,1,4,6,7],656252928⟩

private theorem verified0157_0011 : state0157_0011.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0012 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,0,1)],[0,1,4,6,7],652345344⟩

private theorem verified0157_0012 : state0157_0012.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0013 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,0,8)],[0,1,4,6,7],655669248⟩

private theorem verified0157_0013 : state0157_0013.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0014 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,0,7)],[0,1,4,6,7],656406528⟩

private theorem verified0157_0014 : state0157_0014.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0015 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,0,5)],[0,1,4,6,7],653580288⟩

private theorem verified0157_0015 : state0157_0015.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0016 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,0,9)],[0,1,4,6,7],650815488⟩

private theorem verified0157_0016 : state0157_0016.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0017 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,2)],[0,1,4,5,6,7],492306432⟩

private def saved0157_0017 : PriceSearch.Saved ledger0157 ranks0157 :=
  PriceSearch.Saved.insert state0157_0009 verified0157_0009 (
    PriceSearch.Saved.insert state0157_0010 verified0157_0010 (
    PriceSearch.Saved.insert state0157_0011 verified0157_0011 (
    PriceSearch.Saved.insert state0157_0012 verified0157_0012 (
    PriceSearch.Saved.insert state0157_0013 verified0157_0013 (
    PriceSearch.Saved.insert state0157_0014 verified0157_0014 (
    PriceSearch.Saved.insert state0157_0015 verified0157_0015 (
    PriceSearch.Saved.insert state0157_0016 verified0157_0016 (
    PriceSearch.Saved.empty ledger0157 ranks0157))))))))

private theorem verified0157_0017 : state0157_0017.Tested ledger0157 ranks0157 :=
  saved0157_0017.completes state0157_0017 (by decide +kernel)

private def state0157_0018 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(2,1,10)],[0,1,4,5,6,7],437772288⟩

private theorem verified0157_0018 : state0157_0018.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0019 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,4)],[0,1,4,5,6,7],442195968⟩

private theorem verified0157_0019 : state0157_0019.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0020 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,3)],[0,1,4,5,6,7],442195968⟩

private theorem verified0157_0020 : state0157_0020.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0021 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,5)],[0,1,4,5,6,7],433348608⟩

private theorem verified0157_0021 : state0157_0021.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0022 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,6)],[0,1,4,5,6,7],433348608⟩

private theorem verified0157_0022 : state0157_0022.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0023 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,7)],[0,1,4,5,6,7],432488448⟩

private theorem verified0157_0023 : state0157_0023.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0024 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,8)],[0,1,4,5,6,7],430522368⟩

private theorem verified0157_0024 : state0157_0024.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0025 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,9)],[0,1,4,5,6,7],429293568⟩

private theorem verified0157_0025 : state0157_0025.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0026 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],263626752⟩

private def saved0157_0026 : PriceSearch.Saved ledger0157 ranks0157 :=
  PriceSearch.Saved.insert state0157_0017 verified0157_0017 (
    PriceSearch.Saved.insert state0157_0018 verified0157_0018 (
    PriceSearch.Saved.insert state0157_0019 verified0157_0019 (
    PriceSearch.Saved.insert state0157_0020 verified0157_0020 (
    PriceSearch.Saved.insert state0157_0021 verified0157_0021 (
    PriceSearch.Saved.insert state0157_0022 verified0157_0022 (
    PriceSearch.Saved.insert state0157_0023 verified0157_0023 (
    PriceSearch.Saved.insert state0157_0024 verified0157_0024 (
    PriceSearch.Saved.insert state0157_0025 verified0157_0025 (
    PriceSearch.Saved.empty ledger0157 ranks0157)))))))))

private theorem verified0157_0026 : state0157_0026.Tested ledger0157 ranks0157 :=
  saved0157_0026.completes state0157_0026 (by decide +kernel)

private def state0157_0027 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,3)],[0,1,2,4,5,6,7],203661312⟩

private theorem verified0157_0027 : state0157_0027.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0028 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,4)],[0,1,2,4,5,6,7],203661312⟩

private theorem verified0157_0028 : state0157_0028.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0029 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],196042752⟩

private theorem verified0157_0029 : state0157_0029.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0030 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],194875392⟩

private theorem verified0157_0030 : state0157_0030.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0031 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,5)],[0,1,2,4,5,6,7],191127552⟩

private theorem verified0157_0031 : state0157_0031.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0032 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,8)],[0,1,2,4,5,6,7],197025792⟩

private theorem verified0157_0032 : state0157_0032.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0033 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,6)],[0,1,2,4,5,6,7],191127552⟩

private theorem verified0157_0033 : state0157_0033.Tested ledger0157 ranks0157 :=
  by decide +kernel

private def state0157_0034 : PriceSearch.SearchPosition := ledger0157.rootPosition

private def saved0157_0034 : PriceSearch.Saved ledger0157 ranks0157 :=
  PriceSearch.Saved.insert state0157_0026 verified0157_0026 (
    PriceSearch.Saved.insert state0157_0027 verified0157_0027 (
    PriceSearch.Saved.insert state0157_0028 verified0157_0028 (
    PriceSearch.Saved.insert state0157_0029 verified0157_0029 (
    PriceSearch.Saved.insert state0157_0030 verified0157_0030 (
    PriceSearch.Saved.insert state0157_0031 verified0157_0031 (
    PriceSearch.Saved.insert state0157_0032 verified0157_0032 (
    PriceSearch.Saved.insert state0157_0033 verified0157_0033 (
    PriceSearch.Saved.empty ledger0157 ranks0157))))))))

private theorem verified0157_0034 : state0157_0034.Tested ledger0157 ranks0157 :=
  saved0157_0034.completes state0157_0034 (by decide +kernel)

theorem covered0157 : ledger0157.Certificate :=
  ledger0157.certificate_search ranks0157 checkedHeader0157 verified0157_0034

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0163 : ledger0163.sortedSlot ranks0163 0=true :=
  by decide +kernel

private theorem ordered_1_0163 : ledger0163.sortedSlot ranks0163 1=true :=
  by decide +kernel

private theorem ordered_2_0163 : ledger0163.sortedSlot ranks0163 2=true :=
  by decide +kernel

private theorem ordered_3_0163 : ledger0163.sortedSlot ranks0163 3=true :=
  by decide +kernel

private theorem ordered_4_0163 : ledger0163.sortedSlot ranks0163 4=true :=
  by decide +kernel

private theorem ordered_5_0163 : ledger0163.sortedSlot ranks0163 5=true :=
  by decide +kernel

private theorem ordered_6_0163 : ledger0163.sortedSlot ranks0163 6=true :=
  by decide +kernel

private theorem ordered_7_0163 : ledger0163.sortedSlot ranks0163 7=true :=
  by decide +kernel

private theorem names_0_0163 : ledger0163.coveredSlot ranks0163 0=true :=
  by decide +kernel

private theorem names_1_0163 : ledger0163.coveredSlot ranks0163 1=true :=
  by decide +kernel

private theorem names_2_0163 : ledger0163.coveredSlot ranks0163 2=true :=
  by decide +kernel

private theorem names_3_0163 : ledger0163.coveredSlot ranks0163 3=true :=
  by decide +kernel

private theorem names_4_0163 : ledger0163.coveredSlot ranks0163 4=true :=
  by decide +kernel

private theorem names_5_0163 : ledger0163.coveredSlot ranks0163 5=true :=
  by decide +kernel

private theorem names_6_0163 : ledger0163.coveredSlot ranks0163 6=true :=
  by decide +kernel

private theorem names_7_0163 : ledger0163.coveredSlot ranks0163 7=true :=
  by decide +kernel

private theorem checkedSlots0163 : ledger0163.slotChecks ranks0163=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0163.sortedSlot ranks0163 u && ledger0163.coveredSlot ranks0163 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0163,names_0_0163⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0163,names_1_0163⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0163,names_2_0163⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0163,names_3_0163⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0163,names_4_0163⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0163,names_5_0163⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0163,names_6_0163⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0163,names_7_0163⟩)

private theorem pair0_1_0163 : ledger0163.rawTestPair ranks0163 0 1=true :=
  by decide +kernel

private theorem pair0_2_0163 : ledger0163.rawTestPair ranks0163 0 2=true :=
  by decide +kernel

private theorem pair0_3_0163 : ledger0163.rawTestPair ranks0163 0 3=true :=
  by decide +kernel

private theorem pair0_4_0163 : ledger0163.rawTestPair ranks0163 0 4=true :=
  by decide +kernel

private theorem pair0_5_0163 : ledger0163.rawTestPair ranks0163 0 5=true :=
  by decide +kernel

private theorem pair0_6_0163 : ledger0163.rawTestPair ranks0163 0 6=true :=
  by decide +kernel

private theorem pair0_7_0163 : ledger0163.rawTestPair ranks0163 0 7=true :=
  by decide +kernel

private theorem pairs0_0163 : (List.finRange 8).all (ledger0163.rawTestPair ranks0163 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0163.rawTestPair ranks0163 0)
    (by decide +kernel) pair0_1_0163 pair0_2_0163 pair0_3_0163 pair0_4_0163 pair0_5_0163 pair0_6_0163 pair0_7_0163

private theorem pairs1_0163 : (List.finRange 8).all (ledger0163.rawTestPair ranks0163 1)=true :=
  by decide +kernel

private theorem pairs2_0163 : (List.finRange 8).all (ledger0163.rawTestPair ranks0163 2)=true :=
  by decide +kernel

private theorem pairs3_0163 : (List.finRange 8).all (ledger0163.rawTestPair ranks0163 3)=true :=
  by decide +kernel

private theorem pairs4_0163 : (List.finRange 8).all (ledger0163.rawTestPair ranks0163 4)=true :=
  by decide +kernel

private theorem pairs5_0163 : (List.finRange 8).all (ledger0163.rawTestPair ranks0163 5)=true :=
  by decide +kernel

private theorem pairs6_0163 : (List.finRange 8).all (ledger0163.rawTestPair ranks0163 6)=true :=
  by decide +kernel

private theorem pairs7_0163 : (List.finRange 8).all (ledger0163.rawTestPair ranks0163 7)=true :=
  by decide +kernel

private theorem tail_0_0163 : ledger0163.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0163 : ledger0163.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0163 : ledger0163.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0163 : ledger0163.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0163 : ledger0163.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0163 : ledger0163.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0163 : ledger0163.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0163 : ledger0163.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0163 : ledger0163.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0163 : ledger0163.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0163 : ledger0163.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0163 : ledger0163.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0163 : ledger0163.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0163 : ledger0163.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0163 : ledger0163.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0163 : ledger0163.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0163 : ledger0163.searchHeader ranks0163=true :=
  ledger0163.header_of_parts ranks0163 checkedSlots0163
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0163.rawTestPair ranks0163 u)) pairs0_0163 pairs1_0163 pairs2_0163 pairs3_0163 pairs4_0163 pairs5_0163 pairs6_0163 pairs7_0163)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0163.tailWindow) tail_0_0163 tail_1_0163 tail_2_0163 tail_3_0163 tail_4_0163 tail_5_0163 tail_6_0163 tail_7_0163 tail_8_0163 tail_9_0163 tail_10_0163 tail_11_0163 tail_12_0163 tail_13_0163 tail_14_0163 tail_15_0163)

private def state0163_0000 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(7,0,3)],[0,2,6],1151361024⟩

private theorem verified0163_0000 : state0163_0000.Tested ledger0163 ranks0163 :=
  by decide +kernel

private def state0163_0001 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(4,1,3),(5,0,4)],[0,2,6,7],923578368⟩

private def saved0163_0001 : PriceSearch.Saved ledger0163 ranks0163 :=
  PriceSearch.Saved.insert state0163_0000 verified0163_0000 (
    PriceSearch.Saved.empty ledger0163 ranks0163)

private theorem verified0163_0001 : state0163_0001.Tested ledger0163 ranks0163 :=
  saved0163_0001.completes state0163_0001 (by decide +kernel)

private def state0163_0002 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(4,1,3),(5,0,10)],[0,2,6,7],871686144⟩

private theorem verified0163_0002 : state0163_0002.Tested ledger0163 ranks0163 :=
  by decide +kernel

private def state0163_0003 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(4,1,3),(5,0,7)],[0,2,6,7],870703104⟩

private theorem verified0163_0003 : state0163_0003.Tested ledger0163 ranks0163 :=
  by decide +kernel

private def state0163_0004 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(4,1,3),(5,0,9)],[0,2,6,7],870088704⟩

private theorem verified0163_0004 : state0163_0004.Tested ledger0163 ranks0163 :=
  by decide +kernel

private def state0163_0005 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,3)],[0,2,5,6,7],716709888⟩

private def saved0163_0005 : PriceSearch.Saved ledger0163 ranks0163 :=
  PriceSearch.Saved.insert state0163_0001 verified0163_0001 (
    PriceSearch.Saved.insert state0163_0002 verified0163_0002 (
    PriceSearch.Saved.insert state0163_0003 verified0163_0003 (
    PriceSearch.Saved.insert state0163_0004 verified0163_0004 (
    PriceSearch.Saved.empty ledger0163 ranks0163))))

private theorem verified0163_0005 : state0163_0005.Tested ledger0163 ranks0163 :=
  saved0163_0005.completes state0163_0005 (by decide +kernel)

private def state0163_0006 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(4,1,10)],[0,2,5,6,7],657506304⟩

private theorem verified0163_0006 : state0163_0006.Tested ledger0163 ranks0163 :=
  by decide +kernel

private def state0163_0007 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,2)],[0,2,5,6,7],652591104⟩

private theorem verified0163_0007 : state0163_0007.Tested ledger0163 ranks0163 :=
  by decide +kernel

private def state0163_0008 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,7)],[0,2,5,6,7],657260544⟩

private theorem verified0163_0008 : state0163_0008.Tested ledger0163 ranks0163 :=
  by decide +kernel

private def state0163_0009 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,9)],[0,2,5,6,7],654557184⟩

private theorem verified0163_0009 : state0163_0009.Tested ledger0163 ranks0163 :=
  by decide +kernel

private def state0163_0010 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,5)],[0,2,5,6,7],652468224⟩

private theorem verified0163_0010 : state0163_0010.Tested ledger0163 ranks0163 :=
  by decide +kernel

private def state0163_0011 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,8)],[0,2,5,6,7],648904704⟩

private theorem verified0163_0011 : state0163_0011.Tested ledger0163 ranks0163 :=
  by decide +kernel

private def state0163_0012 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],487022592⟩

private def saved0163_0012 : PriceSearch.Saved ledger0163 ranks0163 :=
  PriceSearch.Saved.insert state0163_0005 verified0163_0005 (
    PriceSearch.Saved.insert state0163_0006 verified0163_0006 (
    PriceSearch.Saved.insert state0163_0007 verified0163_0007 (
    PriceSearch.Saved.insert state0163_0008 verified0163_0008 (
    PriceSearch.Saved.insert state0163_0009 verified0163_0009 (
    PriceSearch.Saved.insert state0163_0010 verified0163_0010 (
    PriceSearch.Saved.insert state0163_0011 verified0163_0011 (
    PriceSearch.Saved.empty ledger0163 ranks0163)))))))

private theorem verified0163_0012 : state0163_0012.Tested ledger0163 ranks0163 :=
  saved0163_0012.completes state0163_0012 (by decide +kernel)

private def state0163_0013 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,10)],[0,2,4,5,6,7],436297728⟩

private theorem verified0163_0013 : state0163_0013.Tested ledger0163 ranks0163 :=
  by decide +kernel

private def state0163_0014 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],438632448⟩

private theorem verified0163_0014 : state0163_0014.Tested ledger0163 ranks0163 :=
  by decide +kernel

private def state0163_0015 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],437219328⟩

private theorem verified0163_0015 : state0163_0015.Tested ledger0163 ranks0163 :=
  by decide +kernel

private def state0163_0016 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],430768128⟩

private theorem verified0163_0016 : state0163_0016.Tested ledger0163 ranks0163 :=
  by decide +kernel

private def state0163_0017 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],430768128⟩

private theorem verified0163_0017 : state0163_0017.Tested ledger0163 ranks0163 :=
  by decide +kernel

private def state0163_0018 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],428924928⟩

private theorem verified0163_0018 : state0163_0018.Tested ledger0163 ranks0163 :=
  by decide +kernel

private def state0163_0019 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],429907968⟩

private theorem verified0163_0019 : state0163_0019.Tested ledger0163 ranks0163 :=
  by decide +kernel

private def state0163_0020 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],261906432⟩

private def saved0163_0020 : PriceSearch.Saved ledger0163 ranks0163 :=
  PriceSearch.Saved.insert state0163_0012 verified0163_0012 (
    PriceSearch.Saved.insert state0163_0013 verified0163_0013 (
    PriceSearch.Saved.insert state0163_0014 verified0163_0014 (
    PriceSearch.Saved.insert state0163_0015 verified0163_0015 (
    PriceSearch.Saved.insert state0163_0016 verified0163_0016 (
    PriceSearch.Saved.insert state0163_0017 verified0163_0017 (
    PriceSearch.Saved.insert state0163_0018 verified0163_0018 (
    PriceSearch.Saved.insert state0163_0019 verified0163_0019 (
    PriceSearch.Saved.empty ledger0163 ranks0163))))))))

private theorem verified0163_0020 : state0163_0020.Tested ledger0163 ranks0163 :=
  saved0163_0020.completes state0163_0020 (by decide +kernel)

private def state0163_0021 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,4)],[0,1,2,4,5,6,7],202924032⟩

private theorem verified0163_0021 : state0163_0021.Tested ledger0163 ranks0163 :=
  by decide +kernel

private def state0163_0022 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,3)],[0,1,2,4,5,6,7],202924032⟩

private theorem verified0163_0022 : state0163_0022.Tested ledger0163 ranks0163 :=
  by decide +kernel

private def state0163_0023 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],202186752⟩

private theorem verified0163_0023 : state0163_0023.Tested ledger0163 ranks0163 :=
  by decide +kernel

private def state0163_0024 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,7)],[0,1,2,4,5,6,7],202186752⟩

private theorem verified0163_0024 : state0163_0024.Tested ledger0163 ranks0163 :=
  by decide +kernel

private def state0163_0025 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],197578752⟩

private theorem verified0163_0025 : state0163_0025.Tested ledger0163 ranks0163 :=
  by decide +kernel

private def state0163_0026 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,8)],[0,1,2,4,5,6,7],180191232⟩

private theorem verified0163_0026 : state0163_0026.Tested ledger0163 ranks0163 :=
  by decide +kernel

private def state0163_0027 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,5)],[0,1,2,4,5,6,7],192602112⟩

private theorem verified0163_0027 : state0163_0027.Tested ledger0163 ranks0163 :=
  by decide +kernel

private def state0163_0028 : PriceSearch.SearchPosition := ledger0163.rootPosition

private def saved0163_0028 : PriceSearch.Saved ledger0163 ranks0163 :=
  PriceSearch.Saved.insert state0163_0020 verified0163_0020 (
    PriceSearch.Saved.insert state0163_0021 verified0163_0021 (
    PriceSearch.Saved.insert state0163_0022 verified0163_0022 (
    PriceSearch.Saved.insert state0163_0023 verified0163_0023 (
    PriceSearch.Saved.insert state0163_0024 verified0163_0024 (
    PriceSearch.Saved.insert state0163_0025 verified0163_0025 (
    PriceSearch.Saved.insert state0163_0026 verified0163_0026 (
    PriceSearch.Saved.insert state0163_0027 verified0163_0027 (
    PriceSearch.Saved.empty ledger0163 ranks0163))))))))

private theorem verified0163_0028 : state0163_0028.Tested ledger0163 ranks0163 :=
  saved0163_0028.completes state0163_0028 (by decide +kernel)

theorem covered0163 : ledger0163.Certificate :=
  ledger0163.certificate_search ranks0163 checkedHeader0163 verified0163_0028

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0158 : ledger0158.sortedSlot ranks0158 0=true :=
  by decide +kernel

private theorem ordered_1_0158 : ledger0158.sortedSlot ranks0158 1=true :=
  by decide +kernel

private theorem ordered_2_0158 : ledger0158.sortedSlot ranks0158 2=true :=
  by decide +kernel

private theorem ordered_3_0158 : ledger0158.sortedSlot ranks0158 3=true :=
  by decide +kernel

private theorem ordered_4_0158 : ledger0158.sortedSlot ranks0158 4=true :=
  by decide +kernel

private theorem ordered_5_0158 : ledger0158.sortedSlot ranks0158 5=true :=
  by decide +kernel

private theorem ordered_6_0158 : ledger0158.sortedSlot ranks0158 6=true :=
  by decide +kernel

private theorem ordered_7_0158 : ledger0158.sortedSlot ranks0158 7=true :=
  by decide +kernel

private theorem names_0_0158 : ledger0158.coveredSlot ranks0158 0=true :=
  by decide +kernel

private theorem names_1_0158 : ledger0158.coveredSlot ranks0158 1=true :=
  by decide +kernel

private theorem names_2_0158 : ledger0158.coveredSlot ranks0158 2=true :=
  by decide +kernel

private theorem names_3_0158 : ledger0158.coveredSlot ranks0158 3=true :=
  by decide +kernel

private theorem names_4_0158 : ledger0158.coveredSlot ranks0158 4=true :=
  by decide +kernel

private theorem names_5_0158 : ledger0158.coveredSlot ranks0158 5=true :=
  by decide +kernel

private theorem names_6_0158 : ledger0158.coveredSlot ranks0158 6=true :=
  by decide +kernel

private theorem names_7_0158 : ledger0158.coveredSlot ranks0158 7=true :=
  by decide +kernel

private theorem checkedSlots0158 : ledger0158.slotChecks ranks0158=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0158.sortedSlot ranks0158 u && ledger0158.coveredSlot ranks0158 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0158,names_0_0158⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0158,names_1_0158⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0158,names_2_0158⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0158,names_3_0158⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0158,names_4_0158⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0158,names_5_0158⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0158,names_6_0158⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0158,names_7_0158⟩)

theorem covered0158 : ledger0158.Certificate :=
  ledger0158.certificate_fixed ranks0158 checkedSlots0158 (by decide +kernel)

private theorem ordered_0_0161 : ledger0161.sortedSlot ranks0161 0=true :=
  by decide +kernel

private theorem ordered_1_0161 : ledger0161.sortedSlot ranks0161 1=true :=
  by decide +kernel

private theorem ordered_2_0161 : ledger0161.sortedSlot ranks0161 2=true :=
  by decide +kernel

private theorem ordered_3_0161 : ledger0161.sortedSlot ranks0161 3=true :=
  by decide +kernel

private theorem ordered_4_0161 : ledger0161.sortedSlot ranks0161 4=true :=
  by decide +kernel

private theorem ordered_5_0161 : ledger0161.sortedSlot ranks0161 5=true :=
  by decide +kernel

private theorem ordered_6_0161 : ledger0161.sortedSlot ranks0161 6=true :=
  by decide +kernel

private theorem ordered_7_0161 : ledger0161.sortedSlot ranks0161 7=true :=
  by decide +kernel

private theorem names_0_0161 : ledger0161.coveredSlot ranks0161 0=true :=
  by decide +kernel

private theorem names_1_0161 : ledger0161.coveredSlot ranks0161 1=true :=
  by decide +kernel

private theorem names_2_0161 : ledger0161.coveredSlot ranks0161 2=true :=
  by decide +kernel

private theorem names_3_0161 : ledger0161.coveredSlot ranks0161 3=true :=
  by decide +kernel

private theorem names_4_0161 : ledger0161.coveredSlot ranks0161 4=true :=
  by decide +kernel

private theorem names_5_0161 : ledger0161.coveredSlot ranks0161 5=true :=
  by decide +kernel

private theorem names_6_0161 : ledger0161.coveredSlot ranks0161 6=true :=
  by decide +kernel

private theorem names_7_0161 : ledger0161.coveredSlot ranks0161 7=true :=
  by decide +kernel

private theorem checkedSlots0161 : ledger0161.slotChecks ranks0161=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0161.sortedSlot ranks0161 u && ledger0161.coveredSlot ranks0161 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0161,names_0_0161⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0161,names_1_0161⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0161,names_2_0161⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0161,names_3_0161⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0161,names_4_0161⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0161,names_5_0161⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0161,names_6_0161⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0161,names_7_0161⟩)

theorem covered0161 : ledger0161.Certificate :=
  ledger0161.certificate_fixed ranks0161 checkedSlots0161 (by decide +kernel)

private theorem ordered_0_0160 : ledger0160.sortedSlot ranks0160 0=true :=
  by decide +kernel

private theorem ordered_1_0160 : ledger0160.sortedSlot ranks0160 1=true :=
  by decide +kernel

private theorem ordered_2_0160 : ledger0160.sortedSlot ranks0160 2=true :=
  by decide +kernel

private theorem ordered_3_0160 : ledger0160.sortedSlot ranks0160 3=true :=
  by decide +kernel

private theorem ordered_4_0160 : ledger0160.sortedSlot ranks0160 4=true :=
  by decide +kernel

private theorem ordered_5_0160 : ledger0160.sortedSlot ranks0160 5=true :=
  by decide +kernel

private theorem ordered_6_0160 : ledger0160.sortedSlot ranks0160 6=true :=
  by decide +kernel

private theorem ordered_7_0160 : ledger0160.sortedSlot ranks0160 7=true :=
  by decide +kernel

private theorem names_0_0160 : ledger0160.coveredSlot ranks0160 0=true :=
  by decide +kernel

private theorem names_1_0160 : ledger0160.coveredSlot ranks0160 1=true :=
  by decide +kernel

private theorem names_2_0160 : ledger0160.coveredSlot ranks0160 2=true :=
  by decide +kernel

private theorem names_3_0160 : ledger0160.coveredSlot ranks0160 3=true :=
  by decide +kernel

private theorem names_4_0160 : ledger0160.coveredSlot ranks0160 4=true :=
  by decide +kernel

private theorem names_5_0160 : ledger0160.coveredSlot ranks0160 5=true :=
  by decide +kernel

private theorem names_6_0160 : ledger0160.coveredSlot ranks0160 6=true :=
  by decide +kernel

private theorem names_7_0160 : ledger0160.coveredSlot ranks0160 7=true :=
  by decide +kernel

private theorem checkedSlots0160 : ledger0160.slotChecks ranks0160=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0160.sortedSlot ranks0160 u && ledger0160.coveredSlot ranks0160 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0160,names_0_0160⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0160,names_1_0160⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0160,names_2_0160⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0160,names_3_0160⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0160,names_4_0160⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0160,names_5_0160⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0160,names_6_0160⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0160,names_7_0160⟩)

theorem covered0160 : ledger0160.Certificate :=
  ledger0160.certificate_fixed ranks0160 checkedSlots0160 (by decide +kernel)

private theorem ordered_0_0162 : ledger0162.sortedSlot ranks0162 0=true :=
  by decide +kernel

private theorem ordered_1_0162 : ledger0162.sortedSlot ranks0162 1=true :=
  by decide +kernel

private theorem ordered_2_0162 : ledger0162.sortedSlot ranks0162 2=true :=
  by decide +kernel

private theorem ordered_3_0162 : ledger0162.sortedSlot ranks0162 3=true :=
  by decide +kernel

private theorem ordered_4_0162 : ledger0162.sortedSlot ranks0162 4=true :=
  by decide +kernel

private theorem ordered_5_0162 : ledger0162.sortedSlot ranks0162 5=true :=
  by decide +kernel

private theorem ordered_6_0162 : ledger0162.sortedSlot ranks0162 6=true :=
  by decide +kernel

private theorem ordered_7_0162 : ledger0162.sortedSlot ranks0162 7=true :=
  by decide +kernel

private theorem names_0_0162 : ledger0162.coveredSlot ranks0162 0=true :=
  by decide +kernel

private theorem names_1_0162 : ledger0162.coveredSlot ranks0162 1=true :=
  by decide +kernel

private theorem names_2_0162 : ledger0162.coveredSlot ranks0162 2=true :=
  by decide +kernel

private theorem names_3_0162 : ledger0162.coveredSlot ranks0162 3=true :=
  by decide +kernel

private theorem names_4_0162 : ledger0162.coveredSlot ranks0162 4=true :=
  by decide +kernel

private theorem names_5_0162 : ledger0162.coveredSlot ranks0162 5=true :=
  by decide +kernel

private theorem names_6_0162 : ledger0162.coveredSlot ranks0162 6=true :=
  by decide +kernel

private theorem names_7_0162 : ledger0162.coveredSlot ranks0162 7=true :=
  by decide +kernel

private theorem checkedSlots0162 : ledger0162.slotChecks ranks0162=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0162.sortedSlot ranks0162 u && ledger0162.coveredSlot ranks0162 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0162,names_0_0162⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0162,names_1_0162⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0162,names_2_0162⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0162,names_3_0162⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0162,names_4_0162⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0162,names_5_0162⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0162,names_6_0162⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0162,names_7_0162⟩)

theorem covered0162 : ledger0162.Certificate :=
  ledger0162.certificate_fixed ranks0162 checkedSlots0162 (by decide +kernel)

private theorem ordered_0_0159 : ledger0159.sortedSlot ranks0159 0=true :=
  by decide +kernel

private theorem ordered_1_0159 : ledger0159.sortedSlot ranks0159 1=true :=
  by decide +kernel

private theorem ordered_2_0159 : ledger0159.sortedSlot ranks0159 2=true :=
  by decide +kernel

private theorem ordered_3_0159 : ledger0159.sortedSlot ranks0159 3=true :=
  by decide +kernel

private theorem ordered_4_0159 : ledger0159.sortedSlot ranks0159 4=true :=
  by decide +kernel

private theorem ordered_5_0159 : ledger0159.sortedSlot ranks0159 5=true :=
  by decide +kernel

private theorem ordered_6_0159 : ledger0159.sortedSlot ranks0159 6=true :=
  by decide +kernel

private theorem ordered_7_0159 : ledger0159.sortedSlot ranks0159 7=true :=
  by decide +kernel

private theorem names_0_0159 : ledger0159.coveredSlot ranks0159 0=true :=
  by decide +kernel

private theorem names_1_0159 : ledger0159.coveredSlot ranks0159 1=true :=
  by decide +kernel

private theorem names_2_0159 : ledger0159.coveredSlot ranks0159 2=true :=
  by decide +kernel

private theorem names_3_0159 : ledger0159.coveredSlot ranks0159 3=true :=
  by decide +kernel

private theorem names_4_0159 : ledger0159.coveredSlot ranks0159 4=true :=
  by decide +kernel

private theorem names_5_0159 : ledger0159.coveredSlot ranks0159 5=true :=
  by decide +kernel

private theorem names_6_0159 : ledger0159.coveredSlot ranks0159 6=true :=
  by decide +kernel

private theorem names_7_0159 : ledger0159.coveredSlot ranks0159 7=true :=
  by decide +kernel

private theorem checkedSlots0159 : ledger0159.slotChecks ranks0159=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0159.sortedSlot ranks0159 u && ledger0159.coveredSlot ranks0159 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0159,names_0_0159⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0159,names_1_0159⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0159,names_2_0159⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0159,names_3_0159⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0159,names_4_0159⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0159,names_5_0159⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0159,names_6_0159⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0159,names_7_0159⟩)

theorem covered0159 : ledger0159.Certificate :=
  ledger0159.certificate_fixed ranks0159 checkedSlots0159 (by decide +kernel)

private theorem ordered_0_0166 : ledger0166.sortedSlot ranks0166 0=true :=
  by decide +kernel

private theorem ordered_1_0166 : ledger0166.sortedSlot ranks0166 1=true :=
  by decide +kernel

private theorem ordered_2_0166 : ledger0166.sortedSlot ranks0166 2=true :=
  by decide +kernel

private theorem ordered_3_0166 : ledger0166.sortedSlot ranks0166 3=true :=
  by decide +kernel

private theorem ordered_4_0166 : ledger0166.sortedSlot ranks0166 4=true :=
  by decide +kernel

private theorem ordered_5_0166 : ledger0166.sortedSlot ranks0166 5=true :=
  by decide +kernel

private theorem ordered_6_0166 : ledger0166.sortedSlot ranks0166 6=true :=
  by decide +kernel

private theorem ordered_7_0166 : ledger0166.sortedSlot ranks0166 7=true :=
  by decide +kernel

private theorem names_0_0166 : ledger0166.coveredSlot ranks0166 0=true :=
  by decide +kernel

private theorem names_1_0166 : ledger0166.coveredSlot ranks0166 1=true :=
  by decide +kernel

private theorem names_2_0166 : ledger0166.coveredSlot ranks0166 2=true :=
  by decide +kernel

private theorem names_3_0166 : ledger0166.coveredSlot ranks0166 3=true :=
  by decide +kernel

private theorem names_4_0166 : ledger0166.coveredSlot ranks0166 4=true :=
  by decide +kernel

private theorem names_5_0166 : ledger0166.coveredSlot ranks0166 5=true :=
  by decide +kernel

private theorem names_6_0166 : ledger0166.coveredSlot ranks0166 6=true :=
  by decide +kernel

private theorem names_7_0166 : ledger0166.coveredSlot ranks0166 7=true :=
  by decide +kernel

private theorem checkedSlots0166 : ledger0166.slotChecks ranks0166=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0166.sortedSlot ranks0166 u && ledger0166.coveredSlot ranks0166 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0166,names_0_0166⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0166,names_1_0166⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0166,names_2_0166⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0166,names_3_0166⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0166,names_4_0166⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0166,names_5_0166⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0166,names_6_0166⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0166,names_7_0166⟩)

theorem covered0166 : ledger0166.Certificate :=
  ledger0166.certificate_fixed ranks0166 checkedSlots0166 (by decide +kernel)

private theorem ordered_0_0170 : ledger0170.sortedSlot ranks0170 0=true :=
  by decide +kernel

private theorem ordered_1_0170 : ledger0170.sortedSlot ranks0170 1=true :=
  by decide +kernel

private theorem ordered_2_0170 : ledger0170.sortedSlot ranks0170 2=true :=
  by decide +kernel

private theorem ordered_3_0170 : ledger0170.sortedSlot ranks0170 3=true :=
  by decide +kernel

private theorem ordered_4_0170 : ledger0170.sortedSlot ranks0170 4=true :=
  by decide +kernel

private theorem ordered_5_0170 : ledger0170.sortedSlot ranks0170 5=true :=
  by decide +kernel

private theorem ordered_6_0170 : ledger0170.sortedSlot ranks0170 6=true :=
  by decide +kernel

private theorem ordered_7_0170 : ledger0170.sortedSlot ranks0170 7=true :=
  by decide +kernel

private theorem names_0_0170 : ledger0170.coveredSlot ranks0170 0=true :=
  by decide +kernel

private theorem names_1_0170 : ledger0170.coveredSlot ranks0170 1=true :=
  by decide +kernel

private theorem names_2_0170 : ledger0170.coveredSlot ranks0170 2=true :=
  by decide +kernel

private theorem names_3_0170 : ledger0170.coveredSlot ranks0170 3=true :=
  by decide +kernel

private theorem names_4_0170 : ledger0170.coveredSlot ranks0170 4=true :=
  by decide +kernel

private theorem names_5_0170 : ledger0170.coveredSlot ranks0170 5=true :=
  by decide +kernel

private theorem names_6_0170 : ledger0170.coveredSlot ranks0170 6=true :=
  by decide +kernel

private theorem names_7_0170 : ledger0170.coveredSlot ranks0170 7=true :=
  by decide +kernel

private theorem checkedSlots0170 : ledger0170.slotChecks ranks0170=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0170.sortedSlot ranks0170 u && ledger0170.coveredSlot ranks0170 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0170,names_0_0170⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0170,names_1_0170⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0170,names_2_0170⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0170,names_3_0170⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0170,names_4_0170⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0170,names_5_0170⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0170,names_6_0170⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0170,names_7_0170⟩)

theorem covered0170 : ledger0170.Certificate :=
  ledger0170.certificate_fixed ranks0170 checkedSlots0170 (by decide +kernel)

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0991 : ledger0991.sortedSlot ranks0991 0=true :=
  by decide +kernel

private theorem ordered_1_0991 : ledger0991.sortedSlot ranks0991 1=true :=
  by decide +kernel

private theorem ordered_2_0991 : ledger0991.sortedSlot ranks0991 2=true :=
  by decide +kernel

private theorem ordered_3_0991 : ledger0991.sortedSlot ranks0991 3=true :=
  by decide +kernel

private theorem ordered_4_0991 : ledger0991.sortedSlot ranks0991 4=true :=
  by decide +kernel

private theorem ordered_5_0991 : ledger0991.sortedSlot ranks0991 5=true :=
  by decide +kernel

private theorem ordered_6_0991 : ledger0991.sortedSlot ranks0991 6=true :=
  by decide +kernel

private theorem ordered_7_0991 : ledger0991.sortedSlot ranks0991 7=true :=
  by decide +kernel

private theorem names_0_0991 : ledger0991.coveredSlot ranks0991 0=true :=
  by decide +kernel

private theorem names_1_0991 : ledger0991.coveredSlot ranks0991 1=true :=
  by decide +kernel

private theorem names_2_0991 : ledger0991.coveredSlot ranks0991 2=true :=
  by decide +kernel

private theorem names_3_0991 : ledger0991.coveredSlot ranks0991 3=true :=
  by decide +kernel

private theorem names_4_0991 : ledger0991.coveredSlot ranks0991 4=true :=
  by decide +kernel

private theorem names_5_0991 : ledger0991.coveredSlot ranks0991 5=true :=
  by decide +kernel

private theorem names_6_0991 : ledger0991.coveredSlot ranks0991 6=true :=
  by decide +kernel

private theorem names_7_0991 : ledger0991.coveredSlot ranks0991 7=true :=
  by decide +kernel

private theorem checkedSlots0991 : ledger0991.slotChecks ranks0991=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0991.sortedSlot ranks0991 u && ledger0991.coveredSlot ranks0991 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0991,names_0_0991⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0991,names_1_0991⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0991,names_2_0991⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0991,names_3_0991⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0991,names_4_0991⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0991,names_5_0991⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0991,names_6_0991⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0991,names_7_0991⟩)

private theorem pairs0_0991 : (List.finRange 8).all (ledger0991.rawTestPair ranks0991 0)=true :=
  by decide +kernel

private theorem pairs1_0991 : (List.finRange 8).all (ledger0991.rawTestPair ranks0991 1)=true :=
  by decide +kernel

private theorem pairs2_0991 : (List.finRange 8).all (ledger0991.rawTestPair ranks0991 2)=true :=
  by decide +kernel

private theorem pairs3_0991 : (List.finRange 8).all (ledger0991.rawTestPair ranks0991 3)=true :=
  by decide +kernel

private theorem pairs4_0991 : (List.finRange 8).all (ledger0991.rawTestPair ranks0991 4)=true :=
  by decide +kernel

private theorem pairs5_0991 : (List.finRange 8).all (ledger0991.rawTestPair ranks0991 5)=true :=
  by decide +kernel

private theorem pairs6_0991 : (List.finRange 8).all (ledger0991.rawTestPair ranks0991 6)=true :=
  by decide +kernel

private theorem pairs7_0991 : (List.finRange 8).all (ledger0991.rawTestPair ranks0991 7)=true :=
  by decide +kernel

private theorem tail_0_0991 : ledger0991.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0991 : ledger0991.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0991 : ledger0991.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0991 : ledger0991.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0991 : ledger0991.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0991 : ledger0991.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0991 : ledger0991.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0991 : ledger0991.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0991 : ledger0991.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0991 : ledger0991.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0991 : ledger0991.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0991 : ledger0991.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0991 : ledger0991.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0991 : ledger0991.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0991 : ledger0991.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0991 : ledger0991.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0991 : ledger0991.searchHeader ranks0991=true :=
  ledger0991.header_of_parts ranks0991 checkedSlots0991
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0991.rawTestPair ranks0991 u)) pairs0_0991 pairs1_0991 pairs2_0991 pairs3_0991 pairs4_0991 pairs5_0991 pairs6_0991 pairs7_0991)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0991.tailWindow) tail_0_0991 tail_1_0991 tail_2_0991 tail_3_0991 tail_4_0991 tail_5_0991 tail_6_0991 tail_7_0991 tail_8_0991 tail_9_0991 tail_10_0991 tail_11_0991 tail_12_0991 tail_13_0991 tail_14_0991 tail_15_0991)

private def state0991_0000 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(3,0,4)],[0,2,4,5,6,7],456916992⟩

private theorem verified0991_0000 : state0991_0000.Tested ledger0991 ranks0991 :=
  by decide +kernel

private def state0991_0001 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(3,0,9)],[0,2,4,5,6,7],415432704⟩

private theorem verified0991_0001 : state0991_0001.Tested ledger0991 ranks0991 :=
  by decide +kernel

private def state0991_0002 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,3)],[0,2,3,4,5,6,7],234749952⟩

private def saved0991_0002 : PriceSearch.Saved ledger0991 ranks0991 :=
  PriceSearch.Saved.insert state0991_0000 verified0991_0000 (
    PriceSearch.Saved.insert state0991_0001 verified0991_0001 (
    PriceSearch.Saved.empty ledger0991 ranks0991))

private theorem verified0991_0002 : state0991_0002.Tested ledger0991 ranks0991 :=
  saved0991_0002.completes state0991_0002 (by decide +kernel)

private def state0991_0003 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,1)],[0,2,3,4,5,6,7],224919552⟩

private theorem verified0991_0003 : state0991_0003.Tested ledger0991 ranks0991 :=
  by decide +kernel

private def state0991_0004 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,2)],[0,2,3,4,5,6,7],219021312⟩

private theorem verified0991_0004 : state0991_0004.Tested ledger0991 ranks0991 :=
  by decide +kernel

private def state0991_0005 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,9)],[0,2,3,4,5,6,7],210173952⟩

private theorem verified0991_0005 : state0991_0005.Tested ledger0991 ranks0991 :=
  by decide +kernel

private def state0991_0006 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,4)],[0,2,3,4,5,6,7],219021312⟩

private theorem verified0991_0006 : state0991_0006.Tested ledger0991 ranks0991 :=
  by decide +kernel

private def state0991_0007 : PriceSearch.SearchPosition := ledger0991.rootPosition

private def saved0991_0007 : PriceSearch.Saved ledger0991 ranks0991 :=
  PriceSearch.Saved.insert state0991_0002 verified0991_0002 (
    PriceSearch.Saved.insert state0991_0003 verified0991_0003 (
    PriceSearch.Saved.insert state0991_0004 verified0991_0004 (
    PriceSearch.Saved.insert state0991_0005 verified0991_0005 (
    PriceSearch.Saved.insert state0991_0006 verified0991_0006 (
    PriceSearch.Saved.empty ledger0991 ranks0991)))))

private theorem verified0991_0007 : state0991_0007.Tested ledger0991 ranks0991 :=
  saved0991_0007.completes state0991_0007 (by decide +kernel)

theorem covered0991 : ledger0991.Certificate :=
  ledger0991.certificate_search ranks0991 checkedHeader0991 verified0991_0007

end Levine.BookPair.PriceChecks
