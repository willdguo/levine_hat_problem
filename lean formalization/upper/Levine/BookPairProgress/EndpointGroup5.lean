import Levine.BookPairPriceArithmetic.Part071
import Levine.BookPairPriceData.Part067
import Levine.BookPairPriceData.Part068
import Levine.BookPairPriceData.Part071
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceProgramSound
import Levine.BookPairPriceRankData.Part067
import Levine.BookPairPriceRankData.Part068
import Levine.BookPairPriceRankData.Part071
import Levine.BookPairPriceSlotChecks
import Levine.BookPairProgress.Lists
import Levine.Quotient.CensusBoolean

namespace Levine.BookPair.Verified.EndpointGroup5
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8203 : ledger8203.sortedSlot ranks8203 0=true :=
  by kernel_check_true

private theorem ordered_1_8203 : ledger8203.sortedSlot ranks8203 1=true :=
  by kernel_check_true

private theorem ordered_2_8203 : ledger8203.sortedSlot ranks8203 2=true :=
  by kernel_check_true

private theorem ordered_3_8203 : ledger8203.sortedSlot ranks8203 3=true :=
  by kernel_check_true

private theorem ordered_4_8203 : ledger8203.sortedSlot ranks8203 4=true :=
  by kernel_check_true

private theorem ordered_5_8203 : ledger8203.sortedSlot ranks8203 5=true :=
  by kernel_check_true

private theorem ordered_6_8203 : ledger8203.sortedSlot ranks8203 6=true :=
  by kernel_check_true

private theorem ordered_7_8203 : ledger8203.sortedSlot ranks8203 7=true :=
  by kernel_check_true

private theorem names_0_8203 : ledger8203.coveredSlot ranks8203 0=true :=
  by kernel_check_true

private theorem names_1_8203 : ledger8203.coveredSlot ranks8203 1=true :=
  by kernel_check_true

private theorem names_2_8203 : ledger8203.coveredSlot ranks8203 2=true :=
  by kernel_check_true

private theorem names_3_8203 : ledger8203.coveredSlot ranks8203 3=true :=
  by kernel_check_true

private theorem names_4_8203 : ledger8203.coveredSlot ranks8203 4=true :=
  by kernel_check_true

private theorem names_5_8203 : ledger8203.coveredSlot ranks8203 5=true :=
  by kernel_check_true

private theorem names_6_8203 : ledger8203.coveredSlot ranks8203 6=true :=
  by kernel_check_true

private theorem names_7_8203 : ledger8203.coveredSlot ranks8203 7=true :=
  by kernel_check_true

private theorem checkedSlots8203 : ledger8203.slotChecks ranks8203=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8203.sortedSlot ranks8203 u && ledger8203.coveredSlot ranks8203 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8203,names_0_8203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8203,names_1_8203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8203,names_2_8203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8203,names_3_8203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8203,names_4_8203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8203,names_5_8203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8203,names_6_8203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8203,names_7_8203⟩)

private theorem pair0_1_8203 : ledger8203.rawTestPair ranks8203 0 1=true :=
  by kernel_check_true

private theorem pair0_2_8203 : ledger8203.rawTestPair ranks8203 0 2=true :=
  by kernel_check_true

private theorem pair0_3_8203 : ledger8203.rawTestPair ranks8203 0 3=true :=
  by kernel_check_true

private theorem pairs0_8203 : (List.finRange 8).all (ledger8203.rawTestPair ranks8203 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8203.rawTestPair ranks8203 0)
    (by decide +kernel) pair0_1_8203 pair0_2_8203 pair0_3_8203 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_8203 : (List.finRange 8).all (ledger8203.rawTestPair ranks8203 1)=true :=
  by kernel_check_true

private theorem pairs2_8203 : (List.finRange 8).all (ledger8203.rawTestPair ranks8203 2)=true :=
  by kernel_check_true

private theorem pairs3_8203 : (List.finRange 8).all (ledger8203.rawTestPair ranks8203 3)=true :=
  by kernel_check_true

private theorem pairs4_8203 : (List.finRange 8).all (ledger8203.rawTestPair ranks8203 4)=true :=
  by kernel_check_true

private theorem pairs5_8203 : (List.finRange 8).all (ledger8203.rawTestPair ranks8203 5)=true :=
  by kernel_check_true

private theorem pairs6_8203 : (List.finRange 8).all (ledger8203.rawTestPair ranks8203 6)=true :=
  by kernel_check_true

private theorem pairs7_8203 : (List.finRange 8).all (ledger8203.rawTestPair ranks8203 7)=true :=
  by kernel_check_true

private theorem tail_0_8203 : ledger8203.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8203 : ledger8203.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8203 : ledger8203.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8203 : ledger8203.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8203 : ledger8203.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8203 : ledger8203.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8203 : ledger8203.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8203 : ledger8203.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8203 : ledger8203.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8203 : ledger8203.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8203 : ledger8203.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8203 : ledger8203.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8203 : ledger8203.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8203 : ledger8203.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8203 : ledger8203.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8203 : ledger8203.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8203 : ledger8203.searchHeader ranks8203=true :=
  ledger8203.header_of_parts ranks8203 checkedSlots8203
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8203.rawTestPair ranks8203 u)) pairs0_8203 pairs1_8203 pairs2_8203 pairs3_8203 pairs4_8203 pairs5_8203 pairs6_8203 pairs7_8203)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8203.tailWindow) tail_0_8203 tail_1_8203 tail_2_8203 tail_3_8203 tail_4_8203 tail_5_8203 tail_6_8203 tail_7_8203 tail_8_8203 tail_9_8203 tail_10_8203 tail_11_8203 tail_12_8203 tail_13_8203 tail_14_8203 tail_15_8203)

private theorem covered8203 : ledger8203.Certificate :=
  ledger8203.certificate_search ranks8203 checkedHeader8203 (by decide +kernel)

private theorem ordered_0_8221 : ledger8221.sortedSlot ranks8221 0=true :=
  by kernel_check_true

private theorem ordered_1_8221 : ledger8221.sortedSlot ranks8221 1=true :=
  by kernel_check_true

private theorem ordered_2_8221 : ledger8221.sortedSlot ranks8221 2=true :=
  by kernel_check_true

private theorem ordered_3_8221 : ledger8221.sortedSlot ranks8221 3=true :=
  by kernel_check_true

private theorem ordered_4_8221 : ledger8221.sortedSlot ranks8221 4=true :=
  by kernel_check_true

private theorem ordered_5_8221 : ledger8221.sortedSlot ranks8221 5=true :=
  by kernel_check_true

private theorem ordered_6_8221 : ledger8221.sortedSlot ranks8221 6=true :=
  by kernel_check_true

private theorem ordered_7_8221 : ledger8221.sortedSlot ranks8221 7=true :=
  by kernel_check_true

private theorem names_0_8221 : ledger8221.coveredSlot ranks8221 0=true :=
  by kernel_check_true

private theorem names_1_8221 : ledger8221.coveredSlot ranks8221 1=true :=
  by kernel_check_true

private theorem names_2_8221 : ledger8221.coveredSlot ranks8221 2=true :=
  by kernel_check_true

private theorem names_3_8221 : ledger8221.coveredSlot ranks8221 3=true :=
  by kernel_check_true

private theorem names_4_8221 : ledger8221.coveredSlot ranks8221 4=true :=
  by kernel_check_true

private theorem names_5_8221 : ledger8221.coveredSlot ranks8221 5=true :=
  by kernel_check_true

private theorem names_6_8221 : ledger8221.coveredSlot ranks8221 6=true :=
  by kernel_check_true

private theorem names_7_8221 : ledger8221.coveredSlot ranks8221 7=true :=
  by kernel_check_true

private theorem checkedSlots8221 : ledger8221.slotChecks ranks8221=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8221.sortedSlot ranks8221 u && ledger8221.coveredSlot ranks8221 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8221,names_0_8221⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8221,names_1_8221⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8221,names_2_8221⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8221,names_3_8221⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8221,names_4_8221⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8221,names_5_8221⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8221,names_6_8221⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8221,names_7_8221⟩)

private theorem pair0_1_8221 : ledger8221.rawTestPair ranks8221 0 1=true :=
  by kernel_check_true

private theorem pair0_2_8221 : ledger8221.rawTestPair ranks8221 0 2=true :=
  by kernel_check_true

private theorem pair0_3_8221 : ledger8221.rawTestPair ranks8221 0 3=true :=
  by kernel_check_true

private theorem pair0_4_8221 : ledger8221.rawTestPair ranks8221 0 4=true :=
  by kernel_check_true

private theorem pair0_5_8221 : ledger8221.rawTestPair ranks8221 0 5=true :=
  by kernel_check_true

private theorem pair0_6_8221 : ledger8221.rawTestPair ranks8221 0 6=true :=
  by kernel_check_true

private theorem pair0_7_8221 : ledger8221.rawTestPair ranks8221 0 7=true :=
  by kernel_check_true

private theorem pairs0_8221 : (List.finRange 8).all (ledger8221.rawTestPair ranks8221 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8221.rawTestPair ranks8221 0)
    (by decide +kernel) pair0_1_8221 pair0_2_8221 pair0_3_8221 pair0_4_8221 pair0_5_8221 pair0_6_8221 pair0_7_8221

private theorem pairs1_8221 : (List.finRange 8).all (ledger8221.rawTestPair ranks8221 1)=true :=
  by kernel_check_true

private theorem pairs2_8221 : (List.finRange 8).all (ledger8221.rawTestPair ranks8221 2)=true :=
  by kernel_check_true

private theorem pairs3_8221 : (List.finRange 8).all (ledger8221.rawTestPair ranks8221 3)=true :=
  by kernel_check_true

private theorem pairs4_8221 : (List.finRange 8).all (ledger8221.rawTestPair ranks8221 4)=true :=
  by kernel_check_true

private theorem pairs5_8221 : (List.finRange 8).all (ledger8221.rawTestPair ranks8221 5)=true :=
  by kernel_check_true

private theorem pairs6_8221 : (List.finRange 8).all (ledger8221.rawTestPair ranks8221 6)=true :=
  by kernel_check_true

private theorem pairs7_8221 : (List.finRange 8).all (ledger8221.rawTestPair ranks8221 7)=true :=
  by kernel_check_true

private theorem tail_0_8221 : ledger8221.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8221 : ledger8221.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8221 : ledger8221.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8221 : ledger8221.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8221 : ledger8221.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8221 : ledger8221.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8221 : ledger8221.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8221 : ledger8221.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8221 : ledger8221.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8221 : ledger8221.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8221 : ledger8221.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8221 : ledger8221.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8221 : ledger8221.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8221 : ledger8221.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8221 : ledger8221.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8221 : ledger8221.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8221 : ledger8221.searchHeader ranks8221=true :=
  ledger8221.header_of_parts ranks8221 checkedSlots8221
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8221.rawTestPair ranks8221 u)) pairs0_8221 pairs1_8221 pairs2_8221 pairs3_8221 pairs4_8221 pairs5_8221 pairs6_8221 pairs7_8221)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8221.tailWindow) tail_0_8221 tail_1_8221 tail_2_8221 tail_3_8221 tail_4_8221 tail_5_8221 tail_6_8221 tail_7_8221 tail_8_8221 tail_9_8221 tail_10_8221 tail_11_8221 tail_12_8221 tail_13_8221 tail_14_8221 tail_15_8221)

private theorem covered8221 : ledger8221.Certificate :=
  ledger8221.certificate_search ranks8221 checkedHeader8221 (by decide +kernel)

private theorem ordered_0_8191 : ledger8191.sortedSlot ranks8191 0=true :=
  by kernel_check_true

private theorem ordered_1_8191 : ledger8191.sortedSlot ranks8191 1=true :=
  by kernel_check_true

private theorem ordered_2_8191 : ledger8191.sortedSlot ranks8191 2=true :=
  by kernel_check_true

private theorem ordered_3_8191 : ledger8191.sortedSlot ranks8191 3=true :=
  by kernel_check_true

private theorem ordered_4_8191 : ledger8191.sortedSlot ranks8191 4=true :=
  by kernel_check_true

private theorem ordered_5_8191 : ledger8191.sortedSlot ranks8191 5=true :=
  by kernel_check_true

private theorem ordered_6_8191 : ledger8191.sortedSlot ranks8191 6=true :=
  by kernel_check_true

private theorem ordered_7_8191 : ledger8191.sortedSlot ranks8191 7=true :=
  by kernel_check_true

private theorem names_0_8191 : ledger8191.coveredSlot ranks8191 0=true :=
  by kernel_check_true

private theorem names_1_8191 : ledger8191.coveredSlot ranks8191 1=true :=
  by kernel_check_true

private theorem names_2_8191 : ledger8191.coveredSlot ranks8191 2=true :=
  by kernel_check_true

private theorem names_3_8191 : ledger8191.coveredSlot ranks8191 3=true :=
  by kernel_check_true

private theorem names_4_8191 : ledger8191.coveredSlot ranks8191 4=true :=
  by kernel_check_true

private theorem names_5_8191 : ledger8191.coveredSlot ranks8191 5=true :=
  by kernel_check_true

private theorem names_6_8191 : ledger8191.coveredSlot ranks8191 6=true :=
  by kernel_check_true

private theorem names_7_8191 : ledger8191.coveredSlot ranks8191 7=true :=
  by kernel_check_true

private theorem checkedSlots8191 : ledger8191.slotChecks ranks8191=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8191.sortedSlot ranks8191 u && ledger8191.coveredSlot ranks8191 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8191,names_0_8191⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8191,names_1_8191⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8191,names_2_8191⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8191,names_3_8191⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8191,names_4_8191⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8191,names_5_8191⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8191,names_6_8191⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8191,names_7_8191⟩)

private theorem pair0_2_8191 : ledger8191.rawTestPair ranks8191 0 2=true :=
  by kernel_check_true

private theorem pair0_3_8191 : ledger8191.rawTestPair ranks8191 0 3=true :=
  by kernel_check_true

private theorem pair0_4_8191 : ledger8191.rawTestPair ranks8191 0 4=true :=
  by kernel_check_true

private theorem pair0_5_8191 : ledger8191.rawTestPair ranks8191 0 5=true :=
  by kernel_check_true

private theorem pair0_6_8191 : ledger8191.rawTestPair ranks8191 0 6=true :=
  by kernel_check_true

private theorem pair0_7_8191 : ledger8191.rawTestPair ranks8191 0 7=true :=
  by kernel_check_true

private theorem pairs0_8191 : (List.finRange 8).all (ledger8191.rawTestPair ranks8191 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8191.rawTestPair ranks8191 0)
    (by decide +kernel) (by decide +kernel) pair0_2_8191 pair0_3_8191 pair0_4_8191 pair0_5_8191 pair0_6_8191 pair0_7_8191

private theorem pairs1_8191 : (List.finRange 8).all (ledger8191.rawTestPair ranks8191 1)=true :=
  by kernel_check_true

private theorem pairs2_8191 : (List.finRange 8).all (ledger8191.rawTestPair ranks8191 2)=true :=
  by kernel_check_true

private theorem pairs3_8191 : (List.finRange 8).all (ledger8191.rawTestPair ranks8191 3)=true :=
  by kernel_check_true

private theorem pairs4_8191 : (List.finRange 8).all (ledger8191.rawTestPair ranks8191 4)=true :=
  by kernel_check_true

private theorem pairs5_8191 : (List.finRange 8).all (ledger8191.rawTestPair ranks8191 5)=true :=
  by kernel_check_true

private theorem pairs6_8191 : (List.finRange 8).all (ledger8191.rawTestPair ranks8191 6)=true :=
  by kernel_check_true

private theorem pairs7_8191 : (List.finRange 8).all (ledger8191.rawTestPair ranks8191 7)=true :=
  by kernel_check_true

private theorem tail_0_8191 : ledger8191.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8191 : ledger8191.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8191 : ledger8191.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8191 : ledger8191.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8191 : ledger8191.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8191 : ledger8191.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8191 : ledger8191.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8191 : ledger8191.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8191 : ledger8191.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8191 : ledger8191.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8191 : ledger8191.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8191 : ledger8191.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8191 : ledger8191.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8191 : ledger8191.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8191 : ledger8191.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8191 : ledger8191.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8191 : ledger8191.searchHeader ranks8191=true :=
  ledger8191.header_of_parts ranks8191 checkedSlots8191
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8191.rawTestPair ranks8191 u)) pairs0_8191 pairs1_8191 pairs2_8191 pairs3_8191 pairs4_8191 pairs5_8191 pairs6_8191 pairs7_8191)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8191.tailWindow) tail_0_8191 tail_1_8191 tail_2_8191 tail_3_8191 tail_4_8191 tail_5_8191 tail_6_8191 tail_7_8191 tail_8_8191 tail_9_8191 tail_10_8191 tail_11_8191 tail_12_8191 tail_13_8191 tail_14_8191 tail_15_8191)

private def state8191_0000 : PriceSearch.SearchPosition := ledger8191.rootPosition

private theorem verified8191_0000 : state8191_0000.Tested ledger8191 ranks8191 :=
  by decide +kernel

private theorem covered8191 : ledger8191.Certificate :=
  ledger8191.certificate_search ranks8191 checkedHeader8191 verified8191_0000

def rows : List (Fin 8371) := [8203,8221,8191]

theorem prices : AllPriced rows :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate ledger8203 (catalogue 8203) (by decide +kernel) covered8203 PriceArithmetic.numeric8203,
    PriceSearch.PriceLedger.priced_of_certificate ledger8221 (catalogue 8221) (by decide +kernel) covered8221 PriceArithmetic.numeric8221,
    PriceSearch.PriceLedger.priced_of_certificate ledger8191 (catalogue 8191) (by decide +kernel) covered8191 PriceArithmetic.numeric8191,
    True.intro⟩

end Levine.BookPair.Verified.EndpointGroup5
