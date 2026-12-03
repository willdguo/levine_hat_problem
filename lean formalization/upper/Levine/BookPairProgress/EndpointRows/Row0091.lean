import Levine.BookPairPriceData.Part011
import Levine.BookPairPriceData.Part012
import Levine.BookPairPriceData.Part014
import Levine.BookPairPriceData.Part019
import Levine.BookPairPriceData.Part023
import Levine.BookPairPriceRankData.Part011
import Levine.BookPairPriceRankData.Part012
import Levine.BookPairPriceRankData.Part014
import Levine.BookPairPriceRankData.Part019
import Levine.BookPairPriceRankData.Part023
import Levine.BookPairPriceSlotChecks
import Levine.Quotient.CensusBoolean


namespace Levine.BookPair.Verified.Endpoints
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0091 : ledger0091.sortedSlot ranks0091 0=true :=
  by kernel_check_true

private theorem ordered_1_0091 : ledger0091.sortedSlot ranks0091 1=true :=
  by kernel_check_true

private theorem ordered_2_0091 : ledger0091.sortedSlot ranks0091 2=true :=
  by kernel_check_true

private theorem ordered_3_0091 : ledger0091.sortedSlot ranks0091 3=true :=
  by kernel_check_true

private theorem ordered_4_0091 : ledger0091.sortedSlot ranks0091 4=true :=
  by kernel_check_true

private theorem ordered_5_0091 : ledger0091.sortedSlot ranks0091 5=true :=
  by kernel_check_true

private theorem ordered_6_0091 : ledger0091.sortedSlot ranks0091 6=true :=
  by kernel_check_true

private theorem ordered_7_0091 : ledger0091.sortedSlot ranks0091 7=true :=
  by kernel_check_true

private theorem names_0_0091 : ledger0091.coveredSlot ranks0091 0=true :=
  by kernel_check_true

private theorem names_1_0091 : ledger0091.coveredSlot ranks0091 1=true :=
  by kernel_check_true

private theorem names_2_0091 : ledger0091.coveredSlot ranks0091 2=true :=
  by kernel_check_true

private theorem names_3_0091 : ledger0091.coveredSlot ranks0091 3=true :=
  by kernel_check_true

private theorem names_4_0091 : ledger0091.coveredSlot ranks0091 4=true :=
  by kernel_check_true

private theorem names_5_0091 : ledger0091.coveredSlot ranks0091 5=true :=
  by kernel_check_true

private theorem names_6_0091 : ledger0091.coveredSlot ranks0091 6=true :=
  by kernel_check_true

private theorem names_7_0091 : ledger0091.coveredSlot ranks0091 7=true :=
  by kernel_check_true

private theorem checkedSlots0091 : ledger0091.slotChecks ranks0091=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0091.sortedSlot ranks0091 u && ledger0091.coveredSlot ranks0091 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0091,names_0_0091⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0091,names_1_0091⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0091,names_2_0091⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0091,names_3_0091⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0091,names_4_0091⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0091,names_5_0091⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0091,names_6_0091⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0091,names_7_0091⟩)

private theorem pair0_2_0091 : ledger0091.rawTestPair ranks0091 0 2=true :=
  by kernel_check_true

private theorem pairs0_0091 : (List.finRange 8).all (ledger0091.rawTestPair ranks0091 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0091.rawTestPair ranks0091 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0091 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0091 : (List.finRange 8).all (ledger0091.rawTestPair ranks0091 1)=true :=
  by kernel_check_true

private theorem pair2_3_0091 : ledger0091.rawTestPair ranks0091 2 3=true :=
  by kernel_check_true

private theorem pair2_4_0091 : ledger0091.rawTestPair ranks0091 2 4=true :=
  by kernel_check_true

private theorem pair2_5_0091 : ledger0091.rawTestPair ranks0091 2 5=true :=
  by kernel_check_true

private theorem pair2_6_0091 : ledger0091.rawTestPair ranks0091 2 6=true :=
  by kernel_check_true

private theorem pair2_7_0091 : ledger0091.rawTestPair ranks0091 2 7=true :=
  by kernel_check_true

private theorem pairs2_0091 : (List.finRange 8).all (ledger0091.rawTestPair ranks0091 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0091.rawTestPair ranks0091 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0091 pair2_4_0091 pair2_5_0091 pair2_6_0091 pair2_7_0091

private theorem pairs3_0091 : (List.finRange 8).all (ledger0091.rawTestPair ranks0091 3)=true :=
  by kernel_check_true

private theorem pairs4_0091 : (List.finRange 8).all (ledger0091.rawTestPair ranks0091 4)=true :=
  by kernel_check_true

private theorem pairs5_0091 : (List.finRange 8).all (ledger0091.rawTestPair ranks0091 5)=true :=
  by kernel_check_true

private theorem pairs6_0091 : (List.finRange 8).all (ledger0091.rawTestPair ranks0091 6)=true :=
  by kernel_check_true

private theorem pairs7_0091 : (List.finRange 8).all (ledger0091.rawTestPair ranks0091 7)=true :=
  by kernel_check_true

private theorem tail_0_0091 : ledger0091.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0091 : ledger0091.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0091 : ledger0091.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0091 : ledger0091.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0091 : ledger0091.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0091 : ledger0091.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0091 : ledger0091.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0091 : ledger0091.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0091 : ledger0091.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0091 : ledger0091.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0091 : ledger0091.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0091 : ledger0091.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0091 : ledger0091.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0091 : ledger0091.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0091 : ledger0091.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0091 : ledger0091.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0091 : ledger0091.searchHeader ranks0091=true :=
  ledger0091.header_of_parts ranks0091 checkedSlots0091
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0091.rawTestPair ranks0091 u)) pairs0_0091 pairs1_0091 pairs2_0091 pairs3_0091 pairs4_0091 pairs5_0091 pairs6_0091 pairs7_0091)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0091.tailWindow) tail_0_0091 tail_1_0091 tail_2_0091 tail_3_0091 tail_4_0091 tail_5_0091 tail_6_0091 tail_7_0091 tail_8_0091 tail_9_0091 tail_10_0091 tail_11_0091 tail_12_0091 tail_13_0091 tail_14_0091 tail_15_0091)

private def state0091_0000 : PriceSearch.SearchPosition := ⟨2,10,[(1,0,1),(5,0,3),(7,0,4),(4,1,4),(6,1,3),(3,0,2)],[0,2],1356865536⟩

private theorem verified0091_0000 : state0091_0000.Tested ledger0091 ranks0091 :=
  by decide +kernel

private def state0091_0001 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(5,0,3),(7,0,4),(4,1,4),(6,1,3)],[0,2,3],1167212544⟩

private def saved0091_0001 : PriceSearch.Saved ledger0091 ranks0091 :=
  PriceSearch.Saved.insert state0091_0000 verified0091_0000 (
    PriceSearch.Saved.empty ledger0091 ranks0091)

private theorem verified0091_0001 : state0091_0001.Tested ledger0091 ranks0091 :=
  saved0091_0001.completes state0091_0001 (by decide +kernel)

private def state0091_0002 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(5,0,3),(7,0,4),(4,1,4)],[0,2,3,6],943325184⟩

private def saved0091_0002 : PriceSearch.Saved ledger0091 ranks0091 :=
  PriceSearch.Saved.insert state0091_0001 verified0091_0001 (
    PriceSearch.Saved.empty ledger0091 ranks0091)

private theorem verified0091_0002 : state0091_0002.Tested ledger0091 ranks0091 :=
  saved0091_0002.completes state0091_0002 (by decide +kernel)

private def state0091_0003 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(5,0,3),(7,0,4),(4,1,10)],[0,2,3,6],871317504⟩

private theorem verified0091_0003 : state0091_0003.Tested ledger0091 ranks0091 :=
  by decide +kernel

private def state0091_0004 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(5,0,3),(7,0,4)],[0,2,3,4,6],715081728⟩

private def saved0091_0004 : PriceSearch.Saved ledger0091 ranks0091 :=
  PriceSearch.Saved.insert state0091_0002 verified0091_0002 (
    PriceSearch.Saved.insert state0091_0003 verified0091_0003 (
    PriceSearch.Saved.empty ledger0091 ranks0091))

private theorem verified0091_0004 : state0091_0004.Tested ledger0091 ranks0091 :=
  saved0091_0004.completes state0091_0004 (by decide +kernel)

private def state0091_0005 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(5,0,3),(7,0,10)],[0,2,3,4,6],657936384⟩

private theorem verified0091_0005 : state0091_0005.Tested ledger0091 ranks0091 :=
  by decide +kernel

private def state0091_0006 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(5,0,3),(7,0,9)],[0,2,3,4,6],655663104⟩

private theorem verified0091_0006 : state0091_0006.Tested ledger0091 ranks0091 :=
  by decide +kernel

private def state0091_0007 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(5,0,3),(7,0,8)],[0,2,3,4,6],654925824⟩

private theorem verified0091_0007 : state0091_0007.Tested ledger0091 ranks0091 :=
  by decide +kernel

private def state0091_0008 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(5,0,3)],[0,2,3,4,6,7],489357312⟩

private def saved0091_0008 : PriceSearch.Saved ledger0091 ranks0091 :=
  PriceSearch.Saved.insert state0091_0004 verified0091_0004 (
    PriceSearch.Saved.insert state0091_0005 verified0091_0005 (
    PriceSearch.Saved.insert state0091_0006 verified0091_0006 (
    PriceSearch.Saved.insert state0091_0007 verified0091_0007 (
    PriceSearch.Saved.empty ledger0091 ranks0091))))

private theorem verified0091_0008 : state0091_0008.Tested ledger0091 ranks0091 :=
  saved0091_0008.completes state0091_0008 (by decide +kernel)

private def state0091_0009 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(5,0,10)],[0,2,3,4,6,7],439769088⟩

private theorem verified0091_0009 : state0091_0009.Tested ledger0091 ranks0091 :=
  by decide +kernel

private def state0091_0010 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(5,0,9)],[0,2,3,4,6,7],437557248⟩

private theorem verified0091_0010 : state0091_0010.Tested ledger0091 ranks0091 :=
  by decide +kernel

private def state0091_0011 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(5,0,4)],[0,2,3,4,6,7],443455488⟩

private theorem verified0091_0011 : state0091_0011.Tested ledger0091 ranks0091 :=
  by decide +kernel

private def state0091_0012 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(5,0,7)],[0,2,3,4,6,7],440721408⟩

private theorem verified0091_0012 : state0091_0012.Tested ledger0091 ranks0091 :=
  by decide +kernel

private def state0091_0013 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(5,0,6)],[0,2,3,4,6,7],436328448⟩

private theorem verified0091_0013 : state0091_0013.Tested ledger0091 ranks0091 :=
  by decide +kernel

private def state0091_0014 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,1)],[0,2,3,4,5,6,7],258465792⟩

private def saved0091_0014 : PriceSearch.Saved ledger0091 ranks0091 :=
  PriceSearch.Saved.insert state0091_0008 verified0091_0008 (
    PriceSearch.Saved.insert state0091_0009 verified0091_0009 (
    PriceSearch.Saved.insert state0091_0010 verified0091_0010 (
    PriceSearch.Saved.insert state0091_0011 verified0091_0011 (
    PriceSearch.Saved.insert state0091_0012 verified0091_0012 (
    PriceSearch.Saved.insert state0091_0013 verified0091_0013 (
    PriceSearch.Saved.empty ledger0091 ranks0091))))))

private theorem verified0091_0014 : state0091_0014.Tested ledger0091 ranks0091 :=
  saved0091_0014.completes state0091_0014 (by decide +kernel)

private def state0091_0015 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,2)],[0,2,3,4,5,6,7],198991872⟩

private theorem verified0091_0015 : state0091_0015.Tested ledger0091 ranks0091 :=
  by decide +kernel

private def state0091_0016 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,3)],[0,2,3,4,5,6,7],196251648⟩

private theorem verified0091_0016 : state0091_0016.Tested ledger0091 ranks0091 :=
  by decide +kernel

private def state0091_0017 : PriceSearch.SearchPosition := ledger0091.rootPosition

private def saved0091_0017 : PriceSearch.Saved ledger0091 ranks0091 :=
  PriceSearch.Saved.insert state0091_0014 verified0091_0014 (
    PriceSearch.Saved.insert state0091_0015 verified0091_0015 (
    PriceSearch.Saved.insert state0091_0016 verified0091_0016 (
    PriceSearch.Saved.empty ledger0091 ranks0091)))

private theorem verified0091_0017 : state0091_0017.Tested ledger0091 ranks0091 :=
  saved0091_0017.completes state0091_0017 (by decide +kernel)

theorem covered0091 : ledger0091.Certificate :=
  ledger0091.certificate_search ranks0091 checkedHeader0091 verified0091_0017

end Levine.BookPair.Verified.Endpoints
