import Levine.BookPairPriceData.Part000
import Levine.BookPairPriceData.Part006
import Levine.BookPairPriceData.Part009
import Levine.BookPairPriceRankData.Part000
import Levine.BookPairPriceRankData.Part006
import Levine.BookPairPriceRankData.Part009
import Levine.BookPairPriceSlotChecks
import Levine.Quotient.CensusBoolean


namespace Levine.BookPair.Verified.Endpoints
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

end Levine.BookPair.Verified.Endpoints
