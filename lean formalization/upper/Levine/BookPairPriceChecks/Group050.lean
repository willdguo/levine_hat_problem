import Levine.BookPairPriceData.Part080
import Levine.BookPairPriceData.Part081
import Levine.BookPairPriceData.Part084
import Levine.BookPairPriceRankData.Part080
import Levine.BookPairPriceRankData.Part081
import Levine.BookPairPriceRankData.Part084
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8241 : ledger8241.sortedSlot ranks8241 0=true :=
  by decide +kernel

private theorem ordered_1_8241 : ledger8241.sortedSlot ranks8241 1=true :=
  by decide +kernel

private theorem ordered_2_8241 : ledger8241.sortedSlot ranks8241 2=true :=
  by decide +kernel

private theorem ordered_3_8241 : ledger8241.sortedSlot ranks8241 3=true :=
  by decide +kernel

private theorem ordered_4_8241 : ledger8241.sortedSlot ranks8241 4=true :=
  by decide +kernel

private theorem ordered_5_8241 : ledger8241.sortedSlot ranks8241 5=true :=
  by decide +kernel

private theorem ordered_6_8241 : ledger8241.sortedSlot ranks8241 6=true :=
  by decide +kernel

private theorem ordered_7_8241 : ledger8241.sortedSlot ranks8241 7=true :=
  by decide +kernel

private theorem names_0_8241 : ledger8241.coveredSlot ranks8241 0=true :=
  by decide +kernel

private theorem names_1_8241 : ledger8241.coveredSlot ranks8241 1=true :=
  by decide +kernel

private theorem names_2_8241 : ledger8241.coveredSlot ranks8241 2=true :=
  by decide +kernel

private theorem names_3_8241 : ledger8241.coveredSlot ranks8241 3=true :=
  by decide +kernel

private theorem names_4_8241 : ledger8241.coveredSlot ranks8241 4=true :=
  by decide +kernel

private theorem names_5_8241 : ledger8241.coveredSlot ranks8241 5=true :=
  by decide +kernel

private theorem names_6_8241 : ledger8241.coveredSlot ranks8241 6=true :=
  by decide +kernel

private theorem names_7_8241 : ledger8241.coveredSlot ranks8241 7=true :=
  by decide +kernel

private theorem checkedSlots8241 : ledger8241.slotChecks ranks8241=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8241.sortedSlot ranks8241 u && ledger8241.coveredSlot ranks8241 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8241,names_0_8241⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8241,names_1_8241⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8241,names_2_8241⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8241,names_3_8241⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8241,names_4_8241⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8241,names_5_8241⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8241,names_6_8241⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8241,names_7_8241⟩)

private theorem pair0_1_8241 : ledger8241.rawTestPair ranks8241 0 1=true :=
  by decide +kernel

private theorem pair0_2_8241 : ledger8241.rawTestPair ranks8241 0 2=true :=
  by decide +kernel

private theorem pair0_3_8241 : ledger8241.rawTestPair ranks8241 0 3=true :=
  by decide +kernel

private theorem pair0_4_8241 : ledger8241.rawTestPair ranks8241 0 4=true :=
  by decide +kernel

private theorem pair0_5_8241 : ledger8241.rawTestPair ranks8241 0 5=true :=
  by decide +kernel

private theorem pair0_7_8241 : ledger8241.rawTestPair ranks8241 0 7=true :=
  by decide +kernel

private theorem pairs0_8241 : (List.finRange 8).all (ledger8241.rawTestPair ranks8241 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8241.rawTestPair ranks8241 0)
    (by decide +kernel) pair0_1_8241 pair0_2_8241 pair0_3_8241 pair0_4_8241 pair0_5_8241 (by decide +kernel) pair0_7_8241

private theorem pairs1_8241 : (List.finRange 8).all (ledger8241.rawTestPair ranks8241 1)=true :=
  by decide +kernel

private theorem pairs2_8241 : (List.finRange 8).all (ledger8241.rawTestPair ranks8241 2)=true :=
  by decide +kernel

private theorem pairs3_8241 : (List.finRange 8).all (ledger8241.rawTestPair ranks8241 3)=true :=
  by decide +kernel

private theorem pairs4_8241 : (List.finRange 8).all (ledger8241.rawTestPair ranks8241 4)=true :=
  by decide +kernel

private theorem pairs5_8241 : (List.finRange 8).all (ledger8241.rawTestPair ranks8241 5)=true :=
  by decide +kernel

private theorem pairs6_8241 : (List.finRange 8).all (ledger8241.rawTestPair ranks8241 6)=true :=
  by decide +kernel

private theorem pairs7_8241 : (List.finRange 8).all (ledger8241.rawTestPair ranks8241 7)=true :=
  by decide +kernel

private theorem tail_0_8241 : ledger8241.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8241 : ledger8241.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8241 : ledger8241.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8241 : ledger8241.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8241 : ledger8241.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8241 : ledger8241.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8241 : ledger8241.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8241 : ledger8241.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8241 : ledger8241.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8241 : ledger8241.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8241 : ledger8241.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8241 : ledger8241.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8241 : ledger8241.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8241 : ledger8241.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8241 : ledger8241.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8241 : ledger8241.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8241 : ledger8241.searchHeader ranks8241=true :=
  ledger8241.header_of_parts ranks8241 checkedSlots8241
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8241.rawTestPair ranks8241 u)) pairs0_8241 pairs1_8241 pairs2_8241 pairs3_8241 pairs4_8241 pairs5_8241 pairs6_8241 pairs7_8241)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8241.tailWindow) tail_0_8241 tail_1_8241 tail_2_8241 tail_3_8241 tail_4_8241 tail_5_8241 tail_6_8241 tail_7_8241 tail_8_8241 tail_9_8241 tail_10_8241 tail_11_8241 tail_12_8241 tail_13_8241 tail_14_8241 tail_15_8241)

private def state8241_0000 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(5,0,7),(3,0,2)],[0,2,4,6,7],705257472⟩

private theorem verified8241_0000 : state8241_0000.Tested ledger8241 ranks8241 :=
  by decide +kernel

private def state8241_0001 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(5,0,7)],[0,2,3,4,6,7],474120192⟩

private def saved8241_0001 : PriceSearch.Saved ledger8241 ranks8241 :=
  PriceSearch.Saved.insert state8241_0000 verified8241_0000 (
    PriceSearch.Saved.empty ledger8241 ranks8241)

private theorem verified8241_0001 : state8241_0001.Tested ledger8241 ranks8241 :=
  saved8241_0001.completes state8241_0001 (by decide +kernel)

private def state8241_0002 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(5,0,9)],[0,2,3,4,6,7],429355008⟩

private theorem verified8241_0002 : state8241_0002.Tested ledger8241 ranks8241 :=
  by decide +kernel

private def state8241_0003 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(5,0,8)],[0,2,3,4,6,7],422965248⟩

private theorem verified8241_0003 : state8241_0003.Tested ledger8241 ranks8241 :=
  by decide +kernel

private def state8241_0004 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,4)],[0,2,3,4,5,6,7],253919232⟩

private def saved8241_0004 : PriceSearch.Saved ledger8241 ranks8241 :=
  PriceSearch.Saved.insert state8241_0001 verified8241_0001 (
    PriceSearch.Saved.insert state8241_0002 verified8241_0002 (
    PriceSearch.Saved.insert state8241_0003 verified8241_0003 (
    PriceSearch.Saved.empty ledger8241 ranks8241)))

private theorem verified8241_0004 : state8241_0004.Tested ledger8241 ranks8241 :=
  saved8241_0004.completes state8241_0004 (by decide +kernel)

private def state8241_0005 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,5)],[0,2,3,4,5,6,7],214720512⟩

private theorem verified8241_0005 : state8241_0005.Tested ledger8241 ranks8241 :=
  by decide +kernel

private def state8241_0006 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,3)],[0,2,3,4,5,6,7],196288512⟩

private theorem verified8241_0006 : state8241_0006.Tested ledger8241 ranks8241 :=
  by decide +kernel

private def state8241_0007 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,9)],[0,2,3,4,5,6,7],211894272⟩

private theorem verified8241_0007 : state8241_0007.Tested ledger8241 ranks8241 :=
  by decide +kernel

private def state8241_0008 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,2)],[0,2,3,4,5,6,7],210788352⟩

private theorem verified8241_0008 : state8241_0008.Tested ledger8241 ranks8241 :=
  by decide +kernel

private def state8241_0009 : PriceSearch.SearchPosition := ledger8241.rootPosition

private def saved8241_0009 : PriceSearch.Saved ledger8241 ranks8241 :=
  PriceSearch.Saved.insert state8241_0004 verified8241_0004 (
    PriceSearch.Saved.insert state8241_0005 verified8241_0005 (
    PriceSearch.Saved.insert state8241_0006 verified8241_0006 (
    PriceSearch.Saved.insert state8241_0007 verified8241_0007 (
    PriceSearch.Saved.insert state8241_0008 verified8241_0008 (
    PriceSearch.Saved.empty ledger8241 ranks8241)))))

private theorem verified8241_0009 : state8241_0009.Tested ledger8241 ranks8241 :=
  saved8241_0009.completes state8241_0009 (by decide +kernel)

theorem covered8241 : ledger8241.Certificate :=
  ledger8241.certificate_search ranks8241 checkedHeader8241 verified8241_0009

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8240 : ledger8240.sortedSlot ranks8240 0=true :=
  by decide +kernel

private theorem ordered_1_8240 : ledger8240.sortedSlot ranks8240 1=true :=
  by decide +kernel

private theorem ordered_2_8240 : ledger8240.sortedSlot ranks8240 2=true :=
  by decide +kernel

private theorem ordered_3_8240 : ledger8240.sortedSlot ranks8240 3=true :=
  by decide +kernel

private theorem ordered_4_8240 : ledger8240.sortedSlot ranks8240 4=true :=
  by decide +kernel

private theorem ordered_5_8240 : ledger8240.sortedSlot ranks8240 5=true :=
  by decide +kernel

private theorem ordered_6_8240 : ledger8240.sortedSlot ranks8240 6=true :=
  by decide +kernel

private theorem ordered_7_8240 : ledger8240.sortedSlot ranks8240 7=true :=
  by decide +kernel

private theorem names_0_8240 : ledger8240.coveredSlot ranks8240 0=true :=
  by decide +kernel

private theorem names_1_8240 : ledger8240.coveredSlot ranks8240 1=true :=
  by decide +kernel

private theorem names_2_8240 : ledger8240.coveredSlot ranks8240 2=true :=
  by decide +kernel

private theorem names_3_8240 : ledger8240.coveredSlot ranks8240 3=true :=
  by decide +kernel

private theorem names_4_8240 : ledger8240.coveredSlot ranks8240 4=true :=
  by decide +kernel

private theorem names_5_8240 : ledger8240.coveredSlot ranks8240 5=true :=
  by decide +kernel

private theorem names_6_8240 : ledger8240.coveredSlot ranks8240 6=true :=
  by decide +kernel

private theorem names_7_8240 : ledger8240.coveredSlot ranks8240 7=true :=
  by decide +kernel

private theorem checkedSlots8240 : ledger8240.slotChecks ranks8240=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8240.sortedSlot ranks8240 u && ledger8240.coveredSlot ranks8240 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8240,names_0_8240⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8240,names_1_8240⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8240,names_2_8240⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8240,names_3_8240⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8240,names_4_8240⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8240,names_5_8240⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8240,names_6_8240⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8240,names_7_8240⟩)

private theorem pair0_1_8240 : ledger8240.rawTestPair ranks8240 0 1=true :=
  by decide +kernel

private theorem pair0_2_8240 : ledger8240.rawTestPair ranks8240 0 2=true :=
  by decide +kernel

private theorem pair0_3_8240 : ledger8240.rawTestPair ranks8240 0 3=true :=
  by decide +kernel

private theorem pair0_4_8240 : ledger8240.rawTestPair ranks8240 0 4=true :=
  by decide +kernel

private theorem pair0_5_8240 : ledger8240.rawTestPair ranks8240 0 5=true :=
  by decide +kernel

private theorem pair0_6_8240 : ledger8240.rawTestPair ranks8240 0 6=true :=
  by decide +kernel

private theorem pair0_7_8240 : ledger8240.rawTestPair ranks8240 0 7=true :=
  by decide +kernel

private theorem pairs0_8240 : (List.finRange 8).all (ledger8240.rawTestPair ranks8240 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8240.rawTestPair ranks8240 0)
    (by decide +kernel) pair0_1_8240 pair0_2_8240 pair0_3_8240 pair0_4_8240 pair0_5_8240 pair0_6_8240 pair0_7_8240

private theorem pairs1_8240 : (List.finRange 8).all (ledger8240.rawTestPair ranks8240 1)=true :=
  by decide +kernel

private theorem pairs2_8240 : (List.finRange 8).all (ledger8240.rawTestPair ranks8240 2)=true :=
  by decide +kernel

private theorem pairs3_8240 : (List.finRange 8).all (ledger8240.rawTestPair ranks8240 3)=true :=
  by decide +kernel

private theorem pairs4_8240 : (List.finRange 8).all (ledger8240.rawTestPair ranks8240 4)=true :=
  by decide +kernel

private theorem pairs5_8240 : (List.finRange 8).all (ledger8240.rawTestPair ranks8240 5)=true :=
  by decide +kernel

private theorem pairs6_8240 : (List.finRange 8).all (ledger8240.rawTestPair ranks8240 6)=true :=
  by decide +kernel

private theorem pairs7_8240 : (List.finRange 8).all (ledger8240.rawTestPair ranks8240 7)=true :=
  by decide +kernel

private theorem tail_0_8240 : ledger8240.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8240 : ledger8240.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8240 : ledger8240.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8240 : ledger8240.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8240 : ledger8240.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8240 : ledger8240.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8240 : ledger8240.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8240 : ledger8240.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8240 : ledger8240.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8240 : ledger8240.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8240 : ledger8240.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8240 : ledger8240.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8240 : ledger8240.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8240 : ledger8240.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8240 : ledger8240.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8240 : ledger8240.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8240 : ledger8240.searchHeader ranks8240=true :=
  ledger8240.header_of_parts ranks8240 checkedSlots8240
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8240.rawTestPair ranks8240 u)) pairs0_8240 pairs1_8240 pairs2_8240 pairs3_8240 pairs4_8240 pairs5_8240 pairs6_8240 pairs7_8240)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8240.tailWindow) tail_0_8240 tail_1_8240 tail_2_8240 tail_3_8240 tail_4_8240 tail_5_8240 tail_6_8240 tail_7_8240 tail_8_8240 tail_9_8240 tail_10_8240 tail_11_8240 tail_12_8240 tail_13_8240 tail_14_8240 tail_15_8240)

private def state8240_0000 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,4),(3,0,2),(5,0,7)],[0,2,4,6,7],732168192⟩

private theorem verified8240_0000 : state8240_0000.Tested ledger8240 ranks8240 :=
  by decide +kernel

private def state8240_0001 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,4),(3,0,2)],[0,2,4,5,6,7],500170752⟩

private def saved8240_0001 : PriceSearch.Saved ledger8240 ranks8240 :=
  PriceSearch.Saved.insert state8240_0000 verified8240_0000 (
    PriceSearch.Saved.empty ledger8240 ranks8240)

private theorem verified8240_0001 : state8240_0001.Tested ledger8240 ranks8240 :=
  saved8240_0001.completes state8240_0001 (by decide +kernel)

private def state8240_0002 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(3,0,8)],[0,2,4,5,6,7],451018752⟩

private theorem verified8240_0002 : state8240_0002.Tested ledger8240 ranks8240 :=
  by decide +kernel

private def state8240_0003 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,4),(3,0,5)],[0,2,4,5,6,7],447086592⟩

private theorem verified8240_0003 : state8240_0003.Tested ledger8240 ranks8240 :=
  by decide +kernel

private def state8240_0004 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,4),(3,0,6)],[0,2,4,5,6,7],441188352⟩

private theorem verified8240_0004 : state8240_0004.Tested ledger8240 ranks8240 :=
  by decide +kernel

private def state8240_0005 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,4),(3,0,1)],[0,2,4,5,6,7],441188352⟩

private theorem verified8240_0005 : state8240_0005.Tested ledger8240 ranks8240 :=
  by decide +kernel

private def state8240_0006 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,4),(3,0,3)],[0,2,4,5,6,7],439222272⟩

private theorem verified8240_0006 : state8240_0006.Tested ledger8240 ranks8240 :=
  by decide +kernel

private def state8240_0007 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,4)],[0,2,3,4,5,6,7],260308992⟩

private def saved8240_0007 : PriceSearch.Saved ledger8240 ranks8240 :=
  PriceSearch.Saved.insert state8240_0001 verified8240_0001 (
    PriceSearch.Saved.insert state8240_0002 verified8240_0002 (
    PriceSearch.Saved.insert state8240_0003 verified8240_0003 (
    PriceSearch.Saved.insert state8240_0004 verified8240_0004 (
    PriceSearch.Saved.insert state8240_0005 verified8240_0005 (
    PriceSearch.Saved.insert state8240_0006 verified8240_0006 (
    PriceSearch.Saved.empty ledger8240 ranks8240))))))

private theorem verified8240_0007 : state8240_0007.Tested ledger8240 ranks8240 :=
  saved8240_0007.completes state8240_0007 (by decide +kernel)

private def state8240_0008 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,8)],[0,2,3,4,5,6,7],215089152⟩

private theorem verified8240_0008 : state8240_0008.Tested ledger8240 ranks8240 :=
  by decide +kernel

private def state8240_0009 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,7)],[0,2,3,4,5,6,7],207224832⟩

private theorem verified8240_0009 : state8240_0009.Tested ledger8240 ranks8240 :=
  by decide +kernel

private def state8240_0010 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,2)],[0,2,3,4,5,6,7],207224832⟩

private theorem verified8240_0010 : state8240_0010.Tested ledger8240 ranks8240 :=
  by decide +kernel

private def state8240_0011 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,6)],[0,2,3,4,5,6,7],205258752⟩

private theorem verified8240_0011 : state8240_0011.Tested ledger8240 ranks8240 :=
  by decide +kernel

private def state8240_0012 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,3)],[0,2,3,4,5,6,7],203292672⟩

private theorem verified8240_0012 : state8240_0012.Tested ledger8240 ranks8240 :=
  by decide +kernel

private def state8240_0013 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,1)],[0,2,3,4,5,6,7],205258752⟩

private theorem verified8240_0013 : state8240_0013.Tested ledger8240 ranks8240 :=
  by decide +kernel

private def state8240_0014 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,5)],[0,2,3,4,5,6,7],217055232⟩

private theorem verified8240_0014 : state8240_0014.Tested ledger8240 ranks8240 :=
  by decide +kernel

private def state8240_0015 : PriceSearch.SearchPosition := ledger8240.rootPosition

private def saved8240_0015 : PriceSearch.Saved ledger8240 ranks8240 :=
  PriceSearch.Saved.insert state8240_0007 verified8240_0007 (
    PriceSearch.Saved.insert state8240_0008 verified8240_0008 (
    PriceSearch.Saved.insert state8240_0009 verified8240_0009 (
    PriceSearch.Saved.insert state8240_0010 verified8240_0010 (
    PriceSearch.Saved.insert state8240_0011 verified8240_0011 (
    PriceSearch.Saved.insert state8240_0012 verified8240_0012 (
    PriceSearch.Saved.insert state8240_0013 verified8240_0013 (
    PriceSearch.Saved.insert state8240_0014 verified8240_0014 (
    PriceSearch.Saved.empty ledger8240 ranks8240))))))))

private theorem verified8240_0015 : state8240_0015.Tested ledger8240 ranks8240 :=
  saved8240_0015.completes state8240_0015 (by decide +kernel)

theorem covered8240 : ledger8240.Certificate :=
  ledger8240.certificate_search ranks8240 checkedHeader8240 verified8240_0015

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8244 : ledger8244.sortedSlot ranks8244 0=true :=
  by decide +kernel

private theorem ordered_1_8244 : ledger8244.sortedSlot ranks8244 1=true :=
  by decide +kernel

private theorem ordered_2_8244 : ledger8244.sortedSlot ranks8244 2=true :=
  by decide +kernel

private theorem ordered_3_8244 : ledger8244.sortedSlot ranks8244 3=true :=
  by decide +kernel

private theorem ordered_4_8244 : ledger8244.sortedSlot ranks8244 4=true :=
  by decide +kernel

private theorem ordered_5_8244 : ledger8244.sortedSlot ranks8244 5=true :=
  by decide +kernel

private theorem ordered_6_8244 : ledger8244.sortedSlot ranks8244 6=true :=
  by decide +kernel

private theorem ordered_7_8244 : ledger8244.sortedSlot ranks8244 7=true :=
  by decide +kernel

private theorem names_0_8244 : ledger8244.coveredSlot ranks8244 0=true :=
  by decide +kernel

private theorem names_1_8244 : ledger8244.coveredSlot ranks8244 1=true :=
  by decide +kernel

private theorem names_2_8244 : ledger8244.coveredSlot ranks8244 2=true :=
  by decide +kernel

private theorem names_3_8244 : ledger8244.coveredSlot ranks8244 3=true :=
  by decide +kernel

private theorem names_4_8244 : ledger8244.coveredSlot ranks8244 4=true :=
  by decide +kernel

private theorem names_5_8244 : ledger8244.coveredSlot ranks8244 5=true :=
  by decide +kernel

private theorem names_6_8244 : ledger8244.coveredSlot ranks8244 6=true :=
  by decide +kernel

private theorem names_7_8244 : ledger8244.coveredSlot ranks8244 7=true :=
  by decide +kernel

private theorem checkedSlots8244 : ledger8244.slotChecks ranks8244=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8244.sortedSlot ranks8244 u && ledger8244.coveredSlot ranks8244 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8244,names_0_8244⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8244,names_1_8244⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8244,names_2_8244⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8244,names_3_8244⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8244,names_4_8244⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8244,names_5_8244⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8244,names_6_8244⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8244,names_7_8244⟩)

private theorem pairs0_8244 : (List.finRange 8).all (ledger8244.rawTestPair ranks8244 0)=true :=
  by decide +kernel

private theorem pairs1_8244 : (List.finRange 8).all (ledger8244.rawTestPair ranks8244 1)=true :=
  by decide +kernel

private theorem pairs2_8244 : (List.finRange 8).all (ledger8244.rawTestPair ranks8244 2)=true :=
  by decide +kernel

private theorem pairs3_8244 : (List.finRange 8).all (ledger8244.rawTestPair ranks8244 3)=true :=
  by decide +kernel

private theorem pairs4_8244 : (List.finRange 8).all (ledger8244.rawTestPair ranks8244 4)=true :=
  by decide +kernel

private theorem pairs5_8244 : (List.finRange 8).all (ledger8244.rawTestPair ranks8244 5)=true :=
  by decide +kernel

private theorem pairs6_8244 : (List.finRange 8).all (ledger8244.rawTestPair ranks8244 6)=true :=
  by decide +kernel

private theorem pairs7_8244 : (List.finRange 8).all (ledger8244.rawTestPair ranks8244 7)=true :=
  by decide +kernel

private theorem tail_0_8244 : ledger8244.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8244 : ledger8244.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8244 : ledger8244.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8244 : ledger8244.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8244 : ledger8244.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8244 : ledger8244.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8244 : ledger8244.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8244 : ledger8244.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8244 : ledger8244.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8244 : ledger8244.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8244 : ledger8244.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8244 : ledger8244.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8244 : ledger8244.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8244 : ledger8244.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8244 : ledger8244.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8244 : ledger8244.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8244 : ledger8244.searchHeader ranks8244=true :=
  ledger8244.header_of_parts ranks8244 checkedSlots8244
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8244.rawTestPair ranks8244 u)) pairs0_8244 pairs1_8244 pairs2_8244 pairs3_8244 pairs4_8244 pairs5_8244 pairs6_8244 pairs7_8244)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8244.tailWindow) tail_0_8244 tail_1_8244 tail_2_8244 tail_3_8244 tail_4_8244 tail_5_8244 tail_6_8244 tail_7_8244 tail_8_8244 tail_9_8244 tail_10_8244 tail_11_8244 tail_12_8244 tail_13_8244 tail_14_8244 tail_15_8244)

private def state8244_0000 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,8),(2,1,3),(7,0,6)],[0,1,3,4,6],663773184⟩

private theorem verified8244_0000 : state8244_0000.Tested ledger8244 ranks8244 :=
  by decide +kernel

private def state8244_0001 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,8),(2,1,3)],[0,1,3,4,6,7],470298624⟩

private def saved8244_0001 : PriceSearch.Saved ledger8244 ranks8244 :=
  PriceSearch.Saved.insert state8244_0000 verified8244_0000 (
    PriceSearch.Saved.empty ledger8244 ranks8244)

private theorem verified8244_0001 : state8244_0001.Tested ledger8244 ranks8244 :=
  saved8244_0001.completes state8244_0001 (by decide +kernel)

private def state8244_0002 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,8),(2,1,2)],[0,1,3,4,6,7],414265344⟩

private theorem verified8244_0002 : state8244_0002.Tested ledger8244 ranks8244 :=
  by decide +kernel

private def state8244_0003 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,8),(2,1,4)],[0,1,3,4,6,7],414265344⟩

private theorem verified8244_0003 : state8244_0003.Tested ledger8244 ranks8244 :=
  by decide +kernel

private def state8244_0004 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,8),(2,1,9)],[0,1,3,4,6,7],423051264⟩

private theorem verified8244_0004 : state8244_0004.Tested ledger8244 ranks8244 :=
  by decide +kernel

private def state8244_0005 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,8),(2,1,10)],[0,1,3,4,6,7],423051264⟩

private theorem verified8244_0005 : state8244_0005.Tested ledger8244 ranks8244 :=
  by decide +kernel

private def state8244_0006 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,8),(2,1,8)],[0,1,3,4,6,7],411746304⟩

private theorem verified8244_0006 : state8244_0006.Tested ledger8244 ranks8244 :=
  by decide +kernel

private def state8244_0007 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,9),(2,1,3)],[0,1,3,4,6,7],449593344⟩

private theorem verified8244_0007 : state8244_0007.Tested ledger8244 ranks8244 :=
  by decide +kernel

private def state8244_0008 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,10),(2,1,3)],[0,1,3,4,6,7],449593344⟩

private theorem verified8244_0008 : state8244_0008.Tested ledger8244 ranks8244 :=
  by decide +kernel

private def state8244_0009 : PriceSearch.SearchPosition := ⟨7,11,[(5,0,9)],[0,1,2,3,4,6,7],217473024⟩

private def saved8244_0009 : PriceSearch.Saved ledger8244 ranks8244 :=
  PriceSearch.Saved.insert state8244_0007 verified8244_0007 (
    PriceSearch.Saved.empty ledger8244 ranks8244)

private theorem verified8244_0009 : state8244_0009.Tested ledger8244 ranks8244 :=
  saved8244_0009.completes state8244_0009 (by decide +kernel)

private def state8244_0010 : PriceSearch.SearchPosition := ⟨7,11,[(5,0,10)],[0,1,2,3,4,6,7],217473024⟩

private def saved8244_0010 : PriceSearch.Saved ledger8244 ranks8244 :=
  PriceSearch.Saved.insert state8244_0008 verified8244_0008 (
    PriceSearch.Saved.empty ledger8244 ranks8244)

private theorem verified8244_0010 : state8244_0010.Tested ledger8244 ranks8244 :=
  saved8244_0010.completes state8244_0010 (by decide +kernel)

private def state8244_0011 : PriceSearch.SearchPosition := ⟨7,11,[(5,0,8)],[0,1,2,3,4,6,7],234553344⟩

private def saved8244_0011 : PriceSearch.Saved ledger8244 ranks8244 :=
  PriceSearch.Saved.insert state8244_0001 verified8244_0001 (
    PriceSearch.Saved.insert state8244_0002 verified8244_0002 (
    PriceSearch.Saved.insert state8244_0003 verified8244_0003 (
    PriceSearch.Saved.insert state8244_0004 verified8244_0004 (
    PriceSearch.Saved.insert state8244_0005 verified8244_0005 (
    PriceSearch.Saved.insert state8244_0006 verified8244_0006 (
    PriceSearch.Saved.empty ledger8244 ranks8244))))))

private theorem verified8244_0011 : state8244_0011.Tested ledger8244 ranks8244 :=
  saved8244_0011.completes state8244_0011 (by decide +kernel)

private def state8244_0012 : PriceSearch.SearchPosition := ⟨7,12,[(5,0,11)],[0,1,2,3,4,6,7],203894784⟩

private theorem verified8244_0012 : state8244_0012.Tested ledger8244 ranks8244 :=
  by decide +kernel

private def state8244_0013 : PriceSearch.SearchPosition := ⟨7,11,[(5,0,2)],[0,1,2,3,4,6,7],199839744⟩

private theorem verified8244_0013 : state8244_0013.Tested ledger8244 ranks8244 :=
  by decide +kernel

private def state8244_0014 : PriceSearch.SearchPosition := ⟨7,11,[(5,0,4)],[0,1,2,3,4,6,7],199839744⟩

private theorem verified8244_0014 : state8244_0014.Tested ledger8244 ranks8244 :=
  by decide +kernel

private def state8244_0015 : PriceSearch.SearchPosition := ⟨7,11,[(5,0,3)],[0,1,2,3,4,6,7],199102464⟩

private theorem verified8244_0015 : state8244_0015.Tested ledger8244 ranks8244 :=
  by decide +kernel

private def state8244_0016 : PriceSearch.SearchPosition := ⟨7,11,[(5,0,5)],[0,1,2,3,4,6,7],199102464⟩

private theorem verified8244_0016 : state8244_0016.Tested ledger8244 ranks8244 :=
  by decide +kernel

private def state8244_0017 : PriceSearch.SearchPosition := ⟨7,11,[(5,0,7)],[0,1,2,3,4,6,7],199102464⟩

private theorem verified8244_0017 : state8244_0017.Tested ledger8244 ranks8244 :=
  by decide +kernel

private def state8244_0018 : PriceSearch.SearchPosition := ledger8244.rootPosition

private def saved8244_0018 : PriceSearch.Saved ledger8244 ranks8244 :=
  PriceSearch.Saved.insert state8244_0009 verified8244_0009 (
    PriceSearch.Saved.insert state8244_0010 verified8244_0010 (
    PriceSearch.Saved.insert state8244_0011 verified8244_0011 (
    PriceSearch.Saved.insert state8244_0012 verified8244_0012 (
    PriceSearch.Saved.insert state8244_0013 verified8244_0013 (
    PriceSearch.Saved.insert state8244_0014 verified8244_0014 (
    PriceSearch.Saved.insert state8244_0015 verified8244_0015 (
    PriceSearch.Saved.insert state8244_0016 verified8244_0016 (
    PriceSearch.Saved.insert state8244_0017 verified8244_0017 (
    PriceSearch.Saved.empty ledger8244 ranks8244)))))))))

private theorem verified8244_0018 : state8244_0018.Tested ledger8244 ranks8244 :=
  saved8244_0018.completes state8244_0018 (by decide +kernel)

theorem covered8244 : ledger8244.Certificate :=
  ledger8244.certificate_search ranks8244 checkedHeader8244 verified8244_0018

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8243 : ledger8243.sortedSlot ranks8243 0=true :=
  by decide +kernel

private theorem ordered_1_8243 : ledger8243.sortedSlot ranks8243 1=true :=
  by decide +kernel

private theorem ordered_2_8243 : ledger8243.sortedSlot ranks8243 2=true :=
  by decide +kernel

private theorem ordered_3_8243 : ledger8243.sortedSlot ranks8243 3=true :=
  by decide +kernel

private theorem ordered_4_8243 : ledger8243.sortedSlot ranks8243 4=true :=
  by decide +kernel

private theorem ordered_5_8243 : ledger8243.sortedSlot ranks8243 5=true :=
  by decide +kernel

private theorem ordered_6_8243 : ledger8243.sortedSlot ranks8243 6=true :=
  by decide +kernel

private theorem ordered_7_8243 : ledger8243.sortedSlot ranks8243 7=true :=
  by decide +kernel

private theorem names_0_8243 : ledger8243.coveredSlot ranks8243 0=true :=
  by decide +kernel

private theorem names_1_8243 : ledger8243.coveredSlot ranks8243 1=true :=
  by decide +kernel

private theorem names_2_8243 : ledger8243.coveredSlot ranks8243 2=true :=
  by decide +kernel

private theorem names_3_8243 : ledger8243.coveredSlot ranks8243 3=true :=
  by decide +kernel

private theorem names_4_8243 : ledger8243.coveredSlot ranks8243 4=true :=
  by decide +kernel

private theorem names_5_8243 : ledger8243.coveredSlot ranks8243 5=true :=
  by decide +kernel

private theorem names_6_8243 : ledger8243.coveredSlot ranks8243 6=true :=
  by decide +kernel

private theorem names_7_8243 : ledger8243.coveredSlot ranks8243 7=true :=
  by decide +kernel

private theorem checkedSlots8243 : ledger8243.slotChecks ranks8243=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8243.sortedSlot ranks8243 u && ledger8243.coveredSlot ranks8243 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8243,names_0_8243⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8243,names_1_8243⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8243,names_2_8243⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8243,names_3_8243⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8243,names_4_8243⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8243,names_5_8243⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8243,names_6_8243⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8243,names_7_8243⟩)

private theorem pair0_1_8243 : ledger8243.rawTestPair ranks8243 0 1=true :=
  by decide +kernel

private theorem pair0_2_8243 : ledger8243.rawTestPair ranks8243 0 2=true :=
  by decide +kernel

private theorem pair0_3_8243 : ledger8243.rawTestPair ranks8243 0 3=true :=
  by decide +kernel

private theorem pair0_4_8243 : ledger8243.rawTestPair ranks8243 0 4=true :=
  by decide +kernel

private theorem pair0_5_8243 : ledger8243.rawTestPair ranks8243 0 5=true :=
  by decide +kernel

private theorem pair0_6_8243 : ledger8243.rawTestPair ranks8243 0 6=true :=
  by decide +kernel

private theorem pair0_7_8243 : ledger8243.rawTestPair ranks8243 0 7=true :=
  by decide +kernel

private theorem pairs0_8243 : (List.finRange 8).all (ledger8243.rawTestPair ranks8243 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8243.rawTestPair ranks8243 0)
    (by decide +kernel) pair0_1_8243 pair0_2_8243 pair0_3_8243 pair0_4_8243 pair0_5_8243 pair0_6_8243 pair0_7_8243

private theorem pairs1_8243 : (List.finRange 8).all (ledger8243.rawTestPair ranks8243 1)=true :=
  by decide +kernel

private theorem pairs2_8243 : (List.finRange 8).all (ledger8243.rawTestPair ranks8243 2)=true :=
  by decide +kernel

private theorem pairs3_8243 : (List.finRange 8).all (ledger8243.rawTestPair ranks8243 3)=true :=
  by decide +kernel

private theorem pairs4_8243 : (List.finRange 8).all (ledger8243.rawTestPair ranks8243 4)=true :=
  by decide +kernel

private theorem pairs5_8243 : (List.finRange 8).all (ledger8243.rawTestPair ranks8243 5)=true :=
  by decide +kernel

private theorem pairs6_8243 : (List.finRange 8).all (ledger8243.rawTestPair ranks8243 6)=true :=
  by decide +kernel

private theorem pairs7_8243 : (List.finRange 8).all (ledger8243.rawTestPair ranks8243 7)=true :=
  by decide +kernel

private theorem tail_0_8243 : ledger8243.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8243 : ledger8243.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8243 : ledger8243.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8243 : ledger8243.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8243 : ledger8243.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8243 : ledger8243.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8243 : ledger8243.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8243 : ledger8243.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8243 : ledger8243.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8243 : ledger8243.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8243 : ledger8243.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8243 : ledger8243.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8243 : ledger8243.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8243 : ledger8243.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8243 : ledger8243.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8243 : ledger8243.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8243 : ledger8243.searchHeader ranks8243=true :=
  ledger8243.header_of_parts ranks8243 checkedSlots8243
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8243.rawTestPair ranks8243 u)) pairs0_8243 pairs1_8243 pairs2_8243 pairs3_8243 pairs4_8243 pairs5_8243 pairs6_8243 pairs7_8243)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8243.tailWindow) tail_0_8243 tail_1_8243 tail_2_8243 tail_3_8243 tail_4_8243 tail_5_8243 tail_6_8243 tail_7_8243 tail_8_8243 tail_9_8243 tail_10_8243 tail_11_8243 tail_12_8243 tail_13_8243 tail_14_8243 tail_15_8243)

private def state8243_0000 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,8),(2,1,3),(4,1,5),(1,0,4)],[0,3,6,7],925704192⟩

private theorem verified8243_0000 : state8243_0000.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0001 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,8),(2,1,3),(4,1,5)],[0,1,3,6,7],733028352⟩

private def saved8243_0001 : PriceSearch.Saved ledger8243 ranks8243 :=
  PriceSearch.Saved.insert state8243_0000 verified8243_0000 (
    PriceSearch.Saved.empty ledger8243 ranks8243)

private theorem verified8243_0001 : state8243_0001.Tested ledger8243 ranks8243 :=
  saved8243_0001.completes state8243_0001 (by decide +kernel)

private def state8243_0002 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,8),(2,1,3),(4,1,10)],[0,1,3,6,7],685873152⟩

private theorem verified8243_0002 : state8243_0002.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0003 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,8),(2,1,3),(4,1,9)],[0,1,3,6,7],693092352⟩

private theorem verified8243_0003 : state8243_0003.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0004 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,8),(2,1,3),(4,1,2)],[0,1,3,6,7],684552192⟩

private theorem verified8243_0004 : state8243_0004.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0005 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,8),(2,1,3),(4,1,0)],[0,1,3,6,7],688054272⟩

private theorem verified8243_0005 : state8243_0005.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0006 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,8),(2,1,3),(4,1,8)],[0,1,3,6,7],669622272⟩

private theorem verified8243_0006 : state8243_0006.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0007 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,8),(2,1,3),(4,1,6)],[0,1,3,6,7],680558592⟩

private theorem verified8243_0007 : state8243_0007.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0008 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,8),(2,1,3),(4,1,3)],[0,1,3,6,7],678838272⟩

private theorem verified8243_0008 : state8243_0008.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0009 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,8),(2,1,3),(4,1,7)],[0,1,3,6,7],676319232⟩

private theorem verified8243_0009 : state8243_0009.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0010 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,8),(2,1,9),(4,1,5)],[0,1,3,6,7],693092352⟩

private theorem verified8243_0010 : state8243_0010.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0011 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,8),(2,1,0),(4,1,5)],[0,1,3,6,7],688054272⟩

private theorem verified8243_0011 : state8243_0011.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0012 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,8),(2,1,10),(4,1,5)],[0,1,3,6,7],685873152⟩

private theorem verified8243_0012 : state8243_0012.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0013 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,8),(2,1,2),(4,1,5)],[0,1,3,6,7],684552192⟩

private theorem verified8243_0013 : state8243_0013.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0014 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,8),(2,1,3)],[0,1,3,4,6,7],499617792⟩

private def saved8243_0014 : PriceSearch.Saved ledger8243 ranks8243 :=
  PriceSearch.Saved.insert state8243_0001 verified8243_0001 (
    PriceSearch.Saved.insert state8243_0002 verified8243_0002 (
    PriceSearch.Saved.insert state8243_0003 verified8243_0003 (
    PriceSearch.Saved.insert state8243_0004 verified8243_0004 (
    PriceSearch.Saved.insert state8243_0005 verified8243_0005 (
    PriceSearch.Saved.insert state8243_0006 verified8243_0006 (
    PriceSearch.Saved.insert state8243_0007 verified8243_0007 (
    PriceSearch.Saved.insert state8243_0008 verified8243_0008 (
    PriceSearch.Saved.insert state8243_0009 verified8243_0009 (
    PriceSearch.Saved.empty ledger8243 ranks8243)))))))))

private theorem verified8243_0014 : state8243_0014.Tested ledger8243 ranks8243 :=
  saved8243_0014.completes state8243_0014 (by decide +kernel)

private def state8243_0015 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,8),(2,1,10)],[0,1,3,4,6,7],452954112⟩

private def saved8243_0015 : PriceSearch.Saved ledger8243 ranks8243 :=
  PriceSearch.Saved.insert state8243_0012 verified8243_0012 (
    PriceSearch.Saved.empty ledger8243 ranks8243)

private theorem verified8243_0015 : state8243_0015.Tested ledger8243 ranks8243 :=
  saved8243_0015.completes state8243_0015 (by decide +kernel)

private def state8243_0016 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,8),(2,1,4)],[0,1,3,4,6,7],448991232⟩

private theorem verified8243_0016 : state8243_0016.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0017 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,8),(2,1,9)],[0,1,3,4,6,7],460050432⟩

private def saved8243_0017 : PriceSearch.Saved ledger8243 ranks8243 :=
  PriceSearch.Saved.insert state8243_0010 verified8243_0010 (
    PriceSearch.Saved.empty ledger8243 ranks8243)

private theorem verified8243_0017 : state8243_0017.Tested ledger8243 ranks8243 :=
  saved8243_0017.completes state8243_0017 (by decide +kernel)

private def state8243_0018 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,8),(2,1,5)],[0,1,3,4,6,7],450834432⟩

private theorem verified8243_0018 : state8243_0018.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0019 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,8),(2,1,0)],[0,1,3,4,6,7],454582272⟩

private def saved8243_0019 : PriceSearch.Saved ledger8243 ranks8243 :=
  PriceSearch.Saved.insert state8243_0011 verified8243_0011 (
    PriceSearch.Saved.empty ledger8243 ranks8243)

private theorem verified8243_0019 : state8243_0019.Tested ledger8243 ranks8243 :=
  saved8243_0019.completes state8243_0019 (by decide +kernel)

private def state8243_0020 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,8),(2,1,2)],[0,1,3,4,6,7],448991232⟩

private def saved8243_0020 : PriceSearch.Saved ledger8243 ranks8243 :=
  PriceSearch.Saved.insert state8243_0013 verified8243_0013 (
    PriceSearch.Saved.empty ledger8243 ranks8243)

private theorem verified8243_0020 : state8243_0020.Tested ledger8243 ranks8243 :=
  saved8243_0020.completes state8243_0020 (by decide +kernel)

private def state8243_0021 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,8),(2,1,7)],[0,1,3,4,6,7],450834432⟩

private theorem verified8243_0021 : state8243_0021.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0022 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,8),(2,1,6)],[0,1,3,4,6,7],439222272⟩

private theorem verified8243_0022 : state8243_0022.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0023 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,8),(2,1,8)],[0,1,3,4,6,7],437870592⟩

private theorem verified8243_0023 : state8243_0023.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0024 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,8),(2,10,3)],[0,1,3,4,6,7],398671872⟩

private theorem verified8243_0024 : state8243_0024.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0025 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,9),(1,0,4),(4,1,5)],[0,2,3,6,7],683507712⟩

private theorem verified8243_0025 : state8243_0025.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0026 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,9),(1,0,4)],[0,2,3,4,6,7],482598912⟩

private def saved8243_0026 : PriceSearch.Saved ledger8243 ranks8243 :=
  PriceSearch.Saved.insert state8243_0025 verified8243_0025 (
    PriceSearch.Saved.empty ledger8243 ranks8243)

private theorem verified8243_0026 : state8243_0026.Tested ledger8243 ranks8243 :=
  saved8243_0026.completes state8243_0026 (by decide +kernel)

private def state8243_0027 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,9),(1,0,8)],[0,2,3,4,6,7],449175552⟩

private theorem verified8243_0027 : state8243_0027.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0028 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,9),(1,0,10)],[0,2,3,4,6,7],441280512⟩

private theorem verified8243_0028 : state8243_0028.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0029 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,9),(1,0,1)],[0,2,3,4,6,7],441556992⟩

private theorem verified8243_0029 : state8243_0029.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0030 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,9),(1,0,6)],[0,2,3,4,6,7],440082432⟩

private theorem verified8243_0030 : state8243_0030.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0031 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,9),(1,0,7)],[0,2,3,4,6,7],437133312⟩

private theorem verified8243_0031 : state8243_0031.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0032 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,9),(1,0,3)],[0,2,3,4,6,7],437133312⟩

private theorem verified8243_0032 : state8243_0032.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0033 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,10),(2,1,3),(4,1,5)],[0,1,3,6,7],686088192⟩

private theorem verified8243_0033 : state8243_0033.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0034 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,10),(2,1,3)],[0,1,3,4,6,7],454858752⟩

private def saved8243_0034 : PriceSearch.Saved ledger8243 ranks8243 :=
  PriceSearch.Saved.insert state8243_0033 verified8243_0033 (
    PriceSearch.Saved.empty ledger8243 ranks8243)

private theorem verified8243_0034 : state8243_0034.Tested ledger8243 ranks8243 :=
  saved8243_0034.completes state8243_0034 (by decide +kernel)

private def state8243_0035 : PriceSearch.SearchPosition := ⟨6,12,[(5,0,10),(2,1,11)],[0,1,3,4,6,7],410155008⟩

private theorem verified8243_0035 : state8243_0035.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0036 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,10),(2,1,0)],[0,1,3,4,6,7],412674048⟩

private theorem verified8243_0036 : state8243_0036.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0037 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,10),(2,1,10)],[0,1,3,4,6,7],405070848⟩

private theorem verified8243_0037 : state8243_0037.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0038 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,2),(2,1,3)],[0,1,3,4,6,7],453230592⟩

private theorem verified8243_0038 : state8243_0038.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0039 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,2),(2,1,10)],[0,1,3,4,6,7],408419328⟩

private theorem verified8243_0039 : state8243_0039.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0040 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,4),(2,1,3)],[0,1,3,4,6,7],453230592⟩

private theorem verified8243_0040 : state8243_0040.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0041 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,6),(2,1,3)],[0,1,3,4,6,7],447578112⟩

private theorem verified8243_0041 : state8243_0041.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0042 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,3),(2,1,3)],[0,1,3,4,6,7],451448832⟩

private theorem verified8243_0042 : state8243_0042.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0043 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,3),(2,1,10)],[0,1,3,4,6,7],411660288⟩

private theorem verified8243_0043 : state8243_0043.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0044 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,5),(2,1,3)],[0,1,3,4,6,7],450527232⟩

private theorem verified8243_0044 : state8243_0044.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0045 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,5),(2,1,10)],[0,1,3,4,6,7],405900288⟩

private theorem verified8243_0045 : state8243_0045.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0046 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,7),(2,1,3)],[0,1,3,4,6,7],450527232⟩

private theorem verified8243_0046 : state8243_0046.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0047 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,7),(2,1,10)],[0,1,3,4,6,7],405900288⟩

private theorem verified8243_0047 : state8243_0047.Tested ledger8243 ranks8243 :=
  by decide +kernel

private def state8243_0048 : PriceSearch.SearchPosition := ⟨7,10,[(5,0,8)],[0,1,2,3,4,6,7],261783552⟩

private def saved8243_0048 : PriceSearch.Saved ledger8243 ranks8243 :=
  PriceSearch.Saved.insert state8243_0014 verified8243_0014 (
    PriceSearch.Saved.insert state8243_0015 verified8243_0015 (
    PriceSearch.Saved.insert state8243_0016 verified8243_0016 (
    PriceSearch.Saved.insert state8243_0017 verified8243_0017 (
    PriceSearch.Saved.insert state8243_0018 verified8243_0018 (
    PriceSearch.Saved.insert state8243_0019 verified8243_0019 (
    PriceSearch.Saved.insert state8243_0020 verified8243_0020 (
    PriceSearch.Saved.insert state8243_0021 verified8243_0021 (
    PriceSearch.Saved.insert state8243_0022 verified8243_0022 (
    PriceSearch.Saved.insert state8243_0023 verified8243_0023 (
    PriceSearch.Saved.insert state8243_0024 verified8243_0024 (
    PriceSearch.Saved.empty ledger8243 ranks8243)))))))))))

private theorem verified8243_0048 : state8243_0048.Tested ledger8243 ranks8243 :=
  saved8243_0048.completes state8243_0048 (by decide +kernel)

private def state8243_0049 : PriceSearch.SearchPosition := ⟨7,10,[(5,0,2)],[0,1,2,3,4,6,7],216870912⟩

private def saved8243_0049 : PriceSearch.Saved ledger8243 ranks8243 :=
  PriceSearch.Saved.insert state8243_0038 verified8243_0038 (
    PriceSearch.Saved.insert state8243_0039 verified8243_0039 (
    PriceSearch.Saved.empty ledger8243 ranks8243))

private theorem verified8243_0049 : state8243_0049.Tested ledger8243 ranks8243 :=
  saved8243_0049.completes state8243_0049 (by decide +kernel)

private def state8243_0050 : PriceSearch.SearchPosition := ⟨7,11,[(5,0,10)],[0,1,2,3,4,6,7],219328512⟩

private def saved8243_0050 : PriceSearch.Saved ledger8243 ranks8243 :=
  PriceSearch.Saved.insert state8243_0034 verified8243_0034 (
    PriceSearch.Saved.insert state8243_0035 verified8243_0035 (
    PriceSearch.Saved.insert state8243_0036 verified8243_0036 (
    PriceSearch.Saved.insert state8243_0037 verified8243_0037 (
    PriceSearch.Saved.empty ledger8243 ranks8243))))

private theorem verified8243_0050 : state8243_0050.Tested ledger8243 ranks8243 :=
  saved8243_0050.completes state8243_0050 (by decide +kernel)

private def state8243_0051 : PriceSearch.SearchPosition := ⟨7,10,[(5,0,5)],[0,1,2,3,4,6,7],215027712⟩

private def saved8243_0051 : PriceSearch.Saved ledger8243 ranks8243 :=
  PriceSearch.Saved.insert state8243_0044 verified8243_0044 (
    PriceSearch.Saved.insert state8243_0045 verified8243_0045 (
    PriceSearch.Saved.empty ledger8243 ranks8243))

private theorem verified8243_0051 : state8243_0051.Tested ledger8243 ranks8243 :=
  saved8243_0051.completes state8243_0051 (by decide +kernel)

private def state8243_0052 : PriceSearch.SearchPosition := ⟨7,10,[(5,0,4)],[0,1,2,3,4,6,7],216870912⟩

private def saved8243_0052 : PriceSearch.Saved ledger8243 ranks8243 :=
  PriceSearch.Saved.insert state8243_0040 verified8243_0040 (
    PriceSearch.Saved.empty ledger8243 ranks8243)

private theorem verified8243_0052 : state8243_0052.Tested ledger8243 ranks8243 :=
  saved8243_0052.completes state8243_0052 (by decide +kernel)

private def state8243_0053 : PriceSearch.SearchPosition := ⟨7,10,[(5,0,3)],[0,1,2,3,4,6,7],215027712⟩

private def saved8243_0053 : PriceSearch.Saved ledger8243 ranks8243 :=
  PriceSearch.Saved.insert state8243_0042 verified8243_0042 (
    PriceSearch.Saved.insert state8243_0043 verified8243_0043 (
    PriceSearch.Saved.empty ledger8243 ranks8243))

private theorem verified8243_0053 : state8243_0053.Tested ledger8243 ranks8243 :=
  saved8243_0053.completes state8243_0053 (by decide +kernel)

private def state8243_0054 : PriceSearch.SearchPosition := ⟨7,10,[(5,0,7)],[0,1,2,3,4,6,7],215027712⟩

private def saved8243_0054 : PriceSearch.Saved ledger8243 ranks8243 :=
  PriceSearch.Saved.insert state8243_0046 verified8243_0046 (
    PriceSearch.Saved.insert state8243_0047 verified8243_0047 (
    PriceSearch.Saved.empty ledger8243 ranks8243))

private theorem verified8243_0054 : state8243_0054.Tested ledger8243 ranks8243 :=
  saved8243_0054.completes state8243_0054 (by decide +kernel)

private def state8243_0055 : PriceSearch.SearchPosition := ⟨7,10,[(5,0,6)],[0,1,2,3,4,6,7],216870912⟩

private def saved8243_0055 : PriceSearch.Saved ledger8243 ranks8243 :=
  PriceSearch.Saved.insert state8243_0041 verified8243_0041 (
    PriceSearch.Saved.empty ledger8243 ranks8243)

private theorem verified8243_0055 : state8243_0055.Tested ledger8243 ranks8243 :=
  saved8243_0055.completes state8243_0055 (by decide +kernel)

private def state8243_0056 : PriceSearch.SearchPosition := ⟨7,10,[(5,0,9)],[0,1,2,3,4,6,7],249126912⟩

private def saved8243_0056 : PriceSearch.Saved ledger8243 ranks8243 :=
  PriceSearch.Saved.insert state8243_0026 verified8243_0026 (
    PriceSearch.Saved.insert state8243_0027 verified8243_0027 (
    PriceSearch.Saved.insert state8243_0028 verified8243_0028 (
    PriceSearch.Saved.insert state8243_0029 verified8243_0029 (
    PriceSearch.Saved.insert state8243_0030 verified8243_0030 (
    PriceSearch.Saved.insert state8243_0031 verified8243_0031 (
    PriceSearch.Saved.insert state8243_0032 verified8243_0032 (
    PriceSearch.Saved.empty ledger8243 ranks8243)))))))

private theorem verified8243_0056 : state8243_0056.Tested ledger8243 ranks8243 :=
  saved8243_0056.completes state8243_0056 (by decide +kernel)

private def state8243_0057 : PriceSearch.SearchPosition := ledger8243.rootPosition

private def saved8243_0057 : PriceSearch.Saved ledger8243 ranks8243 :=
  PriceSearch.Saved.insert state8243_0048 verified8243_0048 (
    PriceSearch.Saved.insert state8243_0049 verified8243_0049 (
    PriceSearch.Saved.insert state8243_0050 verified8243_0050 (
    PriceSearch.Saved.insert state8243_0051 verified8243_0051 (
    PriceSearch.Saved.insert state8243_0052 verified8243_0052 (
    PriceSearch.Saved.insert state8243_0053 verified8243_0053 (
    PriceSearch.Saved.insert state8243_0054 verified8243_0054 (
    PriceSearch.Saved.insert state8243_0055 verified8243_0055 (
    PriceSearch.Saved.insert state8243_0056 verified8243_0056 (
    PriceSearch.Saved.empty ledger8243 ranks8243)))))))))

private theorem verified8243_0057 : state8243_0057.Tested ledger8243 ranks8243 :=
  saved8243_0057.completes state8243_0057 (by decide +kernel)

theorem covered8243 : ledger8243.Certificate :=
  ledger8243.certificate_search ranks8243 checkedHeader8243 verified8243_0057

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8261 : ledger8261.sortedSlot ranks8261 0=true :=
  by decide +kernel

private theorem ordered_1_8261 : ledger8261.sortedSlot ranks8261 1=true :=
  by decide +kernel

private theorem ordered_2_8261 : ledger8261.sortedSlot ranks8261 2=true :=
  by decide +kernel

private theorem ordered_3_8261 : ledger8261.sortedSlot ranks8261 3=true :=
  by decide +kernel

private theorem ordered_4_8261 : ledger8261.sortedSlot ranks8261 4=true :=
  by decide +kernel

private theorem ordered_5_8261 : ledger8261.sortedSlot ranks8261 5=true :=
  by decide +kernel

private theorem ordered_6_8261 : ledger8261.sortedSlot ranks8261 6=true :=
  by decide +kernel

private theorem ordered_7_8261 : ledger8261.sortedSlot ranks8261 7=true :=
  by decide +kernel

private theorem names_0_8261 : ledger8261.coveredSlot ranks8261 0=true :=
  by decide +kernel

private theorem names_1_8261 : ledger8261.coveredSlot ranks8261 1=true :=
  by decide +kernel

private theorem names_2_8261 : ledger8261.coveredSlot ranks8261 2=true :=
  by decide +kernel

private theorem names_3_8261 : ledger8261.coveredSlot ranks8261 3=true :=
  by decide +kernel

private theorem names_4_8261 : ledger8261.coveredSlot ranks8261 4=true :=
  by decide +kernel

private theorem names_5_8261 : ledger8261.coveredSlot ranks8261 5=true :=
  by decide +kernel

private theorem names_6_8261 : ledger8261.coveredSlot ranks8261 6=true :=
  by decide +kernel

private theorem names_7_8261 : ledger8261.coveredSlot ranks8261 7=true :=
  by decide +kernel

private theorem checkedSlots8261 : ledger8261.slotChecks ranks8261=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8261.sortedSlot ranks8261 u && ledger8261.coveredSlot ranks8261 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8261,names_0_8261⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8261,names_1_8261⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8261,names_2_8261⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8261,names_3_8261⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8261,names_4_8261⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8261,names_5_8261⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8261,names_6_8261⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8261,names_7_8261⟩)

private theorem pair0_1_8261 : ledger8261.rawTestPair ranks8261 0 1=true :=
  by decide +kernel

private theorem pair0_2_8261 : ledger8261.rawTestPair ranks8261 0 2=true :=
  by decide +kernel

private theorem pair0_3_8261 : ledger8261.rawTestPair ranks8261 0 3=true :=
  by decide +kernel

private theorem pair0_4_8261 : ledger8261.rawTestPair ranks8261 0 4=true :=
  by decide +kernel

private theorem pair0_5_8261 : ledger8261.rawTestPair ranks8261 0 5=true :=
  by decide +kernel

private theorem pair0_6_8261 : ledger8261.rawTestPair ranks8261 0 6=true :=
  by decide +kernel

private theorem pair0_7_8261 : ledger8261.rawTestPair ranks8261 0 7=true :=
  by decide +kernel

private theorem pairs0_8261 : (List.finRange 8).all (ledger8261.rawTestPair ranks8261 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8261.rawTestPair ranks8261 0)
    (by decide +kernel) pair0_1_8261 pair0_2_8261 pair0_3_8261 pair0_4_8261 pair0_5_8261 pair0_6_8261 pair0_7_8261

private theorem pairs1_8261 : (List.finRange 8).all (ledger8261.rawTestPair ranks8261 1)=true :=
  by decide +kernel

private theorem pairs2_8261 : (List.finRange 8).all (ledger8261.rawTestPair ranks8261 2)=true :=
  by decide +kernel

private theorem pairs3_8261 : (List.finRange 8).all (ledger8261.rawTestPair ranks8261 3)=true :=
  by decide +kernel

private theorem pairs4_8261 : (List.finRange 8).all (ledger8261.rawTestPair ranks8261 4)=true :=
  by decide +kernel

private theorem pairs5_8261 : (List.finRange 8).all (ledger8261.rawTestPair ranks8261 5)=true :=
  by decide +kernel

private theorem pairs6_8261 : (List.finRange 8).all (ledger8261.rawTestPair ranks8261 6)=true :=
  by decide +kernel

private theorem pairs7_8261 : (List.finRange 8).all (ledger8261.rawTestPair ranks8261 7)=true :=
  by decide +kernel

private theorem tail_0_8261 : ledger8261.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8261 : ledger8261.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8261 : ledger8261.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8261 : ledger8261.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8261 : ledger8261.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8261 : ledger8261.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8261 : ledger8261.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8261 : ledger8261.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8261 : ledger8261.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8261 : ledger8261.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8261 : ledger8261.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8261 : ledger8261.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8261 : ledger8261.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8261 : ledger8261.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8261 : ledger8261.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8261 : ledger8261.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8261 : ledger8261.searchHeader ranks8261=true :=
  ledger8261.header_of_parts ranks8261 checkedSlots8261
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8261.rawTestPair ranks8261 u)) pairs0_8261 pairs1_8261 pairs2_8261 pairs3_8261 pairs4_8261 pairs5_8261 pairs6_8261 pairs7_8261)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8261.tailWindow) tail_0_8261 tail_1_8261 tail_2_8261 tail_3_8261 tail_4_8261 tail_5_8261 tail_6_8261 tail_7_8261 tail_8_8261 tail_9_8261 tail_10_8261 tail_11_8261 tail_12_8261 tail_13_8261 tail_14_8261 tail_15_8261)

private def state8261_0000 : PriceSearch.SearchPosition := ⟨5,10,[(6,1,7),(1,0,4),(7,0,6)],[0,2,3,4,5],691986432⟩

private theorem verified8261_0000 : state8261_0000.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0001 : PriceSearch.SearchPosition := ⟨5,11,[(6,1,7),(1,0,4),(7,0,10)],[0,2,3,4,5],657764352⟩

private theorem verified8261_0001 : state8261_0001.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0002 : PriceSearch.SearchPosition := ⟨5,10,[(6,1,7),(1,0,4),(7,0,8)],[0,2,3,4,5],656105472⟩

private theorem verified8261_0002 : state8261_0002.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0003 : PriceSearch.SearchPosition := ⟨5,10,[(6,1,7),(1,0,4),(7,0,1)],[0,2,3,4,5],653340672⟩

private theorem verified8261_0003 : state8261_0003.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0004 : PriceSearch.SearchPosition := ⟨5,10,[(6,1,7),(1,0,4),(7,0,3)],[0,2,3,4,5],654139392⟩

private theorem verified8261_0004 : state8261_0004.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0005 : PriceSearch.SearchPosition := ⟨5,10,[(6,1,7),(1,0,4),(7,0,2)],[0,2,3,4,5],656105472⟩

private theorem verified8261_0005 : state8261_0005.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0006 : PriceSearch.SearchPosition := ⟨6,10,[(6,1,7),(1,0,4)],[0,2,3,4,5,7],499617792⟩

private def saved8261_0006 : PriceSearch.Saved ledger8261 ranks8261 :=
  PriceSearch.Saved.insert state8261_0000 verified8261_0000 (
    PriceSearch.Saved.insert state8261_0001 verified8261_0001 (
    PriceSearch.Saved.insert state8261_0002 verified8261_0002 (
    PriceSearch.Saved.insert state8261_0003 verified8261_0003 (
    PriceSearch.Saved.insert state8261_0004 verified8261_0004 (
    PriceSearch.Saved.insert state8261_0005 verified8261_0005 (
    PriceSearch.Saved.empty ledger8261 ranks8261))))))

private theorem verified8261_0006 : state8261_0006.Tested ledger8261 ranks8261 :=
  saved8261_0006.completes state8261_0006 (by decide +kernel)

private def state8261_0007 : PriceSearch.SearchPosition := ⟨6,10,[(6,1,7),(1,0,1)],[0,2,3,4,5,7],454582272⟩

private theorem verified8261_0007 : state8261_0007.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0008 : PriceSearch.SearchPosition := ⟨6,11,[(6,1,7),(1,0,10)],[0,2,3,4,5,7],452954112⟩

private theorem verified8261_0008 : state8261_0008.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0009 : PriceSearch.SearchPosition := ⟨6,10,[(6,1,7),(1,0,5)],[0,2,3,4,5,7],448991232⟩

private theorem verified8261_0009 : state8261_0009.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0010 : PriceSearch.SearchPosition := ⟨6,10,[(6,1,7),(1,0,3)],[0,2,3,4,5,7],448991232⟩

private theorem verified8261_0010 : state8261_0010.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0011 : PriceSearch.SearchPosition := ⟨6,10,[(6,1,7),(1,0,2)],[0,2,3,4,5,7],450834432⟩

private theorem verified8261_0011 : state8261_0011.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0012 : PriceSearch.SearchPosition := ⟨6,10,[(6,1,7),(1,0,8)],[0,2,3,4,5,7],450834432⟩

private theorem verified8261_0012 : state8261_0012.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0013 : PriceSearch.SearchPosition := ⟨6,10,[(6,1,7),(1,0,7)],[0,2,3,4,5,7],437870592⟩

private theorem verified8261_0013 : state8261_0013.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0014 : PriceSearch.SearchPosition := ⟨6,10,[(6,1,7),(1,0,9)],[0,2,3,4,5,7],460050432⟩

private theorem verified8261_0014 : state8261_0014.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0015 : PriceSearch.SearchPosition := ⟨6,11,[(6,1,7),(1,10,4)],[0,2,3,4,5,7],398671872⟩

private theorem verified8261_0015 : state8261_0015.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0016 : PriceSearch.SearchPosition := ⟨6,10,[(6,1,7),(1,0,6)],[0,2,3,4,5,7],434798592⟩

private theorem verified8261_0016 : state8261_0016.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0017 : PriceSearch.SearchPosition := ⟨6,10,[(6,1,7),(1,7,4)],[0,2,3,4,5,7],398364672⟩

private theorem verified8261_0017 : state8261_0017.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0018 : PriceSearch.SearchPosition := ⟨5,10,[(6,1,9),(1,0,4),(7,0,6)],[0,2,3,4,5],683507712⟩

private theorem verified8261_0018 : state8261_0018.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0019 : PriceSearch.SearchPosition := ⟨6,10,[(6,1,9),(1,0,4)],[0,2,3,4,5,7],482598912⟩

private def saved8261_0019 : PriceSearch.Saved ledger8261 ranks8261 :=
  PriceSearch.Saved.insert state8261_0018 verified8261_0018 (
    PriceSearch.Saved.empty ledger8261 ranks8261)

private theorem verified8261_0019 : state8261_0019.Tested ledger8261 ranks8261 :=
  saved8261_0019.completes state8261_0019 (by decide +kernel)

private def state8261_0020 : PriceSearch.SearchPosition := ⟨6,10,[(6,1,9),(1,0,9)],[0,2,3,4,5,7],445059072⟩

private theorem verified8261_0020 : state8261_0020.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0021 : PriceSearch.SearchPosition := ⟨6,11,[(6,1,9),(1,0,10)],[0,2,3,4,5,7],441280512⟩

private theorem verified8261_0021 : state8261_0021.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0022 : PriceSearch.SearchPosition := ⟨6,10,[(6,1,9),(1,0,1)],[0,2,3,4,5,7],441556992⟩

private theorem verified8261_0022 : state8261_0022.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0023 : PriceSearch.SearchPosition := ⟨6,10,[(6,1,9),(1,0,2)],[0,2,3,4,5,7],440082432⟩

private theorem verified8261_0023 : state8261_0023.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0024 : PriceSearch.SearchPosition := ⟨6,10,[(6,1,9),(1,0,8)],[0,2,3,4,5,7],440082432⟩

private theorem verified8261_0024 : state8261_0024.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0025 : PriceSearch.SearchPosition := ⟨6,10,[(6,1,9),(1,0,5)],[0,2,3,4,5,7],437133312⟩

private theorem verified8261_0025 : state8261_0025.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0026 : PriceSearch.SearchPosition := ⟨6,11,[(6,1,10),(1,0,4)],[0,2,3,4,5,7],454858752⟩

private theorem verified8261_0026 : state8261_0026.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0027 : PriceSearch.SearchPosition := ⟨6,12,[(6,1,10),(1,0,11)],[0,2,3,4,5,7],410155008⟩

private theorem verified8261_0027 : state8261_0027.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0028 : PriceSearch.SearchPosition := ⟨6,11,[(6,1,10),(1,0,10)],[0,2,3,4,5,7],405070848⟩

private theorem verified8261_0028 : state8261_0028.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0029 : PriceSearch.SearchPosition := ⟨6,10,[(6,1,3),(1,0,4)],[0,2,3,4,5,7],453230592⟩

private theorem verified8261_0029 : state8261_0029.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0030 : PriceSearch.SearchPosition := ⟨6,10,[(6,1,5),(1,0,4)],[0,2,3,4,5,7],453230592⟩

private theorem verified8261_0030 : state8261_0030.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0031 : PriceSearch.SearchPosition := ⟨6,10,[(6,1,2),(1,0,4)],[0,2,3,4,5,7],450527232⟩

private theorem verified8261_0031 : state8261_0031.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0032 : PriceSearch.SearchPosition := ⟨6,10,[(6,1,4),(1,0,4)],[0,2,3,4,5,7],451448832⟩

private theorem verified8261_0032 : state8261_0032.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0033 : PriceSearch.SearchPosition := ⟨6,10,[(6,1,6),(1,0,4)],[0,2,3,4,5,7],452124672⟩

private theorem verified8261_0033 : state8261_0033.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0034 : PriceSearch.SearchPosition := ⟨6,10,[(6,1,8),(1,0,4)],[0,2,3,4,5,7],450527232⟩

private theorem verified8261_0034 : state8261_0034.Tested ledger8261 ranks8261 :=
  by decide +kernel

private def state8261_0035 : PriceSearch.SearchPosition := ⟨7,10,[(6,1,3)],[0,1,2,3,4,5,7],216870912⟩

private def saved8261_0035 : PriceSearch.Saved ledger8261 ranks8261 :=
  PriceSearch.Saved.insert state8261_0029 verified8261_0029 (
    PriceSearch.Saved.empty ledger8261 ranks8261)

private theorem verified8261_0035 : state8261_0035.Tested ledger8261 ranks8261 :=
  saved8261_0035.completes state8261_0035 (by decide +kernel)

private def state8261_0036 : PriceSearch.SearchPosition := ⟨7,10,[(6,1,5)],[0,1,2,3,4,5,7],216870912⟩

private def saved8261_0036 : PriceSearch.Saved ledger8261 ranks8261 :=
  PriceSearch.Saved.insert state8261_0030 verified8261_0030 (
    PriceSearch.Saved.empty ledger8261 ranks8261)

private theorem verified8261_0036 : state8261_0036.Tested ledger8261 ranks8261 :=
  saved8261_0036.completes state8261_0036 (by decide +kernel)

private def state8261_0037 : PriceSearch.SearchPosition := ⟨7,10,[(6,1,9)],[0,1,2,3,4,5,7],249126912⟩

private def saved8261_0037 : PriceSearch.Saved ledger8261 ranks8261 :=
  PriceSearch.Saved.insert state8261_0019 verified8261_0019 (
    PriceSearch.Saved.insert state8261_0020 verified8261_0020 (
    PriceSearch.Saved.insert state8261_0021 verified8261_0021 (
    PriceSearch.Saved.insert state8261_0022 verified8261_0022 (
    PriceSearch.Saved.insert state8261_0023 verified8261_0023 (
    PriceSearch.Saved.insert state8261_0024 verified8261_0024 (
    PriceSearch.Saved.insert state8261_0025 verified8261_0025 (
    PriceSearch.Saved.empty ledger8261 ranks8261)))))))

private theorem verified8261_0037 : state8261_0037.Tested ledger8261 ranks8261 :=
  saved8261_0037.completes state8261_0037 (by decide +kernel)

private def state8261_0038 : PriceSearch.SearchPosition := ⟨7,10,[(6,1,4)],[0,1,2,3,4,5,7],215027712⟩

private def saved8261_0038 : PriceSearch.Saved ledger8261 ranks8261 :=
  PriceSearch.Saved.insert state8261_0032 verified8261_0032 (
    PriceSearch.Saved.empty ledger8261 ranks8261)

private theorem verified8261_0038 : state8261_0038.Tested ledger8261 ranks8261 :=
  saved8261_0038.completes state8261_0038 (by decide +kernel)

private def state8261_0039 : PriceSearch.SearchPosition := ⟨7,10,[(6,1,2)],[0,1,2,3,4,5,7],215027712⟩

private def saved8261_0039 : PriceSearch.Saved ledger8261 ranks8261 :=
  PriceSearch.Saved.insert state8261_0031 verified8261_0031 (
    PriceSearch.Saved.empty ledger8261 ranks8261)

private theorem verified8261_0039 : state8261_0039.Tested ledger8261 ranks8261 :=
  saved8261_0039.completes state8261_0039 (by decide +kernel)

private def state8261_0040 : PriceSearch.SearchPosition := ⟨7,10,[(6,1,6)],[0,1,2,3,4,5,7],215027712⟩

private def saved8261_0040 : PriceSearch.Saved ledger8261 ranks8261 :=
  PriceSearch.Saved.insert state8261_0033 verified8261_0033 (
    PriceSearch.Saved.empty ledger8261 ranks8261)

private theorem verified8261_0040 : state8261_0040.Tested ledger8261 ranks8261 :=
  saved8261_0040.completes state8261_0040 (by decide +kernel)

private def state8261_0041 : PriceSearch.SearchPosition := ⟨7,10,[(6,1,7)],[0,1,2,3,4,5,7],261783552⟩

private def saved8261_0041 : PriceSearch.Saved ledger8261 ranks8261 :=
  PriceSearch.Saved.insert state8261_0006 verified8261_0006 (
    PriceSearch.Saved.insert state8261_0007 verified8261_0007 (
    PriceSearch.Saved.insert state8261_0008 verified8261_0008 (
    PriceSearch.Saved.insert state8261_0009 verified8261_0009 (
    PriceSearch.Saved.insert state8261_0010 verified8261_0010 (
    PriceSearch.Saved.insert state8261_0011 verified8261_0011 (
    PriceSearch.Saved.insert state8261_0012 verified8261_0012 (
    PriceSearch.Saved.insert state8261_0013 verified8261_0013 (
    PriceSearch.Saved.insert state8261_0014 verified8261_0014 (
    PriceSearch.Saved.insert state8261_0015 verified8261_0015 (
    PriceSearch.Saved.insert state8261_0016 verified8261_0016 (
    PriceSearch.Saved.insert state8261_0017 verified8261_0017 (
    PriceSearch.Saved.empty ledger8261 ranks8261))))))))))))

private theorem verified8261_0041 : state8261_0041.Tested ledger8261 ranks8261 :=
  saved8261_0041.completes state8261_0041 (by decide +kernel)

private def state8261_0042 : PriceSearch.SearchPosition := ⟨7,10,[(6,1,8)],[0,1,2,3,4,5,7],215027712⟩

private def saved8261_0042 : PriceSearch.Saved ledger8261 ranks8261 :=
  PriceSearch.Saved.insert state8261_0034 verified8261_0034 (
    PriceSearch.Saved.empty ledger8261 ranks8261)

private theorem verified8261_0042 : state8261_0042.Tested ledger8261 ranks8261 :=
  saved8261_0042.completes state8261_0042 (by decide +kernel)

private def state8261_0043 : PriceSearch.SearchPosition := ⟨7,11,[(6,1,10)],[0,1,2,3,4,5,7],219328512⟩

private def saved8261_0043 : PriceSearch.Saved ledger8261 ranks8261 :=
  PriceSearch.Saved.insert state8261_0026 verified8261_0026 (
    PriceSearch.Saved.insert state8261_0027 verified8261_0027 (
    PriceSearch.Saved.insert state8261_0028 verified8261_0028 (
    PriceSearch.Saved.empty ledger8261 ranks8261)))

private theorem verified8261_0043 : state8261_0043.Tested ledger8261 ranks8261 :=
  saved8261_0043.completes state8261_0043 (by decide +kernel)

private def state8261_0044 : PriceSearch.SearchPosition := ledger8261.rootPosition

private def saved8261_0044 : PriceSearch.Saved ledger8261 ranks8261 :=
  PriceSearch.Saved.insert state8261_0035 verified8261_0035 (
    PriceSearch.Saved.insert state8261_0036 verified8261_0036 (
    PriceSearch.Saved.insert state8261_0037 verified8261_0037 (
    PriceSearch.Saved.insert state8261_0038 verified8261_0038 (
    PriceSearch.Saved.insert state8261_0039 verified8261_0039 (
    PriceSearch.Saved.insert state8261_0040 verified8261_0040 (
    PriceSearch.Saved.insert state8261_0041 verified8261_0041 (
    PriceSearch.Saved.insert state8261_0042 verified8261_0042 (
    PriceSearch.Saved.insert state8261_0043 verified8261_0043 (
    PriceSearch.Saved.empty ledger8261 ranks8261)))))))))

private theorem verified8261_0044 : state8261_0044.Tested ledger8261 ranks8261 :=
  saved8261_0044.completes state8261_0044 (by decide +kernel)

theorem covered8261 : ledger8261.Certificate :=
  ledger8261.certificate_search ranks8261 checkedHeader8261 verified8261_0044

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8337 : ledger8337.sortedSlot ranks8337 0=true :=
  by decide +kernel

private theorem ordered_1_8337 : ledger8337.sortedSlot ranks8337 1=true :=
  by decide +kernel

private theorem ordered_2_8337 : ledger8337.sortedSlot ranks8337 2=true :=
  by decide +kernel

private theorem ordered_3_8337 : ledger8337.sortedSlot ranks8337 3=true :=
  by decide +kernel

private theorem ordered_4_8337 : ledger8337.sortedSlot ranks8337 4=true :=
  by decide +kernel

private theorem ordered_5_8337 : ledger8337.sortedSlot ranks8337 5=true :=
  by decide +kernel

private theorem ordered_6_8337 : ledger8337.sortedSlot ranks8337 6=true :=
  by decide +kernel

private theorem ordered_7_8337 : ledger8337.sortedSlot ranks8337 7=true :=
  by decide +kernel

private theorem names_0_8337 : ledger8337.coveredSlot ranks8337 0=true :=
  by decide +kernel

private theorem names_1_8337 : ledger8337.coveredSlot ranks8337 1=true :=
  by decide +kernel

private theorem names_2_8337 : ledger8337.coveredSlot ranks8337 2=true :=
  by decide +kernel

private theorem names_3_8337 : ledger8337.coveredSlot ranks8337 3=true :=
  by decide +kernel

private theorem names_4_8337 : ledger8337.coveredSlot ranks8337 4=true :=
  by decide +kernel

private theorem names_5_8337 : ledger8337.coveredSlot ranks8337 5=true :=
  by decide +kernel

private theorem names_6_8337 : ledger8337.coveredSlot ranks8337 6=true :=
  by decide +kernel

private theorem names_7_8337 : ledger8337.coveredSlot ranks8337 7=true :=
  by decide +kernel

private theorem checkedSlots8337 : ledger8337.slotChecks ranks8337=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8337.sortedSlot ranks8337 u && ledger8337.coveredSlot ranks8337 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8337,names_0_8337⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8337,names_1_8337⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8337,names_2_8337⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8337,names_3_8337⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8337,names_4_8337⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8337,names_5_8337⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8337,names_6_8337⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8337,names_7_8337⟩)

theorem covered8337 : ledger8337.Certificate :=
  ledger8337.certificate_fixed ranks8337 checkedSlots8337 (by decide +kernel)

private theorem ordered_0_8340 : ledger8340.sortedSlot ranks8340 0=true :=
  by decide +kernel

private theorem ordered_1_8340 : ledger8340.sortedSlot ranks8340 1=true :=
  by decide +kernel

private theorem ordered_2_8340 : ledger8340.sortedSlot ranks8340 2=true :=
  by decide +kernel

private theorem ordered_3_8340 : ledger8340.sortedSlot ranks8340 3=true :=
  by decide +kernel

private theorem ordered_4_8340 : ledger8340.sortedSlot ranks8340 4=true :=
  by decide +kernel

private theorem ordered_5_8340 : ledger8340.sortedSlot ranks8340 5=true :=
  by decide +kernel

private theorem ordered_6_8340 : ledger8340.sortedSlot ranks8340 6=true :=
  by decide +kernel

private theorem ordered_7_8340 : ledger8340.sortedSlot ranks8340 7=true :=
  by decide +kernel

private theorem names_0_8340 : ledger8340.coveredSlot ranks8340 0=true :=
  by decide +kernel

private theorem names_1_8340 : ledger8340.coveredSlot ranks8340 1=true :=
  by decide +kernel

private theorem names_2_8340 : ledger8340.coveredSlot ranks8340 2=true :=
  by decide +kernel

private theorem names_3_8340 : ledger8340.coveredSlot ranks8340 3=true :=
  by decide +kernel

private theorem names_4_8340 : ledger8340.coveredSlot ranks8340 4=true :=
  by decide +kernel

private theorem names_5_8340 : ledger8340.coveredSlot ranks8340 5=true :=
  by decide +kernel

private theorem names_6_8340 : ledger8340.coveredSlot ranks8340 6=true :=
  by decide +kernel

private theorem names_7_8340 : ledger8340.coveredSlot ranks8340 7=true :=
  by decide +kernel

private theorem checkedSlots8340 : ledger8340.slotChecks ranks8340=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8340.sortedSlot ranks8340 u && ledger8340.coveredSlot ranks8340 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8340,names_0_8340⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8340,names_1_8340⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8340,names_2_8340⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8340,names_3_8340⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8340,names_4_8340⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8340,names_5_8340⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8340,names_6_8340⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8340,names_7_8340⟩)

theorem covered8340 : ledger8340.Certificate :=
  ledger8340.certificate_fixed ranks8340 checkedSlots8340 (by decide +kernel)

private theorem ordered_0_8319 : ledger8319.sortedSlot ranks8319 0=true :=
  by decide +kernel

private theorem ordered_1_8319 : ledger8319.sortedSlot ranks8319 1=true :=
  by decide +kernel

private theorem ordered_2_8319 : ledger8319.sortedSlot ranks8319 2=true :=
  by decide +kernel

private theorem ordered_3_8319 : ledger8319.sortedSlot ranks8319 3=true :=
  by decide +kernel

private theorem ordered_4_8319 : ledger8319.sortedSlot ranks8319 4=true :=
  by decide +kernel

private theorem ordered_5_8319 : ledger8319.sortedSlot ranks8319 5=true :=
  by decide +kernel

private theorem ordered_6_8319 : ledger8319.sortedSlot ranks8319 6=true :=
  by decide +kernel

private theorem ordered_7_8319 : ledger8319.sortedSlot ranks8319 7=true :=
  by decide +kernel

private theorem names_0_8319 : ledger8319.coveredSlot ranks8319 0=true :=
  by decide +kernel

private theorem names_1_8319 : ledger8319.coveredSlot ranks8319 1=true :=
  by decide +kernel

private theorem names_2_8319 : ledger8319.coveredSlot ranks8319 2=true :=
  by decide +kernel

private theorem names_3_8319 : ledger8319.coveredSlot ranks8319 3=true :=
  by decide +kernel

private theorem names_4_8319 : ledger8319.coveredSlot ranks8319 4=true :=
  by decide +kernel

private theorem names_5_8319 : ledger8319.coveredSlot ranks8319 5=true :=
  by decide +kernel

private theorem names_6_8319 : ledger8319.coveredSlot ranks8319 6=true :=
  by decide +kernel

private theorem names_7_8319 : ledger8319.coveredSlot ranks8319 7=true :=
  by decide +kernel

private theorem checkedSlots8319 : ledger8319.slotChecks ranks8319=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8319.sortedSlot ranks8319 u && ledger8319.coveredSlot ranks8319 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8319,names_0_8319⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8319,names_1_8319⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8319,names_2_8319⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8319,names_3_8319⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8319,names_4_8319⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8319,names_5_8319⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8319,names_6_8319⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8319,names_7_8319⟩)

theorem covered8319 : ledger8319.Certificate :=
  ledger8319.certificate_fixed ranks8319 checkedSlots8319 (by decide +kernel)

private theorem ordered_0_8326 : ledger8326.sortedSlot ranks8326 0=true :=
  by decide +kernel

private theorem ordered_1_8326 : ledger8326.sortedSlot ranks8326 1=true :=
  by decide +kernel

private theorem ordered_2_8326 : ledger8326.sortedSlot ranks8326 2=true :=
  by decide +kernel

private theorem ordered_3_8326 : ledger8326.sortedSlot ranks8326 3=true :=
  by decide +kernel

private theorem ordered_4_8326 : ledger8326.sortedSlot ranks8326 4=true :=
  by decide +kernel

private theorem ordered_5_8326 : ledger8326.sortedSlot ranks8326 5=true :=
  by decide +kernel

private theorem ordered_6_8326 : ledger8326.sortedSlot ranks8326 6=true :=
  by decide +kernel

private theorem ordered_7_8326 : ledger8326.sortedSlot ranks8326 7=true :=
  by decide +kernel

private theorem names_0_8326 : ledger8326.coveredSlot ranks8326 0=true :=
  by decide +kernel

private theorem names_1_8326 : ledger8326.coveredSlot ranks8326 1=true :=
  by decide +kernel

private theorem names_2_8326 : ledger8326.coveredSlot ranks8326 2=true :=
  by decide +kernel

private theorem names_3_8326 : ledger8326.coveredSlot ranks8326 3=true :=
  by decide +kernel

private theorem names_4_8326 : ledger8326.coveredSlot ranks8326 4=true :=
  by decide +kernel

private theorem names_5_8326 : ledger8326.coveredSlot ranks8326 5=true :=
  by decide +kernel

private theorem names_6_8326 : ledger8326.coveredSlot ranks8326 6=true :=
  by decide +kernel

private theorem names_7_8326 : ledger8326.coveredSlot ranks8326 7=true :=
  by decide +kernel

private theorem checkedSlots8326 : ledger8326.slotChecks ranks8326=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8326.sortedSlot ranks8326 u && ledger8326.coveredSlot ranks8326 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8326,names_0_8326⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8326,names_1_8326⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8326,names_2_8326⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8326,names_3_8326⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8326,names_4_8326⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8326,names_5_8326⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8326,names_6_8326⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8326,names_7_8326⟩)

theorem covered8326 : ledger8326.Certificate :=
  ledger8326.certificate_fixed ranks8326 checkedSlots8326 (by decide +kernel)

private theorem ordered_0_8349 : ledger8349.sortedSlot ranks8349 0=true :=
  by decide +kernel

private theorem ordered_1_8349 : ledger8349.sortedSlot ranks8349 1=true :=
  by decide +kernel

private theorem ordered_2_8349 : ledger8349.sortedSlot ranks8349 2=true :=
  by decide +kernel

private theorem ordered_3_8349 : ledger8349.sortedSlot ranks8349 3=true :=
  by decide +kernel

private theorem ordered_4_8349 : ledger8349.sortedSlot ranks8349 4=true :=
  by decide +kernel

private theorem ordered_5_8349 : ledger8349.sortedSlot ranks8349 5=true :=
  by decide +kernel

private theorem ordered_6_8349 : ledger8349.sortedSlot ranks8349 6=true :=
  by decide +kernel

private theorem ordered_7_8349 : ledger8349.sortedSlot ranks8349 7=true :=
  by decide +kernel

private theorem names_0_8349 : ledger8349.coveredSlot ranks8349 0=true :=
  by decide +kernel

private theorem names_1_8349 : ledger8349.coveredSlot ranks8349 1=true :=
  by decide +kernel

private theorem names_2_8349 : ledger8349.coveredSlot ranks8349 2=true :=
  by decide +kernel

private theorem names_3_8349 : ledger8349.coveredSlot ranks8349 3=true :=
  by decide +kernel

private theorem names_4_8349 : ledger8349.coveredSlot ranks8349 4=true :=
  by decide +kernel

private theorem names_5_8349 : ledger8349.coveredSlot ranks8349 5=true :=
  by decide +kernel

private theorem names_6_8349 : ledger8349.coveredSlot ranks8349 6=true :=
  by decide +kernel

private theorem names_7_8349 : ledger8349.coveredSlot ranks8349 7=true :=
  by decide +kernel

private theorem checkedSlots8349 : ledger8349.slotChecks ranks8349=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8349.sortedSlot ranks8349 u && ledger8349.coveredSlot ranks8349 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8349,names_0_8349⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8349,names_1_8349⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8349,names_2_8349⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8349,names_3_8349⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8349,names_4_8349⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8349,names_5_8349⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8349,names_6_8349⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8349,names_7_8349⟩)

theorem covered8349 : ledger8349.Certificate :=
  ledger8349.certificate_fixed ranks8349 checkedSlots8349 (by decide +kernel)

private theorem ordered_0_8322 : ledger8322.sortedSlot ranks8322 0=true :=
  by decide +kernel

private theorem ordered_1_8322 : ledger8322.sortedSlot ranks8322 1=true :=
  by decide +kernel

private theorem ordered_2_8322 : ledger8322.sortedSlot ranks8322 2=true :=
  by decide +kernel

private theorem ordered_3_8322 : ledger8322.sortedSlot ranks8322 3=true :=
  by decide +kernel

private theorem ordered_4_8322 : ledger8322.sortedSlot ranks8322 4=true :=
  by decide +kernel

private theorem ordered_5_8322 : ledger8322.sortedSlot ranks8322 5=true :=
  by decide +kernel

private theorem ordered_6_8322 : ledger8322.sortedSlot ranks8322 6=true :=
  by decide +kernel

private theorem ordered_7_8322 : ledger8322.sortedSlot ranks8322 7=true :=
  by decide +kernel

private theorem names_0_8322 : ledger8322.coveredSlot ranks8322 0=true :=
  by decide +kernel

private theorem names_1_8322 : ledger8322.coveredSlot ranks8322 1=true :=
  by decide +kernel

private theorem names_2_8322 : ledger8322.coveredSlot ranks8322 2=true :=
  by decide +kernel

private theorem names_3_8322 : ledger8322.coveredSlot ranks8322 3=true :=
  by decide +kernel

private theorem names_4_8322 : ledger8322.coveredSlot ranks8322 4=true :=
  by decide +kernel

private theorem names_5_8322 : ledger8322.coveredSlot ranks8322 5=true :=
  by decide +kernel

private theorem names_6_8322 : ledger8322.coveredSlot ranks8322 6=true :=
  by decide +kernel

private theorem names_7_8322 : ledger8322.coveredSlot ranks8322 7=true :=
  by decide +kernel

private theorem checkedSlots8322 : ledger8322.slotChecks ranks8322=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8322.sortedSlot ranks8322 u && ledger8322.coveredSlot ranks8322 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8322,names_0_8322⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8322,names_1_8322⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8322,names_2_8322⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8322,names_3_8322⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8322,names_4_8322⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8322,names_5_8322⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8322,names_6_8322⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8322,names_7_8322⟩)

theorem covered8322 : ledger8322.Certificate :=
  ledger8322.certificate_fixed ranks8322 checkedSlots8322 (by decide +kernel)

private theorem ordered_0_8327 : ledger8327.sortedSlot ranks8327 0=true :=
  by decide +kernel

private theorem ordered_1_8327 : ledger8327.sortedSlot ranks8327 1=true :=
  by decide +kernel

private theorem ordered_2_8327 : ledger8327.sortedSlot ranks8327 2=true :=
  by decide +kernel

private theorem ordered_3_8327 : ledger8327.sortedSlot ranks8327 3=true :=
  by decide +kernel

private theorem ordered_4_8327 : ledger8327.sortedSlot ranks8327 4=true :=
  by decide +kernel

private theorem ordered_5_8327 : ledger8327.sortedSlot ranks8327 5=true :=
  by decide +kernel

private theorem ordered_6_8327 : ledger8327.sortedSlot ranks8327 6=true :=
  by decide +kernel

private theorem ordered_7_8327 : ledger8327.sortedSlot ranks8327 7=true :=
  by decide +kernel

private theorem names_0_8327 : ledger8327.coveredSlot ranks8327 0=true :=
  by decide +kernel

private theorem names_1_8327 : ledger8327.coveredSlot ranks8327 1=true :=
  by decide +kernel

private theorem names_2_8327 : ledger8327.coveredSlot ranks8327 2=true :=
  by decide +kernel

private theorem names_3_8327 : ledger8327.coveredSlot ranks8327 3=true :=
  by decide +kernel

private theorem names_4_8327 : ledger8327.coveredSlot ranks8327 4=true :=
  by decide +kernel

private theorem names_5_8327 : ledger8327.coveredSlot ranks8327 5=true :=
  by decide +kernel

private theorem names_6_8327 : ledger8327.coveredSlot ranks8327 6=true :=
  by decide +kernel

private theorem names_7_8327 : ledger8327.coveredSlot ranks8327 7=true :=
  by decide +kernel

private theorem checkedSlots8327 : ledger8327.slotChecks ranks8327=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8327.sortedSlot ranks8327 u && ledger8327.coveredSlot ranks8327 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8327,names_0_8327⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8327,names_1_8327⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8327,names_2_8327⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8327,names_3_8327⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8327,names_4_8327⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8327,names_5_8327⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8327,names_6_8327⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8327,names_7_8327⟩)

theorem covered8327 : ledger8327.Certificate :=
  ledger8327.certificate_fixed ranks8327 checkedSlots8327 (by decide +kernel)

private theorem ordered_0_8321 : ledger8321.sortedSlot ranks8321 0=true :=
  by decide +kernel

private theorem ordered_1_8321 : ledger8321.sortedSlot ranks8321 1=true :=
  by decide +kernel

private theorem ordered_2_8321 : ledger8321.sortedSlot ranks8321 2=true :=
  by decide +kernel

private theorem ordered_3_8321 : ledger8321.sortedSlot ranks8321 3=true :=
  by decide +kernel

private theorem ordered_4_8321 : ledger8321.sortedSlot ranks8321 4=true :=
  by decide +kernel

private theorem ordered_5_8321 : ledger8321.sortedSlot ranks8321 5=true :=
  by decide +kernel

private theorem ordered_6_8321 : ledger8321.sortedSlot ranks8321 6=true :=
  by decide +kernel

private theorem ordered_7_8321 : ledger8321.sortedSlot ranks8321 7=true :=
  by decide +kernel

private theorem names_0_8321 : ledger8321.coveredSlot ranks8321 0=true :=
  by decide +kernel

private theorem names_1_8321 : ledger8321.coveredSlot ranks8321 1=true :=
  by decide +kernel

private theorem names_2_8321 : ledger8321.coveredSlot ranks8321 2=true :=
  by decide +kernel

private theorem names_3_8321 : ledger8321.coveredSlot ranks8321 3=true :=
  by decide +kernel

private theorem names_4_8321 : ledger8321.coveredSlot ranks8321 4=true :=
  by decide +kernel

private theorem names_5_8321 : ledger8321.coveredSlot ranks8321 5=true :=
  by decide +kernel

private theorem names_6_8321 : ledger8321.coveredSlot ranks8321 6=true :=
  by decide +kernel

private theorem names_7_8321 : ledger8321.coveredSlot ranks8321 7=true :=
  by decide +kernel

private theorem checkedSlots8321 : ledger8321.slotChecks ranks8321=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8321.sortedSlot ranks8321 u && ledger8321.coveredSlot ranks8321 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8321,names_0_8321⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8321,names_1_8321⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8321,names_2_8321⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8321,names_3_8321⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8321,names_4_8321⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8321,names_5_8321⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8321,names_6_8321⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8321,names_7_8321⟩)

theorem covered8321 : ledger8321.Certificate :=
  ledger8321.certificate_fixed ranks8321 checkedSlots8321 (by decide +kernel)

end Levine.BookPair.PriceChecks
