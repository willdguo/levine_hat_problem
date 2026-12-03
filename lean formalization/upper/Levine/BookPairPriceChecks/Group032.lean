import Levine.BookPairPriceData.Part048
import Levine.BookPairPriceData.Part049
import Levine.BookPairPriceData.Part063
import Levine.BookPairPriceRankData.Part048
import Levine.BookPairPriceRankData.Part049
import Levine.BookPairPriceRankData.Part063
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1352 : ledger1352.sortedSlot ranks1352 0=true :=
  by decide +kernel

private theorem ordered_1_1352 : ledger1352.sortedSlot ranks1352 1=true :=
  by decide +kernel

private theorem ordered_2_1352 : ledger1352.sortedSlot ranks1352 2=true :=
  by decide +kernel

private theorem ordered_3_1352 : ledger1352.sortedSlot ranks1352 3=true :=
  by decide +kernel

private theorem ordered_4_1352 : ledger1352.sortedSlot ranks1352 4=true :=
  by decide +kernel

private theorem ordered_5_1352 : ledger1352.sortedSlot ranks1352 5=true :=
  by decide +kernel

private theorem ordered_6_1352 : ledger1352.sortedSlot ranks1352 6=true :=
  by decide +kernel

private theorem ordered_7_1352 : ledger1352.sortedSlot ranks1352 7=true :=
  by decide +kernel

private theorem names_0_1352 : ledger1352.coveredSlot ranks1352 0=true :=
  by decide +kernel

private theorem names_1_1352 : ledger1352.coveredSlot ranks1352 1=true :=
  by decide +kernel

private theorem names_2_1352 : ledger1352.coveredSlot ranks1352 2=true :=
  by decide +kernel

private theorem names_3_1352 : ledger1352.coveredSlot ranks1352 3=true :=
  by decide +kernel

private theorem names_4_1352 : ledger1352.coveredSlot ranks1352 4=true :=
  by decide +kernel

private theorem names_5_1352 : ledger1352.coveredSlot ranks1352 5=true :=
  by decide +kernel

private theorem names_6_1352 : ledger1352.coveredSlot ranks1352 6=true :=
  by decide +kernel

private theorem names_7_1352 : ledger1352.coveredSlot ranks1352 7=true :=
  by decide +kernel

private theorem checkedSlots1352 : ledger1352.slotChecks ranks1352=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1352.sortedSlot ranks1352 u && ledger1352.coveredSlot ranks1352 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1352,names_0_1352⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1352,names_1_1352⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1352,names_2_1352⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1352,names_3_1352⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1352,names_4_1352⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1352,names_5_1352⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1352,names_6_1352⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1352,names_7_1352⟩)

private theorem pairs0_1352 : (List.finRange 8).all (ledger1352.rawTestPair ranks1352 0)=true :=
  by decide +kernel

private theorem pairs1_1352 : (List.finRange 8).all (ledger1352.rawTestPair ranks1352 1)=true :=
  by decide +kernel

private theorem pair2_3_1352 : ledger1352.rawTestPair ranks1352 2 3=true :=
  by decide +kernel

private theorem pair2_4_1352 : ledger1352.rawTestPair ranks1352 2 4=true :=
  by decide +kernel

private theorem pair2_5_1352 : ledger1352.rawTestPair ranks1352 2 5=true :=
  by decide +kernel

private theorem pair2_6_1352 : ledger1352.rawTestPair ranks1352 2 6=true :=
  by decide +kernel

private theorem pair2_7_1352 : ledger1352.rawTestPair ranks1352 2 7=true :=
  by decide +kernel

private theorem pairs2_1352 : (List.finRange 8).all (ledger1352.rawTestPair ranks1352 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1352.rawTestPair ranks1352 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_1352 pair2_4_1352 pair2_5_1352 pair2_6_1352 pair2_7_1352

private theorem pairs3_1352 : (List.finRange 8).all (ledger1352.rawTestPair ranks1352 3)=true :=
  by decide +kernel

private theorem pairs4_1352 : (List.finRange 8).all (ledger1352.rawTestPair ranks1352 4)=true :=
  by decide +kernel

private theorem pairs5_1352 : (List.finRange 8).all (ledger1352.rawTestPair ranks1352 5)=true :=
  by decide +kernel

private theorem pairs6_1352 : (List.finRange 8).all (ledger1352.rawTestPair ranks1352 6)=true :=
  by decide +kernel

private theorem pairs7_1352 : (List.finRange 8).all (ledger1352.rawTestPair ranks1352 7)=true :=
  by decide +kernel

private theorem tail_0_1352 : ledger1352.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1352 : ledger1352.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1352 : ledger1352.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1352 : ledger1352.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1352 : ledger1352.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1352 : ledger1352.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1352 : ledger1352.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1352 : ledger1352.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1352 : ledger1352.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1352 : ledger1352.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1352 : ledger1352.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1352 : ledger1352.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1352 : ledger1352.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1352 : ledger1352.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1352 : ledger1352.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1352 : ledger1352.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1352 : ledger1352.searchHeader ranks1352=true :=
  ledger1352.header_of_parts ranks1352 checkedSlots1352
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1352.rawTestPair ranks1352 u)) pairs0_1352 pairs1_1352 pairs2_1352 pairs3_1352 pairs4_1352 pairs5_1352 pairs6_1352 pairs7_1352)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1352.tailWindow) tail_0_1352 tail_1_1352 tail_2_1352 tail_3_1352 tail_4_1352 tail_5_1352 tail_6_1352 tail_7_1352 tail_8_1352 tail_9_1352 tail_10_1352 tail_11_1352 tail_12_1352 tail_13_1352 tail_14_1352 tail_15_1352)

private def state1352_0000 : PriceSearch.SearchPosition := ⟨2,8,[(1,0,1),(5,0,3),(6,1,3),(4,1,4),(3,0,2),(0,1,2)],[2,7],1381466112⟩

private theorem verified1352_0000 : state1352_0000.Tested ledger1352 ranks1352 :=
  by decide +kernel

private def state1352_0001 : PriceSearch.SearchPosition := ⟨3,8,[(1,0,1),(5,0,3),(6,1,3),(4,1,4),(3,0,2)],[0,2,7],1172406272⟩

private def saved1352_0001 : PriceSearch.Saved ledger1352 ranks1352 :=
  PriceSearch.Saved.insert state1352_0000 verified1352_0000 (
    PriceSearch.Saved.empty ledger1352 ranks1352)

private theorem verified1352_0001 : state1352_0001.Tested ledger1352 ranks1352 :=
  saved1352_0001.completes state1352_0001 (by decide +kernel)

private def state1352_0002 : PriceSearch.SearchPosition := ⟨4,8,[(1,0,1),(5,0,3),(6,1,3),(4,1,4)],[0,2,3,7],972668928⟩

private def saved1352_0002 : PriceSearch.Saved ledger1352 ranks1352 :=
  PriceSearch.Saved.insert state1352_0001 verified1352_0001 (
    PriceSearch.Saved.empty ledger1352 ranks1352)

private theorem verified1352_0002 : state1352_0002.Tested ledger1352 ranks1352 :=
  saved1352_0002.completes state1352_0002 (by decide +kernel)

private def state1352_0003 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(5,0,3),(6,1,3),(4,1,8)],[0,2,3,7],913809408⟩

private theorem verified1352_0003 : state1352_0003.Tested ledger1352 ranks1352 :=
  by decide +kernel

private def state1352_0004 : PriceSearch.SearchPosition := ⟨4,8,[(1,0,1),(5,0,3),(6,1,3),(4,1,6)],[0,2,3,7],908279808⟩

private theorem verified1352_0004 : state1352_0004.Tested ledger1352 ranks1352 :=
  by decide +kernel

private def state1352_0005 : PriceSearch.SearchPosition := ⟨4,8,[(1,0,1),(5,0,3),(6,1,3),(4,1,2)],[0,2,3,7],912457728⟩

private theorem verified1352_0005 : state1352_0005.Tested ledger1352 ranks1352 :=
  by decide +kernel

private def state1352_0006 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,3),(6,1,3)],[0,2,3,4,7],737738752⟩

private def saved1352_0006 : PriceSearch.Saved ledger1352 ranks1352 :=
  PriceSearch.Saved.insert state1352_0002 verified1352_0002 (
    PriceSearch.Saved.insert state1352_0003 verified1352_0003 (
    PriceSearch.Saved.insert state1352_0004 verified1352_0004 (
    PriceSearch.Saved.insert state1352_0005 verified1352_0005 (
    PriceSearch.Saved.empty ledger1352 ranks1352))))

private theorem verified1352_0006 : state1352_0006.Tested ledger1352 ranks1352 :=
  saved1352_0006.completes state1352_0006 (by decide +kernel)

private def state1352_0007 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(5,0,3),(6,1,8)],[0,2,3,4,7],664240128⟩

private theorem verified1352_0007 : state1352_0007.Tested ledger1352 ranks1352 :=
  by decide +kernel

private def state1352_0008 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,3),(6,1,4)],[0,2,3,4,7],668663808⟩

private theorem verified1352_0008 : state1352_0008.Tested ledger1352 ranks1352 :=
  by decide +kernel

private def state1352_0009 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,3),(6,1,7)],[0,2,3,4,7],658833408⟩

private theorem verified1352_0009 : state1352_0009.Tested ledger1352 ranks1352 :=
  by decide +kernel

private def state1352_0010 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,3),(6,1,2)],[0,2,3,4,7],667680768⟩

private theorem verified1352_0010 : state1352_0010.Tested ledger1352 ranks1352 :=
  by decide +kernel

private def state1352_0011 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,3),(6,1,5)],[0,2,3,4,7],655884288⟩

private theorem verified1352_0011 : state1352_0011.Tested ledger1352 ranks1352 :=
  by decide +kernel

private def state1352_0012 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(5,0,3),(6,1,6)],[0,2,3,4,7],653918208⟩

private theorem verified1352_0012 : state1352_0012.Tested ledger1352 ranks1352 :=
  by decide +kernel

private def state1352_0013 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(5,0,3)],[0,2,3,4,6,7],501972992⟩

private def saved1352_0013 : PriceSearch.Saved ledger1352 ranks1352 :=
  PriceSearch.Saved.insert state1352_0006 verified1352_0006 (
    PriceSearch.Saved.insert state1352_0007 verified1352_0007 (
    PriceSearch.Saved.insert state1352_0008 verified1352_0008 (
    PriceSearch.Saved.insert state1352_0009 verified1352_0009 (
    PriceSearch.Saved.insert state1352_0010 verified1352_0010 (
    PriceSearch.Saved.insert state1352_0011 verified1352_0011 (
    PriceSearch.Saved.insert state1352_0012 verified1352_0012 (
    PriceSearch.Saved.empty ledger1352 ranks1352)))))))

private theorem verified1352_0013 : state1352_0013.Tested ledger1352 ranks1352 :=
  saved1352_0013.completes state1352_0013 (by decide +kernel)

private def state1352_0014 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(5,0,4)],[0,2,3,4,6,7],447971328⟩

private theorem verified1352_0014 : state1352_0014.Tested ledger1352 ranks1352 :=
  by decide +kernel

private def state1352_0015 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(5,0,8)],[0,2,3,4,6,7],445145088⟩

private theorem verified1352_0015 : state1352_0015.Tested ledger1352 ranks1352 :=
  by decide +kernel

private def state1352_0016 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(5,0,1)],[0,2,3,4,6,7],432734208⟩

private theorem verified1352_0016 : state1352_0016.Tested ledger1352 ranks1352 :=
  by decide +kernel

private def state1352_0017 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(5,0,5)],[0,2,3,4,6,7],430522368⟩

private theorem verified1352_0017 : state1352_0017.Tested ledger1352 ranks1352 :=
  by decide +kernel

private def state1352_0018 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(5,0,7)],[0,2,3,4,6,7],437895168⟩

private theorem verified1352_0018 : state1352_0018.Tested ledger1352 ranks1352 :=
  by decide +kernel

private def state1352_0019 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(5,0,2)],[0,2,3,4,6,7],443547648⟩

private theorem verified1352_0019 : state1352_0019.Tested ledger1352 ranks1352 :=
  by decide +kernel

private def state1352_0020 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,1)],[0,2,3,4,5,6,7],265551872⟩

private def saved1352_0020 : PriceSearch.Saved ledger1352 ranks1352 :=
  PriceSearch.Saved.insert state1352_0013 verified1352_0013 (
    PriceSearch.Saved.insert state1352_0014 verified1352_0014 (
    PriceSearch.Saved.insert state1352_0015 verified1352_0015 (
    PriceSearch.Saved.insert state1352_0016 verified1352_0016 (
    PriceSearch.Saved.insert state1352_0017 verified1352_0017 (
    PriceSearch.Saved.insert state1352_0018 verified1352_0018 (
    PriceSearch.Saved.insert state1352_0019 verified1352_0019 (
    PriceSearch.Saved.empty ledger1352 ranks1352)))))))

private theorem verified1352_0020 : state1352_0020.Tested ledger1352 ranks1352 :=
  saved1352_0020.completes state1352_0020 (by decide +kernel)

private def state1352_0021 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,2)],[0,2,3,4,5,6,7],202473472⟩

private theorem verified1352_0021 : state1352_0021.Tested ledger1352 ranks1352 :=
  by decide +kernel

private def state1352_0022 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,3)],[0,2,3,4,5,6,7],198033408⟩

private theorem verified1352_0022 : state1352_0022.Tested ledger1352 ranks1352 :=
  by decide +kernel

private def state1352_0023 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,4)],[0,2,3,4,5,6,7],189677568⟩

private theorem verified1352_0023 : state1352_0023.Tested ledger1352 ranks1352 :=
  by decide +kernel

private def state1352_0024 : PriceSearch.SearchPosition := ledger1352.rootPosition

private def saved1352_0024 : PriceSearch.Saved ledger1352 ranks1352 :=
  PriceSearch.Saved.insert state1352_0020 verified1352_0020 (
    PriceSearch.Saved.insert state1352_0021 verified1352_0021 (
    PriceSearch.Saved.insert state1352_0022 verified1352_0022 (
    PriceSearch.Saved.insert state1352_0023 verified1352_0023 (
    PriceSearch.Saved.empty ledger1352 ranks1352))))

private theorem verified1352_0024 : state1352_0024.Tested ledger1352 ranks1352 :=
  saved1352_0024.completes state1352_0024 (by decide +kernel)

theorem covered1352 : ledger1352.Certificate :=
  ledger1352.certificate_search ranks1352 checkedHeader1352 verified1352_0024

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1376 : ledger1376.sortedSlot ranks1376 0=true :=
  by decide +kernel

private theorem ordered_1_1376 : ledger1376.sortedSlot ranks1376 1=true :=
  by decide +kernel

private theorem ordered_2_1376 : ledger1376.sortedSlot ranks1376 2=true :=
  by decide +kernel

private theorem ordered_3_1376 : ledger1376.sortedSlot ranks1376 3=true :=
  by decide +kernel

private theorem ordered_4_1376 : ledger1376.sortedSlot ranks1376 4=true :=
  by decide +kernel

private theorem ordered_5_1376 : ledger1376.sortedSlot ranks1376 5=true :=
  by decide +kernel

private theorem ordered_6_1376 : ledger1376.sortedSlot ranks1376 6=true :=
  by decide +kernel

private theorem ordered_7_1376 : ledger1376.sortedSlot ranks1376 7=true :=
  by decide +kernel

private theorem names_0_1376 : ledger1376.coveredSlot ranks1376 0=true :=
  by decide +kernel

private theorem names_1_1376 : ledger1376.coveredSlot ranks1376 1=true :=
  by decide +kernel

private theorem names_2_1376 : ledger1376.coveredSlot ranks1376 2=true :=
  by decide +kernel

private theorem names_3_1376 : ledger1376.coveredSlot ranks1376 3=true :=
  by decide +kernel

private theorem names_4_1376 : ledger1376.coveredSlot ranks1376 4=true :=
  by decide +kernel

private theorem names_5_1376 : ledger1376.coveredSlot ranks1376 5=true :=
  by decide +kernel

private theorem names_6_1376 : ledger1376.coveredSlot ranks1376 6=true :=
  by decide +kernel

private theorem names_7_1376 : ledger1376.coveredSlot ranks1376 7=true :=
  by decide +kernel

private theorem checkedSlots1376 : ledger1376.slotChecks ranks1376=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1376.sortedSlot ranks1376 u && ledger1376.coveredSlot ranks1376 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1376,names_0_1376⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1376,names_1_1376⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1376,names_2_1376⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1376,names_3_1376⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1376,names_4_1376⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1376,names_5_1376⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1376,names_6_1376⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1376,names_7_1376⟩)

private theorem pair0_1_1376 : ledger1376.rawTestPair ranks1376 0 1=true :=
  by decide +kernel

private theorem pair0_2_1376 : ledger1376.rawTestPair ranks1376 0 2=true :=
  by decide +kernel

private theorem pair0_3_1376 : ledger1376.rawTestPair ranks1376 0 3=true :=
  by decide +kernel

private theorem pair0_4_1376 : ledger1376.rawTestPair ranks1376 0 4=true :=
  by decide +kernel

private theorem pair0_5_1376 : ledger1376.rawTestPair ranks1376 0 5=true :=
  by decide +kernel

private theorem pair0_6_1376 : ledger1376.rawTestPair ranks1376 0 6=true :=
  by decide +kernel

private theorem pair0_7_1376 : ledger1376.rawTestPair ranks1376 0 7=true :=
  by decide +kernel

private theorem pairs0_1376 : (List.finRange 8).all (ledger1376.rawTestPair ranks1376 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1376.rawTestPair ranks1376 0)
    (by decide +kernel) pair0_1_1376 pair0_2_1376 pair0_3_1376 pair0_4_1376 pair0_5_1376 pair0_6_1376 pair0_7_1376

private theorem pairs1_1376 : (List.finRange 8).all (ledger1376.rawTestPair ranks1376 1)=true :=
  by decide +kernel

private theorem pairs2_1376 : (List.finRange 8).all (ledger1376.rawTestPair ranks1376 2)=true :=
  by decide +kernel

private theorem pairs3_1376 : (List.finRange 8).all (ledger1376.rawTestPair ranks1376 3)=true :=
  by decide +kernel

private theorem pairs4_1376 : (List.finRange 8).all (ledger1376.rawTestPair ranks1376 4)=true :=
  by decide +kernel

private theorem pairs5_1376 : (List.finRange 8).all (ledger1376.rawTestPair ranks1376 5)=true :=
  by decide +kernel

private theorem pairs6_1376 : (List.finRange 8).all (ledger1376.rawTestPair ranks1376 6)=true :=
  by decide +kernel

private theorem pairs7_1376 : (List.finRange 8).all (ledger1376.rawTestPair ranks1376 7)=true :=
  by decide +kernel

private theorem tail_0_1376 : ledger1376.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1376 : ledger1376.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1376 : ledger1376.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1376 : ledger1376.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1376 : ledger1376.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1376 : ledger1376.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1376 : ledger1376.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1376 : ledger1376.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1376 : ledger1376.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1376 : ledger1376.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1376 : ledger1376.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1376 : ledger1376.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1376 : ledger1376.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1376 : ledger1376.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1376 : ledger1376.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1376 : ledger1376.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1376 : ledger1376.searchHeader ranks1376=true :=
  ledger1376.header_of_parts ranks1376 checkedSlots1376
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1376.rawTestPair ranks1376 u)) pairs0_1376 pairs1_1376 pairs2_1376 pairs3_1376 pairs4_1376 pairs5_1376 pairs6_1376 pairs7_1376)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1376.tailWindow) tail_0_1376 tail_1_1376 tail_2_1376 tail_3_1376 tail_4_1376 tail_5_1376 tail_6_1376 tail_7_1376 tail_8_1376 tail_9_1376 tail_10_1376 tail_11_1376 tail_12_1376 tail_13_1376 tail_14_1376 tail_15_1376)

private def state1376_0000 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(5,0,4),(4,1,3)],[0,6,7],1162985472⟩

private theorem verified1376_0000 : state1376_0000.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0001 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(5,0,4)],[0,4,6,7],963919872⟩

private def saved1376_0001 : PriceSearch.Saved ledger1376 ranks1376 :=
  PriceSearch.Saved.insert state1376_0000 verified1376_0000 (
    PriceSearch.Saved.empty ledger1376 ranks1376)

private theorem verified1376_0001 : state1376_0001.Tested ledger1376 ranks1376 :=
  saved1376_0001.completes state1376_0001 (by decide +kernel)

private def state1376_0002 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(5,0,10)],[0,4,6,7],909729792⟩

private theorem verified1376_0002 : state1376_0002.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0003 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(5,0,9)],[0,4,6,7],906289152⟩

private theorem verified1376_0003 : state1376_0003.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0004 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(5,0,6)],[0,4,6,7],909115392⟩

private theorem verified1376_0004 : state1376_0004.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0005 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(5,0,8)],[0,4,6,7],906289152⟩

private theorem verified1376_0005 : state1376_0005.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0006 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,2)],[0,4,5,6,7],734380032⟩

private def saved1376_0006 : PriceSearch.Saved ledger1376 ranks1376 :=
  PriceSearch.Saved.insert state1376_0001 verified1376_0001 (
    PriceSearch.Saved.insert state1376_0002 verified1376_0002 (
    PriceSearch.Saved.insert state1376_0003 verified1376_0003 (
    PriceSearch.Saved.insert state1376_0004 verified1376_0004 (
    PriceSearch.Saved.insert state1376_0005 verified1376_0005 (
    PriceSearch.Saved.empty ledger1376 ranks1376)))))

private theorem verified1376_0006 : state1376_0006.Tested ledger1376 ranks1376 :=
  saved1376_0006.completes state1376_0006 (by decide +kernel)

private def state1376_0007 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,10)],[0,4,5,6,7],663662592⟩

private theorem verified1376_0007 : state1376_0007.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0008 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,8)],[0,4,5,6,7],660283392⟩

private theorem verified1376_0008 : state1376_0008.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0009 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,5)],[0,4,5,6,7],660774912⟩

private theorem verified1376_0009 : state1376_0009.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0010 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,6)],[0,4,5,6,7],660774912⟩

private theorem verified1376_0010 : state1376_0010.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0011 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,3)],[0,4,5,6,7],662495232⟩

private theorem verified1376_0011 : state1376_0011.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0012 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,9)],[0,4,5,6,7],659054592⟩

private theorem verified1376_0012 : state1376_0012.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0013 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,4)],[0,4,5,6,7],662495232⟩

private theorem verified1376_0013 : state1376_0013.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0014 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,0)],[0,4,5,6,7],632389632⟩

private theorem verified1376_0014 : state1376_0014.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0015 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,7)],[0,4,5,6,7],649715712⟩

private theorem verified1376_0015 : state1376_0015.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0016 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],498696192⟩

private def saved1376_0016 : PriceSearch.Saved ledger1376 ranks1376 :=
  PriceSearch.Saved.insert state1376_0006 verified1376_0006 (
    PriceSearch.Saved.insert state1376_0007 verified1376_0007 (
    PriceSearch.Saved.insert state1376_0008 verified1376_0008 (
    PriceSearch.Saved.insert state1376_0009 verified1376_0009 (
    PriceSearch.Saved.insert state1376_0010 verified1376_0010 (
    PriceSearch.Saved.insert state1376_0011 verified1376_0011 (
    PriceSearch.Saved.insert state1376_0012 verified1376_0012 (
    PriceSearch.Saved.insert state1376_0013 verified1376_0013 (
    PriceSearch.Saved.insert state1376_0014 verified1376_0014 (
    PriceSearch.Saved.insert state1376_0015 verified1376_0015 (
    PriceSearch.Saved.empty ledger1376 ranks1376))))))))))

private theorem verified1376_0016 : state1376_0016.Tested ledger1376 ranks1376 :=
  saved1376_0016.completes state1376_0016 (by decide +kernel)

private def state1376_0017 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,10)],[0,2,4,5,6,7],443584512⟩

private theorem verified1376_0017 : state1376_0017.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0018 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],442294272⟩

private theorem verified1376_0018 : state1376_0018.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0019 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],442294272⟩

private theorem verified1376_0019 : state1376_0019.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0020 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],440573952⟩

private theorem verified1376_0020 : state1376_0020.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0021 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],439468032⟩

private theorem verified1376_0021 : state1376_0021.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0022 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],440573952⟩

private theorem verified1376_0022 : state1376_0022.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0023 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],439468032⟩

private theorem verified1376_0023 : state1376_0023.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0024 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],429023232⟩

private theorem verified1376_0024 : state1376_0024.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0025 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],427917312⟩

private theorem verified1376_0025 : state1376_0025.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0026 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,2)],[0,2,4,5,6,7],391483392⟩

private theorem verified1376_0026 : state1376_0026.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0027 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,8,2)],[0,2,4,5,6,7],386875392⟩

private theorem verified1376_0027 : state1376_0027.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0028 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,2)],[0,2,4,5,6,7],385277952⟩

private theorem verified1376_0028 : state1376_0028.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0029 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],264732672⟩

private def saved1376_0029 : PriceSearch.Saved ledger1376 ranks1376 :=
  PriceSearch.Saved.insert state1376_0016 verified1376_0016 (
    PriceSearch.Saved.insert state1376_0017 verified1376_0017 (
    PriceSearch.Saved.insert state1376_0018 verified1376_0018 (
    PriceSearch.Saved.insert state1376_0019 verified1376_0019 (
    PriceSearch.Saved.insert state1376_0020 verified1376_0020 (
    PriceSearch.Saved.insert state1376_0021 verified1376_0021 (
    PriceSearch.Saved.insert state1376_0022 verified1376_0022 (
    PriceSearch.Saved.insert state1376_0023 verified1376_0023 (
    PriceSearch.Saved.insert state1376_0024 verified1376_0024 (
    PriceSearch.Saved.insert state1376_0025 verified1376_0025 (
    PriceSearch.Saved.insert state1376_0026 verified1376_0026 (
    PriceSearch.Saved.insert state1376_0027 verified1376_0027 (
    PriceSearch.Saved.insert state1376_0028 verified1376_0028 (
    PriceSearch.Saved.empty ledger1376 ranks1376)))))))))))))

private theorem verified1376_0029 : state1376_0029.Tested ledger1376 ranks1376 :=
  saved1376_0029.completes state1376_0029 (by decide +kernel)

private def state1376_0030 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,8)],[0,1,2,4,5,6,7],167903232⟩

private theorem verified1376_0030 : state1376_0030.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0031 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,3)],[0,1,2,4,5,6,7],175767552⟩

private theorem verified1376_0031 : state1376_0031.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0032 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,4)],[0,1,2,4,5,6,7],175767552⟩

private theorem verified1376_0032 : state1376_0032.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0033 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],172449792⟩

private theorem verified1376_0033 : state1376_0033.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0034 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,2)],[0,1,2,4,5,6,7],175767552⟩

private theorem verified1376_0034 : state1376_0034.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0035 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,5)],[0,1,2,4,5,6,7],170360832⟩

private theorem verified1376_0035 : state1376_0035.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0036 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,6)],[0,1,2,4,5,6,7],170360832⟩

private theorem verified1376_0036 : state1376_0036.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0037 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,7)],[0,1,2,4,5,6,7],170360832⟩

private theorem verified1376_0037 : state1376_0037.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0038 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,1)],[0,1,2,4,5,6,7],147996672⟩

private theorem verified1376_0038 : state1376_0038.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0039 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,1)],[0,1,2,4,5,6,7],149962752⟩

private theorem verified1376_0039 : state1376_0039.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0040 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],161021952⟩

private theorem verified1376_0040 : state1376_0040.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0041 : PriceSearch.SearchPosition := ⟨7,10,[(3,4,1)],[0,1,2,4,5,6,7],148733952⟩

private theorem verified1376_0041 : state1376_0041.Tested ledger1376 ranks1376 :=
  by decide +kernel

private def state1376_0042 : PriceSearch.SearchPosition := ledger1376.rootPosition

private def saved1376_0042 : PriceSearch.Saved ledger1376 ranks1376 :=
  PriceSearch.Saved.insert state1376_0029 verified1376_0029 (
    PriceSearch.Saved.insert state1376_0030 verified1376_0030 (
    PriceSearch.Saved.insert state1376_0031 verified1376_0031 (
    PriceSearch.Saved.insert state1376_0032 verified1376_0032 (
    PriceSearch.Saved.insert state1376_0033 verified1376_0033 (
    PriceSearch.Saved.insert state1376_0034 verified1376_0034 (
    PriceSearch.Saved.insert state1376_0035 verified1376_0035 (
    PriceSearch.Saved.insert state1376_0036 verified1376_0036 (
    PriceSearch.Saved.insert state1376_0037 verified1376_0037 (
    PriceSearch.Saved.insert state1376_0038 verified1376_0038 (
    PriceSearch.Saved.insert state1376_0039 verified1376_0039 (
    PriceSearch.Saved.insert state1376_0040 verified1376_0040 (
    PriceSearch.Saved.insert state1376_0041 verified1376_0041 (
    PriceSearch.Saved.empty ledger1376 ranks1376)))))))))))))

private theorem verified1376_0042 : state1376_0042.Tested ledger1376 ranks1376 :=
  saved1376_0042.completes state1376_0042 (by decide +kernel)

theorem covered1376 : ledger1376.Certificate :=
  ledger1376.certificate_search ranks1376 checkedHeader1376 verified1376_0042

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1383 : ledger1383.sortedSlot ranks1383 0=true :=
  by decide +kernel

private theorem ordered_1_1383 : ledger1383.sortedSlot ranks1383 1=true :=
  by decide +kernel

private theorem ordered_2_1383 : ledger1383.sortedSlot ranks1383 2=true :=
  by decide +kernel

private theorem ordered_3_1383 : ledger1383.sortedSlot ranks1383 3=true :=
  by decide +kernel

private theorem ordered_4_1383 : ledger1383.sortedSlot ranks1383 4=true :=
  by decide +kernel

private theorem ordered_5_1383 : ledger1383.sortedSlot ranks1383 5=true :=
  by decide +kernel

private theorem ordered_6_1383 : ledger1383.sortedSlot ranks1383 6=true :=
  by decide +kernel

private theorem ordered_7_1383 : ledger1383.sortedSlot ranks1383 7=true :=
  by decide +kernel

private theorem names_0_1383 : ledger1383.coveredSlot ranks1383 0=true :=
  by decide +kernel

private theorem names_1_1383 : ledger1383.coveredSlot ranks1383 1=true :=
  by decide +kernel

private theorem names_2_1383 : ledger1383.coveredSlot ranks1383 2=true :=
  by decide +kernel

private theorem names_3_1383 : ledger1383.coveredSlot ranks1383 3=true :=
  by decide +kernel

private theorem names_4_1383 : ledger1383.coveredSlot ranks1383 4=true :=
  by decide +kernel

private theorem names_5_1383 : ledger1383.coveredSlot ranks1383 5=true :=
  by decide +kernel

private theorem names_6_1383 : ledger1383.coveredSlot ranks1383 6=true :=
  by decide +kernel

private theorem names_7_1383 : ledger1383.coveredSlot ranks1383 7=true :=
  by decide +kernel

private theorem checkedSlots1383 : ledger1383.slotChecks ranks1383=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1383.sortedSlot ranks1383 u && ledger1383.coveredSlot ranks1383 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1383,names_0_1383⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1383,names_1_1383⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1383,names_2_1383⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1383,names_3_1383⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1383,names_4_1383⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1383,names_5_1383⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1383,names_6_1383⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1383,names_7_1383⟩)

private theorem pair0_2_1383 : ledger1383.rawTestPair ranks1383 0 2=true :=
  by decide +kernel

private theorem pair0_3_1383 : ledger1383.rawTestPair ranks1383 0 3=true :=
  by decide +kernel

private theorem pair0_4_1383 : ledger1383.rawTestPair ranks1383 0 4=true :=
  by decide +kernel

private theorem pair0_5_1383 : ledger1383.rawTestPair ranks1383 0 5=true :=
  by decide +kernel

private theorem pair0_6_1383 : ledger1383.rawTestPair ranks1383 0 6=true :=
  by decide +kernel

private theorem pair0_7_1383 : ledger1383.rawTestPair ranks1383 0 7=true :=
  by decide +kernel

private theorem pairs0_1383 : (List.finRange 8).all (ledger1383.rawTestPair ranks1383 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1383.rawTestPair ranks1383 0)
    (by decide +kernel) (by decide +kernel) pair0_2_1383 pair0_3_1383 pair0_4_1383 pair0_5_1383 pair0_6_1383 pair0_7_1383

private theorem pairs1_1383 : (List.finRange 8).all (ledger1383.rawTestPair ranks1383 1)=true :=
  by decide +kernel

private theorem pairs2_1383 : (List.finRange 8).all (ledger1383.rawTestPair ranks1383 2)=true :=
  by decide +kernel

private theorem pairs3_1383 : (List.finRange 8).all (ledger1383.rawTestPair ranks1383 3)=true :=
  by decide +kernel

private theorem pairs4_1383 : (List.finRange 8).all (ledger1383.rawTestPair ranks1383 4)=true :=
  by decide +kernel

private theorem pairs5_1383 : (List.finRange 8).all (ledger1383.rawTestPair ranks1383 5)=true :=
  by decide +kernel

private theorem pairs6_1383 : (List.finRange 8).all (ledger1383.rawTestPair ranks1383 6)=true :=
  by decide +kernel

private theorem pairs7_1383 : (List.finRange 8).all (ledger1383.rawTestPair ranks1383 7)=true :=
  by decide +kernel

private theorem tail_0_1383 : ledger1383.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1383 : ledger1383.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1383 : ledger1383.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1383 : ledger1383.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1383 : ledger1383.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1383 : ledger1383.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1383 : ledger1383.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1383 : ledger1383.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1383 : ledger1383.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1383 : ledger1383.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1383 : ledger1383.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1383 : ledger1383.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1383 : ledger1383.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1383 : ledger1383.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1383 : ledger1383.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1383 : ledger1383.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1383 : ledger1383.searchHeader ranks1383=true :=
  ledger1383.header_of_parts ranks1383 checkedSlots1383
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1383.rawTestPair ranks1383 u)) pairs0_1383 pairs1_1383 pairs2_1383 pairs3_1383 pairs4_1383 pairs5_1383 pairs6_1383 pairs7_1383)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1383.tailWindow) tail_0_1383 tail_1_1383 tail_2_1383 tail_3_1383 tail_4_1383 tail_5_1383 tail_6_1383 tail_7_1383 tail_8_1383 tail_9_1383 tail_10_1383 tail_11_1383 tail_12_1383 tail_13_1383 tail_14_1383 tail_15_1383)

theorem covered1383 : ledger1383.Certificate :=
  ledger1383.certificate_search ranks1383 checkedHeader1383 (by decide +kernel)

private theorem ordered_0_1385 : ledger1385.sortedSlot ranks1385 0=true :=
  by decide +kernel

private theorem ordered_1_1385 : ledger1385.sortedSlot ranks1385 1=true :=
  by decide +kernel

private theorem ordered_2_1385 : ledger1385.sortedSlot ranks1385 2=true :=
  by decide +kernel

private theorem ordered_3_1385 : ledger1385.sortedSlot ranks1385 3=true :=
  by decide +kernel

private theorem ordered_4_1385 : ledger1385.sortedSlot ranks1385 4=true :=
  by decide +kernel

private theorem ordered_5_1385 : ledger1385.sortedSlot ranks1385 5=true :=
  by decide +kernel

private theorem ordered_6_1385 : ledger1385.sortedSlot ranks1385 6=true :=
  by decide +kernel

private theorem ordered_7_1385 : ledger1385.sortedSlot ranks1385 7=true :=
  by decide +kernel

private theorem names_0_1385 : ledger1385.coveredSlot ranks1385 0=true :=
  by decide +kernel

private theorem names_1_1385 : ledger1385.coveredSlot ranks1385 1=true :=
  by decide +kernel

private theorem names_2_1385 : ledger1385.coveredSlot ranks1385 2=true :=
  by decide +kernel

private theorem names_3_1385 : ledger1385.coveredSlot ranks1385 3=true :=
  by decide +kernel

private theorem names_4_1385 : ledger1385.coveredSlot ranks1385 4=true :=
  by decide +kernel

private theorem names_5_1385 : ledger1385.coveredSlot ranks1385 5=true :=
  by decide +kernel

private theorem names_6_1385 : ledger1385.coveredSlot ranks1385 6=true :=
  by decide +kernel

private theorem names_7_1385 : ledger1385.coveredSlot ranks1385 7=true :=
  by decide +kernel

private theorem checkedSlots1385 : ledger1385.slotChecks ranks1385=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1385.sortedSlot ranks1385 u && ledger1385.coveredSlot ranks1385 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1385,names_0_1385⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1385,names_1_1385⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1385,names_2_1385⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1385,names_3_1385⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1385,names_4_1385⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1385,names_5_1385⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1385,names_6_1385⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1385,names_7_1385⟩)

private theorem pair0_1_1385 : ledger1385.rawTestPair ranks1385 0 1=true :=
  by decide +kernel

private theorem pair0_2_1385 : ledger1385.rawTestPair ranks1385 0 2=true :=
  by decide +kernel

private theorem pair0_3_1385 : ledger1385.rawTestPair ranks1385 0 3=true :=
  by decide +kernel

private theorem pair0_4_1385 : ledger1385.rawTestPair ranks1385 0 4=true :=
  by decide +kernel

private theorem pair0_5_1385 : ledger1385.rawTestPair ranks1385 0 5=true :=
  by decide +kernel

private theorem pair0_6_1385 : ledger1385.rawTestPair ranks1385 0 6=true :=
  by decide +kernel

private theorem pair0_7_1385 : ledger1385.rawTestPair ranks1385 0 7=true :=
  by decide +kernel

private theorem pairs0_1385 : (List.finRange 8).all (ledger1385.rawTestPair ranks1385 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1385.rawTestPair ranks1385 0)
    (by decide +kernel) pair0_1_1385 pair0_2_1385 pair0_3_1385 pair0_4_1385 pair0_5_1385 pair0_6_1385 pair0_7_1385

private theorem pairs1_1385 : (List.finRange 8).all (ledger1385.rawTestPair ranks1385 1)=true :=
  by decide +kernel

private theorem pairs2_1385 : (List.finRange 8).all (ledger1385.rawTestPair ranks1385 2)=true :=
  by decide +kernel

private theorem pairs3_1385 : (List.finRange 8).all (ledger1385.rawTestPair ranks1385 3)=true :=
  by decide +kernel

private theorem pairs4_1385 : (List.finRange 8).all (ledger1385.rawTestPair ranks1385 4)=true :=
  by decide +kernel

private theorem pairs5_1385 : (List.finRange 8).all (ledger1385.rawTestPair ranks1385 5)=true :=
  by decide +kernel

private theorem pairs6_1385 : (List.finRange 8).all (ledger1385.rawTestPair ranks1385 6)=true :=
  by decide +kernel

private theorem pairs7_1385 : (List.finRange 8).all (ledger1385.rawTestPair ranks1385 7)=true :=
  by decide +kernel

private theorem tail_0_1385 : ledger1385.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1385 : ledger1385.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1385 : ledger1385.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1385 : ledger1385.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1385 : ledger1385.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1385 : ledger1385.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1385 : ledger1385.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1385 : ledger1385.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1385 : ledger1385.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1385 : ledger1385.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1385 : ledger1385.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1385 : ledger1385.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1385 : ledger1385.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1385 : ledger1385.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1385 : ledger1385.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1385 : ledger1385.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1385 : ledger1385.searchHeader ranks1385=true :=
  ledger1385.header_of_parts ranks1385 checkedSlots1385
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1385.rawTestPair ranks1385 u)) pairs0_1385 pairs1_1385 pairs2_1385 pairs3_1385 pairs4_1385 pairs5_1385 pairs6_1385 pairs7_1385)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1385.tailWindow) tail_0_1385 tail_1_1385 tail_2_1385 tail_3_1385 tail_4_1385 tail_5_1385 tail_6_1385 tail_7_1385 tail_8_1385 tail_9_1385 tail_10_1385 tail_11_1385 tail_12_1385 tail_13_1385 tail_14_1385 tail_15_1385)

theorem covered1385 : ledger1385.Certificate :=
  ledger1385.certificate_search ranks1385 checkedHeader1385 (by decide +kernel)

private theorem ordered_0_1390 : ledger1390.sortedSlot ranks1390 0=true :=
  by decide +kernel

private theorem ordered_1_1390 : ledger1390.sortedSlot ranks1390 1=true :=
  by decide +kernel

private theorem ordered_2_1390 : ledger1390.sortedSlot ranks1390 2=true :=
  by decide +kernel

private theorem ordered_3_1390 : ledger1390.sortedSlot ranks1390 3=true :=
  by decide +kernel

private theorem ordered_4_1390 : ledger1390.sortedSlot ranks1390 4=true :=
  by decide +kernel

private theorem ordered_5_1390 : ledger1390.sortedSlot ranks1390 5=true :=
  by decide +kernel

private theorem ordered_6_1390 : ledger1390.sortedSlot ranks1390 6=true :=
  by decide +kernel

private theorem ordered_7_1390 : ledger1390.sortedSlot ranks1390 7=true :=
  by decide +kernel

private theorem names_0_1390 : ledger1390.coveredSlot ranks1390 0=true :=
  by decide +kernel

private theorem names_1_1390 : ledger1390.coveredSlot ranks1390 1=true :=
  by decide +kernel

private theorem names_2_1390 : ledger1390.coveredSlot ranks1390 2=true :=
  by decide +kernel

private theorem names_3_1390 : ledger1390.coveredSlot ranks1390 3=true :=
  by decide +kernel

private theorem names_4_1390 : ledger1390.coveredSlot ranks1390 4=true :=
  by decide +kernel

private theorem names_5_1390 : ledger1390.coveredSlot ranks1390 5=true :=
  by decide +kernel

private theorem names_6_1390 : ledger1390.coveredSlot ranks1390 6=true :=
  by decide +kernel

private theorem names_7_1390 : ledger1390.coveredSlot ranks1390 7=true :=
  by decide +kernel

private theorem checkedSlots1390 : ledger1390.slotChecks ranks1390=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1390.sortedSlot ranks1390 u && ledger1390.coveredSlot ranks1390 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1390,names_0_1390⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1390,names_1_1390⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1390,names_2_1390⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1390,names_3_1390⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1390,names_4_1390⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1390,names_5_1390⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1390,names_6_1390⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1390,names_7_1390⟩)

private theorem pair0_1_1390 : ledger1390.rawTestPair ranks1390 0 1=true :=
  by decide +kernel

private theorem pair0_2_1390 : ledger1390.rawTestPair ranks1390 0 2=true :=
  by decide +kernel

private theorem pair0_4_1390 : ledger1390.rawTestPair ranks1390 0 4=true :=
  by decide +kernel

private theorem pair0_5_1390 : ledger1390.rawTestPair ranks1390 0 5=true :=
  by decide +kernel

private theorem pair0_6_1390 : ledger1390.rawTestPair ranks1390 0 6=true :=
  by decide +kernel

private theorem pair0_7_1390 : ledger1390.rawTestPair ranks1390 0 7=true :=
  by decide +kernel

private theorem pairs0_1390 : (List.finRange 8).all (ledger1390.rawTestPair ranks1390 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1390.rawTestPair ranks1390 0)
    (by decide +kernel) pair0_1_1390 pair0_2_1390 (by decide +kernel) pair0_4_1390 pair0_5_1390 pair0_6_1390 pair0_7_1390

private theorem pairs1_1390 : (List.finRange 8).all (ledger1390.rawTestPair ranks1390 1)=true :=
  by decide +kernel

private theorem pairs2_1390 : (List.finRange 8).all (ledger1390.rawTestPair ranks1390 2)=true :=
  by decide +kernel

private theorem pairs3_1390 : (List.finRange 8).all (ledger1390.rawTestPair ranks1390 3)=true :=
  by decide +kernel

private theorem pairs4_1390 : (List.finRange 8).all (ledger1390.rawTestPair ranks1390 4)=true :=
  by decide +kernel

private theorem pairs5_1390 : (List.finRange 8).all (ledger1390.rawTestPair ranks1390 5)=true :=
  by decide +kernel

private theorem pairs6_1390 : (List.finRange 8).all (ledger1390.rawTestPair ranks1390 6)=true :=
  by decide +kernel

private theorem pairs7_1390 : (List.finRange 8).all (ledger1390.rawTestPair ranks1390 7)=true :=
  by decide +kernel

private theorem tail_0_1390 : ledger1390.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1390 : ledger1390.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1390 : ledger1390.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1390 : ledger1390.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1390 : ledger1390.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1390 : ledger1390.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1390 : ledger1390.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1390 : ledger1390.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1390 : ledger1390.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1390 : ledger1390.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1390 : ledger1390.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1390 : ledger1390.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1390 : ledger1390.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1390 : ledger1390.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1390 : ledger1390.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1390 : ledger1390.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1390 : ledger1390.searchHeader ranks1390=true :=
  ledger1390.header_of_parts ranks1390 checkedSlots1390
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1390.rawTestPair ranks1390 u)) pairs0_1390 pairs1_1390 pairs2_1390 pairs3_1390 pairs4_1390 pairs5_1390 pairs6_1390 pairs7_1390)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1390.tailWindow) tail_0_1390 tail_1_1390 tail_2_1390 tail_3_1390 tail_4_1390 tail_5_1390 tail_6_1390 tail_7_1390 tail_8_1390 tail_9_1390 tail_10_1390 tail_11_1390 tail_12_1390 tail_13_1390 tail_14_1390 tail_15_1390)

theorem covered1390 : ledger1390.Certificate :=
  ledger1390.certificate_search ranks1390 checkedHeader1390 (by decide +kernel)

private theorem ordered_0_1377 : ledger1377.sortedSlot ranks1377 0=true :=
  by decide +kernel

private theorem ordered_1_1377 : ledger1377.sortedSlot ranks1377 1=true :=
  by decide +kernel

private theorem ordered_2_1377 : ledger1377.sortedSlot ranks1377 2=true :=
  by decide +kernel

private theorem ordered_3_1377 : ledger1377.sortedSlot ranks1377 3=true :=
  by decide +kernel

private theorem ordered_4_1377 : ledger1377.sortedSlot ranks1377 4=true :=
  by decide +kernel

private theorem ordered_5_1377 : ledger1377.sortedSlot ranks1377 5=true :=
  by decide +kernel

private theorem ordered_6_1377 : ledger1377.sortedSlot ranks1377 6=true :=
  by decide +kernel

private theorem ordered_7_1377 : ledger1377.sortedSlot ranks1377 7=true :=
  by decide +kernel

private theorem names_0_1377 : ledger1377.coveredSlot ranks1377 0=true :=
  by decide +kernel

private theorem names_1_1377 : ledger1377.coveredSlot ranks1377 1=true :=
  by decide +kernel

private theorem names_2_1377 : ledger1377.coveredSlot ranks1377 2=true :=
  by decide +kernel

private theorem names_3_1377 : ledger1377.coveredSlot ranks1377 3=true :=
  by decide +kernel

private theorem names_4_1377 : ledger1377.coveredSlot ranks1377 4=true :=
  by decide +kernel

private theorem names_5_1377 : ledger1377.coveredSlot ranks1377 5=true :=
  by decide +kernel

private theorem names_6_1377 : ledger1377.coveredSlot ranks1377 6=true :=
  by decide +kernel

private theorem names_7_1377 : ledger1377.coveredSlot ranks1377 7=true :=
  by decide +kernel

private theorem checkedSlots1377 : ledger1377.slotChecks ranks1377=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1377.sortedSlot ranks1377 u && ledger1377.coveredSlot ranks1377 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1377,names_0_1377⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1377,names_1_1377⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1377,names_2_1377⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1377,names_3_1377⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1377,names_4_1377⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1377,names_5_1377⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1377,names_6_1377⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1377,names_7_1377⟩)

private theorem pair0_1_1377 : ledger1377.rawTestPair ranks1377 0 1=true :=
  by decide +kernel

private theorem pair0_2_1377 : ledger1377.rawTestPair ranks1377 0 2=true :=
  by decide +kernel

private theorem pair0_3_1377 : ledger1377.rawTestPair ranks1377 0 3=true :=
  by decide +kernel

private theorem pair0_4_1377 : ledger1377.rawTestPair ranks1377 0 4=true :=
  by decide +kernel

private theorem pair0_5_1377 : ledger1377.rawTestPair ranks1377 0 5=true :=
  by decide +kernel

private theorem pair0_6_1377 : ledger1377.rawTestPair ranks1377 0 6=true :=
  by decide +kernel

private theorem pair0_7_1377 : ledger1377.rawTestPair ranks1377 0 7=true :=
  by decide +kernel

private theorem pairs0_1377 : (List.finRange 8).all (ledger1377.rawTestPair ranks1377 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1377.rawTestPair ranks1377 0)
    (by decide +kernel) pair0_1_1377 pair0_2_1377 pair0_3_1377 pair0_4_1377 pair0_5_1377 pair0_6_1377 pair0_7_1377

private theorem pairs1_1377 : (List.finRange 8).all (ledger1377.rawTestPair ranks1377 1)=true :=
  by decide +kernel

private theorem pairs2_1377 : (List.finRange 8).all (ledger1377.rawTestPair ranks1377 2)=true :=
  by decide +kernel

private theorem pairs3_1377 : (List.finRange 8).all (ledger1377.rawTestPair ranks1377 3)=true :=
  by decide +kernel

private theorem pairs4_1377 : (List.finRange 8).all (ledger1377.rawTestPair ranks1377 4)=true :=
  by decide +kernel

private theorem pairs5_1377 : (List.finRange 8).all (ledger1377.rawTestPair ranks1377 5)=true :=
  by decide +kernel

private theorem pairs6_1377 : (List.finRange 8).all (ledger1377.rawTestPair ranks1377 6)=true :=
  by decide +kernel

private theorem pairs7_1377 : (List.finRange 8).all (ledger1377.rawTestPair ranks1377 7)=true :=
  by decide +kernel

private theorem tail_0_1377 : ledger1377.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1377 : ledger1377.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1377 : ledger1377.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1377 : ledger1377.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1377 : ledger1377.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1377 : ledger1377.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1377 : ledger1377.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1377 : ledger1377.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1377 : ledger1377.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1377 : ledger1377.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1377 : ledger1377.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1377 : ledger1377.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1377 : ledger1377.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1377 : ledger1377.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1377 : ledger1377.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1377 : ledger1377.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1377 : ledger1377.searchHeader ranks1377=true :=
  ledger1377.header_of_parts ranks1377 checkedSlots1377
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1377.rawTestPair ranks1377 u)) pairs0_1377 pairs1_1377 pairs2_1377 pairs3_1377 pairs4_1377 pairs5_1377 pairs6_1377 pairs7_1377)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1377.tailWindow) tail_0_1377 tail_1_1377 tail_2_1377 tail_3_1377 tail_4_1377 tail_5_1377 tail_6_1377 tail_7_1377 tail_8_1377 tail_9_1377 tail_10_1377 tail_11_1377 tail_12_1377 tail_13_1377 tail_14_1377 tail_15_1377)

theorem covered1377 : ledger1377.Certificate :=
  ledger1377.certificate_search ranks1377 checkedHeader1377 (by decide +kernel)

private theorem ordered_0_1379 : ledger1379.sortedSlot ranks1379 0=true :=
  by decide +kernel

private theorem ordered_1_1379 : ledger1379.sortedSlot ranks1379 1=true :=
  by decide +kernel

private theorem ordered_2_1379 : ledger1379.sortedSlot ranks1379 2=true :=
  by decide +kernel

private theorem ordered_3_1379 : ledger1379.sortedSlot ranks1379 3=true :=
  by decide +kernel

private theorem ordered_4_1379 : ledger1379.sortedSlot ranks1379 4=true :=
  by decide +kernel

private theorem ordered_5_1379 : ledger1379.sortedSlot ranks1379 5=true :=
  by decide +kernel

private theorem ordered_6_1379 : ledger1379.sortedSlot ranks1379 6=true :=
  by decide +kernel

private theorem ordered_7_1379 : ledger1379.sortedSlot ranks1379 7=true :=
  by decide +kernel

private theorem names_0_1379 : ledger1379.coveredSlot ranks1379 0=true :=
  by decide +kernel

private theorem names_1_1379 : ledger1379.coveredSlot ranks1379 1=true :=
  by decide +kernel

private theorem names_2_1379 : ledger1379.coveredSlot ranks1379 2=true :=
  by decide +kernel

private theorem names_3_1379 : ledger1379.coveredSlot ranks1379 3=true :=
  by decide +kernel

private theorem names_4_1379 : ledger1379.coveredSlot ranks1379 4=true :=
  by decide +kernel

private theorem names_5_1379 : ledger1379.coveredSlot ranks1379 5=true :=
  by decide +kernel

private theorem names_6_1379 : ledger1379.coveredSlot ranks1379 6=true :=
  by decide +kernel

private theorem names_7_1379 : ledger1379.coveredSlot ranks1379 7=true :=
  by decide +kernel

private theorem checkedSlots1379 : ledger1379.slotChecks ranks1379=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1379.sortedSlot ranks1379 u && ledger1379.coveredSlot ranks1379 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1379,names_0_1379⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1379,names_1_1379⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1379,names_2_1379⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1379,names_3_1379⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1379,names_4_1379⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1379,names_5_1379⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1379,names_6_1379⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1379,names_7_1379⟩)

private theorem pair0_1_1379 : ledger1379.rawTestPair ranks1379 0 1=true :=
  by decide +kernel

private theorem pair0_2_1379 : ledger1379.rawTestPair ranks1379 0 2=true :=
  by decide +kernel

private theorem pair0_3_1379 : ledger1379.rawTestPair ranks1379 0 3=true :=
  by decide +kernel

private theorem pair0_4_1379 : ledger1379.rawTestPair ranks1379 0 4=true :=
  by decide +kernel

private theorem pair0_5_1379 : ledger1379.rawTestPair ranks1379 0 5=true :=
  by decide +kernel

private theorem pair0_6_1379 : ledger1379.rawTestPair ranks1379 0 6=true :=
  by decide +kernel

private theorem pair0_7_1379 : ledger1379.rawTestPair ranks1379 0 7=true :=
  by decide +kernel

private theorem pairs0_1379 : (List.finRange 8).all (ledger1379.rawTestPair ranks1379 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1379.rawTestPair ranks1379 0)
    (by decide +kernel) pair0_1_1379 pair0_2_1379 pair0_3_1379 pair0_4_1379 pair0_5_1379 pair0_6_1379 pair0_7_1379

private theorem pairs1_1379 : (List.finRange 8).all (ledger1379.rawTestPair ranks1379 1)=true :=
  by decide +kernel

private theorem pairs2_1379 : (List.finRange 8).all (ledger1379.rawTestPair ranks1379 2)=true :=
  by decide +kernel

private theorem pairs3_1379 : (List.finRange 8).all (ledger1379.rawTestPair ranks1379 3)=true :=
  by decide +kernel

private theorem pairs4_1379 : (List.finRange 8).all (ledger1379.rawTestPair ranks1379 4)=true :=
  by decide +kernel

private theorem pairs5_1379 : (List.finRange 8).all (ledger1379.rawTestPair ranks1379 5)=true :=
  by decide +kernel

private theorem pairs6_1379 : (List.finRange 8).all (ledger1379.rawTestPair ranks1379 6)=true :=
  by decide +kernel

private theorem pairs7_1379 : (List.finRange 8).all (ledger1379.rawTestPair ranks1379 7)=true :=
  by decide +kernel

private theorem tail_0_1379 : ledger1379.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1379 : ledger1379.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1379 : ledger1379.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1379 : ledger1379.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1379 : ledger1379.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1379 : ledger1379.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1379 : ledger1379.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1379 : ledger1379.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1379 : ledger1379.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1379 : ledger1379.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1379 : ledger1379.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1379 : ledger1379.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1379 : ledger1379.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1379 : ledger1379.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1379 : ledger1379.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1379 : ledger1379.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1379 : ledger1379.searchHeader ranks1379=true :=
  ledger1379.header_of_parts ranks1379 checkedSlots1379
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1379.rawTestPair ranks1379 u)) pairs0_1379 pairs1_1379 pairs2_1379 pairs3_1379 pairs4_1379 pairs5_1379 pairs6_1379 pairs7_1379)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1379.tailWindow) tail_0_1379 tail_1_1379 tail_2_1379 tail_3_1379 tail_4_1379 tail_5_1379 tail_6_1379 tail_7_1379 tail_8_1379 tail_9_1379 tail_10_1379 tail_11_1379 tail_12_1379 tail_13_1379 tail_14_1379 tail_15_1379)

theorem covered1379 : ledger1379.Certificate :=
  ledger1379.certificate_search ranks1379 checkedHeader1379 (by decide +kernel)

private theorem ordered_0_1380 : ledger1380.sortedSlot ranks1380 0=true :=
  by decide +kernel

private theorem ordered_1_1380 : ledger1380.sortedSlot ranks1380 1=true :=
  by decide +kernel

private theorem ordered_2_1380 : ledger1380.sortedSlot ranks1380 2=true :=
  by decide +kernel

private theorem ordered_3_1380 : ledger1380.sortedSlot ranks1380 3=true :=
  by decide +kernel

private theorem ordered_4_1380 : ledger1380.sortedSlot ranks1380 4=true :=
  by decide +kernel

private theorem ordered_5_1380 : ledger1380.sortedSlot ranks1380 5=true :=
  by decide +kernel

private theorem ordered_6_1380 : ledger1380.sortedSlot ranks1380 6=true :=
  by decide +kernel

private theorem ordered_7_1380 : ledger1380.sortedSlot ranks1380 7=true :=
  by decide +kernel

private theorem names_0_1380 : ledger1380.coveredSlot ranks1380 0=true :=
  by decide +kernel

private theorem names_1_1380 : ledger1380.coveredSlot ranks1380 1=true :=
  by decide +kernel

private theorem names_2_1380 : ledger1380.coveredSlot ranks1380 2=true :=
  by decide +kernel

private theorem names_3_1380 : ledger1380.coveredSlot ranks1380 3=true :=
  by decide +kernel

private theorem names_4_1380 : ledger1380.coveredSlot ranks1380 4=true :=
  by decide +kernel

private theorem names_5_1380 : ledger1380.coveredSlot ranks1380 5=true :=
  by decide +kernel

private theorem names_6_1380 : ledger1380.coveredSlot ranks1380 6=true :=
  by decide +kernel

private theorem names_7_1380 : ledger1380.coveredSlot ranks1380 7=true :=
  by decide +kernel

private theorem checkedSlots1380 : ledger1380.slotChecks ranks1380=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1380.sortedSlot ranks1380 u && ledger1380.coveredSlot ranks1380 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1380,names_0_1380⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1380,names_1_1380⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1380,names_2_1380⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1380,names_3_1380⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1380,names_4_1380⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1380,names_5_1380⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1380,names_6_1380⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1380,names_7_1380⟩)

private theorem pair0_1_1380 : ledger1380.rawTestPair ranks1380 0 1=true :=
  by decide +kernel

private theorem pair0_2_1380 : ledger1380.rawTestPair ranks1380 0 2=true :=
  by decide +kernel

private theorem pair0_3_1380 : ledger1380.rawTestPair ranks1380 0 3=true :=
  by decide +kernel

private theorem pair0_4_1380 : ledger1380.rawTestPair ranks1380 0 4=true :=
  by decide +kernel

private theorem pair0_5_1380 : ledger1380.rawTestPair ranks1380 0 5=true :=
  by decide +kernel

private theorem pair0_6_1380 : ledger1380.rawTestPair ranks1380 0 6=true :=
  by decide +kernel

private theorem pair0_7_1380 : ledger1380.rawTestPair ranks1380 0 7=true :=
  by decide +kernel

private theorem pairs0_1380 : (List.finRange 8).all (ledger1380.rawTestPair ranks1380 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1380.rawTestPair ranks1380 0)
    (by decide +kernel) pair0_1_1380 pair0_2_1380 pair0_3_1380 pair0_4_1380 pair0_5_1380 pair0_6_1380 pair0_7_1380

private theorem pairs1_1380 : (List.finRange 8).all (ledger1380.rawTestPair ranks1380 1)=true :=
  by decide +kernel

private theorem pairs2_1380 : (List.finRange 8).all (ledger1380.rawTestPair ranks1380 2)=true :=
  by decide +kernel

private theorem pairs3_1380 : (List.finRange 8).all (ledger1380.rawTestPair ranks1380 3)=true :=
  by decide +kernel

private theorem pairs4_1380 : (List.finRange 8).all (ledger1380.rawTestPair ranks1380 4)=true :=
  by decide +kernel

private theorem pairs5_1380 : (List.finRange 8).all (ledger1380.rawTestPair ranks1380 5)=true :=
  by decide +kernel

private theorem pairs6_1380 : (List.finRange 8).all (ledger1380.rawTestPair ranks1380 6)=true :=
  by decide +kernel

private theorem pairs7_1380 : (List.finRange 8).all (ledger1380.rawTestPair ranks1380 7)=true :=
  by decide +kernel

private theorem tail_0_1380 : ledger1380.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1380 : ledger1380.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1380 : ledger1380.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1380 : ledger1380.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1380 : ledger1380.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1380 : ledger1380.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1380 : ledger1380.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1380 : ledger1380.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1380 : ledger1380.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1380 : ledger1380.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1380 : ledger1380.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1380 : ledger1380.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1380 : ledger1380.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1380 : ledger1380.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1380 : ledger1380.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1380 : ledger1380.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1380 : ledger1380.searchHeader ranks1380=true :=
  ledger1380.header_of_parts ranks1380 checkedSlots1380
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1380.rawTestPair ranks1380 u)) pairs0_1380 pairs1_1380 pairs2_1380 pairs3_1380 pairs4_1380 pairs5_1380 pairs6_1380 pairs7_1380)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1380.tailWindow) tail_0_1380 tail_1_1380 tail_2_1380 tail_3_1380 tail_4_1380 tail_5_1380 tail_6_1380 tail_7_1380 tail_8_1380 tail_9_1380 tail_10_1380 tail_11_1380 tail_12_1380 tail_13_1380 tail_14_1380 tail_15_1380)

theorem covered1380 : ledger1380.Certificate :=
  ledger1380.certificate_search ranks1380 checkedHeader1380 (by decide +kernel)

private theorem ordered_0_1381 : ledger1381.sortedSlot ranks1381 0=true :=
  by decide +kernel

private theorem ordered_1_1381 : ledger1381.sortedSlot ranks1381 1=true :=
  by decide +kernel

private theorem ordered_2_1381 : ledger1381.sortedSlot ranks1381 2=true :=
  by decide +kernel

private theorem ordered_3_1381 : ledger1381.sortedSlot ranks1381 3=true :=
  by decide +kernel

private theorem ordered_4_1381 : ledger1381.sortedSlot ranks1381 4=true :=
  by decide +kernel

private theorem ordered_5_1381 : ledger1381.sortedSlot ranks1381 5=true :=
  by decide +kernel

private theorem ordered_6_1381 : ledger1381.sortedSlot ranks1381 6=true :=
  by decide +kernel

private theorem ordered_7_1381 : ledger1381.sortedSlot ranks1381 7=true :=
  by decide +kernel

private theorem names_0_1381 : ledger1381.coveredSlot ranks1381 0=true :=
  by decide +kernel

private theorem names_1_1381 : ledger1381.coveredSlot ranks1381 1=true :=
  by decide +kernel

private theorem names_2_1381 : ledger1381.coveredSlot ranks1381 2=true :=
  by decide +kernel

private theorem names_3_1381 : ledger1381.coveredSlot ranks1381 3=true :=
  by decide +kernel

private theorem names_4_1381 : ledger1381.coveredSlot ranks1381 4=true :=
  by decide +kernel

private theorem names_5_1381 : ledger1381.coveredSlot ranks1381 5=true :=
  by decide +kernel

private theorem names_6_1381 : ledger1381.coveredSlot ranks1381 6=true :=
  by decide +kernel

private theorem names_7_1381 : ledger1381.coveredSlot ranks1381 7=true :=
  by decide +kernel

private theorem checkedSlots1381 : ledger1381.slotChecks ranks1381=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1381.sortedSlot ranks1381 u && ledger1381.coveredSlot ranks1381 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1381,names_0_1381⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1381,names_1_1381⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1381,names_2_1381⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1381,names_3_1381⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1381,names_4_1381⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1381,names_5_1381⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1381,names_6_1381⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1381,names_7_1381⟩)

private theorem pair0_1_1381 : ledger1381.rawTestPair ranks1381 0 1=true :=
  by decide +kernel

private theorem pair0_2_1381 : ledger1381.rawTestPair ranks1381 0 2=true :=
  by decide +kernel

private theorem pair0_3_1381 : ledger1381.rawTestPair ranks1381 0 3=true :=
  by decide +kernel

private theorem pair0_4_1381 : ledger1381.rawTestPair ranks1381 0 4=true :=
  by decide +kernel

private theorem pair0_5_1381 : ledger1381.rawTestPair ranks1381 0 5=true :=
  by decide +kernel

private theorem pair0_6_1381 : ledger1381.rawTestPair ranks1381 0 6=true :=
  by decide +kernel

private theorem pair0_7_1381 : ledger1381.rawTestPair ranks1381 0 7=true :=
  by decide +kernel

private theorem pairs0_1381 : (List.finRange 8).all (ledger1381.rawTestPair ranks1381 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1381.rawTestPair ranks1381 0)
    (by decide +kernel) pair0_1_1381 pair0_2_1381 pair0_3_1381 pair0_4_1381 pair0_5_1381 pair0_6_1381 pair0_7_1381

private theorem pairs1_1381 : (List.finRange 8).all (ledger1381.rawTestPair ranks1381 1)=true :=
  by decide +kernel

private theorem pairs2_1381 : (List.finRange 8).all (ledger1381.rawTestPair ranks1381 2)=true :=
  by decide +kernel

private theorem pairs3_1381 : (List.finRange 8).all (ledger1381.rawTestPair ranks1381 3)=true :=
  by decide +kernel

private theorem pairs4_1381 : (List.finRange 8).all (ledger1381.rawTestPair ranks1381 4)=true :=
  by decide +kernel

private theorem pairs5_1381 : (List.finRange 8).all (ledger1381.rawTestPair ranks1381 5)=true :=
  by decide +kernel

private theorem pairs6_1381 : (List.finRange 8).all (ledger1381.rawTestPair ranks1381 6)=true :=
  by decide +kernel

private theorem pairs7_1381 : (List.finRange 8).all (ledger1381.rawTestPair ranks1381 7)=true :=
  by decide +kernel

private theorem tail_0_1381 : ledger1381.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1381 : ledger1381.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1381 : ledger1381.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1381 : ledger1381.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1381 : ledger1381.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1381 : ledger1381.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1381 : ledger1381.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1381 : ledger1381.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1381 : ledger1381.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1381 : ledger1381.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1381 : ledger1381.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1381 : ledger1381.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1381 : ledger1381.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1381 : ledger1381.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1381 : ledger1381.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1381 : ledger1381.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1381 : ledger1381.searchHeader ranks1381=true :=
  ledger1381.header_of_parts ranks1381 checkedSlots1381
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1381.rawTestPair ranks1381 u)) pairs0_1381 pairs1_1381 pairs2_1381 pairs3_1381 pairs4_1381 pairs5_1381 pairs6_1381 pairs7_1381)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1381.tailWindow) tail_0_1381 tail_1_1381 tail_2_1381 tail_3_1381 tail_4_1381 tail_5_1381 tail_6_1381 tail_7_1381 tail_8_1381 tail_9_1381 tail_10_1381 tail_11_1381 tail_12_1381 tail_13_1381 tail_14_1381 tail_15_1381)

private def state1381_0000 : PriceSearch.SearchPosition := ledger1381.rootPosition

private theorem verified1381_0000 : state1381_0000.Tested ledger1381 ranks1381 :=
  by decide +kernel

theorem covered1381 : ledger1381.Certificate :=
  ledger1381.certificate_search ranks1381 checkedHeader1381 verified1381_0000

private theorem ordered_0_1387 : ledger1387.sortedSlot ranks1387 0=true :=
  by decide +kernel

private theorem ordered_1_1387 : ledger1387.sortedSlot ranks1387 1=true :=
  by decide +kernel

private theorem ordered_2_1387 : ledger1387.sortedSlot ranks1387 2=true :=
  by decide +kernel

private theorem ordered_3_1387 : ledger1387.sortedSlot ranks1387 3=true :=
  by decide +kernel

private theorem ordered_4_1387 : ledger1387.sortedSlot ranks1387 4=true :=
  by decide +kernel

private theorem ordered_5_1387 : ledger1387.sortedSlot ranks1387 5=true :=
  by decide +kernel

private theorem ordered_6_1387 : ledger1387.sortedSlot ranks1387 6=true :=
  by decide +kernel

private theorem ordered_7_1387 : ledger1387.sortedSlot ranks1387 7=true :=
  by decide +kernel

private theorem names_0_1387 : ledger1387.coveredSlot ranks1387 0=true :=
  by decide +kernel

private theorem names_1_1387 : ledger1387.coveredSlot ranks1387 1=true :=
  by decide +kernel

private theorem names_2_1387 : ledger1387.coveredSlot ranks1387 2=true :=
  by decide +kernel

private theorem names_3_1387 : ledger1387.coveredSlot ranks1387 3=true :=
  by decide +kernel

private theorem names_4_1387 : ledger1387.coveredSlot ranks1387 4=true :=
  by decide +kernel

private theorem names_5_1387 : ledger1387.coveredSlot ranks1387 5=true :=
  by decide +kernel

private theorem names_6_1387 : ledger1387.coveredSlot ranks1387 6=true :=
  by decide +kernel

private theorem names_7_1387 : ledger1387.coveredSlot ranks1387 7=true :=
  by decide +kernel

private theorem checkedSlots1387 : ledger1387.slotChecks ranks1387=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1387.sortedSlot ranks1387 u && ledger1387.coveredSlot ranks1387 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1387,names_0_1387⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1387,names_1_1387⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1387,names_2_1387⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1387,names_3_1387⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1387,names_4_1387⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1387,names_5_1387⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1387,names_6_1387⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1387,names_7_1387⟩)

private theorem pair0_1_1387 : ledger1387.rawTestPair ranks1387 0 1=true :=
  by decide +kernel

private theorem pair0_2_1387 : ledger1387.rawTestPair ranks1387 0 2=true :=
  by decide +kernel

private theorem pair0_3_1387 : ledger1387.rawTestPair ranks1387 0 3=true :=
  by decide +kernel

private theorem pair0_4_1387 : ledger1387.rawTestPair ranks1387 0 4=true :=
  by decide +kernel

private theorem pair0_5_1387 : ledger1387.rawTestPair ranks1387 0 5=true :=
  by decide +kernel

private theorem pair0_6_1387 : ledger1387.rawTestPair ranks1387 0 6=true :=
  by decide +kernel

private theorem pair0_7_1387 : ledger1387.rawTestPair ranks1387 0 7=true :=
  by decide +kernel

private theorem pairs0_1387 : (List.finRange 8).all (ledger1387.rawTestPair ranks1387 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1387.rawTestPair ranks1387 0)
    (by decide +kernel) pair0_1_1387 pair0_2_1387 pair0_3_1387 pair0_4_1387 pair0_5_1387 pair0_6_1387 pair0_7_1387

private theorem pairs1_1387 : (List.finRange 8).all (ledger1387.rawTestPair ranks1387 1)=true :=
  by decide +kernel

private theorem pairs2_1387 : (List.finRange 8).all (ledger1387.rawTestPair ranks1387 2)=true :=
  by decide +kernel

private theorem pairs3_1387 : (List.finRange 8).all (ledger1387.rawTestPair ranks1387 3)=true :=
  by decide +kernel

private theorem pairs4_1387 : (List.finRange 8).all (ledger1387.rawTestPair ranks1387 4)=true :=
  by decide +kernel

private theorem pairs5_1387 : (List.finRange 8).all (ledger1387.rawTestPair ranks1387 5)=true :=
  by decide +kernel

private theorem pairs6_1387 : (List.finRange 8).all (ledger1387.rawTestPair ranks1387 6)=true :=
  by decide +kernel

private theorem pairs7_1387 : (List.finRange 8).all (ledger1387.rawTestPair ranks1387 7)=true :=
  by decide +kernel

private theorem tail_0_1387 : ledger1387.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1387 : ledger1387.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1387 : ledger1387.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1387 : ledger1387.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1387 : ledger1387.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1387 : ledger1387.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1387 : ledger1387.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1387 : ledger1387.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1387 : ledger1387.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1387 : ledger1387.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1387 : ledger1387.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1387 : ledger1387.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1387 : ledger1387.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1387 : ledger1387.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1387 : ledger1387.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1387 : ledger1387.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1387 : ledger1387.searchHeader ranks1387=true :=
  ledger1387.header_of_parts ranks1387 checkedSlots1387
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1387.rawTestPair ranks1387 u)) pairs0_1387 pairs1_1387 pairs2_1387 pairs3_1387 pairs4_1387 pairs5_1387 pairs6_1387 pairs7_1387)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1387.tailWindow) tail_0_1387 tail_1_1387 tail_2_1387 tail_3_1387 tail_4_1387 tail_5_1387 tail_6_1387 tail_7_1387 tail_8_1387 tail_9_1387 tail_10_1387 tail_11_1387 tail_12_1387 tail_13_1387 tail_14_1387 tail_15_1387)

private def state1387_0000 : PriceSearch.SearchPosition := ledger1387.rootPosition

private theorem verified1387_0000 : state1387_0000.Tested ledger1387 ranks1387 :=
  by decide +kernel

theorem covered1387 : ledger1387.Certificate :=
  ledger1387.certificate_search ranks1387 checkedHeader1387 verified1387_0000

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1388 : ledger1388.sortedSlot ranks1388 0=true :=
  by decide +kernel

private theorem ordered_1_1388 : ledger1388.sortedSlot ranks1388 1=true :=
  by decide +kernel

private theorem ordered_2_1388 : ledger1388.sortedSlot ranks1388 2=true :=
  by decide +kernel

private theorem ordered_3_1388 : ledger1388.sortedSlot ranks1388 3=true :=
  by decide +kernel

private theorem ordered_4_1388 : ledger1388.sortedSlot ranks1388 4=true :=
  by decide +kernel

private theorem ordered_5_1388 : ledger1388.sortedSlot ranks1388 5=true :=
  by decide +kernel

private theorem ordered_6_1388 : ledger1388.sortedSlot ranks1388 6=true :=
  by decide +kernel

private theorem ordered_7_1388 : ledger1388.sortedSlot ranks1388 7=true :=
  by decide +kernel

private theorem names_0_1388 : ledger1388.coveredSlot ranks1388 0=true :=
  by decide +kernel

private theorem names_1_1388 : ledger1388.coveredSlot ranks1388 1=true :=
  by decide +kernel

private theorem names_2_1388 : ledger1388.coveredSlot ranks1388 2=true :=
  by decide +kernel

private theorem names_3_1388 : ledger1388.coveredSlot ranks1388 3=true :=
  by decide +kernel

private theorem names_4_1388 : ledger1388.coveredSlot ranks1388 4=true :=
  by decide +kernel

private theorem names_5_1388 : ledger1388.coveredSlot ranks1388 5=true :=
  by decide +kernel

private theorem names_6_1388 : ledger1388.coveredSlot ranks1388 6=true :=
  by decide +kernel

private theorem names_7_1388 : ledger1388.coveredSlot ranks1388 7=true :=
  by decide +kernel

private theorem checkedSlots1388 : ledger1388.slotChecks ranks1388=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1388.sortedSlot ranks1388 u && ledger1388.coveredSlot ranks1388 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1388,names_0_1388⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1388,names_1_1388⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1388,names_2_1388⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1388,names_3_1388⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1388,names_4_1388⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1388,names_5_1388⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1388,names_6_1388⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1388,names_7_1388⟩)

private theorem pair0_1_1388 : ledger1388.rawTestPair ranks1388 0 1=true :=
  by decide +kernel

private theorem pair0_2_1388 : ledger1388.rawTestPair ranks1388 0 2=true :=
  by decide +kernel

private theorem pair0_3_1388 : ledger1388.rawTestPair ranks1388 0 3=true :=
  by decide +kernel

private theorem pair0_4_1388 : ledger1388.rawTestPair ranks1388 0 4=true :=
  by decide +kernel

private theorem pair0_5_1388 : ledger1388.rawTestPair ranks1388 0 5=true :=
  by decide +kernel

private theorem pair0_6_1388 : ledger1388.rawTestPair ranks1388 0 6=true :=
  by decide +kernel

private theorem pair0_7_1388 : ledger1388.rawTestPair ranks1388 0 7=true :=
  by decide +kernel

private theorem pairs0_1388 : (List.finRange 8).all (ledger1388.rawTestPair ranks1388 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1388.rawTestPair ranks1388 0)
    (by decide +kernel) pair0_1_1388 pair0_2_1388 pair0_3_1388 pair0_4_1388 pair0_5_1388 pair0_6_1388 pair0_7_1388

private theorem pairs1_1388 : (List.finRange 8).all (ledger1388.rawTestPair ranks1388 1)=true :=
  by decide +kernel

private theorem pairs2_1388 : (List.finRange 8).all (ledger1388.rawTestPair ranks1388 2)=true :=
  by decide +kernel

private theorem pairs3_1388 : (List.finRange 8).all (ledger1388.rawTestPair ranks1388 3)=true :=
  by decide +kernel

private theorem pairs4_1388 : (List.finRange 8).all (ledger1388.rawTestPair ranks1388 4)=true :=
  by decide +kernel

private theorem pairs5_1388 : (List.finRange 8).all (ledger1388.rawTestPair ranks1388 5)=true :=
  by decide +kernel

private theorem pairs6_1388 : (List.finRange 8).all (ledger1388.rawTestPair ranks1388 6)=true :=
  by decide +kernel

private theorem pairs7_1388 : (List.finRange 8).all (ledger1388.rawTestPair ranks1388 7)=true :=
  by decide +kernel

private theorem tail_0_1388 : ledger1388.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1388 : ledger1388.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1388 : ledger1388.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1388 : ledger1388.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1388 : ledger1388.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1388 : ledger1388.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1388 : ledger1388.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1388 : ledger1388.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1388 : ledger1388.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1388 : ledger1388.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1388 : ledger1388.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1388 : ledger1388.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1388 : ledger1388.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1388 : ledger1388.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1388 : ledger1388.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1388 : ledger1388.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1388 : ledger1388.searchHeader ranks1388=true :=
  ledger1388.header_of_parts ranks1388 checkedSlots1388
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1388.rawTestPair ranks1388 u)) pairs0_1388 pairs1_1388 pairs2_1388 pairs3_1388 pairs4_1388 pairs5_1388 pairs6_1388 pairs7_1388)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1388.tailWindow) tail_0_1388 tail_1_1388 tail_2_1388 tail_3_1388 tail_4_1388 tail_5_1388 tail_6_1388 tail_7_1388 tail_8_1388 tail_9_1388 tail_10_1388 tail_11_1388 tail_12_1388 tail_13_1388 tail_14_1388 tail_15_1388)

private def state1388_0000 : PriceSearch.SearchPosition := ledger1388.rootPosition

private theorem verified1388_0000 : state1388_0000.Tested ledger1388 ranks1388 :=
  by decide +kernel

theorem covered1388 : ledger1388.Certificate :=
  ledger1388.certificate_search ranks1388 checkedHeader1388 verified1388_0000

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_7864 : ledger7864.sortedSlot ranks7864 0=true :=
  by decide +kernel

private theorem ordered_1_7864 : ledger7864.sortedSlot ranks7864 1=true :=
  by decide +kernel

private theorem ordered_2_7864 : ledger7864.sortedSlot ranks7864 2=true :=
  by decide +kernel

private theorem ordered_3_7864 : ledger7864.sortedSlot ranks7864 3=true :=
  by decide +kernel

private theorem ordered_4_7864 : ledger7864.sortedSlot ranks7864 4=true :=
  by decide +kernel

private theorem ordered_5_7864 : ledger7864.sortedSlot ranks7864 5=true :=
  by decide +kernel

private theorem ordered_6_7864 : ledger7864.sortedSlot ranks7864 6=true :=
  by decide +kernel

private theorem ordered_7_7864 : ledger7864.sortedSlot ranks7864 7=true :=
  by decide +kernel

private theorem names_0_7864 : ledger7864.coveredSlot ranks7864 0=true :=
  by decide +kernel

private theorem names_1_7864 : ledger7864.coveredSlot ranks7864 1=true :=
  by decide +kernel

private theorem names_2_7864 : ledger7864.coveredSlot ranks7864 2=true :=
  by decide +kernel

private theorem names_3_7864 : ledger7864.coveredSlot ranks7864 3=true :=
  by decide +kernel

private theorem names_4_7864 : ledger7864.coveredSlot ranks7864 4=true :=
  by decide +kernel

private theorem names_5_7864 : ledger7864.coveredSlot ranks7864 5=true :=
  by decide +kernel

private theorem names_6_7864 : ledger7864.coveredSlot ranks7864 6=true :=
  by decide +kernel

private theorem names_7_7864 : ledger7864.coveredSlot ranks7864 7=true :=
  by decide +kernel

private theorem checkedSlots7864 : ledger7864.slotChecks ranks7864=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger7864.sortedSlot ranks7864 u && ledger7864.coveredSlot ranks7864 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_7864,names_0_7864⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_7864,names_1_7864⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_7864,names_2_7864⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_7864,names_3_7864⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_7864,names_4_7864⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_7864,names_5_7864⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_7864,names_6_7864⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_7864,names_7_7864⟩)

private theorem pair0_2_7864 : ledger7864.rawTestPair ranks7864 0 2=true :=
  by decide +kernel

private theorem pair0_4_7864 : ledger7864.rawTestPair ranks7864 0 4=true :=
  by decide +kernel

private theorem pair0_5_7864 : ledger7864.rawTestPair ranks7864 0 5=true :=
  by decide +kernel

private theorem pair0_7_7864 : ledger7864.rawTestPair ranks7864 0 7=true :=
  by decide +kernel

private theorem pairs0_7864 : (List.finRange 8).all (ledger7864.rawTestPair ranks7864 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger7864.rawTestPair ranks7864 0)
    (by decide +kernel) (by decide +kernel) pair0_2_7864 (by decide +kernel) pair0_4_7864 pair0_5_7864 (by decide +kernel) pair0_7_7864

private theorem pairs1_7864 : (List.finRange 8).all (ledger7864.rawTestPair ranks7864 1)=true :=
  by decide +kernel

private theorem pairs2_7864 : (List.finRange 8).all (ledger7864.rawTestPair ranks7864 2)=true :=
  by decide +kernel

private theorem pairs3_7864 : (List.finRange 8).all (ledger7864.rawTestPair ranks7864 3)=true :=
  by decide +kernel

private theorem pairs4_7864 : (List.finRange 8).all (ledger7864.rawTestPair ranks7864 4)=true :=
  by decide +kernel

private theorem pairs5_7864 : (List.finRange 8).all (ledger7864.rawTestPair ranks7864 5)=true :=
  by decide +kernel

private theorem pairs6_7864 : (List.finRange 8).all (ledger7864.rawTestPair ranks7864 6)=true :=
  by decide +kernel

private theorem pairs7_7864 : (List.finRange 8).all (ledger7864.rawTestPair ranks7864 7)=true :=
  by decide +kernel

private theorem tail_0_7864 : ledger7864.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_7864 : ledger7864.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_7864 : ledger7864.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_7864 : ledger7864.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_7864 : ledger7864.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_7864 : ledger7864.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_7864 : ledger7864.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_7864 : ledger7864.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_7864 : ledger7864.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_7864 : ledger7864.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_7864 : ledger7864.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_7864 : ledger7864.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_7864 : ledger7864.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_7864 : ledger7864.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_7864 : ledger7864.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_7864 : ledger7864.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader7864 : ledger7864.searchHeader ranks7864=true :=
  ledger7864.header_of_parts ranks7864 checkedSlots7864
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger7864.rawTestPair ranks7864 u)) pairs0_7864 pairs1_7864 pairs2_7864 pairs3_7864 pairs4_7864 pairs5_7864 pairs6_7864 pairs7_7864)
    (PriceSearch.PriceLedger.sixteen (p:=ledger7864.tailWindow) tail_0_7864 tail_1_7864 tail_2_7864 tail_3_7864 tail_4_7864 tail_5_7864 tail_6_7864 tail_7_7864 tail_8_7864 tail_9_7864 tail_10_7864 tail_11_7864 tail_12_7864 tail_13_7864 tail_14_7864 tail_15_7864)

private def state7864_0000 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,3),(3,0,1),(7,0,3)],[0,1,2,5,6],694714368⟩

private theorem verified7864_0000 : state7864_0000.Tested ledger7864 ranks7864 :=
  by decide +kernel

private def state7864_0001 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,3),(3,0,1),(7,0,2)],[0,1,2,5,6],688914432⟩

private theorem verified7864_0001 : state7864_0001.Tested ledger7864 ranks7864 :=
  by decide +kernel

private def state7864_0002 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,2),(3,0,1),(7,0,2)],[0,1,2,5,6],690782208⟩

private theorem verified7864_0002 : state7864_0002.Tested ledger7864 ranks7864 :=
  by decide +kernel

private def state7864_0003 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,2),(3,0,1),(7,0,3)],[0,1,2,5,6],700612608⟩

private theorem verified7864_0003 : state7864_0003.Tested ledger7864 ranks7864 :=
  by decide +kernel

private def state7864_0004 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,3)],[0,1,2,3,5,6,7],252444672⟩

private def saved7864_0004 : PriceSearch.Saved ledger7864 ranks7864 :=
  PriceSearch.Saved.insert state7864_0000 verified7864_0000 (
    PriceSearch.Saved.insert state7864_0001 verified7864_0001 (
    PriceSearch.Saved.empty ledger7864 ranks7864))

private theorem verified7864_0004 : state7864_0004.Tested ledger7864 ranks7864 :=
  saved7864_0004.completes state7864_0004 (by decide +kernel)

private def state7864_0005 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,2)],[0,1,2,3,5,6,7],229343232⟩

private def saved7864_0005 : PriceSearch.Saved ledger7864 ranks7864 :=
  PriceSearch.Saved.insert state7864_0002 verified7864_0002 (
    PriceSearch.Saved.insert state7864_0003 verified7864_0003 (
    PriceSearch.Saved.empty ledger7864 ranks7864))

private theorem verified7864_0005 : state7864_0005.Tested ledger7864 ranks7864 :=
  saved7864_0005.completes state7864_0005 (by decide +kernel)

private def state7864_0006 : PriceSearch.SearchPosition := ⟨7,10,[(4,1,9)],[0,1,2,3,5,6,7],213123072⟩

private theorem verified7864_0006 : state7864_0006.Tested ledger7864 ranks7864 :=
  by decide +kernel

private def state7864_0007 : PriceSearch.SearchPosition := ledger7864.rootPosition

private def saved7864_0007 : PriceSearch.Saved ledger7864 ranks7864 :=
  PriceSearch.Saved.insert state7864_0004 verified7864_0004 (
    PriceSearch.Saved.insert state7864_0005 verified7864_0005 (
    PriceSearch.Saved.insert state7864_0006 verified7864_0006 (
    PriceSearch.Saved.empty ledger7864 ranks7864)))

private theorem verified7864_0007 : state7864_0007.Tested ledger7864 ranks7864 :=
  saved7864_0007.completes state7864_0007 (by decide +kernel)

theorem covered7864 : ledger7864.Certificate :=
  ledger7864.certificate_search ranks7864 checkedHeader7864 verified7864_0007

end Levine.BookPair.PriceChecks
