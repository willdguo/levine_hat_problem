import Levine.BookPairPriceData.Part069
import Levine.BookPairPriceData.Part071
import Levine.BookPairPriceData.Part079
import Levine.BookPairPriceRankData.Part069
import Levine.BookPairPriceRankData.Part071
import Levine.BookPairPriceRankData.Part079
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8147 : ledger8147.sortedSlot ranks8147 0=true :=
  by decide +kernel

private theorem ordered_1_8147 : ledger8147.sortedSlot ranks8147 1=true :=
  by decide +kernel

private theorem ordered_2_8147 : ledger8147.sortedSlot ranks8147 2=true :=
  by decide +kernel

private theorem ordered_3_8147 : ledger8147.sortedSlot ranks8147 3=true :=
  by decide +kernel

private theorem ordered_4_8147 : ledger8147.sortedSlot ranks8147 4=true :=
  by decide +kernel

private theorem ordered_5_8147 : ledger8147.sortedSlot ranks8147 5=true :=
  by decide +kernel

private theorem ordered_6_8147 : ledger8147.sortedSlot ranks8147 6=true :=
  by decide +kernel

private theorem ordered_7_8147 : ledger8147.sortedSlot ranks8147 7=true :=
  by decide +kernel

private theorem names_0_8147 : ledger8147.coveredSlot ranks8147 0=true :=
  by decide +kernel

private theorem names_1_8147 : ledger8147.coveredSlot ranks8147 1=true :=
  by decide +kernel

private theorem names_2_8147 : ledger8147.coveredSlot ranks8147 2=true :=
  by decide +kernel

private theorem names_3_8147 : ledger8147.coveredSlot ranks8147 3=true :=
  by decide +kernel

private theorem names_4_8147 : ledger8147.coveredSlot ranks8147 4=true :=
  by decide +kernel

private theorem names_5_8147 : ledger8147.coveredSlot ranks8147 5=true :=
  by decide +kernel

private theorem names_6_8147 : ledger8147.coveredSlot ranks8147 6=true :=
  by decide +kernel

private theorem names_7_8147 : ledger8147.coveredSlot ranks8147 7=true :=
  by decide +kernel

private theorem checkedSlots8147 : ledger8147.slotChecks ranks8147=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8147.sortedSlot ranks8147 u && ledger8147.coveredSlot ranks8147 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8147,names_0_8147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8147,names_1_8147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8147,names_2_8147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8147,names_3_8147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8147,names_4_8147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8147,names_5_8147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8147,names_6_8147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8147,names_7_8147⟩)

private theorem pairs0_8147 : (List.finRange 8).all (ledger8147.rawTestPair ranks8147 0)=true :=
  by decide +kernel

private theorem pairs1_8147 : (List.finRange 8).all (ledger8147.rawTestPair ranks8147 1)=true :=
  by decide +kernel

private theorem pairs2_8147 : (List.finRange 8).all (ledger8147.rawTestPair ranks8147 2)=true :=
  by decide +kernel

private theorem pairs3_8147 : (List.finRange 8).all (ledger8147.rawTestPair ranks8147 3)=true :=
  by decide +kernel

private theorem pairs4_8147 : (List.finRange 8).all (ledger8147.rawTestPair ranks8147 4)=true :=
  by decide +kernel

private theorem pairs5_8147 : (List.finRange 8).all (ledger8147.rawTestPair ranks8147 5)=true :=
  by decide +kernel

private theorem pairs6_8147 : (List.finRange 8).all (ledger8147.rawTestPair ranks8147 6)=true :=
  by decide +kernel

private theorem pairs7_8147 : (List.finRange 8).all (ledger8147.rawTestPair ranks8147 7)=true :=
  by decide +kernel

private theorem tail_0_8147 : ledger8147.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8147 : ledger8147.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8147 : ledger8147.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8147 : ledger8147.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8147 : ledger8147.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8147 : ledger8147.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8147 : ledger8147.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8147 : ledger8147.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8147 : ledger8147.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8147 : ledger8147.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8147 : ledger8147.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8147 : ledger8147.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8147 : ledger8147.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8147 : ledger8147.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8147 : ledger8147.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8147 : ledger8147.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8147 : ledger8147.searchHeader ranks8147=true :=
  ledger8147.header_of_parts ranks8147 checkedSlots8147
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8147.rawTestPair ranks8147 u)) pairs0_8147 pairs1_8147 pairs2_8147 pairs3_8147 pairs4_8147 pairs5_8147 pairs6_8147 pairs7_8147)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8147.tailWindow) tail_0_8147 tail_1_8147 tail_2_8147 tail_3_8147 tail_4_8147 tail_5_8147 tail_6_8147 tail_7_8147 tail_8_8147 tail_9_8147 tail_10_8147 tail_11_8147 tail_12_8147 tail_13_8147 tail_14_8147 tail_15_8147)

theorem covered8147 : ledger8147.Certificate :=
  ledger8147.certificate_search ranks8147 checkedHeader8147 (by decide +kernel)

private theorem ordered_0_8143 : ledger8143.sortedSlot ranks8143 0=true :=
  by decide +kernel

private theorem ordered_1_8143 : ledger8143.sortedSlot ranks8143 1=true :=
  by decide +kernel

private theorem ordered_2_8143 : ledger8143.sortedSlot ranks8143 2=true :=
  by decide +kernel

private theorem ordered_3_8143 : ledger8143.sortedSlot ranks8143 3=true :=
  by decide +kernel

private theorem ordered_4_8143 : ledger8143.sortedSlot ranks8143 4=true :=
  by decide +kernel

private theorem ordered_5_8143 : ledger8143.sortedSlot ranks8143 5=true :=
  by decide +kernel

private theorem ordered_6_8143 : ledger8143.sortedSlot ranks8143 6=true :=
  by decide +kernel

private theorem ordered_7_8143 : ledger8143.sortedSlot ranks8143 7=true :=
  by decide +kernel

private theorem names_0_8143 : ledger8143.coveredSlot ranks8143 0=true :=
  by decide +kernel

private theorem names_1_8143 : ledger8143.coveredSlot ranks8143 1=true :=
  by decide +kernel

private theorem names_2_8143 : ledger8143.coveredSlot ranks8143 2=true :=
  by decide +kernel

private theorem names_3_8143 : ledger8143.coveredSlot ranks8143 3=true :=
  by decide +kernel

private theorem names_4_8143 : ledger8143.coveredSlot ranks8143 4=true :=
  by decide +kernel

private theorem names_5_8143 : ledger8143.coveredSlot ranks8143 5=true :=
  by decide +kernel

private theorem names_6_8143 : ledger8143.coveredSlot ranks8143 6=true :=
  by decide +kernel

private theorem names_7_8143 : ledger8143.coveredSlot ranks8143 7=true :=
  by decide +kernel

private theorem checkedSlots8143 : ledger8143.slotChecks ranks8143=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8143.sortedSlot ranks8143 u && ledger8143.coveredSlot ranks8143 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8143,names_0_8143⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8143,names_1_8143⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8143,names_2_8143⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8143,names_3_8143⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8143,names_4_8143⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8143,names_5_8143⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8143,names_6_8143⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8143,names_7_8143⟩)

private theorem pair0_1_8143 : ledger8143.rawTestPair ranks8143 0 1=true :=
  by decide +kernel

private theorem pair0_2_8143 : ledger8143.rawTestPair ranks8143 0 2=true :=
  by decide +kernel

private theorem pair0_3_8143 : ledger8143.rawTestPair ranks8143 0 3=true :=
  by decide +kernel

private theorem pairs0_8143 : (List.finRange 8).all (ledger8143.rawTestPair ranks8143 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8143.rawTestPair ranks8143 0)
    (by decide +kernel) pair0_1_8143 pair0_2_8143 pair0_3_8143 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_8143 : (List.finRange 8).all (ledger8143.rawTestPair ranks8143 1)=true :=
  by decide +kernel

private theorem pairs2_8143 : (List.finRange 8).all (ledger8143.rawTestPair ranks8143 2)=true :=
  by decide +kernel

private theorem pairs3_8143 : (List.finRange 8).all (ledger8143.rawTestPair ranks8143 3)=true :=
  by decide +kernel

private theorem pairs4_8143 : (List.finRange 8).all (ledger8143.rawTestPair ranks8143 4)=true :=
  by decide +kernel

private theorem pairs5_8143 : (List.finRange 8).all (ledger8143.rawTestPair ranks8143 5)=true :=
  by decide +kernel

private theorem pairs6_8143 : (List.finRange 8).all (ledger8143.rawTestPair ranks8143 6)=true :=
  by decide +kernel

private theorem pairs7_8143 : (List.finRange 8).all (ledger8143.rawTestPair ranks8143 7)=true :=
  by decide +kernel

private theorem tail_0_8143 : ledger8143.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8143 : ledger8143.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8143 : ledger8143.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8143 : ledger8143.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8143 : ledger8143.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8143 : ledger8143.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8143 : ledger8143.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8143 : ledger8143.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8143 : ledger8143.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8143 : ledger8143.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8143 : ledger8143.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8143 : ledger8143.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8143 : ledger8143.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8143 : ledger8143.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8143 : ledger8143.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8143 : ledger8143.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8143 : ledger8143.searchHeader ranks8143=true :=
  ledger8143.header_of_parts ranks8143 checkedSlots8143
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8143.rawTestPair ranks8143 u)) pairs0_8143 pairs1_8143 pairs2_8143 pairs3_8143 pairs4_8143 pairs5_8143 pairs6_8143 pairs7_8143)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8143.tailWindow) tail_0_8143 tail_1_8143 tail_2_8143 tail_3_8143 tail_4_8143 tail_5_8143 tail_6_8143 tail_7_8143 tail_8_8143 tail_9_8143 tail_10_8143 tail_11_8143 tail_12_8143 tail_13_8143 tail_14_8143 tail_15_8143)

private def state8143_0000 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(3,0,2)],[0,2,4,5,6,7],477233152⟩

private theorem verified8143_0000 : state8143_0000.Tested ledger8143 ranks8143 :=
  by decide +kernel

private def state8143_0001 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,1)],[0,2,3,4,5,6,7],250806272⟩

private def saved8143_0001 : PriceSearch.Saved ledger8143 ranks8143 :=
  PriceSearch.Saved.insert state8143_0000 verified8143_0000 (
    PriceSearch.Saved.empty ledger8143 ranks8143)

private theorem verified8143_0001 : state8143_0001.Tested ledger8143 ranks8143 :=
  saved8143_0001.completes state8143_0001 (by decide +kernel)

private def state8143_0002 : PriceSearch.SearchPosition := ledger8143.rootPosition

private def saved8143_0002 : PriceSearch.Saved ledger8143 ranks8143 :=
  PriceSearch.Saved.insert state8143_0001 verified8143_0001 (
    PriceSearch.Saved.empty ledger8143 ranks8143)

private theorem verified8143_0002 : state8143_0002.Tested ledger8143 ranks8143 :=
  saved8143_0002.completes state8143_0002 (by decide +kernel)

theorem covered8143 : ledger8143.Certificate :=
  ledger8143.certificate_search ranks8143 checkedHeader8143 verified8143_0002

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8140 : ledger8140.sortedSlot ranks8140 0=true :=
  by decide +kernel

private theorem ordered_1_8140 : ledger8140.sortedSlot ranks8140 1=true :=
  by decide +kernel

private theorem ordered_2_8140 : ledger8140.sortedSlot ranks8140 2=true :=
  by decide +kernel

private theorem ordered_3_8140 : ledger8140.sortedSlot ranks8140 3=true :=
  by decide +kernel

private theorem ordered_4_8140 : ledger8140.sortedSlot ranks8140 4=true :=
  by decide +kernel

private theorem ordered_5_8140 : ledger8140.sortedSlot ranks8140 5=true :=
  by decide +kernel

private theorem ordered_6_8140 : ledger8140.sortedSlot ranks8140 6=true :=
  by decide +kernel

private theorem ordered_7_8140 : ledger8140.sortedSlot ranks8140 7=true :=
  by decide +kernel

private theorem names_0_8140 : ledger8140.coveredSlot ranks8140 0=true :=
  by decide +kernel

private theorem names_1_8140 : ledger8140.coveredSlot ranks8140 1=true :=
  by decide +kernel

private theorem names_2_8140 : ledger8140.coveredSlot ranks8140 2=true :=
  by decide +kernel

private theorem names_3_8140 : ledger8140.coveredSlot ranks8140 3=true :=
  by decide +kernel

private theorem names_4_8140 : ledger8140.coveredSlot ranks8140 4=true :=
  by decide +kernel

private theorem names_5_8140 : ledger8140.coveredSlot ranks8140 5=true :=
  by decide +kernel

private theorem names_6_8140 : ledger8140.coveredSlot ranks8140 6=true :=
  by decide +kernel

private theorem names_7_8140 : ledger8140.coveredSlot ranks8140 7=true :=
  by decide +kernel

private theorem checkedSlots8140 : ledger8140.slotChecks ranks8140=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8140.sortedSlot ranks8140 u && ledger8140.coveredSlot ranks8140 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8140,names_0_8140⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8140,names_1_8140⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8140,names_2_8140⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8140,names_3_8140⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8140,names_4_8140⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8140,names_5_8140⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8140,names_6_8140⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8140,names_7_8140⟩)

private theorem pair0_1_8140 : ledger8140.rawTestPair ranks8140 0 1=true :=
  by decide +kernel

private theorem pair0_2_8140 : ledger8140.rawTestPair ranks8140 0 2=true :=
  by decide +kernel

private theorem pair0_4_8140 : ledger8140.rawTestPair ranks8140 0 4=true :=
  by decide +kernel

private theorem pair0_5_8140 : ledger8140.rawTestPair ranks8140 0 5=true :=
  by decide +kernel

private theorem pair0_6_8140 : ledger8140.rawTestPair ranks8140 0 6=true :=
  by decide +kernel

private theorem pair0_7_8140 : ledger8140.rawTestPair ranks8140 0 7=true :=
  by decide +kernel

private theorem pairs0_8140 : (List.finRange 8).all (ledger8140.rawTestPair ranks8140 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8140.rawTestPair ranks8140 0)
    (by decide +kernel) pair0_1_8140 pair0_2_8140 (by decide +kernel) pair0_4_8140 pair0_5_8140 pair0_6_8140 pair0_7_8140

private theorem pairs1_8140 : (List.finRange 8).all (ledger8140.rawTestPair ranks8140 1)=true :=
  by decide +kernel

private theorem pairs2_8140 : (List.finRange 8).all (ledger8140.rawTestPair ranks8140 2)=true :=
  by decide +kernel

private theorem pairs3_8140 : (List.finRange 8).all (ledger8140.rawTestPair ranks8140 3)=true :=
  by decide +kernel

private theorem pairs4_8140 : (List.finRange 8).all (ledger8140.rawTestPair ranks8140 4)=true :=
  by decide +kernel

private theorem pairs5_8140 : (List.finRange 8).all (ledger8140.rawTestPair ranks8140 5)=true :=
  by decide +kernel

private theorem pairs6_8140 : (List.finRange 8).all (ledger8140.rawTestPair ranks8140 6)=true :=
  by decide +kernel

private theorem pairs7_8140 : (List.finRange 8).all (ledger8140.rawTestPair ranks8140 7)=true :=
  by decide +kernel

private theorem tail_0_8140 : ledger8140.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8140 : ledger8140.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8140 : ledger8140.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8140 : ledger8140.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8140 : ledger8140.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8140 : ledger8140.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8140 : ledger8140.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8140 : ledger8140.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8140 : ledger8140.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8140 : ledger8140.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8140 : ledger8140.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8140 : ledger8140.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8140 : ledger8140.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8140 : ledger8140.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8140 : ledger8140.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8140 : ledger8140.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8140 : ledger8140.searchHeader ranks8140=true :=
  ledger8140.header_of_parts ranks8140 checkedSlots8140
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8140.rawTestPair ranks8140 u)) pairs0_8140 pairs1_8140 pairs2_8140 pairs3_8140 pairs4_8140 pairs5_8140 pairs6_8140 pairs7_8140)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8140.tailWindow) tail_0_8140 tail_1_8140 tail_2_8140 tail_3_8140 tail_4_8140 tail_5_8140 tail_6_8140 tail_7_8140 tail_8_8140 tail_9_8140 tail_10_8140 tail_11_8140 tail_12_8140 tail_13_8140 tail_14_8140 tail_15_8140)

private def state8140_0000 : PriceSearch.SearchPosition := ⟨5,9,[(4,0,3),(6,0,5),(5,0,4)],[0,1,2,3,7],705257472⟩

private theorem verified8140_0000 : state8140_0000.Tested ledger8140 ranks8140 :=
  by decide +kernel

private def state8140_0001 : PriceSearch.SearchPosition := ⟨6,9,[(4,0,3),(6,0,5)],[0,1,2,3,5,7],474120192⟩

private def saved8140_0001 : PriceSearch.Saved ledger8140 ranks8140 :=
  PriceSearch.Saved.insert state8140_0000 verified8140_0000 (
    PriceSearch.Saved.empty ledger8140 ranks8140)

private theorem verified8140_0001 : state8140_0001.Tested ledger8140 ranks8140 :=
  saved8140_0001.completes state8140_0001 (by decide +kernel)

private def state8140_0002 : PriceSearch.SearchPosition := ⟨6,10,[(4,0,3),(6,0,9)],[0,1,2,3,5,7],429355008⟩

private theorem verified8140_0002 : state8140_0002.Tested ledger8140 ranks8140 :=
  by decide +kernel

private def state8140_0003 : PriceSearch.SearchPosition := ⟨7,9,[(4,0,3)],[0,1,2,3,5,6,7],253919232⟩

private def saved8140_0003 : PriceSearch.Saved ledger8140 ranks8140 :=
  PriceSearch.Saved.insert state8140_0001 verified8140_0001 (
    PriceSearch.Saved.insert state8140_0002 verified8140_0002 (
    PriceSearch.Saved.empty ledger8140 ranks8140))

private theorem verified8140_0003 : state8140_0003.Tested ledger8140 ranks8140 :=
  saved8140_0003.completes state8140_0003 (by decide +kernel)

private def state8140_0004 : PriceSearch.SearchPosition := ⟨7,9,[(4,0,6)],[0,1,2,3,5,6,7],214720512⟩

private theorem verified8140_0004 : state8140_0004.Tested ledger8140 ranks8140 :=
  by decide +kernel

private def state8140_0005 : PriceSearch.SearchPosition := ⟨7,9,[(4,0,8)],[0,1,2,3,5,6,7],196927488⟩

private theorem verified8140_0005 : state8140_0005.Tested ledger8140 ranks8140 :=
  by decide +kernel

private def state8140_0006 : PriceSearch.SearchPosition := ⟨7,10,[(4,0,9)],[0,1,2,3,5,6,7],211894272⟩

private theorem verified8140_0006 : state8140_0006.Tested ledger8140 ranks8140 :=
  by decide +kernel

private def state8140_0007 : PriceSearch.SearchPosition := ⟨7,9,[(4,0,4)],[0,1,2,3,5,6,7],210788352⟩

private theorem verified8140_0007 : state8140_0007.Tested ledger8140 ranks8140 :=
  by decide +kernel

private def state8140_0008 : PriceSearch.SearchPosition := ledger8140.rootPosition

private def saved8140_0008 : PriceSearch.Saved ledger8140 ranks8140 :=
  PriceSearch.Saved.insert state8140_0003 verified8140_0003 (
    PriceSearch.Saved.insert state8140_0004 verified8140_0004 (
    PriceSearch.Saved.insert state8140_0005 verified8140_0005 (
    PriceSearch.Saved.insert state8140_0006 verified8140_0006 (
    PriceSearch.Saved.insert state8140_0007 verified8140_0007 (
    PriceSearch.Saved.empty ledger8140 ranks8140)))))

private theorem verified8140_0008 : state8140_0008.Tested ledger8140 ranks8140 :=
  saved8140_0008.completes state8140_0008 (by decide +kernel)

theorem covered8140 : ledger8140.Certificate :=
  ledger8140.certificate_search ranks8140 checkedHeader8140 verified8140_0008

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8138 : ledger8138.sortedSlot ranks8138 0=true :=
  by decide +kernel

private theorem ordered_1_8138 : ledger8138.sortedSlot ranks8138 1=true :=
  by decide +kernel

private theorem ordered_2_8138 : ledger8138.sortedSlot ranks8138 2=true :=
  by decide +kernel

private theorem ordered_3_8138 : ledger8138.sortedSlot ranks8138 3=true :=
  by decide +kernel

private theorem ordered_4_8138 : ledger8138.sortedSlot ranks8138 4=true :=
  by decide +kernel

private theorem ordered_5_8138 : ledger8138.sortedSlot ranks8138 5=true :=
  by decide +kernel

private theorem ordered_6_8138 : ledger8138.sortedSlot ranks8138 6=true :=
  by decide +kernel

private theorem ordered_7_8138 : ledger8138.sortedSlot ranks8138 7=true :=
  by decide +kernel

private theorem names_0_8138 : ledger8138.coveredSlot ranks8138 0=true :=
  by decide +kernel

private theorem names_1_8138 : ledger8138.coveredSlot ranks8138 1=true :=
  by decide +kernel

private theorem names_2_8138 : ledger8138.coveredSlot ranks8138 2=true :=
  by decide +kernel

private theorem names_3_8138 : ledger8138.coveredSlot ranks8138 3=true :=
  by decide +kernel

private theorem names_4_8138 : ledger8138.coveredSlot ranks8138 4=true :=
  by decide +kernel

private theorem names_5_8138 : ledger8138.coveredSlot ranks8138 5=true :=
  by decide +kernel

private theorem names_6_8138 : ledger8138.coveredSlot ranks8138 6=true :=
  by decide +kernel

private theorem names_7_8138 : ledger8138.coveredSlot ranks8138 7=true :=
  by decide +kernel

private theorem checkedSlots8138 : ledger8138.slotChecks ranks8138=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8138.sortedSlot ranks8138 u && ledger8138.coveredSlot ranks8138 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8138,names_0_8138⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8138,names_1_8138⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8138,names_2_8138⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8138,names_3_8138⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8138,names_4_8138⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8138,names_5_8138⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8138,names_6_8138⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8138,names_7_8138⟩)

private theorem pair0_1_8138 : ledger8138.rawTestPair ranks8138 0 1=true :=
  by decide +kernel

private theorem pair0_2_8138 : ledger8138.rawTestPair ranks8138 0 2=true :=
  by decide +kernel

private theorem pair0_3_8138 : ledger8138.rawTestPair ranks8138 0 3=true :=
  by decide +kernel

private theorem pair0_4_8138 : ledger8138.rawTestPair ranks8138 0 4=true :=
  by decide +kernel

private theorem pair0_5_8138 : ledger8138.rawTestPair ranks8138 0 5=true :=
  by decide +kernel

private theorem pair0_6_8138 : ledger8138.rawTestPair ranks8138 0 6=true :=
  by decide +kernel

private theorem pair0_7_8138 : ledger8138.rawTestPair ranks8138 0 7=true :=
  by decide +kernel

private theorem pairs0_8138 : (List.finRange 8).all (ledger8138.rawTestPair ranks8138 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8138.rawTestPair ranks8138 0)
    (by decide +kernel) pair0_1_8138 pair0_2_8138 pair0_3_8138 pair0_4_8138 pair0_5_8138 pair0_6_8138 pair0_7_8138

private theorem pairs1_8138 : (List.finRange 8).all (ledger8138.rawTestPair ranks8138 1)=true :=
  by decide +kernel

private theorem pairs2_8138 : (List.finRange 8).all (ledger8138.rawTestPair ranks8138 2)=true :=
  by decide +kernel

private theorem pairs3_8138 : (List.finRange 8).all (ledger8138.rawTestPair ranks8138 3)=true :=
  by decide +kernel

private theorem pairs4_8138 : (List.finRange 8).all (ledger8138.rawTestPair ranks8138 4)=true :=
  by decide +kernel

private theorem pairs5_8138 : (List.finRange 8).all (ledger8138.rawTestPair ranks8138 5)=true :=
  by decide +kernel

private theorem pairs6_8138 : (List.finRange 8).all (ledger8138.rawTestPair ranks8138 6)=true :=
  by decide +kernel

private theorem pairs7_8138 : (List.finRange 8).all (ledger8138.rawTestPair ranks8138 7)=true :=
  by decide +kernel

private theorem tail_0_8138 : ledger8138.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8138 : ledger8138.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8138 : ledger8138.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8138 : ledger8138.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8138 : ledger8138.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8138 : ledger8138.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8138 : ledger8138.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8138 : ledger8138.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8138 : ledger8138.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8138 : ledger8138.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8138 : ledger8138.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8138 : ledger8138.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8138 : ledger8138.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8138 : ledger8138.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8138 : ledger8138.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8138 : ledger8138.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8138 : ledger8138.searchHeader ranks8138=true :=
  ledger8138.header_of_parts ranks8138 checkedSlots8138
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8138.rawTestPair ranks8138 u)) pairs0_8138 pairs1_8138 pairs2_8138 pairs3_8138 pairs4_8138 pairs5_8138 pairs6_8138 pairs7_8138)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8138.tailWindow) tail_0_8138 tail_1_8138 tail_2_8138 tail_3_8138 tail_4_8138 tail_5_8138 tail_6_8138 tail_7_8138 tail_8_8138 tail_9_8138 tail_10_8138 tail_11_8138 tail_12_8138 tail_13_8138 tail_14_8138 tail_15_8138)

private def state8138_0000 : PriceSearch.SearchPosition := ⟨5,8,[(4,0,3),(5,0,4),(6,0,5)],[0,1,2,3,7],732168192⟩

private theorem verified8138_0000 : state8138_0000.Tested ledger8138 ranks8138 :=
  by decide +kernel

private def state8138_0001 : PriceSearch.SearchPosition := ⟨6,8,[(4,0,3),(5,0,4)],[0,1,2,3,6,7],500170752⟩

private def saved8138_0001 : PriceSearch.Saved ledger8138 ranks8138 :=
  PriceSearch.Saved.insert state8138_0000 verified8138_0000 (
    PriceSearch.Saved.empty ledger8138 ranks8138)

private theorem verified8138_0001 : state8138_0001.Tested ledger8138 ranks8138 :=
  saved8138_0001.completes state8138_0001 (by decide +kernel)

private def state8138_0002 : PriceSearch.SearchPosition := ⟨6,9,[(4,0,3),(5,0,8)],[0,1,2,3,6,7],451018752⟩

private theorem verified8138_0002 : state8138_0002.Tested ledger8138 ranks8138 :=
  by decide +kernel

private def state8138_0003 : PriceSearch.SearchPosition := ⟨6,8,[(4,0,3),(5,0,2)],[0,1,2,3,6,7],456916992⟩

private theorem verified8138_0003 : state8138_0003.Tested ledger8138 ranks8138 :=
  by decide +kernel

private def state8138_0004 : PriceSearch.SearchPosition := ⟨6,8,[(4,0,3),(5,0,6)],[0,1,2,3,6,7],447086592⟩

private theorem verified8138_0004 : state8138_0004.Tested ledger8138 ranks8138 :=
  by decide +kernel

private def state8138_0005 : PriceSearch.SearchPosition := ⟨6,8,[(4,0,3),(5,0,7)],[0,1,2,3,6,7],441188352⟩

private theorem verified8138_0005 : state8138_0005.Tested ledger8138 ranks8138 :=
  by decide +kernel

private def state8138_0006 : PriceSearch.SearchPosition := ⟨6,8,[(4,0,3),(5,0,3)],[0,1,2,3,6,7],439222272⟩

private theorem verified8138_0006 : state8138_0006.Tested ledger8138 ranks8138 :=
  by decide +kernel

private def state8138_0007 : PriceSearch.SearchPosition := ⟨7,8,[(4,0,3)],[0,1,2,3,5,6,7],260308992⟩

private def saved8138_0007 : PriceSearch.Saved ledger8138 ranks8138 :=
  PriceSearch.Saved.insert state8138_0001 verified8138_0001 (
    PriceSearch.Saved.insert state8138_0002 verified8138_0002 (
    PriceSearch.Saved.insert state8138_0003 verified8138_0003 (
    PriceSearch.Saved.insert state8138_0004 verified8138_0004 (
    PriceSearch.Saved.insert state8138_0005 verified8138_0005 (
    PriceSearch.Saved.insert state8138_0006 verified8138_0006 (
    PriceSearch.Saved.empty ledger8138 ranks8138))))))

private theorem verified8138_0007 : state8138_0007.Tested ledger8138 ranks8138 :=
  saved8138_0007.completes state8138_0007 (by decide +kernel)

private def state8138_0008 : PriceSearch.SearchPosition := ⟨7,9,[(4,0,8)],[0,1,2,3,5,6,7],215089152⟩

private theorem verified8138_0008 : state8138_0008.Tested ledger8138 ranks8138 :=
  by decide +kernel

private def state8138_0009 : PriceSearch.SearchPosition := ⟨7,8,[(4,0,2)],[0,1,2,3,5,6,7],217055232⟩

private theorem verified8138_0009 : state8138_0009.Tested ledger8138 ranks8138 :=
  by decide +kernel

private def state8138_0010 : PriceSearch.SearchPosition := ⟨7,8,[(4,0,5)],[0,1,2,3,5,6,7],207224832⟩

private theorem verified8138_0010 : state8138_0010.Tested ledger8138 ranks8138 :=
  by decide +kernel

private def state8138_0011 : PriceSearch.SearchPosition := ⟨7,8,[(4,0,4)],[0,1,2,3,5,6,7],207224832⟩

private theorem verified8138_0011 : state8138_0011.Tested ledger8138 ranks8138 :=
  by decide +kernel

private def state8138_0012 : PriceSearch.SearchPosition := ⟨7,8,[(4,0,7)],[0,1,2,3,5,6,7],205258752⟩

private theorem verified8138_0012 : state8138_0012.Tested ledger8138 ranks8138 :=
  by decide +kernel

private def state8138_0013 : PriceSearch.SearchPosition := ⟨7,8,[(4,0,6)],[0,1,2,3,5,6,7],217055232⟩

private theorem verified8138_0013 : state8138_0013.Tested ledger8138 ranks8138 :=
  by decide +kernel

private def state8138_0014 : PriceSearch.SearchPosition := ⟨7,8,[(4,0,1)],[0,1,2,3,5,6,7],203292672⟩

private theorem verified8138_0014 : state8138_0014.Tested ledger8138 ranks8138 :=
  by decide +kernel

private def state8138_0015 : PriceSearch.SearchPosition := ledger8138.rootPosition

private def saved8138_0015 : PriceSearch.Saved ledger8138 ranks8138 :=
  PriceSearch.Saved.insert state8138_0007 verified8138_0007 (
    PriceSearch.Saved.insert state8138_0008 verified8138_0008 (
    PriceSearch.Saved.insert state8138_0009 verified8138_0009 (
    PriceSearch.Saved.insert state8138_0010 verified8138_0010 (
    PriceSearch.Saved.insert state8138_0011 verified8138_0011 (
    PriceSearch.Saved.insert state8138_0012 verified8138_0012 (
    PriceSearch.Saved.insert state8138_0013 verified8138_0013 (
    PriceSearch.Saved.insert state8138_0014 verified8138_0014 (
    PriceSearch.Saved.empty ledger8138 ranks8138))))))))

private theorem verified8138_0015 : state8138_0015.Tested ledger8138 ranks8138 :=
  saved8138_0015.completes state8138_0015 (by decide +kernel)

theorem covered8138 : ledger8138.Certificate :=
  ledger8138.certificate_search ranks8138 checkedHeader8138 verified8138_0015

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8146 : ledger8146.sortedSlot ranks8146 0=true :=
  by decide +kernel

private theorem ordered_1_8146 : ledger8146.sortedSlot ranks8146 1=true :=
  by decide +kernel

private theorem ordered_2_8146 : ledger8146.sortedSlot ranks8146 2=true :=
  by decide +kernel

private theorem ordered_3_8146 : ledger8146.sortedSlot ranks8146 3=true :=
  by decide +kernel

private theorem ordered_4_8146 : ledger8146.sortedSlot ranks8146 4=true :=
  by decide +kernel

private theorem ordered_5_8146 : ledger8146.sortedSlot ranks8146 5=true :=
  by decide +kernel

private theorem ordered_6_8146 : ledger8146.sortedSlot ranks8146 6=true :=
  by decide +kernel

private theorem ordered_7_8146 : ledger8146.sortedSlot ranks8146 7=true :=
  by decide +kernel

private theorem names_0_8146 : ledger8146.coveredSlot ranks8146 0=true :=
  by decide +kernel

private theorem names_1_8146 : ledger8146.coveredSlot ranks8146 1=true :=
  by decide +kernel

private theorem names_2_8146 : ledger8146.coveredSlot ranks8146 2=true :=
  by decide +kernel

private theorem names_3_8146 : ledger8146.coveredSlot ranks8146 3=true :=
  by decide +kernel

private theorem names_4_8146 : ledger8146.coveredSlot ranks8146 4=true :=
  by decide +kernel

private theorem names_5_8146 : ledger8146.coveredSlot ranks8146 5=true :=
  by decide +kernel

private theorem names_6_8146 : ledger8146.coveredSlot ranks8146 6=true :=
  by decide +kernel

private theorem names_7_8146 : ledger8146.coveredSlot ranks8146 7=true :=
  by decide +kernel

private theorem checkedSlots8146 : ledger8146.slotChecks ranks8146=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8146.sortedSlot ranks8146 u && ledger8146.coveredSlot ranks8146 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8146,names_0_8146⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8146,names_1_8146⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8146,names_2_8146⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8146,names_3_8146⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8146,names_4_8146⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8146,names_5_8146⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8146,names_6_8146⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8146,names_7_8146⟩)

private theorem pairs0_8146 : (List.finRange 8).all (ledger8146.rawTestPair ranks8146 0)=true :=
  by decide +kernel

private theorem pairs1_8146 : (List.finRange 8).all (ledger8146.rawTestPair ranks8146 1)=true :=
  by decide +kernel

private theorem pairs2_8146 : (List.finRange 8).all (ledger8146.rawTestPair ranks8146 2)=true :=
  by decide +kernel

private theorem pairs3_8146 : (List.finRange 8).all (ledger8146.rawTestPair ranks8146 3)=true :=
  by decide +kernel

private theorem pairs4_8146 : (List.finRange 8).all (ledger8146.rawTestPair ranks8146 4)=true :=
  by decide +kernel

private theorem pairs5_8146 : (List.finRange 8).all (ledger8146.rawTestPair ranks8146 5)=true :=
  by decide +kernel

private theorem pairs6_8146 : (List.finRange 8).all (ledger8146.rawTestPair ranks8146 6)=true :=
  by decide +kernel

private theorem pairs7_8146 : (List.finRange 8).all (ledger8146.rawTestPair ranks8146 7)=true :=
  by decide +kernel

private theorem tail_0_8146 : ledger8146.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8146 : ledger8146.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8146 : ledger8146.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8146 : ledger8146.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8146 : ledger8146.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8146 : ledger8146.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8146 : ledger8146.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8146 : ledger8146.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8146 : ledger8146.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8146 : ledger8146.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8146 : ledger8146.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8146 : ledger8146.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8146 : ledger8146.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8146 : ledger8146.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8146 : ledger8146.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8146 : ledger8146.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8146 : ledger8146.searchHeader ranks8146=true :=
  ledger8146.header_of_parts ranks8146 checkedSlots8146
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8146.rawTestPair ranks8146 u)) pairs0_8146 pairs1_8146 pairs2_8146 pairs3_8146 pairs4_8146 pairs5_8146 pairs6_8146 pairs7_8146)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8146.tailWindow) tail_0_8146 tail_1_8146 tail_2_8146 tail_3_8146 tail_4_8146 tail_5_8146 tail_6_8146 tail_7_8146 tail_8_8146 tail_9_8146 tail_10_8146 tail_11_8146 tail_12_8146 tail_13_8146 tail_14_8146 tail_15_8146)

private def state8146_0000 : PriceSearch.SearchPosition := ⟨5,11,[(7,0,7),(1,0,1),(2,0,2)],[0,3,4,5,6],701620224⟩

private theorem verified8146_0000 : state8146_0000.Tested ledger8146 ranks8146 :=
  by decide +kernel

private def state8146_0001 : PriceSearch.SearchPosition := ⟨5,11,[(7,0,7),(1,0,1),(2,0,4)],[0,3,4,5,6],648044544⟩

private theorem verified8146_0001 : state8146_0001.Tested ledger8146 ranks8146 :=
  by decide +kernel

private def state8146_0002 : PriceSearch.SearchPosition := ⟨5,11,[(7,0,7),(1,0,1),(2,0,6)],[0,3,4,5,6],645402624⟩

private theorem verified8146_0002 : state8146_0002.Tested ledger8146 ranks8146 :=
  by decide +kernel

private def state8146_0003 : PriceSearch.SearchPosition := ⟨5,11,[(7,0,7),(1,0,1),(2,0,9)],[0,3,4,5,6],642023424⟩

private theorem verified8146_0003 : state8146_0003.Tested ledger8146 ranks8146 :=
  by decide +kernel

private def state8146_0004 : PriceSearch.SearchPosition := ⟨6,11,[(7,0,7),(1,0,1)],[0,2,3,4,5,6],470298624⟩

private def saved8146_0004 : PriceSearch.Saved ledger8146 ranks8146 :=
  PriceSearch.Saved.insert state8146_0000 verified8146_0000 (
    PriceSearch.Saved.insert state8146_0001 verified8146_0001 (
    PriceSearch.Saved.insert state8146_0002 verified8146_0002 (
    PriceSearch.Saved.insert state8146_0003 verified8146_0003 (
    PriceSearch.Saved.empty ledger8146 ranks8146))))

private theorem verified8146_0004 : state8146_0004.Tested ledger8146 ranks8146 :=
  saved8146_0004.completes state8146_0004 (by decide +kernel)

private def state8146_0005 : PriceSearch.SearchPosition := ⟨6,11,[(7,0,7),(1,0,4)],[0,2,3,4,5,6],415002624⟩

private theorem verified8146_0005 : state8146_0005.Tested ledger8146 ranks8146 :=
  by decide +kernel

private def state8146_0006 : PriceSearch.SearchPosition := ⟨6,11,[(7,0,7),(1,0,7)],[0,2,3,4,5,6],423051264⟩

private theorem verified8146_0006 : state8146_0006.Tested ledger8146 ranks8146 :=
  by decide +kernel

private def state8146_0007 : PriceSearch.SearchPosition := ⟨6,11,[(7,0,7),(1,0,5)],[0,2,3,4,5,6],415002624⟩

private theorem verified8146_0007 : state8146_0007.Tested ledger8146 ranks8146 :=
  by decide +kernel

private def state8146_0008 : PriceSearch.SearchPosition := ⟨6,11,[(7,0,7),(1,0,9)],[0,2,3,4,5,6],411500544⟩

private theorem verified8146_0008 : state8146_0008.Tested ledger8146 ranks8146 :=
  by decide +kernel

private def state8146_0009 : PriceSearch.SearchPosition := ⟨6,11,[(7,0,7),(1,0,10)],[0,2,3,4,5,6],411500544⟩

private theorem verified8146_0009 : state8146_0009.Tested ledger8146 ranks8146 :=
  by decide +kernel

private def state8146_0010 : PriceSearch.SearchPosition := ⟨6,12,[(7,0,7),(1,0,11)],[0,2,3,4,5,6],418473984⟩

private theorem verified8146_0010 : state8146_0010.Tested ledger8146 ranks8146 :=
  by decide +kernel

private def state8146_0011 : PriceSearch.SearchPosition := ⟨6,11,[(7,0,9),(1,0,1)],[0,2,3,4,5,6],449593344⟩

private theorem verified8146_0011 : state8146_0011.Tested ledger8146 ranks8146 :=
  by decide +kernel

private def state8146_0012 : PriceSearch.SearchPosition := ⟨6,11,[(7,0,9),(1,0,7)],[0,2,3,4,5,6],411131904⟩

private theorem verified8146_0012 : state8146_0012.Tested ledger8146 ranks8146 :=
  by decide +kernel

private def state8146_0013 : PriceSearch.SearchPosition := ⟨6,12,[(7,0,9),(1,0,11)],[0,2,3,4,5,6],404496384⟩

private theorem verified8146_0013 : state8146_0013.Tested ledger8146 ranks8146 :=
  by decide +kernel

private def state8146_0014 : PriceSearch.SearchPosition := ⟨6,11,[(7,0,10),(1,0,1)],[0,2,3,4,5,6],449593344⟩

private theorem verified8146_0014 : state8146_0014.Tested ledger8146 ranks8146 :=
  by decide +kernel

private def state8146_0015 : PriceSearch.SearchPosition := ⟨6,11,[(7,0,10),(1,0,7)],[0,2,3,4,5,6],411131904⟩

private theorem verified8146_0015 : state8146_0015.Tested ledger8146 ranks8146 :=
  by decide +kernel

private def state8146_0016 : PriceSearch.SearchPosition := ⟨6,12,[(7,0,10),(1,0,11)],[0,2,3,4,5,6],404496384⟩

private theorem verified8146_0016 : state8146_0016.Tested ledger8146 ranks8146 :=
  by decide +kernel

private def state8146_0017 : PriceSearch.SearchPosition := ⟨7,11,[(7,0,9)],[0,1,2,3,4,5,6],217473024⟩

private def saved8146_0017 : PriceSearch.Saved ledger8146 ranks8146 :=
  PriceSearch.Saved.insert state8146_0011 verified8146_0011 (
    PriceSearch.Saved.insert state8146_0012 verified8146_0012 (
    PriceSearch.Saved.insert state8146_0013 verified8146_0013 (
    PriceSearch.Saved.empty ledger8146 ranks8146)))

private theorem verified8146_0017 : state8146_0017.Tested ledger8146 ranks8146 :=
  saved8146_0017.completes state8146_0017 (by decide +kernel)

private def state8146_0018 : PriceSearch.SearchPosition := ⟨7,11,[(7,0,10)],[0,1,2,3,4,5,6],217473024⟩

private def saved8146_0018 : PriceSearch.Saved ledger8146 ranks8146 :=
  PriceSearch.Saved.insert state8146_0014 verified8146_0014 (
    PriceSearch.Saved.insert state8146_0015 verified8146_0015 (
    PriceSearch.Saved.insert state8146_0016 verified8146_0016 (
    PriceSearch.Saved.empty ledger8146 ranks8146)))

private theorem verified8146_0018 : state8146_0018.Tested ledger8146 ranks8146 :=
  saved8146_0018.completes state8146_0018 (by decide +kernel)

private def state8146_0019 : PriceSearch.SearchPosition := ⟨7,12,[(7,0,11)],[0,1,2,3,4,5,6],203894784⟩

private theorem verified8146_0019 : state8146_0019.Tested ledger8146 ranks8146 :=
  by decide +kernel

private def state8146_0020 : PriceSearch.SearchPosition := ⟨7,11,[(7,0,7)],[0,1,2,3,4,5,6],234553344⟩

private def saved8146_0020 : PriceSearch.Saved ledger8146 ranks8146 :=
  PriceSearch.Saved.insert state8146_0004 verified8146_0004 (
    PriceSearch.Saved.insert state8146_0005 verified8146_0005 (
    PriceSearch.Saved.insert state8146_0006 verified8146_0006 (
    PriceSearch.Saved.insert state8146_0007 verified8146_0007 (
    PriceSearch.Saved.insert state8146_0008 verified8146_0008 (
    PriceSearch.Saved.insert state8146_0009 verified8146_0009 (
    PriceSearch.Saved.insert state8146_0010 verified8146_0010 (
    PriceSearch.Saved.empty ledger8146 ranks8146)))))))

private theorem verified8146_0020 : state8146_0020.Tested ledger8146 ranks8146 :=
  saved8146_0020.completes state8146_0020 (by decide +kernel)

private def state8146_0021 : PriceSearch.SearchPosition := ⟨7,11,[(7,0,3)],[0,1,2,3,4,5,6],199839744⟩

private theorem verified8146_0021 : state8146_0021.Tested ledger8146 ranks8146 :=
  by decide +kernel

private def state8146_0022 : PriceSearch.SearchPosition := ⟨7,11,[(7,0,2)],[0,1,2,3,4,5,6],199839744⟩

private theorem verified8146_0022 : state8146_0022.Tested ledger8146 ranks8146 :=
  by decide +kernel

private def state8146_0023 : PriceSearch.SearchPosition := ⟨7,11,[(7,0,4)],[0,1,2,3,4,5,6],199839744⟩

private theorem verified8146_0023 : state8146_0023.Tested ledger8146 ranks8146 :=
  by decide +kernel

private def state8146_0024 : PriceSearch.SearchPosition := ⟨7,11,[(7,0,1)],[0,1,2,3,4,5,6],199839744⟩

private theorem verified8146_0024 : state8146_0024.Tested ledger8146 ranks8146 :=
  by decide +kernel

private def state8146_0025 : PriceSearch.SearchPosition := ⟨7,11,[(7,0,5)],[0,1,2,3,4,5,6],199839744⟩

private theorem verified8146_0025 : state8146_0025.Tested ledger8146 ranks8146 :=
  by decide +kernel

private def state8146_0026 : PriceSearch.SearchPosition := ledger8146.rootPosition

private def saved8146_0026 : PriceSearch.Saved ledger8146 ranks8146 :=
  PriceSearch.Saved.insert state8146_0017 verified8146_0017 (
    PriceSearch.Saved.insert state8146_0018 verified8146_0018 (
    PriceSearch.Saved.insert state8146_0019 verified8146_0019 (
    PriceSearch.Saved.insert state8146_0020 verified8146_0020 (
    PriceSearch.Saved.insert state8146_0021 verified8146_0021 (
    PriceSearch.Saved.insert state8146_0022 verified8146_0022 (
    PriceSearch.Saved.insert state8146_0023 verified8146_0023 (
    PriceSearch.Saved.insert state8146_0024 verified8146_0024 (
    PriceSearch.Saved.insert state8146_0025 verified8146_0025 (
    PriceSearch.Saved.empty ledger8146 ranks8146)))))))))

private theorem verified8146_0026 : state8146_0026.Tested ledger8146 ranks8146 :=
  saved8146_0026.completes state8146_0026 (by decide +kernel)

theorem covered8146 : ledger8146.Certificate :=
  ledger8146.certificate_search ranks8146 checkedHeader8146 verified8146_0026

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8145 : ledger8145.sortedSlot ranks8145 0=true :=
  by decide +kernel

private theorem ordered_1_8145 : ledger8145.sortedSlot ranks8145 1=true :=
  by decide +kernel

private theorem ordered_2_8145 : ledger8145.sortedSlot ranks8145 2=true :=
  by decide +kernel

private theorem ordered_3_8145 : ledger8145.sortedSlot ranks8145 3=true :=
  by decide +kernel

private theorem ordered_4_8145 : ledger8145.sortedSlot ranks8145 4=true :=
  by decide +kernel

private theorem ordered_5_8145 : ledger8145.sortedSlot ranks8145 5=true :=
  by decide +kernel

private theorem ordered_6_8145 : ledger8145.sortedSlot ranks8145 6=true :=
  by decide +kernel

private theorem ordered_7_8145 : ledger8145.sortedSlot ranks8145 7=true :=
  by decide +kernel

private theorem names_0_8145 : ledger8145.coveredSlot ranks8145 0=true :=
  by decide +kernel

private theorem names_1_8145 : ledger8145.coveredSlot ranks8145 1=true :=
  by decide +kernel

private theorem names_2_8145 : ledger8145.coveredSlot ranks8145 2=true :=
  by decide +kernel

private theorem names_3_8145 : ledger8145.coveredSlot ranks8145 3=true :=
  by decide +kernel

private theorem names_4_8145 : ledger8145.coveredSlot ranks8145 4=true :=
  by decide +kernel

private theorem names_5_8145 : ledger8145.coveredSlot ranks8145 5=true :=
  by decide +kernel

private theorem names_6_8145 : ledger8145.coveredSlot ranks8145 6=true :=
  by decide +kernel

private theorem names_7_8145 : ledger8145.coveredSlot ranks8145 7=true :=
  by decide +kernel

private theorem checkedSlots8145 : ledger8145.slotChecks ranks8145=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8145.sortedSlot ranks8145 u && ledger8145.coveredSlot ranks8145 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8145,names_0_8145⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8145,names_1_8145⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8145,names_2_8145⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8145,names_3_8145⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8145,names_4_8145⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8145,names_5_8145⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8145,names_6_8145⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8145,names_7_8145⟩)

private theorem pair0_1_8145 : ledger8145.rawTestPair ranks8145 0 1=true :=
  by decide +kernel

private theorem pair0_2_8145 : ledger8145.rawTestPair ranks8145 0 2=true :=
  by decide +kernel

private theorem pair0_3_8145 : ledger8145.rawTestPair ranks8145 0 3=true :=
  by decide +kernel

private theorem pair0_4_8145 : ledger8145.rawTestPair ranks8145 0 4=true :=
  by decide +kernel

private theorem pair0_5_8145 : ledger8145.rawTestPair ranks8145 0 5=true :=
  by decide +kernel

private theorem pair0_6_8145 : ledger8145.rawTestPair ranks8145 0 6=true :=
  by decide +kernel

private theorem pair0_7_8145 : ledger8145.rawTestPair ranks8145 0 7=true :=
  by decide +kernel

private theorem pairs0_8145 : (List.finRange 8).all (ledger8145.rawTestPair ranks8145 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8145.rawTestPair ranks8145 0)
    (by decide +kernel) pair0_1_8145 pair0_2_8145 pair0_3_8145 pair0_4_8145 pair0_5_8145 pair0_6_8145 pair0_7_8145

private theorem pairs1_8145 : (List.finRange 8).all (ledger8145.rawTestPair ranks8145 1)=true :=
  by decide +kernel

private theorem pairs2_8145 : (List.finRange 8).all (ledger8145.rawTestPair ranks8145 2)=true :=
  by decide +kernel

private theorem pairs3_8145 : (List.finRange 8).all (ledger8145.rawTestPair ranks8145 3)=true :=
  by decide +kernel

private theorem pairs4_8145 : (List.finRange 8).all (ledger8145.rawTestPair ranks8145 4)=true :=
  by decide +kernel

private theorem pairs5_8145 : (List.finRange 8).all (ledger8145.rawTestPair ranks8145 5)=true :=
  by decide +kernel

private theorem pairs6_8145 : (List.finRange 8).all (ledger8145.rawTestPair ranks8145 6)=true :=
  by decide +kernel

private theorem pairs7_8145 : (List.finRange 8).all (ledger8145.rawTestPair ranks8145 7)=true :=
  by decide +kernel

private theorem tail_0_8145 : ledger8145.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8145 : ledger8145.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8145 : ledger8145.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8145 : ledger8145.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8145 : ledger8145.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8145 : ledger8145.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8145 : ledger8145.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8145 : ledger8145.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8145 : ledger8145.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8145 : ledger8145.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8145 : ledger8145.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8145 : ledger8145.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8145 : ledger8145.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8145 : ledger8145.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8145 : ledger8145.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8145 : ledger8145.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8145 : ledger8145.searchHeader ranks8145=true :=
  ledger8145.header_of_parts ranks8145 checkedSlots8145
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8145.rawTestPair ranks8145 u)) pairs0_8145 pairs1_8145 pairs2_8145 pairs3_8145 pairs4_8145 pairs5_8145 pairs6_8145 pairs7_8145)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8145.tailWindow) tail_0_8145 tail_1_8145 tail_2_8145 tail_3_8145 tail_4_8145 tail_5_8145 tail_6_8145 tail_7_8145 tail_8_8145 tail_9_8145 tail_10_8145 tail_11_8145 tail_12_8145 tail_13_8145 tail_14_8145 tail_15_8145)

private def state8145_0000 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,7),(1,0,1),(6,0,6)],[0,2,3,4,5],691986432⟩

private theorem verified8145_0000 : state8145_0000.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0001 : PriceSearch.SearchPosition := ⟨5,11,[(7,0,7),(1,0,1),(6,0,10)],[0,2,3,4,5],657764352⟩

private theorem verified8145_0001 : state8145_0001.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0002 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,7),(1,0,1),(6,0,5)],[0,2,3,4,5],656105472⟩

private theorem verified8145_0002 : state8145_0002.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0003 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,7),(1,0,1),(6,0,9)],[0,2,3,4,5],651988992⟩

private theorem verified8145_0003 : state8145_0003.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0004 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,7),(1,0,1),(6,0,2)],[0,2,3,4,5],656105472⟩

private theorem verified8145_0004 : state8145_0004.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0005 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,7),(1,0,1),(6,0,3)],[0,2,3,4,5],656105472⟩

private theorem verified8145_0005 : state8145_0005.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0006 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,7),(1,0,8),(2,0,2)],[0,3,4,5,6],688054272⟩

private theorem verified8145_0006 : state8145_0006.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0007 : PriceSearch.SearchPosition := ⟨5,11,[(7,0,7),(1,0,10),(2,0,2)],[0,3,4,5,6],685873152⟩

private theorem verified8145_0007 : state8145_0007.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0008 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,7),(1,0,4),(2,0,2)],[0,3,4,5,6],684982272⟩

private theorem verified8145_0008 : state8145_0008.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0009 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,7),(1,0,5),(2,0,2)],[0,3,4,5,6],681848832⟩

private theorem verified8145_0009 : state8145_0009.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0010 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,7),(1,0,1)],[0,2,3,4,5,6],499617792⟩

private def saved8145_0010 : PriceSearch.Saved ledger8145 ranks8145 :=
  PriceSearch.Saved.insert state8145_0000 verified8145_0000 (
    PriceSearch.Saved.insert state8145_0001 verified8145_0001 (
    PriceSearch.Saved.insert state8145_0002 verified8145_0002 (
    PriceSearch.Saved.insert state8145_0003 verified8145_0003 (
    PriceSearch.Saved.insert state8145_0004 verified8145_0004 (
    PriceSearch.Saved.insert state8145_0005 verified8145_0005 (
    PriceSearch.Saved.empty ledger8145 ranks8145))))))

private theorem verified8145_0010 : state8145_0010.Tested ledger8145 ranks8145 :=
  saved8145_0010.completes state8145_0010 (by decide +kernel)

private def state8145_0011 : PriceSearch.SearchPosition := ⟨6,11,[(7,0,7),(1,0,10)],[0,2,3,4,5,6],452954112⟩

private def saved8145_0011 : PriceSearch.Saved ledger8145 ranks8145 :=
  PriceSearch.Saved.insert state8145_0007 verified8145_0007 (
    PriceSearch.Saved.empty ledger8145 ranks8145)

private theorem verified8145_0011 : state8145_0011.Tested ledger8145 ranks8145 :=
  saved8145_0011.completes state8145_0011 (by decide +kernel)

private def state8145_0012 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,7),(1,0,2)],[0,2,3,4,5,6],450834432⟩

private theorem verified8145_0012 : state8145_0012.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0013 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,7),(1,0,8)],[0,2,3,4,5,6],454582272⟩

private def saved8145_0013 : PriceSearch.Saved ledger8145 ranks8145 :=
  PriceSearch.Saved.insert state8145_0006 verified8145_0006 (
    PriceSearch.Saved.empty ledger8145 ranks8145)

private theorem verified8145_0013 : state8145_0013.Tested ledger8145 ranks8145 :=
  saved8145_0013.completes state8145_0013 (by decide +kernel)

private def state8145_0014 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,7),(1,0,5)],[0,2,3,4,5,6],450834432⟩

private def saved8145_0014 : PriceSearch.Saved ledger8145 ranks8145 :=
  PriceSearch.Saved.insert state8145_0009 verified8145_0009 (
    PriceSearch.Saved.empty ledger8145 ranks8145)

private theorem verified8145_0014 : state8145_0014.Tested ledger8145 ranks8145 :=
  saved8145_0014.completes state8145_0014 (by decide +kernel)

private def state8145_0015 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,7),(1,0,4)],[0,2,3,4,5,6],450834432⟩

private def saved8145_0015 : PriceSearch.Saved ledger8145 ranks8145 :=
  PriceSearch.Saved.insert state8145_0008 verified8145_0008 (
    PriceSearch.Saved.empty ledger8145 ranks8145)

private theorem verified8145_0015 : state8145_0015.Tested ledger8145 ranks8145 :=
  saved8145_0015.completes state8145_0015 (by decide +kernel)

private def state8145_0016 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,7),(1,0,9)],[0,2,3,4,5,6],440758272⟩

private theorem verified8145_0016 : state8145_0016.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0017 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,7),(1,0,3)],[0,2,3,4,5,6],450834432⟩

private theorem verified8145_0017 : state8145_0017.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0018 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,7),(1,0,7)],[0,2,3,4,5,6],458883072⟩

private theorem verified8145_0018 : state8145_0018.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0019 : PriceSearch.SearchPosition := ⟨6,11,[(7,0,7),(1,10,1)],[0,2,3,4,5,6],398671872⟩

private theorem verified8145_0019 : state8145_0019.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0020 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,7),(1,9,1)],[0,2,3,4,5,6],398364672⟩

private theorem verified8145_0020 : state8145_0020.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0021 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,7),(1,0,6)],[0,2,3,4,5,6],434798592⟩

private theorem verified8145_0021 : state8145_0021.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0022 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,9),(1,0,1),(6,0,6)],[0,2,3,4,5],683507712⟩

private theorem verified8145_0022 : state8145_0022.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0023 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,9),(1,0,1)],[0,2,3,4,5,6],482598912⟩

private def saved8145_0023 : PriceSearch.Saved ledger8145 ranks8145 :=
  PriceSearch.Saved.insert state8145_0022 verified8145_0022 (
    PriceSearch.Saved.empty ledger8145 ranks8145)

private theorem verified8145_0023 : state8145_0023.Tested ledger8145 ranks8145 :=
  saved8145_0023.completes state8145_0023 (by decide +kernel)

private def state8145_0024 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,9),(1,0,7)],[0,2,3,4,5,6],449175552⟩

private theorem verified8145_0024 : state8145_0024.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0025 : PriceSearch.SearchPosition := ⟨6,11,[(7,0,9),(1,0,10)],[0,2,3,4,5,6],441280512⟩

private theorem verified8145_0025 : state8145_0025.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0026 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,9),(1,0,5)],[0,2,3,4,5,6],440082432⟩

private theorem verified8145_0026 : state8145_0026.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0027 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,9),(1,0,2)],[0,2,3,4,5,6],440082432⟩

private theorem verified8145_0027 : state8145_0027.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0028 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,9),(1,0,4)],[0,2,3,4,5,6],440082432⟩

private theorem verified8145_0028 : state8145_0028.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0029 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,9),(1,0,8)],[0,2,3,4,5,6],441556992⟩

private theorem verified8145_0029 : state8145_0029.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0030 : PriceSearch.SearchPosition := ⟨5,11,[(7,0,10),(1,0,1),(2,0,2)],[0,3,4,5,6],686088192⟩

private theorem verified8145_0030 : state8145_0030.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0031 : PriceSearch.SearchPosition := ⟨6,11,[(7,0,10),(1,0,1)],[0,2,3,4,5,6],454858752⟩

private def saved8145_0031 : PriceSearch.Saved ledger8145 ranks8145 :=
  PriceSearch.Saved.insert state8145_0030 verified8145_0030 (
    PriceSearch.Saved.empty ledger8145 ranks8145)

private theorem verified8145_0031 : state8145_0031.Tested ledger8145 ranks8145 :=
  saved8145_0031.completes state8145_0031 (by decide +kernel)

private def state8145_0032 : PriceSearch.SearchPosition := ⟨6,12,[(7,0,10),(1,0,11)],[0,2,3,4,5,6],410155008⟩

private theorem verified8145_0032 : state8145_0032.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0033 : PriceSearch.SearchPosition := ⟨6,11,[(7,0,10),(1,0,4)],[0,2,3,4,5,6],408588288⟩

private theorem verified8145_0033 : state8145_0033.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0034 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(1,0,1)],[0,2,3,4,5,6],449605632⟩

private theorem verified8145_0034 : state8145_0034.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0035 : PriceSearch.SearchPosition := ⟨6,11,[(7,0,1),(1,0,10)],[0,2,3,4,5,6],407113728⟩

private theorem verified8145_0035 : state8145_0035.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0036 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,2),(1,0,1)],[0,2,3,4,5,6],453230592⟩

private theorem verified8145_0036 : state8145_0036.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0037 : PriceSearch.SearchPosition := ⟨6,11,[(7,0,2),(1,0,10)],[0,2,3,4,5,6],408419328⟩

private theorem verified8145_0037 : state8145_0037.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0038 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,3),(1,0,1),(2,0,2)],[0,3,4,5,6],683507712⟩

private theorem verified8145_0038 : state8145_0038.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0039 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,3),(1,0,1)],[0,2,3,4,5,6],453230592⟩

private def saved8145_0039 : PriceSearch.Saved ledger8145 ranks8145 :=
  PriceSearch.Saved.insert state8145_0038 verified8145_0038 (
    PriceSearch.Saved.empty ledger8145 ranks8145)

private theorem verified8145_0039 : state8145_0039.Tested ledger8145 ranks8145 :=
  saved8145_0039.completes state8145_0039 (by decide +kernel)

private def state8145_0040 : PriceSearch.SearchPosition := ⟨6,11,[(7,0,3),(1,0,10)],[0,2,3,4,5,6],408419328⟩

private theorem verified8145_0040 : state8145_0040.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0041 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,4),(1,0,1)],[0,2,3,4,5,6],453230592⟩

private theorem verified8145_0041 : state8145_0041.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0042 : PriceSearch.SearchPosition := ⟨6,11,[(7,0,4),(1,0,10)],[0,2,3,4,5,6],408419328⟩

private theorem verified8145_0042 : state8145_0042.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0043 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,5),(1,0,1)],[0,2,3,4,5,6],453230592⟩

private theorem verified8145_0043 : state8145_0043.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0044 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,6),(1,0,1)],[0,2,3,4,5,6],447578112⟩

private theorem verified8145_0044 : state8145_0044.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0045 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,6),(1,0,7)],[0,2,3,4,5,6],410775552⟩

private theorem verified8145_0045 : state8145_0045.Tested ledger8145 ranks8145 :=
  by decide +kernel

private def state8145_0046 : PriceSearch.SearchPosition := ⟨7,11,[(7,0,10)],[0,1,2,3,4,5,6],219328512⟩

private def saved8145_0046 : PriceSearch.Saved ledger8145 ranks8145 :=
  PriceSearch.Saved.insert state8145_0031 verified8145_0031 (
    PriceSearch.Saved.insert state8145_0032 verified8145_0032 (
    PriceSearch.Saved.insert state8145_0033 verified8145_0033 (
    PriceSearch.Saved.empty ledger8145 ranks8145)))

private theorem verified8145_0046 : state8145_0046.Tested ledger8145 ranks8145 :=
  saved8145_0046.completes state8145_0046 (by decide +kernel)

private def state8145_0047 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,1)],[0,1,2,3,4,5,6],216870912⟩

private def saved8145_0047 : PriceSearch.Saved ledger8145 ranks8145 :=
  PriceSearch.Saved.insert state8145_0034 verified8145_0034 (
    PriceSearch.Saved.insert state8145_0035 verified8145_0035 (
    PriceSearch.Saved.empty ledger8145 ranks8145))

private theorem verified8145_0047 : state8145_0047.Tested ledger8145 ranks8145 :=
  saved8145_0047.completes state8145_0047 (by decide +kernel)

private def state8145_0048 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,5)],[0,1,2,3,4,5,6],216870912⟩

private def saved8145_0048 : PriceSearch.Saved ledger8145 ranks8145 :=
  PriceSearch.Saved.insert state8145_0043 verified8145_0043 (
    PriceSearch.Saved.empty ledger8145 ranks8145)

private theorem verified8145_0048 : state8145_0048.Tested ledger8145 ranks8145 :=
  saved8145_0048.completes state8145_0048 (by decide +kernel)

private def state8145_0049 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,3)],[0,1,2,3,4,5,6],216870912⟩

private def saved8145_0049 : PriceSearch.Saved ledger8145 ranks8145 :=
  PriceSearch.Saved.insert state8145_0039 verified8145_0039 (
    PriceSearch.Saved.insert state8145_0040 verified8145_0040 (
    PriceSearch.Saved.empty ledger8145 ranks8145))

private theorem verified8145_0049 : state8145_0049.Tested ledger8145 ranks8145 :=
  saved8145_0049.completes state8145_0049 (by decide +kernel)

private def state8145_0050 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,4)],[0,1,2,3,4,5,6],216870912⟩

private def saved8145_0050 : PriceSearch.Saved ledger8145 ranks8145 :=
  PriceSearch.Saved.insert state8145_0041 verified8145_0041 (
    PriceSearch.Saved.insert state8145_0042 verified8145_0042 (
    PriceSearch.Saved.empty ledger8145 ranks8145))

private theorem verified8145_0050 : state8145_0050.Tested ledger8145 ranks8145 :=
  saved8145_0050.completes state8145_0050 (by decide +kernel)

private def state8145_0051 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,7)],[0,1,2,3,4,5,6],261783552⟩

private def saved8145_0051 : PriceSearch.Saved ledger8145 ranks8145 :=
  PriceSearch.Saved.insert state8145_0010 verified8145_0010 (
    PriceSearch.Saved.insert state8145_0011 verified8145_0011 (
    PriceSearch.Saved.insert state8145_0012 verified8145_0012 (
    PriceSearch.Saved.insert state8145_0013 verified8145_0013 (
    PriceSearch.Saved.insert state8145_0014 verified8145_0014 (
    PriceSearch.Saved.insert state8145_0015 verified8145_0015 (
    PriceSearch.Saved.insert state8145_0016 verified8145_0016 (
    PriceSearch.Saved.insert state8145_0017 verified8145_0017 (
    PriceSearch.Saved.insert state8145_0018 verified8145_0018 (
    PriceSearch.Saved.insert state8145_0019 verified8145_0019 (
    PriceSearch.Saved.insert state8145_0020 verified8145_0020 (
    PriceSearch.Saved.insert state8145_0021 verified8145_0021 (
    PriceSearch.Saved.empty ledger8145 ranks8145))))))))))))

private theorem verified8145_0051 : state8145_0051.Tested ledger8145 ranks8145 :=
  saved8145_0051.completes state8145_0051 (by decide +kernel)

private def state8145_0052 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,2)],[0,1,2,3,4,5,6],216870912⟩

private def saved8145_0052 : PriceSearch.Saved ledger8145 ranks8145 :=
  PriceSearch.Saved.insert state8145_0036 verified8145_0036 (
    PriceSearch.Saved.insert state8145_0037 verified8145_0037 (
    PriceSearch.Saved.empty ledger8145 ranks8145))

private theorem verified8145_0052 : state8145_0052.Tested ledger8145 ranks8145 :=
  saved8145_0052.completes state8145_0052 (by decide +kernel)

private def state8145_0053 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,6)],[0,1,2,3,4,5,6],216870912⟩

private def saved8145_0053 : PriceSearch.Saved ledger8145 ranks8145 :=
  PriceSearch.Saved.insert state8145_0044 verified8145_0044 (
    PriceSearch.Saved.insert state8145_0045 verified8145_0045 (
    PriceSearch.Saved.empty ledger8145 ranks8145))

private theorem verified8145_0053 : state8145_0053.Tested ledger8145 ranks8145 :=
  saved8145_0053.completes state8145_0053 (by decide +kernel)

private def state8145_0054 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,9)],[0,1,2,3,4,5,6],249126912⟩

private def saved8145_0054 : PriceSearch.Saved ledger8145 ranks8145 :=
  PriceSearch.Saved.insert state8145_0023 verified8145_0023 (
    PriceSearch.Saved.insert state8145_0024 verified8145_0024 (
    PriceSearch.Saved.insert state8145_0025 verified8145_0025 (
    PriceSearch.Saved.insert state8145_0026 verified8145_0026 (
    PriceSearch.Saved.insert state8145_0027 verified8145_0027 (
    PriceSearch.Saved.insert state8145_0028 verified8145_0028 (
    PriceSearch.Saved.insert state8145_0029 verified8145_0029 (
    PriceSearch.Saved.empty ledger8145 ranks8145)))))))

private theorem verified8145_0054 : state8145_0054.Tested ledger8145 ranks8145 :=
  saved8145_0054.completes state8145_0054 (by decide +kernel)

private def state8145_0055 : PriceSearch.SearchPosition := ledger8145.rootPosition

private def saved8145_0055 : PriceSearch.Saved ledger8145 ranks8145 :=
  PriceSearch.Saved.insert state8145_0046 verified8145_0046 (
    PriceSearch.Saved.insert state8145_0047 verified8145_0047 (
    PriceSearch.Saved.insert state8145_0048 verified8145_0048 (
    PriceSearch.Saved.insert state8145_0049 verified8145_0049 (
    PriceSearch.Saved.insert state8145_0050 verified8145_0050 (
    PriceSearch.Saved.insert state8145_0051 verified8145_0051 (
    PriceSearch.Saved.insert state8145_0052 verified8145_0052 (
    PriceSearch.Saved.insert state8145_0053 verified8145_0053 (
    PriceSearch.Saved.insert state8145_0054 verified8145_0054 (
    PriceSearch.Saved.empty ledger8145 ranks8145)))))))))

private theorem verified8145_0055 : state8145_0055.Tested ledger8145 ranks8145 :=
  saved8145_0055.completes state8145_0055 (by decide +kernel)

theorem covered8145 : ledger8145.Certificate :=
  ledger8145.certificate_search ranks8145 checkedHeader8145 verified8145_0055

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8196 : ledger8196.sortedSlot ranks8196 0=true :=
  by decide +kernel

private theorem ordered_1_8196 : ledger8196.sortedSlot ranks8196 1=true :=
  by decide +kernel

private theorem ordered_2_8196 : ledger8196.sortedSlot ranks8196 2=true :=
  by decide +kernel

private theorem ordered_3_8196 : ledger8196.sortedSlot ranks8196 3=true :=
  by decide +kernel

private theorem ordered_4_8196 : ledger8196.sortedSlot ranks8196 4=true :=
  by decide +kernel

private theorem ordered_5_8196 : ledger8196.sortedSlot ranks8196 5=true :=
  by decide +kernel

private theorem ordered_6_8196 : ledger8196.sortedSlot ranks8196 6=true :=
  by decide +kernel

private theorem ordered_7_8196 : ledger8196.sortedSlot ranks8196 7=true :=
  by decide +kernel

private theorem names_0_8196 : ledger8196.coveredSlot ranks8196 0=true :=
  by decide +kernel

private theorem names_1_8196 : ledger8196.coveredSlot ranks8196 1=true :=
  by decide +kernel

private theorem names_2_8196 : ledger8196.coveredSlot ranks8196 2=true :=
  by decide +kernel

private theorem names_3_8196 : ledger8196.coveredSlot ranks8196 3=true :=
  by decide +kernel

private theorem names_4_8196 : ledger8196.coveredSlot ranks8196 4=true :=
  by decide +kernel

private theorem names_5_8196 : ledger8196.coveredSlot ranks8196 5=true :=
  by decide +kernel

private theorem names_6_8196 : ledger8196.coveredSlot ranks8196 6=true :=
  by decide +kernel

private theorem names_7_8196 : ledger8196.coveredSlot ranks8196 7=true :=
  by decide +kernel

private theorem checkedSlots8196 : ledger8196.slotChecks ranks8196=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8196.sortedSlot ranks8196 u && ledger8196.coveredSlot ranks8196 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8196,names_0_8196⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8196,names_1_8196⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8196,names_2_8196⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8196,names_3_8196⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8196,names_4_8196⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8196,names_5_8196⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8196,names_6_8196⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8196,names_7_8196⟩)

theorem covered8196 : ledger8196.Certificate :=
  ledger8196.certificate_fixed ranks8196 checkedSlots8196 (by decide +kernel)

private theorem ordered_0_8197 : ledger8197.sortedSlot ranks8197 0=true :=
  by decide +kernel

private theorem ordered_1_8197 : ledger8197.sortedSlot ranks8197 1=true :=
  by decide +kernel

private theorem ordered_2_8197 : ledger8197.sortedSlot ranks8197 2=true :=
  by decide +kernel

private theorem ordered_3_8197 : ledger8197.sortedSlot ranks8197 3=true :=
  by decide +kernel

private theorem ordered_4_8197 : ledger8197.sortedSlot ranks8197 4=true :=
  by decide +kernel

private theorem ordered_5_8197 : ledger8197.sortedSlot ranks8197 5=true :=
  by decide +kernel

private theorem ordered_6_8197 : ledger8197.sortedSlot ranks8197 6=true :=
  by decide +kernel

private theorem ordered_7_8197 : ledger8197.sortedSlot ranks8197 7=true :=
  by decide +kernel

private theorem names_0_8197 : ledger8197.coveredSlot ranks8197 0=true :=
  by decide +kernel

private theorem names_1_8197 : ledger8197.coveredSlot ranks8197 1=true :=
  by decide +kernel

private theorem names_2_8197 : ledger8197.coveredSlot ranks8197 2=true :=
  by decide +kernel

private theorem names_3_8197 : ledger8197.coveredSlot ranks8197 3=true :=
  by decide +kernel

private theorem names_4_8197 : ledger8197.coveredSlot ranks8197 4=true :=
  by decide +kernel

private theorem names_5_8197 : ledger8197.coveredSlot ranks8197 5=true :=
  by decide +kernel

private theorem names_6_8197 : ledger8197.coveredSlot ranks8197 6=true :=
  by decide +kernel

private theorem names_7_8197 : ledger8197.coveredSlot ranks8197 7=true :=
  by decide +kernel

private theorem checkedSlots8197 : ledger8197.slotChecks ranks8197=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8197.sortedSlot ranks8197 u && ledger8197.coveredSlot ranks8197 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8197,names_0_8197⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8197,names_1_8197⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8197,names_2_8197⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8197,names_3_8197⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8197,names_4_8197⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8197,names_5_8197⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8197,names_6_8197⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8197,names_7_8197⟩)

theorem covered8197 : ledger8197.Certificate :=
  ledger8197.certificate_fixed ranks8197 checkedSlots8197 (by decide +kernel)

private theorem ordered_0_8199 : ledger8199.sortedSlot ranks8199 0=true :=
  by decide +kernel

private theorem ordered_1_8199 : ledger8199.sortedSlot ranks8199 1=true :=
  by decide +kernel

private theorem ordered_2_8199 : ledger8199.sortedSlot ranks8199 2=true :=
  by decide +kernel

private theorem ordered_3_8199 : ledger8199.sortedSlot ranks8199 3=true :=
  by decide +kernel

private theorem ordered_4_8199 : ledger8199.sortedSlot ranks8199 4=true :=
  by decide +kernel

private theorem ordered_5_8199 : ledger8199.sortedSlot ranks8199 5=true :=
  by decide +kernel

private theorem ordered_6_8199 : ledger8199.sortedSlot ranks8199 6=true :=
  by decide +kernel

private theorem ordered_7_8199 : ledger8199.sortedSlot ranks8199 7=true :=
  by decide +kernel

private theorem names_0_8199 : ledger8199.coveredSlot ranks8199 0=true :=
  by decide +kernel

private theorem names_1_8199 : ledger8199.coveredSlot ranks8199 1=true :=
  by decide +kernel

private theorem names_2_8199 : ledger8199.coveredSlot ranks8199 2=true :=
  by decide +kernel

private theorem names_3_8199 : ledger8199.coveredSlot ranks8199 3=true :=
  by decide +kernel

private theorem names_4_8199 : ledger8199.coveredSlot ranks8199 4=true :=
  by decide +kernel

private theorem names_5_8199 : ledger8199.coveredSlot ranks8199 5=true :=
  by decide +kernel

private theorem names_6_8199 : ledger8199.coveredSlot ranks8199 6=true :=
  by decide +kernel

private theorem names_7_8199 : ledger8199.coveredSlot ranks8199 7=true :=
  by decide +kernel

private theorem checkedSlots8199 : ledger8199.slotChecks ranks8199=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8199.sortedSlot ranks8199 u && ledger8199.coveredSlot ranks8199 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8199,names_0_8199⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8199,names_1_8199⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8199,names_2_8199⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8199,names_3_8199⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8199,names_4_8199⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8199,names_5_8199⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8199,names_6_8199⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8199,names_7_8199⟩)

theorem covered8199 : ledger8199.Certificate :=
  ledger8199.certificate_fixed ranks8199 checkedSlots8199 (by decide +kernel)

private theorem ordered_0_8193 : ledger8193.sortedSlot ranks8193 0=true :=
  by decide +kernel

private theorem ordered_1_8193 : ledger8193.sortedSlot ranks8193 1=true :=
  by decide +kernel

private theorem ordered_2_8193 : ledger8193.sortedSlot ranks8193 2=true :=
  by decide +kernel

private theorem ordered_3_8193 : ledger8193.sortedSlot ranks8193 3=true :=
  by decide +kernel

private theorem ordered_4_8193 : ledger8193.sortedSlot ranks8193 4=true :=
  by decide +kernel

private theorem ordered_5_8193 : ledger8193.sortedSlot ranks8193 5=true :=
  by decide +kernel

private theorem ordered_6_8193 : ledger8193.sortedSlot ranks8193 6=true :=
  by decide +kernel

private theorem ordered_7_8193 : ledger8193.sortedSlot ranks8193 7=true :=
  by decide +kernel

private theorem names_0_8193 : ledger8193.coveredSlot ranks8193 0=true :=
  by decide +kernel

private theorem names_1_8193 : ledger8193.coveredSlot ranks8193 1=true :=
  by decide +kernel

private theorem names_2_8193 : ledger8193.coveredSlot ranks8193 2=true :=
  by decide +kernel

private theorem names_3_8193 : ledger8193.coveredSlot ranks8193 3=true :=
  by decide +kernel

private theorem names_4_8193 : ledger8193.coveredSlot ranks8193 4=true :=
  by decide +kernel

private theorem names_5_8193 : ledger8193.coveredSlot ranks8193 5=true :=
  by decide +kernel

private theorem names_6_8193 : ledger8193.coveredSlot ranks8193 6=true :=
  by decide +kernel

private theorem names_7_8193 : ledger8193.coveredSlot ranks8193 7=true :=
  by decide +kernel

private theorem checkedSlots8193 : ledger8193.slotChecks ranks8193=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8193.sortedSlot ranks8193 u && ledger8193.coveredSlot ranks8193 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8193,names_0_8193⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8193,names_1_8193⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8193,names_2_8193⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8193,names_3_8193⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8193,names_4_8193⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8193,names_5_8193⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8193,names_6_8193⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8193,names_7_8193⟩)

theorem covered8193 : ledger8193.Certificate :=
  ledger8193.certificate_fixed ranks8193 checkedSlots8193 (by decide +kernel)

private theorem ordered_0_8204 : ledger8204.sortedSlot ranks8204 0=true :=
  by decide +kernel

private theorem ordered_1_8204 : ledger8204.sortedSlot ranks8204 1=true :=
  by decide +kernel

private theorem ordered_2_8204 : ledger8204.sortedSlot ranks8204 2=true :=
  by decide +kernel

private theorem ordered_3_8204 : ledger8204.sortedSlot ranks8204 3=true :=
  by decide +kernel

private theorem ordered_4_8204 : ledger8204.sortedSlot ranks8204 4=true :=
  by decide +kernel

private theorem ordered_5_8204 : ledger8204.sortedSlot ranks8204 5=true :=
  by decide +kernel

private theorem ordered_6_8204 : ledger8204.sortedSlot ranks8204 6=true :=
  by decide +kernel

private theorem ordered_7_8204 : ledger8204.sortedSlot ranks8204 7=true :=
  by decide +kernel

private theorem names_0_8204 : ledger8204.coveredSlot ranks8204 0=true :=
  by decide +kernel

private theorem names_1_8204 : ledger8204.coveredSlot ranks8204 1=true :=
  by decide +kernel

private theorem names_2_8204 : ledger8204.coveredSlot ranks8204 2=true :=
  by decide +kernel

private theorem names_3_8204 : ledger8204.coveredSlot ranks8204 3=true :=
  by decide +kernel

private theorem names_4_8204 : ledger8204.coveredSlot ranks8204 4=true :=
  by decide +kernel

private theorem names_5_8204 : ledger8204.coveredSlot ranks8204 5=true :=
  by decide +kernel

private theorem names_6_8204 : ledger8204.coveredSlot ranks8204 6=true :=
  by decide +kernel

private theorem names_7_8204 : ledger8204.coveredSlot ranks8204 7=true :=
  by decide +kernel

private theorem checkedSlots8204 : ledger8204.slotChecks ranks8204=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8204.sortedSlot ranks8204 u && ledger8204.coveredSlot ranks8204 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8204,names_0_8204⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8204,names_1_8204⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8204,names_2_8204⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8204,names_3_8204⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8204,names_4_8204⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8204,names_5_8204⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8204,names_6_8204⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8204,names_7_8204⟩)

theorem covered8204 : ledger8204.Certificate :=
  ledger8204.certificate_fixed ranks8204 checkedSlots8204 (by decide +kernel)

private theorem ordered_0_8195 : ledger8195.sortedSlot ranks8195 0=true :=
  by decide +kernel

private theorem ordered_1_8195 : ledger8195.sortedSlot ranks8195 1=true :=
  by decide +kernel

private theorem ordered_2_8195 : ledger8195.sortedSlot ranks8195 2=true :=
  by decide +kernel

private theorem ordered_3_8195 : ledger8195.sortedSlot ranks8195 3=true :=
  by decide +kernel

private theorem ordered_4_8195 : ledger8195.sortedSlot ranks8195 4=true :=
  by decide +kernel

private theorem ordered_5_8195 : ledger8195.sortedSlot ranks8195 5=true :=
  by decide +kernel

private theorem ordered_6_8195 : ledger8195.sortedSlot ranks8195 6=true :=
  by decide +kernel

private theorem ordered_7_8195 : ledger8195.sortedSlot ranks8195 7=true :=
  by decide +kernel

private theorem names_0_8195 : ledger8195.coveredSlot ranks8195 0=true :=
  by decide +kernel

private theorem names_1_8195 : ledger8195.coveredSlot ranks8195 1=true :=
  by decide +kernel

private theorem names_2_8195 : ledger8195.coveredSlot ranks8195 2=true :=
  by decide +kernel

private theorem names_3_8195 : ledger8195.coveredSlot ranks8195 3=true :=
  by decide +kernel

private theorem names_4_8195 : ledger8195.coveredSlot ranks8195 4=true :=
  by decide +kernel

private theorem names_5_8195 : ledger8195.coveredSlot ranks8195 5=true :=
  by decide +kernel

private theorem names_6_8195 : ledger8195.coveredSlot ranks8195 6=true :=
  by decide +kernel

private theorem names_7_8195 : ledger8195.coveredSlot ranks8195 7=true :=
  by decide +kernel

private theorem checkedSlots8195 : ledger8195.slotChecks ranks8195=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8195.sortedSlot ranks8195 u && ledger8195.coveredSlot ranks8195 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8195,names_0_8195⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8195,names_1_8195⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8195,names_2_8195⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8195,names_3_8195⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8195,names_4_8195⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8195,names_5_8195⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8195,names_6_8195⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8195,names_7_8195⟩)

theorem covered8195 : ledger8195.Certificate :=
  ledger8195.certificate_fixed ranks8195 checkedSlots8195 (by decide +kernel)

private theorem ordered_0_8205 : ledger8205.sortedSlot ranks8205 0=true :=
  by decide +kernel

private theorem ordered_1_8205 : ledger8205.sortedSlot ranks8205 1=true :=
  by decide +kernel

private theorem ordered_2_8205 : ledger8205.sortedSlot ranks8205 2=true :=
  by decide +kernel

private theorem ordered_3_8205 : ledger8205.sortedSlot ranks8205 3=true :=
  by decide +kernel

private theorem ordered_4_8205 : ledger8205.sortedSlot ranks8205 4=true :=
  by decide +kernel

private theorem ordered_5_8205 : ledger8205.sortedSlot ranks8205 5=true :=
  by decide +kernel

private theorem ordered_6_8205 : ledger8205.sortedSlot ranks8205 6=true :=
  by decide +kernel

private theorem ordered_7_8205 : ledger8205.sortedSlot ranks8205 7=true :=
  by decide +kernel

private theorem names_0_8205 : ledger8205.coveredSlot ranks8205 0=true :=
  by decide +kernel

private theorem names_1_8205 : ledger8205.coveredSlot ranks8205 1=true :=
  by decide +kernel

private theorem names_2_8205 : ledger8205.coveredSlot ranks8205 2=true :=
  by decide +kernel

private theorem names_3_8205 : ledger8205.coveredSlot ranks8205 3=true :=
  by decide +kernel

private theorem names_4_8205 : ledger8205.coveredSlot ranks8205 4=true :=
  by decide +kernel

private theorem names_5_8205 : ledger8205.coveredSlot ranks8205 5=true :=
  by decide +kernel

private theorem names_6_8205 : ledger8205.coveredSlot ranks8205 6=true :=
  by decide +kernel

private theorem names_7_8205 : ledger8205.coveredSlot ranks8205 7=true :=
  by decide +kernel

private theorem checkedSlots8205 : ledger8205.slotChecks ranks8205=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8205.sortedSlot ranks8205 u && ledger8205.coveredSlot ranks8205 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8205,names_0_8205⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8205,names_1_8205⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8205,names_2_8205⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8205,names_3_8205⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8205,names_4_8205⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8205,names_5_8205⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8205,names_6_8205⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8205,names_7_8205⟩)

theorem covered8205 : ledger8205.Certificate :=
  ledger8205.certificate_fixed ranks8205 checkedSlots8205 (by decide +kernel)

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8239 : ledger8239.sortedSlot ranks8239 0=true :=
  by decide +kernel

private theorem ordered_1_8239 : ledger8239.sortedSlot ranks8239 1=true :=
  by decide +kernel

private theorem ordered_2_8239 : ledger8239.sortedSlot ranks8239 2=true :=
  by decide +kernel

private theorem ordered_3_8239 : ledger8239.sortedSlot ranks8239 3=true :=
  by decide +kernel

private theorem ordered_4_8239 : ledger8239.sortedSlot ranks8239 4=true :=
  by decide +kernel

private theorem ordered_5_8239 : ledger8239.sortedSlot ranks8239 5=true :=
  by decide +kernel

private theorem ordered_6_8239 : ledger8239.sortedSlot ranks8239 6=true :=
  by decide +kernel

private theorem ordered_7_8239 : ledger8239.sortedSlot ranks8239 7=true :=
  by decide +kernel

private theorem names_0_8239 : ledger8239.coveredSlot ranks8239 0=true :=
  by decide +kernel

private theorem names_1_8239 : ledger8239.coveredSlot ranks8239 1=true :=
  by decide +kernel

private theorem names_2_8239 : ledger8239.coveredSlot ranks8239 2=true :=
  by decide +kernel

private theorem names_3_8239 : ledger8239.coveredSlot ranks8239 3=true :=
  by decide +kernel

private theorem names_4_8239 : ledger8239.coveredSlot ranks8239 4=true :=
  by decide +kernel

private theorem names_5_8239 : ledger8239.coveredSlot ranks8239 5=true :=
  by decide +kernel

private theorem names_6_8239 : ledger8239.coveredSlot ranks8239 6=true :=
  by decide +kernel

private theorem names_7_8239 : ledger8239.coveredSlot ranks8239 7=true :=
  by decide +kernel

private theorem checkedSlots8239 : ledger8239.slotChecks ranks8239=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8239.sortedSlot ranks8239 u && ledger8239.coveredSlot ranks8239 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8239,names_0_8239⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8239,names_1_8239⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8239,names_2_8239⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8239,names_3_8239⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8239,names_4_8239⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8239,names_5_8239⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8239,names_6_8239⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8239,names_7_8239⟩)

private theorem pair0_2_8239 : ledger8239.rawTestPair ranks8239 0 2=true :=
  by decide +kernel

private theorem pair0_4_8239 : ledger8239.rawTestPair ranks8239 0 4=true :=
  by decide +kernel

private theorem pair0_5_8239 : ledger8239.rawTestPair ranks8239 0 5=true :=
  by decide +kernel

private theorem pair0_6_8239 : ledger8239.rawTestPair ranks8239 0 6=true :=
  by decide +kernel

private theorem pair0_7_8239 : ledger8239.rawTestPair ranks8239 0 7=true :=
  by decide +kernel

private theorem pairs0_8239 : (List.finRange 8).all (ledger8239.rawTestPair ranks8239 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8239.rawTestPair ranks8239 0)
    (by decide +kernel) (by decide +kernel) pair0_2_8239 (by decide +kernel) pair0_4_8239 pair0_5_8239 pair0_6_8239 pair0_7_8239

private theorem pairs1_8239 : (List.finRange 8).all (ledger8239.rawTestPair ranks8239 1)=true :=
  by decide +kernel

private theorem pairs2_8239 : (List.finRange 8).all (ledger8239.rawTestPair ranks8239 2)=true :=
  by decide +kernel

private theorem pairs3_8239 : (List.finRange 8).all (ledger8239.rawTestPair ranks8239 3)=true :=
  by decide +kernel

private theorem pairs4_8239 : (List.finRange 8).all (ledger8239.rawTestPair ranks8239 4)=true :=
  by decide +kernel

private theorem pairs5_8239 : (List.finRange 8).all (ledger8239.rawTestPair ranks8239 5)=true :=
  by decide +kernel

private theorem pairs6_8239 : (List.finRange 8).all (ledger8239.rawTestPair ranks8239 6)=true :=
  by decide +kernel

private theorem pairs7_8239 : (List.finRange 8).all (ledger8239.rawTestPair ranks8239 7)=true :=
  by decide +kernel

private theorem tail_0_8239 : ledger8239.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8239 : ledger8239.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8239 : ledger8239.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8239 : ledger8239.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8239 : ledger8239.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8239 : ledger8239.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8239 : ledger8239.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8239 : ledger8239.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8239 : ledger8239.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8239 : ledger8239.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8239 : ledger8239.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8239 : ledger8239.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8239 : ledger8239.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8239 : ledger8239.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8239 : ledger8239.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8239 : ledger8239.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8239 : ledger8239.searchHeader ranks8239=true :=
  ledger8239.header_of_parts ranks8239 checkedSlots8239
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8239.rawTestPair ranks8239 u)) pairs0_8239 pairs1_8239 pairs2_8239 pairs3_8239 pairs4_8239 pairs5_8239 pairs6_8239 pairs7_8239)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8239.tailWindow) tail_0_8239 tail_1_8239 tail_2_8239 tail_3_8239 tail_4_8239 tail_5_8239 tail_6_8239 tail_7_8239 tail_8_8239 tail_9_8239 tail_10_8239 tail_11_8239 tail_12_8239 tail_13_8239 tail_14_8239 tail_15_8239)

private def state8239_0000 : PriceSearch.SearchPosition := ⟨7,8,[(2,1,3)],[0,1,3,4,5,6,7],247529472⟩

private theorem verified8239_0000 : state8239_0000.Tested ledger8239 ranks8239 :=
  by decide +kernel

private def state8239_0001 : PriceSearch.SearchPosition := ledger8239.rootPosition

private def saved8239_0001 : PriceSearch.Saved ledger8239 ranks8239 :=
  PriceSearch.Saved.insert state8239_0000 verified8239_0000 (
    PriceSearch.Saved.empty ledger8239 ranks8239)

private theorem verified8239_0001 : state8239_0001.Tested ledger8239 ranks8239 :=
  saved8239_0001.completes state8239_0001 (by decide +kernel)

theorem covered8239 : ledger8239.Certificate :=
  ledger8239.certificate_search ranks8239 checkedHeader8239 verified8239_0001

private theorem ordered_0_8236 : ledger8236.sortedSlot ranks8236 0=true :=
  by decide +kernel

private theorem ordered_1_8236 : ledger8236.sortedSlot ranks8236 1=true :=
  by decide +kernel

private theorem ordered_2_8236 : ledger8236.sortedSlot ranks8236 2=true :=
  by decide +kernel

private theorem ordered_3_8236 : ledger8236.sortedSlot ranks8236 3=true :=
  by decide +kernel

private theorem ordered_4_8236 : ledger8236.sortedSlot ranks8236 4=true :=
  by decide +kernel

private theorem ordered_5_8236 : ledger8236.sortedSlot ranks8236 5=true :=
  by decide +kernel

private theorem ordered_6_8236 : ledger8236.sortedSlot ranks8236 6=true :=
  by decide +kernel

private theorem ordered_7_8236 : ledger8236.sortedSlot ranks8236 7=true :=
  by decide +kernel

private theorem names_0_8236 : ledger8236.coveredSlot ranks8236 0=true :=
  by decide +kernel

private theorem names_1_8236 : ledger8236.coveredSlot ranks8236 1=true :=
  by decide +kernel

private theorem names_2_8236 : ledger8236.coveredSlot ranks8236 2=true :=
  by decide +kernel

private theorem names_3_8236 : ledger8236.coveredSlot ranks8236 3=true :=
  by decide +kernel

private theorem names_4_8236 : ledger8236.coveredSlot ranks8236 4=true :=
  by decide +kernel

private theorem names_5_8236 : ledger8236.coveredSlot ranks8236 5=true :=
  by decide +kernel

private theorem names_6_8236 : ledger8236.coveredSlot ranks8236 6=true :=
  by decide +kernel

private theorem names_7_8236 : ledger8236.coveredSlot ranks8236 7=true :=
  by decide +kernel

private theorem checkedSlots8236 : ledger8236.slotChecks ranks8236=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8236.sortedSlot ranks8236 u && ledger8236.coveredSlot ranks8236 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8236,names_0_8236⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8236,names_1_8236⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8236,names_2_8236⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8236,names_3_8236⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8236,names_4_8236⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8236,names_5_8236⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8236,names_6_8236⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8236,names_7_8236⟩)

private theorem pair0_1_8236 : ledger8236.rawTestPair ranks8236 0 1=true :=
  by decide +kernel

private theorem pair0_2_8236 : ledger8236.rawTestPair ranks8236 0 2=true :=
  by decide +kernel

private theorem pair0_3_8236 : ledger8236.rawTestPair ranks8236 0 3=true :=
  by decide +kernel

private theorem pair0_4_8236 : ledger8236.rawTestPair ranks8236 0 4=true :=
  by decide +kernel

private theorem pair0_5_8236 : ledger8236.rawTestPair ranks8236 0 5=true :=
  by decide +kernel

private theorem pair0_6_8236 : ledger8236.rawTestPair ranks8236 0 6=true :=
  by decide +kernel

private theorem pair0_7_8236 : ledger8236.rawTestPair ranks8236 0 7=true :=
  by decide +kernel

private theorem pairs0_8236 : (List.finRange 8).all (ledger8236.rawTestPair ranks8236 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8236.rawTestPair ranks8236 0)
    (by decide +kernel) pair0_1_8236 pair0_2_8236 pair0_3_8236 pair0_4_8236 pair0_5_8236 pair0_6_8236 pair0_7_8236

private theorem pairs1_8236 : (List.finRange 8).all (ledger8236.rawTestPair ranks8236 1)=true :=
  by decide +kernel

private theorem pairs2_8236 : (List.finRange 8).all (ledger8236.rawTestPair ranks8236 2)=true :=
  by decide +kernel

private theorem pairs3_8236 : (List.finRange 8).all (ledger8236.rawTestPair ranks8236 3)=true :=
  by decide +kernel

private theorem pairs4_8236 : (List.finRange 8).all (ledger8236.rawTestPair ranks8236 4)=true :=
  by decide +kernel

private theorem pairs5_8236 : (List.finRange 8).all (ledger8236.rawTestPair ranks8236 5)=true :=
  by decide +kernel

private theorem pairs6_8236 : (List.finRange 8).all (ledger8236.rawTestPair ranks8236 6)=true :=
  by decide +kernel

private theorem pairs7_8236 : (List.finRange 8).all (ledger8236.rawTestPair ranks8236 7)=true :=
  by decide +kernel

private theorem tail_0_8236 : ledger8236.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8236 : ledger8236.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8236 : ledger8236.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8236 : ledger8236.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8236 : ledger8236.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8236 : ledger8236.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8236 : ledger8236.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8236 : ledger8236.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8236 : ledger8236.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8236 : ledger8236.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8236 : ledger8236.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8236 : ledger8236.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8236 : ledger8236.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8236 : ledger8236.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8236 : ledger8236.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8236 : ledger8236.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8236 : ledger8236.searchHeader ranks8236=true :=
  ledger8236.header_of_parts ranks8236 checkedSlots8236
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8236.rawTestPair ranks8236 u)) pairs0_8236 pairs1_8236 pairs2_8236 pairs3_8236 pairs4_8236 pairs5_8236 pairs6_8236 pairs7_8236)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8236.tailWindow) tail_0_8236 tail_1_8236 tail_2_8236 tail_3_8236 tail_4_8236 tail_5_8236 tail_6_8236 tail_7_8236 tail_8_8236 tail_9_8236 tail_10_8236 tail_11_8236 tail_12_8236 tail_13_8236 tail_14_8236 tail_15_8236)

private def state8236_0000 : PriceSearch.SearchPosition := ⟨6,8,[(2,1,2),(4,1,4)],[0,1,3,5,6,7],485097472⟩

private theorem verified8236_0000 : state8236_0000.Tested ledger8236 ranks8236 :=
  by decide +kernel

private def state8236_0001 : PriceSearch.SearchPosition := ⟨7,8,[(2,1,2)],[0,1,3,4,5,6,7],249823232⟩

private def saved8236_0001 : PriceSearch.Saved ledger8236 ranks8236 :=
  PriceSearch.Saved.insert state8236_0000 verified8236_0000 (
    PriceSearch.Saved.empty ledger8236 ranks8236)

private theorem verified8236_0001 : state8236_0001.Tested ledger8236 ranks8236 :=
  saved8236_0001.completes state8236_0001 (by decide +kernel)

private def state8236_0002 : PriceSearch.SearchPosition := ledger8236.rootPosition

private def saved8236_0002 : PriceSearch.Saved ledger8236 ranks8236 :=
  PriceSearch.Saved.insert state8236_0001 verified8236_0001 (
    PriceSearch.Saved.empty ledger8236 ranks8236)

private theorem verified8236_0002 : state8236_0002.Tested ledger8236 ranks8236 :=
  saved8236_0002.completes state8236_0002 (by decide +kernel)

theorem covered8236 : ledger8236.Certificate :=
  ledger8236.certificate_search ranks8236 checkedHeader8236 verified8236_0002

end Levine.BookPair.PriceChecks
