import Levine.BookPairPriceData.Part043
import Levine.BookPairPriceData.Part044
import Levine.BookPairPriceData.Part047
import Levine.BookPairPriceRankData.Part043
import Levine.BookPairPriceRankData.Part044
import Levine.BookPairPriceRankData.Part047
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0997 : ledger0997.sortedSlot ranks0997 0=true :=
  by decide +kernel

private theorem ordered_1_0997 : ledger0997.sortedSlot ranks0997 1=true :=
  by decide +kernel

private theorem ordered_2_0997 : ledger0997.sortedSlot ranks0997 2=true :=
  by decide +kernel

private theorem ordered_3_0997 : ledger0997.sortedSlot ranks0997 3=true :=
  by decide +kernel

private theorem ordered_4_0997 : ledger0997.sortedSlot ranks0997 4=true :=
  by decide +kernel

private theorem ordered_5_0997 : ledger0997.sortedSlot ranks0997 5=true :=
  by decide +kernel

private theorem ordered_6_0997 : ledger0997.sortedSlot ranks0997 6=true :=
  by decide +kernel

private theorem ordered_7_0997 : ledger0997.sortedSlot ranks0997 7=true :=
  by decide +kernel

private theorem names_0_0997 : ledger0997.coveredSlot ranks0997 0=true :=
  by decide +kernel

private theorem names_1_0997 : ledger0997.coveredSlot ranks0997 1=true :=
  by decide +kernel

private theorem names_2_0997 : ledger0997.coveredSlot ranks0997 2=true :=
  by decide +kernel

private theorem names_3_0997 : ledger0997.coveredSlot ranks0997 3=true :=
  by decide +kernel

private theorem names_4_0997 : ledger0997.coveredSlot ranks0997 4=true :=
  by decide +kernel

private theorem names_5_0997 : ledger0997.coveredSlot ranks0997 5=true :=
  by decide +kernel

private theorem names_6_0997 : ledger0997.coveredSlot ranks0997 6=true :=
  by decide +kernel

private theorem names_7_0997 : ledger0997.coveredSlot ranks0997 7=true :=
  by decide +kernel

private theorem checkedSlots0997 : ledger0997.slotChecks ranks0997=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0997.sortedSlot ranks0997 u && ledger0997.coveredSlot ranks0997 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0997,names_0_0997⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0997,names_1_0997⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0997,names_2_0997⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0997,names_3_0997⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0997,names_4_0997⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0997,names_5_0997⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0997,names_6_0997⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0997,names_7_0997⟩)

private theorem pair0_2_0997 : ledger0997.rawTestPair ranks0997 0 2=true :=
  by decide +kernel

private theorem pairs0_0997 : (List.finRange 8).all (ledger0997.rawTestPair ranks0997 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0997.rawTestPair ranks0997 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0997 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0997 : (List.finRange 8).all (ledger0997.rawTestPair ranks0997 1)=true :=
  by decide +kernel

private theorem pairs2_0997 : (List.finRange 8).all (ledger0997.rawTestPair ranks0997 2)=true :=
  by decide +kernel

private theorem pairs3_0997 : (List.finRange 8).all (ledger0997.rawTestPair ranks0997 3)=true :=
  by decide +kernel

private theorem pairs4_0997 : (List.finRange 8).all (ledger0997.rawTestPair ranks0997 4)=true :=
  by decide +kernel

private theorem pairs5_0997 : (List.finRange 8).all (ledger0997.rawTestPair ranks0997 5)=true :=
  by decide +kernel

private theorem pairs6_0997 : (List.finRange 8).all (ledger0997.rawTestPair ranks0997 6)=true :=
  by decide +kernel

private theorem pairs7_0997 : (List.finRange 8).all (ledger0997.rawTestPair ranks0997 7)=true :=
  by decide +kernel

private theorem tail_0_0997 : ledger0997.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0997 : ledger0997.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0997 : ledger0997.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0997 : ledger0997.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0997 : ledger0997.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0997 : ledger0997.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0997 : ledger0997.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0997 : ledger0997.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0997 : ledger0997.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0997 : ledger0997.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0997 : ledger0997.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0997 : ledger0997.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0997 : ledger0997.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0997 : ledger0997.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0997 : ledger0997.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0997 : ledger0997.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0997 : ledger0997.searchHeader ranks0997=true :=
  ledger0997.header_of_parts ranks0997 checkedSlots0997
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0997.rawTestPair ranks0997 u)) pairs0_0997 pairs1_0997 pairs2_0997 pairs3_0997 pairs4_0997 pairs5_0997 pairs6_0997 pairs7_0997)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0997.tailWindow) tail_0_0997 tail_1_0997 tail_2_0997 tail_3_0997 tail_4_0997 tail_5_0997 tail_6_0997 tail_7_0997 tail_8_0997 tail_9_0997 tail_10_0997 tail_11_0997 tail_12_0997 tail_13_0997 tail_14_0997 tail_15_0997)

private def state0997_0000 : PriceSearch.SearchPosition := ⟨3,9,[(4,1,3),(6,1,4),(5,0,4),(7,0,3),(1,0,2)],[0,2,3],1100611584⟩

private theorem verified0997_0000 : state0997_0000.Tested ledger0997 ranks0997 :=
  by decide +kernel

private def state0997_0001 : PriceSearch.SearchPosition := ⟨4,9,[(4,1,3),(6,1,4),(5,0,4),(7,0,3)],[0,1,2,3],890241024⟩

private def saved0997_0001 : PriceSearch.Saved ledger0997 ranks0997 :=
  PriceSearch.Saved.insert state0997_0000 verified0997_0000 (
    PriceSearch.Saved.empty ledger0997 ranks0997)

private theorem verified0997_0001 : state0997_0001.Tested ledger0997 ranks0997 :=
  saved0997_0001.completes state0997_0001 (by decide +kernel)

private def state0997_0002 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,3),(6,1,4),(5,0,4)],[0,1,2,3,7],683016192⟩

private def saved0997_0002 : PriceSearch.Saved ledger0997 ranks0997 :=
  PriceSearch.Saved.insert state0997_0001 verified0997_0001 (
    PriceSearch.Saved.empty ledger0997 ranks0997)

private theorem verified0997_0002 : state0997_0002.Tested ledger0997 ranks0997 :=
  saved0997_0002.completes state0997_0002 (by decide +kernel)

private def state0997_0003 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(6,1,3)],[0,1,2,3,5,7],421527552⟩

private theorem verified0997_0003 : state0997_0003.Tested ledger0997 ranks0997 :=
  by decide +kernel

private def state0997_0004 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(6,1,4)],[0,1,2,3,5,7],449052672⟩

private def saved0997_0004 : PriceSearch.Saved ledger0997 ranks0997 :=
  PriceSearch.Saved.insert state0997_0002 verified0997_0002 (
    PriceSearch.Saved.empty ledger0997 ranks0997)

private theorem verified0997_0004 : state0997_0004.Tested ledger0997 ranks0997 :=
  saved0997_0004.completes state0997_0004 (by decide +kernel)

private def state0997_0005 : PriceSearch.SearchPosition := ⟨2,9,[(4,1,4),(6,1,3),(5,0,3),(7,0,4),(1,0,1),(3,0,2)],[0,2],1345191936⟩

private theorem verified0997_0005 : state0997_0005.Tested ledger0997 ranks0997 :=
  by decide +kernel

private def state0997_0006 : PriceSearch.SearchPosition := ⟨4,9,[(4,1,4),(6,1,3),(5,0,3),(7,0,4)],[0,1,2,3],890241024⟩

private def saved0997_0006 : PriceSearch.Saved ledger0997 ranks0997 :=
  PriceSearch.Saved.insert state0997_0005 verified0997_0005 (
    PriceSearch.Saved.empty ledger0997 ranks0997)

private theorem verified0997_0006 : state0997_0006.Tested ledger0997 ranks0997 :=
  saved0997_0006.completes state0997_0006 (by decide +kernel)

private def state0997_0007 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,4),(6,1,3),(5,0,3)],[0,1,2,3,7],683016192⟩

private def saved0997_0007 : PriceSearch.Saved ledger0997 ranks0997 :=
  PriceSearch.Saved.insert state0997_0006 verified0997_0006 (
    PriceSearch.Saved.empty ledger0997 ranks0997)

private theorem verified0997_0007 : state0997_0007.Tested ledger0997 ranks0997 :=
  saved0997_0007.completes state0997_0007 (by decide +kernel)

private def state0997_0008 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,4),(6,1,3)],[0,1,2,3,5,7],449052672⟩

private def saved0997_0008 : PriceSearch.Saved ledger0997 ranks0997 :=
  PriceSearch.Saved.insert state0997_0007 verified0997_0007 (
    PriceSearch.Saved.empty ledger0997 ranks0997)

private theorem verified0997_0008 : state0997_0008.Tested ledger0997 ranks0997 :=
  saved0997_0008.completes state0997_0008 (by decide +kernel)

private def state0997_0009 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,4),(6,1,4)],[0,1,2,3,5,7],421527552⟩

private theorem verified0997_0009 : state0997_0009.Tested ledger0997 ranks0997 :=
  by decide +kernel

private def state0997_0010 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,4)],[0,1,2,3,5,6,7],222953472⟩

private def saved0997_0010 : PriceSearch.Saved ledger0997 ranks0997 :=
  PriceSearch.Saved.insert state0997_0008 verified0997_0008 (
    PriceSearch.Saved.insert state0997_0009 verified0997_0009 (
    PriceSearch.Saved.empty ledger0997 ranks0997))

private theorem verified0997_0010 : state0997_0010.Tested ledger0997 ranks0997 :=
  saved0997_0010.completes state0997_0010 (by decide +kernel)

private def state0997_0011 : PriceSearch.SearchPosition := ⟨7,10,[(4,1,9)],[0,1,2,3,5,6,7],201326592⟩

private theorem verified0997_0011 : state0997_0011.Tested ledger0997 ranks0997 :=
  by decide +kernel

private def state0997_0012 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,3)],[0,1,2,3,5,6,7],222953472⟩

private def saved0997_0012 : PriceSearch.Saved ledger0997 ranks0997 :=
  PriceSearch.Saved.insert state0997_0003 verified0997_0003 (
    PriceSearch.Saved.insert state0997_0004 verified0997_0004 (
    PriceSearch.Saved.empty ledger0997 ranks0997))

private theorem verified0997_0012 : state0997_0012.Tested ledger0997 ranks0997 :=
  saved0997_0012.completes state0997_0012 (by decide +kernel)

private def state0997_0013 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,2)],[0,1,2,3,5,6,7],222953472⟩

private theorem verified0997_0013 : state0997_0013.Tested ledger0997 ranks0997 :=
  by decide +kernel

private def state0997_0014 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,7)],[0,1,2,3,5,6,7],195428352⟩

private theorem verified0997_0014 : state0997_0014.Tested ledger0997 ranks0997 :=
  by decide +kernel

private def state0997_0015 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,8)],[0,1,2,3,5,6,7],195428352⟩

private theorem verified0997_0015 : state0997_0015.Tested ledger0997 ranks0997 :=
  by decide +kernel

private def state0997_0016 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,0)],[0,1,2,3,5,6,7],193462272⟩

private theorem verified0997_0016 : state0997_0016.Tested ledger0997 ranks0997 :=
  by decide +kernel

private def state0997_0017 : PriceSearch.SearchPosition := ledger0997.rootPosition

private def saved0997_0017 : PriceSearch.Saved ledger0997 ranks0997 :=
  PriceSearch.Saved.insert state0997_0010 verified0997_0010 (
    PriceSearch.Saved.insert state0997_0011 verified0997_0011 (
    PriceSearch.Saved.insert state0997_0012 verified0997_0012 (
    PriceSearch.Saved.insert state0997_0013 verified0997_0013 (
    PriceSearch.Saved.insert state0997_0014 verified0997_0014 (
    PriceSearch.Saved.insert state0997_0015 verified0997_0015 (
    PriceSearch.Saved.insert state0997_0016 verified0997_0016 (
    PriceSearch.Saved.empty ledger0997 ranks0997)))))))

private theorem verified0997_0017 : state0997_0017.Tested ledger0997 ranks0997 :=
  saved0997_0017.completes state0997_0017 (by decide +kernel)

theorem covered0997 : ledger0997.Certificate :=
  ledger0997.certificate_search ranks0997 checkedHeader0997 verified0997_0017

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1020 : ledger1020.sortedSlot ranks1020 0=true :=
  by decide +kernel

private theorem ordered_1_1020 : ledger1020.sortedSlot ranks1020 1=true :=
  by decide +kernel

private theorem ordered_2_1020 : ledger1020.sortedSlot ranks1020 2=true :=
  by decide +kernel

private theorem ordered_3_1020 : ledger1020.sortedSlot ranks1020 3=true :=
  by decide +kernel

private theorem ordered_4_1020 : ledger1020.sortedSlot ranks1020 4=true :=
  by decide +kernel

private theorem ordered_5_1020 : ledger1020.sortedSlot ranks1020 5=true :=
  by decide +kernel

private theorem ordered_6_1020 : ledger1020.sortedSlot ranks1020 6=true :=
  by decide +kernel

private theorem ordered_7_1020 : ledger1020.sortedSlot ranks1020 7=true :=
  by decide +kernel

private theorem names_0_1020 : ledger1020.coveredSlot ranks1020 0=true :=
  by decide +kernel

private theorem names_1_1020 : ledger1020.coveredSlot ranks1020 1=true :=
  by decide +kernel

private theorem names_2_1020 : ledger1020.coveredSlot ranks1020 2=true :=
  by decide +kernel

private theorem names_3_1020 : ledger1020.coveredSlot ranks1020 3=true :=
  by decide +kernel

private theorem names_4_1020 : ledger1020.coveredSlot ranks1020 4=true :=
  by decide +kernel

private theorem names_5_1020 : ledger1020.coveredSlot ranks1020 5=true :=
  by decide +kernel

private theorem names_6_1020 : ledger1020.coveredSlot ranks1020 6=true :=
  by decide +kernel

private theorem names_7_1020 : ledger1020.coveredSlot ranks1020 7=true :=
  by decide +kernel

private theorem checkedSlots1020 : ledger1020.slotChecks ranks1020=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1020.sortedSlot ranks1020 u && ledger1020.coveredSlot ranks1020 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1020,names_0_1020⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1020,names_1_1020⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1020,names_2_1020⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1020,names_3_1020⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1020,names_4_1020⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1020,names_5_1020⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1020,names_6_1020⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1020,names_7_1020⟩)

private theorem pair0_1_1020 : ledger1020.rawTestPair ranks1020 0 1=true :=
  by decide +kernel

private theorem pair0_2_1020 : ledger1020.rawTestPair ranks1020 0 2=true :=
  by decide +kernel

private theorem pair0_3_1020 : ledger1020.rawTestPair ranks1020 0 3=true :=
  by decide +kernel

private theorem pair0_4_1020 : ledger1020.rawTestPair ranks1020 0 4=true :=
  by decide +kernel

private theorem pair0_5_1020 : ledger1020.rawTestPair ranks1020 0 5=true :=
  by decide +kernel

private theorem pair0_6_1020 : ledger1020.rawTestPair ranks1020 0 6=true :=
  by decide +kernel

private theorem pair0_7_1020 : ledger1020.rawTestPair ranks1020 0 7=true :=
  by decide +kernel

private theorem pairs0_1020 : (List.finRange 8).all (ledger1020.rawTestPair ranks1020 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1020.rawTestPair ranks1020 0)
    (by decide +kernel) pair0_1_1020 pair0_2_1020 pair0_3_1020 pair0_4_1020 pair0_5_1020 pair0_6_1020 pair0_7_1020

private theorem pairs1_1020 : (List.finRange 8).all (ledger1020.rawTestPair ranks1020 1)=true :=
  by decide +kernel

private theorem pairs2_1020 : (List.finRange 8).all (ledger1020.rawTestPair ranks1020 2)=true :=
  by decide +kernel

private theorem pairs3_1020 : (List.finRange 8).all (ledger1020.rawTestPair ranks1020 3)=true :=
  by decide +kernel

private theorem pairs4_1020 : (List.finRange 8).all (ledger1020.rawTestPair ranks1020 4)=true :=
  by decide +kernel

private theorem pairs5_1020 : (List.finRange 8).all (ledger1020.rawTestPair ranks1020 5)=true :=
  by decide +kernel

private theorem pairs6_1020 : (List.finRange 8).all (ledger1020.rawTestPair ranks1020 6)=true :=
  by decide +kernel

private theorem pairs7_1020 : (List.finRange 8).all (ledger1020.rawTestPair ranks1020 7)=true :=
  by decide +kernel

private theorem tail_0_1020 : ledger1020.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1020 : ledger1020.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1020 : ledger1020.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1020 : ledger1020.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1020 : ledger1020.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1020 : ledger1020.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1020 : ledger1020.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1020 : ledger1020.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1020 : ledger1020.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1020 : ledger1020.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1020 : ledger1020.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1020 : ledger1020.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1020 : ledger1020.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1020 : ledger1020.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1020 : ledger1020.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1020 : ledger1020.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1020 : ledger1020.searchHeader ranks1020=true :=
  ledger1020.header_of_parts ranks1020 checkedSlots1020
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1020.rawTestPair ranks1020 u)) pairs0_1020 pairs1_1020 pairs2_1020 pairs3_1020 pairs4_1020 pairs5_1020 pairs6_1020 pairs7_1020)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1020.tailWindow) tail_0_1020 tail_1_1020 tail_2_1020 tail_3_1020 tail_4_1020 tail_5_1020 tail_6_1020 tail_7_1020 tail_8_1020 tail_9_1020 tail_10_1020 tail_11_1020 tail_12_1020 tail_13_1020 tail_14_1020 tail_15_1020)

private def state1020_0000 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(6,1,4),(4,1,3),(7,0,3),(1,0,2)],[0,2,5],1143619584⟩

private theorem verified1020_0000 : state1020_0000.Tested ledger1020 ranks1020 :=
  by decide +kernel

private def state1020_0001 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(6,1,4),(4,1,3)],[0,1,2,5,7],712433664⟩

private def saved1020_0001 : PriceSearch.Saved ledger1020 ranks1020 :=
  PriceSearch.Saved.insert state1020_0000 verified1020_0000 (
    PriceSearch.Saved.empty ledger1020 ranks1020)

private theorem verified1020_0001 : state1020_0001.Tested ledger1020 ranks1020 :=
  saved1020_0001.completes state1020_0001 (by decide +kernel)

private def state1020_0002 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(6,1,4)],[0,1,2,4,5,7],490217472⟩

private def saved1020_0002 : PriceSearch.Saved ledger1020 ranks1020 :=
  PriceSearch.Saved.insert state1020_0001 verified1020_0001 (
    PriceSearch.Saved.empty ledger1020 ranks1020)

private theorem verified1020_0002 : state1020_0002.Tested ledger1020 ranks1020 :=
  saved1020_0002.completes state1020_0002 (by decide +kernel)

private def state1020_0003 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(6,1,10)],[0,1,2,4,5,7],439799808⟩

private theorem verified1020_0003 : state1020_0003.Tested ledger1020 ranks1020 :=
  by decide +kernel

private def state1020_0004 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(6,1,6)],[0,1,2,4,5,7],432304128⟩

private theorem verified1020_0004 : state1020_0004.Tested ledger1020 ranks1020 :=
  by decide +kernel

private def state1020_0005 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(6,1,3)],[0,1,2,4,5,7],445790208⟩

private theorem verified1020_0005 : state1020_0005.Tested ledger1020 ranks1020 :=
  by decide +kernel

private def state1020_0006 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(6,1,7)],[0,1,2,4,5,7],433102848⟩

private theorem verified1020_0006 : state1020_0006.Tested ledger1020 ranks1020 :=
  by decide +kernel

private def state1020_0007 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(6,1,8)],[0,1,2,4,5,7],437372928⟩

private theorem verified1020_0007 : state1020_0007.Tested ledger1020 ranks1020 :=
  by decide +kernel

private def state1020_0008 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],258957312⟩

private def saved1020_0008 : PriceSearch.Saved ledger1020 ranks1020 :=
  PriceSearch.Saved.insert state1020_0002 verified1020_0002 (
    PriceSearch.Saved.insert state1020_0003 verified1020_0003 (
    PriceSearch.Saved.insert state1020_0004 verified1020_0004 (
    PriceSearch.Saved.insert state1020_0005 verified1020_0005 (
    PriceSearch.Saved.insert state1020_0006 verified1020_0006 (
    PriceSearch.Saved.insert state1020_0007 verified1020_0007 (
    PriceSearch.Saved.empty ledger1020 ranks1020))))))

private theorem verified1020_0008 : state1020_0008.Tested ledger1020 ranks1020 :=
  saved1020_0008.completes state1020_0008 (by decide +kernel)

private def state1020_0009 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,4)],[0,1,2,4,5,6,7],199630848⟩

private theorem verified1020_0009 : state1020_0009.Tested ledger1020 ranks1020 :=
  by decide +kernel

private def state1020_0010 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,3)],[0,1,2,4,5,6,7],197664768⟩

private theorem verified1020_0010 : state1020_0010.Tested ledger1020 ranks1020 :=
  by decide +kernel

private def state1020_0011 : PriceSearch.SearchPosition := ledger1020.rootPosition

private def saved1020_0011 : PriceSearch.Saved ledger1020 ranks1020 :=
  PriceSearch.Saved.insert state1020_0008 verified1020_0008 (
    PriceSearch.Saved.insert state1020_0009 verified1020_0009 (
    PriceSearch.Saved.insert state1020_0010 verified1020_0010 (
    PriceSearch.Saved.empty ledger1020 ranks1020)))

private theorem verified1020_0011 : state1020_0011.Tested ledger1020 ranks1020 :=
  saved1020_0011.completes state1020_0011 (by decide +kernel)

theorem covered1020 : ledger1020.Certificate :=
  ledger1020.certificate_search ranks1020 checkedHeader1020 verified1020_0011

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1021 : ledger1021.sortedSlot ranks1021 0=true :=
  by decide +kernel

private theorem ordered_1_1021 : ledger1021.sortedSlot ranks1021 1=true :=
  by decide +kernel

private theorem ordered_2_1021 : ledger1021.sortedSlot ranks1021 2=true :=
  by decide +kernel

private theorem ordered_3_1021 : ledger1021.sortedSlot ranks1021 3=true :=
  by decide +kernel

private theorem ordered_4_1021 : ledger1021.sortedSlot ranks1021 4=true :=
  by decide +kernel

private theorem ordered_5_1021 : ledger1021.sortedSlot ranks1021 5=true :=
  by decide +kernel

private theorem ordered_6_1021 : ledger1021.sortedSlot ranks1021 6=true :=
  by decide +kernel

private theorem ordered_7_1021 : ledger1021.sortedSlot ranks1021 7=true :=
  by decide +kernel

private theorem names_0_1021 : ledger1021.coveredSlot ranks1021 0=true :=
  by decide +kernel

private theorem names_1_1021 : ledger1021.coveredSlot ranks1021 1=true :=
  by decide +kernel

private theorem names_2_1021 : ledger1021.coveredSlot ranks1021 2=true :=
  by decide +kernel

private theorem names_3_1021 : ledger1021.coveredSlot ranks1021 3=true :=
  by decide +kernel

private theorem names_4_1021 : ledger1021.coveredSlot ranks1021 4=true :=
  by decide +kernel

private theorem names_5_1021 : ledger1021.coveredSlot ranks1021 5=true :=
  by decide +kernel

private theorem names_6_1021 : ledger1021.coveredSlot ranks1021 6=true :=
  by decide +kernel

private theorem names_7_1021 : ledger1021.coveredSlot ranks1021 7=true :=
  by decide +kernel

private theorem checkedSlots1021 : ledger1021.slotChecks ranks1021=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1021.sortedSlot ranks1021 u && ledger1021.coveredSlot ranks1021 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1021,names_0_1021⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1021,names_1_1021⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1021,names_2_1021⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1021,names_3_1021⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1021,names_4_1021⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1021,names_5_1021⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1021,names_6_1021⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1021,names_7_1021⟩)

private theorem pair0_1_1021 : ledger1021.rawTestPair ranks1021 0 1=true :=
  by decide +kernel

private theorem pair0_2_1021 : ledger1021.rawTestPair ranks1021 0 2=true :=
  by decide +kernel

private theorem pair0_3_1021 : ledger1021.rawTestPair ranks1021 0 3=true :=
  by decide +kernel

private theorem pair0_4_1021 : ledger1021.rawTestPair ranks1021 0 4=true :=
  by decide +kernel

private theorem pair0_5_1021 : ledger1021.rawTestPair ranks1021 0 5=true :=
  by decide +kernel

private theorem pair0_6_1021 : ledger1021.rawTestPair ranks1021 0 6=true :=
  by decide +kernel

private theorem pair0_7_1021 : ledger1021.rawTestPair ranks1021 0 7=true :=
  by decide +kernel

private theorem pairs0_1021 : (List.finRange 8).all (ledger1021.rawTestPair ranks1021 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1021.rawTestPair ranks1021 0)
    (by decide +kernel) pair0_1_1021 pair0_2_1021 pair0_3_1021 pair0_4_1021 pair0_5_1021 pair0_6_1021 pair0_7_1021

private theorem pairs1_1021 : (List.finRange 8).all (ledger1021.rawTestPair ranks1021 1)=true :=
  by decide +kernel

private theorem pairs2_1021 : (List.finRange 8).all (ledger1021.rawTestPair ranks1021 2)=true :=
  by decide +kernel

private theorem pairs3_1021 : (List.finRange 8).all (ledger1021.rawTestPair ranks1021 3)=true :=
  by decide +kernel

private theorem pairs4_1021 : (List.finRange 8).all (ledger1021.rawTestPair ranks1021 4)=true :=
  by decide +kernel

private theorem pairs5_1021 : (List.finRange 8).all (ledger1021.rawTestPair ranks1021 5)=true :=
  by decide +kernel

private theorem pairs6_1021 : (List.finRange 8).all (ledger1021.rawTestPair ranks1021 6)=true :=
  by decide +kernel

private theorem pairs7_1021 : (List.finRange 8).all (ledger1021.rawTestPair ranks1021 7)=true :=
  by decide +kernel

private theorem tail_0_1021 : ledger1021.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1021 : ledger1021.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1021 : ledger1021.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1021 : ledger1021.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1021 : ledger1021.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1021 : ledger1021.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1021 : ledger1021.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1021 : ledger1021.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1021 : ledger1021.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1021 : ledger1021.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1021 : ledger1021.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1021 : ledger1021.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1021 : ledger1021.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1021 : ledger1021.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1021 : ledger1021.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1021 : ledger1021.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1021 : ledger1021.searchHeader ranks1021=true :=
  ledger1021.header_of_parts ranks1021 checkedSlots1021
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1021.rawTestPair ranks1021 u)) pairs0_1021 pairs1_1021 pairs2_1021 pairs3_1021 pairs4_1021 pairs5_1021 pairs6_1021 pairs7_1021)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1021.tailWindow) tail_0_1021 tail_1_1021 tail_2_1021 tail_3_1021 tail_4_1021 tail_5_1021 tail_6_1021 tail_7_1021 tail_8_1021 tail_9_1021 tail_10_1021 tail_11_1021 tail_12_1021 tail_13_1021 tail_14_1021 tail_15_1021)

private def state1021_0000 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(6,1,4),(4,1,3),(7,0,3),(1,0,2)],[0,2,5],1143619584⟩

private theorem verified1021_0000 : state1021_0000.Tested ledger1021 ranks1021 :=
  by decide +kernel

private def state1021_0001 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(6,1,4),(4,1,3)],[0,1,2,5,7],712433664⟩

private def saved1021_0001 : PriceSearch.Saved ledger1021 ranks1021 :=
  PriceSearch.Saved.insert state1021_0000 verified1021_0000 (
    PriceSearch.Saved.empty ledger1021 ranks1021)

private theorem verified1021_0001 : state1021_0001.Tested ledger1021 ranks1021 :=
  saved1021_0001.completes state1021_0001 (by decide +kernel)

private def state1021_0002 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(6,1,4),(4,1,10)],[0,1,2,5,7],653021184⟩

private theorem verified1021_0002 : state1021_0002.Tested ledger1021 ranks1021 :=
  by decide +kernel

private def state1021_0003 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(6,1,4)],[0,1,2,4,5,7],490217472⟩

private def saved1021_0003 : PriceSearch.Saved ledger1021 ranks1021 :=
  PriceSearch.Saved.insert state1021_0001 verified1021_0001 (
    PriceSearch.Saved.insert state1021_0002 verified1021_0002 (
    PriceSearch.Saved.empty ledger1021 ranks1021))

private theorem verified1021_0003 : state1021_0003.Tested ledger1021 ranks1021 :=
  saved1021_0003.completes state1021_0003 (by decide +kernel)

private def state1021_0004 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(6,1,10)],[0,1,2,4,5,7],439799808⟩

private theorem verified1021_0004 : state1021_0004.Tested ledger1021 ranks1021 :=
  by decide +kernel

private def state1021_0005 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(6,1,3)],[0,1,2,4,5,7],445790208⟩

private theorem verified1021_0005 : state1021_0005.Tested ledger1021 ranks1021 :=
  by decide +kernel

private def state1021_0006 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(6,1,6)],[0,1,2,4,5,7],431566848⟩

private theorem verified1021_0006 : state1021_0006.Tested ledger1021 ranks1021 :=
  by decide +kernel

private def state1021_0007 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(6,1,7)],[0,1,2,4,5,7],430768128⟩

private theorem verified1021_0007 : state1021_0007.Tested ledger1021 ranks1021 :=
  by decide +kernel

private def state1021_0008 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(6,1,8)],[0,1,2,4,5,7],436328448⟩

private theorem verified1021_0008 : state1021_0008.Tested ledger1021 ranks1021 :=
  by decide +kernel

private def state1021_0009 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],258957312⟩

private def saved1021_0009 : PriceSearch.Saved ledger1021 ranks1021 :=
  PriceSearch.Saved.insert state1021_0003 verified1021_0003 (
    PriceSearch.Saved.insert state1021_0004 verified1021_0004 (
    PriceSearch.Saved.insert state1021_0005 verified1021_0005 (
    PriceSearch.Saved.insert state1021_0006 verified1021_0006 (
    PriceSearch.Saved.insert state1021_0007 verified1021_0007 (
    PriceSearch.Saved.insert state1021_0008 verified1021_0008 (
    PriceSearch.Saved.empty ledger1021 ranks1021))))))

private theorem verified1021_0009 : state1021_0009.Tested ledger1021 ranks1021 :=
  saved1021_0009.completes state1021_0009 (by decide +kernel)

private def state1021_0010 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,4)],[0,1,2,4,5,6,7],199630848⟩

private theorem verified1021_0010 : state1021_0010.Tested ledger1021 ranks1021 :=
  by decide +kernel

private def state1021_0011 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,3)],[0,1,2,4,5,6,7],197664768⟩

private theorem verified1021_0011 : state1021_0011.Tested ledger1021 ranks1021 :=
  by decide +kernel

private def state1021_0012 : PriceSearch.SearchPosition := ledger1021.rootPosition

private def saved1021_0012 : PriceSearch.Saved ledger1021 ranks1021 :=
  PriceSearch.Saved.insert state1021_0009 verified1021_0009 (
    PriceSearch.Saved.insert state1021_0010 verified1021_0010 (
    PriceSearch.Saved.insert state1021_0011 verified1021_0011 (
    PriceSearch.Saved.empty ledger1021 ranks1021)))

private theorem verified1021_0012 : state1021_0012.Tested ledger1021 ranks1021 :=
  saved1021_0012.completes state1021_0012 (by decide +kernel)

theorem covered1021 : ledger1021.Certificate :=
  ledger1021.certificate_search ranks1021 checkedHeader1021 verified1021_0012

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1041 : ledger1041.sortedSlot ranks1041 0=true :=
  by decide +kernel

private theorem ordered_1_1041 : ledger1041.sortedSlot ranks1041 1=true :=
  by decide +kernel

private theorem ordered_2_1041 : ledger1041.sortedSlot ranks1041 2=true :=
  by decide +kernel

private theorem ordered_3_1041 : ledger1041.sortedSlot ranks1041 3=true :=
  by decide +kernel

private theorem ordered_4_1041 : ledger1041.sortedSlot ranks1041 4=true :=
  by decide +kernel

private theorem ordered_5_1041 : ledger1041.sortedSlot ranks1041 5=true :=
  by decide +kernel

private theorem ordered_6_1041 : ledger1041.sortedSlot ranks1041 6=true :=
  by decide +kernel

private theorem ordered_7_1041 : ledger1041.sortedSlot ranks1041 7=true :=
  by decide +kernel

private theorem names_0_1041 : ledger1041.coveredSlot ranks1041 0=true :=
  by decide +kernel

private theorem names_1_1041 : ledger1041.coveredSlot ranks1041 1=true :=
  by decide +kernel

private theorem names_2_1041 : ledger1041.coveredSlot ranks1041 2=true :=
  by decide +kernel

private theorem names_3_1041 : ledger1041.coveredSlot ranks1041 3=true :=
  by decide +kernel

private theorem names_4_1041 : ledger1041.coveredSlot ranks1041 4=true :=
  by decide +kernel

private theorem names_5_1041 : ledger1041.coveredSlot ranks1041 5=true :=
  by decide +kernel

private theorem names_6_1041 : ledger1041.coveredSlot ranks1041 6=true :=
  by decide +kernel

private theorem names_7_1041 : ledger1041.coveredSlot ranks1041 7=true :=
  by decide +kernel

private theorem checkedSlots1041 : ledger1041.slotChecks ranks1041=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1041.sortedSlot ranks1041 u && ledger1041.coveredSlot ranks1041 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1041,names_0_1041⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1041,names_1_1041⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1041,names_2_1041⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1041,names_3_1041⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1041,names_4_1041⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1041,names_5_1041⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1041,names_6_1041⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1041,names_7_1041⟩)

private theorem pairs0_1041 : (List.finRange 8).all (ledger1041.rawTestPair ranks1041 0)=true :=
  by decide +kernel

private theorem pairs1_1041 : (List.finRange 8).all (ledger1041.rawTestPair ranks1041 1)=true :=
  by decide +kernel

private theorem pairs2_1041 : (List.finRange 8).all (ledger1041.rawTestPair ranks1041 2)=true :=
  by decide +kernel

private theorem pairs3_1041 : (List.finRange 8).all (ledger1041.rawTestPair ranks1041 3)=true :=
  by decide +kernel

private theorem pair4_5_1041 : ledger1041.rawTestPair ranks1041 4 5=true :=
  by decide +kernel

private theorem pair4_6_1041 : ledger1041.rawTestPair ranks1041 4 6=true :=
  by decide +kernel

private theorem pair4_7_1041 : ledger1041.rawTestPair ranks1041 4 7=true :=
  by decide +kernel

private theorem pairs4_1041 : (List.finRange 8).all (ledger1041.rawTestPair ranks1041 4)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1041.rawTestPair ranks1041 4)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair4_5_1041 pair4_6_1041 pair4_7_1041

private theorem pairs5_1041 : (List.finRange 8).all (ledger1041.rawTestPair ranks1041 5)=true :=
  by decide +kernel

private theorem pairs6_1041 : (List.finRange 8).all (ledger1041.rawTestPair ranks1041 6)=true :=
  by decide +kernel

private theorem pairs7_1041 : (List.finRange 8).all (ledger1041.rawTestPair ranks1041 7)=true :=
  by decide +kernel

private theorem tail_0_1041 : ledger1041.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1041 : ledger1041.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1041 : ledger1041.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1041 : ledger1041.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1041 : ledger1041.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1041 : ledger1041.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1041 : ledger1041.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1041 : ledger1041.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1041 : ledger1041.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1041 : ledger1041.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1041 : ledger1041.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1041 : ledger1041.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1041 : ledger1041.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1041 : ledger1041.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1041 : ledger1041.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1041 : ledger1041.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1041 : ledger1041.searchHeader ranks1041=true :=
  ledger1041.header_of_parts ranks1041 checkedSlots1041
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1041.rawTestPair ranks1041 u)) pairs0_1041 pairs1_1041 pairs2_1041 pairs3_1041 pairs4_1041 pairs5_1041 pairs6_1041 pairs7_1041)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1041.tailWindow) tail_0_1041 tail_1_1041 tail_2_1041 tail_3_1041 tail_4_1041 tail_5_1041 tail_6_1041 tail_7_1041 tail_8_1041 tail_9_1041 tail_10_1041 tail_11_1041 tail_12_1041 tail_13_1041 tail_14_1041 tail_15_1041)

private def state1041_0000 : PriceSearch.SearchPosition := ⟨3,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,4),(3,0,3)],[2,4,6],1147920384⟩

private theorem verified1041_0000 : state1041_0000.Tested ledger1041 ranks1041 :=
  by decide +kernel

private def state1041_0001 : PriceSearch.SearchPosition := ⟨4,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,4)],[2,3,4,6],921206784⟩

private def saved1041_0001 : PriceSearch.Saved ledger1041 ranks1041 :=
  PriceSearch.Saved.insert state1041_0000 verified1041_0000 (
    PriceSearch.Saved.empty ledger1041 ranks1041)

private theorem verified1041_0001 : state1041_0001.Tested ledger1041 ranks1041 :=
  saved1041_0001.completes state1041_0001 (by decide +kernel)

private def state1041_0002 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,1,3)],[1,2,3,4,6],714743808⟩

private def saved1041_0002 : PriceSearch.Saved ledger1041 ranks1041 :=
  PriceSearch.Saved.insert state1041_0001 verified1041_0001 (
    PriceSearch.Saved.empty ledger1041 ranks1041)

private theorem verified1041_0002 : state1041_0002.Tested ledger1041 ranks1041 :=
  saved1041_0002.completes state1041_0002 (by decide +kernel)

private def state1041_0003 : PriceSearch.SearchPosition := ⟨5,11,[(7,0,1),(5,0,2),(0,1,10)],[1,2,3,4,6],652529664⟩

private theorem verified1041_0003 : state1041_0003.Tested ledger1041 ranks1041 :=
  by decide +kernel

private def state1041_0004 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,1,9)],[1,2,3,4,6],649273344⟩

private theorem verified1041_0004 : state1041_0004.Tested ledger1041 ranks1041 :=
  by decide +kernel

private def state1041_0005 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,1,8)],[1,2,3,4,6],646569984⟩

private theorem verified1041_0005 : state1041_0005.Tested ledger1041 ranks1041 :=
  by decide +kernel

private def state1041_0006 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,1,7)],[1,2,3,4,6],648044544⟩

private theorem verified1041_0006 : state1041_0006.Tested ledger1041 ranks1041 :=
  by decide +kernel

private def state1041_0007 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,0,2)],[0,1,2,3,4,6],488742912⟩

private def saved1041_0007 : PriceSearch.Saved ledger1041 ranks1041 :=
  PriceSearch.Saved.insert state1041_0002 verified1041_0002 (
    PriceSearch.Saved.insert state1041_0003 verified1041_0003 (
    PriceSearch.Saved.insert state1041_0004 verified1041_0004 (
    PriceSearch.Saved.insert state1041_0005 verified1041_0005 (
    PriceSearch.Saved.insert state1041_0006 verified1041_0006 (
    PriceSearch.Saved.empty ledger1041 ranks1041)))))

private theorem verified1041_0007 : state1041_0007.Tested ledger1041 ranks1041 :=
  saved1041_0007.completes state1041_0007 (by decide +kernel)

private def state1041_0008 : PriceSearch.SearchPosition := ⟨6,11,[(7,0,1),(5,0,10)],[0,1,2,3,4,6],435068928⟩

private theorem verified1041_0008 : state1041_0008.Tested ledger1041 ranks1041 :=
  by decide +kernel

private def state1041_0009 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,0,9)],[0,1,2,3,4,6],434761728⟩

private theorem verified1041_0009 : state1041_0009.Tested ledger1041 ranks1041 :=
  by decide +kernel

private def state1041_0010 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,0,3)],[0,1,2,3,4,6],437526528⟩

private theorem verified1041_0010 : state1041_0010.Tested ledger1041 ranks1041 :=
  by decide +kernel

private def state1041_0011 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,0,8)],[0,1,2,3,4,6],430829568⟩

private theorem verified1041_0011 : state1041_0011.Tested ledger1041 ranks1041 :=
  by decide +kernel

private def state1041_0012 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,0,4)],[0,1,2,3,4,6],437526528⟩

private theorem verified1041_0012 : state1041_0012.Tested ledger1041 ranks1041 :=
  by decide +kernel

private def state1041_0013 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,1)],[0,1,2,3,4,5,6],258957312⟩

private def saved1041_0013 : PriceSearch.Saved ledger1041 ranks1041 :=
  PriceSearch.Saved.insert state1041_0007 verified1041_0007 (
    PriceSearch.Saved.insert state1041_0008 verified1041_0008 (
    PriceSearch.Saved.insert state1041_0009 verified1041_0009 (
    PriceSearch.Saved.insert state1041_0010 verified1041_0010 (
    PriceSearch.Saved.insert state1041_0011 verified1041_0011 (
    PriceSearch.Saved.insert state1041_0012 verified1041_0012 (
    PriceSearch.Saved.empty ledger1041 ranks1041))))))

private theorem verified1041_0013 : state1041_0013.Tested ledger1041 ranks1041 :=
  saved1041_0013.completes state1041_0013 (by decide +kernel)

private def state1041_0014 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,3)],[0,1,2,3,4,5,6],199630848⟩

private theorem verified1041_0014 : state1041_0014.Tested ledger1041 ranks1041 :=
  by decide +kernel

private def state1041_0015 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,4)],[0,1,2,3,4,5,6],199630848⟩

private theorem verified1041_0015 : state1041_0015.Tested ledger1041 ranks1041 :=
  by decide +kernel

private def state1041_0016 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,8)],[0,1,2,3,4,5,6],197763072⟩

private theorem verified1041_0016 : state1041_0016.Tested ledger1041 ranks1041 :=
  by decide +kernel

private def state1041_0017 : PriceSearch.SearchPosition := ledger1041.rootPosition

private def saved1041_0017 : PriceSearch.Saved ledger1041 ranks1041 :=
  PriceSearch.Saved.insert state1041_0013 verified1041_0013 (
    PriceSearch.Saved.insert state1041_0014 verified1041_0014 (
    PriceSearch.Saved.insert state1041_0015 verified1041_0015 (
    PriceSearch.Saved.insert state1041_0016 verified1041_0016 (
    PriceSearch.Saved.empty ledger1041 ranks1041))))

private theorem verified1041_0017 : state1041_0017.Tested ledger1041 ranks1041 :=
  saved1041_0017.completes state1041_0017 (by decide +kernel)

theorem covered1041 : ledger1041.Certificate :=
  ledger1041.certificate_search ranks1041 checkedHeader1041 verified1041_0017

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1035 : ledger1035.sortedSlot ranks1035 0=true :=
  by decide +kernel

private theorem ordered_1_1035 : ledger1035.sortedSlot ranks1035 1=true :=
  by decide +kernel

private theorem ordered_2_1035 : ledger1035.sortedSlot ranks1035 2=true :=
  by decide +kernel

private theorem ordered_3_1035 : ledger1035.sortedSlot ranks1035 3=true :=
  by decide +kernel

private theorem ordered_4_1035 : ledger1035.sortedSlot ranks1035 4=true :=
  by decide +kernel

private theorem ordered_5_1035 : ledger1035.sortedSlot ranks1035 5=true :=
  by decide +kernel

private theorem ordered_6_1035 : ledger1035.sortedSlot ranks1035 6=true :=
  by decide +kernel

private theorem ordered_7_1035 : ledger1035.sortedSlot ranks1035 7=true :=
  by decide +kernel

private theorem names_0_1035 : ledger1035.coveredSlot ranks1035 0=true :=
  by decide +kernel

private theorem names_1_1035 : ledger1035.coveredSlot ranks1035 1=true :=
  by decide +kernel

private theorem names_2_1035 : ledger1035.coveredSlot ranks1035 2=true :=
  by decide +kernel

private theorem names_3_1035 : ledger1035.coveredSlot ranks1035 3=true :=
  by decide +kernel

private theorem names_4_1035 : ledger1035.coveredSlot ranks1035 4=true :=
  by decide +kernel

private theorem names_5_1035 : ledger1035.coveredSlot ranks1035 5=true :=
  by decide +kernel

private theorem names_6_1035 : ledger1035.coveredSlot ranks1035 6=true :=
  by decide +kernel

private theorem names_7_1035 : ledger1035.coveredSlot ranks1035 7=true :=
  by decide +kernel

private theorem checkedSlots1035 : ledger1035.slotChecks ranks1035=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1035.sortedSlot ranks1035 u && ledger1035.coveredSlot ranks1035 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1035,names_0_1035⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1035,names_1_1035⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1035,names_2_1035⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1035,names_3_1035⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1035,names_4_1035⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1035,names_5_1035⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1035,names_6_1035⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1035,names_7_1035⟩)

private theorem pair0_1_1035 : ledger1035.rawTestPair ranks1035 0 1=true :=
  by decide +kernel

private theorem pair0_2_1035 : ledger1035.rawTestPair ranks1035 0 2=true :=
  by decide +kernel

private theorem pair0_3_1035 : ledger1035.rawTestPair ranks1035 0 3=true :=
  by decide +kernel

private theorem pair0_4_1035 : ledger1035.rawTestPair ranks1035 0 4=true :=
  by decide +kernel

private theorem pair0_5_1035 : ledger1035.rawTestPair ranks1035 0 5=true :=
  by decide +kernel

private theorem pair0_6_1035 : ledger1035.rawTestPair ranks1035 0 6=true :=
  by decide +kernel

private theorem pair0_7_1035 : ledger1035.rawTestPair ranks1035 0 7=true :=
  by decide +kernel

private theorem pairs0_1035 : (List.finRange 8).all (ledger1035.rawTestPair ranks1035 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1035.rawTestPair ranks1035 0)
    (by decide +kernel) pair0_1_1035 pair0_2_1035 pair0_3_1035 pair0_4_1035 pair0_5_1035 pair0_6_1035 pair0_7_1035

private theorem pairs1_1035 : (List.finRange 8).all (ledger1035.rawTestPair ranks1035 1)=true :=
  by decide +kernel

private theorem pairs2_1035 : (List.finRange 8).all (ledger1035.rawTestPair ranks1035 2)=true :=
  by decide +kernel

private theorem pairs3_1035 : (List.finRange 8).all (ledger1035.rawTestPair ranks1035 3)=true :=
  by decide +kernel

private theorem pairs4_1035 : (List.finRange 8).all (ledger1035.rawTestPair ranks1035 4)=true :=
  by decide +kernel

private theorem pairs5_1035 : (List.finRange 8).all (ledger1035.rawTestPair ranks1035 5)=true :=
  by decide +kernel

private theorem pairs6_1035 : (List.finRange 8).all (ledger1035.rawTestPair ranks1035 6)=true :=
  by decide +kernel

private theorem pairs7_1035 : (List.finRange 8).all (ledger1035.rawTestPair ranks1035 7)=true :=
  by decide +kernel

private theorem tail_0_1035 : ledger1035.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1035 : ledger1035.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1035 : ledger1035.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1035 : ledger1035.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1035 : ledger1035.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1035 : ledger1035.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1035 : ledger1035.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1035 : ledger1035.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1035 : ledger1035.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1035 : ledger1035.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1035 : ledger1035.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1035 : ledger1035.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1035 : ledger1035.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1035 : ledger1035.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1035 : ledger1035.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1035 : ledger1035.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1035 : ledger1035.searchHeader ranks1035=true :=
  ledger1035.header_of_parts ranks1035 checkedSlots1035
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1035.rawTestPair ranks1035 u)) pairs0_1035 pairs1_1035 pairs2_1035 pairs3_1035 pairs4_1035 pairs5_1035 pairs6_1035 pairs7_1035)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1035.tailWindow) tail_0_1035 tail_1_1035 tail_2_1035 tail_3_1035 tail_4_1035 tail_5_1035 tail_6_1035 tail_7_1035 tail_8_1035 tail_9_1035 tail_10_1035 tail_11_1035 tail_12_1035 tail_13_1035 tail_14_1035 tail_15_1035)

private def state1035_0000 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(5,0,4),(7,0,3),(4,1,3)],[0,2,6],1147920384⟩

private theorem verified1035_0000 : state1035_0000.Tested ledger1035 ranks1035 :=
  by decide +kernel

private def state1035_0001 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(5,0,4),(7,0,3)],[0,2,4,6],925753344⟩

private def saved1035_0001 : PriceSearch.Saved ledger1035 ranks1035 :=
  PriceSearch.Saved.insert state1035_0000 verified1035_0000 (
    PriceSearch.Saved.empty ledger1035 ranks1035)

private theorem verified1035_0001 : state1035_0001.Tested ledger1035 ranks1035 :=
  saved1035_0001.completes state1035_0001 (by decide +kernel)

private def state1035_0002 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(5,0,4),(7,0,10)],[0,2,4,6],870211584⟩

private theorem verified1035_0002 : state1035_0002.Tested ledger1035 ranks1035 :=
  by decide +kernel

private def state1035_0003 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,0,4)],[0,2,4,6,7],714743808⟩

private def saved1035_0003 : PriceSearch.Saved ledger1035 ranks1035 :=
  PriceSearch.Saved.insert state1035_0001 verified1035_0001 (
    PriceSearch.Saved.insert state1035_0002 verified1035_0002 (
    PriceSearch.Saved.empty ledger1035 ranks1035))

private theorem verified1035_0003 : state1035_0003.Tested ledger1035 ranks1035 :=
  saved1035_0003.completes state1035_0003 (by decide +kernel)

private def state1035_0004 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(5,0,10)],[0,2,4,6,7],652529664⟩

private theorem verified1035_0004 : state1035_0004.Tested ledger1035 ranks1035 :=
  by decide +kernel

private def state1035_0005 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,0,9)],[0,2,4,6,7],649273344⟩

private theorem verified1035_0005 : state1035_0005.Tested ledger1035 ranks1035 :=
  by decide +kernel

private def state1035_0006 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,0,8)],[0,2,4,6,7],646569984⟩

private theorem verified1035_0006 : state1035_0006.Tested ledger1035 ranks1035 :=
  by decide +kernel

private def state1035_0007 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,0,6)],[0,2,4,6,7],647184384⟩

private theorem verified1035_0007 : state1035_0007.Tested ledger1035 ranks1035 :=
  by decide +kernel

private def state1035_0008 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],488742912⟩

private def saved1035_0008 : PriceSearch.Saved ledger1035 ranks1035 :=
  PriceSearch.Saved.insert state1035_0003 verified1035_0003 (
    PriceSearch.Saved.insert state1035_0004 verified1035_0004 (
    PriceSearch.Saved.insert state1035_0005 verified1035_0005 (
    PriceSearch.Saved.insert state1035_0006 verified1035_0006 (
    PriceSearch.Saved.insert state1035_0007 verified1035_0007 (
    PriceSearch.Saved.empty ledger1035 ranks1035)))))

private theorem verified1035_0008 : state1035_0008.Tested ledger1035 ranks1035 :=
  saved1035_0008.completes state1035_0008 (by decide +kernel)

private def state1035_0009 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,10)],[0,2,4,5,6,7],435068928⟩

private theorem verified1035_0009 : state1035_0009.Tested ledger1035 ranks1035 :=
  by decide +kernel

private def state1035_0010 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],437305344⟩

private theorem verified1035_0010 : state1035_0010.Tested ledger1035 ranks1035 :=
  by decide +kernel

private def state1035_0011 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],433373184⟩

private theorem verified1035_0011 : state1035_0011.Tested ledger1035 ranks1035 :=
  by decide +kernel

private def state1035_0012 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],437526528⟩

private theorem verified1035_0012 : state1035_0012.Tested ledger1035 ranks1035 :=
  by decide +kernel

private def state1035_0013 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],428679168⟩

private theorem verified1035_0013 : state1035_0013.Tested ledger1035 ranks1035 :=
  by decide +kernel

private def state1035_0014 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],258957312⟩

private def saved1035_0014 : PriceSearch.Saved ledger1035 ranks1035 :=
  PriceSearch.Saved.insert state1035_0008 verified1035_0008 (
    PriceSearch.Saved.insert state1035_0009 verified1035_0009 (
    PriceSearch.Saved.insert state1035_0010 verified1035_0010 (
    PriceSearch.Saved.insert state1035_0011 verified1035_0011 (
    PriceSearch.Saved.insert state1035_0012 verified1035_0012 (
    PriceSearch.Saved.insert state1035_0013 verified1035_0013 (
    PriceSearch.Saved.empty ledger1035 ranks1035))))))

private theorem verified1035_0014 : state1035_0014.Tested ledger1035 ranks1035 :=
  saved1035_0014.completes state1035_0014 (by decide +kernel)

private def state1035_0015 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,3)],[0,1,2,4,5,6,7],199630848⟩

private theorem verified1035_0015 : state1035_0015.Tested ledger1035 ranks1035 :=
  by decide +kernel

private def state1035_0016 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,4)],[0,1,2,4,5,6,7],199630848⟩

private theorem verified1035_0016 : state1035_0016.Tested ledger1035 ranks1035 :=
  by decide +kernel

private def state1035_0017 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,8)],[0,1,2,4,5,6,7],197763072⟩

private theorem verified1035_0017 : state1035_0017.Tested ledger1035 ranks1035 :=
  by decide +kernel

private def state1035_0018 : PriceSearch.SearchPosition := ledger1035.rootPosition

private def saved1035_0018 : PriceSearch.Saved ledger1035 ranks1035 :=
  PriceSearch.Saved.insert state1035_0014 verified1035_0014 (
    PriceSearch.Saved.insert state1035_0015 verified1035_0015 (
    PriceSearch.Saved.insert state1035_0016 verified1035_0016 (
    PriceSearch.Saved.insert state1035_0017 verified1035_0017 (
    PriceSearch.Saved.empty ledger1035 ranks1035))))

private theorem verified1035_0018 : state1035_0018.Tested ledger1035 ranks1035 :=
  saved1035_0018.completes state1035_0018 (by decide +kernel)

theorem covered1035 : ledger1035.Certificate :=
  ledger1035.certificate_search ranks1035 checkedHeader1035 verified1035_0018

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1030 : ledger1030.sortedSlot ranks1030 0=true :=
  by decide +kernel

private theorem ordered_1_1030 : ledger1030.sortedSlot ranks1030 1=true :=
  by decide +kernel

private theorem ordered_2_1030 : ledger1030.sortedSlot ranks1030 2=true :=
  by decide +kernel

private theorem ordered_3_1030 : ledger1030.sortedSlot ranks1030 3=true :=
  by decide +kernel

private theorem ordered_4_1030 : ledger1030.sortedSlot ranks1030 4=true :=
  by decide +kernel

private theorem ordered_5_1030 : ledger1030.sortedSlot ranks1030 5=true :=
  by decide +kernel

private theorem ordered_6_1030 : ledger1030.sortedSlot ranks1030 6=true :=
  by decide +kernel

private theorem ordered_7_1030 : ledger1030.sortedSlot ranks1030 7=true :=
  by decide +kernel

private theorem names_0_1030 : ledger1030.coveredSlot ranks1030 0=true :=
  by decide +kernel

private theorem names_1_1030 : ledger1030.coveredSlot ranks1030 1=true :=
  by decide +kernel

private theorem names_2_1030 : ledger1030.coveredSlot ranks1030 2=true :=
  by decide +kernel

private theorem names_3_1030 : ledger1030.coveredSlot ranks1030 3=true :=
  by decide +kernel

private theorem names_4_1030 : ledger1030.coveredSlot ranks1030 4=true :=
  by decide +kernel

private theorem names_5_1030 : ledger1030.coveredSlot ranks1030 5=true :=
  by decide +kernel

private theorem names_6_1030 : ledger1030.coveredSlot ranks1030 6=true :=
  by decide +kernel

private theorem names_7_1030 : ledger1030.coveredSlot ranks1030 7=true :=
  by decide +kernel

private theorem checkedSlots1030 : ledger1030.slotChecks ranks1030=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1030.sortedSlot ranks1030 u && ledger1030.coveredSlot ranks1030 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1030,names_0_1030⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1030,names_1_1030⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1030,names_2_1030⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1030,names_3_1030⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1030,names_4_1030⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1030,names_5_1030⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1030,names_6_1030⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1030,names_7_1030⟩)

theorem covered1030 : ledger1030.Certificate :=
  ledger1030.certificate_fixed ranks1030 checkedSlots1030 (by decide +kernel)

private theorem ordered_0_1038 : ledger1038.sortedSlot ranks1038 0=true :=
  by decide +kernel

private theorem ordered_1_1038 : ledger1038.sortedSlot ranks1038 1=true :=
  by decide +kernel

private theorem ordered_2_1038 : ledger1038.sortedSlot ranks1038 2=true :=
  by decide +kernel

private theorem ordered_3_1038 : ledger1038.sortedSlot ranks1038 3=true :=
  by decide +kernel

private theorem ordered_4_1038 : ledger1038.sortedSlot ranks1038 4=true :=
  by decide +kernel

private theorem ordered_5_1038 : ledger1038.sortedSlot ranks1038 5=true :=
  by decide +kernel

private theorem ordered_6_1038 : ledger1038.sortedSlot ranks1038 6=true :=
  by decide +kernel

private theorem ordered_7_1038 : ledger1038.sortedSlot ranks1038 7=true :=
  by decide +kernel

private theorem names_0_1038 : ledger1038.coveredSlot ranks1038 0=true :=
  by decide +kernel

private theorem names_1_1038 : ledger1038.coveredSlot ranks1038 1=true :=
  by decide +kernel

private theorem names_2_1038 : ledger1038.coveredSlot ranks1038 2=true :=
  by decide +kernel

private theorem names_3_1038 : ledger1038.coveredSlot ranks1038 3=true :=
  by decide +kernel

private theorem names_4_1038 : ledger1038.coveredSlot ranks1038 4=true :=
  by decide +kernel

private theorem names_5_1038 : ledger1038.coveredSlot ranks1038 5=true :=
  by decide +kernel

private theorem names_6_1038 : ledger1038.coveredSlot ranks1038 6=true :=
  by decide +kernel

private theorem names_7_1038 : ledger1038.coveredSlot ranks1038 7=true :=
  by decide +kernel

private theorem checkedSlots1038 : ledger1038.slotChecks ranks1038=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1038.sortedSlot ranks1038 u && ledger1038.coveredSlot ranks1038 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1038,names_0_1038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1038,names_1_1038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1038,names_2_1038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1038,names_3_1038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1038,names_4_1038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1038,names_5_1038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1038,names_6_1038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1038,names_7_1038⟩)

theorem covered1038 : ledger1038.Certificate :=
  ledger1038.certificate_fixed ranks1038 checkedSlots1038 (by decide +kernel)

private theorem ordered_0_1036 : ledger1036.sortedSlot ranks1036 0=true :=
  by decide +kernel

private theorem ordered_1_1036 : ledger1036.sortedSlot ranks1036 1=true :=
  by decide +kernel

private theorem ordered_2_1036 : ledger1036.sortedSlot ranks1036 2=true :=
  by decide +kernel

private theorem ordered_3_1036 : ledger1036.sortedSlot ranks1036 3=true :=
  by decide +kernel

private theorem ordered_4_1036 : ledger1036.sortedSlot ranks1036 4=true :=
  by decide +kernel

private theorem ordered_5_1036 : ledger1036.sortedSlot ranks1036 5=true :=
  by decide +kernel

private theorem ordered_6_1036 : ledger1036.sortedSlot ranks1036 6=true :=
  by decide +kernel

private theorem ordered_7_1036 : ledger1036.sortedSlot ranks1036 7=true :=
  by decide +kernel

private theorem names_0_1036 : ledger1036.coveredSlot ranks1036 0=true :=
  by decide +kernel

private theorem names_1_1036 : ledger1036.coveredSlot ranks1036 1=true :=
  by decide +kernel

private theorem names_2_1036 : ledger1036.coveredSlot ranks1036 2=true :=
  by decide +kernel

private theorem names_3_1036 : ledger1036.coveredSlot ranks1036 3=true :=
  by decide +kernel

private theorem names_4_1036 : ledger1036.coveredSlot ranks1036 4=true :=
  by decide +kernel

private theorem names_5_1036 : ledger1036.coveredSlot ranks1036 5=true :=
  by decide +kernel

private theorem names_6_1036 : ledger1036.coveredSlot ranks1036 6=true :=
  by decide +kernel

private theorem names_7_1036 : ledger1036.coveredSlot ranks1036 7=true :=
  by decide +kernel

private theorem checkedSlots1036 : ledger1036.slotChecks ranks1036=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1036.sortedSlot ranks1036 u && ledger1036.coveredSlot ranks1036 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1036,names_0_1036⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1036,names_1_1036⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1036,names_2_1036⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1036,names_3_1036⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1036,names_4_1036⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1036,names_5_1036⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1036,names_6_1036⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1036,names_7_1036⟩)

theorem covered1036 : ledger1036.Certificate :=
  ledger1036.certificate_fixed ranks1036 checkedSlots1036 (by decide +kernel)

private theorem ordered_0_1028 : ledger1028.sortedSlot ranks1028 0=true :=
  by decide +kernel

private theorem ordered_1_1028 : ledger1028.sortedSlot ranks1028 1=true :=
  by decide +kernel

private theorem ordered_2_1028 : ledger1028.sortedSlot ranks1028 2=true :=
  by decide +kernel

private theorem ordered_3_1028 : ledger1028.sortedSlot ranks1028 3=true :=
  by decide +kernel

private theorem ordered_4_1028 : ledger1028.sortedSlot ranks1028 4=true :=
  by decide +kernel

private theorem ordered_5_1028 : ledger1028.sortedSlot ranks1028 5=true :=
  by decide +kernel

private theorem ordered_6_1028 : ledger1028.sortedSlot ranks1028 6=true :=
  by decide +kernel

private theorem ordered_7_1028 : ledger1028.sortedSlot ranks1028 7=true :=
  by decide +kernel

private theorem names_0_1028 : ledger1028.coveredSlot ranks1028 0=true :=
  by decide +kernel

private theorem names_1_1028 : ledger1028.coveredSlot ranks1028 1=true :=
  by decide +kernel

private theorem names_2_1028 : ledger1028.coveredSlot ranks1028 2=true :=
  by decide +kernel

private theorem names_3_1028 : ledger1028.coveredSlot ranks1028 3=true :=
  by decide +kernel

private theorem names_4_1028 : ledger1028.coveredSlot ranks1028 4=true :=
  by decide +kernel

private theorem names_5_1028 : ledger1028.coveredSlot ranks1028 5=true :=
  by decide +kernel

private theorem names_6_1028 : ledger1028.coveredSlot ranks1028 6=true :=
  by decide +kernel

private theorem names_7_1028 : ledger1028.coveredSlot ranks1028 7=true :=
  by decide +kernel

private theorem checkedSlots1028 : ledger1028.slotChecks ranks1028=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1028.sortedSlot ranks1028 u && ledger1028.coveredSlot ranks1028 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1028,names_0_1028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1028,names_1_1028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1028,names_2_1028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1028,names_3_1028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1028,names_4_1028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1028,names_5_1028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1028,names_6_1028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1028,names_7_1028⟩)

theorem covered1028 : ledger1028.Certificate :=
  ledger1028.certificate_fixed ranks1028 checkedSlots1028 (by decide +kernel)

private theorem ordered_0_1022 : ledger1022.sortedSlot ranks1022 0=true :=
  by decide +kernel

private theorem ordered_1_1022 : ledger1022.sortedSlot ranks1022 1=true :=
  by decide +kernel

private theorem ordered_2_1022 : ledger1022.sortedSlot ranks1022 2=true :=
  by decide +kernel

private theorem ordered_3_1022 : ledger1022.sortedSlot ranks1022 3=true :=
  by decide +kernel

private theorem ordered_4_1022 : ledger1022.sortedSlot ranks1022 4=true :=
  by decide +kernel

private theorem ordered_5_1022 : ledger1022.sortedSlot ranks1022 5=true :=
  by decide +kernel

private theorem ordered_6_1022 : ledger1022.sortedSlot ranks1022 6=true :=
  by decide +kernel

private theorem ordered_7_1022 : ledger1022.sortedSlot ranks1022 7=true :=
  by decide +kernel

private theorem names_0_1022 : ledger1022.coveredSlot ranks1022 0=true :=
  by decide +kernel

private theorem names_1_1022 : ledger1022.coveredSlot ranks1022 1=true :=
  by decide +kernel

private theorem names_2_1022 : ledger1022.coveredSlot ranks1022 2=true :=
  by decide +kernel

private theorem names_3_1022 : ledger1022.coveredSlot ranks1022 3=true :=
  by decide +kernel

private theorem names_4_1022 : ledger1022.coveredSlot ranks1022 4=true :=
  by decide +kernel

private theorem names_5_1022 : ledger1022.coveredSlot ranks1022 5=true :=
  by decide +kernel

private theorem names_6_1022 : ledger1022.coveredSlot ranks1022 6=true :=
  by decide +kernel

private theorem names_7_1022 : ledger1022.coveredSlot ranks1022 7=true :=
  by decide +kernel

private theorem checkedSlots1022 : ledger1022.slotChecks ranks1022=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1022.sortedSlot ranks1022 u && ledger1022.coveredSlot ranks1022 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1022,names_0_1022⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1022,names_1_1022⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1022,names_2_1022⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1022,names_3_1022⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1022,names_4_1022⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1022,names_5_1022⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1022,names_6_1022⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1022,names_7_1022⟩)

theorem covered1022 : ledger1022.Certificate :=
  ledger1022.certificate_fixed ranks1022 checkedSlots1022 (by decide +kernel)

private theorem ordered_0_1024 : ledger1024.sortedSlot ranks1024 0=true :=
  by decide +kernel

private theorem ordered_1_1024 : ledger1024.sortedSlot ranks1024 1=true :=
  by decide +kernel

private theorem ordered_2_1024 : ledger1024.sortedSlot ranks1024 2=true :=
  by decide +kernel

private theorem ordered_3_1024 : ledger1024.sortedSlot ranks1024 3=true :=
  by decide +kernel

private theorem ordered_4_1024 : ledger1024.sortedSlot ranks1024 4=true :=
  by decide +kernel

private theorem ordered_5_1024 : ledger1024.sortedSlot ranks1024 5=true :=
  by decide +kernel

private theorem ordered_6_1024 : ledger1024.sortedSlot ranks1024 6=true :=
  by decide +kernel

private theorem ordered_7_1024 : ledger1024.sortedSlot ranks1024 7=true :=
  by decide +kernel

private theorem names_0_1024 : ledger1024.coveredSlot ranks1024 0=true :=
  by decide +kernel

private theorem names_1_1024 : ledger1024.coveredSlot ranks1024 1=true :=
  by decide +kernel

private theorem names_2_1024 : ledger1024.coveredSlot ranks1024 2=true :=
  by decide +kernel

private theorem names_3_1024 : ledger1024.coveredSlot ranks1024 3=true :=
  by decide +kernel

private theorem names_4_1024 : ledger1024.coveredSlot ranks1024 4=true :=
  by decide +kernel

private theorem names_5_1024 : ledger1024.coveredSlot ranks1024 5=true :=
  by decide +kernel

private theorem names_6_1024 : ledger1024.coveredSlot ranks1024 6=true :=
  by decide +kernel

private theorem names_7_1024 : ledger1024.coveredSlot ranks1024 7=true :=
  by decide +kernel

private theorem checkedSlots1024 : ledger1024.slotChecks ranks1024=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1024.sortedSlot ranks1024 u && ledger1024.coveredSlot ranks1024 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1024,names_0_1024⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1024,names_1_1024⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1024,names_2_1024⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1024,names_3_1024⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1024,names_4_1024⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1024,names_5_1024⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1024,names_6_1024⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1024,names_7_1024⟩)

theorem covered1024 : ledger1024.Certificate :=
  ledger1024.certificate_fixed ranks1024 checkedSlots1024 (by decide +kernel)

private theorem ordered_0_1025 : ledger1025.sortedSlot ranks1025 0=true :=
  by decide +kernel

private theorem ordered_1_1025 : ledger1025.sortedSlot ranks1025 1=true :=
  by decide +kernel

private theorem ordered_2_1025 : ledger1025.sortedSlot ranks1025 2=true :=
  by decide +kernel

private theorem ordered_3_1025 : ledger1025.sortedSlot ranks1025 3=true :=
  by decide +kernel

private theorem ordered_4_1025 : ledger1025.sortedSlot ranks1025 4=true :=
  by decide +kernel

private theorem ordered_5_1025 : ledger1025.sortedSlot ranks1025 5=true :=
  by decide +kernel

private theorem ordered_6_1025 : ledger1025.sortedSlot ranks1025 6=true :=
  by decide +kernel

private theorem ordered_7_1025 : ledger1025.sortedSlot ranks1025 7=true :=
  by decide +kernel

private theorem names_0_1025 : ledger1025.coveredSlot ranks1025 0=true :=
  by decide +kernel

private theorem names_1_1025 : ledger1025.coveredSlot ranks1025 1=true :=
  by decide +kernel

private theorem names_2_1025 : ledger1025.coveredSlot ranks1025 2=true :=
  by decide +kernel

private theorem names_3_1025 : ledger1025.coveredSlot ranks1025 3=true :=
  by decide +kernel

private theorem names_4_1025 : ledger1025.coveredSlot ranks1025 4=true :=
  by decide +kernel

private theorem names_5_1025 : ledger1025.coveredSlot ranks1025 5=true :=
  by decide +kernel

private theorem names_6_1025 : ledger1025.coveredSlot ranks1025 6=true :=
  by decide +kernel

private theorem names_7_1025 : ledger1025.coveredSlot ranks1025 7=true :=
  by decide +kernel

private theorem checkedSlots1025 : ledger1025.slotChecks ranks1025=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1025.sortedSlot ranks1025 u && ledger1025.coveredSlot ranks1025 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1025,names_0_1025⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1025,names_1_1025⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1025,names_2_1025⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1025,names_3_1025⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1025,names_4_1025⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1025,names_5_1025⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1025,names_6_1025⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1025,names_7_1025⟩)

theorem covered1025 : ledger1025.Certificate :=
  ledger1025.certificate_fixed ranks1025 checkedSlots1025 (by decide +kernel)

private theorem ordered_0_1033 : ledger1033.sortedSlot ranks1033 0=true :=
  by decide +kernel

private theorem ordered_1_1033 : ledger1033.sortedSlot ranks1033 1=true :=
  by decide +kernel

private theorem ordered_2_1033 : ledger1033.sortedSlot ranks1033 2=true :=
  by decide +kernel

private theorem ordered_3_1033 : ledger1033.sortedSlot ranks1033 3=true :=
  by decide +kernel

private theorem ordered_4_1033 : ledger1033.sortedSlot ranks1033 4=true :=
  by decide +kernel

private theorem ordered_5_1033 : ledger1033.sortedSlot ranks1033 5=true :=
  by decide +kernel

private theorem ordered_6_1033 : ledger1033.sortedSlot ranks1033 6=true :=
  by decide +kernel

private theorem ordered_7_1033 : ledger1033.sortedSlot ranks1033 7=true :=
  by decide +kernel

private theorem names_0_1033 : ledger1033.coveredSlot ranks1033 0=true :=
  by decide +kernel

private theorem names_1_1033 : ledger1033.coveredSlot ranks1033 1=true :=
  by decide +kernel

private theorem names_2_1033 : ledger1033.coveredSlot ranks1033 2=true :=
  by decide +kernel

private theorem names_3_1033 : ledger1033.coveredSlot ranks1033 3=true :=
  by decide +kernel

private theorem names_4_1033 : ledger1033.coveredSlot ranks1033 4=true :=
  by decide +kernel

private theorem names_5_1033 : ledger1033.coveredSlot ranks1033 5=true :=
  by decide +kernel

private theorem names_6_1033 : ledger1033.coveredSlot ranks1033 6=true :=
  by decide +kernel

private theorem names_7_1033 : ledger1033.coveredSlot ranks1033 7=true :=
  by decide +kernel

private theorem checkedSlots1033 : ledger1033.slotChecks ranks1033=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1033.sortedSlot ranks1033 u && ledger1033.coveredSlot ranks1033 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1033,names_0_1033⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1033,names_1_1033⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1033,names_2_1033⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1033,names_3_1033⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1033,names_4_1033⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1033,names_5_1033⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1033,names_6_1033⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1033,names_7_1033⟩)

theorem covered1033 : ledger1033.Certificate :=
  ledger1033.certificate_fixed ranks1033 checkedSlots1033 (by decide +kernel)

private theorem ordered_0_1031 : ledger1031.sortedSlot ranks1031 0=true :=
  by decide +kernel

private theorem ordered_1_1031 : ledger1031.sortedSlot ranks1031 1=true :=
  by decide +kernel

private theorem ordered_2_1031 : ledger1031.sortedSlot ranks1031 2=true :=
  by decide +kernel

private theorem ordered_3_1031 : ledger1031.sortedSlot ranks1031 3=true :=
  by decide +kernel

private theorem ordered_4_1031 : ledger1031.sortedSlot ranks1031 4=true :=
  by decide +kernel

private theorem ordered_5_1031 : ledger1031.sortedSlot ranks1031 5=true :=
  by decide +kernel

private theorem ordered_6_1031 : ledger1031.sortedSlot ranks1031 6=true :=
  by decide +kernel

private theorem ordered_7_1031 : ledger1031.sortedSlot ranks1031 7=true :=
  by decide +kernel

private theorem names_0_1031 : ledger1031.coveredSlot ranks1031 0=true :=
  by decide +kernel

private theorem names_1_1031 : ledger1031.coveredSlot ranks1031 1=true :=
  by decide +kernel

private theorem names_2_1031 : ledger1031.coveredSlot ranks1031 2=true :=
  by decide +kernel

private theorem names_3_1031 : ledger1031.coveredSlot ranks1031 3=true :=
  by decide +kernel

private theorem names_4_1031 : ledger1031.coveredSlot ranks1031 4=true :=
  by decide +kernel

private theorem names_5_1031 : ledger1031.coveredSlot ranks1031 5=true :=
  by decide +kernel

private theorem names_6_1031 : ledger1031.coveredSlot ranks1031 6=true :=
  by decide +kernel

private theorem names_7_1031 : ledger1031.coveredSlot ranks1031 7=true :=
  by decide +kernel

private theorem checkedSlots1031 : ledger1031.slotChecks ranks1031=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1031.sortedSlot ranks1031 u && ledger1031.coveredSlot ranks1031 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1031,names_0_1031⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1031,names_1_1031⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1031,names_2_1031⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1031,names_3_1031⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1031,names_4_1031⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1031,names_5_1031⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1031,names_6_1031⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1031,names_7_1031⟩)

theorem covered1031 : ledger1031.Certificate :=
  ledger1031.certificate_fixed ranks1031 checkedSlots1031 (by decide +kernel)

private theorem ordered_0_1039 : ledger1039.sortedSlot ranks1039 0=true :=
  by decide +kernel

private theorem ordered_1_1039 : ledger1039.sortedSlot ranks1039 1=true :=
  by decide +kernel

private theorem ordered_2_1039 : ledger1039.sortedSlot ranks1039 2=true :=
  by decide +kernel

private theorem ordered_3_1039 : ledger1039.sortedSlot ranks1039 3=true :=
  by decide +kernel

private theorem ordered_4_1039 : ledger1039.sortedSlot ranks1039 4=true :=
  by decide +kernel

private theorem ordered_5_1039 : ledger1039.sortedSlot ranks1039 5=true :=
  by decide +kernel

private theorem ordered_6_1039 : ledger1039.sortedSlot ranks1039 6=true :=
  by decide +kernel

private theorem ordered_7_1039 : ledger1039.sortedSlot ranks1039 7=true :=
  by decide +kernel

private theorem names_0_1039 : ledger1039.coveredSlot ranks1039 0=true :=
  by decide +kernel

private theorem names_1_1039 : ledger1039.coveredSlot ranks1039 1=true :=
  by decide +kernel

private theorem names_2_1039 : ledger1039.coveredSlot ranks1039 2=true :=
  by decide +kernel

private theorem names_3_1039 : ledger1039.coveredSlot ranks1039 3=true :=
  by decide +kernel

private theorem names_4_1039 : ledger1039.coveredSlot ranks1039 4=true :=
  by decide +kernel

private theorem names_5_1039 : ledger1039.coveredSlot ranks1039 5=true :=
  by decide +kernel

private theorem names_6_1039 : ledger1039.coveredSlot ranks1039 6=true :=
  by decide +kernel

private theorem names_7_1039 : ledger1039.coveredSlot ranks1039 7=true :=
  by decide +kernel

private theorem checkedSlots1039 : ledger1039.slotChecks ranks1039=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1039.sortedSlot ranks1039 u && ledger1039.coveredSlot ranks1039 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1039,names_0_1039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1039,names_1_1039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1039,names_2_1039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1039,names_3_1039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1039,names_4_1039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1039,names_5_1039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1039,names_6_1039⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1039,names_7_1039⟩)

theorem covered1039 : ledger1039.Certificate :=
  ledger1039.certificate_fixed ranks1039 checkedSlots1039 (by decide +kernel)

private theorem ordered_0_1023 : ledger1023.sortedSlot ranks1023 0=true :=
  by decide +kernel

private theorem ordered_1_1023 : ledger1023.sortedSlot ranks1023 1=true :=
  by decide +kernel

private theorem ordered_2_1023 : ledger1023.sortedSlot ranks1023 2=true :=
  by decide +kernel

private theorem ordered_3_1023 : ledger1023.sortedSlot ranks1023 3=true :=
  by decide +kernel

private theorem ordered_4_1023 : ledger1023.sortedSlot ranks1023 4=true :=
  by decide +kernel

private theorem ordered_5_1023 : ledger1023.sortedSlot ranks1023 5=true :=
  by decide +kernel

private theorem ordered_6_1023 : ledger1023.sortedSlot ranks1023 6=true :=
  by decide +kernel

private theorem ordered_7_1023 : ledger1023.sortedSlot ranks1023 7=true :=
  by decide +kernel

private theorem names_0_1023 : ledger1023.coveredSlot ranks1023 0=true :=
  by decide +kernel

private theorem names_1_1023 : ledger1023.coveredSlot ranks1023 1=true :=
  by decide +kernel

private theorem names_2_1023 : ledger1023.coveredSlot ranks1023 2=true :=
  by decide +kernel

private theorem names_3_1023 : ledger1023.coveredSlot ranks1023 3=true :=
  by decide +kernel

private theorem names_4_1023 : ledger1023.coveredSlot ranks1023 4=true :=
  by decide +kernel

private theorem names_5_1023 : ledger1023.coveredSlot ranks1023 5=true :=
  by decide +kernel

private theorem names_6_1023 : ledger1023.coveredSlot ranks1023 6=true :=
  by decide +kernel

private theorem names_7_1023 : ledger1023.coveredSlot ranks1023 7=true :=
  by decide +kernel

private theorem checkedSlots1023 : ledger1023.slotChecks ranks1023=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1023.sortedSlot ranks1023 u && ledger1023.coveredSlot ranks1023 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1023,names_0_1023⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1023,names_1_1023⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1023,names_2_1023⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1023,names_3_1023⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1023,names_4_1023⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1023,names_5_1023⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1023,names_6_1023⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1023,names_7_1023⟩)

theorem covered1023 : ledger1023.Certificate :=
  ledger1023.certificate_fixed ranks1023 checkedSlots1023 (by decide +kernel)

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1314 : ledger1314.sortedSlot ranks1314 0=true :=
  by decide +kernel

private theorem ordered_1_1314 : ledger1314.sortedSlot ranks1314 1=true :=
  by decide +kernel

private theorem ordered_2_1314 : ledger1314.sortedSlot ranks1314 2=true :=
  by decide +kernel

private theorem ordered_3_1314 : ledger1314.sortedSlot ranks1314 3=true :=
  by decide +kernel

private theorem ordered_4_1314 : ledger1314.sortedSlot ranks1314 4=true :=
  by decide +kernel

private theorem ordered_5_1314 : ledger1314.sortedSlot ranks1314 5=true :=
  by decide +kernel

private theorem ordered_6_1314 : ledger1314.sortedSlot ranks1314 6=true :=
  by decide +kernel

private theorem ordered_7_1314 : ledger1314.sortedSlot ranks1314 7=true :=
  by decide +kernel

private theorem names_0_1314 : ledger1314.coveredSlot ranks1314 0=true :=
  by decide +kernel

private theorem names_1_1314 : ledger1314.coveredSlot ranks1314 1=true :=
  by decide +kernel

private theorem names_2_1314 : ledger1314.coveredSlot ranks1314 2=true :=
  by decide +kernel

private theorem names_3_1314 : ledger1314.coveredSlot ranks1314 3=true :=
  by decide +kernel

private theorem names_4_1314 : ledger1314.coveredSlot ranks1314 4=true :=
  by decide +kernel

private theorem names_5_1314 : ledger1314.coveredSlot ranks1314 5=true :=
  by decide +kernel

private theorem names_6_1314 : ledger1314.coveredSlot ranks1314 6=true :=
  by decide +kernel

private theorem names_7_1314 : ledger1314.coveredSlot ranks1314 7=true :=
  by decide +kernel

private theorem checkedSlots1314 : ledger1314.slotChecks ranks1314=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1314.sortedSlot ranks1314 u && ledger1314.coveredSlot ranks1314 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1314,names_0_1314⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1314,names_1_1314⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1314,names_2_1314⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1314,names_3_1314⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1314,names_4_1314⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1314,names_5_1314⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1314,names_6_1314⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1314,names_7_1314⟩)

private theorem pair0_2_1314 : ledger1314.rawTestPair ranks1314 0 2=true :=
  by decide +kernel

private theorem pair0_3_1314 : ledger1314.rawTestPair ranks1314 0 3=true :=
  by decide +kernel

private theorem pair0_4_1314 : ledger1314.rawTestPair ranks1314 0 4=true :=
  by decide +kernel

private theorem pair0_5_1314 : ledger1314.rawTestPair ranks1314 0 5=true :=
  by decide +kernel

private theorem pair0_6_1314 : ledger1314.rawTestPair ranks1314 0 6=true :=
  by decide +kernel

private theorem pair0_7_1314 : ledger1314.rawTestPair ranks1314 0 7=true :=
  by decide +kernel

private theorem pairs0_1314 : (List.finRange 8).all (ledger1314.rawTestPair ranks1314 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1314.rawTestPair ranks1314 0)
    (by decide +kernel) (by decide +kernel) pair0_2_1314 pair0_3_1314 pair0_4_1314 pair0_5_1314 pair0_6_1314 pair0_7_1314

private theorem pairs1_1314 : (List.finRange 8).all (ledger1314.rawTestPair ranks1314 1)=true :=
  by decide +kernel

private theorem pairs2_1314 : (List.finRange 8).all (ledger1314.rawTestPair ranks1314 2)=true :=
  by decide +kernel

private theorem pairs3_1314 : (List.finRange 8).all (ledger1314.rawTestPair ranks1314 3)=true :=
  by decide +kernel

private theorem pairs4_1314 : (List.finRange 8).all (ledger1314.rawTestPair ranks1314 4)=true :=
  by decide +kernel

private theorem pairs5_1314 : (List.finRange 8).all (ledger1314.rawTestPair ranks1314 5)=true :=
  by decide +kernel

private theorem pairs6_1314 : (List.finRange 8).all (ledger1314.rawTestPair ranks1314 6)=true :=
  by decide +kernel

private theorem pairs7_1314 : (List.finRange 8).all (ledger1314.rawTestPair ranks1314 7)=true :=
  by decide +kernel

private theorem tail_0_1314 : ledger1314.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1314 : ledger1314.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1314 : ledger1314.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1314 : ledger1314.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1314 : ledger1314.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1314 : ledger1314.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1314 : ledger1314.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1314 : ledger1314.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1314 : ledger1314.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1314 : ledger1314.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1314 : ledger1314.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1314 : ledger1314.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1314 : ledger1314.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1314 : ledger1314.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1314 : ledger1314.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1314 : ledger1314.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1314 : ledger1314.searchHeader ranks1314=true :=
  ledger1314.header_of_parts ranks1314 checkedSlots1314
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1314.rawTestPair ranks1314 u)) pairs0_1314 pairs1_1314 pairs2_1314 pairs3_1314 pairs4_1314 pairs5_1314 pairs6_1314 pairs7_1314)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1314.tailWindow) tail_0_1314 tail_1_1314 tail_2_1314 tail_3_1314 tail_4_1314 tail_5_1314 tail_6_1314 tail_7_1314 tail_8_1314 tail_9_1314 tail_10_1314 tail_11_1314 tail_12_1314 tail_13_1314 tail_14_1314 tail_15_1314)

private def state1314_0000 : PriceSearch.SearchPosition := ⟨2,8,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(6,1,4),(7,0,3)],[0,2],1393410048⟩

private theorem verified1314_0000 : state1314_0000.Tested ledger1314 ranks1314 :=
  by decide +kernel

private def state1314_0001 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(6,1,4)],[0,2,7],1178140672⟩

private def saved1314_0001 : PriceSearch.Saved ledger1314 ranks1314 :=
  PriceSearch.Saved.insert state1314_0000 verified1314_0000 (
    PriceSearch.Saved.empty ledger1314 ranks1314)

private theorem verified1314_0001 : state1314_0001.Tested ledger1314 ranks1314 :=
  saved1314_0001.completes state1314_0001 (by decide +kernel)

private def state1314_0002 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(1,0,2),(4,1,3),(5,0,4)],[0,2,6,7],942374912⟩

private def saved1314_0002 : PriceSearch.Saved ledger1314 ranks1314 :=
  PriceSearch.Saved.insert state1314_0001 verified1314_0001 (
    PriceSearch.Saved.empty ledger1314 ranks1314)

private theorem verified1314_0002 : state1314_0002.Tested ledger1314 ranks1314 :=
  saved1314_0002.completes state1314_0002 (by decide +kernel)

private def state1314_0003 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,8)],[0,2,6,7],904282112⟩

private theorem verified1314_0003 : state1314_0003.Tested ledger1314 ranks1314 :=
  by decide +kernel

private def state1314_0004 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(4,1,3)],[0,2,5,6,7],740687872⟩

private def saved1314_0004 : PriceSearch.Saved ledger1314 ranks1314 :=
  PriceSearch.Saved.insert state1314_0002 verified1314_0002 (
    PriceSearch.Saved.insert state1314_0003 verified1314_0003 (
    PriceSearch.Saved.empty ledger1314 ranks1314))

private theorem verified1314_0004 : state1314_0004.Tested ledger1314 ranks1314 :=
  saved1314_0004.completes state1314_0004 (by decide +kernel)

private def state1314_0005 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,8)],[0,2,5,6,7],687767552⟩

private theorem verified1314_0005 : state1314_0005.Tested ledger1314 ranks1314 :=
  by decide +kernel

private def state1314_0006 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(4,1,7)],[0,2,5,6,7],683589632⟩

private theorem verified1314_0006 : state1314_0006.Tested ledger1314 ranks1314 :=
  by decide +kernel

private def state1314_0007 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(4,1,4)],[0,2,5,6,7],682688512⟩

private theorem verified1314_0007 : state1314_0007.Tested ledger1314 ranks1314 :=
  by decide +kernel

private def state1314_0008 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],505413632⟩

private def saved1314_0008 : PriceSearch.Saved ledger1314 ranks1314 :=
  PriceSearch.Saved.insert state1314_0004 verified1314_0004 (
    PriceSearch.Saved.insert state1314_0005 verified1314_0005 (
    PriceSearch.Saved.insert state1314_0006 verified1314_0006 (
    PriceSearch.Saved.insert state1314_0007 verified1314_0007 (
    PriceSearch.Saved.empty ledger1314 ranks1314))))

private theorem verified1314_0008 : state1314_0008.Tested ledger1314 ranks1314 :=
  saved1314_0008.completes state1314_0008 (by decide +kernel)

private def state1314_0009 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],465174528⟩

private theorem verified1314_0009 : state1314_0009.Tested ledger1314 ranks1314 :=
  by decide +kernel

private def state1314_0010 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],453967872⟩

private theorem verified1314_0010 : state1314_0010.Tested ledger1314 ranks1314 :=
  by decide +kernel

private def state1314_0011 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],451018752⟩

private theorem verified1314_0011 : state1314_0011.Tested ledger1314 ranks1314 :=
  by decide +kernel

private def state1314_0012 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],451018752⟩

private theorem verified1314_0012 : state1314_0012.Tested ledger1314 ranks1314 :=
  by decide +kernel

private def state1314_0013 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],446103552⟩

private theorem verified1314_0013 : state1314_0013.Tested ledger1314 ranks1314 :=
  by decide +kernel

private def state1314_0014 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,1)],[0,1,2,4,5,6,7],267845632⟩

private def saved1314_0014 : PriceSearch.Saved ledger1314 ranks1314 :=
  PriceSearch.Saved.insert state1314_0008 verified1314_0008 (
    PriceSearch.Saved.insert state1314_0009 verified1314_0009 (
    PriceSearch.Saved.insert state1314_0010 verified1314_0010 (
    PriceSearch.Saved.insert state1314_0011 verified1314_0011 (
    PriceSearch.Saved.insert state1314_0012 verified1314_0012 (
    PriceSearch.Saved.insert state1314_0013 verified1314_0013 (
    PriceSearch.Saved.empty ledger1314 ranks1314))))))

private theorem verified1314_0014 : state1314_0014.Tested ledger1314 ranks1314 :=
  saved1314_0014.completes state1314_0014 (by decide +kernel)

private def state1314_0015 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,4)],[0,1,2,4,5,6,7],187727872⟩

private theorem verified1314_0015 : state1314_0015.Tested ledger1314 ranks1314 :=
  by decide +kernel

private def state1314_0016 : PriceSearch.SearchPosition := ledger1314.rootPosition

private def saved1314_0016 : PriceSearch.Saved ledger1314 ranks1314 :=
  PriceSearch.Saved.insert state1314_0014 verified1314_0014 (
    PriceSearch.Saved.insert state1314_0015 verified1314_0015 (
    PriceSearch.Saved.empty ledger1314 ranks1314))

private theorem verified1314_0016 : state1314_0016.Tested ledger1314 ranks1314 :=
  saved1314_0016.completes state1314_0016 (by decide +kernel)

theorem covered1314 : ledger1314.Certificate :=
  ledger1314.certificate_search ranks1314 checkedHeader1314 verified1314_0016

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1233 : ledger1233.sortedSlot ranks1233 0=true :=
  by decide +kernel

private theorem ordered_1_1233 : ledger1233.sortedSlot ranks1233 1=true :=
  by decide +kernel

private theorem ordered_2_1233 : ledger1233.sortedSlot ranks1233 2=true :=
  by decide +kernel

private theorem ordered_3_1233 : ledger1233.sortedSlot ranks1233 3=true :=
  by decide +kernel

private theorem ordered_4_1233 : ledger1233.sortedSlot ranks1233 4=true :=
  by decide +kernel

private theorem ordered_5_1233 : ledger1233.sortedSlot ranks1233 5=true :=
  by decide +kernel

private theorem ordered_6_1233 : ledger1233.sortedSlot ranks1233 6=true :=
  by decide +kernel

private theorem ordered_7_1233 : ledger1233.sortedSlot ranks1233 7=true :=
  by decide +kernel

private theorem names_0_1233 : ledger1233.coveredSlot ranks1233 0=true :=
  by decide +kernel

private theorem names_1_1233 : ledger1233.coveredSlot ranks1233 1=true :=
  by decide +kernel

private theorem names_2_1233 : ledger1233.coveredSlot ranks1233 2=true :=
  by decide +kernel

private theorem names_3_1233 : ledger1233.coveredSlot ranks1233 3=true :=
  by decide +kernel

private theorem names_4_1233 : ledger1233.coveredSlot ranks1233 4=true :=
  by decide +kernel

private theorem names_5_1233 : ledger1233.coveredSlot ranks1233 5=true :=
  by decide +kernel

private theorem names_6_1233 : ledger1233.coveredSlot ranks1233 6=true :=
  by decide +kernel

private theorem names_7_1233 : ledger1233.coveredSlot ranks1233 7=true :=
  by decide +kernel

private theorem checkedSlots1233 : ledger1233.slotChecks ranks1233=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1233.sortedSlot ranks1233 u && ledger1233.coveredSlot ranks1233 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1233,names_0_1233⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1233,names_1_1233⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1233,names_2_1233⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1233,names_3_1233⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1233,names_4_1233⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1233,names_5_1233⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1233,names_6_1233⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1233,names_7_1233⟩)

private theorem pair0_2_1233 : ledger1233.rawTestPair ranks1233 0 2=true :=
  by decide +kernel

private theorem pair0_3_1233 : ledger1233.rawTestPair ranks1233 0 3=true :=
  by decide +kernel

private theorem pair0_4_1233 : ledger1233.rawTestPair ranks1233 0 4=true :=
  by decide +kernel

private theorem pair0_6_1233 : ledger1233.rawTestPair ranks1233 0 6=true :=
  by decide +kernel

private theorem pairs0_1233 : (List.finRange 8).all (ledger1233.rawTestPair ranks1233 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1233.rawTestPair ranks1233 0)
    (by decide +kernel) (by decide +kernel) pair0_2_1233 pair0_3_1233 pair0_4_1233 (by decide +kernel) pair0_6_1233 (by decide +kernel)

private theorem pairs1_1233 : (List.finRange 8).all (ledger1233.rawTestPair ranks1233 1)=true :=
  by decide +kernel

private theorem pairs2_1233 : (List.finRange 8).all (ledger1233.rawTestPair ranks1233 2)=true :=
  by decide +kernel

private theorem pairs3_1233 : (List.finRange 8).all (ledger1233.rawTestPair ranks1233 3)=true :=
  by decide +kernel

private theorem pairs4_1233 : (List.finRange 8).all (ledger1233.rawTestPair ranks1233 4)=true :=
  by decide +kernel

private theorem pairs5_1233 : (List.finRange 8).all (ledger1233.rawTestPair ranks1233 5)=true :=
  by decide +kernel

private theorem pairs6_1233 : (List.finRange 8).all (ledger1233.rawTestPair ranks1233 6)=true :=
  by decide +kernel

private theorem pairs7_1233 : (List.finRange 8).all (ledger1233.rawTestPair ranks1233 7)=true :=
  by decide +kernel

private theorem tail_0_1233 : ledger1233.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1233 : ledger1233.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1233 : ledger1233.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1233 : ledger1233.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1233 : ledger1233.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1233 : ledger1233.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1233 : ledger1233.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1233 : ledger1233.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1233 : ledger1233.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1233 : ledger1233.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1233 : ledger1233.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1233 : ledger1233.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1233 : ledger1233.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1233 : ledger1233.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1233 : ledger1233.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1233 : ledger1233.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1233 : ledger1233.searchHeader ranks1233=true :=
  ledger1233.header_of_parts ranks1233 checkedSlots1233
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1233.rawTestPair ranks1233 u)) pairs0_1233 pairs1_1233 pairs2_1233 pairs3_1233 pairs4_1233 pairs5_1233 pairs6_1233 pairs7_1233)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1233.tailWindow) tail_0_1233 tail_1_1233 tail_2_1233 tail_3_1233 tail_4_1233 tail_5_1233 tail_6_1233 tail_7_1233 tail_8_1233 tail_9_1233 tail_10_1233 tail_11_1233 tail_12_1233 tail_13_1233 tail_14_1233 tail_15_1233)

private def state1233_0000 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(6,1,4),(7,0,3)],[0,2],1398177792⟩

private theorem verified1233_0000 : state1233_0000.Tested ledger1233 ranks1233 :=
  by decide +kernel

private def state1233_0001 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(6,1,4)],[0,2,7],1176133632⟩

private def saved1233_0001 : PriceSearch.Saved ledger1233 ranks1233 :=
  PriceSearch.Saved.insert state1233_0000 verified1233_0000 (
    PriceSearch.Saved.empty ledger1233 ranks1233)

private theorem verified1233_0001 : state1233_0001.Tested ledger1233 ranks1233 :=
  saved1233_0001.completes state1233_0001 (by decide +kernel)

private def state1233_0002 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4)],[0,2,6,7],941309952⟩

private def saved1233_0002 : PriceSearch.Saved ledger1233 ranks1233 :=
  PriceSearch.Saved.insert state1233_0001 verified1233_0001 (
    PriceSearch.Saved.empty ledger1233 ranks1233)

private theorem verified1233_0002 : state1233_0002.Tested ledger1233 ranks1233 :=
  saved1233_0002.completes state1233_0002 (by decide +kernel)

private def state1233_0003 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(4,1,3),(5,0,9)],[0,2,6,7],898301952⟩

private theorem verified1233_0003 : state1233_0003.Tested ledger1233 ranks1233 :=
  by decide +kernel

private def state1233_0004 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,3)],[0,2,6,7],898670592⟩

private theorem verified1233_0004 : state1233_0004.Tested ledger1233 ranks1233 :=
  by decide +kernel

private def state1233_0005 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,7)],[0,2,6,7],894738432⟩

private theorem verified1233_0005 : state1233_0005.Tested ledger1233 ranks1233 :=
  by decide +kernel

private def state1233_0006 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,3)],[0,2,5,6,7],736100352⟩

private def saved1233_0006 : PriceSearch.Saved ledger1233 ranks1233 :=
  PriceSearch.Saved.insert state1233_0002 verified1233_0002 (
    PriceSearch.Saved.insert state1233_0003 verified1233_0003 (
    PriceSearch.Saved.insert state1233_0004 verified1233_0004 (
    PriceSearch.Saved.insert state1233_0005 verified1233_0005 (
    PriceSearch.Saved.empty ledger1233 ranks1233))))

private theorem verified1233_0006 : state1233_0006.Tested ledger1233 ranks1233 :=
  saved1233_0006.completes state1233_0006 (by decide +kernel)

private def state1233_0007 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,9)],[0,2,5,6,7],680865792⟩

private theorem verified1233_0007 : state1233_0007.Tested ledger1233 ranks1233 :=
  by decide +kernel

private def state1233_0008 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,4)],[0,2,5,6,7],678961152⟩

private theorem verified1233_0008 : state1233_0008.Tested ledger1233 ranks1233 :=
  by decide +kernel

private def state1233_0009 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,6)],[0,2,5,6,7],676995072⟩

private theorem verified1233_0009 : state1233_0009.Tested ledger1233 ranks1233 :=
  by decide +kernel

private def state1233_0010 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,8)],[0,2,5,6,7],675151872⟩

private theorem verified1233_0010 : state1233_0010.Tested ledger1233 ranks1233 :=
  by decide +kernel

private def state1233_0011 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,5)],[0,2,5,6,7],671588352⟩

private theorem verified1233_0011 : state1233_0011.Tested ledger1233 ranks1233 :=
  by decide +kernel

private def state1233_0012 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,2)],[0,2,5,6,7],673456128⟩

private theorem verified1233_0012 : state1233_0012.Tested ledger1233 ranks1233 :=
  by decide +kernel

private def state1233_0013 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(4,1,3)],[0,2,5,6,7],695844864⟩

private theorem verified1233_0013 : state1233_0013.Tested ledger1233 ranks1233 :=
  by decide +kernel

private def state1233_0014 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],501645312⟩

private def saved1233_0014 : PriceSearch.Saved ledger1233 ranks1233 :=
  PriceSearch.Saved.insert state1233_0006 verified1233_0006 (
    PriceSearch.Saved.insert state1233_0007 verified1233_0007 (
    PriceSearch.Saved.insert state1233_0008 verified1233_0008 (
    PriceSearch.Saved.insert state1233_0009 verified1233_0009 (
    PriceSearch.Saved.insert state1233_0010 verified1233_0010 (
    PriceSearch.Saved.insert state1233_0011 verified1233_0011 (
    PriceSearch.Saved.insert state1233_0012 verified1233_0012 (
    PriceSearch.Saved.empty ledger1233 ranks1233)))))))

private theorem verified1233_0014 : state1233_0014.Tested ledger1233 ranks1233 :=
  saved1233_0014.completes state1233_0014 (by decide +kernel)

private def state1233_0015 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],464093184⟩

private def saved1233_0015 : PriceSearch.Saved ledger1233 ranks1233 :=
  PriceSearch.Saved.insert state1233_0013 verified1233_0013 (
    PriceSearch.Saved.empty ledger1233 ranks1233)

private theorem verified1233_0015 : state1233_0015.Tested ledger1233 ranks1233 :=
  saved1233_0015.completes state1233_0015 (by decide +kernel)

private def state1233_0016 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],454213632⟩

private theorem verified1233_0016 : state1233_0016.Tested ledger1233 ranks1233 :=
  by decide +kernel

private def state1233_0017 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],454459392⟩

private theorem verified1233_0017 : state1233_0017.Tested ledger1233 ranks1233 :=
  by decide +kernel

private def state1233_0018 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],452984832⟩

private theorem verified1233_0018 : state1233_0018.Tested ledger1233 ranks1233 :=
  by decide +kernel

private def state1233_0019 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],446840832⟩

private theorem verified1233_0019 : state1233_0019.Tested ledger1233 ranks1233 :=
  by decide +kernel

private def state1233_0020 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],446840832⟩

private theorem verified1233_0020 : state1233_0020.Tested ledger1233 ranks1233 :=
  by decide +kernel

private def state1233_0021 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],438239232⟩

private theorem verified1233_0021 : state1233_0021.Tested ledger1233 ranks1233 :=
  by decide +kernel

private def state1233_0022 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],452984832⟩

private theorem verified1233_0022 : state1233_0022.Tested ledger1233 ranks1233 :=
  by decide +kernel

private def state1233_0023 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,2)],[0,2,4,5,6,7],385892352⟩

private theorem verified1233_0023 : state1233_0023.Tested ledger1233 ranks1233 :=
  by decide +kernel

private def state1233_0024 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],264978432⟩

private def saved1233_0024 : PriceSearch.Saved ledger1233 ranks1233 :=
  PriceSearch.Saved.insert state1233_0014 verified1233_0014 (
    PriceSearch.Saved.insert state1233_0015 verified1233_0015 (
    PriceSearch.Saved.insert state1233_0016 verified1233_0016 (
    PriceSearch.Saved.insert state1233_0017 verified1233_0017 (
    PriceSearch.Saved.insert state1233_0018 verified1233_0018 (
    PriceSearch.Saved.insert state1233_0019 verified1233_0019 (
    PriceSearch.Saved.insert state1233_0020 verified1233_0020 (
    PriceSearch.Saved.insert state1233_0021 verified1233_0021 (
    PriceSearch.Saved.insert state1233_0022 verified1233_0022 (
    PriceSearch.Saved.insert state1233_0023 verified1233_0023 (
    PriceSearch.Saved.empty ledger1233 ranks1233))))))))))

private theorem verified1233_0024 : state1233_0024.Tested ledger1233 ranks1233 :=
  saved1233_0024.completes state1233_0024 (by decide +kernel)

private def state1233_0025 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,2)],[0,1,2,4,5,6,7],204275712⟩

private theorem verified1233_0025 : state1233_0025.Tested ledger1233 ranks1233 :=
  by decide +kernel

private def state1233_0026 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,4)],[0,1,2,4,5,6,7],190513152⟩

private theorem verified1233_0026 : state1233_0026.Tested ledger1233 ranks1233 :=
  by decide +kernel

private def state1233_0027 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,8)],[0,1,2,4,5,6,7],194691072⟩

private theorem verified1233_0027 : state1233_0027.Tested ledger1233 ranks1233 :=
  by decide +kernel

private def state1233_0028 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],188301312⟩

private theorem verified1233_0028 : state1233_0028.Tested ledger1233 ranks1233 :=
  by decide +kernel

private def state1233_0029 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,3)],[0,1,2,4,5,6,7],190513152⟩

private theorem verified1233_0029 : state1233_0029.Tested ledger1233 ranks1233 :=
  by decide +kernel

private def state1233_0030 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,6)],[0,1,2,4,5,6,7],180928512⟩

private theorem verified1233_0030 : state1233_0030.Tested ledger1233 ranks1233 :=
  by decide +kernel

private def state1233_0031 : PriceSearch.SearchPosition := ledger1233.rootPosition

private def saved1233_0031 : PriceSearch.Saved ledger1233 ranks1233 :=
  PriceSearch.Saved.insert state1233_0024 verified1233_0024 (
    PriceSearch.Saved.insert state1233_0025 verified1233_0025 (
    PriceSearch.Saved.insert state1233_0026 verified1233_0026 (
    PriceSearch.Saved.insert state1233_0027 verified1233_0027 (
    PriceSearch.Saved.insert state1233_0028 verified1233_0028 (
    PriceSearch.Saved.insert state1233_0029 verified1233_0029 (
    PriceSearch.Saved.insert state1233_0030 verified1233_0030 (
    PriceSearch.Saved.empty ledger1233 ranks1233)))))))

private theorem verified1233_0031 : state1233_0031.Tested ledger1233 ranks1233 :=
  saved1233_0031.completes state1233_0031 (by decide +kernel)

theorem covered1233 : ledger1233.Certificate :=
  ledger1233.certificate_search ranks1233 checkedHeader1233 verified1233_0031

end Levine.BookPair.PriceChecks
