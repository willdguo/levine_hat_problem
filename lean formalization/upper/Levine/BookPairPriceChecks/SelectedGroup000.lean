import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceData.Part000
import Levine.BookPairPriceData.Part006
import Levine.BookPairPriceData.Part009
import Levine.BookPairPriceRankData.Part000
import Levine.BookPairPriceRankData.Part006
import Levine.BookPairPriceRankData.Part009
import Levine.BookPairPriceSlotChecks


namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0014 : ledger0014.sortedSlot ranks0014 0=true :=
  by kernel_check_true

private theorem ordered_1_0014 : ledger0014.sortedSlot ranks0014 1=true :=
  by kernel_check_true

private theorem ordered_2_0014 : ledger0014.sortedSlot ranks0014 2=true :=
  by kernel_check_true

private theorem ordered_3_0014 : ledger0014.sortedSlot ranks0014 3=true :=
  by kernel_check_true

private theorem ordered_4_0014 : ledger0014.sortedSlot ranks0014 4=true :=
  by kernel_check_true

private theorem ordered_5_0014 : ledger0014.sortedSlot ranks0014 5=true :=
  by kernel_check_true

private theorem ordered_6_0014 : ledger0014.sortedSlot ranks0014 6=true :=
  by kernel_check_true

private theorem ordered_7_0014 : ledger0014.sortedSlot ranks0014 7=true :=
  by kernel_check_true

private theorem names_0_0014 : ledger0014.coveredSlot ranks0014 0=true :=
  by kernel_check_true

private theorem names_1_0014 : ledger0014.coveredSlot ranks0014 1=true :=
  by kernel_check_true

private theorem names_2_0014 : ledger0014.coveredSlot ranks0014 2=true :=
  by kernel_check_true

private theorem names_3_0014 : ledger0014.coveredSlot ranks0014 3=true :=
  by kernel_check_true

private theorem names_4_0014 : ledger0014.coveredSlot ranks0014 4=true :=
  by kernel_check_true

private theorem names_5_0014 : ledger0014.coveredSlot ranks0014 5=true :=
  by kernel_check_true

private theorem names_6_0014 : ledger0014.coveredSlot ranks0014 6=true :=
  by kernel_check_true

private theorem names_7_0014 : ledger0014.coveredSlot ranks0014 7=true :=
  by kernel_check_true

private theorem checkedSlots0014 : ledger0014.slotChecks ranks0014=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0014.sortedSlot ranks0014 u && ledger0014.coveredSlot ranks0014 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0014,names_0_0014⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0014,names_1_0014⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0014,names_2_0014⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0014,names_3_0014⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0014,names_4_0014⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0014,names_5_0014⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0014,names_6_0014⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0014,names_7_0014⟩)

private theorem pair0_2_0014 : ledger0014.rawTestPair ranks0014 0 2=true :=
  by kernel_check_true

private theorem pairs0_0014 : (List.finRange 8).all (ledger0014.rawTestPair ranks0014 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0014.rawTestPair ranks0014 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0014 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0014 : (List.finRange 8).all (ledger0014.rawTestPair ranks0014 1)=true :=
  by kernel_check_true

private theorem pairs2_0014 : (List.finRange 8).all (ledger0014.rawTestPair ranks0014 2)=true :=
  by kernel_check_true

private theorem pairs3_0014 : (List.finRange 8).all (ledger0014.rawTestPair ranks0014 3)=true :=
  by kernel_check_true

private theorem pairs4_0014 : (List.finRange 8).all (ledger0014.rawTestPair ranks0014 4)=true :=
  by kernel_check_true

private theorem pairs5_0014 : (List.finRange 8).all (ledger0014.rawTestPair ranks0014 5)=true :=
  by kernel_check_true

private theorem pairs6_0014 : (List.finRange 8).all (ledger0014.rawTestPair ranks0014 6)=true :=
  by kernel_check_true

private theorem pairs7_0014 : (List.finRange 8).all (ledger0014.rawTestPair ranks0014 7)=true :=
  by kernel_check_true

private theorem tail_0_0014 : ledger0014.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0014 : ledger0014.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0014 : ledger0014.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0014 : ledger0014.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0014 : ledger0014.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0014 : ledger0014.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0014 : ledger0014.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0014 : ledger0014.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0014 : ledger0014.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0014 : ledger0014.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0014 : ledger0014.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0014 : ledger0014.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0014 : ledger0014.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0014 : ledger0014.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0014 : ledger0014.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0014 : ledger0014.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0014 : ledger0014.searchHeader ranks0014=true :=
  ledger0014.header_of_parts ranks0014 checkedSlots0014
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0014.rawTestPair ranks0014 u)) pairs0_0014 pairs1_0014 pairs2_0014 pairs3_0014 pairs4_0014 pairs5_0014 pairs6_0014 pairs7_0014)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0014.tailWindow) tail_0_0014 tail_1_0014 tail_2_0014 tail_3_0014 tail_4_0014 tail_5_0014 tail_6_0014 tail_7_0014 tail_8_0014 tail_9_0014 tail_10_0014 tail_11_0014 tail_12_0014 tail_13_0014 tail_14_0014 tail_15_0014)

private def state0014_0000 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,1)],[0,2,3,4,5,6,7],232783872⟩

private theorem verified0014_0000 : state0014_0000.Tested ledger0014 ranks0014 :=
  by decide +kernel

private def state0014_0001 : PriceSearch.SearchPosition := ledger0014.rootPosition

private def saved0014_0001 : PriceSearch.Saved ledger0014 ranks0014 :=
  PriceSearch.Saved.insert state0014_0000 verified0014_0000 (
    PriceSearch.Saved.empty ledger0014 ranks0014)

private theorem verified0014_0001 : state0014_0001.Tested ledger0014 ranks0014 :=
  saved0014_0001.completes state0014_0001 (by decide +kernel)

theorem covered0014 : ledger0014.Certificate :=
  ledger0014.certificate_search ranks0014 checkedHeader0014 verified0014_0001

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0023 : ledger0023.sortedSlot ranks0023 0=true :=
  by kernel_check_true

private theorem ordered_1_0023 : ledger0023.sortedSlot ranks0023 1=true :=
  by kernel_check_true

private theorem ordered_2_0023 : ledger0023.sortedSlot ranks0023 2=true :=
  by kernel_check_true

private theorem ordered_3_0023 : ledger0023.sortedSlot ranks0023 3=true :=
  by kernel_check_true

private theorem ordered_4_0023 : ledger0023.sortedSlot ranks0023 4=true :=
  by kernel_check_true

private theorem ordered_5_0023 : ledger0023.sortedSlot ranks0023 5=true :=
  by kernel_check_true

private theorem ordered_6_0023 : ledger0023.sortedSlot ranks0023 6=true :=
  by kernel_check_true

private theorem ordered_7_0023 : ledger0023.sortedSlot ranks0023 7=true :=
  by kernel_check_true

private theorem names_0_0023 : ledger0023.coveredSlot ranks0023 0=true :=
  by kernel_check_true

private theorem names_1_0023 : ledger0023.coveredSlot ranks0023 1=true :=
  by kernel_check_true

private theorem names_2_0023 : ledger0023.coveredSlot ranks0023 2=true :=
  by kernel_check_true

private theorem names_3_0023 : ledger0023.coveredSlot ranks0023 3=true :=
  by kernel_check_true

private theorem names_4_0023 : ledger0023.coveredSlot ranks0023 4=true :=
  by kernel_check_true

private theorem names_5_0023 : ledger0023.coveredSlot ranks0023 5=true :=
  by kernel_check_true

private theorem names_6_0023 : ledger0023.coveredSlot ranks0023 6=true :=
  by kernel_check_true

private theorem names_7_0023 : ledger0023.coveredSlot ranks0023 7=true :=
  by kernel_check_true

private theorem checkedSlots0023 : ledger0023.slotChecks ranks0023=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0023.sortedSlot ranks0023 u && ledger0023.coveredSlot ranks0023 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0023,names_0_0023⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0023,names_1_0023⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0023,names_2_0023⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0023,names_3_0023⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0023,names_4_0023⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0023,names_5_0023⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0023,names_6_0023⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0023,names_7_0023⟩)

private theorem pairs0_0023 : (List.finRange 8).all (ledger0023.rawTestPair ranks0023 0)=true :=
  by kernel_check_true

private theorem pairs1_0023 : (List.finRange 8).all (ledger0023.rawTestPair ranks0023 1)=true :=
  by kernel_check_true

private theorem pairs2_0023 : (List.finRange 8).all (ledger0023.rawTestPair ranks0023 2)=true :=
  by kernel_check_true

private theorem pairs3_0023 : (List.finRange 8).all (ledger0023.rawTestPair ranks0023 3)=true :=
  by kernel_check_true

private theorem pairs4_0023 : (List.finRange 8).all (ledger0023.rawTestPair ranks0023 4)=true :=
  by kernel_check_true

private theorem pairs5_0023 : (List.finRange 8).all (ledger0023.rawTestPair ranks0023 5)=true :=
  by kernel_check_true

private theorem pairs6_0023 : (List.finRange 8).all (ledger0023.rawTestPair ranks0023 6)=true :=
  by kernel_check_true

private theorem pairs7_0023 : (List.finRange 8).all (ledger0023.rawTestPair ranks0023 7)=true :=
  by kernel_check_true

private theorem tail_0_0023 : ledger0023.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0023 : ledger0023.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0023 : ledger0023.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0023 : ledger0023.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0023 : ledger0023.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0023 : ledger0023.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0023 : ledger0023.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0023 : ledger0023.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0023 : ledger0023.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0023 : ledger0023.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0023 : ledger0023.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0023 : ledger0023.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0023 : ledger0023.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0023 : ledger0023.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0023 : ledger0023.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0023 : ledger0023.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0023 : ledger0023.searchHeader ranks0023=true :=
  ledger0023.header_of_parts ranks0023 checkedSlots0023
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0023.rawTestPair ranks0023 u)) pairs0_0023 pairs1_0023 pairs2_0023 pairs3_0023 pairs4_0023 pairs5_0023 pairs6_0023 pairs7_0023)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0023.tailWindow) tail_0_0023 tail_1_0023 tail_2_0023 tail_3_0023 tail_4_0023 tail_5_0023 tail_6_0023 tail_7_0023 tail_8_0023 tail_9_0023 tail_10_0023 tail_11_0023 tail_12_0023 tail_13_0023 tail_14_0023 tail_15_0023)

private def state0023_0000 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,2),(1,0,3)],[0,2,3,5,6,7],444137472⟩

private theorem verified0023_0000 : state0023_0000.Tested ledger0023 ranks0023 :=
  by decide +kernel

private def state0023_0001 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,2),(1,0,1)],[0,2,3,5,6,7],436273152⟩

private theorem verified0023_0001 : state0023_0001.Tested ledger0023 ranks0023 :=
  by decide +kernel

private def state0023_0002 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,2),(1,0,2)],[0,2,3,5,6,7],427425792⟩

private theorem verified0023_0002 : state0023_0002.Tested ledger0023 ranks0023 :=
  by decide +kernel

private def state0023_0003 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,3),(7,0,3),(1,0,2)],[0,2,3,5,6],657260544⟩

private theorem verified0023_0003 : state0023_0003.Tested ledger0023 ranks0023 :=
  by decide +kernel

private def state0023_0004 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,3),(7,0,3)],[0,1,2,3,5,6],451805184⟩

private def saved0023_0004 : PriceSearch.Saved ledger0023 ranks0023 :=
  PriceSearch.Saved.insert state0023_0003 verified0023_0003 (
    PriceSearch.Saved.empty ledger0023 ranks0023)

private theorem verified0023_0004 : state0023_0004.Tested ledger0023 ranks0023 :=
  saved0023_0004.completes state0023_0004 (by decide +kernel)

private def state0023_0005 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,3),(7,0,4)],[0,1,2,3,5,6],414646272⟩

private theorem verified0023_0005 : state0023_0005.Tested ledger0023 ranks0023 :=
  by decide +kernel

private def state0023_0006 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,4),(7,0,4),(1,0,1)],[0,2,3,5,6],672006144⟩

private theorem verified0023_0006 : state0023_0006.Tested ledger0023 ranks0023 :=
  by decide +kernel

private def state0023_0007 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,4),(7,0,4)],[0,1,2,3,5,6],451805184⟩

private def saved0023_0007 : PriceSearch.Saved ledger0023 ranks0023 :=
  PriceSearch.Saved.insert state0023_0006 verified0023_0006 (
    PriceSearch.Saved.empty ledger0023 ranks0023)

private theorem verified0023_0007 : state0023_0007.Tested ledger0023 ranks0023 :=
  saved0023_0007.completes state0023_0007 (by decide +kernel)

private def state0023_0008 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,4),(7,0,3)],[0,1,2,3,5,6],414646272⟩

private theorem verified0023_0008 : state0023_0008.Tested ledger0023 ranks0023 :=
  by decide +kernel

private def state0023_0009 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,4),(7,0,2)],[0,1,2,3,5,6],415629312⟩

private theorem verified0023_0009 : state0023_0009.Tested ledger0023 ranks0023 :=
  by decide +kernel

private def state0023_0010 : PriceSearch.SearchPosition := ⟨7,11,[(4,1,10)],[0,1,2,3,5,6,7],211648512⟩

private theorem verified0023_0010 : state0023_0010.Tested ledger0023 ranks0023 :=
  by decide +kernel

private def state0023_0011 : PriceSearch.SearchPosition := ⟨7,10,[(4,1,2)],[0,1,2,3,5,6,7],235732992⟩

private def saved0023_0011 : PriceSearch.Saved ledger0023 ranks0023 :=
  PriceSearch.Saved.insert state0023_0000 verified0023_0000 (
    PriceSearch.Saved.insert state0023_0001 verified0023_0001 (
    PriceSearch.Saved.insert state0023_0002 verified0023_0002 (
    PriceSearch.Saved.empty ledger0023 ranks0023)))

private theorem verified0023_0011 : state0023_0011.Tested ledger0023 ranks0023 :=
  saved0023_0011.completes state0023_0011 (by decide +kernel)

private def state0023_0012 : PriceSearch.SearchPosition := ⟨7,10,[(4,1,4)],[0,1,2,3,5,6,7],228851712⟩

private def saved0023_0012 : PriceSearch.Saved ledger0023 ranks0023 :=
  PriceSearch.Saved.insert state0023_0007 verified0023_0007 (
    PriceSearch.Saved.insert state0023_0008 verified0023_0008 (
    PriceSearch.Saved.insert state0023_0009 verified0023_0009 (
    PriceSearch.Saved.empty ledger0023 ranks0023)))

private theorem verified0023_0012 : state0023_0012.Tested ledger0023 ranks0023 :=
  saved0023_0012.completes state0023_0012 (by decide +kernel)

private def state0023_0013 : PriceSearch.SearchPosition := ⟨7,10,[(4,1,3)],[0,1,2,3,5,6,7],228851712⟩

private def saved0023_0013 : PriceSearch.Saved ledger0023 ranks0023 :=
  PriceSearch.Saved.insert state0023_0004 verified0023_0004 (
    PriceSearch.Saved.insert state0023_0005 verified0023_0005 (
    PriceSearch.Saved.empty ledger0023 ranks0023))

private theorem verified0023_0013 : state0023_0013.Tested ledger0023 ranks0023 :=
  saved0023_0013.completes state0023_0013 (by decide +kernel)

private def state0023_0014 : PriceSearch.SearchPosition := ⟨7,10,[(4,1,0)],[0,1,2,3,5,6,7],209190912⟩

private theorem verified0023_0014 : state0023_0014.Tested ledger0023 ranks0023 :=
  by decide +kernel

private def state0023_0015 : PriceSearch.SearchPosition := ⟨7,10,[(4,1,8)],[0,1,2,3,5,6,7],208207872⟩

private theorem verified0023_0015 : state0023_0015.Tested ledger0023 ranks0023 :=
  by decide +kernel

private def state0023_0016 : PriceSearch.SearchPosition := ⟨7,10,[(4,1,7)],[0,1,2,3,5,6,7],208207872⟩

private theorem verified0023_0016 : state0023_0016.Tested ledger0023 ranks0023 :=
  by decide +kernel

private def state0023_0017 : PriceSearch.SearchPosition := ⟨7,10,[(4,1,9)],[0,1,2,3,5,6,7],206241792⟩

private theorem verified0023_0017 : state0023_0017.Tested ledger0023 ranks0023 :=
  by decide +kernel

private def state0023_0018 : PriceSearch.SearchPosition := ledger0023.rootPosition

private def saved0023_0018 : PriceSearch.Saved ledger0023 ranks0023 :=
  PriceSearch.Saved.insert state0023_0010 verified0023_0010 (
    PriceSearch.Saved.insert state0023_0011 verified0023_0011 (
    PriceSearch.Saved.insert state0023_0012 verified0023_0012 (
    PriceSearch.Saved.insert state0023_0013 verified0023_0013 (
    PriceSearch.Saved.insert state0023_0014 verified0023_0014 (
    PriceSearch.Saved.insert state0023_0015 verified0023_0015 (
    PriceSearch.Saved.insert state0023_0016 verified0023_0016 (
    PriceSearch.Saved.insert state0023_0017 verified0023_0017 (
    PriceSearch.Saved.empty ledger0023 ranks0023))))))))

private theorem verified0023_0018 : state0023_0018.Tested ledger0023 ranks0023 :=
  saved0023_0018.completes state0023_0018 (by decide +kernel)

theorem covered0023 : ledger0023.Certificate :=
  ledger0023.certificate_search ranks0023 checkedHeader0023 verified0023_0018

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0022 : ledger0022.sortedSlot ranks0022 0=true :=
  by kernel_check_true

private theorem ordered_1_0022 : ledger0022.sortedSlot ranks0022 1=true :=
  by kernel_check_true

private theorem ordered_2_0022 : ledger0022.sortedSlot ranks0022 2=true :=
  by kernel_check_true

private theorem ordered_3_0022 : ledger0022.sortedSlot ranks0022 3=true :=
  by kernel_check_true

private theorem ordered_4_0022 : ledger0022.sortedSlot ranks0022 4=true :=
  by kernel_check_true

private theorem ordered_5_0022 : ledger0022.sortedSlot ranks0022 5=true :=
  by kernel_check_true

private theorem ordered_6_0022 : ledger0022.sortedSlot ranks0022 6=true :=
  by kernel_check_true

private theorem ordered_7_0022 : ledger0022.sortedSlot ranks0022 7=true :=
  by kernel_check_true

private theorem names_0_0022 : ledger0022.coveredSlot ranks0022 0=true :=
  by kernel_check_true

private theorem names_1_0022 : ledger0022.coveredSlot ranks0022 1=true :=
  by kernel_check_true

private theorem names_2_0022 : ledger0022.coveredSlot ranks0022 2=true :=
  by kernel_check_true

private theorem names_3_0022 : ledger0022.coveredSlot ranks0022 3=true :=
  by kernel_check_true

private theorem names_4_0022 : ledger0022.coveredSlot ranks0022 4=true :=
  by kernel_check_true

private theorem names_5_0022 : ledger0022.coveredSlot ranks0022 5=true :=
  by kernel_check_true

private theorem names_6_0022 : ledger0022.coveredSlot ranks0022 6=true :=
  by kernel_check_true

private theorem names_7_0022 : ledger0022.coveredSlot ranks0022 7=true :=
  by kernel_check_true

private theorem checkedSlots0022 : ledger0022.slotChecks ranks0022=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0022.sortedSlot ranks0022 u && ledger0022.coveredSlot ranks0022 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0022,names_0_0022⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0022,names_1_0022⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0022,names_2_0022⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0022,names_3_0022⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0022,names_4_0022⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0022,names_5_0022⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0022,names_6_0022⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0022,names_7_0022⟩)

private theorem pairs0_0022 : (List.finRange 8).all (ledger0022.rawTestPair ranks0022 0)=true :=
  by kernel_check_true

private theorem pairs1_0022 : (List.finRange 8).all (ledger0022.rawTestPair ranks0022 1)=true :=
  by kernel_check_true

private theorem pairs2_0022 : (List.finRange 8).all (ledger0022.rawTestPair ranks0022 2)=true :=
  by kernel_check_true

private theorem pairs3_0022 : (List.finRange 8).all (ledger0022.rawTestPair ranks0022 3)=true :=
  by kernel_check_true

private theorem pairs4_0022 : (List.finRange 8).all (ledger0022.rawTestPair ranks0022 4)=true :=
  by kernel_check_true

private theorem pairs5_0022 : (List.finRange 8).all (ledger0022.rawTestPair ranks0022 5)=true :=
  by kernel_check_true

private theorem pairs6_0022 : (List.finRange 8).all (ledger0022.rawTestPair ranks0022 6)=true :=
  by kernel_check_true

private theorem pairs7_0022 : (List.finRange 8).all (ledger0022.rawTestPair ranks0022 7)=true :=
  by kernel_check_true

private theorem tail_0_0022 : ledger0022.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0022 : ledger0022.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0022 : ledger0022.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0022 : ledger0022.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0022 : ledger0022.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0022 : ledger0022.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0022 : ledger0022.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0022 : ledger0022.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0022 : ledger0022.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0022 : ledger0022.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0022 : ledger0022.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0022 : ledger0022.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0022 : ledger0022.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0022 : ledger0022.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0022 : ledger0022.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0022 : ledger0022.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0022 : ledger0022.searchHeader ranks0022=true :=
  ledger0022.header_of_parts ranks0022 checkedSlots0022
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0022.rawTestPair ranks0022 u)) pairs0_0022 pairs1_0022 pairs2_0022 pairs3_0022 pairs4_0022 pairs5_0022 pairs6_0022 pairs7_0022)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0022.tailWindow) tail_0_0022 tail_1_0022 tail_2_0022 tail_3_0022 tail_4_0022 tail_5_0022 tail_6_0022 tail_7_0022 tail_8_0022 tail_9_0022 tail_10_0022 tail_11_0022 tail_12_0022 tail_13_0022 tail_14_0022 tail_15_0022)

private def state0022_0000 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(5,0,3),(4,1,4),(3,0,2),(7,0,4),(0,1,2)],[2,6],1353056256⟩

private theorem verified0022_0000 : state0022_0000.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0001 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(5,0,3),(4,1,4),(3,0,2),(7,0,4)],[0,2,6],1153695744⟩

private def saved0022_0001 : PriceSearch.Saved ledger0022 ranks0022 :=
  PriceSearch.Saved.insert state0022_0000 verified0022_0000 (
    PriceSearch.Saved.empty ledger0022 ranks0022)

private theorem verified0022_0001 : state0022_0001.Tested ledger0022 ranks0022 :=
  saved0022_0001.completes state0022_0001 (by decide +kernel)

private def state0022_0002 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(5,0,3),(4,1,4),(3,0,2),(7,0,9)],[0,2,6],1083899904⟩

private theorem verified0022_0002 : state0022_0002.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0003 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(5,0,3),(4,1,4),(3,0,2)],[0,2,6,7],922877952⟩

private def saved0022_0003 : PriceSearch.Saved ledger0022 ranks0022 :=
  PriceSearch.Saved.insert state0022_0001 verified0022_0001 (
    PriceSearch.Saved.insert state0022_0002 verified0022_0002 (
    PriceSearch.Saved.empty ledger0022 ranks0022))

private theorem verified0022_0003 : state0022_0003.Tested ledger0022 ranks0022 :=
  saved0022_0003.completes state0022_0003 (by decide +kernel)

private def state0022_0004 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(5,0,3),(4,1,4),(3,0,9)],[0,2,6,7],870776832⟩

private theorem verified0022_0004 : state0022_0004.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0005 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(5,0,3),(4,1,4),(3,0,1)],[0,2,6,7],883556352⟩

private theorem verified0022_0005 : state0022_0005.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0006 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(5,0,3),(4,1,4),(3,0,8)],[0,2,6,7],867827712⟩

private theorem verified0022_0006 : state0022_0006.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0007 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(5,0,3),(4,1,4),(3,0,6)],[0,2,6,7],865861632⟩

private theorem verified0022_0007 : state0022_0007.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0008 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(5,0,3),(4,1,4),(3,0,7)],[0,2,6,7],863895552⟩

private theorem verified0022_0008 : state0022_0008.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0009 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(5,0,3),(4,1,4)],[0,2,3,6,7],710541312⟩

private def saved0022_0009 : PriceSearch.Saved ledger0022 ranks0022 :=
  PriceSearch.Saved.insert state0022_0003 verified0022_0003 (
    PriceSearch.Saved.insert state0022_0004 verified0022_0004 (
    PriceSearch.Saved.insert state0022_0005 verified0022_0005 (
    PriceSearch.Saved.insert state0022_0006 verified0022_0006 (
    PriceSearch.Saved.insert state0022_0007 verified0022_0007 (
    PriceSearch.Saved.insert state0022_0008 verified0022_0008 (
    PriceSearch.Saved.empty ledger0022 ranks0022))))))

private theorem verified0022_0009 : state0022_0009.Tested ledger0022 ranks0022 :=
  saved0022_0009.completes state0022_0009 (by decide +kernel)

private def state0022_0010 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(5,0,3),(4,1,2)],[0,2,3,6,7],655491072⟩

private theorem verified0022_0010 : state0022_0010.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0011 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(5,0,3),(4,1,3)],[0,2,3,6,7],653524992⟩

private theorem verified0022_0011 : state0022_0011.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0012 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(5,0,3),(4,1,9)],[0,2,3,6,7],651558912⟩

private theorem verified0022_0012 : state0022_0012.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0013 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(5,0,3),(4,1,8)],[0,2,3,6,7],649592832⟩

private theorem verified0022_0013 : state0022_0013.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0014 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(5,0,3),(4,1,6)],[0,2,3,6,7],643694592⟩

private theorem verified0022_0014 : state0022_0014.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0015 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(5,0,3),(4,1,7)],[0,2,3,6,7],643694592⟩

private theorem verified0022_0015 : state0022_0015.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0016 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(5,0,1),(4,1,4)],[0,2,3,6,7],651558912⟩

private theorem verified0022_0016 : state0022_0016.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0017 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(5,0,3)],[0,2,3,4,6,7],470679552⟩

private def saved0022_0017 : PriceSearch.Saved ledger0022 ranks0022 :=
  PriceSearch.Saved.insert state0022_0009 verified0022_0009 (
    PriceSearch.Saved.insert state0022_0010 verified0022_0010 (
    PriceSearch.Saved.insert state0022_0011 verified0022_0011 (
    PriceSearch.Saved.insert state0022_0012 verified0022_0012 (
    PriceSearch.Saved.insert state0022_0013 verified0022_0013 (
    PriceSearch.Saved.insert state0022_0014 verified0022_0014 (
    PriceSearch.Saved.insert state0022_0015 verified0022_0015 (
    PriceSearch.Saved.empty ledger0022 ranks0022)))))))

private theorem verified0022_0017 : state0022_0017.Tested ledger0022 ranks0022 :=
  saved0022_0017.completes state0022_0017 (by decide +kernel)

private def state0022_0018 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(5,0,9)],[0,2,3,4,6,7],426442752⟩

private theorem verified0022_0018 : state0022_0018.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0019 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(5,0,4)],[0,2,3,4,6,7],435290112⟩

private theorem verified0022_0019 : state0022_0019.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0020 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(5,0,7)],[0,2,3,4,6,7],419561472⟩

private theorem verified0022_0020 : state0022_0020.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0021 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(5,0,1)],[0,2,3,4,6,7],423493632⟩

private def saved0022_0021 : PriceSearch.Saved ledger0022 ranks0022 :=
  PriceSearch.Saved.insert state0022_0016 verified0022_0016 (
    PriceSearch.Saved.empty ledger0022 ranks0022)

private theorem verified0022_0021 : state0022_0021.Tested ledger0022 ranks0022 :=
  saved0022_0021.completes state0022_0021 (by decide +kernel)

private def state0022_0022 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(5,0,8)],[0,2,3,4,6,7],425459712⟩

private theorem verified0022_0022 : state0022_0022.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0023 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(5,0,5)],[0,2,3,4,6,7],417595392⟩

private theorem verified0022_0023 : state0022_0023.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0024 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(5,0,6)],[0,2,3,4,6,7],415629312⟩

private theorem verified0022_0024 : state0022_0024.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0025 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(5,0,2)],[0,2,3,4,6,7],427425792⟩

private theorem verified0022_0025 : state0022_0025.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0026 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(5,9,3)],[0,2,3,4,6,7],365494272⟩

private theorem verified0022_0026 : state0022_0026.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0027 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(5,2,3)],[0,2,3,4,6,7],370409472⟩

private theorem verified0022_0027 : state0022_0027.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0028 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(5,0,1)],[0,2,3,4,6,7],423493632⟩

private theorem verified0022_0028 : state0022_0028.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0029 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,2)],[0,2,3,4,5,6,7],219021312⟩

private theorem verified0022_0029 : state0022_0029.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0030 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,4)],[0,2,3,4,5,6,7],203292672⟩

private theorem verified0022_0030 : state0022_0030.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0031 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,1)],[0,2,3,4,5,6,7],258342912⟩

private def saved0022_0031 : PriceSearch.Saved ledger0022 ranks0022 :=
  PriceSearch.Saved.insert state0022_0017 verified0022_0017 (
    PriceSearch.Saved.insert state0022_0018 verified0022_0018 (
    PriceSearch.Saved.insert state0022_0019 verified0022_0019 (
    PriceSearch.Saved.insert state0022_0020 verified0022_0020 (
    PriceSearch.Saved.insert state0022_0021 verified0022_0021 (
    PriceSearch.Saved.insert state0022_0022 verified0022_0022 (
    PriceSearch.Saved.insert state0022_0023 verified0022_0023 (
    PriceSearch.Saved.insert state0022_0024 verified0022_0024 (
    PriceSearch.Saved.insert state0022_0025 verified0022_0025 (
    PriceSearch.Saved.insert state0022_0026 verified0022_0026 (
    PriceSearch.Saved.insert state0022_0027 verified0022_0027 (
    PriceSearch.Saved.empty ledger0022 ranks0022)))))))))))

private theorem verified0022_0031 : state0022_0031.Tested ledger0022 ranks0022 :=
  saved0022_0031.completes state0022_0031 (by decide +kernel)

private def state0022_0032 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,9)],[0,2,3,4,5,6,7],204275712⟩

private theorem verified0022_0032 : state0022_0032.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0033 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,3)],[0,2,3,4,5,6,7],219021312⟩

private def saved0022_0033 : PriceSearch.Saved ledger0022 ranks0022 :=
  PriceSearch.Saved.insert state0022_0028 verified0022_0028 (
    PriceSearch.Saved.empty ledger0022 ranks0022)

private theorem verified0022_0033 : state0022_0033.Tested ledger0022 ranks0022 :=
  saved0022_0033.completes state0022_0033 (by decide +kernel)

private def state0022_0034 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,8)],[0,2,3,4,5,6,7],203292672⟩

private theorem verified0022_0034 : state0022_0034.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0035 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,6)],[0,2,3,4,5,6,7],197394432⟩

private theorem verified0022_0035 : state0022_0035.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0036 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,7)],[0,2,3,4,5,6,7],195428352⟩

private theorem verified0022_0036 : state0022_0036.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0037 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,5)],[0,2,3,4,5,6,7],195428352⟩

private theorem verified0022_0037 : state0022_0037.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0038 : PriceSearch.SearchPosition := ⟨7,9,[(1,2,1)],[0,2,3,4,5,6,7],150208512⟩

private theorem verified0022_0038 : state0022_0038.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0039 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,1)],[0,2,3,4,5,6,7],150208512⟩

private theorem verified0022_0039 : state0022_0039.Tested ledger0022 ranks0022 :=
  by decide +kernel

private def state0022_0040 : PriceSearch.SearchPosition := ledger0022.rootPosition

private def saved0022_0040 : PriceSearch.Saved ledger0022 ranks0022 :=
  PriceSearch.Saved.insert state0022_0029 verified0022_0029 (
    PriceSearch.Saved.insert state0022_0030 verified0022_0030 (
    PriceSearch.Saved.insert state0022_0031 verified0022_0031 (
    PriceSearch.Saved.insert state0022_0032 verified0022_0032 (
    PriceSearch.Saved.insert state0022_0033 verified0022_0033 (
    PriceSearch.Saved.insert state0022_0034 verified0022_0034 (
    PriceSearch.Saved.insert state0022_0035 verified0022_0035 (
    PriceSearch.Saved.insert state0022_0036 verified0022_0036 (
    PriceSearch.Saved.insert state0022_0037 verified0022_0037 (
    PriceSearch.Saved.insert state0022_0038 verified0022_0038 (
    PriceSearch.Saved.insert state0022_0039 verified0022_0039 (
    PriceSearch.Saved.empty ledger0022 ranks0022)))))))))))

private theorem verified0022_0040 : state0022_0040.Tested ledger0022 ranks0022 :=
  saved0022_0040.completes state0022_0040 (by decide +kernel)

theorem covered0022 : ledger0022.Certificate :=
  ledger0022.certificate_search ranks0022 checkedHeader0022 verified0022_0040

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0021 : ledger0021.sortedSlot ranks0021 0=true :=
  by kernel_check_true

private theorem ordered_1_0021 : ledger0021.sortedSlot ranks0021 1=true :=
  by kernel_check_true

private theorem ordered_2_0021 : ledger0021.sortedSlot ranks0021 2=true :=
  by kernel_check_true

private theorem ordered_3_0021 : ledger0021.sortedSlot ranks0021 3=true :=
  by kernel_check_true

private theorem ordered_4_0021 : ledger0021.sortedSlot ranks0021 4=true :=
  by kernel_check_true

private theorem ordered_5_0021 : ledger0021.sortedSlot ranks0021 5=true :=
  by kernel_check_true

private theorem ordered_6_0021 : ledger0021.sortedSlot ranks0021 6=true :=
  by kernel_check_true

private theorem ordered_7_0021 : ledger0021.sortedSlot ranks0021 7=true :=
  by kernel_check_true

private theorem names_0_0021 : ledger0021.coveredSlot ranks0021 0=true :=
  by kernel_check_true

private theorem names_1_0021 : ledger0021.coveredSlot ranks0021 1=true :=
  by kernel_check_true

private theorem names_2_0021 : ledger0021.coveredSlot ranks0021 2=true :=
  by kernel_check_true

private theorem names_3_0021 : ledger0021.coveredSlot ranks0021 3=true :=
  by kernel_check_true

private theorem names_4_0021 : ledger0021.coveredSlot ranks0021 4=true :=
  by kernel_check_true

private theorem names_5_0021 : ledger0021.coveredSlot ranks0021 5=true :=
  by kernel_check_true

private theorem names_6_0021 : ledger0021.coveredSlot ranks0021 6=true :=
  by kernel_check_true

private theorem names_7_0021 : ledger0021.coveredSlot ranks0021 7=true :=
  by kernel_check_true

private theorem checkedSlots0021 : ledger0021.slotChecks ranks0021=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0021.sortedSlot ranks0021 u && ledger0021.coveredSlot ranks0021 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0021,names_0_0021⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0021,names_1_0021⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0021,names_2_0021⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0021,names_3_0021⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0021,names_4_0021⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0021,names_5_0021⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0021,names_6_0021⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0021,names_7_0021⟩)

theorem covered0021 : ledger0021.Certificate :=
  ledger0021.certificate_fixed ranks0021 checkedSlots0021 (by decide +kernel)

end Levine.BookPair.PriceChecks
