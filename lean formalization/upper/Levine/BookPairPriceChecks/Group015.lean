import Levine.BookPairPriceData.Part030
import Levine.BookPairPriceData.Part031
import Levine.BookPairPriceData.Part032
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part030
import Levine.BookPairPriceRankData.Part031
import Levine.BookPairPriceRankData.Part032
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0224 : ledger0224.sortedSlot ranks0224 0=true :=
  by decide +kernel

private theorem ordered_1_0224 : ledger0224.sortedSlot ranks0224 1=true :=
  by decide +kernel

private theorem ordered_2_0224 : ledger0224.sortedSlot ranks0224 2=true :=
  by decide +kernel

private theorem ordered_3_0224 : ledger0224.sortedSlot ranks0224 3=true :=
  by decide +kernel

private theorem ordered_4_0224 : ledger0224.sortedSlot ranks0224 4=true :=
  by decide +kernel

private theorem ordered_5_0224 : ledger0224.sortedSlot ranks0224 5=true :=
  by decide +kernel

private theorem ordered_6_0224 : ledger0224.sortedSlot ranks0224 6=true :=
  by decide +kernel

private theorem ordered_7_0224 : ledger0224.sortedSlot ranks0224 7=true :=
  by decide +kernel

private theorem names_0_0224 : ledger0224.coveredSlot ranks0224 0=true :=
  by decide +kernel

private theorem names_1_0224 : ledger0224.coveredSlot ranks0224 1=true :=
  by decide +kernel

private theorem names_2_0224 : ledger0224.coveredSlot ranks0224 2=true :=
  by decide +kernel

private theorem names_3_0224 : ledger0224.coveredSlot ranks0224 3=true :=
  by decide +kernel

private theorem names_4_0224 : ledger0224.coveredSlot ranks0224 4=true :=
  by decide +kernel

private theorem names_5_0224 : ledger0224.coveredSlot ranks0224 5=true :=
  by decide +kernel

private theorem names_6_0224 : ledger0224.coveredSlot ranks0224 6=true :=
  by decide +kernel

private theorem names_7_0224 : ledger0224.coveredSlot ranks0224 7=true :=
  by decide +kernel

private theorem checkedSlots0224 : ledger0224.slotChecks ranks0224=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0224.sortedSlot ranks0224 u && ledger0224.coveredSlot ranks0224 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0224,names_0_0224⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0224,names_1_0224⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0224,names_2_0224⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0224,names_3_0224⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0224,names_4_0224⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0224,names_5_0224⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0224,names_6_0224⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0224,names_7_0224⟩)

private theorem pair0_6_0224 : ledger0224.rawTestPair ranks0224 0 6=true :=
  by decide +kernel

private theorem pairs0_0224 : (List.finRange 8).all (ledger0224.rawTestPair ranks0224 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0224.rawTestPair ranks0224 0)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair0_6_0224 (by decide +kernel)

private theorem pairs1_0224 : (List.finRange 8).all (ledger0224.rawTestPair ranks0224 1)=true :=
  by decide +kernel

private theorem pairs2_0224 : (List.finRange 8).all (ledger0224.rawTestPair ranks0224 2)=true :=
  by decide +kernel

private theorem pairs3_0224 : (List.finRange 8).all (ledger0224.rawTestPair ranks0224 3)=true :=
  by decide +kernel

private theorem pairs4_0224 : (List.finRange 8).all (ledger0224.rawTestPair ranks0224 4)=true :=
  by decide +kernel

private theorem pairs5_0224 : (List.finRange 8).all (ledger0224.rawTestPair ranks0224 5)=true :=
  by decide +kernel

private theorem pairs6_0224 : (List.finRange 8).all (ledger0224.rawTestPair ranks0224 6)=true :=
  by decide +kernel

private theorem pairs7_0224 : (List.finRange 8).all (ledger0224.rawTestPair ranks0224 7)=true :=
  by decide +kernel

private theorem tail_0_0224 : ledger0224.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0224 : ledger0224.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0224 : ledger0224.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0224 : ledger0224.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0224 : ledger0224.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0224 : ledger0224.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0224 : ledger0224.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0224 : ledger0224.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0224 : ledger0224.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0224 : ledger0224.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0224 : ledger0224.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0224 : ledger0224.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0224 : ledger0224.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0224 : ledger0224.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0224 : ledger0224.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0224 : ledger0224.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0224 : ledger0224.searchHeader ranks0224=true :=
  ledger0224.header_of_parts ranks0224 checkedSlots0224
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0224.rawTestPair ranks0224 u)) pairs0_0224 pairs1_0224 pairs2_0224 pairs3_0224 pairs4_0224 pairs5_0224 pairs6_0224 pairs7_0224)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0224.tailWindow) tail_0_0224 tail_1_0224 tail_2_0224 tail_3_0224 tail_4_0224 tail_5_0224 tail_6_0224 tail_7_0224 tail_8_0224 tail_9_0224 tail_10_0224 tail_11_0224 tail_12_0224 tail_13_0224 tail_14_0224 tail_15_0224)

private def state0224_0000 : PriceSearch.SearchPosition := ⟨6,9,[(5,0,1),(1,0,3)],[0,2,3,4,6,7],482476032⟩

private theorem verified0224_0000 : state0224_0000.Tested ledger0224 ranks0224 :=
  by decide +kernel

private def state0224_0001 : PriceSearch.SearchPosition := ledger0224.rootPosition

private def saved0224_0001 : PriceSearch.Saved ledger0224 ranks0224 :=
  PriceSearch.Saved.insert state0224_0000 verified0224_0000 (
    PriceSearch.Saved.empty ledger0224 ranks0224)

private theorem verified0224_0001 : state0224_0001.Tested ledger0224 ranks0224 :=
  saved0224_0001.completes state0224_0001 (by decide +kernel)

theorem covered0224 : ledger0224.Certificate :=
  ledger0224.certificate_search ranks0224 checkedHeader0224 verified0224_0001

private theorem ordered_0_0221 : ledger0221.sortedSlot ranks0221 0=true :=
  by decide +kernel

private theorem ordered_1_0221 : ledger0221.sortedSlot ranks0221 1=true :=
  by decide +kernel

private theorem ordered_2_0221 : ledger0221.sortedSlot ranks0221 2=true :=
  by decide +kernel

private theorem ordered_3_0221 : ledger0221.sortedSlot ranks0221 3=true :=
  by decide +kernel

private theorem ordered_4_0221 : ledger0221.sortedSlot ranks0221 4=true :=
  by decide +kernel

private theorem ordered_5_0221 : ledger0221.sortedSlot ranks0221 5=true :=
  by decide +kernel

private theorem ordered_6_0221 : ledger0221.sortedSlot ranks0221 6=true :=
  by decide +kernel

private theorem ordered_7_0221 : ledger0221.sortedSlot ranks0221 7=true :=
  by decide +kernel

private theorem names_0_0221 : ledger0221.coveredSlot ranks0221 0=true :=
  by decide +kernel

private theorem names_1_0221 : ledger0221.coveredSlot ranks0221 1=true :=
  by decide +kernel

private theorem names_2_0221 : ledger0221.coveredSlot ranks0221 2=true :=
  by decide +kernel

private theorem names_3_0221 : ledger0221.coveredSlot ranks0221 3=true :=
  by decide +kernel

private theorem names_4_0221 : ledger0221.coveredSlot ranks0221 4=true :=
  by decide +kernel

private theorem names_5_0221 : ledger0221.coveredSlot ranks0221 5=true :=
  by decide +kernel

private theorem names_6_0221 : ledger0221.coveredSlot ranks0221 6=true :=
  by decide +kernel

private theorem names_7_0221 : ledger0221.coveredSlot ranks0221 7=true :=
  by decide +kernel

private theorem checkedSlots0221 : ledger0221.slotChecks ranks0221=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0221.sortedSlot ranks0221 u && ledger0221.coveredSlot ranks0221 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0221,names_0_0221⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0221,names_1_0221⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0221,names_2_0221⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0221,names_3_0221⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0221,names_4_0221⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0221,names_5_0221⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0221,names_6_0221⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0221,names_7_0221⟩)

private theorem pair0_2_0221 : ledger0221.rawTestPair ranks0221 0 2=true :=
  by decide +kernel

private theorem pair0_3_0221 : ledger0221.rawTestPair ranks0221 0 3=true :=
  by decide +kernel

private theorem pair0_4_0221 : ledger0221.rawTestPair ranks0221 0 4=true :=
  by decide +kernel

private theorem pair0_5_0221 : ledger0221.rawTestPair ranks0221 0 5=true :=
  by decide +kernel

private theorem pair0_6_0221 : ledger0221.rawTestPair ranks0221 0 6=true :=
  by decide +kernel

private theorem pair0_7_0221 : ledger0221.rawTestPair ranks0221 0 7=true :=
  by decide +kernel

private theorem pairs0_0221 : (List.finRange 8).all (ledger0221.rawTestPair ranks0221 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0221.rawTestPair ranks0221 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0221 pair0_3_0221 pair0_4_0221 pair0_5_0221 pair0_6_0221 pair0_7_0221

private theorem pairs1_0221 : (List.finRange 8).all (ledger0221.rawTestPair ranks0221 1)=true :=
  by decide +kernel

private theorem pairs2_0221 : (List.finRange 8).all (ledger0221.rawTestPair ranks0221 2)=true :=
  by decide +kernel

private theorem pairs3_0221 : (List.finRange 8).all (ledger0221.rawTestPair ranks0221 3)=true :=
  by decide +kernel

private theorem pairs4_0221 : (List.finRange 8).all (ledger0221.rawTestPair ranks0221 4)=true :=
  by decide +kernel

private theorem pairs5_0221 : (List.finRange 8).all (ledger0221.rawTestPair ranks0221 5)=true :=
  by decide +kernel

private theorem pairs6_0221 : (List.finRange 8).all (ledger0221.rawTestPair ranks0221 6)=true :=
  by decide +kernel

private theorem pairs7_0221 : (List.finRange 8).all (ledger0221.rawTestPair ranks0221 7)=true :=
  by decide +kernel

private theorem tail_0_0221 : ledger0221.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0221 : ledger0221.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0221 : ledger0221.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0221 : ledger0221.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0221 : ledger0221.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0221 : ledger0221.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0221 : ledger0221.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0221 : ledger0221.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0221 : ledger0221.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0221 : ledger0221.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0221 : ledger0221.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0221 : ledger0221.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0221 : ledger0221.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0221 : ledger0221.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0221 : ledger0221.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0221 : ledger0221.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0221 : ledger0221.searchHeader ranks0221=true :=
  ledger0221.header_of_parts ranks0221 checkedSlots0221
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0221.rawTestPair ranks0221 u)) pairs0_0221 pairs1_0221 pairs2_0221 pairs3_0221 pairs4_0221 pairs5_0221 pairs6_0221 pairs7_0221)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0221.tailWindow) tail_0_0221 tail_1_0221 tail_2_0221 tail_3_0221 tail_4_0221 tail_5_0221 tail_6_0221 tail_7_0221 tail_8_0221 tail_9_0221 tail_10_0221 tail_11_0221 tail_12_0221 tail_13_0221 tail_14_0221 tail_15_0221)

private def state0221_0000 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(4,1,3),(6,1,4)],[0,1,2,5,7],705429504⟩

private theorem verified0221_0000 : state0221_0000.Tested ledger0221 ranks0221 :=
  by decide +kernel

private def state0221_0001 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,1,3)],[0,1,2,5,6,7],482476032⟩

private def saved0221_0001 : PriceSearch.Saved ledger0221 ranks0221 :=
  PriceSearch.Saved.insert state0221_0000 verified0221_0000 (
    PriceSearch.Saved.empty ledger0221 ranks0221)

private theorem verified0221_0001 : state0221_0001.Tested ledger0221 ranks0221 :=
  saved0221_0001.completes state0221_0001 (by decide +kernel)

private def state0221_0002 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,1,4)],[0,1,2,5,6,7],441188352⟩

private theorem verified0221_0002 : state0221_0002.Tested ledger0221 ranks0221 :=
  by decide +kernel

private def state0221_0003 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,1,9)],[0,1,2,5,6,7],433324032⟩

private theorem verified0221_0003 : state0221_0003.Tested ledger0221 ranks0221 :=
  by decide +kernel

private def state0221_0004 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],248512512⟩

private def saved0221_0004 : PriceSearch.Saved ledger0221 ranks0221 :=
  PriceSearch.Saved.insert state0221_0001 verified0221_0001 (
    PriceSearch.Saved.insert state0221_0002 verified0221_0002 (
    PriceSearch.Saved.insert state0221_0003 verified0221_0003 (
    PriceSearch.Saved.empty ledger0221 ranks0221)))

private theorem verified0221_0004 : state0221_0004.Tested ledger0221 ranks0221 :=
  saved0221_0004.completes state0221_0004 (by decide +kernel)

private def state0221_0005 : PriceSearch.SearchPosition := ledger0221.rootPosition

private def saved0221_0005 : PriceSearch.Saved ledger0221 ranks0221 :=
  PriceSearch.Saved.insert state0221_0004 verified0221_0004 (
    PriceSearch.Saved.empty ledger0221 ranks0221)

private theorem verified0221_0005 : state0221_0005.Tested ledger0221 ranks0221 :=
  saved0221_0005.completes state0221_0005 (by decide +kernel)

theorem covered0221 : ledger0221.Certificate :=
  ledger0221.certificate_search ranks0221 checkedHeader0221 verified0221_0005

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0222 : ledger0222.sortedSlot ranks0222 0=true :=
  by decide +kernel

private theorem ordered_1_0222 : ledger0222.sortedSlot ranks0222 1=true :=
  by decide +kernel

private theorem ordered_2_0222 : ledger0222.sortedSlot ranks0222 2=true :=
  by decide +kernel

private theorem ordered_3_0222 : ledger0222.sortedSlot ranks0222 3=true :=
  by decide +kernel

private theorem ordered_4_0222 : ledger0222.sortedSlot ranks0222 4=true :=
  by decide +kernel

private theorem ordered_5_0222 : ledger0222.sortedSlot ranks0222 5=true :=
  by decide +kernel

private theorem ordered_6_0222 : ledger0222.sortedSlot ranks0222 6=true :=
  by decide +kernel

private theorem ordered_7_0222 : ledger0222.sortedSlot ranks0222 7=true :=
  by decide +kernel

private theorem names_0_0222 : ledger0222.coveredSlot ranks0222 0=true :=
  by decide +kernel

private theorem names_1_0222 : ledger0222.coveredSlot ranks0222 1=true :=
  by decide +kernel

private theorem names_2_0222 : ledger0222.coveredSlot ranks0222 2=true :=
  by decide +kernel

private theorem names_3_0222 : ledger0222.coveredSlot ranks0222 3=true :=
  by decide +kernel

private theorem names_4_0222 : ledger0222.coveredSlot ranks0222 4=true :=
  by decide +kernel

private theorem names_5_0222 : ledger0222.coveredSlot ranks0222 5=true :=
  by decide +kernel

private theorem names_6_0222 : ledger0222.coveredSlot ranks0222 6=true :=
  by decide +kernel

private theorem names_7_0222 : ledger0222.coveredSlot ranks0222 7=true :=
  by decide +kernel

private theorem checkedSlots0222 : ledger0222.slotChecks ranks0222=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0222.sortedSlot ranks0222 u && ledger0222.coveredSlot ranks0222 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0222,names_0_0222⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0222,names_1_0222⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0222,names_2_0222⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0222,names_3_0222⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0222,names_4_0222⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0222,names_5_0222⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0222,names_6_0222⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0222,names_7_0222⟩)

private theorem pair0_1_0222 : ledger0222.rawTestPair ranks0222 0 1=true :=
  by decide +kernel

private theorem pair0_2_0222 : ledger0222.rawTestPair ranks0222 0 2=true :=
  by decide +kernel

private theorem pair0_3_0222 : ledger0222.rawTestPair ranks0222 0 3=true :=
  by decide +kernel

private theorem pair0_4_0222 : ledger0222.rawTestPair ranks0222 0 4=true :=
  by decide +kernel

private theorem pair0_5_0222 : ledger0222.rawTestPair ranks0222 0 5=true :=
  by decide +kernel

private theorem pair0_6_0222 : ledger0222.rawTestPair ranks0222 0 6=true :=
  by decide +kernel

private theorem pair0_7_0222 : ledger0222.rawTestPair ranks0222 0 7=true :=
  by decide +kernel

private theorem pairs0_0222 : (List.finRange 8).all (ledger0222.rawTestPair ranks0222 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0222.rawTestPair ranks0222 0)
    (by decide +kernel) pair0_1_0222 pair0_2_0222 pair0_3_0222 pair0_4_0222 pair0_5_0222 pair0_6_0222 pair0_7_0222

private theorem pairs1_0222 : (List.finRange 8).all (ledger0222.rawTestPair ranks0222 1)=true :=
  by decide +kernel

private theorem pairs2_0222 : (List.finRange 8).all (ledger0222.rawTestPair ranks0222 2)=true :=
  by decide +kernel

private theorem pairs3_0222 : (List.finRange 8).all (ledger0222.rawTestPair ranks0222 3)=true :=
  by decide +kernel

private theorem pairs4_0222 : (List.finRange 8).all (ledger0222.rawTestPair ranks0222 4)=true :=
  by decide +kernel

private theorem pairs5_0222 : (List.finRange 8).all (ledger0222.rawTestPair ranks0222 5)=true :=
  by decide +kernel

private theorem pairs6_0222 : (List.finRange 8).all (ledger0222.rawTestPair ranks0222 6)=true :=
  by decide +kernel

private theorem pairs7_0222 : (List.finRange 8).all (ledger0222.rawTestPair ranks0222 7)=true :=
  by decide +kernel

private theorem tail_0_0222 : ledger0222.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0222 : ledger0222.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0222 : ledger0222.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0222 : ledger0222.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0222 : ledger0222.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0222 : ledger0222.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0222 : ledger0222.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0222 : ledger0222.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0222 : ledger0222.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0222 : ledger0222.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0222 : ledger0222.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0222 : ledger0222.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0222 : ledger0222.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0222 : ledger0222.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0222 : ledger0222.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0222 : ledger0222.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0222 : ledger0222.searchHeader ranks0222=true :=
  ledger0222.header_of_parts ranks0222 checkedSlots0222
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0222.rawTestPair ranks0222 u)) pairs0_0222 pairs1_0222 pairs2_0222 pairs3_0222 pairs4_0222 pairs5_0222 pairs6_0222 pairs7_0222)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0222.tailWindow) tail_0_0222 tail_1_0222 tail_2_0222 tail_3_0222 tail_4_0222 tail_5_0222 tail_6_0222 tail_7_0222 tail_8_0222 tail_9_0222 tail_10_0222 tail_11_0222 tail_12_0222 tail_13_0222 tail_14_0222 tail_15_0222)

private def state0222_0000 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(4,1,3),(2,1,2),(6,1,4),(5,0,4)],[0,7],1341259776⟩

private theorem verified0222_0000 : state0222_0000.Tested ledger0222 ranks0222 :=
  by decide +kernel

private def state0222_0001 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(4,1,3),(2,1,2),(6,1,4)],[0,5,7],1121058816⟩

private def saved0222_0001 : PriceSearch.Saved ledger0222 ranks0222 :=
  PriceSearch.Saved.insert state0222_0000 verified0222_0000 (
    PriceSearch.Saved.empty ledger0222 ranks0222)

private theorem verified0222_0001 : state0222_0001.Tested ledger0222 ranks0222 :=
  saved0222_0001.completes state0222_0001 (by decide +kernel)

private def state0222_0002 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(4,1,3),(2,1,2)],[0,5,6,7],914817024⟩

private def saved0222_0002 : PriceSearch.Saved ledger0222 ranks0222 :=
  PriceSearch.Saved.insert state0222_0001 verified0222_0001 (
    PriceSearch.Saved.empty ledger0222 ranks0222)

private theorem verified0222_0002 : state0222_0002.Tested ledger0222 ranks0222 :=
  saved0222_0002.completes state0222_0002 (by decide +kernel)

private def state0222_0003 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(4,1,3),(2,1,10)],[0,5,6,7],850919424⟩

private theorem verified0222_0003 : state0222_0003.Tested ledger0222 ranks0222 :=
  by decide +kernel

private def state0222_0004 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(4,1,3),(2,1,5)],[0,5,6,7],850919424⟩

private theorem verified0222_0004 : state0222_0004.Tested ledger0222 ranks0222 :=
  by decide +kernel

private def state0222_0005 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(4,1,3),(2,1,3)],[0,5,6,7],845021184⟩

private theorem verified0222_0005 : state0222_0005.Tested ledger0222 ranks0222 :=
  by decide +kernel

private def state0222_0006 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,3)],[0,2,5,6,7],699727872⟩

private def saved0222_0006 : PriceSearch.Saved ledger0222 ranks0222 :=
  PriceSearch.Saved.insert state0222_0002 verified0222_0002 (
    PriceSearch.Saved.insert state0222_0003 verified0222_0003 (
    PriceSearch.Saved.insert state0222_0004 verified0222_0004 (
    PriceSearch.Saved.insert state0222_0005 verified0222_0005 (
    PriceSearch.Saved.empty ledger0222 ranks0222))))

private theorem verified0222_0006 : state0222_0006.Tested ledger0222 ranks0222 :=
  saved0222_0006.completes state0222_0006 (by decide +kernel)

private def state0222_0007 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(4,1,10)],[0,2,5,6,7],641531904⟩

private theorem verified0222_0007 : state0222_0007.Tested ledger0222 ranks0222 :=
  by decide +kernel

private def state0222_0008 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,7)],[0,2,5,6,7],643497984⟩

private theorem verified0222_0008 : state0222_0008.Tested ledger0222 ranks0222 :=
  by decide +kernel

private def state0222_0009 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,9)],[0,2,5,6,7],643497984⟩

private theorem verified0222_0009 : state0222_0009.Tested ledger0222 ranks0222 :=
  by decide +kernel

private def state0222_0010 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,5)],[0,2,5,6,7],633667584⟩

private theorem verified0222_0010 : state0222_0010.Tested ledger0222 ranks0222 :=
  by decide +kernel

private def state0222_0011 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,6)],[0,2,5,6,7],637599744⟩

private theorem verified0222_0011 : state0222_0011.Tested ledger0222 ranks0222 :=
  by decide +kernel

private def state0222_0012 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],466747392⟩

private def saved0222_0012 : PriceSearch.Saved ledger0222 ranks0222 :=
  PriceSearch.Saved.insert state0222_0006 verified0222_0006 (
    PriceSearch.Saved.insert state0222_0007 verified0222_0007 (
    PriceSearch.Saved.insert state0222_0008 verified0222_0008 (
    PriceSearch.Saved.insert state0222_0009 verified0222_0009 (
    PriceSearch.Saved.insert state0222_0010 verified0222_0010 (
    PriceSearch.Saved.insert state0222_0011 verified0222_0011 (
    PriceSearch.Saved.empty ledger0222 ranks0222))))))

private theorem verified0222_0012 : state0222_0012.Tested ledger0222 ranks0222 :=
  saved0222_0012.completes state0222_0012 (by decide +kernel)

private def state0222_0013 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],427425792⟩

private theorem verified0222_0013 : state0222_0013.Tested ledger0222 ranks0222 :=
  by decide +kernel

private def state0222_0014 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,10)],[0,2,4,5,6,7],423985152⟩

private theorem verified0222_0014 : state0222_0014.Tested ledger0222 ranks0222 :=
  by decide +kernel

private def state0222_0015 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],416612352⟩

private theorem verified0222_0015 : state0222_0015.Tested ledger0222 ranks0222 :=
  by decide +kernel

private def state0222_0016 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],416612352⟩

private theorem verified0222_0016 : state0222_0016.Tested ledger0222 ranks0222 :=
  by decide +kernel

private def state0222_0017 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],403832832⟩

private theorem verified0222_0017 : state0222_0017.Tested ledger0222 ranks0222 :=
  by decide +kernel

private def state0222_0018 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],414646272⟩

private theorem verified0222_0018 : state0222_0018.Tested ledger0222 ranks0222 :=
  by decide +kernel

private def state0222_0019 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],416612352⟩

private theorem verified0222_0019 : state0222_0019.Tested ledger0222 ranks0222 :=
  by decide +kernel

private def state0222_0020 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],252444672⟩

private def saved0222_0020 : PriceSearch.Saved ledger0222 ranks0222 :=
  PriceSearch.Saved.insert state0222_0012 verified0222_0012 (
    PriceSearch.Saved.insert state0222_0013 verified0222_0013 (
    PriceSearch.Saved.insert state0222_0014 verified0222_0014 (
    PriceSearch.Saved.insert state0222_0015 verified0222_0015 (
    PriceSearch.Saved.insert state0222_0016 verified0222_0016 (
    PriceSearch.Saved.insert state0222_0017 verified0222_0017 (
    PriceSearch.Saved.insert state0222_0018 verified0222_0018 (
    PriceSearch.Saved.insert state0222_0019 verified0222_0019 (
    PriceSearch.Saved.empty ledger0222 ranks0222))))))))

private theorem verified0222_0020 : state0222_0020.Tested ledger0222 ranks0222 :=
  saved0222_0020.completes state0222_0020 (by decide +kernel)

private def state0222_0021 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,5)],[0,1,2,4,5,6,7],209190912⟩

private theorem verified0222_0021 : state0222_0021.Tested ledger0222 ranks0222 :=
  by decide +kernel

private def state0222_0022 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,4)],[0,1,2,4,5,6,7],202309632⟩

private theorem verified0222_0022 : state0222_0022.Tested ledger0222 ranks0222 :=
  by decide +kernel

private def state0222_0023 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],194445312⟩

private theorem verified0222_0023 : state0222_0023.Tested ledger0222 ranks0222 :=
  by decide +kernel

private def state0222_0024 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,2)],[0,1,2,4,5,6,7],193462272⟩

private theorem verified0222_0024 : state0222_0024.Tested ledger0222 ranks0222 :=
  by decide +kernel

private def state0222_0025 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,7)],[0,1,2,4,5,6,7],188547072⟩

private theorem verified0222_0025 : state0222_0025.Tested ledger0222 ranks0222 :=
  by decide +kernel

private def state0222_0026 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],188547072⟩

private theorem verified0222_0026 : state0222_0026.Tested ledger0222 ranks0222 :=
  by decide +kernel

private def state0222_0027 : PriceSearch.SearchPosition := ledger0222.rootPosition

private def saved0222_0027 : PriceSearch.Saved ledger0222 ranks0222 :=
  PriceSearch.Saved.insert state0222_0020 verified0222_0020 (
    PriceSearch.Saved.insert state0222_0021 verified0222_0021 (
    PriceSearch.Saved.insert state0222_0022 verified0222_0022 (
    PriceSearch.Saved.insert state0222_0023 verified0222_0023 (
    PriceSearch.Saved.insert state0222_0024 verified0222_0024 (
    PriceSearch.Saved.insert state0222_0025 verified0222_0025 (
    PriceSearch.Saved.insert state0222_0026 verified0222_0026 (
    PriceSearch.Saved.empty ledger0222 ranks0222)))))))

private theorem verified0222_0027 : state0222_0027.Tested ledger0222 ranks0222 :=
  saved0222_0027.completes state0222_0027 (by decide +kernel)

theorem covered0222 : ledger0222.Certificate :=
  ledger0222.certificate_search ranks0222 checkedHeader0222 verified0222_0027

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0219_0000 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(7,0,3),(1,0,2),(5,0,4),(6,1,4),(4,1,3),(2,1,2)],[0],1585446912⟩

theorem verified0219_0000 : state0219_0000.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0001 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(7,0,3),(1,0,2),(5,0,4),(6,1,4),(4,1,3),(2,1,9)],[0],1545142272⟩

theorem verified0219_0001 : state0219_0001.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0002 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(7,0,3),(1,0,2),(5,0,4),(6,1,4),(4,1,3),(2,1,5)],[0],1544159232⟩

theorem verified0219_0002 : state0219_0002.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0003 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(7,0,3),(1,0,2),(5,0,4),(6,1,4),(4,1,3),(2,1,7)],[0],1540227072⟩

theorem verified0219_0003 : state0219_0003.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0004 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(7,0,3),(1,0,2),(5,0,4),(6,1,4),(4,1,3)],[0,2],1394737152⟩

private def saved0219_0004 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0000 verified0219_0000 (
    PriceSearch.Saved.insert state0219_0001 verified0219_0001 (
    PriceSearch.Saved.insert state0219_0002 verified0219_0002 (
    PriceSearch.Saved.insert state0219_0003 verified0219_0003 (
    PriceSearch.Saved.empty ledger0219 ranks0219))))

theorem verified0219_0004 : state0219_0004.Tested ledger0219 ranks0219 :=
  saved0219_0004.completes state0219_0004 (by decide +kernel)

def state0219_0005 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(7,0,3),(1,0,2),(5,0,4),(6,1,4),(4,1,9)],[0,2],1331822592⟩

theorem verified0219_0005 : state0219_0005.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0006 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(7,0,3),(1,0,2),(5,0,4),(6,1,4),(4,1,7)],[0,2],1331822592⟩

theorem verified0219_0006 : state0219_0006.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0007 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(7,0,3),(1,0,2),(5,0,4),(6,1,4),(4,1,8)],[0,2],1331822592⟩

theorem verified0219_0007 : state0219_0007.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0008 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(7,0,3),(1,0,2),(5,0,4),(6,1,4),(4,1,6)],[0,2],1333788672⟩

theorem verified0219_0008 : state0219_0008.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0009 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(7,0,3),(1,0,2),(5,0,4),(6,1,4),(4,1,5)],[0,2],1327890432⟩

theorem verified0219_0009 : state0219_0009.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0010 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(7,0,3),(1,0,2),(5,0,4),(6,1,4)],[0,2,4],1174536192⟩

private def saved0219_0010 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0004 verified0219_0004 (
    PriceSearch.Saved.insert state0219_0005 verified0219_0005 (
    PriceSearch.Saved.insert state0219_0006 verified0219_0006 (
    PriceSearch.Saved.insert state0219_0007 verified0219_0007 (
    PriceSearch.Saved.insert state0219_0008 verified0219_0008 (
    PriceSearch.Saved.insert state0219_0009 verified0219_0009 (
    PriceSearch.Saved.empty ledger0219 ranks0219))))))

theorem verified0219_0010 : state0219_0010.Tested ledger0219 ranks0219 :=
  saved0219_0010.completes state0219_0010 (by decide +kernel)

def state0219_0011 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(7,0,3),(1,0,2),(5,0,4),(6,1,9)],[0,2,4],1106706432⟩

theorem verified0219_0011 : state0219_0011.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0012 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(7,0,3),(1,0,2),(5,0,4),(6,1,7)],[0,2,4],1105723392⟩

theorem verified0219_0012 : state0219_0012.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0013 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(7,0,3),(1,0,2),(5,0,4),(6,1,8)],[0,2,4],1105723392⟩

theorem verified0219_0013 : state0219_0013.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0014 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(7,0,3),(1,0,2),(5,0,4),(6,1,6)],[0,2,4],1113587712⟩

theorem verified0219_0014 : state0219_0014.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0015 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(7,0,3),(1,0,2),(5,0,4),(6,1,5)],[0,2,4],1101791232⟩

theorem verified0219_0015 : state0219_0015.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0016 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(7,0,3),(1,0,2),(5,0,4),(6,1,2)],[0,2,4],1097859072⟩

theorem verified0219_0016 : state0219_0016.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0017 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(7,0,3),(1,0,2),(5,0,4),(6,1,3)],[0,2,4],1099825152⟩

theorem verified0219_0017 : state0219_0017.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0018 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(7,0,3),(1,0,2),(5,0,6),(2,1,2)],[0,4,6],1139146752⟩

theorem verified0219_0018 : state0219_0018.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0019 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(7,0,3),(1,0,2),(5,0,9),(4,1,3),(6,1,4)],[0,2],1333788672⟩

theorem verified0219_0019 : state0219_0019.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0020 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(7,0,3),(1,0,2),(5,0,9),(4,1,3)],[0,2,6],1136197632⟩

private def saved0219_0020 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0019 verified0219_0019 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0020 : state0219_0020.Tested ledger0219 ranks0219 :=
  saved0219_0020.completes state0219_0020 (by decide +kernel)

def state0219_0021 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(7,0,3),(1,0,2),(5,0,7)],[0,2,4,6],903217152⟩

theorem verified0219_0021 : state0219_0021.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0022 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(7,0,3),(1,0,2),(5,0,8)],[0,2,4,6],903217152⟩

theorem verified0219_0022 : state0219_0022.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0023 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(7,0,3),(1,0,2),(5,0,4)],[0,2,4,6],954335232⟩

private def saved0219_0023 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0010 verified0219_0010 (
    PriceSearch.Saved.insert state0219_0011 verified0219_0011 (
    PriceSearch.Saved.insert state0219_0012 verified0219_0012 (
    PriceSearch.Saved.insert state0219_0013 verified0219_0013 (
    PriceSearch.Saved.insert state0219_0014 verified0219_0014 (
    PriceSearch.Saved.insert state0219_0015 verified0219_0015 (
    PriceSearch.Saved.insert state0219_0016 verified0219_0016 (
    PriceSearch.Saved.insert state0219_0017 verified0219_0017 (
    PriceSearch.Saved.empty ledger0219 ranks0219))))))))

theorem verified0219_0023 : state0219_0023.Tested ledger0219 ranks0219 :=
  saved0219_0023.completes state0219_0023 (by decide +kernel)

def state0219_0024 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(7,0,3),(1,0,2),(5,0,5)],[0,2,4,6],895352832⟩

theorem verified0219_0024 : state0219_0024.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0025 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(7,0,3),(1,0,2),(5,0,3)],[0,2,4,6],889454592⟩

theorem verified0219_0025 : state0219_0025.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0026 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(7,0,3),(1,0,2),(5,0,2)],[0,2,4,6],887488512⟩

theorem verified0219_0026 : state0219_0026.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0027 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(7,0,3),(1,0,2),(5,0,1)],[0,2,4,6],899284992⟩

theorem verified0219_0027 : state0219_0027.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0028 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(7,0,3),(1,0,2),(5,0,9)],[0,2,4,6],906166272⟩

private def saved0219_0028 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0020 verified0219_0020 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0028 : state0219_0028.Tested ledger0219 ranks0219 :=
  saved0219_0028.completes state0219_0028 (by decide +kernel)

def state0219_0029 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(7,0,3),(1,0,2),(5,0,6)],[0,2,4,6],907149312⟩

private def saved0219_0029 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0018 verified0219_0018 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0029 : state0219_0029.Tested ledger0219 ranks0219 :=
  saved0219_0029.completes state0219_0029 (by decide +kernel)

def state0219_0030 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(7,0,3),(1,0,2),(5,9,4)],[0,2,4,6],848166912⟩

theorem verified0219_0030 : state0219_0030.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0031 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(7,0,3),(1,0,2),(5,3,4)],[0,2,4,6],846200832⟩

theorem verified0219_0031 : state0219_0031.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0032 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(7,0,3),(1,0,9),(6,1,4),(4,1,3),(5,0,4),(2,1,2)],[0],1545142272⟩

theorem verified0219_0032 : state0219_0032.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0033 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(7,0,3),(1,0,9),(6,1,4),(4,1,3),(5,0,4)],[0,2],1368195072⟩

private def saved0219_0033 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0032 verified0219_0032 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0033 : state0219_0033.Tested ledger0219 ranks0219 :=
  saved0219_0033.completes state0219_0033 (by decide +kernel)

def state0219_0034 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(7,0,3),(1,0,9),(6,1,4),(4,1,3)],[0,2,5],1138163712⟩

private def saved0219_0034 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0033 verified0219_0033 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0034 : state0219_0034.Tested ledger0219 ranks0219 :=
  saved0219_0034.completes state0219_0034 (by decide +kernel)

def state0219_0035 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(7,0,3),(1,0,9),(6,1,4)],[0,2,4,5],901251072⟩

private def saved0219_0035 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0034 verified0219_0034 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0035 : state0219_0035.Tested ledger0219 ranks0219 :=
  saved0219_0035.completes state0219_0035 (by decide +kernel)

def state0219_0036 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(7,0,3),(1,0,9),(6,1,10)],[0,2,4,5],845709312⟩

theorem verified0219_0036 : state0219_0036.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0037 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(7,0,3),(1,0,9),(6,1,6)],[0,2,4,5],848166912⟩

theorem verified0219_0037 : state0219_0037.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0038 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(7,0,3),(1,0,3),(2,1,2)],[0,4,5,6],885522432⟩

theorem verified0219_0038 : state0219_0038.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0039 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(7,0,3),(1,0,4),(6,1,4)],[0,2,4,5],893386752⟩

theorem verified0219_0039 : state0219_0039.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0040 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(7,0,3),(1,0,7),(6,1,4),(4,1,3)],[0,2,5],1133248512⟩

theorem verified0219_0040 : state0219_0040.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0041 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(7,0,3),(1,0,7),(6,1,4)],[0,2,4,5],895352832⟩

private def saved0219_0041 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0040 verified0219_0040 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0041 : state0219_0041.Tested ledger0219 ranks0219 :=
  saved0219_0041.completes state0219_0041 (by decide +kernel)

def state0219_0042 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(7,0,3),(1,0,8),(6,1,4),(4,1,3)],[0,2,5],1133248512⟩

theorem verified0219_0042 : state0219_0042.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0043 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(7,0,3),(1,0,8),(6,1,4)],[0,2,4,5],895352832⟩

private def saved0219_0043 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0042 verified0219_0042 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0043 : state0219_0043.Tested ledger0219 ranks0219 :=
  saved0219_0043.completes state0219_0043 (by decide +kernel)

def state0219_0044 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(7,0,3),(1,0,5),(6,1,4),(4,1,3),(5,0,4)],[0,2],1373896704⟩

theorem verified0219_0044 : state0219_0044.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0045 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(7,0,3),(1,0,5),(6,1,4)],[0,2,4,5],897318912⟩

private def saved0219_0045 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0044 verified0219_0044 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0045 : state0219_0045.Tested ledger0219 ranks0219 :=
  saved0219_0045.completes state0219_0045 (by decide +kernel)

def state0219_0046 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(7,0,3),(1,0,6),(4,1,3),(6,1,4)],[0,2,5],1127350272⟩

theorem verified0219_0046 : state0219_0046.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0047 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(7,0,3),(1,0,6),(4,1,3)],[0,2,5,6],909115392⟩

private def saved0219_0047 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0046 verified0219_0046 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0047 : state0219_0047.Tested ledger0219 ranks0219 :=
  saved0219_0047.completes state0219_0047 (by decide +kernel)

def state0219_0048 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,3),(1,0,2)],[0,2,4,5,6],734134272⟩

private def saved0219_0048 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0021 verified0219_0021 (
    PriceSearch.Saved.insert state0219_0022 verified0219_0022 (
    PriceSearch.Saved.insert state0219_0023 verified0219_0023 (
    PriceSearch.Saved.insert state0219_0024 verified0219_0024 (
    PriceSearch.Saved.insert state0219_0025 verified0219_0025 (
    PriceSearch.Saved.insert state0219_0026 verified0219_0026 (
    PriceSearch.Saved.insert state0219_0027 verified0219_0027 (
    PriceSearch.Saved.insert state0219_0028 verified0219_0028 (
    PriceSearch.Saved.insert state0219_0029 verified0219_0029 (
    PriceSearch.Saved.insert state0219_0030 verified0219_0030 (
    PriceSearch.Saved.insert state0219_0031 verified0219_0031 (
    PriceSearch.Saved.empty ledger0219 ranks0219)))))))))))

theorem verified0219_0048 : state0219_0048.Tested ledger0219 ranks0219 :=
  saved0219_0048.completes state0219_0048 (by decide +kernel)

def state0219_0049 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(7,0,3),(1,0,9)],[0,2,4,5,6],681050112⟩

private def saved0219_0049 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0035 verified0219_0035 (
    PriceSearch.Saved.insert state0219_0036 verified0219_0036 (
    PriceSearch.Saved.insert state0219_0037 verified0219_0037 (
    PriceSearch.Saved.empty ledger0219 ranks0219)))

theorem verified0219_0049 : state0219_0049.Tested ledger0219 ranks0219 :=
  saved0219_0049.completes state0219_0049 (by decide +kernel)

def state0219_0050 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,3),(1,0,3)],[0,2,4,5,6],673185792⟩

private def saved0219_0050 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0038 verified0219_0038 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0050 : state0219_0050.Tested ledger0219 ranks0219 :=
  saved0219_0050.completes state0219_0050 (by decide +kernel)

def state0219_0051 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,3),(1,0,5)],[0,2,4,5,6],675151872⟩

private def saved0219_0051 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0045 verified0219_0045 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0051 : state0219_0051.Tested ledger0219 ranks0219 :=
  saved0219_0051.completes state0219_0051 (by decide +kernel)

def state0219_0052 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,3),(1,0,7)],[0,2,4,5,6],675151872⟩

private def saved0219_0052 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0041 verified0219_0041 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0052 : state0219_0052.Tested ledger0219 ranks0219 :=
  saved0219_0052.completes state0219_0052 (by decide +kernel)

def state0219_0053 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,3),(1,0,8)],[0,2,4,5,6],675151872⟩

private def saved0219_0053 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0043 verified0219_0043 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0053 : state0219_0053.Tested ledger0219 ranks0219 :=
  saved0219_0053.completes state0219_0053 (by decide +kernel)

def state0219_0054 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,3),(1,0,4)],[0,2,4,5,6],675151872⟩

private def saved0219_0054 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0039 verified0219_0039 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0054 : state0219_0054.Tested ledger0219 ranks0219 :=
  saved0219_0054.completes state0219_0054 (by decide +kernel)

def state0219_0055 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,3),(1,0,6)],[0,2,4,5,6],671219712⟩

private def saved0219_0055 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0047 verified0219_0047 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0055 : state0219_0055.Tested ledger0219 ranks0219 :=
  saved0219_0055.completes state0219_0055 (by decide +kernel)

def state0219_0056 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,3),(1,0,1)],[0,2,4,5,6],669253632⟩

theorem verified0219_0056 : state0219_0056.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0057 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(7,0,3),(1,9,2)],[0,2,4,5,6],633864192⟩

theorem verified0219_0057 : state0219_0057.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0058 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,3),(1,4,2)],[0,2,4,5,6],622067712⟩

theorem verified0219_0058 : state0219_0058.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0059 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,3),(1,5,2)],[0,2,4,5,6],629932032⟩

theorem verified0219_0059 : state0219_0059.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0060 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,3),(1,7,2)],[0,2,4,5,6],627965952⟩

theorem verified0219_0060 : state0219_0060.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0061 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,3),(1,8,2)],[0,2,4,5,6],627965952⟩

theorem verified0219_0061 : state0219_0061.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0062 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,3),(1,3,2)],[0,2,4,5,6],625999872⟩

theorem verified0219_0062 : state0219_0062.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0063 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,3),(1,6,2)],[0,2,4,5,6],618135552⟩

theorem verified0219_0063 : state0219_0063.Tested ledger0219 ranks0219 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0219_0064 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,3),(1,1,2)],[0,2,4,5,6],608305152⟩

theorem verified0219_0064 : state0219_0064.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0065 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(7,0,7),(6,1,4),(2,1,2)],[0,1,4,5],903217152⟩

theorem verified0219_0065 : state0219_0065.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0066 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,7),(6,1,4)],[0,1,2,4,5],679084032⟩

private def saved0219_0066 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0065 verified0219_0065 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0066 : state0219_0066.Tested ledger0219 ranks0219 :=
  saved0219_0066.completes state0219_0066 (by decide +kernel)

def state0219_0067 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,7),(6,1,6)],[0,1,2,4,5],633864192⟩

theorem verified0219_0067 : state0219_0067.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0068 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(7,0,8),(6,1,4),(2,1,2)],[0,1,4,5],903217152⟩

theorem verified0219_0068 : state0219_0068.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0069 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,8),(6,1,4)],[0,1,2,4,5],679084032⟩

private def saved0219_0069 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0068 verified0219_0068 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0069 : state0219_0069.Tested ledger0219 ranks0219 :=
  saved0219_0069.completes state0219_0069 (by decide +kernel)

def state0219_0070 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,8),(6,1,6)],[0,1,2,4,5],633864192⟩

theorem verified0219_0070 : state0219_0070.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0071 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(7,0,9),(6,1,4),(4,1,3)],[0,1,2,5],900268032⟩

theorem verified0219_0071 : state0219_0071.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0072 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(7,0,9),(6,1,4),(4,1,9)],[0,1,2,5],875692032⟩

theorem verified0219_0072 : state0219_0072.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0073 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(7,0,9),(6,1,4),(4,1,10)],[0,1,2,5],849149952⟩

theorem verified0219_0073 : state0219_0073.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0074 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(7,0,9),(6,1,4)],[0,1,2,4,5],681050112⟩

private def saved0219_0074 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0071 verified0219_0071 (
    PriceSearch.Saved.insert state0219_0072 verified0219_0072 (
    PriceSearch.Saved.insert state0219_0073 verified0219_0073 (
    PriceSearch.Saved.empty ledger0219 ranks0219)))

theorem verified0219_0074 : state0219_0074.Tested ledger0219 ranks0219 :=
  saved0219_0074.completes state0219_0074 (by decide +kernel)

def state0219_0075 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(7,0,9),(6,1,6)],[0,1,2,4,5],632881152⟩

theorem verified0219_0075 : state0219_0075.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0076 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(7,0,9),(6,1,10)],[0,1,2,4,5],627965952⟩

theorem verified0219_0076 : state0219_0076.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0077 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(7,0,9),(6,1,9)],[0,1,2,4,5],616169472⟩

theorem verified0219_0077 : state0219_0077.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0078 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(7,0,4),(6,1,4),(4,1,3)],[0,1,2,5],895352832⟩

theorem verified0219_0078 : state0219_0078.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0079 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,4),(6,1,4)],[0,1,2,4,5],671219712⟩

private def saved0219_0079 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0078 verified0219_0078 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0079 : state0219_0079.Tested ledger0219 ranks0219 :=
  saved0219_0079.completes state0219_0079 (by decide +kernel)

def state0219_0080 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,4),(6,1,6)],[0,1,2,4,5],637796352⟩

theorem verified0219_0080 : state0219_0080.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0081 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,1),(6,1,4)],[0,1,2,4,5],669253632⟩

theorem verified0219_0081 : state0219_0081.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0082 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,2),(4,1,3)],[0,1,2,5,6],671219712⟩

theorem verified0219_0082 : state0219_0082.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0083 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,2),(4,1,2)],[0,1,2,5,6],642514944⟩

theorem verified0219_0083 : state0219_0083.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0084 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(7,0,6),(6,1,4),(4,1,3)],[0,1,2,5],897318912⟩

theorem verified0219_0084 : state0219_0084.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0085 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,6),(6,1,4)],[0,1,2,4,5],675151872⟩

private def saved0219_0085 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0084 verified0219_0084 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0085 : state0219_0085.Tested ledger0219 ranks0219 :=
  saved0219_0085.completes state0219_0085 (by decide +kernel)

def state0219_0086 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(7,0,5),(6,1,4),(4,1,3)],[0,1,2,5],891420672⟩

theorem verified0219_0086 : state0219_0086.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0087 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(7,0,5),(6,1,4)],[0,1,2,4,5],671219712⟩

private def saved0219_0087 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0086 verified0219_0086 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0087 : state0219_0087.Tested ledger0219 ranks0219 :=
  saved0219_0087.completes state0219_0087 (by decide +kernel)

def state0219_0088 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,0,3)],[0,1,2,4,5,6],506068992⟩

private def saved0219_0088 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0048 verified0219_0048 (
    PriceSearch.Saved.insert state0219_0049 verified0219_0049 (
    PriceSearch.Saved.insert state0219_0050 verified0219_0050 (
    PriceSearch.Saved.insert state0219_0051 verified0219_0051 (
    PriceSearch.Saved.insert state0219_0052 verified0219_0052 (
    PriceSearch.Saved.insert state0219_0053 verified0219_0053 (
    PriceSearch.Saved.insert state0219_0054 verified0219_0054 (
    PriceSearch.Saved.insert state0219_0055 verified0219_0055 (
    PriceSearch.Saved.insert state0219_0056 verified0219_0056 (
    PriceSearch.Saved.insert state0219_0057 verified0219_0057 (
    PriceSearch.Saved.insert state0219_0058 verified0219_0058 (
    PriceSearch.Saved.insert state0219_0059 verified0219_0059 (
    PriceSearch.Saved.insert state0219_0060 verified0219_0060 (
    PriceSearch.Saved.insert state0219_0061 verified0219_0061 (
    PriceSearch.Saved.insert state0219_0062 verified0219_0062 (
    PriceSearch.Saved.insert state0219_0063 verified0219_0063 (
    PriceSearch.Saved.insert state0219_0064 verified0219_0064 (
    PriceSearch.Saved.empty ledger0219 ranks0219)))))))))))))))))

theorem verified0219_0088 : state0219_0088.Tested ledger0219 ranks0219 :=
  saved0219_0088.completes state0219_0088 (by decide +kernel)

def state0219_0089 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(7,0,9)],[0,1,2,4,5,6],453967872⟩

private def saved0219_0089 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0074 verified0219_0074 (
    PriceSearch.Saved.insert state0219_0075 verified0219_0075 (
    PriceSearch.Saved.insert state0219_0076 verified0219_0076 (
    PriceSearch.Saved.insert state0219_0077 verified0219_0077 (
    PriceSearch.Saved.empty ledger0219 ranks0219))))

theorem verified0219_0089 : state0219_0089.Tested ledger0219 ranks0219 :=
  saved0219_0089.completes state0219_0089 (by decide +kernel)

def state0219_0090 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,0,7)],[0,1,2,4,5,6],454950912⟩

private def saved0219_0090 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0066 verified0219_0066 (
    PriceSearch.Saved.insert state0219_0067 verified0219_0067 (
    PriceSearch.Saved.empty ledger0219 ranks0219))

theorem verified0219_0090 : state0219_0090.Tested ledger0219 ranks0219 :=
  saved0219_0090.completes state0219_0090 (by decide +kernel)

def state0219_0091 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,0,8)],[0,1,2,4,5,6],454950912⟩

private def saved0219_0091 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0069 verified0219_0069 (
    PriceSearch.Saved.insert state0219_0070 verified0219_0070 (
    PriceSearch.Saved.empty ledger0219 ranks0219))

theorem verified0219_0091 : state0219_0091.Tested ledger0219 ranks0219 :=
  saved0219_0091.completes state0219_0091 (by decide +kernel)

def state0219_0092 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,0,4)],[0,1,2,4,5,6],452984832⟩

private def saved0219_0092 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0079 verified0219_0079 (
    PriceSearch.Saved.insert state0219_0080 verified0219_0080 (
    PriceSearch.Saved.empty ledger0219 ranks0219))

theorem verified0219_0092 : state0219_0092.Tested ledger0219 ranks0219 :=
  saved0219_0092.completes state0219_0092 (by decide +kernel)

def state0219_0093 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,0,2)],[0,1,2,4,5,6],447086592⟩

private def saved0219_0093 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0082 verified0219_0082 (
    PriceSearch.Saved.insert state0219_0083 verified0219_0083 (
    PriceSearch.Saved.empty ledger0219 ranks0219))

theorem verified0219_0093 : state0219_0093.Tested ledger0219 ranks0219 :=
  saved0219_0093.completes state0219_0093 (by decide +kernel)

def state0219_0094 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,0,5)],[0,1,2,4,5,6],445120512⟩

private def saved0219_0094 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0087 verified0219_0087 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0094 : state0219_0094.Tested ledger0219 ranks0219 :=
  saved0219_0094.completes state0219_0094 (by decide +kernel)

def state0219_0095 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,0,6)],[0,1,2,4,5,6],445120512⟩

private def saved0219_0095 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0085 verified0219_0085 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0095 : state0219_0095.Tested ledger0219 ranks0219 :=
  saved0219_0095.completes state0219_0095 (by decide +kernel)

def state0219_0096 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,0,1)],[0,1,2,4,5,6],433324032⟩

private def saved0219_0096 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0081 verified0219_0081 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0096 : state0219_0096.Tested ledger0219 ranks0219 :=
  saved0219_0096.completes state0219_0096 (by decide +kernel)

def state0219_0097 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(7,9,3)],[0,1,2,4,5,6],395968512⟩

theorem verified0219_0097 : state0219_0097.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0098 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,4,3)],[0,1,2,4,5,6],394002432⟩

theorem verified0219_0098 : state0219_0098.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0099 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,6,3)],[0,1,2,4,5,6],394002432⟩

theorem verified0219_0099 : state0219_0099.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0100 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,1,3)],[0,1,2,4,5,6],380239872⟩

theorem verified0219_0100 : state0219_0100.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0101 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,2,3)],[0,1,2,4,5,6],384172032⟩

theorem verified0219_0101 : state0219_0101.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0102 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,5,3)],[0,1,2,4,5,6],390070272⟩

theorem verified0219_0102 : state0219_0102.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0103 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,7,3)],[0,1,2,4,5,6],382205952⟩

theorem verified0219_0103 : state0219_0103.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0104 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,8,3)],[0,1,2,4,5,6],382205952⟩

theorem verified0219_0104 : state0219_0104.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0105 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,5,1)],[0,1,2,4,5,6],346816512⟩

theorem verified0219_0105 : state0219_0105.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0106 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(7,9,1)],[0,1,2,4,5,6],342884352⟩

theorem verified0219_0106 : state0219_0106.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0107 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(7,9,7)],[0,1,2,4,5,6],342884352⟩

theorem verified0219_0107 : state0219_0107.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0108 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(7,9,8)],[0,1,2,4,5,6],342884352⟩

theorem verified0219_0108 : state0219_0108.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0109 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(7,9,2)],[0,1,2,4,5,6],340918272⟩

theorem verified0219_0109 : state0219_0109.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0110 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,4,7)],[0,1,2,4,5,6],340918272⟩

theorem verified0219_0110 : state0219_0110.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0111 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,4,8)],[0,1,2,4,5,6],340918272⟩

theorem verified0219_0111 : state0219_0111.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0112 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,5,7)],[0,1,2,4,5,6],342884352⟩

theorem verified0219_0112 : state0219_0112.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0113 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,5,8)],[0,1,2,4,5,6],342884352⟩

theorem verified0219_0113 : state0219_0113.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0114 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,6,7)],[0,1,2,4,5,6],338952192⟩

theorem verified0219_0114 : state0219_0114.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0115 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,6,8)],[0,1,2,4,5,6],338952192⟩

theorem verified0219_0115 : state0219_0115.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0116 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,4,1)],[0,1,2,4,5,6],340918272⟩

theorem verified0219_0116 : state0219_0116.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0117 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(7,4,2)],[0,1,2,4,5,6],340918272⟩

theorem verified0219_0117 : state0219_0117.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0118 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(7,9,10)],[0,1,2,4,5,6],335511552⟩

theorem verified0219_0118 : state0219_0118.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0119 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(7,4,9)],[0,1,2,4,5,6],335020032⟩

theorem verified0219_0119 : state0219_0119.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0120 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(7,9,5)],[0,1,2,4,5,6],335020032⟩

theorem verified0219_0120 : state0219_0120.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0121 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(7,9,4)],[0,1,2,4,5,6],336003072⟩

theorem verified0219_0121 : state0219_0121.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0122 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(7,9,6)],[0,1,2,4,5,6],336003072⟩

theorem verified0219_0122 : state0219_0122.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0123 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(7,6,9)],[0,1,2,4,5,6],335020032⟩

theorem verified0219_0123 : state0219_0123.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0124 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(7,5,9)],[0,1,2,4,5,6],336003072⟩

theorem verified0219_0124 : state0219_0124.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0125 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(7,1,9)],[0,1,2,4,5,6],328138752⟩

theorem verified0219_0125 : state0219_0125.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0126 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(7,2,9)],[0,1,2,4,5,6],330104832⟩

theorem verified0219_0126 : state0219_0126.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0127 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(7,7,9)],[0,1,2,4,5,6],328138752⟩

theorem verified0219_0127 : state0219_0127.Tested ledger0219 ranks0219 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0219_0128 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(7,8,9)],[0,1,2,4,5,6],328138752⟩

theorem verified0219_0128 : state0219_0128.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0129 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(4,1,3)],[0,1,2,5,6,7],409731072⟩

theorem verified0219_0129 : state0219_0129.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0130 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(7,0,3)],[0,1,2,4,5,6],419561472⟩

theorem verified0219_0130 : state0219_0130.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0131 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(7,0,3)],[0,1,2,4,5,6],413663232⟩

theorem verified0219_0131 : state0219_0131.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0132 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(7,0,3)],[0,1,2,4,5,6],405798912⟩

theorem verified0219_0132 : state0219_0132.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0133 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],272105472⟩

private def saved0219_0133 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0088 verified0219_0088 (
    PriceSearch.Saved.insert state0219_0089 verified0219_0089 (
    PriceSearch.Saved.insert state0219_0090 verified0219_0090 (
    PriceSearch.Saved.insert state0219_0091 verified0219_0091 (
    PriceSearch.Saved.insert state0219_0092 verified0219_0092 (
    PriceSearch.Saved.insert state0219_0093 verified0219_0093 (
    PriceSearch.Saved.insert state0219_0094 verified0219_0094 (
    PriceSearch.Saved.insert state0219_0095 verified0219_0095 (
    PriceSearch.Saved.insert state0219_0096 verified0219_0096 (
    PriceSearch.Saved.insert state0219_0097 verified0219_0097 (
    PriceSearch.Saved.insert state0219_0098 verified0219_0098 (
    PriceSearch.Saved.insert state0219_0099 verified0219_0099 (
    PriceSearch.Saved.insert state0219_0100 verified0219_0100 (
    PriceSearch.Saved.insert state0219_0101 verified0219_0101 (
    PriceSearch.Saved.insert state0219_0102 verified0219_0102 (
    PriceSearch.Saved.insert state0219_0103 verified0219_0103 (
    PriceSearch.Saved.insert state0219_0104 verified0219_0104 (
    PriceSearch.Saved.insert state0219_0105 verified0219_0105 (
    PriceSearch.Saved.insert state0219_0106 verified0219_0106 (
    PriceSearch.Saved.insert state0219_0107 verified0219_0107 (
    PriceSearch.Saved.insert state0219_0108 verified0219_0108 (
    PriceSearch.Saved.insert state0219_0109 verified0219_0109 (
    PriceSearch.Saved.insert state0219_0110 verified0219_0110 (
    PriceSearch.Saved.insert state0219_0111 verified0219_0111 (
    PriceSearch.Saved.insert state0219_0112 verified0219_0112 (
    PriceSearch.Saved.insert state0219_0113 verified0219_0113 (
    PriceSearch.Saved.insert state0219_0114 verified0219_0114 (
    PriceSearch.Saved.insert state0219_0115 verified0219_0115 (
    PriceSearch.Saved.insert state0219_0116 verified0219_0116 (
    PriceSearch.Saved.insert state0219_0117 verified0219_0117 (
    PriceSearch.Saved.insert state0219_0118 verified0219_0118 (
    PriceSearch.Saved.insert state0219_0119 verified0219_0119 (
    PriceSearch.Saved.insert state0219_0120 verified0219_0120 (
    PriceSearch.Saved.insert state0219_0121 verified0219_0121 (
    PriceSearch.Saved.insert state0219_0122 verified0219_0122 (
    PriceSearch.Saved.insert state0219_0123 verified0219_0123 (
    PriceSearch.Saved.insert state0219_0124 verified0219_0124 (
    PriceSearch.Saved.insert state0219_0125 verified0219_0125 (
    PriceSearch.Saved.insert state0219_0126 verified0219_0126 (
    PriceSearch.Saved.insert state0219_0127 verified0219_0127 (
    PriceSearch.Saved.insert state0219_0128 verified0219_0128 (
    PriceSearch.Saved.empty ledger0219 ranks0219)))))))))))))))))))))))))))))))))))))))))

theorem verified0219_0133 : state0219_0133.Tested ledger0219 ranks0219 :=
  saved0219_0133.completes state0219_0133 (by decide +kernel)

def state0219_0134 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,5)],[0,1,2,4,5,6,7],205258752⟩

private def saved0219_0134 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0129 verified0219_0129 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0134 : state0219_0134.Tested ledger0219 ranks0219 :=
  saved0219_0134.completes state0219_0134 (by decide +kernel)

def state0219_0135 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,2)],[0,1,2,4,5,6,7],193462272⟩

private def saved0219_0135 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0131 verified0219_0131 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0135 : state0219_0135.Tested ledger0219 ranks0219 :=
  saved0219_0135.completes state0219_0135 (by decide +kernel)

def state0219_0136 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,4)],[0,1,2,4,5,6,7],199360512⟩

private def saved0219_0136 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0130 verified0219_0130 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0136 : state0219_0136.Tested ledger0219 ranks0219 :=
  saved0219_0136.completes state0219_0136 (by decide +kernel)

def state0219_0137 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],193462272⟩

private def saved0219_0137 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0132 verified0219_0132 (
    PriceSearch.Saved.empty ledger0219 ranks0219)

theorem verified0219_0137 : state0219_0137.Tested ledger0219 ranks0219 :=
  saved0219_0137.completes state0219_0137 (by decide +kernel)

def state0219_0138 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,3)],[0,1,2,4,5,6,7],199360512⟩

theorem verified0219_0138 : state0219_0138.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0139 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,7)],[0,1,2,4,5,6,7],189530112⟩

theorem verified0219_0139 : state0219_0139.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0140 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,8)],[0,1,2,4,5,6,7],189530112⟩

theorem verified0219_0140 : state0219_0140.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0141 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,6)],[0,1,2,4,5,6,7],181665792⟩

theorem verified0219_0141 : state0219_0141.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0142 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,1)],[0,1,2,4,5,6,7],158072832⟩

theorem verified0219_0142 : state0219_0142.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0143 : PriceSearch.SearchPosition := ⟨7,9,[(3,7,1)],[0,1,2,4,5,6,7],154140672⟩

theorem verified0219_0143 : state0219_0143.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0144 : PriceSearch.SearchPosition := ⟨7,9,[(3,8,1)],[0,1,2,4,5,6,7],154140672⟩

theorem verified0219_0144 : state0219_0144.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0145 : PriceSearch.SearchPosition := ⟨7,9,[(3,4,1)],[0,1,2,4,5,6,7],158072832⟩

theorem verified0219_0145 : state0219_0145.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0146 : PriceSearch.SearchPosition := ⟨7,9,[(3,3,1)],[0,1,2,4,5,6,7],158072832⟩

theorem verified0219_0146 : state0219_0146.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0147 : PriceSearch.SearchPosition := ⟨7,9,[(3,6,1)],[0,1,2,4,5,6,7],146276352⟩

theorem verified0219_0147 : state0219_0147.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0148 : PriceSearch.SearchPosition := ⟨7,9,[(3,2,1)],[0,1,2,4,5,6,7],146276352⟩

theorem verified0219_0148 : state0219_0148.Tested ledger0219 ranks0219 :=
  by decide +kernel

def state0219_0149 : PriceSearch.SearchPosition := ledger0219.rootPosition

private def saved0219_0149 : PriceSearch.Saved ledger0219 ranks0219 :=
  PriceSearch.Saved.insert state0219_0133 verified0219_0133 (
    PriceSearch.Saved.insert state0219_0134 verified0219_0134 (
    PriceSearch.Saved.insert state0219_0135 verified0219_0135 (
    PriceSearch.Saved.insert state0219_0136 verified0219_0136 (
    PriceSearch.Saved.insert state0219_0137 verified0219_0137 (
    PriceSearch.Saved.insert state0219_0138 verified0219_0138 (
    PriceSearch.Saved.insert state0219_0139 verified0219_0139 (
    PriceSearch.Saved.insert state0219_0140 verified0219_0140 (
    PriceSearch.Saved.insert state0219_0141 verified0219_0141 (
    PriceSearch.Saved.insert state0219_0142 verified0219_0142 (
    PriceSearch.Saved.insert state0219_0143 verified0219_0143 (
    PriceSearch.Saved.insert state0219_0144 verified0219_0144 (
    PriceSearch.Saved.insert state0219_0145 verified0219_0145 (
    PriceSearch.Saved.insert state0219_0146 verified0219_0146 (
    PriceSearch.Saved.insert state0219_0147 verified0219_0147 (
    PriceSearch.Saved.insert state0219_0148 verified0219_0148 (
    PriceSearch.Saved.empty ledger0219 ranks0219))))))))))))))))

theorem verified0219_0149 : state0219_0149.Tested ledger0219 ranks0219 :=
  saved0219_0149.completes state0219_0149 (by decide +kernel)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0219 : ledger0219.sortedSlot ranks0219 0=true :=
  by decide +kernel

private theorem ordered_1_0219 : ledger0219.sortedSlot ranks0219 1=true :=
  by decide +kernel

private theorem ordered_2_0219 : ledger0219.sortedSlot ranks0219 2=true :=
  by decide +kernel

private theorem ordered_3_0219 : ledger0219.sortedSlot ranks0219 3=true :=
  by decide +kernel

private theorem ordered_4_0219 : ledger0219.sortedSlot ranks0219 4=true :=
  by decide +kernel

private theorem ordered_5_0219 : ledger0219.sortedSlot ranks0219 5=true :=
  by decide +kernel

private theorem ordered_6_0219 : ledger0219.sortedSlot ranks0219 6=true :=
  by decide +kernel

private theorem ordered_7_0219 : ledger0219.sortedSlot ranks0219 7=true :=
  by decide +kernel

private theorem names_0_0219 : ledger0219.coveredSlot ranks0219 0=true :=
  by decide +kernel

private theorem names_1_0219 : ledger0219.coveredSlot ranks0219 1=true :=
  by decide +kernel

private theorem names_2_0219 : ledger0219.coveredSlot ranks0219 2=true :=
  by decide +kernel

private theorem names_3_0219 : ledger0219.coveredSlot ranks0219 3=true :=
  by decide +kernel

private theorem names_4_0219 : ledger0219.coveredSlot ranks0219 4=true :=
  by decide +kernel

private theorem names_5_0219 : ledger0219.coveredSlot ranks0219 5=true :=
  by decide +kernel

private theorem names_6_0219 : ledger0219.coveredSlot ranks0219 6=true :=
  by decide +kernel

private theorem names_7_0219 : ledger0219.coveredSlot ranks0219 7=true :=
  by decide +kernel

private theorem checkedSlots0219 : ledger0219.slotChecks ranks0219=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0219.sortedSlot ranks0219 u && ledger0219.coveredSlot ranks0219 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0219,names_0_0219⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0219,names_1_0219⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0219,names_2_0219⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0219,names_3_0219⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0219,names_4_0219⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0219,names_5_0219⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0219,names_6_0219⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0219,names_7_0219⟩)

private theorem pair0_1_0219 : ledger0219.rawTestPair ranks0219 0 1=true :=
  by decide +kernel

private theorem pair0_2_0219 : ledger0219.rawTestPair ranks0219 0 2=true :=
  by decide +kernel

private theorem pair0_3_0219 : ledger0219.rawTestPair ranks0219 0 3=true :=
  by decide +kernel

private theorem pair0_4_0219 : ledger0219.rawTestPair ranks0219 0 4=true :=
  by decide +kernel

private theorem pair0_5_0219 : ledger0219.rawTestPair ranks0219 0 5=true :=
  by decide +kernel

private theorem pair0_6_0219 : ledger0219.rawTestPair ranks0219 0 6=true :=
  by decide +kernel

private theorem pair0_7_0219 : ledger0219.rawTestPair ranks0219 0 7=true :=
  by decide +kernel

private theorem pairs0_0219 : (List.finRange 8).all (ledger0219.rawTestPair ranks0219 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0219.rawTestPair ranks0219 0)
    (by decide +kernel) pair0_1_0219 pair0_2_0219 pair0_3_0219 pair0_4_0219 pair0_5_0219 pair0_6_0219 pair0_7_0219

private theorem pairs1_0219 : (List.finRange 8).all (ledger0219.rawTestPair ranks0219 1)=true :=
  by decide +kernel

private theorem pairs2_0219 : (List.finRange 8).all (ledger0219.rawTestPair ranks0219 2)=true :=
  by decide +kernel

private theorem pairs3_0219 : (List.finRange 8).all (ledger0219.rawTestPair ranks0219 3)=true :=
  by decide +kernel

private theorem pairs4_0219 : (List.finRange 8).all (ledger0219.rawTestPair ranks0219 4)=true :=
  by decide +kernel

private theorem pairs5_0219 : (List.finRange 8).all (ledger0219.rawTestPair ranks0219 5)=true :=
  by decide +kernel

private theorem pairs6_0219 : (List.finRange 8).all (ledger0219.rawTestPair ranks0219 6)=true :=
  by decide +kernel

private theorem pairs7_0219 : (List.finRange 8).all (ledger0219.rawTestPair ranks0219 7)=true :=
  by decide +kernel

private theorem tail_0_0219 : ledger0219.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0219 : ledger0219.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0219 : ledger0219.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0219 : ledger0219.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0219 : ledger0219.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0219 : ledger0219.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0219 : ledger0219.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0219 : ledger0219.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0219 : ledger0219.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0219 : ledger0219.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0219 : ledger0219.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0219 : ledger0219.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0219 : ledger0219.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0219 : ledger0219.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0219 : ledger0219.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0219 : ledger0219.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0219 : ledger0219.searchHeader ranks0219=true :=
  ledger0219.header_of_parts ranks0219 checkedSlots0219
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0219.rawTestPair ranks0219 u)) pairs0_0219 pairs1_0219 pairs2_0219 pairs3_0219 pairs4_0219 pairs5_0219 pairs6_0219 pairs7_0219)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0219.tailWindow) tail_0_0219 tail_1_0219 tail_2_0219 tail_3_0219 tail_4_0219 tail_5_0219 tail_6_0219 tail_7_0219 tail_8_0219 tail_9_0219 tail_10_0219 tail_11_0219 tail_12_0219 tail_13_0219 tail_14_0219 tail_15_0219)

theorem covered0219 : ledger0219.Certificate :=
  ledger0219.certificate_search ranks0219 checkedHeader0219 Subtrees.verified0219_0149

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0228 : ledger0228.sortedSlot ranks0228 0=true :=
  by decide +kernel

private theorem ordered_1_0228 : ledger0228.sortedSlot ranks0228 1=true :=
  by decide +kernel

private theorem ordered_2_0228 : ledger0228.sortedSlot ranks0228 2=true :=
  by decide +kernel

private theorem ordered_3_0228 : ledger0228.sortedSlot ranks0228 3=true :=
  by decide +kernel

private theorem ordered_4_0228 : ledger0228.sortedSlot ranks0228 4=true :=
  by decide +kernel

private theorem ordered_5_0228 : ledger0228.sortedSlot ranks0228 5=true :=
  by decide +kernel

private theorem ordered_6_0228 : ledger0228.sortedSlot ranks0228 6=true :=
  by decide +kernel

private theorem ordered_7_0228 : ledger0228.sortedSlot ranks0228 7=true :=
  by decide +kernel

private theorem names_0_0228 : ledger0228.coveredSlot ranks0228 0=true :=
  by decide +kernel

private theorem names_1_0228 : ledger0228.coveredSlot ranks0228 1=true :=
  by decide +kernel

private theorem names_2_0228 : ledger0228.coveredSlot ranks0228 2=true :=
  by decide +kernel

private theorem names_3_0228 : ledger0228.coveredSlot ranks0228 3=true :=
  by decide +kernel

private theorem names_4_0228 : ledger0228.coveredSlot ranks0228 4=true :=
  by decide +kernel

private theorem names_5_0228 : ledger0228.coveredSlot ranks0228 5=true :=
  by decide +kernel

private theorem names_6_0228 : ledger0228.coveredSlot ranks0228 6=true :=
  by decide +kernel

private theorem names_7_0228 : ledger0228.coveredSlot ranks0228 7=true :=
  by decide +kernel

private theorem checkedSlots0228 : ledger0228.slotChecks ranks0228=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0228.sortedSlot ranks0228 u && ledger0228.coveredSlot ranks0228 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0228,names_0_0228⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0228,names_1_0228⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0228,names_2_0228⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0228,names_3_0228⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0228,names_4_0228⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0228,names_5_0228⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0228,names_6_0228⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0228,names_7_0228⟩)

private theorem pair0_3_0228 : ledger0228.rawTestPair ranks0228 0 3=true :=
  by decide +kernel

private theorem pair0_4_0228 : ledger0228.rawTestPair ranks0228 0 4=true :=
  by decide +kernel

private theorem pair0_6_0228 : ledger0228.rawTestPair ranks0228 0 6=true :=
  by decide +kernel

private theorem pair0_7_0228 : ledger0228.rawTestPair ranks0228 0 7=true :=
  by decide +kernel

private theorem pairs0_0228 : (List.finRange 8).all (ledger0228.rawTestPair ranks0228 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0228.rawTestPair ranks0228 0)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair0_3_0228 pair0_4_0228 (by decide +kernel) pair0_6_0228 pair0_7_0228

private theorem pairs1_0228 : (List.finRange 8).all (ledger0228.rawTestPair ranks0228 1)=true :=
  by decide +kernel

private theorem pairs2_0228 : (List.finRange 8).all (ledger0228.rawTestPair ranks0228 2)=true :=
  by decide +kernel

private theorem pairs3_0228 : (List.finRange 8).all (ledger0228.rawTestPair ranks0228 3)=true :=
  by decide +kernel

private theorem pairs4_0228 : (List.finRange 8).all (ledger0228.rawTestPair ranks0228 4)=true :=
  by decide +kernel

private theorem pairs5_0228 : (List.finRange 8).all (ledger0228.rawTestPair ranks0228 5)=true :=
  by decide +kernel

private theorem pairs6_0228 : (List.finRange 8).all (ledger0228.rawTestPair ranks0228 6)=true :=
  by decide +kernel

private theorem pairs7_0228 : (List.finRange 8).all (ledger0228.rawTestPair ranks0228 7)=true :=
  by decide +kernel

private theorem tail_0_0228 : ledger0228.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0228 : ledger0228.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0228 : ledger0228.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0228 : ledger0228.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0228 : ledger0228.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0228 : ledger0228.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0228 : ledger0228.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0228 : ledger0228.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0228 : ledger0228.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0228 : ledger0228.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0228 : ledger0228.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0228 : ledger0228.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0228 : ledger0228.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0228 : ledger0228.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0228 : ledger0228.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0228 : ledger0228.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0228 : ledger0228.searchHeader ranks0228=true :=
  ledger0228.header_of_parts ranks0228 checkedSlots0228
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0228.rawTestPair ranks0228 u)) pairs0_0228 pairs1_0228 pairs2_0228 pairs3_0228 pairs4_0228 pairs5_0228 pairs6_0228 pairs7_0228)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0228.tailWindow) tail_0_0228 tail_1_0228 tail_2_0228 tail_3_0228 tail_4_0228 tail_5_0228 tail_6_0228 tail_7_0228 tail_8_0228 tail_9_0228 tail_10_0228 tail_11_0228 tail_12_0228 tail_13_0228 tail_14_0228 tail_15_0228)

private def state0228_0000 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(4,1,3),(7,0,3)],[0,1,2,5,6],713293824⟩

private theorem verified0228_0000 : state0228_0000.Tested ledger0228 ranks0228 :=
  by decide +kernel

private def state0228_0001 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,1,3)],[0,1,2,5,6,7],482476032⟩

private def saved0228_0001 : PriceSearch.Saved ledger0228 ranks0228 :=
  PriceSearch.Saved.insert state0228_0000 verified0228_0000 (
    PriceSearch.Saved.empty ledger0228 ranks0228)

private theorem verified0228_0001 : state0228_0001.Tested ledger0228 ranks0228 :=
  saved0228_0001.completes state0228_0001 (by decide +kernel)

private def state0228_0002 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,1,9)],[0,1,2,5,6,7],433324032⟩

private theorem verified0228_0002 : state0228_0002.Tested ledger0228 ranks0228 :=
  by decide +kernel

private def state0228_0003 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,1,5)],[0,1,2,5,6,7],437256192⟩

private theorem verified0228_0003 : state0228_0003.Tested ledger0228 ranks0228 :=
  by decide +kernel

private def state0228_0004 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,1,4)],[0,1,2,5,6,7],437256192⟩

private theorem verified0228_0004 : state0228_0004.Tested ledger0228 ranks0228 :=
  by decide +kernel

private def state0228_0005 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],248512512⟩

private def saved0228_0005 : PriceSearch.Saved ledger0228 ranks0228 :=
  PriceSearch.Saved.insert state0228_0001 verified0228_0001 (
    PriceSearch.Saved.insert state0228_0002 verified0228_0002 (
    PriceSearch.Saved.insert state0228_0003 verified0228_0003 (
    PriceSearch.Saved.insert state0228_0004 verified0228_0004 (
    PriceSearch.Saved.empty ledger0228 ranks0228))))

private theorem verified0228_0005 : state0228_0005.Tested ledger0228 ranks0228 :=
  saved0228_0005.completes state0228_0005 (by decide +kernel)

private def state0228_0006 : PriceSearch.SearchPosition := ledger0228.rootPosition

private def saved0228_0006 : PriceSearch.Saved ledger0228 ranks0228 :=
  PriceSearch.Saved.insert state0228_0005 verified0228_0005 (
    PriceSearch.Saved.empty ledger0228 ranks0228)

private theorem verified0228_0006 : state0228_0006.Tested ledger0228 ranks0228 :=
  saved0228_0006.completes state0228_0006 (by decide +kernel)

theorem covered0228 : ledger0228.Certificate :=
  ledger0228.certificate_search ranks0228 checkedHeader0228 verified0228_0006

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0231 : ledger0231.sortedSlot ranks0231 0=true :=
  by decide +kernel

private theorem ordered_1_0231 : ledger0231.sortedSlot ranks0231 1=true :=
  by decide +kernel

private theorem ordered_2_0231 : ledger0231.sortedSlot ranks0231 2=true :=
  by decide +kernel

private theorem ordered_3_0231 : ledger0231.sortedSlot ranks0231 3=true :=
  by decide +kernel

private theorem ordered_4_0231 : ledger0231.sortedSlot ranks0231 4=true :=
  by decide +kernel

private theorem ordered_5_0231 : ledger0231.sortedSlot ranks0231 5=true :=
  by decide +kernel

private theorem ordered_6_0231 : ledger0231.sortedSlot ranks0231 6=true :=
  by decide +kernel

private theorem ordered_7_0231 : ledger0231.sortedSlot ranks0231 7=true :=
  by decide +kernel

private theorem names_0_0231 : ledger0231.coveredSlot ranks0231 0=true :=
  by decide +kernel

private theorem names_1_0231 : ledger0231.coveredSlot ranks0231 1=true :=
  by decide +kernel

private theorem names_2_0231 : ledger0231.coveredSlot ranks0231 2=true :=
  by decide +kernel

private theorem names_3_0231 : ledger0231.coveredSlot ranks0231 3=true :=
  by decide +kernel

private theorem names_4_0231 : ledger0231.coveredSlot ranks0231 4=true :=
  by decide +kernel

private theorem names_5_0231 : ledger0231.coveredSlot ranks0231 5=true :=
  by decide +kernel

private theorem names_6_0231 : ledger0231.coveredSlot ranks0231 6=true :=
  by decide +kernel

private theorem names_7_0231 : ledger0231.coveredSlot ranks0231 7=true :=
  by decide +kernel

private theorem checkedSlots0231 : ledger0231.slotChecks ranks0231=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0231.sortedSlot ranks0231 u && ledger0231.coveredSlot ranks0231 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0231,names_0_0231⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0231,names_1_0231⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0231,names_2_0231⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0231,names_3_0231⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0231,names_4_0231⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0231,names_5_0231⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0231,names_6_0231⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0231,names_7_0231⟩)

private theorem pair0_3_0231 : ledger0231.rawTestPair ranks0231 0 3=true :=
  by decide +kernel

private theorem pair0_4_0231 : ledger0231.rawTestPair ranks0231 0 4=true :=
  by decide +kernel

private theorem pair0_6_0231 : ledger0231.rawTestPair ranks0231 0 6=true :=
  by decide +kernel

private theorem pair0_7_0231 : ledger0231.rawTestPair ranks0231 0 7=true :=
  by decide +kernel

private theorem pairs0_0231 : (List.finRange 8).all (ledger0231.rawTestPair ranks0231 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0231.rawTestPair ranks0231 0)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair0_3_0231 pair0_4_0231 (by decide +kernel) pair0_6_0231 pair0_7_0231

private theorem pairs1_0231 : (List.finRange 8).all (ledger0231.rawTestPair ranks0231 1)=true :=
  by decide +kernel

private theorem pairs2_0231 : (List.finRange 8).all (ledger0231.rawTestPair ranks0231 2)=true :=
  by decide +kernel

private theorem pairs3_0231 : (List.finRange 8).all (ledger0231.rawTestPair ranks0231 3)=true :=
  by decide +kernel

private theorem pairs4_0231 : (List.finRange 8).all (ledger0231.rawTestPair ranks0231 4)=true :=
  by decide +kernel

private theorem pairs5_0231 : (List.finRange 8).all (ledger0231.rawTestPair ranks0231 5)=true :=
  by decide +kernel

private theorem pairs6_0231 : (List.finRange 8).all (ledger0231.rawTestPair ranks0231 6)=true :=
  by decide +kernel

private theorem pairs7_0231 : (List.finRange 8).all (ledger0231.rawTestPair ranks0231 7)=true :=
  by decide +kernel

private theorem tail_0_0231 : ledger0231.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0231 : ledger0231.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0231 : ledger0231.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0231 : ledger0231.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0231 : ledger0231.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0231 : ledger0231.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0231 : ledger0231.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0231 : ledger0231.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0231 : ledger0231.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0231 : ledger0231.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0231 : ledger0231.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0231 : ledger0231.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0231 : ledger0231.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0231 : ledger0231.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0231 : ledger0231.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0231 : ledger0231.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0231 : ledger0231.searchHeader ranks0231=true :=
  ledger0231.header_of_parts ranks0231 checkedSlots0231
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0231.rawTestPair ranks0231 u)) pairs0_0231 pairs1_0231 pairs2_0231 pairs3_0231 pairs4_0231 pairs5_0231 pairs6_0231 pairs7_0231)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0231.tailWindow) tail_0_0231 tail_1_0231 tail_2_0231 tail_3_0231 tail_4_0231 tail_5_0231 tail_6_0231 tail_7_0231 tail_8_0231 tail_9_0231 tail_10_0231 tail_11_0231 tail_12_0231 tail_13_0231 tail_14_0231 tail_15_0231)

private def state0231_0000 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(4,1,3),(7,0,3)],[0,1,2,5,6],713293824⟩

private theorem verified0231_0000 : state0231_0000.Tested ledger0231 ranks0231 :=
  by decide +kernel

private def state0231_0001 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,1,3)],[0,1,2,5,6,7],482476032⟩

private def saved0231_0001 : PriceSearch.Saved ledger0231 ranks0231 :=
  PriceSearch.Saved.insert state0231_0000 verified0231_0000 (
    PriceSearch.Saved.empty ledger0231 ranks0231)

private theorem verified0231_0001 : state0231_0001.Tested ledger0231 ranks0231 :=
  saved0231_0001.completes state0231_0001 (by decide +kernel)

private def state0231_0002 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,1,9)],[0,1,2,5,6,7],433324032⟩

private theorem verified0231_0002 : state0231_0002.Tested ledger0231 ranks0231 :=
  by decide +kernel

private def state0231_0003 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,1,8)],[0,1,2,5,6,7],437256192⟩

private theorem verified0231_0003 : state0231_0003.Tested ledger0231 ranks0231 :=
  by decide +kernel

private def state0231_0004 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,1,4)],[0,1,2,5,6,7],437256192⟩

private theorem verified0231_0004 : state0231_0004.Tested ledger0231 ranks0231 :=
  by decide +kernel

private def state0231_0005 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],248512512⟩

private def saved0231_0005 : PriceSearch.Saved ledger0231 ranks0231 :=
  PriceSearch.Saved.insert state0231_0001 verified0231_0001 (
    PriceSearch.Saved.insert state0231_0002 verified0231_0002 (
    PriceSearch.Saved.insert state0231_0003 verified0231_0003 (
    PriceSearch.Saved.insert state0231_0004 verified0231_0004 (
    PriceSearch.Saved.empty ledger0231 ranks0231))))

private theorem verified0231_0005 : state0231_0005.Tested ledger0231 ranks0231 :=
  saved0231_0005.completes state0231_0005 (by decide +kernel)

private def state0231_0006 : PriceSearch.SearchPosition := ledger0231.rootPosition

private def saved0231_0006 : PriceSearch.Saved ledger0231 ranks0231 :=
  PriceSearch.Saved.insert state0231_0005 verified0231_0005 (
    PriceSearch.Saved.empty ledger0231 ranks0231)

private theorem verified0231_0006 : state0231_0006.Tested ledger0231 ranks0231 :=
  saved0231_0006.completes state0231_0006 (by decide +kernel)

theorem covered0231 : ledger0231.Certificate :=
  ledger0231.certificate_search ranks0231 checkedHeader0231 verified0231_0006

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0234 : ledger0234.sortedSlot ranks0234 0=true :=
  by decide +kernel

private theorem ordered_1_0234 : ledger0234.sortedSlot ranks0234 1=true :=
  by decide +kernel

private theorem ordered_2_0234 : ledger0234.sortedSlot ranks0234 2=true :=
  by decide +kernel

private theorem ordered_3_0234 : ledger0234.sortedSlot ranks0234 3=true :=
  by decide +kernel

private theorem ordered_4_0234 : ledger0234.sortedSlot ranks0234 4=true :=
  by decide +kernel

private theorem ordered_5_0234 : ledger0234.sortedSlot ranks0234 5=true :=
  by decide +kernel

private theorem ordered_6_0234 : ledger0234.sortedSlot ranks0234 6=true :=
  by decide +kernel

private theorem ordered_7_0234 : ledger0234.sortedSlot ranks0234 7=true :=
  by decide +kernel

private theorem names_0_0234 : ledger0234.coveredSlot ranks0234 0=true :=
  by decide +kernel

private theorem names_1_0234 : ledger0234.coveredSlot ranks0234 1=true :=
  by decide +kernel

private theorem names_2_0234 : ledger0234.coveredSlot ranks0234 2=true :=
  by decide +kernel

private theorem names_3_0234 : ledger0234.coveredSlot ranks0234 3=true :=
  by decide +kernel

private theorem names_4_0234 : ledger0234.coveredSlot ranks0234 4=true :=
  by decide +kernel

private theorem names_5_0234 : ledger0234.coveredSlot ranks0234 5=true :=
  by decide +kernel

private theorem names_6_0234 : ledger0234.coveredSlot ranks0234 6=true :=
  by decide +kernel

private theorem names_7_0234 : ledger0234.coveredSlot ranks0234 7=true :=
  by decide +kernel

private theorem checkedSlots0234 : ledger0234.slotChecks ranks0234=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0234.sortedSlot ranks0234 u && ledger0234.coveredSlot ranks0234 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0234,names_0_0234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0234,names_1_0234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0234,names_2_0234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0234,names_3_0234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0234,names_4_0234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0234,names_5_0234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0234,names_6_0234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0234,names_7_0234⟩)

private theorem pair0_1_0234 : ledger0234.rawTestPair ranks0234 0 1=true :=
  by decide +kernel

private theorem pair0_2_0234 : ledger0234.rawTestPair ranks0234 0 2=true :=
  by decide +kernel

private theorem pair0_3_0234 : ledger0234.rawTestPair ranks0234 0 3=true :=
  by decide +kernel

private theorem pair0_4_0234 : ledger0234.rawTestPair ranks0234 0 4=true :=
  by decide +kernel

private theorem pair0_5_0234 : ledger0234.rawTestPair ranks0234 0 5=true :=
  by decide +kernel

private theorem pair0_6_0234 : ledger0234.rawTestPair ranks0234 0 6=true :=
  by decide +kernel

private theorem pair0_7_0234 : ledger0234.rawTestPair ranks0234 0 7=true :=
  by decide +kernel

private theorem pairs0_0234 : (List.finRange 8).all (ledger0234.rawTestPair ranks0234 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0234.rawTestPair ranks0234 0)
    (by decide +kernel) pair0_1_0234 pair0_2_0234 pair0_3_0234 pair0_4_0234 pair0_5_0234 pair0_6_0234 pair0_7_0234

private theorem pairs1_0234 : (List.finRange 8).all (ledger0234.rawTestPair ranks0234 1)=true :=
  by decide +kernel

private theorem pairs2_0234 : (List.finRange 8).all (ledger0234.rawTestPair ranks0234 2)=true :=
  by decide +kernel

private theorem pairs3_0234 : (List.finRange 8).all (ledger0234.rawTestPair ranks0234 3)=true :=
  by decide +kernel

private theorem pairs4_0234 : (List.finRange 8).all (ledger0234.rawTestPair ranks0234 4)=true :=
  by decide +kernel

private theorem pairs5_0234 : (List.finRange 8).all (ledger0234.rawTestPair ranks0234 5)=true :=
  by decide +kernel

private theorem pairs6_0234 : (List.finRange 8).all (ledger0234.rawTestPair ranks0234 6)=true :=
  by decide +kernel

private theorem pairs7_0234 : (List.finRange 8).all (ledger0234.rawTestPair ranks0234 7)=true :=
  by decide +kernel

private theorem tail_0_0234 : ledger0234.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0234 : ledger0234.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0234 : ledger0234.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0234 : ledger0234.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0234 : ledger0234.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0234 : ledger0234.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0234 : ledger0234.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0234 : ledger0234.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0234 : ledger0234.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0234 : ledger0234.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0234 : ledger0234.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0234 : ledger0234.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0234 : ledger0234.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0234 : ledger0234.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0234 : ledger0234.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0234 : ledger0234.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0234 : ledger0234.searchHeader ranks0234=true :=
  ledger0234.header_of_parts ranks0234 checkedSlots0234
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0234.rawTestPair ranks0234 u)) pairs0_0234 pairs1_0234 pairs2_0234 pairs3_0234 pairs4_0234 pairs5_0234 pairs6_0234 pairs7_0234)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0234.tailWindow) tail_0_0234 tail_1_0234 tail_2_0234 tail_3_0234 tail_4_0234 tail_5_0234 tail_6_0234 tail_7_0234 tail_8_0234 tail_9_0234 tail_10_0234 tail_11_0234 tail_12_0234 tail_13_0234 tail_14_0234 tail_15_0234)

private def state0234_0000 : PriceSearch.SearchPosition := ⟨2,10,[(7,0,3),(4,1,3),(3,0,1),(1,0,2),(2,1,2),(5,0,4)],[0,6],1339293696⟩

private theorem verified0234_0000 : state0234_0000.Tested ledger0234 ranks0234 :=
  by decide +kernel

private def state0234_0001 : PriceSearch.SearchPosition := ⟨3,10,[(7,0,3),(4,1,3),(3,0,1),(1,0,2),(2,1,2)],[0,5,6],1144651776⟩

private def saved0234_0001 : PriceSearch.Saved ledger0234 ranks0234 :=
  PriceSearch.Saved.insert state0234_0000 verified0234_0000 (
    PriceSearch.Saved.empty ledger0234 ranks0234)

private theorem verified0234_0001 : state0234_0001.Tested ledger0234 ranks0234 :=
  saved0234_0001.completes state0234_0001 (by decide +kernel)

private def state0234_0002 : PriceSearch.SearchPosition := ⟨3,11,[(7,0,3),(4,1,3),(3,0,1),(1,0,2),(2,1,10)],[0,5,6],1075544064⟩

private theorem verified0234_0002 : state0234_0002.Tested ledger0234 ranks0234 :=
  by decide +kernel

private def state0234_0003 : PriceSearch.SearchPosition := ⟨4,10,[(7,0,3),(4,1,3),(3,0,1),(1,0,2)],[0,2,5,6],919732224⟩

private def saved0234_0003 : PriceSearch.Saved ledger0234 ranks0234 :=
  PriceSearch.Saved.insert state0234_0001 verified0234_0001 (
    PriceSearch.Saved.insert state0234_0002 verified0234_0002 (
    PriceSearch.Saved.empty ledger0234 ranks0234))

private theorem verified0234_0003 : state0234_0003.Tested ledger0234 ranks0234 :=
  saved0234_0003.completes state0234_0003 (by decide +kernel)

private def state0234_0004 : PriceSearch.SearchPosition := ⟨4,11,[(7,0,3),(4,1,3),(3,0,1),(1,0,10)],[0,2,5,6],865173504⟩

private theorem verified0234_0004 : state0234_0004.Tested ledger0234 ranks0234 :=
  by decide +kernel

private def state0234_0005 : PriceSearch.SearchPosition := ⟨4,10,[(7,0,3),(4,1,3),(3,0,1),(1,0,5)],[0,2,5,6],861732864⟩

private theorem verified0234_0005 : state0234_0005.Tested ledger0234 ranks0234 :=
  by decide +kernel

private def state0234_0006 : PriceSearch.SearchPosition := ⟨4,10,[(7,0,3),(4,1,3),(3,0,1),(1,0,8)],[0,2,5,6],861732864⟩

private theorem verified0234_0006 : state0234_0006.Tested ledger0234 ranks0234 :=
  by decide +kernel

private def state0234_0007 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,3),(4,1,3),(3,0,1)],[0,1,2,5,6],691666944⟩

private def saved0234_0007 : PriceSearch.Saved ledger0234 ranks0234 :=
  PriceSearch.Saved.insert state0234_0003 verified0234_0003 (
    PriceSearch.Saved.insert state0234_0004 verified0234_0004 (
    PriceSearch.Saved.insert state0234_0005 verified0234_0005 (
    PriceSearch.Saved.insert state0234_0006 verified0234_0006 (
    PriceSearch.Saved.empty ledger0234 ranks0234))))

private theorem verified0234_0007 : state0234_0007.Tested ledger0234 ranks0234 :=
  saved0234_0007.completes state0234_0007 (by decide +kernel)

private def state0234_0008 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,3),(4,1,3)],[0,1,2,3,5,6],455737344⟩

private def saved0234_0008 : PriceSearch.Saved ledger0234 ranks0234 :=
  PriceSearch.Saved.insert state0234_0007 verified0234_0007 (
    PriceSearch.Saved.empty ledger0234 ranks0234)

private theorem verified0234_0008 : state0234_0008.Tested ledger0234 ranks0234 :=
  saved0234_0008.completes state0234_0008 (by decide +kernel)

private def state0234_0009 : PriceSearch.SearchPosition := ⟨6,11,[(7,0,3),(4,1,10)],[0,1,2,3,5,6],395280384⟩

private theorem verified0234_0009 : state0234_0009.Tested ledger0234 ranks0234 :=
  by decide +kernel

private def state0234_0010 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,3),(4,1,7)],[0,1,2,3,5,6],397934592⟩

private theorem verified0234_0010 : state0234_0010.Tested ledger0234 ranks0234 :=
  by decide +kernel

private def state0234_0011 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,3),(4,1,9)],[0,1,2,3,5,6],397934592⟩

private theorem verified0234_0011 : state0234_0011.Tested ledger0234 ranks0234 :=
  by decide +kernel

private def state0234_0012 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,3),(4,1,5)],[0,1,2,3,5,6],394788864⟩

private theorem verified0234_0012 : state0234_0012.Tested ledger0234 ranks0234 :=
  by decide +kernel

private def state0234_0013 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,3),(4,1,8)],[0,1,2,3,5,6],394788864⟩

private theorem verified0234_0013 : state0234_0013.Tested ledger0234 ranks0234 :=
  by decide +kernel

private def state0234_0014 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,3)],[0,1,2,3,4,5,6],227868672⟩

private def saved0234_0014 : PriceSearch.Saved ledger0234 ranks0234 :=
  PriceSearch.Saved.insert state0234_0008 verified0234_0008 (
    PriceSearch.Saved.insert state0234_0009 verified0234_0009 (
    PriceSearch.Saved.insert state0234_0010 verified0234_0010 (
    PriceSearch.Saved.insert state0234_0011 verified0234_0011 (
    PriceSearch.Saved.insert state0234_0012 verified0234_0012 (
    PriceSearch.Saved.insert state0234_0013 verified0234_0013 (
    PriceSearch.Saved.empty ledger0234 ranks0234))))))

private theorem verified0234_0014 : state0234_0014.Tested ledger0234 ranks0234 :=
  saved0234_0014.completes state0234_0014 (by decide +kernel)

private def state0234_0015 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,4)],[0,1,2,3,4,5,6],200343552⟩

private theorem verified0234_0015 : state0234_0015.Tested ledger0234 ranks0234 :=
  by decide +kernel

private def state0234_0016 : PriceSearch.SearchPosition := ⟨7,11,[(7,0,10)],[0,1,2,3,4,5,6],197885952⟩

private theorem verified0234_0016 : state0234_0016.Tested ledger0234 ranks0234 :=
  by decide +kernel

private def state0234_0017 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,7)],[0,1,2,3,4,5,6],202309632⟩

private theorem verified0234_0017 : state0234_0017.Tested ledger0234 ranks0234 :=
  by decide +kernel

private def state0234_0018 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,9)],[0,1,2,3,4,5,6],202309632⟩

private theorem verified0234_0018 : state0234_0018.Tested ledger0234 ranks0234 :=
  by decide +kernel

private def state0234_0019 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,2)],[0,1,2,3,4,5,6],195428352⟩

private theorem verified0234_0019 : state0234_0019.Tested ledger0234 ranks0234 :=
  by decide +kernel

private def state0234_0020 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,5)],[0,1,2,3,4,5,6],190513152⟩

private theorem verified0234_0020 : state0234_0020.Tested ledger0234 ranks0234 :=
  by decide +kernel

private def state0234_0021 : PriceSearch.SearchPosition := ledger0234.rootPosition

private def saved0234_0021 : PriceSearch.Saved ledger0234 ranks0234 :=
  PriceSearch.Saved.insert state0234_0014 verified0234_0014 (
    PriceSearch.Saved.insert state0234_0015 verified0234_0015 (
    PriceSearch.Saved.insert state0234_0016 verified0234_0016 (
    PriceSearch.Saved.insert state0234_0017 verified0234_0017 (
    PriceSearch.Saved.insert state0234_0018 verified0234_0018 (
    PriceSearch.Saved.insert state0234_0019 verified0234_0019 (
    PriceSearch.Saved.insert state0234_0020 verified0234_0020 (
    PriceSearch.Saved.empty ledger0234 ranks0234)))))))

private theorem verified0234_0021 : state0234_0021.Tested ledger0234 ranks0234 :=
  saved0234_0021.completes state0234_0021 (by decide +kernel)

theorem covered0234 : ledger0234.Certificate :=
  ledger0234.certificate_search ranks0234 checkedHeader0234 verified0234_0021

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0243 : ledger0243.sortedSlot ranks0243 0=true :=
  by decide +kernel

private theorem ordered_1_0243 : ledger0243.sortedSlot ranks0243 1=true :=
  by decide +kernel

private theorem ordered_2_0243 : ledger0243.sortedSlot ranks0243 2=true :=
  by decide +kernel

private theorem ordered_3_0243 : ledger0243.sortedSlot ranks0243 3=true :=
  by decide +kernel

private theorem ordered_4_0243 : ledger0243.sortedSlot ranks0243 4=true :=
  by decide +kernel

private theorem ordered_5_0243 : ledger0243.sortedSlot ranks0243 5=true :=
  by decide +kernel

private theorem ordered_6_0243 : ledger0243.sortedSlot ranks0243 6=true :=
  by decide +kernel

private theorem ordered_7_0243 : ledger0243.sortedSlot ranks0243 7=true :=
  by decide +kernel

private theorem names_0_0243 : ledger0243.coveredSlot ranks0243 0=true :=
  by decide +kernel

private theorem names_1_0243 : ledger0243.coveredSlot ranks0243 1=true :=
  by decide +kernel

private theorem names_2_0243 : ledger0243.coveredSlot ranks0243 2=true :=
  by decide +kernel

private theorem names_3_0243 : ledger0243.coveredSlot ranks0243 3=true :=
  by decide +kernel

private theorem names_4_0243 : ledger0243.coveredSlot ranks0243 4=true :=
  by decide +kernel

private theorem names_5_0243 : ledger0243.coveredSlot ranks0243 5=true :=
  by decide +kernel

private theorem names_6_0243 : ledger0243.coveredSlot ranks0243 6=true :=
  by decide +kernel

private theorem names_7_0243 : ledger0243.coveredSlot ranks0243 7=true :=
  by decide +kernel

private theorem checkedSlots0243 : ledger0243.slotChecks ranks0243=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0243.sortedSlot ranks0243 u && ledger0243.coveredSlot ranks0243 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0243,names_0_0243⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0243,names_1_0243⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0243,names_2_0243⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0243,names_3_0243⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0243,names_4_0243⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0243,names_5_0243⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0243,names_6_0243⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0243,names_7_0243⟩)

private theorem pair0_1_0243 : ledger0243.rawTestPair ranks0243 0 1=true :=
  by decide +kernel

private theorem pair0_2_0243 : ledger0243.rawTestPair ranks0243 0 2=true :=
  by decide +kernel

private theorem pair0_3_0243 : ledger0243.rawTestPair ranks0243 0 3=true :=
  by decide +kernel

private theorem pair0_4_0243 : ledger0243.rawTestPair ranks0243 0 4=true :=
  by decide +kernel

private theorem pair0_5_0243 : ledger0243.rawTestPair ranks0243 0 5=true :=
  by decide +kernel

private theorem pair0_6_0243 : ledger0243.rawTestPair ranks0243 0 6=true :=
  by decide +kernel

private theorem pair0_7_0243 : ledger0243.rawTestPair ranks0243 0 7=true :=
  by decide +kernel

private theorem pairs0_0243 : (List.finRange 8).all (ledger0243.rawTestPair ranks0243 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0243.rawTestPair ranks0243 0)
    (by decide +kernel) pair0_1_0243 pair0_2_0243 pair0_3_0243 pair0_4_0243 pair0_5_0243 pair0_6_0243 pair0_7_0243

private theorem pairs1_0243 : (List.finRange 8).all (ledger0243.rawTestPair ranks0243 1)=true :=
  by decide +kernel

private theorem pairs2_0243 : (List.finRange 8).all (ledger0243.rawTestPair ranks0243 2)=true :=
  by decide +kernel

private theorem pairs3_0243 : (List.finRange 8).all (ledger0243.rawTestPair ranks0243 3)=true :=
  by decide +kernel

private theorem pairs4_0243 : (List.finRange 8).all (ledger0243.rawTestPair ranks0243 4)=true :=
  by decide +kernel

private theorem pairs5_0243 : (List.finRange 8).all (ledger0243.rawTestPair ranks0243 5)=true :=
  by decide +kernel

private theorem pairs6_0243 : (List.finRange 8).all (ledger0243.rawTestPair ranks0243 6)=true :=
  by decide +kernel

private theorem pairs7_0243 : (List.finRange 8).all (ledger0243.rawTestPair ranks0243 7)=true :=
  by decide +kernel

private theorem tail_0_0243 : ledger0243.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0243 : ledger0243.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0243 : ledger0243.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0243 : ledger0243.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0243 : ledger0243.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0243 : ledger0243.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0243 : ledger0243.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0243 : ledger0243.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0243 : ledger0243.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0243 : ledger0243.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0243 : ledger0243.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0243 : ledger0243.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0243 : ledger0243.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0243 : ledger0243.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0243 : ledger0243.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0243 : ledger0243.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0243 : ledger0243.searchHeader ranks0243=true :=
  ledger0243.header_of_parts ranks0243 checkedSlots0243
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0243.rawTestPair ranks0243 u)) pairs0_0243 pairs1_0243 pairs2_0243 pairs3_0243 pairs4_0243 pairs5_0243 pairs6_0243 pairs7_0243)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0243.tailWindow) tail_0_0243 tail_1_0243 tail_2_0243 tail_3_0243 tail_4_0243 tail_5_0243 tail_6_0243 tail_7_0243 tail_8_0243 tail_9_0243 tail_10_0243 tail_11_0243 tail_12_0243 tail_13_0243 tail_14_0243 tail_15_0243)

private def state0243_0000 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(1,0,2),(7,0,3)],[0,2,4,6],904003584⟩

private theorem verified0243_0000 : state0243_0000.Tested ledger0243 ranks0243 :=
  by decide +kernel

private def state0243_0001 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(1,0,2)],[0,2,4,6,7],705429504⟩

private def saved0243_0001 : PriceSearch.Saved ledger0243 ranks0243 :=
  PriceSearch.Saved.insert state0243_0000 verified0243_0000 (
    PriceSearch.Saved.empty ledger0243 ranks0243)

private theorem verified0243_0001 : state0243_0001.Tested ledger0243 ranks0243 :=
  saved0243_0001.completes state0243_0001 (by decide +kernel)

private def state0243_0002 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(1,0,9)],[0,2,4,6,7],652541952⟩

private theorem verified0243_0002 : state0243_0002.Tested ledger0243 ranks0243 :=
  by decide +kernel

private def state0243_0003 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(1,0,6)],[0,2,4,6,7],647626752⟩

private theorem verified0243_0003 : state0243_0003.Tested ledger0243 ranks0243 :=
  by decide +kernel

private def state0243_0004 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,0,4)],[0,1,2,4,6,7],480509952⟩

private def saved0243_0004 : PriceSearch.Saved ledger0243 ranks0243 :=
  PriceSearch.Saved.insert state0243_0001 verified0243_0001 (
    PriceSearch.Saved.insert state0243_0002 verified0243_0002 (
    PriceSearch.Saved.insert state0243_0003 verified0243_0003 (
    PriceSearch.Saved.empty ledger0243 ranks0243)))

private theorem verified0243_0004 : state0243_0004.Tested ledger0243 ranks0243 :=
  saved0243_0004.completes state0243_0004 (by decide +kernel)

private def state0243_0005 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,0,9)],[0,1,2,4,6,7],430374912⟩

private theorem verified0243_0005 : state0243_0005.Tested ledger0243 ranks0243 :=
  by decide +kernel

private def state0243_0006 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,0,8)],[0,1,2,4,6,7],437256192⟩

private theorem verified0243_0006 : state0243_0006.Tested ledger0243 ranks0243 :=
  by decide +kernel

private def state0243_0007 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],250478592⟩

private def saved0243_0007 : PriceSearch.Saved ledger0243 ranks0243 :=
  PriceSearch.Saved.insert state0243_0004 verified0243_0004 (
    PriceSearch.Saved.insert state0243_0005 verified0243_0005 (
    PriceSearch.Saved.insert state0243_0006 verified0243_0006 (
    PriceSearch.Saved.empty ledger0243 ranks0243)))

private theorem verified0243_0007 : state0243_0007.Tested ledger0243 ranks0243 :=
  saved0243_0007.completes state0243_0007 (by decide +kernel)

private def state0243_0008 : PriceSearch.SearchPosition := ledger0243.rootPosition

private def saved0243_0008 : PriceSearch.Saved ledger0243 ranks0243 :=
  PriceSearch.Saved.insert state0243_0007 verified0243_0007 (
    PriceSearch.Saved.empty ledger0243 ranks0243)

private theorem verified0243_0008 : state0243_0008.Tested ledger0243 ranks0243 :=
  saved0243_0008.completes state0243_0008 (by decide +kernel)

theorem covered0243 : ledger0243.Certificate :=
  ledger0243.certificate_search ranks0243 checkedHeader0243 verified0243_0008

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0241 : ledger0241.sortedSlot ranks0241 0=true :=
  by decide +kernel

private theorem ordered_1_0241 : ledger0241.sortedSlot ranks0241 1=true :=
  by decide +kernel

private theorem ordered_2_0241 : ledger0241.sortedSlot ranks0241 2=true :=
  by decide +kernel

private theorem ordered_3_0241 : ledger0241.sortedSlot ranks0241 3=true :=
  by decide +kernel

private theorem ordered_4_0241 : ledger0241.sortedSlot ranks0241 4=true :=
  by decide +kernel

private theorem ordered_5_0241 : ledger0241.sortedSlot ranks0241 5=true :=
  by decide +kernel

private theorem ordered_6_0241 : ledger0241.sortedSlot ranks0241 6=true :=
  by decide +kernel

private theorem ordered_7_0241 : ledger0241.sortedSlot ranks0241 7=true :=
  by decide +kernel

private theorem names_0_0241 : ledger0241.coveredSlot ranks0241 0=true :=
  by decide +kernel

private theorem names_1_0241 : ledger0241.coveredSlot ranks0241 1=true :=
  by decide +kernel

private theorem names_2_0241 : ledger0241.coveredSlot ranks0241 2=true :=
  by decide +kernel

private theorem names_3_0241 : ledger0241.coveredSlot ranks0241 3=true :=
  by decide +kernel

private theorem names_4_0241 : ledger0241.coveredSlot ranks0241 4=true :=
  by decide +kernel

private theorem names_5_0241 : ledger0241.coveredSlot ranks0241 5=true :=
  by decide +kernel

private theorem names_6_0241 : ledger0241.coveredSlot ranks0241 6=true :=
  by decide +kernel

private theorem names_7_0241 : ledger0241.coveredSlot ranks0241 7=true :=
  by decide +kernel

private theorem checkedSlots0241 : ledger0241.slotChecks ranks0241=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0241.sortedSlot ranks0241 u && ledger0241.coveredSlot ranks0241 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0241,names_0_0241⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0241,names_1_0241⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0241,names_2_0241⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0241,names_3_0241⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0241,names_4_0241⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0241,names_5_0241⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0241,names_6_0241⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0241,names_7_0241⟩)

theorem covered0241 : ledger0241.Certificate :=
  ledger0241.certificate_fixed ranks0241 checkedSlots0241 (by decide +kernel)

private theorem ordered_0_0262 : ledger0262.sortedSlot ranks0262 0=true :=
  by decide +kernel

private theorem ordered_1_0262 : ledger0262.sortedSlot ranks0262 1=true :=
  by decide +kernel

private theorem ordered_2_0262 : ledger0262.sortedSlot ranks0262 2=true :=
  by decide +kernel

private theorem ordered_3_0262 : ledger0262.sortedSlot ranks0262 3=true :=
  by decide +kernel

private theorem ordered_4_0262 : ledger0262.sortedSlot ranks0262 4=true :=
  by decide +kernel

private theorem ordered_5_0262 : ledger0262.sortedSlot ranks0262 5=true :=
  by decide +kernel

private theorem ordered_6_0262 : ledger0262.sortedSlot ranks0262 6=true :=
  by decide +kernel

private theorem ordered_7_0262 : ledger0262.sortedSlot ranks0262 7=true :=
  by decide +kernel

private theorem names_0_0262 : ledger0262.coveredSlot ranks0262 0=true :=
  by decide +kernel

private theorem names_1_0262 : ledger0262.coveredSlot ranks0262 1=true :=
  by decide +kernel

private theorem names_2_0262 : ledger0262.coveredSlot ranks0262 2=true :=
  by decide +kernel

private theorem names_3_0262 : ledger0262.coveredSlot ranks0262 3=true :=
  by decide +kernel

private theorem names_4_0262 : ledger0262.coveredSlot ranks0262 4=true :=
  by decide +kernel

private theorem names_5_0262 : ledger0262.coveredSlot ranks0262 5=true :=
  by decide +kernel

private theorem names_6_0262 : ledger0262.coveredSlot ranks0262 6=true :=
  by decide +kernel

private theorem names_7_0262 : ledger0262.coveredSlot ranks0262 7=true :=
  by decide +kernel

private theorem checkedSlots0262 : ledger0262.slotChecks ranks0262=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0262.sortedSlot ranks0262 u && ledger0262.coveredSlot ranks0262 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0262,names_0_0262⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0262,names_1_0262⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0262,names_2_0262⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0262,names_3_0262⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0262,names_4_0262⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0262,names_5_0262⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0262,names_6_0262⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0262,names_7_0262⟩)

theorem covered0262 : ledger0262.Certificate :=
  ledger0262.certificate_fixed ranks0262 checkedSlots0262 (by decide +kernel)

end Levine.BookPair.PriceChecks
