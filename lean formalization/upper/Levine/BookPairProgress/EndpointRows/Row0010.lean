import Levine.BookPairPriceData.Part005
import Levine.BookPairPriceData.Part007
import Levine.BookPairPriceData.Part008
import Levine.BookPairPriceRankData.Part005
import Levine.BookPairPriceRankData.Part007
import Levine.BookPairPriceRankData.Part008
import Levine.BookPairPriceSlotChecks
import Levine.Quotient.CensusBoolean


namespace Levine.BookPair.Verified.Endpoints
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0010 : ledger0010.sortedSlot ranks0010 0=true :=
  by kernel_check_true

private theorem ordered_1_0010 : ledger0010.sortedSlot ranks0010 1=true :=
  by kernel_check_true

private theorem ordered_2_0010 : ledger0010.sortedSlot ranks0010 2=true :=
  by kernel_check_true

private theorem ordered_3_0010 : ledger0010.sortedSlot ranks0010 3=true :=
  by kernel_check_true

private theorem ordered_4_0010 : ledger0010.sortedSlot ranks0010 4=true :=
  by kernel_check_true

private theorem ordered_5_0010 : ledger0010.sortedSlot ranks0010 5=true :=
  by kernel_check_true

private theorem ordered_6_0010 : ledger0010.sortedSlot ranks0010 6=true :=
  by kernel_check_true

private theorem ordered_7_0010 : ledger0010.sortedSlot ranks0010 7=true :=
  by kernel_check_true

private theorem names_0_0010 : ledger0010.coveredSlot ranks0010 0=true :=
  by kernel_check_true

private theorem names_1_0010 : ledger0010.coveredSlot ranks0010 1=true :=
  by kernel_check_true

private theorem names_2_0010 : ledger0010.coveredSlot ranks0010 2=true :=
  by kernel_check_true

private theorem names_3_0010 : ledger0010.coveredSlot ranks0010 3=true :=
  by kernel_check_true

private theorem names_4_0010 : ledger0010.coveredSlot ranks0010 4=true :=
  by kernel_check_true

private theorem names_5_0010 : ledger0010.coveredSlot ranks0010 5=true :=
  by kernel_check_true

private theorem names_6_0010 : ledger0010.coveredSlot ranks0010 6=true :=
  by kernel_check_true

private theorem names_7_0010 : ledger0010.coveredSlot ranks0010 7=true :=
  by kernel_check_true

private theorem checkedSlots0010 : ledger0010.slotChecks ranks0010=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0010.sortedSlot ranks0010 u && ledger0010.coveredSlot ranks0010 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0010,names_0_0010⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0010,names_1_0010⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0010,names_2_0010⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0010,names_3_0010⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0010,names_4_0010⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0010,names_5_0010⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0010,names_6_0010⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0010,names_7_0010⟩)

private theorem pairs0_0010 : (List.finRange 8).all (ledger0010.rawTestPair ranks0010 0)=true :=
  by kernel_check_true

private theorem pairs1_0010 : (List.finRange 8).all (ledger0010.rawTestPair ranks0010 1)=true :=
  by kernel_check_true

private theorem pair2_6_0010 : ledger0010.rawTestPair ranks0010 2 6=true :=
  by kernel_check_true

private theorem pairs2_0010 : (List.finRange 8).all (ledger0010.rawTestPair ranks0010 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0010.rawTestPair ranks0010 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_6_0010 (by decide +kernel)

private theorem pairs3_0010 : (List.finRange 8).all (ledger0010.rawTestPair ranks0010 3)=true :=
  by kernel_check_true

private theorem pairs4_0010 : (List.finRange 8).all (ledger0010.rawTestPair ranks0010 4)=true :=
  by kernel_check_true

private theorem pairs5_0010 : (List.finRange 8).all (ledger0010.rawTestPair ranks0010 5)=true :=
  by kernel_check_true

private theorem pairs6_0010 : (List.finRange 8).all (ledger0010.rawTestPair ranks0010 6)=true :=
  by kernel_check_true

private theorem pairs7_0010 : (List.finRange 8).all (ledger0010.rawTestPair ranks0010 7)=true :=
  by kernel_check_true

private theorem tail_0_0010 : ledger0010.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0010 : ledger0010.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0010 : ledger0010.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0010 : ledger0010.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0010 : ledger0010.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0010 : ledger0010.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0010 : ledger0010.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0010 : ledger0010.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0010 : ledger0010.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0010 : ledger0010.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0010 : ledger0010.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0010 : ledger0010.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0010 : ledger0010.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0010 : ledger0010.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0010 : ledger0010.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0010 : ledger0010.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0010 : ledger0010.searchHeader ranks0010=true :=
  ledger0010.header_of_parts ranks0010 checkedSlots0010
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0010.rawTestPair ranks0010 u)) pairs0_0010 pairs1_0010 pairs2_0010 pairs3_0010 pairs4_0010 pairs5_0010 pairs6_0010 pairs7_0010)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0010.tailWindow) tail_0_0010 tail_1_0010 tail_2_0010 tail_3_0010 tail_4_0010 tail_5_0010 tail_6_0010 tail_7_0010 tail_8_0010 tail_9_0010 tail_10_0010 tail_11_0010 tail_12_0010 tail_13_0010 tail_14_0010 tail_15_0010)

private def state0010_0000 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(5,0,3),(7,0,4),(3,0,2),(4,1,4),(0,1,2)],[2,6],1358954496⟩

private theorem verified0010_0000 : state0010_0000.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0001 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(5,0,3),(7,0,4),(3,0,2),(4,1,4)],[0,2,6],1145831424⟩

private def saved0010_0001 : PriceSearch.Saved ledger0010 ranks0010 :=
  PriceSearch.Saved.insert state0010_0000 verified0010_0000 (
    PriceSearch.Saved.empty ledger0010 ranks0010)

private theorem verified0010_0001 : state0010_0001.Tested ledger0010 ranks0010 :=
  saved0010_0001.completes state0010_0001 (by decide +kernel)

private def state0010_0002 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(5,0,3),(7,0,4),(3,0,2)],[0,2,4,6],921698304⟩

private def saved0010_0002 : PriceSearch.Saved ledger0010 ranks0010 :=
  PriceSearch.Saved.insert state0010_0001 verified0010_0001 (
    PriceSearch.Saved.empty ledger0010 ranks0010)

private theorem verified0010_0002 : state0010_0002.Tested ledger0010 ranks0010 :=
  saved0010_0002.completes state0010_0002 (by decide +kernel)

private def state0010_0003 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(5,0,3),(7,0,4),(3,0,7)],[0,2,4,6],860749824⟩

private theorem verified0010_0003 : state0010_0003.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0004 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(5,0,3),(7,0,4),(3,0,8)],[0,2,4,6],854851584⟩

private theorem verified0010_0004 : state0010_0004.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0005 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(5,0,3),(7,0,4)],[0,2,3,4,6],706609152⟩

private def saved0010_0005 : PriceSearch.Saved ledger0010 ranks0010 :=
  PriceSearch.Saved.insert state0010_0002 verified0010_0002 (
    PriceSearch.Saved.insert state0010_0003 verified0010_0003 (
    PriceSearch.Saved.insert state0010_0004 verified0010_0004 (
    PriceSearch.Saved.empty ledger0010 ranks0010)))

private theorem verified0010_0005 : state0010_0005.Tested ledger0010 ranks0010 :=
  saved0010_0005.completes state0010_0005 (by decide +kernel)

private def state0010_0006 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(5,0,3),(7,0,9)],[0,2,3,4,6],649592832⟩

private theorem verified0010_0006 : state0010_0006.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0007 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(5,0,3),(7,0,8)],[0,2,3,4,6],653524992⟩

private theorem verified0010_0007 : state0010_0007.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0008 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(5,0,3),(7,0,2)],[0,2,3,4,6],647626752⟩

private theorem verified0010_0008 : state0010_0008.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0009 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(5,0,3)],[0,2,3,4,6,7],470679552⟩

private def saved0010_0009 : PriceSearch.Saved ledger0010 ranks0010 :=
  PriceSearch.Saved.insert state0010_0005 verified0010_0005 (
    PriceSearch.Saved.insert state0010_0006 verified0010_0006 (
    PriceSearch.Saved.insert state0010_0007 verified0010_0007 (
    PriceSearch.Saved.insert state0010_0008 verified0010_0008 (
    PriceSearch.Saved.empty ledger0010 ranks0010))))

private theorem verified0010_0009 : state0010_0009.Tested ledger0010 ranks0010 :=
  saved0010_0009.completes state0010_0009 (by decide +kernel)

private def state0010_0010 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(5,0,4)],[0,2,3,4,6,7],427425792⟩

private theorem verified0010_0010 : state0010_0010.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0011 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(5,0,1)],[0,2,3,4,6,7],423493632⟩

private theorem verified0010_0011 : state0010_0011.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0012 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(5,0,9)],[0,2,3,4,6,7],425459712⟩

private theorem verified0010_0012 : state0010_0012.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0013 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(5,0,7)],[0,2,3,4,6,7],425459712⟩

private theorem verified0010_0013 : state0010_0013.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0014 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(5,0,8)],[0,2,3,4,6,7],421527552⟩

private theorem verified0010_0014 : state0010_0014.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0015 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,1)],[0,2,3,4,5,6,7],258342912⟩

private def saved0010_0015 : PriceSearch.Saved ledger0010 ranks0010 :=
  PriceSearch.Saved.insert state0010_0009 verified0010_0009 (
    PriceSearch.Saved.insert state0010_0010 verified0010_0010 (
    PriceSearch.Saved.insert state0010_0011 verified0010_0011 (
    PriceSearch.Saved.insert state0010_0012 verified0010_0012 (
    PriceSearch.Saved.insert state0010_0013 verified0010_0013 (
    PriceSearch.Saved.insert state0010_0014 verified0010_0014 (
    PriceSearch.Saved.empty ledger0010 ranks0010))))))

private theorem verified0010_0015 : state0010_0015.Tested ledger0010 ranks0010 :=
  saved0010_0015.completes state0010_0015 (by decide +kernel)

private def state0010_0016 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,3)],[0,2,3,4,5,6,7],219021312⟩

private theorem verified0010_0016 : state0010_0016.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0017 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,2)],[0,2,3,4,5,6,7],205258752⟩

private theorem verified0010_0017 : state0010_0017.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0018 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,9)],[0,2,3,4,5,6,7],202309632⟩

private theorem verified0010_0018 : state0010_0018.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0019 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,5)],[0,2,3,4,5,6,7],205258752⟩

private theorem verified0010_0019 : state0010_0019.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0020 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,8)],[0,2,3,4,5,6,7],197394432⟩

private theorem verified0010_0020 : state0010_0020.Tested ledger0010 ranks0010 :=
  by decide +kernel

private def state0010_0021 : PriceSearch.SearchPosition := ledger0010.rootPosition

private def saved0010_0021 : PriceSearch.Saved ledger0010 ranks0010 :=
  PriceSearch.Saved.insert state0010_0015 verified0010_0015 (
    PriceSearch.Saved.insert state0010_0016 verified0010_0016 (
    PriceSearch.Saved.insert state0010_0017 verified0010_0017 (
    PriceSearch.Saved.insert state0010_0018 verified0010_0018 (
    PriceSearch.Saved.insert state0010_0019 verified0010_0019 (
    PriceSearch.Saved.insert state0010_0020 verified0010_0020 (
    PriceSearch.Saved.empty ledger0010 ranks0010))))))

private theorem verified0010_0021 : state0010_0021.Tested ledger0010 ranks0010 :=
  saved0010_0021.completes state0010_0021 (by decide +kernel)

theorem covered0010 : ledger0010.Certificate :=
  ledger0010.certificate_search ranks0010 checkedHeader0010 verified0010_0021

end Levine.BookPair.Verified.Endpoints
