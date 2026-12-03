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

private theorem ordered_0_0013 : ledger0013.sortedSlot ranks0013 0=true :=
  by kernel_check_true

private theorem ordered_1_0013 : ledger0013.sortedSlot ranks0013 1=true :=
  by kernel_check_true

private theorem ordered_2_0013 : ledger0013.sortedSlot ranks0013 2=true :=
  by kernel_check_true

private theorem ordered_3_0013 : ledger0013.sortedSlot ranks0013 3=true :=
  by kernel_check_true

private theorem ordered_4_0013 : ledger0013.sortedSlot ranks0013 4=true :=
  by kernel_check_true

private theorem ordered_5_0013 : ledger0013.sortedSlot ranks0013 5=true :=
  by kernel_check_true

private theorem ordered_6_0013 : ledger0013.sortedSlot ranks0013 6=true :=
  by kernel_check_true

private theorem ordered_7_0013 : ledger0013.sortedSlot ranks0013 7=true :=
  by kernel_check_true

private theorem names_0_0013 : ledger0013.coveredSlot ranks0013 0=true :=
  by kernel_check_true

private theorem names_1_0013 : ledger0013.coveredSlot ranks0013 1=true :=
  by kernel_check_true

private theorem names_2_0013 : ledger0013.coveredSlot ranks0013 2=true :=
  by kernel_check_true

private theorem names_3_0013 : ledger0013.coveredSlot ranks0013 3=true :=
  by kernel_check_true

private theorem names_4_0013 : ledger0013.coveredSlot ranks0013 4=true :=
  by kernel_check_true

private theorem names_5_0013 : ledger0013.coveredSlot ranks0013 5=true :=
  by kernel_check_true

private theorem names_6_0013 : ledger0013.coveredSlot ranks0013 6=true :=
  by kernel_check_true

private theorem names_7_0013 : ledger0013.coveredSlot ranks0013 7=true :=
  by kernel_check_true

private theorem checkedSlots0013 : ledger0013.slotChecks ranks0013=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0013.sortedSlot ranks0013 u && ledger0013.coveredSlot ranks0013 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0013,names_0_0013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0013,names_1_0013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0013,names_2_0013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0013,names_3_0013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0013,names_4_0013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0013,names_5_0013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0013,names_6_0013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0013,names_7_0013⟩)

private theorem pair0_2_0013 : ledger0013.rawTestPair ranks0013 0 2=true :=
  by kernel_check_true

private theorem pair0_3_0013 : ledger0013.rawTestPair ranks0013 0 3=true :=
  by kernel_check_true

private theorem pairs0_0013 : (List.finRange 8).all (ledger0013.rawTestPair ranks0013 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0013.rawTestPair ranks0013 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0013 pair0_3_0013 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0013 : (List.finRange 8).all (ledger0013.rawTestPair ranks0013 1)=true :=
  by kernel_check_true

private theorem pairs2_0013 : (List.finRange 8).all (ledger0013.rawTestPair ranks0013 2)=true :=
  by kernel_check_true

private theorem pairs3_0013 : (List.finRange 8).all (ledger0013.rawTestPair ranks0013 3)=true :=
  by kernel_check_true

private theorem pairs4_0013 : (List.finRange 8).all (ledger0013.rawTestPair ranks0013 4)=true :=
  by kernel_check_true

private theorem pairs5_0013 : (List.finRange 8).all (ledger0013.rawTestPair ranks0013 5)=true :=
  by kernel_check_true

private theorem pairs6_0013 : (List.finRange 8).all (ledger0013.rawTestPair ranks0013 6)=true :=
  by kernel_check_true

private theorem pairs7_0013 : (List.finRange 8).all (ledger0013.rawTestPair ranks0013 7)=true :=
  by kernel_check_true

private theorem tail_0_0013 : ledger0013.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0013 : ledger0013.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0013 : ledger0013.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0013 : ledger0013.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0013 : ledger0013.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0013 : ledger0013.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0013 : ledger0013.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0013 : ledger0013.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0013 : ledger0013.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0013 : ledger0013.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0013 : ledger0013.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0013 : ledger0013.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0013 : ledger0013.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0013 : ledger0013.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0013 : ledger0013.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0013 : ledger0013.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0013 : ledger0013.searchHeader ranks0013=true :=
  ledger0013.header_of_parts ranks0013 checkedSlots0013
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0013.rawTestPair ranks0013 u)) pairs0_0013 pairs1_0013 pairs2_0013 pairs3_0013 pairs4_0013 pairs5_0013 pairs6_0013 pairs7_0013)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0013.tailWindow) tail_0_0013 tail_1_0013 tail_2_0013 tail_3_0013 tail_4_0013 tail_5_0013 tail_6_0013 tail_7_0013 tail_8_0013 tail_9_0013 tail_10_0013 tail_11_0013 tail_12_0013 tail_13_0013 tail_14_0013 tail_15_0013)

private def state0013_0000 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(4,1,3),(6,1,4),(5,0,4),(7,0,3)],[0,2],1360920576⟩

private theorem verified0013_0000 : state0013_0000.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0001 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(4,1,3),(6,1,4),(5,0,4)],[0,2,7],1145831424⟩

private def saved0013_0001 : PriceSearch.Saved ledger0013 ranks0013 :=
  PriceSearch.Saved.insert state0013_0000 verified0013_0000 (
    PriceSearch.Saved.empty ledger0013 ranks0013)

private theorem verified0013_0001 : state0013_0001.Tested ledger0013 ranks0013 :=
  saved0013_0001.completes state0013_0001 (by decide +kernel)

private def state0013_0002 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,3),(6,1,4)],[0,2,5,7],921698304⟩

private def saved0013_0002 : PriceSearch.Saved ledger0013 ranks0013 :=
  PriceSearch.Saved.insert state0013_0001 verified0013_0001 (
    PriceSearch.Saved.empty ledger0013 ranks0013)

private theorem verified0013_0002 : state0013_0002.Tested ledger0013 ranks0013 :=
  saved0013_0002.completes state0013_0002 (by decide +kernel)

private def state0013_0003 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(4,1,3),(6,1,9)],[0,2,5,7],870580224⟩

private theorem verified0013_0003 : state0013_0003.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0004 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,3)],[0,2,5,6,7],704643072⟩

private def saved0013_0004 : PriceSearch.Saved ledger0013 ranks0013 :=
  PriceSearch.Saved.insert state0013_0002 verified0013_0002 (
    PriceSearch.Saved.insert state0013_0003 verified0013_0003 (
    PriceSearch.Saved.empty ledger0013 ranks0013))

private theorem verified0013_0004 : state0013_0004.Tested ledger0013 ranks0013 :=
  saved0013_0004.completes state0013_0004 (by decide +kernel)

private def state0013_0005 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,2)],[0,2,5,6,7],639762432⟩

private theorem verified0013_0005 : state0013_0005.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0006 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,4)],[0,2,5,6,7],647626752⟩

private theorem verified0013_0006 : state0013_0006.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0007 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,9)],[0,2,5,6,7],647626752⟩

private theorem verified0013_0007 : state0013_0007.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0008 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,0)],[0,2,5,6,7],635830272⟩

private theorem verified0013_0008 : state0013_0008.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0009 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],468713472⟩

private def saved0013_0009 : PriceSearch.Saved ledger0013 ranks0013 :=
  PriceSearch.Saved.insert state0013_0004 verified0013_0004 (
    PriceSearch.Saved.insert state0013_0005 verified0013_0005 (
    PriceSearch.Saved.insert state0013_0006 verified0013_0006 (
    PriceSearch.Saved.insert state0013_0007 verified0013_0007 (
    PriceSearch.Saved.insert state0013_0008 verified0013_0008 (
    PriceSearch.Saved.empty ledger0013 ranks0013)))))

private theorem verified0013_0009 : state0013_0009.Tested ledger0013 ranks0013 :=
  saved0013_0009.completes state0013_0009 (by decide +kernel)

private def state0013_0010 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],427425792⟩

private theorem verified0013_0010 : state0013_0010.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0011 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],423493632⟩

private theorem verified0013_0011 : state0013_0011.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0012 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],425459712⟩

private theorem verified0013_0012 : state0013_0012.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0013 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],421527552⟩

private theorem verified0013_0013 : state0013_0013.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0014 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],409731072⟩

private theorem verified0013_0014 : state0013_0014.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0015 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],417595392⟩

private theorem verified0013_0015 : state0013_0015.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0016 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,2)],[0,1,2,4,5,6,7],217055232⟩

private theorem verified0013_0016 : state0013_0016.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0017 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],258342912⟩

private def saved0013_0017 : PriceSearch.Saved ledger0013 ranks0013 :=
  PriceSearch.Saved.insert state0013_0009 verified0013_0009 (
    PriceSearch.Saved.insert state0013_0010 verified0013_0010 (
    PriceSearch.Saved.insert state0013_0011 verified0013_0011 (
    PriceSearch.Saved.insert state0013_0012 verified0013_0012 (
    PriceSearch.Saved.insert state0013_0013 verified0013_0013 (
    PriceSearch.Saved.insert state0013_0014 verified0013_0014 (
    PriceSearch.Saved.insert state0013_0015 verified0013_0015 (
    PriceSearch.Saved.empty ledger0013 ranks0013)))))))

private theorem verified0013_0017 : state0013_0017.Tested ledger0013 ranks0013 :=
  saved0013_0017.completes state0013_0017 (by decide +kernel)

private def state0013_0018 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],202309632⟩

private theorem verified0013_0018 : state0013_0018.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0019 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,6)],[0,1,2,4,5,6,7],209190912⟩

private theorem verified0013_0019 : state0013_0019.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0020 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,4)],[0,1,2,4,5,6,7],207224832⟩

private theorem verified0013_0020 : state0013_0020.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0021 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,8)],[0,1,2,4,5,6,7],193462272⟩

private theorem verified0013_0021 : state0013_0021.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0022 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,7)],[0,1,2,4,5,6,7],193462272⟩

private theorem verified0013_0022 : state0013_0022.Tested ledger0013 ranks0013 :=
  by decide +kernel

private def state0013_0023 : PriceSearch.SearchPosition := ledger0013.rootPosition

private def saved0013_0023 : PriceSearch.Saved ledger0013 ranks0013 :=
  PriceSearch.Saved.insert state0013_0016 verified0013_0016 (
    PriceSearch.Saved.insert state0013_0017 verified0013_0017 (
    PriceSearch.Saved.insert state0013_0018 verified0013_0018 (
    PriceSearch.Saved.insert state0013_0019 verified0013_0019 (
    PriceSearch.Saved.insert state0013_0020 verified0013_0020 (
    PriceSearch.Saved.insert state0013_0021 verified0013_0021 (
    PriceSearch.Saved.insert state0013_0022 verified0013_0022 (
    PriceSearch.Saved.empty ledger0013 ranks0013)))))))

private theorem verified0013_0023 : state0013_0023.Tested ledger0013 ranks0013 :=
  saved0013_0023.completes state0013_0023 (by decide +kernel)

theorem covered0013 : ledger0013.Certificate :=
  ledger0013.certificate_search ranks0013 checkedHeader0013 verified0013_0023

end Levine.BookPair.Verified.Endpoints
