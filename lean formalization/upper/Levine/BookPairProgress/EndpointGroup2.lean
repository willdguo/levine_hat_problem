import Levine.BookPairPriceArithmetic.Part082
import Levine.BookPairPriceData.Part072
import Levine.BookPairPriceData.Part082
import Levine.BookPairPriceProgramSound
import Levine.BookPairPriceRankData.Part072
import Levine.BookPairPriceRankData.Part082
import Levine.BookPairPriceSlotChecks
import Levine.BookPairProgress.Lists
import Levine.Quotient.CensusBoolean

namespace Levine.BookPair.Verified.EndpointGroup2
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8273 : ledger8273.sortedSlot ranks8273 0=true :=
  by kernel_check_true

private theorem ordered_1_8273 : ledger8273.sortedSlot ranks8273 1=true :=
  by kernel_check_true

private theorem ordered_2_8273 : ledger8273.sortedSlot ranks8273 2=true :=
  by kernel_check_true

private theorem ordered_3_8273 : ledger8273.sortedSlot ranks8273 3=true :=
  by kernel_check_true

private theorem ordered_4_8273 : ledger8273.sortedSlot ranks8273 4=true :=
  by kernel_check_true

private theorem ordered_5_8273 : ledger8273.sortedSlot ranks8273 5=true :=
  by kernel_check_true

private theorem ordered_6_8273 : ledger8273.sortedSlot ranks8273 6=true :=
  by kernel_check_true

private theorem ordered_7_8273 : ledger8273.sortedSlot ranks8273 7=true :=
  by kernel_check_true

private theorem names_0_8273 : ledger8273.coveredSlot ranks8273 0=true :=
  by kernel_check_true

private theorem names_1_8273 : ledger8273.coveredSlot ranks8273 1=true :=
  by kernel_check_true

private theorem names_2_8273 : ledger8273.coveredSlot ranks8273 2=true :=
  by kernel_check_true

private theorem names_3_8273 : ledger8273.coveredSlot ranks8273 3=true :=
  by kernel_check_true

private theorem names_4_8273 : ledger8273.coveredSlot ranks8273 4=true :=
  by kernel_check_true

private theorem names_5_8273 : ledger8273.coveredSlot ranks8273 5=true :=
  by kernel_check_true

private theorem names_6_8273 : ledger8273.coveredSlot ranks8273 6=true :=
  by kernel_check_true

private theorem names_7_8273 : ledger8273.coveredSlot ranks8273 7=true :=
  by kernel_check_true

private theorem checkedSlots8273 : ledger8273.slotChecks ranks8273=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8273.sortedSlot ranks8273 u && ledger8273.coveredSlot ranks8273 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8273,names_0_8273⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8273,names_1_8273⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8273,names_2_8273⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8273,names_3_8273⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8273,names_4_8273⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8273,names_5_8273⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8273,names_6_8273⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8273,names_7_8273⟩)

private theorem pair0_1_8273 : ledger8273.rawTestPair ranks8273 0 1=true :=
  by kernel_check_true

private theorem pair0_2_8273 : ledger8273.rawTestPair ranks8273 0 2=true :=
  by kernel_check_true

private theorem pair0_3_8273 : ledger8273.rawTestPair ranks8273 0 3=true :=
  by kernel_check_true

private theorem pair0_4_8273 : ledger8273.rawTestPair ranks8273 0 4=true :=
  by kernel_check_true

private theorem pair0_5_8273 : ledger8273.rawTestPair ranks8273 0 5=true :=
  by kernel_check_true

private theorem pair0_6_8273 : ledger8273.rawTestPair ranks8273 0 6=true :=
  by kernel_check_true

private theorem pair0_7_8273 : ledger8273.rawTestPair ranks8273 0 7=true :=
  by kernel_check_true

private theorem pairs0_8273 : (List.finRange 8).all (ledger8273.rawTestPair ranks8273 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8273.rawTestPair ranks8273 0)
    (by decide +kernel) pair0_1_8273 pair0_2_8273 pair0_3_8273 pair0_4_8273 pair0_5_8273 pair0_6_8273 pair0_7_8273

private theorem pairs1_8273 : (List.finRange 8).all (ledger8273.rawTestPair ranks8273 1)=true :=
  by kernel_check_true

private theorem pairs2_8273 : (List.finRange 8).all (ledger8273.rawTestPair ranks8273 2)=true :=
  by kernel_check_true

private theorem pairs3_8273 : (List.finRange 8).all (ledger8273.rawTestPair ranks8273 3)=true :=
  by kernel_check_true

private theorem pairs4_8273 : (List.finRange 8).all (ledger8273.rawTestPair ranks8273 4)=true :=
  by kernel_check_true

private theorem pairs5_8273 : (List.finRange 8).all (ledger8273.rawTestPair ranks8273 5)=true :=
  by kernel_check_true

private theorem pairs6_8273 : (List.finRange 8).all (ledger8273.rawTestPair ranks8273 6)=true :=
  by kernel_check_true

private theorem pairs7_8273 : (List.finRange 8).all (ledger8273.rawTestPair ranks8273 7)=true :=
  by kernel_check_true

private theorem tail_0_8273 : ledger8273.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8273 : ledger8273.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8273 : ledger8273.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8273 : ledger8273.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8273 : ledger8273.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8273 : ledger8273.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8273 : ledger8273.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8273 : ledger8273.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8273 : ledger8273.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8273 : ledger8273.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8273 : ledger8273.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8273 : ledger8273.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8273 : ledger8273.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8273 : ledger8273.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8273 : ledger8273.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8273 : ledger8273.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8273 : ledger8273.searchHeader ranks8273=true :=
  ledger8273.header_of_parts ranks8273 checkedSlots8273
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8273.rawTestPair ranks8273 u)) pairs0_8273 pairs1_8273 pairs2_8273 pairs3_8273 pairs4_8273 pairs5_8273 pairs6_8273 pairs7_8273)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8273.tailWindow) tail_0_8273 tail_1_8273 tail_2_8273 tail_3_8273 tail_4_8273 tail_5_8273 tail_6_8273 tail_7_8273 tail_8_8273 tail_9_8273 tail_10_8273 tail_11_8273 tail_12_8273 tail_13_8273 tail_14_8273 tail_15_8273)

private def state8273_0000 : PriceSearch.SearchPosition := ledger8273.rootPosition

private theorem verified8273_0000 : state8273_0000.Tested ledger8273 ranks8273 :=
  by decide +kernel

private theorem covered8273 : ledger8273.Certificate :=
  ledger8273.certificate_search ranks8273 checkedHeader8273 verified8273_0000

private theorem ordered_0_8268 : ledger8268.sortedSlot ranks8268 0=true :=
  by kernel_check_true

private theorem ordered_1_8268 : ledger8268.sortedSlot ranks8268 1=true :=
  by kernel_check_true

private theorem ordered_2_8268 : ledger8268.sortedSlot ranks8268 2=true :=
  by kernel_check_true

private theorem ordered_3_8268 : ledger8268.sortedSlot ranks8268 3=true :=
  by kernel_check_true

private theorem ordered_4_8268 : ledger8268.sortedSlot ranks8268 4=true :=
  by kernel_check_true

private theorem ordered_5_8268 : ledger8268.sortedSlot ranks8268 5=true :=
  by kernel_check_true

private theorem ordered_6_8268 : ledger8268.sortedSlot ranks8268 6=true :=
  by kernel_check_true

private theorem ordered_7_8268 : ledger8268.sortedSlot ranks8268 7=true :=
  by kernel_check_true

private theorem names_0_8268 : ledger8268.coveredSlot ranks8268 0=true :=
  by kernel_check_true

private theorem names_1_8268 : ledger8268.coveredSlot ranks8268 1=true :=
  by kernel_check_true

private theorem names_2_8268 : ledger8268.coveredSlot ranks8268 2=true :=
  by kernel_check_true

private theorem names_3_8268 : ledger8268.coveredSlot ranks8268 3=true :=
  by kernel_check_true

private theorem names_4_8268 : ledger8268.coveredSlot ranks8268 4=true :=
  by kernel_check_true

private theorem names_5_8268 : ledger8268.coveredSlot ranks8268 5=true :=
  by kernel_check_true

private theorem names_6_8268 : ledger8268.coveredSlot ranks8268 6=true :=
  by kernel_check_true

private theorem names_7_8268 : ledger8268.coveredSlot ranks8268 7=true :=
  by kernel_check_true

private theorem checkedSlots8268 : ledger8268.slotChecks ranks8268=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8268.sortedSlot ranks8268 u && ledger8268.coveredSlot ranks8268 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8268,names_0_8268⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8268,names_1_8268⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8268,names_2_8268⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8268,names_3_8268⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8268,names_4_8268⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8268,names_5_8268⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8268,names_6_8268⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8268,names_7_8268⟩)

private theorem pair0_5_8268 : ledger8268.rawTestPair ranks8268 0 5=true :=
  by kernel_check_true

private theorem pair0_6_8268 : ledger8268.rawTestPair ranks8268 0 6=true :=
  by kernel_check_true

private theorem pairs0_8268 : (List.finRange 8).all (ledger8268.rawTestPair ranks8268 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8268.rawTestPair ranks8268 0)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair0_5_8268 pair0_6_8268 (by decide +kernel)

private theorem pairs1_8268 : (List.finRange 8).all (ledger8268.rawTestPair ranks8268 1)=true :=
  by kernel_check_true

private theorem pairs2_8268 : (List.finRange 8).all (ledger8268.rawTestPair ranks8268 2)=true :=
  by kernel_check_true

private theorem pairs3_8268 : (List.finRange 8).all (ledger8268.rawTestPair ranks8268 3)=true :=
  by kernel_check_true

private theorem pairs4_8268 : (List.finRange 8).all (ledger8268.rawTestPair ranks8268 4)=true :=
  by kernel_check_true

private theorem pairs5_8268 : (List.finRange 8).all (ledger8268.rawTestPair ranks8268 5)=true :=
  by kernel_check_true

private theorem pairs6_8268 : (List.finRange 8).all (ledger8268.rawTestPair ranks8268 6)=true :=
  by kernel_check_true

private theorem pairs7_8268 : (List.finRange 8).all (ledger8268.rawTestPair ranks8268 7)=true :=
  by kernel_check_true

private theorem tail_0_8268 : ledger8268.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8268 : ledger8268.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8268 : ledger8268.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8268 : ledger8268.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8268 : ledger8268.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8268 : ledger8268.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8268 : ledger8268.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8268 : ledger8268.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8268 : ledger8268.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8268 : ledger8268.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8268 : ledger8268.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8268 : ledger8268.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8268 : ledger8268.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8268 : ledger8268.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8268 : ledger8268.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8268 : ledger8268.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8268 : ledger8268.searchHeader ranks8268=true :=
  ledger8268.header_of_parts ranks8268 checkedSlots8268
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8268.rawTestPair ranks8268 u)) pairs0_8268 pairs1_8268 pairs2_8268 pairs3_8268 pairs4_8268 pairs5_8268 pairs6_8268 pairs7_8268)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8268.tailWindow) tail_0_8268 tail_1_8268 tail_2_8268 tail_3_8268 tail_4_8268 tail_5_8268 tail_6_8268 tail_7_8268 tail_8_8268 tail_9_8268 tail_10_8268 tail_11_8268 tail_12_8268 tail_13_8268 tail_14_8268 tail_15_8268)

private theorem covered8268 : ledger8268.Certificate :=
  ledger8268.certificate_search ranks8268 checkedHeader8268 (by decide +kernel)

private theorem ordered_0_8271 : ledger8271.sortedSlot ranks8271 0=true :=
  by kernel_check_true

private theorem ordered_1_8271 : ledger8271.sortedSlot ranks8271 1=true :=
  by kernel_check_true

private theorem ordered_2_8271 : ledger8271.sortedSlot ranks8271 2=true :=
  by kernel_check_true

private theorem ordered_3_8271 : ledger8271.sortedSlot ranks8271 3=true :=
  by kernel_check_true

private theorem ordered_4_8271 : ledger8271.sortedSlot ranks8271 4=true :=
  by kernel_check_true

private theorem ordered_5_8271 : ledger8271.sortedSlot ranks8271 5=true :=
  by kernel_check_true

private theorem ordered_6_8271 : ledger8271.sortedSlot ranks8271 6=true :=
  by kernel_check_true

private theorem ordered_7_8271 : ledger8271.sortedSlot ranks8271 7=true :=
  by kernel_check_true

private theorem names_0_8271 : ledger8271.coveredSlot ranks8271 0=true :=
  by kernel_check_true

private theorem names_1_8271 : ledger8271.coveredSlot ranks8271 1=true :=
  by kernel_check_true

private theorem names_2_8271 : ledger8271.coveredSlot ranks8271 2=true :=
  by kernel_check_true

private theorem names_3_8271 : ledger8271.coveredSlot ranks8271 3=true :=
  by kernel_check_true

private theorem names_4_8271 : ledger8271.coveredSlot ranks8271 4=true :=
  by kernel_check_true

private theorem names_5_8271 : ledger8271.coveredSlot ranks8271 5=true :=
  by kernel_check_true

private theorem names_6_8271 : ledger8271.coveredSlot ranks8271 6=true :=
  by kernel_check_true

private theorem names_7_8271 : ledger8271.coveredSlot ranks8271 7=true :=
  by kernel_check_true

private theorem checkedSlots8271 : ledger8271.slotChecks ranks8271=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8271.sortedSlot ranks8271 u && ledger8271.coveredSlot ranks8271 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8271,names_0_8271⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8271,names_1_8271⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8271,names_2_8271⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8271,names_3_8271⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8271,names_4_8271⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8271,names_5_8271⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8271,names_6_8271⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8271,names_7_8271⟩)

private theorem pairs0_8271 : (List.finRange 8).all (ledger8271.rawTestPair ranks8271 0)=true :=
  by kernel_check_true

private theorem pairs1_8271 : (List.finRange 8).all (ledger8271.rawTestPair ranks8271 1)=true :=
  by kernel_check_true

private theorem pairs2_8271 : (List.finRange 8).all (ledger8271.rawTestPair ranks8271 2)=true :=
  by kernel_check_true

private theorem pairs3_8271 : (List.finRange 8).all (ledger8271.rawTestPair ranks8271 3)=true :=
  by kernel_check_true

private theorem pairs4_8271 : (List.finRange 8).all (ledger8271.rawTestPair ranks8271 4)=true :=
  by kernel_check_true

private theorem pairs5_8271 : (List.finRange 8).all (ledger8271.rawTestPair ranks8271 5)=true :=
  by kernel_check_true

private theorem pairs6_8271 : (List.finRange 8).all (ledger8271.rawTestPair ranks8271 6)=true :=
  by kernel_check_true

private theorem pairs7_8271 : (List.finRange 8).all (ledger8271.rawTestPair ranks8271 7)=true :=
  by kernel_check_true

private theorem tail_0_8271 : ledger8271.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8271 : ledger8271.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8271 : ledger8271.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8271 : ledger8271.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8271 : ledger8271.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8271 : ledger8271.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8271 : ledger8271.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8271 : ledger8271.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8271 : ledger8271.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8271 : ledger8271.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8271 : ledger8271.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8271 : ledger8271.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8271 : ledger8271.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8271 : ledger8271.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8271 : ledger8271.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8271 : ledger8271.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8271 : ledger8271.searchHeader ranks8271=true :=
  ledger8271.header_of_parts ranks8271 checkedSlots8271
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8271.rawTestPair ranks8271 u)) pairs0_8271 pairs1_8271 pairs2_8271 pairs3_8271 pairs4_8271 pairs5_8271 pairs6_8271 pairs7_8271)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8271.tailWindow) tail_0_8271 tail_1_8271 tail_2_8271 tail_3_8271 tail_4_8271 tail_5_8271 tail_6_8271 tail_7_8271 tail_8_8271 tail_9_8271 tail_10_8271 tail_11_8271 tail_12_8271 tail_13_8271 tail_14_8271 tail_15_8271)

private def state8271_0000 : PriceSearch.SearchPosition := ledger8271.rootPosition

private theorem verified8271_0000 : state8271_0000.Tested ledger8271 ranks8271 :=
  by decide +kernel

private theorem covered8271 : ledger8271.Certificate :=
  ledger8271.certificate_search ranks8271 checkedHeader8271 verified8271_0000

private theorem ordered_0_8280 : ledger8280.sortedSlot ranks8280 0=true :=
  by kernel_check_true

private theorem ordered_1_8280 : ledger8280.sortedSlot ranks8280 1=true :=
  by kernel_check_true

private theorem ordered_2_8280 : ledger8280.sortedSlot ranks8280 2=true :=
  by kernel_check_true

private theorem ordered_3_8280 : ledger8280.sortedSlot ranks8280 3=true :=
  by kernel_check_true

private theorem ordered_4_8280 : ledger8280.sortedSlot ranks8280 4=true :=
  by kernel_check_true

private theorem ordered_5_8280 : ledger8280.sortedSlot ranks8280 5=true :=
  by kernel_check_true

private theorem ordered_6_8280 : ledger8280.sortedSlot ranks8280 6=true :=
  by kernel_check_true

private theorem ordered_7_8280 : ledger8280.sortedSlot ranks8280 7=true :=
  by kernel_check_true

private theorem names_0_8280 : ledger8280.coveredSlot ranks8280 0=true :=
  by kernel_check_true

private theorem names_1_8280 : ledger8280.coveredSlot ranks8280 1=true :=
  by kernel_check_true

private theorem names_2_8280 : ledger8280.coveredSlot ranks8280 2=true :=
  by kernel_check_true

private theorem names_3_8280 : ledger8280.coveredSlot ranks8280 3=true :=
  by kernel_check_true

private theorem names_4_8280 : ledger8280.coveredSlot ranks8280 4=true :=
  by kernel_check_true

private theorem names_5_8280 : ledger8280.coveredSlot ranks8280 5=true :=
  by kernel_check_true

private theorem names_6_8280 : ledger8280.coveredSlot ranks8280 6=true :=
  by kernel_check_true

private theorem names_7_8280 : ledger8280.coveredSlot ranks8280 7=true :=
  by kernel_check_true

private theorem checkedSlots8280 : ledger8280.slotChecks ranks8280=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8280.sortedSlot ranks8280 u && ledger8280.coveredSlot ranks8280 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8280,names_0_8280⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8280,names_1_8280⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8280,names_2_8280⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8280,names_3_8280⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8280,names_4_8280⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8280,names_5_8280⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8280,names_6_8280⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8280,names_7_8280⟩)

private theorem pair0_1_8280 : ledger8280.rawTestPair ranks8280 0 1=true :=
  by kernel_check_true

private theorem pair0_2_8280 : ledger8280.rawTestPair ranks8280 0 2=true :=
  by kernel_check_true

private theorem pair0_3_8280 : ledger8280.rawTestPair ranks8280 0 3=true :=
  by kernel_check_true

private theorem pair0_4_8280 : ledger8280.rawTestPair ranks8280 0 4=true :=
  by kernel_check_true

private theorem pair0_5_8280 : ledger8280.rawTestPair ranks8280 0 5=true :=
  by kernel_check_true

private theorem pair0_6_8280 : ledger8280.rawTestPair ranks8280 0 6=true :=
  by kernel_check_true

private theorem pair0_7_8280 : ledger8280.rawTestPair ranks8280 0 7=true :=
  by kernel_check_true

private theorem pairs0_8280 : (List.finRange 8).all (ledger8280.rawTestPair ranks8280 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8280.rawTestPair ranks8280 0)
    (by decide +kernel) pair0_1_8280 pair0_2_8280 pair0_3_8280 pair0_4_8280 pair0_5_8280 pair0_6_8280 pair0_7_8280

private theorem pairs1_8280 : (List.finRange 8).all (ledger8280.rawTestPair ranks8280 1)=true :=
  by kernel_check_true

private theorem pairs2_8280 : (List.finRange 8).all (ledger8280.rawTestPair ranks8280 2)=true :=
  by kernel_check_true

private theorem pairs3_8280 : (List.finRange 8).all (ledger8280.rawTestPair ranks8280 3)=true :=
  by kernel_check_true

private theorem pairs4_8280 : (List.finRange 8).all (ledger8280.rawTestPair ranks8280 4)=true :=
  by kernel_check_true

private theorem pairs5_8280 : (List.finRange 8).all (ledger8280.rawTestPair ranks8280 5)=true :=
  by kernel_check_true

private theorem pairs6_8280 : (List.finRange 8).all (ledger8280.rawTestPair ranks8280 6)=true :=
  by kernel_check_true

private theorem pairs7_8280 : (List.finRange 8).all (ledger8280.rawTestPair ranks8280 7)=true :=
  by kernel_check_true

private theorem tail_0_8280 : ledger8280.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8280 : ledger8280.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8280 : ledger8280.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8280 : ledger8280.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8280 : ledger8280.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8280 : ledger8280.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8280 : ledger8280.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8280 : ledger8280.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8280 : ledger8280.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8280 : ledger8280.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8280 : ledger8280.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8280 : ledger8280.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8280 : ledger8280.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8280 : ledger8280.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8280 : ledger8280.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8280 : ledger8280.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8280 : ledger8280.searchHeader ranks8280=true :=
  ledger8280.header_of_parts ranks8280 checkedSlots8280
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8280.rawTestPair ranks8280 u)) pairs0_8280 pairs1_8280 pairs2_8280 pairs3_8280 pairs4_8280 pairs5_8280 pairs6_8280 pairs7_8280)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8280.tailWindow) tail_0_8280 tail_1_8280 tail_2_8280 tail_3_8280 tail_4_8280 tail_5_8280 tail_6_8280 tail_7_8280 tail_8_8280 tail_9_8280 tail_10_8280 tail_11_8280 tail_12_8280 tail_13_8280 tail_14_8280 tail_15_8280)

private def state8280_0000 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,4)],[0,2,3,4,5,6,7],252444672⟩

private theorem verified8280_0000 : state8280_0000.Tested ledger8280 ranks8280 :=
  by decide +kernel

private def state8280_0001 : PriceSearch.SearchPosition := ledger8280.rootPosition

private def saved8280_0001 : PriceSearch.Saved ledger8280 ranks8280 :=
  PriceSearch.Saved.insert state8280_0000 verified8280_0000 (
    PriceSearch.Saved.empty ledger8280 ranks8280)

private theorem verified8280_0001 : state8280_0001.Tested ledger8280 ranks8280 :=
  saved8280_0001.completes state8280_0001 (by decide +kernel)

private theorem covered8280 : ledger8280.Certificate :=
  ledger8280.certificate_search ranks8280 checkedHeader8280 verified8280_0001

def rows : List (Fin 8371) := [8273,8268,8271,8280]

theorem prices : AllPriced rows :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate ledger8273 (catalogue 8273) (by decide +kernel) covered8273 PriceArithmetic.numeric8273,
    PriceSearch.PriceLedger.priced_of_certificate ledger8268 (catalogue 8268) (by decide +kernel) covered8268 PriceArithmetic.numeric8268,
    PriceSearch.PriceLedger.priced_of_certificate ledger8271 (catalogue 8271) (by decide +kernel) covered8271 PriceArithmetic.numeric8271,
    PriceSearch.PriceLedger.priced_of_certificate ledger8280 (catalogue 8280) (by decide +kernel) covered8280 PriceArithmetic.numeric8280,
    True.intro⟩

end Levine.BookPair.Verified.EndpointGroup2
