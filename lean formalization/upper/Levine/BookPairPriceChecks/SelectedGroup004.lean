import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceData.Part008
import Levine.BookPairPriceData.Part010
import Levine.BookPairPriceData.Part011
import Levine.BookPairPriceRankData.Part008
import Levine.BookPairPriceRankData.Part010
import Levine.BookPairPriceRankData.Part011
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0017 : ledger0017.sortedSlot ranks0017 0=true :=
  by kernel_check_true

private theorem ordered_1_0017 : ledger0017.sortedSlot ranks0017 1=true :=
  by kernel_check_true

private theorem ordered_2_0017 : ledger0017.sortedSlot ranks0017 2=true :=
  by kernel_check_true

private theorem ordered_3_0017 : ledger0017.sortedSlot ranks0017 3=true :=
  by kernel_check_true

private theorem ordered_4_0017 : ledger0017.sortedSlot ranks0017 4=true :=
  by kernel_check_true

private theorem ordered_5_0017 : ledger0017.sortedSlot ranks0017 5=true :=
  by kernel_check_true

private theorem ordered_6_0017 : ledger0017.sortedSlot ranks0017 6=true :=
  by kernel_check_true

private theorem ordered_7_0017 : ledger0017.sortedSlot ranks0017 7=true :=
  by kernel_check_true

private theorem names_0_0017 : ledger0017.coveredSlot ranks0017 0=true :=
  by kernel_check_true

private theorem names_1_0017 : ledger0017.coveredSlot ranks0017 1=true :=
  by kernel_check_true

private theorem names_2_0017 : ledger0017.coveredSlot ranks0017 2=true :=
  by kernel_check_true

private theorem names_3_0017 : ledger0017.coveredSlot ranks0017 3=true :=
  by kernel_check_true

private theorem names_4_0017 : ledger0017.coveredSlot ranks0017 4=true :=
  by kernel_check_true

private theorem names_5_0017 : ledger0017.coveredSlot ranks0017 5=true :=
  by kernel_check_true

private theorem names_6_0017 : ledger0017.coveredSlot ranks0017 6=true :=
  by kernel_check_true

private theorem names_7_0017 : ledger0017.coveredSlot ranks0017 7=true :=
  by kernel_check_true

private theorem checkedSlots0017 : ledger0017.slotChecks ranks0017=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0017.sortedSlot ranks0017 u && ledger0017.coveredSlot ranks0017 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0017,names_0_0017⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0017,names_1_0017⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0017,names_2_0017⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0017,names_3_0017⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0017,names_4_0017⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0017,names_5_0017⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0017,names_6_0017⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0017,names_7_0017⟩)

private theorem pair0_2_0017 : ledger0017.rawTestPair ranks0017 0 2=true :=
  by kernel_check_true

private theorem pairs0_0017 : (List.finRange 8).all (ledger0017.rawTestPair ranks0017 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0017.rawTestPair ranks0017 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0017 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0017 : (List.finRange 8).all (ledger0017.rawTestPair ranks0017 1)=true :=
  by kernel_check_true

private theorem pair2_3_0017 : ledger0017.rawTestPair ranks0017 2 3=true :=
  by kernel_check_true

private theorem pair2_4_0017 : ledger0017.rawTestPair ranks0017 2 4=true :=
  by kernel_check_true

private theorem pair2_5_0017 : ledger0017.rawTestPair ranks0017 2 5=true :=
  by kernel_check_true

private theorem pair2_6_0017 : ledger0017.rawTestPair ranks0017 2 6=true :=
  by kernel_check_true

private theorem pair2_7_0017 : ledger0017.rawTestPair ranks0017 2 7=true :=
  by kernel_check_true

private theorem pairs2_0017 : (List.finRange 8).all (ledger0017.rawTestPair ranks0017 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0017.rawTestPair ranks0017 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0017 pair2_4_0017 pair2_5_0017 pair2_6_0017 pair2_7_0017

private theorem pairs3_0017 : (List.finRange 8).all (ledger0017.rawTestPair ranks0017 3)=true :=
  by kernel_check_true

private theorem pairs4_0017 : (List.finRange 8).all (ledger0017.rawTestPair ranks0017 4)=true :=
  by kernel_check_true

private theorem pairs5_0017 : (List.finRange 8).all (ledger0017.rawTestPair ranks0017 5)=true :=
  by kernel_check_true

private theorem pairs6_0017 : (List.finRange 8).all (ledger0017.rawTestPair ranks0017 6)=true :=
  by kernel_check_true

private theorem pairs7_0017 : (List.finRange 8).all (ledger0017.rawTestPair ranks0017 7)=true :=
  by kernel_check_true

private theorem tail_0_0017 : ledger0017.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0017 : ledger0017.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0017 : ledger0017.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0017 : ledger0017.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0017 : ledger0017.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0017 : ledger0017.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0017 : ledger0017.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0017 : ledger0017.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0017 : ledger0017.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0017 : ledger0017.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0017 : ledger0017.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0017 : ledger0017.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0017 : ledger0017.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0017 : ledger0017.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0017 : ledger0017.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0017 : ledger0017.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0017 : ledger0017.searchHeader ranks0017=true :=
  ledger0017.header_of_parts ranks0017 checkedSlots0017
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0017.rawTestPair ranks0017 u)) pairs0_0017 pairs1_0017 pairs2_0017 pairs3_0017 pairs4_0017 pairs5_0017 pairs6_0017 pairs7_0017)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0017.tailWindow) tail_0_0017 tail_1_0017 tail_2_0017 tail_3_0017 tail_4_0017 tail_5_0017 tail_6_0017 tail_7_0017 tail_8_0017 tail_9_0017 tail_10_0017 tail_11_0017 tail_12_0017 tail_13_0017 tail_14_0017 tail_15_0017)

private def state0017_0000 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(0,1,2)],[2,3,4,5,6,7],450330624⟩

private theorem verified0017_0000 : state0017_0000.Tested ledger0017 ranks0017 :=
  by decide +kernel

private def state0017_0001 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,1)],[0,2,3,4,5,6,7],233275392⟩

private def saved0017_0001 : PriceSearch.Saved ledger0017 ranks0017 :=
  PriceSearch.Saved.insert state0017_0000 verified0017_0000 (
    PriceSearch.Saved.empty ledger0017 ranks0017)

private theorem verified0017_0001 : state0017_0001.Tested ledger0017 ranks0017 :=
  saved0017_0001.completes state0017_0001 (by decide +kernel)

private def state0017_0002 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,3)],[0,2,3,4,5,6,7],207224832⟩

private theorem verified0017_0002 : state0017_0002.Tested ledger0017 ranks0017 :=
  by decide +kernel

private def state0017_0003 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,4)],[0,2,3,4,5,6,7],207224832⟩

private theorem verified0017_0003 : state0017_0003.Tested ledger0017 ranks0017 :=
  by decide +kernel

private def state0017_0004 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,5)],[0,2,3,4,5,6,7],203292672⟩

private theorem verified0017_0004 : state0017_0004.Tested ledger0017 ranks0017 :=
  by decide +kernel

private def state0017_0005 : PriceSearch.SearchPosition := ⟨7,12,[(1,0,11)],[0,2,3,4,5,6,7],199360512⟩

private theorem verified0017_0005 : state0017_0005.Tested ledger0017 ranks0017 :=
  by decide +kernel

private def state0017_0006 : PriceSearch.SearchPosition := ledger0017.rootPosition

private def saved0017_0006 : PriceSearch.Saved ledger0017 ranks0017 :=
  PriceSearch.Saved.insert state0017_0001 verified0017_0001 (
    PriceSearch.Saved.insert state0017_0002 verified0017_0002 (
    PriceSearch.Saved.insert state0017_0003 verified0017_0003 (
    PriceSearch.Saved.insert state0017_0004 verified0017_0004 (
    PriceSearch.Saved.insert state0017_0005 verified0017_0005 (
    PriceSearch.Saved.empty ledger0017 ranks0017)))))

private theorem verified0017_0006 : state0017_0006.Tested ledger0017 ranks0017 :=
  saved0017_0006.completes state0017_0006 (by decide +kernel)

theorem covered0017 : ledger0017.Certificate :=
  ledger0017.certificate_search ranks0017 checkedHeader0017 verified0017_0006

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0018 : ledger0018.sortedSlot ranks0018 0=true :=
  by kernel_check_true

private theorem ordered_1_0018 : ledger0018.sortedSlot ranks0018 1=true :=
  by kernel_check_true

private theorem ordered_2_0018 : ledger0018.sortedSlot ranks0018 2=true :=
  by kernel_check_true

private theorem ordered_3_0018 : ledger0018.sortedSlot ranks0018 3=true :=
  by kernel_check_true

private theorem ordered_4_0018 : ledger0018.sortedSlot ranks0018 4=true :=
  by kernel_check_true

private theorem ordered_5_0018 : ledger0018.sortedSlot ranks0018 5=true :=
  by kernel_check_true

private theorem ordered_6_0018 : ledger0018.sortedSlot ranks0018 6=true :=
  by kernel_check_true

private theorem ordered_7_0018 : ledger0018.sortedSlot ranks0018 7=true :=
  by kernel_check_true

private theorem names_0_0018 : ledger0018.coveredSlot ranks0018 0=true :=
  by kernel_check_true

private theorem names_1_0018 : ledger0018.coveredSlot ranks0018 1=true :=
  by kernel_check_true

private theorem names_2_0018 : ledger0018.coveredSlot ranks0018 2=true :=
  by kernel_check_true

private theorem names_3_0018 : ledger0018.coveredSlot ranks0018 3=true :=
  by kernel_check_true

private theorem names_4_0018 : ledger0018.coveredSlot ranks0018 4=true :=
  by kernel_check_true

private theorem names_5_0018 : ledger0018.coveredSlot ranks0018 5=true :=
  by kernel_check_true

private theorem names_6_0018 : ledger0018.coveredSlot ranks0018 6=true :=
  by kernel_check_true

private theorem names_7_0018 : ledger0018.coveredSlot ranks0018 7=true :=
  by kernel_check_true

private theorem checkedSlots0018 : ledger0018.slotChecks ranks0018=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0018.sortedSlot ranks0018 u && ledger0018.coveredSlot ranks0018 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0018,names_0_0018⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0018,names_1_0018⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0018,names_2_0018⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0018,names_3_0018⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0018,names_4_0018⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0018,names_5_0018⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0018,names_6_0018⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0018,names_7_0018⟩)

private theorem pair0_4_0018 : ledger0018.rawTestPair ranks0018 0 4=true :=
  by kernel_check_true

private theorem pairs0_0018 : (List.finRange 8).all (ledger0018.rawTestPair ranks0018 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0018.rawTestPair ranks0018 0)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair0_4_0018 (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0018 : (List.finRange 8).all (ledger0018.rawTestPair ranks0018 1)=true :=
  by kernel_check_true

private theorem pair2_4_0018 : ledger0018.rawTestPair ranks0018 2 4=true :=
  by kernel_check_true

private theorem pairs2_0018 : (List.finRange 8).all (ledger0018.rawTestPair ranks0018 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0018.rawTestPair ranks0018 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_4_0018 (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs3_0018 : (List.finRange 8).all (ledger0018.rawTestPair ranks0018 3)=true :=
  by kernel_check_true

private theorem pair4_5_0018 : ledger0018.rawTestPair ranks0018 4 5=true :=
  by kernel_check_true

private theorem pair4_6_0018 : ledger0018.rawTestPair ranks0018 4 6=true :=
  by kernel_check_true

private theorem pair4_7_0018 : ledger0018.rawTestPair ranks0018 4 7=true :=
  by kernel_check_true

private theorem pairs4_0018 : (List.finRange 8).all (ledger0018.rawTestPair ranks0018 4)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0018.rawTestPair ranks0018 4)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair4_5_0018 pair4_6_0018 pair4_7_0018

private theorem pairs5_0018 : (List.finRange 8).all (ledger0018.rawTestPair ranks0018 5)=true :=
  by kernel_check_true

private theorem pairs6_0018 : (List.finRange 8).all (ledger0018.rawTestPair ranks0018 6)=true :=
  by kernel_check_true

private theorem pairs7_0018 : (List.finRange 8).all (ledger0018.rawTestPair ranks0018 7)=true :=
  by kernel_check_true

private theorem tail_0_0018 : ledger0018.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0018 : ledger0018.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0018 : ledger0018.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0018 : ledger0018.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0018 : ledger0018.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0018 : ledger0018.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0018 : ledger0018.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0018 : ledger0018.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0018 : ledger0018.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0018 : ledger0018.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0018 : ledger0018.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0018 : ledger0018.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0018 : ledger0018.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0018 : ledger0018.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0018 : ledger0018.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0018 : ledger0018.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0018 : ledger0018.searchHeader ranks0018=true :=
  ledger0018.header_of_parts ranks0018 checkedSlots0018
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0018.rawTestPair ranks0018 u)) pairs0_0018 pairs1_0018 pairs2_0018 pairs3_0018 pairs4_0018 pairs5_0018 pairs6_0018 pairs7_0018)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0018.tailWindow) tail_0_0018 tail_1_0018 tail_2_0018 tail_3_0018 tail_4_0018 tail_5_0018 tail_6_0018 tail_7_0018 tail_8_0018 tail_9_0018 tail_10_0018 tail_11_0018 tail_12_0018 tail_13_0018 tail_14_0018 tail_15_0018)

private def state0018_0000 : PriceSearch.SearchPosition := ⟨1,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,4),(3,0,3),(6,1,2),(2,1,4)],[4],1560674304⟩

private theorem verified0018_0000 : state0018_0000.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0001 : PriceSearch.SearchPosition := ⟨2,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,4),(3,0,3),(6,1,2)],[2,4],1363083264⟩

private def saved0018_0001 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0000 verified0018_0000 (
    PriceSearch.Saved.empty ledger0018 ranks0018)

private theorem verified0018_0001 : state0018_0001.Tested ledger0018 ranks0018 :=
  saved0018_0001.completes state0018_0001 (by decide +kernel)

private def state0018_0002 : PriceSearch.SearchPosition := ⟨2,11,[(7,0,1),(5,0,2),(0,1,3),(1,0,4),(3,0,3),(6,1,10)],[2,4],1301643264⟩

private theorem verified0018_0002 : state0018_0002.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0003 : PriceSearch.SearchPosition := ⟨3,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,4),(3,0,3)],[2,4,6],1151926272⟩

private def saved0018_0003 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0001 verified0018_0001 (
    PriceSearch.Saved.insert state0018_0002 verified0018_0002 (
    PriceSearch.Saved.empty ledger0018 ranks0018))

private theorem verified0018_0003 : state0018_0003.Tested ledger0018 ranks0018 :=
  saved0018_0003.completes state0018_0003 (by decide +kernel)

private def state0018_0004 : PriceSearch.SearchPosition := ⟨3,11,[(7,0,1),(5,0,2),(0,1,3),(1,0,4),(3,0,10)],[2,4,6],1079672832⟩

private theorem verified0018_0004 : state0018_0004.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0005 : PriceSearch.SearchPosition := ⟨3,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,4),(3,0,9)],[2,4,6],1074069504⟩

private theorem verified0018_0005 : state0018_0005.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0006 : PriceSearch.SearchPosition := ⟨3,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,4),(3,0,8)],[2,4,6],1077215232⟩

private theorem verified0018_0006 : state0018_0006.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0007 : PriceSearch.SearchPosition := ⟨3,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,4),(3,0,4)],[2,4,6],1071316992⟩

private theorem verified0018_0007 : state0018_0007.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0008 : PriceSearch.SearchPosition := ⟨3,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,4),(3,0,6)],[2,4,6],1078001664⟩

private theorem verified0018_0008 : state0018_0008.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0009 : PriceSearch.SearchPosition := ⟨3,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,4),(3,0,2)],[2,4,6],1078198272⟩

private theorem verified0018_0009 : state0018_0009.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0010 : PriceSearch.SearchPosition := ⟨3,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,4),(3,0,7)],[2,4,6],1070137344⟩

private theorem verified0018_0010 : state0018_0010.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0011 : PriceSearch.SearchPosition := ⟨4,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,4)],[2,3,4,6],918945792⟩

private def saved0018_0011 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0003 verified0018_0003 (
    PriceSearch.Saved.insert state0018_0004 verified0018_0004 (
    PriceSearch.Saved.insert state0018_0005 verified0018_0005 (
    PriceSearch.Saved.insert state0018_0006 verified0018_0006 (
    PriceSearch.Saved.insert state0018_0007 verified0018_0007 (
    PriceSearch.Saved.insert state0018_0008 verified0018_0008 (
    PriceSearch.Saved.insert state0018_0009 verified0018_0009 (
    PriceSearch.Saved.insert state0018_0010 verified0018_0010 (
    PriceSearch.Saved.empty ledger0018 ranks0018))))))))

private theorem verified0018_0011 : state0018_0011.Tested ledger0018 ranks0018 :=
  saved0018_0011.completes state0018_0011 (by decide +kernel)

private def state0018_0012 : PriceSearch.SearchPosition := ⟨4,11,[(7,0,1),(5,0,2),(0,1,3),(1,0,10)],[2,3,4,6],870776832⟩

private theorem verified0018_0012 : state0018_0012.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0013 : PriceSearch.SearchPosition := ⟨4,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,8)],[2,3,4,6],866648064⟩

private theorem verified0018_0013 : state0018_0013.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0014 : PriceSearch.SearchPosition := ⟨4,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,9)],[2,3,4,6],867631104⟩

private theorem verified0018_0014 : state0018_0014.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0015 : PriceSearch.SearchPosition := ⟨4,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,5)],[2,3,4,6],864681984⟩

private theorem verified0018_0015 : state0018_0015.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0016 : PriceSearch.SearchPosition := ⟨4,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,7)],[2,3,4,6],861732864⟩

private theorem verified0018_0016 : state0018_0016.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0017 : PriceSearch.SearchPosition := ⟨4,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,3)],[2,3,4,6],863895552⟩

private theorem verified0018_0017 : state0018_0017.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0018 : PriceSearch.SearchPosition := ⟨4,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,6)],[2,3,4,6],862715904⟩

private theorem verified0018_0018 : state0018_0018.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0019 : PriceSearch.SearchPosition := ⟨4,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,2)],[2,3,4,6],848953344⟩

private theorem verified0018_0019 : state0018_0019.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0020 : PriceSearch.SearchPosition := ⟨4,11,[(7,0,1),(5,0,2),(0,1,3),(1,10,4)],[2,3,4,6],816709632⟩

private theorem verified0018_0020 : state0018_0020.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0021 : PriceSearch.SearchPosition := ⟨4,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,1)],[2,3,4,6],861732864⟩

private theorem verified0018_0021 : state0018_0021.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0022 : PriceSearch.SearchPosition := ⟨4,10,[(7,0,1),(5,0,2),(0,1,3),(1,2,4)],[2,3,4,6],826540032⟩

private theorem verified0018_0022 : state0018_0022.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0023 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,1,3)],[1,2,3,4,6],708575232⟩

private def saved0018_0023 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0011 verified0018_0011 (
    PriceSearch.Saved.insert state0018_0012 verified0018_0012 (
    PriceSearch.Saved.insert state0018_0013 verified0018_0013 (
    PriceSearch.Saved.insert state0018_0014 verified0018_0014 (
    PriceSearch.Saved.insert state0018_0015 verified0018_0015 (
    PriceSearch.Saved.insert state0018_0016 verified0018_0016 (
    PriceSearch.Saved.insert state0018_0017 verified0018_0017 (
    PriceSearch.Saved.insert state0018_0018 verified0018_0018 (
    PriceSearch.Saved.insert state0018_0019 verified0018_0019 (
    PriceSearch.Saved.insert state0018_0020 verified0018_0020 (
    PriceSearch.Saved.insert state0018_0021 verified0018_0021 (
    PriceSearch.Saved.insert state0018_0022 verified0018_0022 (
    PriceSearch.Saved.empty ledger0018 ranks0018))))))))))))

private theorem verified0018_0023 : state0018_0023.Tested ledger0018 ranks0018 :=
  saved0018_0023.completes state0018_0023 (by decide +kernel)

private def state0018_0024 : PriceSearch.SearchPosition := ⟨5,11,[(7,0,1),(5,0,2),(0,1,10)],[1,2,3,4,6],650084352⟩

private theorem verified0018_0024 : state0018_0024.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0025 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,1,9)],[1,2,3,4,6],646643712⟩

private theorem verified0018_0025 : state0018_0025.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0026 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,1,8)],[1,2,3,4,6],648609792⟩

private theorem verified0018_0026 : state0018_0026.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0027 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,1,6)],[1,2,3,4,6],650575872⟩

private theorem verified0018_0027 : state0018_0027.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0028 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,1,4)],[1,2,3,4,6],644677632⟩

private theorem verified0018_0028 : state0018_0028.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0029 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,1,2)],[1,2,3,4,6],640745472⟩

private theorem verified0018_0029 : state0018_0029.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0030 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,1,0)],[1,2,3,4,6],640745472⟩

private theorem verified0018_0030 : state0018_0030.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0031 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,1,7)],[1,2,3,4,6],645660672⟩

private theorem verified0018_0031 : state0018_0031.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0032 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,1,5)],[1,2,3,4,6],642711552⟩

private theorem verified0018_0032 : state0018_0032.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0033 : PriceSearch.SearchPosition := ⟨5,11,[(7,0,1),(5,0,2),(0,10,3)],[1,2,3,4,6],599457792⟩

private theorem verified0018_0033 : state0018_0033.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0034 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,8,3)],[1,2,3,4,6],598474752⟩

private theorem verified0018_0034 : state0018_0034.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0035 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,9,3)],[1,2,3,4,6],596508672⟩

private theorem verified0018_0035 : state0018_0035.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0036 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,7),(0,1,3)],[1,2,3,4,6],652541952⟩

private theorem verified0018_0036 : state0018_0036.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0037 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,3),(1,0,4)],[0,2,3,4,6],650575872⟩

private theorem verified0018_0037 : state0018_0037.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0038 : PriceSearch.SearchPosition := ⟨5,11,[(7,0,1),(5,0,10),(0,1,3)],[1,2,3,4,6],654999552⟩

private theorem verified0018_0038 : state0018_0038.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0039 : PriceSearch.SearchPosition := ⟨5,12,[(7,0,1),(5,0,10),(0,1,11)],[1,2,3,4,6],602406912⟩

private theorem verified0018_0039 : state0018_0039.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0040 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,1),(1,0,4)],[0,2,3,4,6],644677632⟩

private theorem verified0018_0040 : state0018_0040.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0041 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,8),(0,1,3)],[1,2,3,4,6],650575872⟩

private theorem verified0018_0041 : state0018_0041.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0042 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,9),(0,1,3)],[1,2,3,4,6],650575872⟩

private theorem verified0018_0042 : state0018_0042.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0043 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,5),(0,1,3)],[1,2,3,4,6],647626752⟩

private theorem verified0018_0043 : state0018_0043.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0044 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,6),(0,1,3)],[1,2,3,4,6],648609792⟩

private theorem verified0018_0044 : state0018_0044.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0045 : PriceSearch.SearchPosition := ⟨6,11,[(7,0,1),(5,0,10)],[0,1,2,3,4,6],431849472⟩

private def saved0018_0045 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0038 verified0018_0038 (
    PriceSearch.Saved.insert state0018_0039 verified0018_0039 (
    PriceSearch.Saved.empty ledger0018 ranks0018))

private theorem verified0018_0045 : state0018_0045.Tested ledger0018 ranks0018 :=
  saved0018_0045.completes state0018_0045 (by decide +kernel)

private def state0018_0046 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,0,2)],[0,1,2,3,4,6],476577792⟩

private def saved0018_0046 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0023 verified0018_0023 (
    PriceSearch.Saved.insert state0018_0024 verified0018_0024 (
    PriceSearch.Saved.insert state0018_0025 verified0018_0025 (
    PriceSearch.Saved.insert state0018_0026 verified0018_0026 (
    PriceSearch.Saved.insert state0018_0027 verified0018_0027 (
    PriceSearch.Saved.insert state0018_0028 verified0018_0028 (
    PriceSearch.Saved.insert state0018_0029 verified0018_0029 (
    PriceSearch.Saved.insert state0018_0030 verified0018_0030 (
    PriceSearch.Saved.insert state0018_0031 verified0018_0031 (
    PriceSearch.Saved.insert state0018_0032 verified0018_0032 (
    PriceSearch.Saved.insert state0018_0033 verified0018_0033 (
    PriceSearch.Saved.insert state0018_0034 verified0018_0034 (
    PriceSearch.Saved.insert state0018_0035 verified0018_0035 (
    PriceSearch.Saved.empty ledger0018 ranks0018)))))))))))))

private theorem verified0018_0046 : state0018_0046.Tested ledger0018 ranks0018 :=
  saved0018_0046.completes state0018_0046 (by decide +kernel)

private def state0018_0047 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,0,7)],[0,1,2,3,4,6],431357952⟩

private def saved0018_0047 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0036 verified0018_0036 (
    PriceSearch.Saved.empty ledger0018 ranks0018)

private theorem verified0018_0047 : state0018_0047.Tested ledger0018 ranks0018 :=
  saved0018_0047.completes state0018_0047 (by decide +kernel)

private def state0018_0048 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,0,9)],[0,1,2,3,4,6],428408832⟩

private def saved0018_0048 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0042 verified0018_0042 (
    PriceSearch.Saved.empty ledger0018 ranks0018)

private theorem verified0018_0048 : state0018_0048.Tested ledger0018 ranks0018 :=
  saved0018_0048.completes state0018_0048 (by decide +kernel)

private def state0018_0049 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,0,3)],[0,1,2,3,4,6],434307072⟩

private def saved0018_0049 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0037 verified0018_0037 (
    PriceSearch.Saved.empty ledger0018 ranks0018)

private theorem verified0018_0049 : state0018_0049.Tested ledger0018 ranks0018 :=
  saved0018_0049.completes state0018_0049 (by decide +kernel)

private def state0018_0050 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,0,4)],[0,1,2,3,4,6],434307072⟩

private theorem verified0018_0050 : state0018_0050.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0051 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,0,8)],[0,1,2,3,4,6],424476672⟩

private def saved0018_0051 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0041 verified0018_0041 (
    PriceSearch.Saved.empty ledger0018 ranks0018)

private theorem verified0018_0051 : state0018_0051.Tested ledger0018 ranks0018 :=
  saved0018_0051.completes state0018_0051 (by decide +kernel)

private def state0018_0052 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,0,1)],[0,1,2,3,4,6],411697152⟩

private def saved0018_0052 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0040 verified0018_0040 (
    PriceSearch.Saved.empty ledger0018 ranks0018)

private theorem verified0018_0052 : state0018_0052.Tested ledger0018 ranks0018 :=
  saved0018_0052.completes state0018_0052 (by decide +kernel)

private def state0018_0053 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,0,6)],[0,1,2,3,4,6],422510592⟩

private def saved0018_0053 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0044 verified0018_0044 (
    PriceSearch.Saved.empty ledger0018 ranks0018)

private theorem verified0018_0053 : state0018_0053.Tested ledger0018 ranks0018 :=
  saved0018_0053.completes state0018_0053 (by decide +kernel)

private def state0018_0054 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,0,5)],[0,1,2,3,4,6],422510592⟩

private def saved0018_0054 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0043 verified0018_0043 (
    PriceSearch.Saved.empty ledger0018 ranks0018)

private theorem verified0018_0054 : state0018_0054.Tested ledger0018 ranks0018 :=
  saved0018_0054.completes state0018_0054 (by decide +kernel)

private def state0018_0055 : PriceSearch.SearchPosition := ⟨6,11,[(7,0,1),(5,10,2)],[0,1,2,3,4,6],373850112⟩

private theorem verified0018_0055 : state0018_0055.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0056 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,4,2)],[0,1,2,3,4,6],367460352⟩

private theorem verified0018_0056 : state0018_0056.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0057 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,8,2)],[0,1,2,3,4,6],371392512⟩

private theorem verified0018_0057 : state0018_0057.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0058 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,5,2)],[0,1,2,3,4,6],363528192⟩

private theorem verified0018_0058 : state0018_0058.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0059 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,9,2)],[0,1,2,3,4,6],366477312⟩

private theorem verified0018_0059 : state0018_0059.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0060 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,2),(0,1,3)],[1,2,3,4,5,6],414646272⟩

private theorem verified0018_0060 : state0018_0060.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0061 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,4)],[0,1,2,3,4,5,6],209190912⟩

private theorem verified0018_0061 : state0018_0061.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0062 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,1)],[0,1,2,3,4,5,6],260308992⟩

private def saved0018_0062 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0045 verified0018_0045 (
    PriceSearch.Saved.insert state0018_0046 verified0018_0046 (
    PriceSearch.Saved.insert state0018_0047 verified0018_0047 (
    PriceSearch.Saved.insert state0018_0048 verified0018_0048 (
    PriceSearch.Saved.insert state0018_0049 verified0018_0049 (
    PriceSearch.Saved.insert state0018_0050 verified0018_0050 (
    PriceSearch.Saved.insert state0018_0051 verified0018_0051 (
    PriceSearch.Saved.insert state0018_0052 verified0018_0052 (
    PriceSearch.Saved.insert state0018_0053 verified0018_0053 (
    PriceSearch.Saved.insert state0018_0054 verified0018_0054 (
    PriceSearch.Saved.insert state0018_0055 verified0018_0055 (
    PriceSearch.Saved.insert state0018_0056 verified0018_0056 (
    PriceSearch.Saved.insert state0018_0057 verified0018_0057 (
    PriceSearch.Saved.insert state0018_0058 verified0018_0058 (
    PriceSearch.Saved.insert state0018_0059 verified0018_0059 (
    PriceSearch.Saved.empty ledger0018 ranks0018)))))))))))))))

private theorem verified0018_0062 : state0018_0062.Tested ledger0018 ranks0018 :=
  saved0018_0062.completes state0018_0062 (by decide +kernel)

private def state0018_0063 : PriceSearch.SearchPosition := ⟨7,11,[(7,0,10)],[0,1,2,3,4,5,6],200835072⟩

private theorem verified0018_0063 : state0018_0063.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0064 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,2)],[0,1,2,3,4,5,6],203292672⟩

private def saved0018_0064 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0060 verified0018_0060 (
    PriceSearch.Saved.empty ledger0018 ranks0018)

private theorem verified0018_0064 : state0018_0064.Tested ledger0018 ranks0018 :=
  saved0018_0064.completes state0018_0064 (by decide +kernel)

private def state0018_0065 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,8)],[0,1,2,3,4,5,6],209190912⟩

private theorem verified0018_0065 : state0018_0065.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0066 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,3)],[0,1,2,3,4,5,6],209190912⟩

private theorem verified0018_0066 : state0018_0066.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0067 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,5)],[0,1,2,3,4,5,6],191496192⟩

private theorem verified0018_0067 : state0018_0067.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0068 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,9)],[0,1,2,3,4,5,6],192479232⟩

private theorem verified0018_0068 : state0018_0068.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0069 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,6)],[0,1,2,3,4,5,6],191496192⟩

private theorem verified0018_0069 : state0018_0069.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0070 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,7)],[0,1,2,3,4,5,6],198377472⟩

private theorem verified0018_0070 : state0018_0070.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0071 : PriceSearch.SearchPosition := ⟨7,10,[(7,3,1)],[0,1,2,3,4,5,6],149225472⟩

private theorem verified0018_0071 : state0018_0071.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0072 : PriceSearch.SearchPosition := ⟨7,11,[(7,10,1)],[0,1,2,3,4,5,6],150208512⟩

private theorem verified0018_0072 : state0018_0072.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0073 : PriceSearch.SearchPosition := ⟨7,10,[(7,9,1)],[0,1,2,3,4,5,6],153157632⟩

private theorem verified0018_0073 : state0018_0073.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0074 : PriceSearch.SearchPosition := ⟨7,10,[(7,7,1)],[0,1,2,3,4,5,6],147259392⟩

private theorem verified0018_0074 : state0018_0074.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0075 : PriceSearch.SearchPosition := ⟨7,10,[(7,2,1)],[0,1,2,3,4,5,6],141361152⟩

private theorem verified0018_0075 : state0018_0075.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0076 : PriceSearch.SearchPosition := ⟨7,10,[(7,5,1)],[0,1,2,3,4,5,6],135462912⟩

private theorem verified0018_0076 : state0018_0076.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0077 : PriceSearch.SearchPosition := ledger0018.rootPosition

private def saved0018_0077 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0061 verified0018_0061 (
    PriceSearch.Saved.insert state0018_0062 verified0018_0062 (
    PriceSearch.Saved.insert state0018_0063 verified0018_0063 (
    PriceSearch.Saved.insert state0018_0064 verified0018_0064 (
    PriceSearch.Saved.insert state0018_0065 verified0018_0065 (
    PriceSearch.Saved.insert state0018_0066 verified0018_0066 (
    PriceSearch.Saved.insert state0018_0067 verified0018_0067 (
    PriceSearch.Saved.insert state0018_0068 verified0018_0068 (
    PriceSearch.Saved.insert state0018_0069 verified0018_0069 (
    PriceSearch.Saved.insert state0018_0070 verified0018_0070 (
    PriceSearch.Saved.insert state0018_0071 verified0018_0071 (
    PriceSearch.Saved.insert state0018_0072 verified0018_0072 (
    PriceSearch.Saved.insert state0018_0073 verified0018_0073 (
    PriceSearch.Saved.insert state0018_0074 verified0018_0074 (
    PriceSearch.Saved.insert state0018_0075 verified0018_0075 (
    PriceSearch.Saved.insert state0018_0076 verified0018_0076 (
    PriceSearch.Saved.empty ledger0018 ranks0018))))))))))))))))

private theorem verified0018_0077 : state0018_0077.Tested ledger0018 ranks0018 :=
  saved0018_0077.completes state0018_0077 (by decide +kernel)

theorem covered0018 : ledger0018.Certificate :=
  ledger0018.certificate_search ranks0018 checkedHeader0018 verified0018_0077

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0016 : ledger0016.sortedSlot ranks0016 0=true :=
  by kernel_check_true

private theorem ordered_1_0016 : ledger0016.sortedSlot ranks0016 1=true :=
  by kernel_check_true

private theorem ordered_2_0016 : ledger0016.sortedSlot ranks0016 2=true :=
  by kernel_check_true

private theorem ordered_3_0016 : ledger0016.sortedSlot ranks0016 3=true :=
  by kernel_check_true

private theorem ordered_4_0016 : ledger0016.sortedSlot ranks0016 4=true :=
  by kernel_check_true

private theorem ordered_5_0016 : ledger0016.sortedSlot ranks0016 5=true :=
  by kernel_check_true

private theorem ordered_6_0016 : ledger0016.sortedSlot ranks0016 6=true :=
  by kernel_check_true

private theorem ordered_7_0016 : ledger0016.sortedSlot ranks0016 7=true :=
  by kernel_check_true

private theorem names_0_0016 : ledger0016.coveredSlot ranks0016 0=true :=
  by kernel_check_true

private theorem names_1_0016 : ledger0016.coveredSlot ranks0016 1=true :=
  by kernel_check_true

private theorem names_2_0016 : ledger0016.coveredSlot ranks0016 2=true :=
  by kernel_check_true

private theorem names_3_0016 : ledger0016.coveredSlot ranks0016 3=true :=
  by kernel_check_true

private theorem names_4_0016 : ledger0016.coveredSlot ranks0016 4=true :=
  by kernel_check_true

private theorem names_5_0016 : ledger0016.coveredSlot ranks0016 5=true :=
  by kernel_check_true

private theorem names_6_0016 : ledger0016.coveredSlot ranks0016 6=true :=
  by kernel_check_true

private theorem names_7_0016 : ledger0016.coveredSlot ranks0016 7=true :=
  by kernel_check_true

private theorem checkedSlots0016 : ledger0016.slotChecks ranks0016=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0016.sortedSlot ranks0016 u && ledger0016.coveredSlot ranks0016 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0016,names_0_0016⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0016,names_1_0016⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0016,names_2_0016⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0016,names_3_0016⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0016,names_4_0016⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0016,names_5_0016⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0016,names_6_0016⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0016,names_7_0016⟩)

private theorem pair0_2_0016 : ledger0016.rawTestPair ranks0016 0 2=true :=
  by kernel_check_true

private theorem pairs0_0016 : (List.finRange 8).all (ledger0016.rawTestPair ranks0016 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0016.rawTestPair ranks0016 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0016 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0016 : (List.finRange 8).all (ledger0016.rawTestPair ranks0016 1)=true :=
  by kernel_check_true

private theorem pair2_3_0016 : ledger0016.rawTestPair ranks0016 2 3=true :=
  by kernel_check_true

private theorem pair2_4_0016 : ledger0016.rawTestPair ranks0016 2 4=true :=
  by kernel_check_true

private theorem pair2_5_0016 : ledger0016.rawTestPair ranks0016 2 5=true :=
  by kernel_check_true

private theorem pair2_6_0016 : ledger0016.rawTestPair ranks0016 2 6=true :=
  by kernel_check_true

private theorem pair2_7_0016 : ledger0016.rawTestPair ranks0016 2 7=true :=
  by kernel_check_true

private theorem pairs2_0016 : (List.finRange 8).all (ledger0016.rawTestPair ranks0016 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0016.rawTestPair ranks0016 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0016 pair2_4_0016 pair2_5_0016 pair2_6_0016 pair2_7_0016

private theorem pairs3_0016 : (List.finRange 8).all (ledger0016.rawTestPair ranks0016 3)=true :=
  by kernel_check_true

private theorem pairs4_0016 : (List.finRange 8).all (ledger0016.rawTestPair ranks0016 4)=true :=
  by kernel_check_true

private theorem pairs5_0016 : (List.finRange 8).all (ledger0016.rawTestPair ranks0016 5)=true :=
  by kernel_check_true

private theorem pairs6_0016 : (List.finRange 8).all (ledger0016.rawTestPair ranks0016 6)=true :=
  by kernel_check_true

private theorem pairs7_0016 : (List.finRange 8).all (ledger0016.rawTestPair ranks0016 7)=true :=
  by kernel_check_true

private theorem tail_0_0016 : ledger0016.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0016 : ledger0016.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0016 : ledger0016.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0016 : ledger0016.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0016 : ledger0016.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0016 : ledger0016.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0016 : ledger0016.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0016 : ledger0016.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0016 : ledger0016.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0016 : ledger0016.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0016 : ledger0016.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0016 : ledger0016.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0016 : ledger0016.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0016 : ledger0016.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0016 : ledger0016.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0016 : ledger0016.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0016 : ledger0016.searchHeader ranks0016=true :=
  ledger0016.header_of_parts ranks0016 checkedSlots0016
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0016.rawTestPair ranks0016 u)) pairs0_0016 pairs1_0016 pairs2_0016 pairs3_0016 pairs4_0016 pairs5_0016 pairs6_0016 pairs7_0016)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0016.tailWindow) tail_0_0016 tail_1_0016 tail_2_0016 tail_3_0016 tail_4_0016 tail_5_0016 tail_6_0016 tail_7_0016 tail_8_0016 tail_9_0016 tail_10_0016 tail_11_0016 tail_12_0016 tail_13_0016 tail_14_0016 tail_15_0016)

private def state0016_0000 : PriceSearch.SearchPosition := ⟨1,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,3),(0,1,2),(3,0,2),(6,1,3)],[2],1560674304⟩

private theorem verified0016_0000 : state0016_0000.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0001 : PriceSearch.SearchPosition := ⟨2,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,3),(0,1,2),(3,0,2)],[2,6],1363083264⟩

private def saved0016_0001 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0000 verified0016_0000 (
    PriceSearch.Saved.empty ledger0016 ranks0016)

private theorem verified0016_0001 : state0016_0001.Tested ledger0016 ranks0016 :=
  saved0016_0001.completes state0016_0001 (by decide +kernel)

private def state0016_0002 : PriceSearch.SearchPosition := ⟨2,11,[(1,0,1),(4,1,4),(7,0,4),(5,0,3),(0,1,2),(3,0,10)],[2,6],1295745024⟩

private theorem verified0016_0002 : state0016_0002.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0003 : PriceSearch.SearchPosition := ⟨2,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,3),(0,1,2),(3,0,9)],[2,6],1292304384⟩

private theorem verified0016_0003 : state0016_0003.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0004 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,3),(0,1,2)],[2,3,6],1142882304⟩

private def saved0016_0004 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0001 verified0016_0001 (
    PriceSearch.Saved.insert state0016_0002 verified0016_0002 (
    PriceSearch.Saved.insert state0016_0003 verified0016_0003 (
    PriceSearch.Saved.empty ledger0016 ranks0016)))

private theorem verified0016_0004 : state0016_0004.Tested ledger0016 ranks0016 :=
  saved0016_0004.completes state0016_0004 (by decide +kernel)

private def state0016_0005 : PriceSearch.SearchPosition := ⟨3,11,[(1,0,1),(4,1,4),(7,0,4),(5,0,3),(0,1,10)],[2,3,6],1092747264⟩

private theorem verified0016_0005 : state0016_0005.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0006 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,3),(0,1,4)],[2,3,6],1087832064⟩

private theorem verified0016_0006 : state0016_0006.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0007 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,3),(0,1,5)],[2,3,6],1089798144⟩

private theorem verified0016_0007 : state0016_0007.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0008 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,3),(0,1,9)],[2,3,6],1089798144⟩

private theorem verified0016_0008 : state0016_0008.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0009 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,3),(0,1,7)],[2,3,6],1089798144⟩

private theorem verified0016_0009 : state0016_0009.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0010 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,3),(0,1,6)],[2,3,6],1086849024⟩

private theorem verified0016_0010 : state0016_0010.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0011 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,3),(0,1,3)],[2,3,6],1082916864⟩

private theorem verified0016_0011 : state0016_0011.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0012 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,3),(0,1,0)],[2,3,6],1082916864⟩

private theorem verified0016_0012 : state0016_0012.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0013 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,3)],[0,2,3,6],939393024⟩

private def saved0016_0013 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0004 verified0016_0004 (
    PriceSearch.Saved.insert state0016_0005 verified0016_0005 (
    PriceSearch.Saved.insert state0016_0006 verified0016_0006 (
    PriceSearch.Saved.insert state0016_0007 verified0016_0007 (
    PriceSearch.Saved.insert state0016_0008 verified0016_0008 (
    PriceSearch.Saved.insert state0016_0009 verified0016_0009 (
    PriceSearch.Saved.insert state0016_0010 verified0016_0010 (
    PriceSearch.Saved.insert state0016_0011 verified0016_0011 (
    PriceSearch.Saved.insert state0016_0012 verified0016_0012 (
    PriceSearch.Saved.empty ledger0016 ranks0016)))))))))

private theorem verified0016_0013 : state0016_0013.Tested ledger0016 ranks0016 :=
  saved0016_0013.completes state0016_0013 (by decide +kernel)

private def state0016_0014 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(4,1,4),(7,0,4),(5,0,10)],[0,2,3,6],878444544⟩

private theorem verified0016_0014 : state0016_0014.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0015 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,7)],[0,2,3,6],883359744⟩

private theorem verified0016_0015 : state0016_0015.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0016 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,6)],[0,2,3,6],876478464⟩

private theorem verified0016_0016 : state0016_0016.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0017 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,9)],[0,2,3,6],867631104⟩

private theorem verified0016_0017 : state0016_0017.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0018 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,8)],[0,2,3,6],871563264⟩

private theorem verified0016_0018 : state0016_0018.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0019 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,5)],[0,2,3,6],869597184⟩

private theorem verified0016_0019 : state0016_0019.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0020 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,1)],[0,2,3,6],868614144⟩

private theorem verified0016_0020 : state0016_0020.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0021 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,2)],[0,2,3,6],865665024⟩

private theorem verified0016_0021 : state0016_0021.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0022 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,4)],[0,2,3,6],873529344⟩

private theorem verified0016_0022 : state0016_0022.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0023 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(7,0,4)],[0,2,3,5,6],707395584⟩

private def saved0016_0023 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0013 verified0016_0013 (
    PriceSearch.Saved.insert state0016_0014 verified0016_0014 (
    PriceSearch.Saved.insert state0016_0015 verified0016_0015 (
    PriceSearch.Saved.insert state0016_0016 verified0016_0016 (
    PriceSearch.Saved.insert state0016_0017 verified0016_0017 (
    PriceSearch.Saved.insert state0016_0018 verified0016_0018 (
    PriceSearch.Saved.insert state0016_0019 verified0016_0019 (
    PriceSearch.Saved.insert state0016_0020 verified0016_0020 (
    PriceSearch.Saved.insert state0016_0021 verified0016_0021 (
    PriceSearch.Saved.insert state0016_0022 verified0016_0022 (
    PriceSearch.Saved.empty ledger0016 ranks0016))))))))))

private theorem verified0016_0023 : state0016_0023.Tested ledger0016 ranks0016 :=
  saved0016_0023.completes state0016_0023 (by decide +kernel)

private def state0016_0024 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(4,1,4),(7,0,10)],[0,2,3,5,6],648118272⟩

private theorem verified0016_0024 : state0016_0024.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0025 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(7,0,8)],[0,2,3,5,6],648609792⟩

private theorem verified0016_0025 : state0016_0025.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0026 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(7,0,2)],[0,2,3,5,6],648609792⟩

private theorem verified0016_0026 : state0016_0026.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0027 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(7,0,7)],[0,2,3,5,6],643694592⟩

private theorem verified0016_0027 : state0016_0027.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0028 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(7,0,5)],[0,2,3,5,6],642711552⟩

private theorem verified0016_0028 : state0016_0028.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0029 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(7,0,9)],[0,2,3,5,6],644677632⟩

private theorem verified0016_0029 : state0016_0029.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0030 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(7,0,6)],[0,2,3,5,6],640745472⟩

private theorem verified0016_0030 : state0016_0030.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0031 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(7,0,3)],[0,2,3,5,6],651558912⟩

private theorem verified0016_0031 : state0016_0031.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0032 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(7,0,1)],[0,2,3,5,6],611254272⟩

private theorem verified0016_0032 : state0016_0032.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0033 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(4,1,4),(7,10,4)],[0,2,3,5,6],602210304⟩

private theorem verified0016_0033 : state0016_0033.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0034 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(7,3,4)],[0,2,3,5,6],599261184⟩

private theorem verified0016_0034 : state0016_0034.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0035 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(7,7,4)],[0,2,3,5,6],599261184⟩

private theorem verified0016_0035 : state0016_0035.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0036 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(7,5,4)],[0,2,3,5,6],598278144⟩

private theorem verified0016_0036 : state0016_0036.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0037 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,3),(7,0,4)],[0,2,3,5,6],651558912⟩

private theorem verified0016_0037 : state0016_0037.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0038 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,5),(7,0,4)],[0,2,3,5,6],646643712⟩

private theorem verified0016_0038 : state0016_0038.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0039 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,8),(7,0,4)],[0,2,3,5,6],648609792⟩

private theorem verified0016_0039 : state0016_0039.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0040 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(4,1,10),(7,0,4)],[0,2,3,5,6],648118272⟩

private theorem verified0016_0040 : state0016_0040.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0041 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(4,1,10),(7,0,10)],[0,2,3,5,6],615972864⟩

private theorem verified0016_0041 : state0016_0041.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0042 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,2),(7,0,4)],[0,2,3,5,6],648609792⟩

private theorem verified0016_0042 : state0016_0042.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0043 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,9),(7,0,4)],[0,2,3,5,6],644677632⟩

private theorem verified0016_0043 : state0016_0043.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0044 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,7),(7,0,4)],[0,2,3,5,6],643694592⟩

private theorem verified0016_0044 : state0016_0044.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0045 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,6),(7,0,4)],[0,2,3,5,6],640745472⟩

private theorem verified0016_0045 : state0016_0045.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0046 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,8)],[0,2,3,5,6,7],431357952⟩

private def saved0016_0046 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0039 verified0016_0039 (
    PriceSearch.Saved.empty ledger0016 ranks0016)

private theorem verified0016_0046 : state0016_0046.Tested ledger0016 ranks0016 :=
  saved0016_0046.completes state0016_0046 (by decide +kernel)

private def state0016_0047 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,4)],[0,2,3,5,6,7],479526912⟩

private def saved0016_0047 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0023 verified0016_0023 (
    PriceSearch.Saved.insert state0016_0024 verified0016_0024 (
    PriceSearch.Saved.insert state0016_0025 verified0016_0025 (
    PriceSearch.Saved.insert state0016_0026 verified0016_0026 (
    PriceSearch.Saved.insert state0016_0027 verified0016_0027 (
    PriceSearch.Saved.insert state0016_0028 verified0016_0028 (
    PriceSearch.Saved.insert state0016_0029 verified0016_0029 (
    PriceSearch.Saved.insert state0016_0030 verified0016_0030 (
    PriceSearch.Saved.insert state0016_0031 verified0016_0031 (
    PriceSearch.Saved.insert state0016_0032 verified0016_0032 (
    PriceSearch.Saved.insert state0016_0033 verified0016_0033 (
    PriceSearch.Saved.insert state0016_0034 verified0016_0034 (
    PriceSearch.Saved.insert state0016_0035 verified0016_0035 (
    PriceSearch.Saved.insert state0016_0036 verified0016_0036 (
    PriceSearch.Saved.empty ledger0016 ranks0016))))))))))))))

private theorem verified0016_0047 : state0016_0047.Tested ledger0016 ranks0016 :=
  saved0016_0047.completes state0016_0047 (by decide +kernel)

private def state0016_0048 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(4,1,10)],[0,2,3,5,6,7],431849472⟩

private def saved0016_0048 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0040 verified0016_0040 (
    PriceSearch.Saved.insert state0016_0041 verified0016_0041 (
    PriceSearch.Saved.empty ledger0016 ranks0016))

private theorem verified0016_0048 : state0016_0048.Tested ledger0016 ranks0016 :=
  saved0016_0048.completes state0016_0048 (by decide +kernel)

private def state0016_0049 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,7)],[0,2,3,5,6,7],426442752⟩

private def saved0016_0049 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0044 verified0016_0044 (
    PriceSearch.Saved.empty ledger0016 ranks0016)

private theorem verified0016_0049 : state0016_0049.Tested ledger0016 ranks0016 :=
  saved0016_0049.completes state0016_0049 (by decide +kernel)

private def state0016_0050 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,2)],[0,2,3,5,6,7],431357952⟩

private def saved0016_0050 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0042 verified0016_0042 (
    PriceSearch.Saved.empty ledger0016 ranks0016)

private theorem verified0016_0050 : state0016_0050.Tested ledger0016 ranks0016 :=
  saved0016_0050.completes state0016_0050 (by decide +kernel)

private def state0016_0051 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,5)],[0,2,3,5,6,7],431357952⟩

private def saved0016_0051 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0038 verified0016_0038 (
    PriceSearch.Saved.empty ledger0016 ranks0016)

private theorem verified0016_0051 : state0016_0051.Tested ledger0016 ranks0016 :=
  saved0016_0051.completes state0016_0051 (by decide +kernel)

private def state0016_0052 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,9)],[0,2,3,5,6,7],428408832⟩

private def saved0016_0052 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0043 verified0016_0043 (
    PriceSearch.Saved.empty ledger0016 ranks0016)

private theorem verified0016_0052 : state0016_0052.Tested ledger0016 ranks0016 :=
  saved0016_0052.completes state0016_0052 (by decide +kernel)

private def state0016_0053 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,6)],[0,2,3,5,6,7],423493632⟩

private def saved0016_0053 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0045 verified0016_0045 (
    PriceSearch.Saved.empty ledger0016 ranks0016)

private theorem verified0016_0053 : state0016_0053.Tested ledger0016 ranks0016 :=
  saved0016_0053.completes state0016_0053 (by decide +kernel)

private def state0016_0054 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,3)],[0,2,3,5,6,7],434307072⟩

private def saved0016_0054 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0037 verified0016_0037 (
    PriceSearch.Saved.empty ledger0016 ranks0016)

private theorem verified0016_0054 : state0016_0054.Tested ledger0016 ranks0016 :=
  saved0016_0054.completes state0016_0054 (by decide +kernel)

private def state0016_0055 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,0)],[0,2,3,5,6,7],411697152⟩

private theorem verified0016_0055 : state0016_0055.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0056 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(4,10,4)],[0,2,3,5,6,7],370409472⟩

private theorem verified0016_0056 : state0016_0056.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0057 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,5,4)],[0,2,3,5,6,7],366477312⟩

private theorem verified0016_0057 : state0016_0057.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0058 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,3,4)],[0,2,3,5,6,7],367460352⟩

private theorem verified0016_0058 : state0016_0058.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0059 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,7,4)],[0,2,3,5,6,7],367460352⟩

private theorem verified0016_0059 : state0016_0059.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0060 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,6,4)],[0,2,3,5,6,7],364511232⟩

private theorem verified0016_0060 : state0016_0060.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0061 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(4,1,4)],[0,2,3,5,6,7],411697152⟩

private theorem verified0016_0061 : state0016_0061.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0062 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(4,1,2)],[0,2,3,5,6,7],410714112⟩

private theorem verified0016_0062 : state0016_0062.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0063 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(4,1,4)],[0,2,3,5,6,7],408748032⟩

private theorem verified0016_0063 : state0016_0063.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0064 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(4,1,3)],[0,2,3,5,6,7],410714112⟩

private theorem verified0016_0064 : state0016_0064.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0065 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,3)],[0,2,3,4,5,6,7],209190912⟩

private def saved0016_0065 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0061 verified0016_0061 (
    PriceSearch.Saved.insert state0016_0062 verified0016_0062 (
    PriceSearch.Saved.empty ledger0016 ranks0016))

private theorem verified0016_0065 : state0016_0065.Tested ledger0016 ranks0016 :=
  saved0016_0065.completes state0016_0065 (by decide +kernel)

private def state0016_0066 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,10)],[0,2,3,4,5,6,7],200835072⟩

private theorem verified0016_0066 : state0016_0066.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0067 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,1)],[0,2,3,4,5,6,7],260308992⟩

private def saved0016_0067 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0046 verified0016_0046 (
    PriceSearch.Saved.insert state0016_0047 verified0016_0047 (
    PriceSearch.Saved.insert state0016_0048 verified0016_0048 (
    PriceSearch.Saved.insert state0016_0049 verified0016_0049 (
    PriceSearch.Saved.insert state0016_0050 verified0016_0050 (
    PriceSearch.Saved.insert state0016_0051 verified0016_0051 (
    PriceSearch.Saved.insert state0016_0052 verified0016_0052 (
    PriceSearch.Saved.insert state0016_0053 verified0016_0053 (
    PriceSearch.Saved.insert state0016_0054 verified0016_0054 (
    PriceSearch.Saved.insert state0016_0055 verified0016_0055 (
    PriceSearch.Saved.insert state0016_0056 verified0016_0056 (
    PriceSearch.Saved.insert state0016_0057 verified0016_0057 (
    PriceSearch.Saved.insert state0016_0058 verified0016_0058 (
    PriceSearch.Saved.insert state0016_0059 verified0016_0059 (
    PriceSearch.Saved.insert state0016_0060 verified0016_0060 (
    PriceSearch.Saved.empty ledger0016 ranks0016)))))))))))))))

private theorem verified0016_0067 : state0016_0067.Tested ledger0016 ranks0016 :=
  saved0016_0067.completes state0016_0067 (by decide +kernel)

private def state0016_0068 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,2)],[0,2,3,4,5,6,7],206241792⟩

private def saved0016_0068 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0063 verified0016_0063 (
    PriceSearch.Saved.insert state0016_0064 verified0016_0064 (
    PriceSearch.Saved.empty ledger0016 ranks0016))

private theorem verified0016_0068 : state0016_0068.Tested ledger0016 ranks0016 :=
  saved0016_0068.completes state0016_0068 (by decide +kernel)

private def state0016_0069 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,5)],[0,2,3,4,5,6,7],203292672⟩

private theorem verified0016_0069 : state0016_0069.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0070 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,9)],[0,2,3,4,5,6,7],199360512⟩

private theorem verified0016_0070 : state0016_0070.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0071 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,6)],[0,2,3,4,5,6,7],195428352⟩

private theorem verified0016_0071 : state0016_0071.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0072 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,7)],[0,2,3,4,5,6,7],194445312⟩

private theorem verified0016_0072 : state0016_0072.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0073 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,8)],[0,2,3,4,5,6,7],191496192⟩

private theorem verified0016_0073 : state0016_0073.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0074 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,4)],[0,2,3,4,5,6,7],206241792⟩

private theorem verified0016_0074 : state0016_0074.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0075 : PriceSearch.SearchPosition := ⟨7,10,[(1,4,1)],[0,2,3,4,5,6,7],147259392⟩

private theorem verified0016_0075 : state0016_0075.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0076 : PriceSearch.SearchPosition := ⟨7,11,[(1,10,1)],[0,2,3,4,5,6,7],150208512⟩

private theorem verified0016_0076 : state0016_0076.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0077 : PriceSearch.SearchPosition := ⟨7,10,[(1,3,1)],[0,2,3,4,5,6,7],149225472⟩

private theorem verified0016_0077 : state0016_0077.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0078 : PriceSearch.SearchPosition := ⟨7,10,[(1,6,1)],[0,2,3,4,5,6,7],145293312⟩

private theorem verified0016_0078 : state0016_0078.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0079 : PriceSearch.SearchPosition := ⟨7,10,[(1,7,1)],[0,2,3,4,5,6,7],145293312⟩

private theorem verified0016_0079 : state0016_0079.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0080 : PriceSearch.SearchPosition := ⟨7,10,[(1,2,1)],[0,2,3,4,5,6,7],143327232⟩

private theorem verified0016_0080 : state0016_0080.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0081 : PriceSearch.SearchPosition := ledger0016.rootPosition

private def saved0016_0081 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0065 verified0016_0065 (
    PriceSearch.Saved.insert state0016_0066 verified0016_0066 (
    PriceSearch.Saved.insert state0016_0067 verified0016_0067 (
    PriceSearch.Saved.insert state0016_0068 verified0016_0068 (
    PriceSearch.Saved.insert state0016_0069 verified0016_0069 (
    PriceSearch.Saved.insert state0016_0070 verified0016_0070 (
    PriceSearch.Saved.insert state0016_0071 verified0016_0071 (
    PriceSearch.Saved.insert state0016_0072 verified0016_0072 (
    PriceSearch.Saved.insert state0016_0073 verified0016_0073 (
    PriceSearch.Saved.insert state0016_0074 verified0016_0074 (
    PriceSearch.Saved.insert state0016_0075 verified0016_0075 (
    PriceSearch.Saved.insert state0016_0076 verified0016_0076 (
    PriceSearch.Saved.insert state0016_0077 verified0016_0077 (
    PriceSearch.Saved.insert state0016_0078 verified0016_0078 (
    PriceSearch.Saved.insert state0016_0079 verified0016_0079 (
    PriceSearch.Saved.insert state0016_0080 verified0016_0080 (
    PriceSearch.Saved.empty ledger0016 ranks0016))))))))))))))))

private theorem verified0016_0081 : state0016_0081.Tested ledger0016 ranks0016 :=
  saved0016_0081.completes state0016_0081 (by decide +kernel)

theorem covered0016 : ledger0016.Certificate :=
  ledger0016.certificate_search ranks0016 checkedHeader0016 verified0016_0081

end Levine.BookPair.PriceChecks


namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0028 : ledger0028.sortedSlot ranks0028 0=true :=
  by kernel_check_true

private theorem ordered_1_0028 : ledger0028.sortedSlot ranks0028 1=true :=
  by kernel_check_true

private theorem ordered_2_0028 : ledger0028.sortedSlot ranks0028 2=true :=
  by kernel_check_true

private theorem ordered_3_0028 : ledger0028.sortedSlot ranks0028 3=true :=
  by kernel_check_true

private theorem ordered_4_0028 : ledger0028.sortedSlot ranks0028 4=true :=
  by kernel_check_true

private theorem ordered_5_0028 : ledger0028.sortedSlot ranks0028 5=true :=
  by kernel_check_true

private theorem ordered_6_0028 : ledger0028.sortedSlot ranks0028 6=true :=
  by kernel_check_true

private theorem ordered_7_0028 : ledger0028.sortedSlot ranks0028 7=true :=
  by kernel_check_true

private theorem names_0_0028 : ledger0028.coveredSlot ranks0028 0=true :=
  by kernel_check_true

private theorem names_1_0028 : ledger0028.coveredSlot ranks0028 1=true :=
  by kernel_check_true

private theorem names_2_0028 : ledger0028.coveredSlot ranks0028 2=true :=
  by kernel_check_true

private theorem names_3_0028 : ledger0028.coveredSlot ranks0028 3=true :=
  by kernel_check_true

private theorem names_4_0028 : ledger0028.coveredSlot ranks0028 4=true :=
  by kernel_check_true

private theorem names_5_0028 : ledger0028.coveredSlot ranks0028 5=true :=
  by kernel_check_true

private theorem names_6_0028 : ledger0028.coveredSlot ranks0028 6=true :=
  by kernel_check_true

private theorem names_7_0028 : ledger0028.coveredSlot ranks0028 7=true :=
  by kernel_check_true

private theorem checkedSlots0028 : ledger0028.slotChecks ranks0028=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0028.sortedSlot ranks0028 u && ledger0028.coveredSlot ranks0028 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0028,names_0_0028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0028,names_1_0028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0028,names_2_0028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0028,names_3_0028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0028,names_4_0028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0028,names_5_0028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0028,names_6_0028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0028,names_7_0028⟩)

private theorem pair0_6_0028 : ledger0028.rawTestPair ranks0028 0 6=true :=
  by kernel_check_true

private theorem pairs0_0028 : (List.finRange 8).all (ledger0028.rawTestPair ranks0028 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0028.rawTestPair ranks0028 0)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair0_6_0028 (by decide +kernel)

private theorem pairs1_0028 : (List.finRange 8).all (ledger0028.rawTestPair ranks0028 1)=true :=
  by kernel_check_true

private theorem pairs2_0028 : (List.finRange 8).all (ledger0028.rawTestPair ranks0028 2)=true :=
  by kernel_check_true

private theorem pairs3_0028 : (List.finRange 8).all (ledger0028.rawTestPair ranks0028 3)=true :=
  by kernel_check_true

private theorem pairs4_0028 : (List.finRange 8).all (ledger0028.rawTestPair ranks0028 4)=true :=
  by kernel_check_true

private theorem pairs5_0028 : (List.finRange 8).all (ledger0028.rawTestPair ranks0028 5)=true :=
  by kernel_check_true

private theorem pairs6_0028 : (List.finRange 8).all (ledger0028.rawTestPair ranks0028 6)=true :=
  by kernel_check_true

private theorem pairs7_0028 : (List.finRange 8).all (ledger0028.rawTestPair ranks0028 7)=true :=
  by kernel_check_true

private theorem tail_0_0028 : ledger0028.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0028 : ledger0028.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0028 : ledger0028.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0028 : ledger0028.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0028 : ledger0028.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0028 : ledger0028.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0028 : ledger0028.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0028 : ledger0028.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0028 : ledger0028.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0028 : ledger0028.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0028 : ledger0028.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0028 : ledger0028.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0028 : ledger0028.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0028 : ledger0028.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0028 : ledger0028.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0028 : ledger0028.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0028 : ledger0028.searchHeader ranks0028=true :=
  ledger0028.header_of_parts ranks0028 checkedSlots0028
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0028.rawTestPair ranks0028 u)) pairs0_0028 pairs1_0028 pairs2_0028 pairs3_0028 pairs4_0028 pairs5_0028 pairs6_0028 pairs7_0028)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0028.tailWindow) tail_0_0028 tail_1_0028 tail_2_0028 tail_3_0028 tail_4_0028 tail_5_0028 tail_6_0028 tail_7_0028 tail_8_0028 tail_9_0028 tail_10_0028 tail_11_0028 tail_12_0028 tail_13_0028 tail_14_0028 tail_15_0028)

private def state0028_0000 : PriceSearch.SearchPosition := ⟨7,10,[(2,1,2)],[0,1,3,4,5,6,7],236716032⟩

private theorem verified0028_0000 : state0028_0000.Tested ledger0028 ranks0028 :=
  by decide +kernel

private def state0028_0001 : PriceSearch.SearchPosition := ledger0028.rootPosition

private def saved0028_0001 : PriceSearch.Saved ledger0028 ranks0028 :=
  PriceSearch.Saved.insert state0028_0000 verified0028_0000 (
    PriceSearch.Saved.empty ledger0028 ranks0028)

private theorem verified0028_0001 : state0028_0001.Tested ledger0028 ranks0028 :=
  saved0028_0001.completes state0028_0001 (by decide +kernel)

theorem covered0028 : ledger0028.Certificate :=
  ledger0028.certificate_search ranks0028 checkedHeader0028 verified0028_0001

private theorem ordered_0_0029 : ledger0029.sortedSlot ranks0029 0=true :=
  by kernel_check_true

private theorem ordered_1_0029 : ledger0029.sortedSlot ranks0029 1=true :=
  by kernel_check_true

private theorem ordered_2_0029 : ledger0029.sortedSlot ranks0029 2=true :=
  by kernel_check_true

private theorem ordered_3_0029 : ledger0029.sortedSlot ranks0029 3=true :=
  by kernel_check_true

private theorem ordered_4_0029 : ledger0029.sortedSlot ranks0029 4=true :=
  by kernel_check_true

private theorem ordered_5_0029 : ledger0029.sortedSlot ranks0029 5=true :=
  by kernel_check_true

private theorem ordered_6_0029 : ledger0029.sortedSlot ranks0029 6=true :=
  by kernel_check_true

private theorem ordered_7_0029 : ledger0029.sortedSlot ranks0029 7=true :=
  by kernel_check_true

private theorem names_0_0029 : ledger0029.coveredSlot ranks0029 0=true :=
  by kernel_check_true

private theorem names_1_0029 : ledger0029.coveredSlot ranks0029 1=true :=
  by kernel_check_true

private theorem names_2_0029 : ledger0029.coveredSlot ranks0029 2=true :=
  by kernel_check_true

private theorem names_3_0029 : ledger0029.coveredSlot ranks0029 3=true :=
  by kernel_check_true

private theorem names_4_0029 : ledger0029.coveredSlot ranks0029 4=true :=
  by kernel_check_true

private theorem names_5_0029 : ledger0029.coveredSlot ranks0029 5=true :=
  by kernel_check_true

private theorem names_6_0029 : ledger0029.coveredSlot ranks0029 6=true :=
  by kernel_check_true

private theorem names_7_0029 : ledger0029.coveredSlot ranks0029 7=true :=
  by kernel_check_true

private theorem checkedSlots0029 : ledger0029.slotChecks ranks0029=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0029.sortedSlot ranks0029 u && ledger0029.coveredSlot ranks0029 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0029,names_0_0029⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0029,names_1_0029⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0029,names_2_0029⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0029,names_3_0029⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0029,names_4_0029⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0029,names_5_0029⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0029,names_6_0029⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0029,names_7_0029⟩)

private theorem pair0_1_0029 : ledger0029.rawTestPair ranks0029 0 1=true :=
  by kernel_check_true

private theorem pair0_2_0029 : ledger0029.rawTestPair ranks0029 0 2=true :=
  by kernel_check_true

private theorem pair0_3_0029 : ledger0029.rawTestPair ranks0029 0 3=true :=
  by kernel_check_true

private theorem pair0_4_0029 : ledger0029.rawTestPair ranks0029 0 4=true :=
  by kernel_check_true

private theorem pair0_5_0029 : ledger0029.rawTestPair ranks0029 0 5=true :=
  by kernel_check_true

private theorem pair0_6_0029 : ledger0029.rawTestPair ranks0029 0 6=true :=
  by kernel_check_true

private theorem pair0_7_0029 : ledger0029.rawTestPair ranks0029 0 7=true :=
  by kernel_check_true

private theorem pairs0_0029 : (List.finRange 8).all (ledger0029.rawTestPair ranks0029 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0029.rawTestPair ranks0029 0)
    (by decide +kernel) pair0_1_0029 pair0_2_0029 pair0_3_0029 pair0_4_0029 pair0_5_0029 pair0_6_0029 pair0_7_0029

private theorem pairs1_0029 : (List.finRange 8).all (ledger0029.rawTestPair ranks0029 1)=true :=
  by kernel_check_true

private theorem pairs2_0029 : (List.finRange 8).all (ledger0029.rawTestPair ranks0029 2)=true :=
  by kernel_check_true

private theorem pairs3_0029 : (List.finRange 8).all (ledger0029.rawTestPair ranks0029 3)=true :=
  by kernel_check_true

private theorem pairs4_0029 : (List.finRange 8).all (ledger0029.rawTestPair ranks0029 4)=true :=
  by kernel_check_true

private theorem pairs5_0029 : (List.finRange 8).all (ledger0029.rawTestPair ranks0029 5)=true :=
  by kernel_check_true

private theorem pairs6_0029 : (List.finRange 8).all (ledger0029.rawTestPair ranks0029 6)=true :=
  by kernel_check_true

private theorem pairs7_0029 : (List.finRange 8).all (ledger0029.rawTestPair ranks0029 7)=true :=
  by kernel_check_true

private theorem tail_0_0029 : ledger0029.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0029 : ledger0029.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0029 : ledger0029.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0029 : ledger0029.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0029 : ledger0029.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0029 : ledger0029.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0029 : ledger0029.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0029 : ledger0029.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0029 : ledger0029.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0029 : ledger0029.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0029 : ledger0029.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0029 : ledger0029.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0029 : ledger0029.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0029 : ledger0029.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0029 : ledger0029.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0029 : ledger0029.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0029 : ledger0029.searchHeader ranks0029=true :=
  ledger0029.header_of_parts ranks0029 checkedSlots0029
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0029.rawTestPair ranks0029 u)) pairs0_0029 pairs1_0029 pairs2_0029 pairs3_0029 pairs4_0029 pairs5_0029 pairs6_0029 pairs7_0029)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0029.tailWindow) tail_0_0029 tail_1_0029 tail_2_0029 tail_3_0029 tail_4_0029 tail_5_0029 tail_6_0029 tail_7_0029 tail_8_0029 tail_9_0029 tail_10_0029 tail_11_0029 tail_12_0029 tail_13_0029 tail_14_0029 tail_15_0029)

private def state0029_0000 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(6,1,4)],[0,1,2,4,5,7],457408512⟩

private theorem verified0029_0000 : state0029_0000.Tested ledger0029 ranks0029 :=
  by decide +kernel

private def state0029_0001 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,1)],[0,1,2,4,5,6,7],231800832⟩

private def saved0029_0001 : PriceSearch.Saved ledger0029 ranks0029 :=
  PriceSearch.Saved.insert state0029_0000 verified0029_0000 (
    PriceSearch.Saved.empty ledger0029 ranks0029)

private theorem verified0029_0001 : state0029_0001.Tested ledger0029 ranks0029 :=
  saved0029_0001.completes state0029_0001 (by decide +kernel)

private def state0029_0002 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,2)],[0,1,2,4,5,6,7],205258752⟩

private theorem verified0029_0002 : state0029_0002.Tested ledger0029 ranks0029 :=
  by decide +kernel

private def state0029_0003 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,3)],[0,1,2,4,5,6,7],205258752⟩

private theorem verified0029_0003 : state0029_0003.Tested ledger0029 ranks0029 :=
  by decide +kernel

private def state0029_0004 : PriceSearch.SearchPosition := ledger0029.rootPosition

private def saved0029_0004 : PriceSearch.Saved ledger0029 ranks0029 :=
  PriceSearch.Saved.insert state0029_0001 verified0029_0001 (
    PriceSearch.Saved.insert state0029_0002 verified0029_0002 (
    PriceSearch.Saved.insert state0029_0003 verified0029_0003 (
    PriceSearch.Saved.empty ledger0029 ranks0029)))

private theorem verified0029_0004 : state0029_0004.Tested ledger0029 ranks0029 :=
  saved0029_0004.completes state0029_0004 (by decide +kernel)

theorem covered0029 : ledger0029.Certificate :=
  ledger0029.certificate_search ranks0029 checkedHeader0029 verified0029_0004

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0026 : ledger0026.sortedSlot ranks0026 0=true :=
  by kernel_check_true

private theorem ordered_1_0026 : ledger0026.sortedSlot ranks0026 1=true :=
  by kernel_check_true

private theorem ordered_2_0026 : ledger0026.sortedSlot ranks0026 2=true :=
  by kernel_check_true

private theorem ordered_3_0026 : ledger0026.sortedSlot ranks0026 3=true :=
  by kernel_check_true

private theorem ordered_4_0026 : ledger0026.sortedSlot ranks0026 4=true :=
  by kernel_check_true

private theorem ordered_5_0026 : ledger0026.sortedSlot ranks0026 5=true :=
  by kernel_check_true

private theorem ordered_6_0026 : ledger0026.sortedSlot ranks0026 6=true :=
  by kernel_check_true

private theorem ordered_7_0026 : ledger0026.sortedSlot ranks0026 7=true :=
  by kernel_check_true

private theorem names_0_0026 : ledger0026.coveredSlot ranks0026 0=true :=
  by kernel_check_true

private theorem names_1_0026 : ledger0026.coveredSlot ranks0026 1=true :=
  by kernel_check_true

private theorem names_2_0026 : ledger0026.coveredSlot ranks0026 2=true :=
  by kernel_check_true

private theorem names_3_0026 : ledger0026.coveredSlot ranks0026 3=true :=
  by kernel_check_true

private theorem names_4_0026 : ledger0026.coveredSlot ranks0026 4=true :=
  by kernel_check_true

private theorem names_5_0026 : ledger0026.coveredSlot ranks0026 5=true :=
  by kernel_check_true

private theorem names_6_0026 : ledger0026.coveredSlot ranks0026 6=true :=
  by kernel_check_true

private theorem names_7_0026 : ledger0026.coveredSlot ranks0026 7=true :=
  by kernel_check_true

private theorem checkedSlots0026 : ledger0026.slotChecks ranks0026=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0026.sortedSlot ranks0026 u && ledger0026.coveredSlot ranks0026 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0026,names_0_0026⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0026,names_1_0026⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0026,names_2_0026⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0026,names_3_0026⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0026,names_4_0026⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0026,names_5_0026⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0026,names_6_0026⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0026,names_7_0026⟩)

private theorem pair0_2_0026 : ledger0026.rawTestPair ranks0026 0 2=true :=
  by kernel_check_true

private theorem pairs0_0026 : (List.finRange 8).all (ledger0026.rawTestPair ranks0026 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0026.rawTestPair ranks0026 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0026 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0026 : (List.finRange 8).all (ledger0026.rawTestPair ranks0026 1)=true :=
  by kernel_check_true

private theorem pairs2_0026 : (List.finRange 8).all (ledger0026.rawTestPair ranks0026 2)=true :=
  by kernel_check_true

private theorem pairs3_0026 : (List.finRange 8).all (ledger0026.rawTestPair ranks0026 3)=true :=
  by kernel_check_true

private theorem pairs4_0026 : (List.finRange 8).all (ledger0026.rawTestPair ranks0026 4)=true :=
  by kernel_check_true

private theorem pairs5_0026 : (List.finRange 8).all (ledger0026.rawTestPair ranks0026 5)=true :=
  by kernel_check_true

private theorem pairs6_0026 : (List.finRange 8).all (ledger0026.rawTestPair ranks0026 6)=true :=
  by kernel_check_true

private theorem pairs7_0026 : (List.finRange 8).all (ledger0026.rawTestPair ranks0026 7)=true :=
  by kernel_check_true

private theorem tail_0_0026 : ledger0026.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0026 : ledger0026.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0026 : ledger0026.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0026 : ledger0026.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0026 : ledger0026.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0026 : ledger0026.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0026 : ledger0026.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0026 : ledger0026.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0026 : ledger0026.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0026 : ledger0026.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0026 : ledger0026.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0026 : ledger0026.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0026 : ledger0026.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0026 : ledger0026.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0026 : ledger0026.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0026 : ledger0026.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0026 : ledger0026.searchHeader ranks0026=true :=
  ledger0026.header_of_parts ranks0026 checkedSlots0026
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0026.rawTestPair ranks0026 u)) pairs0_0026 pairs1_0026 pairs2_0026 pairs3_0026 pairs4_0026 pairs5_0026 pairs6_0026 pairs7_0026)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0026.tailWindow) tail_0_0026 tail_1_0026 tail_2_0026 tail_3_0026 tail_4_0026 tail_5_0026 tail_6_0026 tail_7_0026 tail_8_0026 tail_9_0026 tail_10_0026 tail_11_0026 tail_12_0026 tail_13_0026 tail_14_0026 tail_15_0026)

private def state0026_0000 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(3,0,2)],[0,2,4,5,6,7],454754304⟩

private theorem verified0026_0000 : state0026_0000.Tested ledger0026 ranks0026 :=
  by decide +kernel

private def state0026_0001 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,1)],[0,2,3,4,5,6,7],233275392⟩

private def saved0026_0001 : PriceSearch.Saved ledger0026 ranks0026 :=
  PriceSearch.Saved.insert state0026_0000 verified0026_0000 (
    PriceSearch.Saved.empty ledger0026 ranks0026)

private theorem verified0026_0001 : state0026_0001.Tested ledger0026 ranks0026 :=
  saved0026_0001.completes state0026_0001 (by decide +kernel)

private def state0026_0002 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,6)],[0,2,3,4,5,6,7],199852032⟩

private theorem verified0026_0002 : state0026_0002.Tested ledger0026 ranks0026 :=
  by decide +kernel

private def state0026_0003 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,2)],[0,2,3,4,5,6,7],221478912⟩

private theorem verified0026_0003 : state0026_0003.Tested ledger0026 ranks0026 :=
  by decide +kernel

private def state0026_0004 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,9)],[0,2,3,4,5,6,7],197885952⟩

private theorem verified0026_0004 : state0026_0004.Tested ledger0026 ranks0026 :=
  by decide +kernel

private def state0026_0005 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,10)],[0,2,3,4,5,6,7],197885952⟩

private theorem verified0026_0005 : state0026_0005.Tested ledger0026 ranks0026 :=
  by decide +kernel

private def state0026_0006 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,7)],[0,2,3,4,5,6,7],198377472⟩

private theorem verified0026_0006 : state0026_0006.Tested ledger0026 ranks0026 :=
  by decide +kernel

private def state0026_0007 : PriceSearch.SearchPosition := ledger0026.rootPosition

private def saved0026_0007 : PriceSearch.Saved ledger0026 ranks0026 :=
  PriceSearch.Saved.insert state0026_0001 verified0026_0001 (
    PriceSearch.Saved.insert state0026_0002 verified0026_0002 (
    PriceSearch.Saved.insert state0026_0003 verified0026_0003 (
    PriceSearch.Saved.insert state0026_0004 verified0026_0004 (
    PriceSearch.Saved.insert state0026_0005 verified0026_0005 (
    PriceSearch.Saved.insert state0026_0006 verified0026_0006 (
    PriceSearch.Saved.empty ledger0026 ranks0026))))))

private theorem verified0026_0007 : state0026_0007.Tested ledger0026 ranks0026 :=
  saved0026_0007.completes state0026_0007 (by decide +kernel)

theorem covered0026 : ledger0026.Certificate :=
  ledger0026.certificate_search ranks0026 checkedHeader0026 verified0026_0007

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0025 : ledger0025.sortedSlot ranks0025 0=true :=
  by kernel_check_true

private theorem ordered_1_0025 : ledger0025.sortedSlot ranks0025 1=true :=
  by kernel_check_true

private theorem ordered_2_0025 : ledger0025.sortedSlot ranks0025 2=true :=
  by kernel_check_true

private theorem ordered_3_0025 : ledger0025.sortedSlot ranks0025 3=true :=
  by kernel_check_true

private theorem ordered_4_0025 : ledger0025.sortedSlot ranks0025 4=true :=
  by kernel_check_true

private theorem ordered_5_0025 : ledger0025.sortedSlot ranks0025 5=true :=
  by kernel_check_true

private theorem ordered_6_0025 : ledger0025.sortedSlot ranks0025 6=true :=
  by kernel_check_true

private theorem ordered_7_0025 : ledger0025.sortedSlot ranks0025 7=true :=
  by kernel_check_true

private theorem names_0_0025 : ledger0025.coveredSlot ranks0025 0=true :=
  by kernel_check_true

private theorem names_1_0025 : ledger0025.coveredSlot ranks0025 1=true :=
  by kernel_check_true

private theorem names_2_0025 : ledger0025.coveredSlot ranks0025 2=true :=
  by kernel_check_true

private theorem names_3_0025 : ledger0025.coveredSlot ranks0025 3=true :=
  by kernel_check_true

private theorem names_4_0025 : ledger0025.coveredSlot ranks0025 4=true :=
  by kernel_check_true

private theorem names_5_0025 : ledger0025.coveredSlot ranks0025 5=true :=
  by kernel_check_true

private theorem names_6_0025 : ledger0025.coveredSlot ranks0025 6=true :=
  by kernel_check_true

private theorem names_7_0025 : ledger0025.coveredSlot ranks0025 7=true :=
  by kernel_check_true

private theorem checkedSlots0025 : ledger0025.slotChecks ranks0025=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0025.sortedSlot ranks0025 u && ledger0025.coveredSlot ranks0025 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0025,names_0_0025⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0025,names_1_0025⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0025,names_2_0025⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0025,names_3_0025⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0025,names_4_0025⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0025,names_5_0025⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0025,names_6_0025⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0025,names_7_0025⟩)

private theorem pair0_2_0025 : ledger0025.rawTestPair ranks0025 0 2=true :=
  by kernel_check_true

private theorem pair0_3_0025 : ledger0025.rawTestPair ranks0025 0 3=true :=
  by kernel_check_true

private theorem pairs0_0025 : (List.finRange 8).all (ledger0025.rawTestPair ranks0025 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0025.rawTestPair ranks0025 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0025 pair0_3_0025 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0025 : (List.finRange 8).all (ledger0025.rawTestPair ranks0025 1)=true :=
  by kernel_check_true

private theorem pairs2_0025 : (List.finRange 8).all (ledger0025.rawTestPair ranks0025 2)=true :=
  by kernel_check_true

private theorem pairs3_0025 : (List.finRange 8).all (ledger0025.rawTestPair ranks0025 3)=true :=
  by kernel_check_true

private theorem pairs4_0025 : (List.finRange 8).all (ledger0025.rawTestPair ranks0025 4)=true :=
  by kernel_check_true

private theorem pairs5_0025 : (List.finRange 8).all (ledger0025.rawTestPair ranks0025 5)=true :=
  by kernel_check_true

private theorem pairs6_0025 : (List.finRange 8).all (ledger0025.rawTestPair ranks0025 6)=true :=
  by kernel_check_true

private theorem pairs7_0025 : (List.finRange 8).all (ledger0025.rawTestPair ranks0025 7)=true :=
  by kernel_check_true

private theorem tail_0_0025 : ledger0025.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0025 : ledger0025.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0025 : ledger0025.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0025 : ledger0025.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0025 : ledger0025.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0025 : ledger0025.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0025 : ledger0025.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0025 : ledger0025.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0025 : ledger0025.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0025 : ledger0025.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0025 : ledger0025.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0025 : ledger0025.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0025 : ledger0025.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0025 : ledger0025.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0025 : ledger0025.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0025 : ledger0025.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0025 : ledger0025.searchHeader ranks0025=true :=
  ledger0025.header_of_parts ranks0025 checkedSlots0025
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0025.rawTestPair ranks0025 u)) pairs0_0025 pairs1_0025 pairs2_0025 pairs3_0025 pairs4_0025 pairs5_0025 pairs6_0025 pairs7_0025)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0025.tailWindow) tail_0_0025 tail_1_0025 tail_2_0025 tail_3_0025 tail_4_0025 tail_5_0025 tail_6_0025 tail_7_0025 tail_8_0025 tail_9_0025 tail_10_0025 tail_11_0025 tail_12_0025 tail_13_0025 tail_14_0025 tail_15_0025)

private def state0025_0000 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(5,0,4),(4,1,3),(6,1,4),(7,0,3),(2,1,2)],[0],1548877824⟩

private theorem verified0025_0000 : state0025_0000.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0001 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(5,0,4),(4,1,3),(6,1,4),(7,0,3)],[0,2],1371930624⟩

private def saved0025_0001 : PriceSearch.Saved ledger0025 ranks0025 :=
  PriceSearch.Saved.insert state0025_0000 verified0025_0000 (
    PriceSearch.Saved.empty ledger0025 ranks0025)

private theorem verified0025_0001 : state0025_0001.Tested ledger0025 ranks0025 :=
  saved0025_0001.completes state0025_0001 (by decide +kernel)

private def state0025_0002 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(5,0,4),(4,1,3),(6,1,4)],[0,2,7],1156644864⟩

private def saved0025_0002 : PriceSearch.Saved ledger0025 ranks0025 :=
  PriceSearch.Saved.insert state0025_0001 verified0025_0001 (
    PriceSearch.Saved.empty ledger0025 ranks0025)

private theorem verified0025_0002 : state0025_0002.Tested ledger0025 ranks0025 :=
  saved0025_0002.completes state0025_0002 (by decide +kernel)

private def state0025_0003 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(5,0,4),(4,1,3),(6,1,3)],[0,2,7],1089994752⟩

private theorem verified0025_0003 : state0025_0003.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0004 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(5,0,4),(4,1,3)],[0,2,6,7],921894912⟩

private def saved0025_0004 : PriceSearch.Saved ledger0025 ranks0025 :=
  PriceSearch.Saved.insert state0025_0002 verified0025_0002 (
    PriceSearch.Saved.insert state0025_0003 verified0025_0003 (
    PriceSearch.Saved.empty ledger0025 ranks0025))

private theorem verified0025_0004 : state0025_0004.Tested ledger0025 ranks0025 :=
  saved0025_0004.completes state0025_0004 (by decide +kernel)

private def state0025_0005 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(5,0,4),(4,1,10)],[0,2,6,7],872742912⟩

private theorem verified0025_0005 : state0025_0005.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0006 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(5,0,4),(4,1,4)],[0,2,6,7],868810752⟩

private theorem verified0025_0006 : state0025_0006.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0007 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(5,0,4),(4,1,8)],[0,2,6,7],869793792⟩

private theorem verified0025_0007 : state0025_0007.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0008 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(5,0,4),(4,1,6)],[0,2,6,7],868810752⟩

private theorem verified0025_0008 : state0025_0008.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0009 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(5,0,4),(4,1,9)],[0,2,6,7],867827712⟩

private theorem verified0025_0009 : state0025_0009.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0010 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,0,4)],[0,2,4,6,7],718405632⟩

private def saved0025_0010 : PriceSearch.Saved ledger0025 ranks0025 :=
  PriceSearch.Saved.insert state0025_0004 verified0025_0004 (
    PriceSearch.Saved.insert state0025_0005 verified0025_0005 (
    PriceSearch.Saved.insert state0025_0006 verified0025_0006 (
    PriceSearch.Saved.insert state0025_0007 verified0025_0007 (
    PriceSearch.Saved.insert state0025_0008 verified0025_0008 (
    PriceSearch.Saved.insert state0025_0009 verified0025_0009 (
    PriceSearch.Saved.empty ledger0025 ranks0025))))))

private theorem verified0025_0010 : state0025_0010.Tested ledger0025 ranks0025 :=
  saved0025_0010.completes state0025_0010 (by decide +kernel)

private def state0025_0011 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,0,3)],[0,2,4,6,7],658440192⟩

private theorem verified0025_0011 : state0025_0011.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0012 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,0,8)],[0,2,4,6,7],656474112⟩

private theorem verified0025_0012 : state0025_0012.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0013 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(5,0,10)],[0,2,4,6,7],659423232⟩

private theorem verified0025_0013 : state0025_0013.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0014 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,0,6)],[0,2,4,6,7],655491072⟩

private theorem verified0025_0014 : state0025_0014.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0015 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,0,9)],[0,2,4,6,7],655491072⟩

private theorem verified0025_0015 : state0025_0015.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0016 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,0,2)],[0,2,4,6,7],648609792⟩

private theorem verified0025_0016 : state0025_0016.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0017 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,0,7)],[0,2,4,6,7],651558912⟩

private theorem verified0025_0017 : state0025_0017.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0018 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(5,0,4)],[0,2,4,6,7],667287552⟩

private theorem verified0025_0018 : state0025_0018.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0019 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],492306432⟩

private def saved0025_0019 : PriceSearch.Saved ledger0025 ranks0025 :=
  PriceSearch.Saved.insert state0025_0010 verified0025_0010 (
    PriceSearch.Saved.insert state0025_0011 verified0025_0011 (
    PriceSearch.Saved.insert state0025_0012 verified0025_0012 (
    PriceSearch.Saved.insert state0025_0013 verified0025_0013 (
    PriceSearch.Saved.insert state0025_0014 verified0025_0014 (
    PriceSearch.Saved.insert state0025_0015 verified0025_0015 (
    PriceSearch.Saved.insert state0025_0016 verified0025_0016 (
    PriceSearch.Saved.insert state0025_0017 verified0025_0017 (
    PriceSearch.Saved.empty ledger0025 ranks0025))))))))

private theorem verified0025_0019 : state0025_0019.Tested ledger0025 ranks0025 :=
  saved0025_0019.completes state0025_0019 (by decide +kernel)

private def state0025_0020 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],441188352⟩

private def saved0025_0020 : PriceSearch.Saved ledger0025 ranks0025 :=
  PriceSearch.Saved.insert state0025_0018 verified0025_0018 (
    PriceSearch.Saved.empty ledger0025 ranks0025)

private theorem verified0025_0020 : state0025_0020.Tested ledger0025 ranks0025 :=
  saved0025_0020.completes state0025_0020 (by decide +kernel)

private def state0025_0021 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,10)],[0,2,4,5,6,7],437747712⟩

private theorem verified0025_0021 : state0025_0021.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0022 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],439222272⟩

private theorem verified0025_0022 : state0025_0022.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0023 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],435290112⟩

private theorem verified0025_0023 : state0025_0023.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0024 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],434307072⟩

private theorem verified0025_0024 : state0025_0024.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0025 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],433324032⟩

private theorem verified0025_0025 : state0025_0025.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0026 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],440205312⟩

private theorem verified0025_0026 : state0025_0026.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0027 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],428408832⟩

private theorem verified0025_0027 : state0025_0027.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0028 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],426442752⟩

private theorem verified0025_0028 : state0025_0028.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0029 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,6,2)],[0,2,4,5,6,7],379256832⟩

private theorem verified0025_0029 : state0025_0029.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0030 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,8,2)],[0,2,4,5,6,7],379256832⟩

private theorem verified0025_0030 : state0025_0030.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0031 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,2)],[0,2,4,5,6,7],376307712⟩

private theorem verified0025_0031 : state0025_0031.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0032 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,2)],[0,2,4,5,6,7],378273792⟩

private theorem verified0025_0032 : state0025_0032.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0033 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(4,1,4)],[0,1,2,5,6,7],433324032⟩

private theorem verified0025_0033 : state0025_0033.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0034 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(4,1,3)],[0,1,2,5,6,7],418578432⟩

private theorem verified0025_0034 : state0025_0034.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0035 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],203784192⟩

private theorem verified0025_0035 : state0025_0035.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0036 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,8)],[0,1,2,4,5,6,7],200343552⟩

private theorem verified0025_0036 : state0025_0036.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0037 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],260308992⟩

private def saved0025_0037 : PriceSearch.Saved ledger0025 ranks0025 :=
  PriceSearch.Saved.insert state0025_0019 verified0025_0019 (
    PriceSearch.Saved.insert state0025_0020 verified0025_0020 (
    PriceSearch.Saved.insert state0025_0021 verified0025_0021 (
    PriceSearch.Saved.insert state0025_0022 verified0025_0022 (
    PriceSearch.Saved.insert state0025_0023 verified0025_0023 (
    PriceSearch.Saved.insert state0025_0024 verified0025_0024 (
    PriceSearch.Saved.insert state0025_0025 verified0025_0025 (
    PriceSearch.Saved.insert state0025_0026 verified0025_0026 (
    PriceSearch.Saved.insert state0025_0027 verified0025_0027 (
    PriceSearch.Saved.insert state0025_0028 verified0025_0028 (
    PriceSearch.Saved.insert state0025_0029 verified0025_0029 (
    PriceSearch.Saved.insert state0025_0030 verified0025_0030 (
    PriceSearch.Saved.insert state0025_0031 verified0025_0031 (
    PriceSearch.Saved.insert state0025_0032 verified0025_0032 (
    PriceSearch.Saved.empty ledger0025 ranks0025))))))))))))))

private theorem verified0025_0037 : state0025_0037.Tested ledger0025 ranks0025 :=
  saved0025_0037.completes state0025_0037 (by decide +kernel)

private def state0025_0038 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,5)],[0,1,2,4,5,6,7],194445312⟩

private theorem verified0025_0038 : state0025_0038.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0039 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,6)],[0,1,2,4,5,6,7],201326592⟩

private theorem verified0025_0039 : state0025_0039.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0040 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,2)],[0,1,2,4,5,6,7],220987392⟩

private def saved0025_0040 : PriceSearch.Saved ledger0025 ranks0025 :=
  PriceSearch.Saved.insert state0025_0033 verified0025_0033 (
    PriceSearch.Saved.insert state0025_0034 verified0025_0034 (
    PriceSearch.Saved.empty ledger0025 ranks0025))

private theorem verified0025_0040 : state0025_0040.Tested ledger0025 ranks0025 :=
  saved0025_0040.completes state0025_0040 (by decide +kernel)

private def state0025_0041 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],199360512⟩

private theorem verified0025_0041 : state0025_0041.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0042 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,7)],[0,1,2,4,5,6,7],194445312⟩

private theorem verified0025_0042 : state0025_0042.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0043 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,4)],[0,1,2,4,5,6,7],209190912⟩

private theorem verified0025_0043 : state0025_0043.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0044 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,1)],[0,1,2,4,5,6,7],151191552⟩

private theorem verified0025_0044 : state0025_0044.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0045 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,3)],[0,1,2,4,5,6,7],206241792⟩

private theorem verified0025_0045 : state0025_0045.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0046 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,1)],[0,1,2,4,5,6,7],145293312⟩

private theorem verified0025_0046 : state0025_0046.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0047 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,1)],[0,1,2,4,5,6,7],155123712⟩

private theorem verified0025_0047 : state0025_0047.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0048 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,1)],[0,1,2,4,5,6,7],156106752⟩

private theorem verified0025_0048 : state0025_0048.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0049 : PriceSearch.SearchPosition := ledger0025.rootPosition

private def saved0025_0049 : PriceSearch.Saved ledger0025 ranks0025 :=
  PriceSearch.Saved.insert state0025_0035 verified0025_0035 (
    PriceSearch.Saved.insert state0025_0036 verified0025_0036 (
    PriceSearch.Saved.insert state0025_0037 verified0025_0037 (
    PriceSearch.Saved.insert state0025_0038 verified0025_0038 (
    PriceSearch.Saved.insert state0025_0039 verified0025_0039 (
    PriceSearch.Saved.insert state0025_0040 verified0025_0040 (
    PriceSearch.Saved.insert state0025_0041 verified0025_0041 (
    PriceSearch.Saved.insert state0025_0042 verified0025_0042 (
    PriceSearch.Saved.insert state0025_0043 verified0025_0043 (
    PriceSearch.Saved.insert state0025_0044 verified0025_0044 (
    PriceSearch.Saved.insert state0025_0045 verified0025_0045 (
    PriceSearch.Saved.insert state0025_0046 verified0025_0046 (
    PriceSearch.Saved.insert state0025_0047 verified0025_0047 (
    PriceSearch.Saved.insert state0025_0048 verified0025_0048 (
    PriceSearch.Saved.empty ledger0025 ranks0025))))))))))))))

private theorem verified0025_0049 : state0025_0049.Tested ledger0025 ranks0025 :=
  saved0025_0049.completes state0025_0049 (by decide +kernel)

theorem covered0025 : ledger0025.Certificate :=
  ledger0025.certificate_search ranks0025 checkedHeader0025 verified0025_0049

end Levine.BookPair.PriceChecks
