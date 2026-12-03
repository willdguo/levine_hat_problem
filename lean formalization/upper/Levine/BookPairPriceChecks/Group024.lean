import Levine.BookPairPriceData.Part039
import Levine.BookPairPriceData.Part040
import Levine.BookPairPriceRankData.Part039
import Levine.BookPairPriceRankData.Part040
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0887 : ledger0887.sortedSlot ranks0887 0=true :=
  by decide +kernel

private theorem ordered_1_0887 : ledger0887.sortedSlot ranks0887 1=true :=
  by decide +kernel

private theorem ordered_2_0887 : ledger0887.sortedSlot ranks0887 2=true :=
  by decide +kernel

private theorem ordered_3_0887 : ledger0887.sortedSlot ranks0887 3=true :=
  by decide +kernel

private theorem ordered_4_0887 : ledger0887.sortedSlot ranks0887 4=true :=
  by decide +kernel

private theorem ordered_5_0887 : ledger0887.sortedSlot ranks0887 5=true :=
  by decide +kernel

private theorem ordered_6_0887 : ledger0887.sortedSlot ranks0887 6=true :=
  by decide +kernel

private theorem ordered_7_0887 : ledger0887.sortedSlot ranks0887 7=true :=
  by decide +kernel

private theorem names_0_0887 : ledger0887.coveredSlot ranks0887 0=true :=
  by decide +kernel

private theorem names_1_0887 : ledger0887.coveredSlot ranks0887 1=true :=
  by decide +kernel

private theorem names_2_0887 : ledger0887.coveredSlot ranks0887 2=true :=
  by decide +kernel

private theorem names_3_0887 : ledger0887.coveredSlot ranks0887 3=true :=
  by decide +kernel

private theorem names_4_0887 : ledger0887.coveredSlot ranks0887 4=true :=
  by decide +kernel

private theorem names_5_0887 : ledger0887.coveredSlot ranks0887 5=true :=
  by decide +kernel

private theorem names_6_0887 : ledger0887.coveredSlot ranks0887 6=true :=
  by decide +kernel

private theorem names_7_0887 : ledger0887.coveredSlot ranks0887 7=true :=
  by decide +kernel

private theorem checkedSlots0887 : ledger0887.slotChecks ranks0887=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0887.sortedSlot ranks0887 u && ledger0887.coveredSlot ranks0887 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0887,names_0_0887⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0887,names_1_0887⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0887,names_2_0887⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0887,names_3_0887⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0887,names_4_0887⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0887,names_5_0887⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0887,names_6_0887⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0887,names_7_0887⟩)

private theorem pair0_1_0887 : ledger0887.rawTestPair ranks0887 0 1=true :=
  by decide +kernel

private theorem pair0_2_0887 : ledger0887.rawTestPair ranks0887 0 2=true :=
  by decide +kernel

private theorem pair0_3_0887 : ledger0887.rawTestPair ranks0887 0 3=true :=
  by decide +kernel

private theorem pair0_4_0887 : ledger0887.rawTestPair ranks0887 0 4=true :=
  by decide +kernel

private theorem pair0_5_0887 : ledger0887.rawTestPair ranks0887 0 5=true :=
  by decide +kernel

private theorem pair0_6_0887 : ledger0887.rawTestPair ranks0887 0 6=true :=
  by decide +kernel

private theorem pair0_7_0887 : ledger0887.rawTestPair ranks0887 0 7=true :=
  by decide +kernel

private theorem pairs0_0887 : (List.finRange 8).all (ledger0887.rawTestPair ranks0887 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0887.rawTestPair ranks0887 0)
    (by decide +kernel) pair0_1_0887 pair0_2_0887 pair0_3_0887 pair0_4_0887 pair0_5_0887 pair0_6_0887 pair0_7_0887

private theorem pairs1_0887 : (List.finRange 8).all (ledger0887.rawTestPair ranks0887 1)=true :=
  by decide +kernel

private theorem pairs2_0887 : (List.finRange 8).all (ledger0887.rawTestPair ranks0887 2)=true :=
  by decide +kernel

private theorem pairs3_0887 : (List.finRange 8).all (ledger0887.rawTestPair ranks0887 3)=true :=
  by decide +kernel

private theorem pairs4_0887 : (List.finRange 8).all (ledger0887.rawTestPair ranks0887 4)=true :=
  by decide +kernel

private theorem pairs5_0887 : (List.finRange 8).all (ledger0887.rawTestPair ranks0887 5)=true :=
  by decide +kernel

private theorem pairs6_0887 : (List.finRange 8).all (ledger0887.rawTestPair ranks0887 6)=true :=
  by decide +kernel

private theorem pairs7_0887 : (List.finRange 8).all (ledger0887.rawTestPair ranks0887 7)=true :=
  by decide +kernel

private theorem tail_0_0887 : ledger0887.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0887 : ledger0887.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0887 : ledger0887.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0887 : ledger0887.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0887 : ledger0887.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0887 : ledger0887.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0887 : ledger0887.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0887 : ledger0887.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0887 : ledger0887.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0887 : ledger0887.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0887 : ledger0887.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0887 : ledger0887.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0887 : ledger0887.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0887 : ledger0887.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0887 : ledger0887.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0887 : ledger0887.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0887 : ledger0887.searchHeader ranks0887=true :=
  ledger0887.header_of_parts ranks0887 checkedSlots0887
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0887.rawTestPair ranks0887 u)) pairs0_0887 pairs1_0887 pairs2_0887 pairs3_0887 pairs4_0887 pairs5_0887 pairs6_0887 pairs7_0887)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0887.tailWindow) tail_0_0887 tail_1_0887 tail_2_0887 tail_3_0887 tail_4_0887 tail_5_0887 tail_6_0887 tail_7_0887 tail_8_0887 tail_9_0887 tail_10_0887 tail_11_0887 tail_12_0887 tail_13_0887 tail_14_0887 tail_15_0887)

private def state0887_0000 : PriceSearch.SearchPosition := ⟨2,8,[(3,0,1),(2,1,2),(1,0,2),(4,1,3),(5,0,4),(6,1,4)],[0,7],1392771072⟩

private theorem verified0887_0000 : state0887_0000.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0001 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(2,1,2),(1,0,2),(4,1,3),(5,0,4)],[0,6,7],1173716992⟩

private def saved0887_0001 : PriceSearch.Saved ledger0887 ranks0887 :=
  PriceSearch.Saved.insert state0887_0000 verified0887_0000 (
    PriceSearch.Saved.empty ledger0887 ranks0887)

private theorem verified0887_0001 : state0887_0001.Tested ledger0887 ranks0887 :=
  saved0887_0001.completes state0887_0001 (by decide +kernel)

private def state0887_0002 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(2,1,2),(1,0,2),(4,1,3),(5,0,8)],[0,6,7],1135853568⟩

private theorem verified0887_0002 : state0887_0002.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0003 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(2,1,2),(1,0,2),(4,1,3)],[0,5,6,7],973668352⟩

private def saved0887_0003 : PriceSearch.Saved ledger0887 ranks0887 :=
  PriceSearch.Saved.insert state0887_0001 verified0887_0001 (
    PriceSearch.Saved.insert state0887_0002 verified0887_0002 (
    PriceSearch.Saved.empty ledger0887 ranks0887))

private theorem verified0887_0003 : state0887_0003.Tested ledger0887 ranks0887 :=
  saved0887_0003.completes state0887_0003 (by decide +kernel)

private def state0887_0004 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(2,1,2),(1,0,2),(4,1,8)],[0,5,6,7],921059328⟩

private theorem verified0887_0004 : state0887_0004.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0005 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(2,1,2),(1,0,2),(4,1,7)],[0,5,6,7],920322048⟩

private theorem verified0887_0005 : state0887_0005.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0006 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(2,1,2),(1,0,2),(4,1,5)],[0,5,6,7],908525568⟩

private theorem verified0887_0006 : state0887_0006.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0007 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(2,1,2),(1,0,2),(4,1,6)],[0,5,6,7],908279808⟩

private theorem verified0887_0007 : state0887_0007.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0008 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(2,1,2),(1,0,2),(4,1,2)],[0,5,6,7],913539072⟩

private theorem verified0887_0008 : state0887_0008.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0009 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(2,1,2),(1,0,2)],[0,4,5,6,7],738394112⟩

private def saved0887_0009 : PriceSearch.Saved ledger0887 ranks0887 :=
  PriceSearch.Saved.insert state0887_0003 verified0887_0003 (
    PriceSearch.Saved.insert state0887_0004 verified0887_0004 (
    PriceSearch.Saved.insert state0887_0005 verified0887_0005 (
    PriceSearch.Saved.insert state0887_0006 verified0887_0006 (
    PriceSearch.Saved.insert state0887_0007 verified0887_0007 (
    PriceSearch.Saved.insert state0887_0008 verified0887_0008 (
    PriceSearch.Saved.empty ledger0887 ranks0887))))))

private theorem verified0887_0009 : state0887_0009.Tested ledger0887 ranks0887 :=
  saved0887_0009.completes state0887_0009 (by decide +kernel)

private def state0887_0010 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(2,1,2),(1,0,8)],[0,4,5,6,7],670400512⟩

private theorem verified0887_0010 : state0887_0010.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0011 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(2,1,2),(1,0,6)],[0,4,5,6,7],663683072⟩

private theorem verified0887_0011 : state0887_0011.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0012 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(2,1,2),(1,0,4)],[0,4,5,6,7],670400512⟩

private theorem verified0887_0012 : state0887_0012.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0013 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(2,1,2),(1,0,3)],[0,4,5,6,7],670400512⟩

private theorem verified0887_0013 : state0887_0013.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0014 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(2,1,2),(1,0,7)],[0,4,5,6,7],663683072⟩

private theorem verified0887_0014 : state0887_0014.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0015 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(2,1,2)],[0,1,4,5,6,7],501481472⟩

private def saved0887_0015 : PriceSearch.Saved ledger0887 ranks0887 :=
  PriceSearch.Saved.insert state0887_0009 verified0887_0009 (
    PriceSearch.Saved.insert state0887_0010 verified0887_0010 (
    PriceSearch.Saved.insert state0887_0011 verified0887_0011 (
    PriceSearch.Saved.insert state0887_0012 verified0887_0012 (
    PriceSearch.Saved.insert state0887_0013 verified0887_0013 (
    PriceSearch.Saved.insert state0887_0014 verified0887_0014 (
    PriceSearch.Saved.empty ledger0887 ranks0887))))))

private theorem verified0887_0015 : state0887_0015.Tested ledger0887 ranks0887 :=
  saved0887_0015.completes state0887_0015 (by decide +kernel)

private def state0887_0016 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(2,1,8)],[0,1,4,5,6,7],441581568⟩

private theorem verified0887_0016 : state0887_0016.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0017 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(2,1,3)],[0,1,4,5,6,7],442810368⟩

private theorem verified0887_0017 : state0887_0017.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0018 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(2,1,4)],[0,1,4,5,6,7],442810368⟩

private theorem verified0887_0018 : state0887_0018.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0019 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(2,1,6)],[0,1,4,5,6,7],435437568⟩

private theorem verified0887_0019 : state0887_0019.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0020 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(2,1,7)],[0,1,4,5,6,7],435437568⟩

private theorem verified0887_0020 : state0887_0020.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0021 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(2,1,5)],[0,1,4,5,6,7],436666368⟩

private theorem verified0887_0021 : state0887_0021.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0022 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(2,8,2)],[0,1,4,5,6,7],402685952⟩

private theorem verified0887_0022 : state0887_0022.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0023 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(2,1,0)],[0,1,4,5,6,7],418971648⟩

private theorem verified0887_0023 : state0887_0023.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0024 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(2,3,2)],[0,1,4,5,6,7],396787712⟩

private theorem verified0887_0024 : state0887_0024.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0025 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,1)],[0,1,2,4,5,6,7],267845632⟩

private def saved0887_0025 : PriceSearch.Saved ledger0887 ranks0887 :=
  PriceSearch.Saved.insert state0887_0015 verified0887_0015 (
    PriceSearch.Saved.insert state0887_0016 verified0887_0016 (
    PriceSearch.Saved.insert state0887_0017 verified0887_0017 (
    PriceSearch.Saved.insert state0887_0018 verified0887_0018 (
    PriceSearch.Saved.insert state0887_0019 verified0887_0019 (
    PriceSearch.Saved.insert state0887_0020 verified0887_0020 (
    PriceSearch.Saved.insert state0887_0021 verified0887_0021 (
    PriceSearch.Saved.insert state0887_0022 verified0887_0022 (
    PriceSearch.Saved.insert state0887_0023 verified0887_0023 (
    PriceSearch.Saved.insert state0887_0024 verified0887_0024 (
    PriceSearch.Saved.empty ledger0887 ranks0887))))))))))

private theorem verified0887_0025 : state0887_0025.Tested ledger0887 ranks0887 :=
  saved0887_0025.completes state0887_0025 (by decide +kernel)

private def state0887_0026 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,5)],[0,1,2,4,5,6,7],190185472⟩

private theorem verified0887_0026 : state0887_0026.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0027 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,8)],[0,1,2,4,5,6,7],185499648⟩

private theorem verified0887_0027 : state0887_0027.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0028 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,4)],[0,1,2,4,5,6,7],191397888⟩

private theorem verified0887_0028 : state0887_0028.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0029 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,3)],[0,1,2,4,5,6,7],191397888⟩

private theorem verified0887_0029 : state0887_0029.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0030 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,2)],[0,1,2,4,5,6,7],185499648⟩

private theorem verified0887_0030 : state0887_0030.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0031 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,6)],[0,1,2,4,5,6,7],179601408⟩

private theorem verified0887_0031 : state0887_0031.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0032 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,7)],[0,1,2,4,5,6,7],179601408⟩

private theorem verified0887_0032 : state0887_0032.Tested ledger0887 ranks0887 :=
  by decide +kernel

private def state0887_0033 : PriceSearch.SearchPosition := ledger0887.rootPosition

private def saved0887_0033 : PriceSearch.Saved ledger0887 ranks0887 :=
  PriceSearch.Saved.insert state0887_0025 verified0887_0025 (
    PriceSearch.Saved.insert state0887_0026 verified0887_0026 (
    PriceSearch.Saved.insert state0887_0027 verified0887_0027 (
    PriceSearch.Saved.insert state0887_0028 verified0887_0028 (
    PriceSearch.Saved.insert state0887_0029 verified0887_0029 (
    PriceSearch.Saved.insert state0887_0030 verified0887_0030 (
    PriceSearch.Saved.insert state0887_0031 verified0887_0031 (
    PriceSearch.Saved.insert state0887_0032 verified0887_0032 (
    PriceSearch.Saved.empty ledger0887 ranks0887))))))))

private theorem verified0887_0033 : state0887_0033.Tested ledger0887 ranks0887 :=
  saved0887_0033.completes state0887_0033 (by decide +kernel)

theorem covered0887 : ledger0887.Certificate :=
  ledger0887.certificate_search ranks0887 checkedHeader0887 verified0887_0033

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0958 : ledger0958.sortedSlot ranks0958 0=true :=
  by decide +kernel

private theorem ordered_1_0958 : ledger0958.sortedSlot ranks0958 1=true :=
  by decide +kernel

private theorem ordered_2_0958 : ledger0958.sortedSlot ranks0958 2=true :=
  by decide +kernel

private theorem ordered_3_0958 : ledger0958.sortedSlot ranks0958 3=true :=
  by decide +kernel

private theorem ordered_4_0958 : ledger0958.sortedSlot ranks0958 4=true :=
  by decide +kernel

private theorem ordered_5_0958 : ledger0958.sortedSlot ranks0958 5=true :=
  by decide +kernel

private theorem ordered_6_0958 : ledger0958.sortedSlot ranks0958 6=true :=
  by decide +kernel

private theorem ordered_7_0958 : ledger0958.sortedSlot ranks0958 7=true :=
  by decide +kernel

private theorem names_0_0958 : ledger0958.coveredSlot ranks0958 0=true :=
  by decide +kernel

private theorem names_1_0958 : ledger0958.coveredSlot ranks0958 1=true :=
  by decide +kernel

private theorem names_2_0958 : ledger0958.coveredSlot ranks0958 2=true :=
  by decide +kernel

private theorem names_3_0958 : ledger0958.coveredSlot ranks0958 3=true :=
  by decide +kernel

private theorem names_4_0958 : ledger0958.coveredSlot ranks0958 4=true :=
  by decide +kernel

private theorem names_5_0958 : ledger0958.coveredSlot ranks0958 5=true :=
  by decide +kernel

private theorem names_6_0958 : ledger0958.coveredSlot ranks0958 6=true :=
  by decide +kernel

private theorem names_7_0958 : ledger0958.coveredSlot ranks0958 7=true :=
  by decide +kernel

private theorem checkedSlots0958 : ledger0958.slotChecks ranks0958=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0958.sortedSlot ranks0958 u && ledger0958.coveredSlot ranks0958 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0958,names_0_0958⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0958,names_1_0958⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0958,names_2_0958⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0958,names_3_0958⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0958,names_4_0958⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0958,names_5_0958⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0958,names_6_0958⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0958,names_7_0958⟩)

private theorem pair0_2_0958 : ledger0958.rawTestPair ranks0958 0 2=true :=
  by decide +kernel

private theorem pairs0_0958 : (List.finRange 8).all (ledger0958.rawTestPair ranks0958 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0958.rawTestPair ranks0958 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0958 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0958 : (List.finRange 8).all (ledger0958.rawTestPair ranks0958 1)=true :=
  by decide +kernel

private theorem pairs2_0958 : (List.finRange 8).all (ledger0958.rawTestPair ranks0958 2)=true :=
  by decide +kernel

private theorem pairs3_0958 : (List.finRange 8).all (ledger0958.rawTestPair ranks0958 3)=true :=
  by decide +kernel

private theorem pairs4_0958 : (List.finRange 8).all (ledger0958.rawTestPair ranks0958 4)=true :=
  by decide +kernel

private theorem pairs5_0958 : (List.finRange 8).all (ledger0958.rawTestPair ranks0958 5)=true :=
  by decide +kernel

private theorem pairs6_0958 : (List.finRange 8).all (ledger0958.rawTestPair ranks0958 6)=true :=
  by decide +kernel

private theorem pairs7_0958 : (List.finRange 8).all (ledger0958.rawTestPair ranks0958 7)=true :=
  by decide +kernel

private theorem tail_0_0958 : ledger0958.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0958 : ledger0958.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0958 : ledger0958.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0958 : ledger0958.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0958 : ledger0958.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0958 : ledger0958.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0958 : ledger0958.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0958 : ledger0958.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0958 : ledger0958.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0958 : ledger0958.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0958 : ledger0958.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0958 : ledger0958.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0958 : ledger0958.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0958 : ledger0958.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0958 : ledger0958.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0958 : ledger0958.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0958 : ledger0958.searchHeader ranks0958=true :=
  ledger0958.header_of_parts ranks0958 checkedSlots0958
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0958.rawTestPair ranks0958 u)) pairs0_0958 pairs1_0958 pairs2_0958 pairs3_0958 pairs4_0958 pairs5_0958 pairs6_0958 pairs7_0958)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0958.tailWindow) tail_0_0958 tail_1_0958 tail_2_0958 tail_3_0958 tail_4_0958 tail_5_0958 tail_6_0958 tail_7_0958 tail_8_0958 tail_9_0958 tail_10_0958 tail_11_0958 tail_12_0958 tail_13_0958 tail_14_0958 tail_15_0958)

theorem covered0958 : ledger0958.Certificate :=
  ledger0958.certificate_search ranks0958 checkedHeader0958 (by decide +kernel)

private theorem ordered_0_0961 : ledger0961.sortedSlot ranks0961 0=true :=
  by decide +kernel

private theorem ordered_1_0961 : ledger0961.sortedSlot ranks0961 1=true :=
  by decide +kernel

private theorem ordered_2_0961 : ledger0961.sortedSlot ranks0961 2=true :=
  by decide +kernel

private theorem ordered_3_0961 : ledger0961.sortedSlot ranks0961 3=true :=
  by decide +kernel

private theorem ordered_4_0961 : ledger0961.sortedSlot ranks0961 4=true :=
  by decide +kernel

private theorem ordered_5_0961 : ledger0961.sortedSlot ranks0961 5=true :=
  by decide +kernel

private theorem ordered_6_0961 : ledger0961.sortedSlot ranks0961 6=true :=
  by decide +kernel

private theorem ordered_7_0961 : ledger0961.sortedSlot ranks0961 7=true :=
  by decide +kernel

private theorem names_0_0961 : ledger0961.coveredSlot ranks0961 0=true :=
  by decide +kernel

private theorem names_1_0961 : ledger0961.coveredSlot ranks0961 1=true :=
  by decide +kernel

private theorem names_2_0961 : ledger0961.coveredSlot ranks0961 2=true :=
  by decide +kernel

private theorem names_3_0961 : ledger0961.coveredSlot ranks0961 3=true :=
  by decide +kernel

private theorem names_4_0961 : ledger0961.coveredSlot ranks0961 4=true :=
  by decide +kernel

private theorem names_5_0961 : ledger0961.coveredSlot ranks0961 5=true :=
  by decide +kernel

private theorem names_6_0961 : ledger0961.coveredSlot ranks0961 6=true :=
  by decide +kernel

private theorem names_7_0961 : ledger0961.coveredSlot ranks0961 7=true :=
  by decide +kernel

private theorem checkedSlots0961 : ledger0961.slotChecks ranks0961=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0961.sortedSlot ranks0961 u && ledger0961.coveredSlot ranks0961 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0961,names_0_0961⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0961,names_1_0961⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0961,names_2_0961⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0961,names_3_0961⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0961,names_4_0961⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0961,names_5_0961⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0961,names_6_0961⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0961,names_7_0961⟩)

private theorem pairs0_0961 : (List.finRange 8).all (ledger0961.rawTestPair ranks0961 0)=true :=
  by decide +kernel

private theorem pairs1_0961 : (List.finRange 8).all (ledger0961.rawTestPair ranks0961 1)=true :=
  by decide +kernel

private theorem pair2_6_0961 : ledger0961.rawTestPair ranks0961 2 6=true :=
  by decide +kernel

private theorem pairs2_0961 : (List.finRange 8).all (ledger0961.rawTestPair ranks0961 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0961.rawTestPair ranks0961 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_6_0961 (by decide +kernel)

private theorem pairs3_0961 : (List.finRange 8).all (ledger0961.rawTestPair ranks0961 3)=true :=
  by decide +kernel

private theorem pairs4_0961 : (List.finRange 8).all (ledger0961.rawTestPair ranks0961 4)=true :=
  by decide +kernel

private theorem pairs5_0961 : (List.finRange 8).all (ledger0961.rawTestPair ranks0961 5)=true :=
  by decide +kernel

private theorem pairs6_0961 : (List.finRange 8).all (ledger0961.rawTestPair ranks0961 6)=true :=
  by decide +kernel

private theorem pairs7_0961 : (List.finRange 8).all (ledger0961.rawTestPair ranks0961 7)=true :=
  by decide +kernel

private theorem tail_0_0961 : ledger0961.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0961 : ledger0961.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0961 : ledger0961.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0961 : ledger0961.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0961 : ledger0961.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0961 : ledger0961.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0961 : ledger0961.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0961 : ledger0961.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0961 : ledger0961.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0961 : ledger0961.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0961 : ledger0961.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0961 : ledger0961.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0961 : ledger0961.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0961 : ledger0961.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0961 : ledger0961.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0961 : ledger0961.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0961 : ledger0961.searchHeader ranks0961=true :=
  ledger0961.header_of_parts ranks0961 checkedSlots0961
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0961.rawTestPair ranks0961 u)) pairs0_0961 pairs1_0961 pairs2_0961 pairs3_0961 pairs4_0961 pairs5_0961 pairs6_0961 pairs7_0961)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0961.tailWindow) tail_0_0961 tail_1_0961 tail_2_0961 tail_3_0961 tail_4_0961 tail_5_0961 tail_6_0961 tail_7_0961 tail_8_0961 tail_9_0961 tail_10_0961 tail_11_0961 tail_12_0961 tail_13_0961 tail_14_0961 tail_15_0961)

theorem covered0961 : ledger0961.Certificate :=
  ledger0961.certificate_search ranks0961 checkedHeader0961 (by decide +kernel)

private theorem ordered_0_0959 : ledger0959.sortedSlot ranks0959 0=true :=
  by decide +kernel

private theorem ordered_1_0959 : ledger0959.sortedSlot ranks0959 1=true :=
  by decide +kernel

private theorem ordered_2_0959 : ledger0959.sortedSlot ranks0959 2=true :=
  by decide +kernel

private theorem ordered_3_0959 : ledger0959.sortedSlot ranks0959 3=true :=
  by decide +kernel

private theorem ordered_4_0959 : ledger0959.sortedSlot ranks0959 4=true :=
  by decide +kernel

private theorem ordered_5_0959 : ledger0959.sortedSlot ranks0959 5=true :=
  by decide +kernel

private theorem ordered_6_0959 : ledger0959.sortedSlot ranks0959 6=true :=
  by decide +kernel

private theorem ordered_7_0959 : ledger0959.sortedSlot ranks0959 7=true :=
  by decide +kernel

private theorem names_0_0959 : ledger0959.coveredSlot ranks0959 0=true :=
  by decide +kernel

private theorem names_1_0959 : ledger0959.coveredSlot ranks0959 1=true :=
  by decide +kernel

private theorem names_2_0959 : ledger0959.coveredSlot ranks0959 2=true :=
  by decide +kernel

private theorem names_3_0959 : ledger0959.coveredSlot ranks0959 3=true :=
  by decide +kernel

private theorem names_4_0959 : ledger0959.coveredSlot ranks0959 4=true :=
  by decide +kernel

private theorem names_5_0959 : ledger0959.coveredSlot ranks0959 5=true :=
  by decide +kernel

private theorem names_6_0959 : ledger0959.coveredSlot ranks0959 6=true :=
  by decide +kernel

private theorem names_7_0959 : ledger0959.coveredSlot ranks0959 7=true :=
  by decide +kernel

private theorem checkedSlots0959 : ledger0959.slotChecks ranks0959=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0959.sortedSlot ranks0959 u && ledger0959.coveredSlot ranks0959 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0959,names_0_0959⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0959,names_1_0959⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0959,names_2_0959⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0959,names_3_0959⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0959,names_4_0959⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0959,names_5_0959⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0959,names_6_0959⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0959,names_7_0959⟩)

private theorem pairs0_0959 : (List.finRange 8).all (ledger0959.rawTestPair ranks0959 0)=true :=
  by decide +kernel

private theorem pairs1_0959 : (List.finRange 8).all (ledger0959.rawTestPair ranks0959 1)=true :=
  by decide +kernel

private theorem pairs2_0959 : (List.finRange 8).all (ledger0959.rawTestPair ranks0959 2)=true :=
  by decide +kernel

private theorem pairs3_0959 : (List.finRange 8).all (ledger0959.rawTestPair ranks0959 3)=true :=
  by decide +kernel

private theorem pairs4_0959 : (List.finRange 8).all (ledger0959.rawTestPair ranks0959 4)=true :=
  by decide +kernel

private theorem pairs5_0959 : (List.finRange 8).all (ledger0959.rawTestPair ranks0959 5)=true :=
  by decide +kernel

private theorem pairs6_0959 : (List.finRange 8).all (ledger0959.rawTestPair ranks0959 6)=true :=
  by decide +kernel

private theorem pairs7_0959 : (List.finRange 8).all (ledger0959.rawTestPair ranks0959 7)=true :=
  by decide +kernel

private theorem tail_0_0959 : ledger0959.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0959 : ledger0959.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0959 : ledger0959.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0959 : ledger0959.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0959 : ledger0959.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0959 : ledger0959.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0959 : ledger0959.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0959 : ledger0959.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0959 : ledger0959.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0959 : ledger0959.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0959 : ledger0959.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0959 : ledger0959.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0959 : ledger0959.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0959 : ledger0959.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0959 : ledger0959.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0959 : ledger0959.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0959 : ledger0959.searchHeader ranks0959=true :=
  ledger0959.header_of_parts ranks0959 checkedSlots0959
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0959.rawTestPair ranks0959 u)) pairs0_0959 pairs1_0959 pairs2_0959 pairs3_0959 pairs4_0959 pairs5_0959 pairs6_0959 pairs7_0959)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0959.tailWindow) tail_0_0959 tail_1_0959 tail_2_0959 tail_3_0959 tail_4_0959 tail_5_0959 tail_6_0959 tail_7_0959 tail_8_0959 tail_9_0959 tail_10_0959 tail_11_0959 tail_12_0959 tail_13_0959 tail_14_0959 tail_15_0959)

private def state0959_0000 : PriceSearch.SearchPosition := ⟨6,8,[(5,0,1),(2,1,3)],[0,1,3,4,6,7],484442112⟩

private theorem verified0959_0000 : state0959_0000.Tested ledger0959 ranks0959 :=
  by decide +kernel

private def state0959_0001 : PriceSearch.SearchPosition := ⟨7,8,[(5,0,1)],[0,1,2,3,4,6,7],248512512⟩

private def saved0959_0001 : PriceSearch.Saved ledger0959 ranks0959 :=
  PriceSearch.Saved.insert state0959_0000 verified0959_0000 (
    PriceSearch.Saved.empty ledger0959 ranks0959)

private theorem verified0959_0001 : state0959_0001.Tested ledger0959 ranks0959 :=
  saved0959_0001.completes state0959_0001 (by decide +kernel)

private def state0959_0002 : PriceSearch.SearchPosition := ledger0959.rootPosition

private def saved0959_0002 : PriceSearch.Saved ledger0959 ranks0959 :=
  PriceSearch.Saved.insert state0959_0001 verified0959_0001 (
    PriceSearch.Saved.empty ledger0959 ranks0959)

private theorem verified0959_0002 : state0959_0002.Tested ledger0959 ranks0959 :=
  saved0959_0002.completes state0959_0002 (by decide +kernel)

theorem covered0959 : ledger0959.Certificate :=
  ledger0959.certificate_search ranks0959 checkedHeader0959 verified0959_0002

private theorem ordered_0_0960 : ledger0960.sortedSlot ranks0960 0=true :=
  by decide +kernel

private theorem ordered_1_0960 : ledger0960.sortedSlot ranks0960 1=true :=
  by decide +kernel

private theorem ordered_2_0960 : ledger0960.sortedSlot ranks0960 2=true :=
  by decide +kernel

private theorem ordered_3_0960 : ledger0960.sortedSlot ranks0960 3=true :=
  by decide +kernel

private theorem ordered_4_0960 : ledger0960.sortedSlot ranks0960 4=true :=
  by decide +kernel

private theorem ordered_5_0960 : ledger0960.sortedSlot ranks0960 5=true :=
  by decide +kernel

private theorem ordered_6_0960 : ledger0960.sortedSlot ranks0960 6=true :=
  by decide +kernel

private theorem ordered_7_0960 : ledger0960.sortedSlot ranks0960 7=true :=
  by decide +kernel

private theorem names_0_0960 : ledger0960.coveredSlot ranks0960 0=true :=
  by decide +kernel

private theorem names_1_0960 : ledger0960.coveredSlot ranks0960 1=true :=
  by decide +kernel

private theorem names_2_0960 : ledger0960.coveredSlot ranks0960 2=true :=
  by decide +kernel

private theorem names_3_0960 : ledger0960.coveredSlot ranks0960 3=true :=
  by decide +kernel

private theorem names_4_0960 : ledger0960.coveredSlot ranks0960 4=true :=
  by decide +kernel

private theorem names_5_0960 : ledger0960.coveredSlot ranks0960 5=true :=
  by decide +kernel

private theorem names_6_0960 : ledger0960.coveredSlot ranks0960 6=true :=
  by decide +kernel

private theorem names_7_0960 : ledger0960.coveredSlot ranks0960 7=true :=
  by decide +kernel

private theorem checkedSlots0960 : ledger0960.slotChecks ranks0960=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0960.sortedSlot ranks0960 u && ledger0960.coveredSlot ranks0960 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0960,names_0_0960⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0960,names_1_0960⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0960,names_2_0960⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0960,names_3_0960⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0960,names_4_0960⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0960,names_5_0960⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0960,names_6_0960⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0960,names_7_0960⟩)

private theorem pairs0_0960 : (List.finRange 8).all (ledger0960.rawTestPair ranks0960 0)=true :=
  by decide +kernel

private theorem pairs1_0960 : (List.finRange 8).all (ledger0960.rawTestPair ranks0960 1)=true :=
  by decide +kernel

private theorem pairs2_0960 : (List.finRange 8).all (ledger0960.rawTestPair ranks0960 2)=true :=
  by decide +kernel

private theorem pairs3_0960 : (List.finRange 8).all (ledger0960.rawTestPair ranks0960 3)=true :=
  by decide +kernel

private theorem pairs4_0960 : (List.finRange 8).all (ledger0960.rawTestPair ranks0960 4)=true :=
  by decide +kernel

private theorem pairs5_0960 : (List.finRange 8).all (ledger0960.rawTestPair ranks0960 5)=true :=
  by decide +kernel

private theorem pairs6_0960 : (List.finRange 8).all (ledger0960.rawTestPair ranks0960 6)=true :=
  by decide +kernel

private theorem pairs7_0960 : (List.finRange 8).all (ledger0960.rawTestPair ranks0960 7)=true :=
  by decide +kernel

private theorem tail_0_0960 : ledger0960.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0960 : ledger0960.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0960 : ledger0960.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0960 : ledger0960.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0960 : ledger0960.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0960 : ledger0960.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0960 : ledger0960.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0960 : ledger0960.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0960 : ledger0960.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0960 : ledger0960.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0960 : ledger0960.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0960 : ledger0960.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0960 : ledger0960.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0960 : ledger0960.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0960 : ledger0960.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0960 : ledger0960.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0960 : ledger0960.searchHeader ranks0960=true :=
  ledger0960.header_of_parts ranks0960 checkedSlots0960
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0960.rawTestPair ranks0960 u)) pairs0_0960 pairs1_0960 pairs2_0960 pairs3_0960 pairs4_0960 pairs5_0960 pairs6_0960 pairs7_0960)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0960.tailWindow) tail_0_0960 tail_1_0960 tail_2_0960 tail_3_0960 tail_4_0960 tail_5_0960 tail_6_0960 tail_7_0960 tail_8_0960 tail_9_0960 tail_10_0960 tail_11_0960 tail_12_0960 tail_13_0960 tail_14_0960 tail_15_0960)

private def state0960_0000 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(0,1,4),(3,0,4)],[2,4,5,6,7],679870464⟩

private theorem verified0960_0000 : state0960_0000.Tested ledger0960 ranks0960 :=
  by decide +kernel

private def state0960_0001 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(0,1,4)],[2,3,4,5,6,7],456916992⟩

private def saved0960_0001 : PriceSearch.Saved ledger0960 ranks0960 :=
  PriceSearch.Saved.insert state0960_0000 verified0960_0000 (
    PriceSearch.Saved.empty ledger0960 ranks0960)

private theorem verified0960_0001 : state0960_0001.Tested ledger0960 ranks0960 :=
  saved0960_0001.completes state0960_0001 (by decide +kernel)

private def state0960_0002 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(0,1,9)],[2,3,4,5,6,7],413663232⟩

private theorem verified0960_0002 : state0960_0002.Tested ledger0960 ranks0960 :=
  by decide +kernel

private def state0960_0003 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,3)],[0,2,3,4,5,6,7],236716032⟩

private def saved0960_0003 : PriceSearch.Saved ledger0960 ranks0960 :=
  PriceSearch.Saved.insert state0960_0001 verified0960_0001 (
    PriceSearch.Saved.insert state0960_0002 verified0960_0002 (
    PriceSearch.Saved.empty ledger0960 ranks0960))

private theorem verified0960_0003 : state0960_0003.Tested ledger0960 ranks0960 :=
  saved0960_0003.completes state0960_0003 (by decide +kernel)

private def state0960_0004 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,4)],[0,2,3,4,5,6,7],219021312⟩

private theorem verified0960_0004 : state0960_0004.Tested ledger0960 ranks0960 :=
  by decide +kernel

private def state0960_0005 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,6)],[0,2,3,4,5,6,7],193462272⟩

private theorem verified0960_0005 : state0960_0005.Tested ledger0960 ranks0960 :=
  by decide +kernel

private def state0960_0006 : PriceSearch.SearchPosition := ledger0960.rootPosition

private def saved0960_0006 : PriceSearch.Saved ledger0960 ranks0960 :=
  PriceSearch.Saved.insert state0960_0003 verified0960_0003 (
    PriceSearch.Saved.insert state0960_0004 verified0960_0004 (
    PriceSearch.Saved.insert state0960_0005 verified0960_0005 (
    PriceSearch.Saved.empty ledger0960 ranks0960)))

private theorem verified0960_0006 : state0960_0006.Tested ledger0960 ranks0960 :=
  saved0960_0006.completes state0960_0006 (by decide +kernel)

theorem covered0960 : ledger0960.Certificate :=
  ledger0960.certificate_search ranks0960 checkedHeader0960 verified0960_0006

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0957 : ledger0957.sortedSlot ranks0957 0=true :=
  by decide +kernel

private theorem ordered_1_0957 : ledger0957.sortedSlot ranks0957 1=true :=
  by decide +kernel

private theorem ordered_2_0957 : ledger0957.sortedSlot ranks0957 2=true :=
  by decide +kernel

private theorem ordered_3_0957 : ledger0957.sortedSlot ranks0957 3=true :=
  by decide +kernel

private theorem ordered_4_0957 : ledger0957.sortedSlot ranks0957 4=true :=
  by decide +kernel

private theorem ordered_5_0957 : ledger0957.sortedSlot ranks0957 5=true :=
  by decide +kernel

private theorem ordered_6_0957 : ledger0957.sortedSlot ranks0957 6=true :=
  by decide +kernel

private theorem ordered_7_0957 : ledger0957.sortedSlot ranks0957 7=true :=
  by decide +kernel

private theorem names_0_0957 : ledger0957.coveredSlot ranks0957 0=true :=
  by decide +kernel

private theorem names_1_0957 : ledger0957.coveredSlot ranks0957 1=true :=
  by decide +kernel

private theorem names_2_0957 : ledger0957.coveredSlot ranks0957 2=true :=
  by decide +kernel

private theorem names_3_0957 : ledger0957.coveredSlot ranks0957 3=true :=
  by decide +kernel

private theorem names_4_0957 : ledger0957.coveredSlot ranks0957 4=true :=
  by decide +kernel

private theorem names_5_0957 : ledger0957.coveredSlot ranks0957 5=true :=
  by decide +kernel

private theorem names_6_0957 : ledger0957.coveredSlot ranks0957 6=true :=
  by decide +kernel

private theorem names_7_0957 : ledger0957.coveredSlot ranks0957 7=true :=
  by decide +kernel

private theorem checkedSlots0957 : ledger0957.slotChecks ranks0957=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0957.sortedSlot ranks0957 u && ledger0957.coveredSlot ranks0957 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0957,names_0_0957⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0957,names_1_0957⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0957,names_2_0957⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0957,names_3_0957⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0957,names_4_0957⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0957,names_5_0957⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0957,names_6_0957⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0957,names_7_0957⟩)

private theorem pair0_2_0957 : ledger0957.rawTestPair ranks0957 0 2=true :=
  by decide +kernel

private theorem pair0_3_0957 : ledger0957.rawTestPair ranks0957 0 3=true :=
  by decide +kernel

private theorem pair0_4_0957 : ledger0957.rawTestPair ranks0957 0 4=true :=
  by decide +kernel

private theorem pairs0_0957 : (List.finRange 8).all (ledger0957.rawTestPair ranks0957 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0957.rawTestPair ranks0957 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0957 pair0_3_0957 pair0_4_0957 (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0957 : (List.finRange 8).all (ledger0957.rawTestPair ranks0957 1)=true :=
  by decide +kernel

private theorem pairs2_0957 : (List.finRange 8).all (ledger0957.rawTestPair ranks0957 2)=true :=
  by decide +kernel

private theorem pairs3_0957 : (List.finRange 8).all (ledger0957.rawTestPair ranks0957 3)=true :=
  by decide +kernel

private theorem pairs4_0957 : (List.finRange 8).all (ledger0957.rawTestPair ranks0957 4)=true :=
  by decide +kernel

private theorem pairs5_0957 : (List.finRange 8).all (ledger0957.rawTestPair ranks0957 5)=true :=
  by decide +kernel

private theorem pairs6_0957 : (List.finRange 8).all (ledger0957.rawTestPair ranks0957 6)=true :=
  by decide +kernel

private theorem pairs7_0957 : (List.finRange 8).all (ledger0957.rawTestPair ranks0957 7)=true :=
  by decide +kernel

private theorem tail_0_0957 : ledger0957.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0957 : ledger0957.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0957 : ledger0957.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0957 : ledger0957.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0957 : ledger0957.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0957 : ledger0957.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0957 : ledger0957.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0957 : ledger0957.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0957 : ledger0957.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0957 : ledger0957.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0957 : ledger0957.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0957 : ledger0957.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0957 : ledger0957.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0957 : ledger0957.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0957 : ledger0957.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0957 : ledger0957.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0957 : ledger0957.searchHeader ranks0957=true :=
  ledger0957.header_of_parts ranks0957 checkedSlots0957
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0957.rawTestPair ranks0957 u)) pairs0_0957 pairs1_0957 pairs2_0957 pairs3_0957 pairs4_0957 pairs5_0957 pairs6_0957 pairs7_0957)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0957.tailWindow) tail_0_0957 tail_1_0957 tail_2_0957 tail_3_0957 tail_4_0957 tail_5_0957 tail_6_0957 tail_7_0957 tail_8_0957 tail_9_0957 tail_10_0957 tail_11_0957 tail_12_0957 tail_13_0957 tail_14_0957 tail_15_0957)

private def state0957_0000 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,3),(5,0,4),(6,1,4)],[0,1,2,3,7],679870464⟩

private theorem verified0957_0000 : state0957_0000.Tested ledger0957 ranks0957 :=
  by decide +kernel

private def state0957_0001 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(5,0,4)],[0,1,2,3,6,7],456916992⟩

private def saved0957_0001 : PriceSearch.Saved ledger0957 ranks0957 :=
  PriceSearch.Saved.insert state0957_0000 verified0957_0000 (
    PriceSearch.Saved.empty ledger0957 ranks0957)

private theorem verified0957_0001 : state0957_0001.Tested ledger0957 ranks0957 :=
  saved0957_0001.completes state0957_0001 (by decide +kernel)

private def state0957_0002 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,3),(5,0,9)],[0,1,2,3,6,7],414646272⟩

private theorem verified0957_0002 : state0957_0002.Tested ledger0957 ranks0957 :=
  by decide +kernel

private def state0957_0003 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,3)],[0,1,2,3,5,6,7],236716032⟩

private def saved0957_0003 : PriceSearch.Saved ledger0957 ranks0957 :=
  PriceSearch.Saved.insert state0957_0001 verified0957_0001 (
    PriceSearch.Saved.insert state0957_0002 verified0957_0002 (
    PriceSearch.Saved.empty ledger0957 ranks0957))

private theorem verified0957_0003 : state0957_0003.Tested ledger0957 ranks0957 :=
  saved0957_0003.completes state0957_0003 (by decide +kernel)

private def state0957_0004 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,4)],[0,1,2,3,5,6,7],219021312⟩

private theorem verified0957_0004 : state0957_0004.Tested ledger0957 ranks0957 :=
  by decide +kernel

private def state0957_0005 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,8)],[0,1,2,3,5,6,7],201326592⟩

private theorem verified0957_0005 : state0957_0005.Tested ledger0957 ranks0957 :=
  by decide +kernel

private def state0957_0006 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,5)],[0,1,2,3,5,6,7],203292672⟩

private theorem verified0957_0006 : state0957_0006.Tested ledger0957 ranks0957 :=
  by decide +kernel

private def state0957_0007 : PriceSearch.SearchPosition := ledger0957.rootPosition

private def saved0957_0007 : PriceSearch.Saved ledger0957 ranks0957 :=
  PriceSearch.Saved.insert state0957_0003 verified0957_0003 (
    PriceSearch.Saved.insert state0957_0004 verified0957_0004 (
    PriceSearch.Saved.insert state0957_0005 verified0957_0005 (
    PriceSearch.Saved.insert state0957_0006 verified0957_0006 (
    PriceSearch.Saved.empty ledger0957 ranks0957))))

private theorem verified0957_0007 : state0957_0007.Tested ledger0957 ranks0957 :=
  saved0957_0007.completes state0957_0007 (by decide +kernel)

theorem covered0957 : ledger0957.Certificate :=
  ledger0957.certificate_search ranks0957 checkedHeader0957 verified0957_0007

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0965 : ledger0965.sortedSlot ranks0965 0=true :=
  by decide +kernel

private theorem ordered_1_0965 : ledger0965.sortedSlot ranks0965 1=true :=
  by decide +kernel

private theorem ordered_2_0965 : ledger0965.sortedSlot ranks0965 2=true :=
  by decide +kernel

private theorem ordered_3_0965 : ledger0965.sortedSlot ranks0965 3=true :=
  by decide +kernel

private theorem ordered_4_0965 : ledger0965.sortedSlot ranks0965 4=true :=
  by decide +kernel

private theorem ordered_5_0965 : ledger0965.sortedSlot ranks0965 5=true :=
  by decide +kernel

private theorem ordered_6_0965 : ledger0965.sortedSlot ranks0965 6=true :=
  by decide +kernel

private theorem ordered_7_0965 : ledger0965.sortedSlot ranks0965 7=true :=
  by decide +kernel

private theorem names_0_0965 : ledger0965.coveredSlot ranks0965 0=true :=
  by decide +kernel

private theorem names_1_0965 : ledger0965.coveredSlot ranks0965 1=true :=
  by decide +kernel

private theorem names_2_0965 : ledger0965.coveredSlot ranks0965 2=true :=
  by decide +kernel

private theorem names_3_0965 : ledger0965.coveredSlot ranks0965 3=true :=
  by decide +kernel

private theorem names_4_0965 : ledger0965.coveredSlot ranks0965 4=true :=
  by decide +kernel

private theorem names_5_0965 : ledger0965.coveredSlot ranks0965 5=true :=
  by decide +kernel

private theorem names_6_0965 : ledger0965.coveredSlot ranks0965 6=true :=
  by decide +kernel

private theorem names_7_0965 : ledger0965.coveredSlot ranks0965 7=true :=
  by decide +kernel

private theorem checkedSlots0965 : ledger0965.slotChecks ranks0965=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0965.sortedSlot ranks0965 u && ledger0965.coveredSlot ranks0965 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0965,names_0_0965⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0965,names_1_0965⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0965,names_2_0965⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0965,names_3_0965⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0965,names_4_0965⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0965,names_5_0965⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0965,names_6_0965⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0965,names_7_0965⟩)

private theorem pair0_1_0965 : ledger0965.rawTestPair ranks0965 0 1=true :=
  by decide +kernel

private theorem pair0_2_0965 : ledger0965.rawTestPair ranks0965 0 2=true :=
  by decide +kernel

private theorem pair0_3_0965 : ledger0965.rawTestPair ranks0965 0 3=true :=
  by decide +kernel

private theorem pair0_4_0965 : ledger0965.rawTestPair ranks0965 0 4=true :=
  by decide +kernel

private theorem pair0_5_0965 : ledger0965.rawTestPair ranks0965 0 5=true :=
  by decide +kernel

private theorem pair0_6_0965 : ledger0965.rawTestPair ranks0965 0 6=true :=
  by decide +kernel

private theorem pair0_7_0965 : ledger0965.rawTestPair ranks0965 0 7=true :=
  by decide +kernel

private theorem pairs0_0965 : (List.finRange 8).all (ledger0965.rawTestPair ranks0965 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0965.rawTestPair ranks0965 0)
    (by decide +kernel) pair0_1_0965 pair0_2_0965 pair0_3_0965 pair0_4_0965 pair0_5_0965 pair0_6_0965 pair0_7_0965

private theorem pairs1_0965 : (List.finRange 8).all (ledger0965.rawTestPair ranks0965 1)=true :=
  by decide +kernel

private theorem pairs2_0965 : (List.finRange 8).all (ledger0965.rawTestPair ranks0965 2)=true :=
  by decide +kernel

private theorem pairs3_0965 : (List.finRange 8).all (ledger0965.rawTestPair ranks0965 3)=true :=
  by decide +kernel

private theorem pairs4_0965 : (List.finRange 8).all (ledger0965.rawTestPair ranks0965 4)=true :=
  by decide +kernel

private theorem pairs5_0965 : (List.finRange 8).all (ledger0965.rawTestPair ranks0965 5)=true :=
  by decide +kernel

private theorem pairs6_0965 : (List.finRange 8).all (ledger0965.rawTestPair ranks0965 6)=true :=
  by decide +kernel

private theorem pairs7_0965 : (List.finRange 8).all (ledger0965.rawTestPair ranks0965 7)=true :=
  by decide +kernel

private theorem tail_0_0965 : ledger0965.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0965 : ledger0965.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0965 : ledger0965.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0965 : ledger0965.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0965 : ledger0965.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0965 : ledger0965.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0965 : ledger0965.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0965 : ledger0965.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0965 : ledger0965.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0965 : ledger0965.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0965 : ledger0965.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0965 : ledger0965.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0965 : ledger0965.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0965 : ledger0965.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0965 : ledger0965.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0965 : ledger0965.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0965 : ledger0965.searchHeader ranks0965=true :=
  ledger0965.header_of_parts ranks0965 checkedSlots0965
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0965.rawTestPair ranks0965 u)) pairs0_0965 pairs1_0965 pairs2_0965 pairs3_0965 pairs4_0965 pairs5_0965 pairs6_0965 pairs7_0965)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0965.tailWindow) tail_0_0965 tail_1_0965 tail_2_0965 tail_3_0965 tail_4_0965 tail_5_0965 tail_6_0965 tail_7_0965 tail_8_0965 tail_9_0965 tail_10_0965 tail_11_0965 tail_12_0965 tail_13_0965 tail_14_0965 tail_15_0965)

private def state0965_0000 : PriceSearch.SearchPosition := ⟨2,9,[(2,1,2),(3,0,1),(5,0,4),(7,0,3),(4,1,3),(1,0,2)],[0,6],1347158016⟩

private theorem verified0965_0000 : state0965_0000.Tested ledger0965 ranks0965 :=
  by decide +kernel

private def state0965_0001 : PriceSearch.SearchPosition := ⟨4,9,[(2,1,2),(3,0,1),(5,0,4),(7,0,3)],[0,1,4,6],909115392⟩

private def saved0965_0001 : PriceSearch.Saved ledger0965 ranks0965 :=
  PriceSearch.Saved.insert state0965_0000 verified0965_0000 (
    PriceSearch.Saved.empty ledger0965 ranks0965)

private theorem verified0965_0001 : state0965_0001.Tested ledger0965 ranks0965 :=
  saved0965_0001.completes state0965_0001 (by decide +kernel)

private def state0965_0002 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,2),(3,0,1),(5,0,4)],[0,1,4,6,7],700710912⟩

private def saved0965_0002 : PriceSearch.Saved ledger0965 ranks0965 :=
  PriceSearch.Saved.insert state0965_0001 verified0965_0001 (
    PriceSearch.Saved.empty ledger0965 ranks0965)

private theorem verified0965_0002 : state0965_0002.Tested ledger0965 ranks0965 :=
  saved0965_0002.completes state0965_0002 (by decide +kernel)

private def state0965_0003 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(3,0,1),(5,0,9)],[0,1,4,6,7],642711552⟩

private theorem verified0965_0003 : state0965_0003.Tested ledger0965 ranks0965 :=
  by decide +kernel

private def state0965_0004 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,2),(3,0,1),(5,0,8)],[0,1,4,6,7],642514944⟩

private theorem verified0965_0004 : state0965_0004.Tested ledger0965 ranks0965 :=
  by decide +kernel

private def state0965_0005 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(3,0,1)],[0,1,4,5,6,7],472645632⟩

private def saved0965_0005 : PriceSearch.Saved ledger0965 ranks0965 :=
  PriceSearch.Saved.insert state0965_0002 verified0965_0002 (
    PriceSearch.Saved.insert state0965_0003 verified0965_0003 (
    PriceSearch.Saved.insert state0965_0004 verified0965_0004 (
    PriceSearch.Saved.empty ledger0965 ranks0965)))

private theorem verified0965_0005 : state0965_0005.Tested ledger0965 ranks0965 :=
  saved0965_0005.completes state0965_0005 (by decide +kernel)

private def state0965_0006 : PriceSearch.SearchPosition := ⟨7,10,[(2,1,9)],[0,1,3,4,5,6,7],205258752⟩

private theorem verified0965_0006 : state0965_0006.Tested ledger0965 ranks0965 :=
  by decide +kernel

private def state0965_0007 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,2)],[0,1,3,4,5,6,7],236716032⟩

private def saved0965_0007 : PriceSearch.Saved ledger0965 ranks0965 :=
  PriceSearch.Saved.insert state0965_0005 verified0965_0005 (
    PriceSearch.Saved.empty ledger0965 ranks0965)

private theorem verified0965_0007 : state0965_0007.Tested ledger0965 ranks0965 :=
  saved0965_0007.completes state0965_0007 (by decide +kernel)

private def state0965_0008 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,4)],[0,1,3,4,5,6,7],209190912⟩

private theorem verified0965_0008 : state0965_0008.Tested ledger0965 ranks0965 :=
  by decide +kernel

private def state0965_0009 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,3)],[0,1,3,4,5,6,7],209190912⟩

private theorem verified0965_0009 : state0965_0009.Tested ledger0965 ranks0965 :=
  by decide +kernel

private def state0965_0010 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,5)],[0,1,3,4,5,6,7],209190912⟩

private theorem verified0965_0010 : state0965_0010.Tested ledger0965 ranks0965 :=
  by decide +kernel

private def state0965_0011 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,8)],[0,1,3,4,5,6,7],201326592⟩

private theorem verified0965_0011 : state0965_0011.Tested ledger0965 ranks0965 :=
  by decide +kernel

private def state0965_0012 : PriceSearch.SearchPosition := ledger0965.rootPosition

private def saved0965_0012 : PriceSearch.Saved ledger0965 ranks0965 :=
  PriceSearch.Saved.insert state0965_0006 verified0965_0006 (
    PriceSearch.Saved.insert state0965_0007 verified0965_0007 (
    PriceSearch.Saved.insert state0965_0008 verified0965_0008 (
    PriceSearch.Saved.insert state0965_0009 verified0965_0009 (
    PriceSearch.Saved.insert state0965_0010 verified0965_0010 (
    PriceSearch.Saved.insert state0965_0011 verified0965_0011 (
    PriceSearch.Saved.empty ledger0965 ranks0965))))))

private theorem verified0965_0012 : state0965_0012.Tested ledger0965 ranks0965 :=
  saved0965_0012.completes state0965_0012 (by decide +kernel)

theorem covered0965 : ledger0965.Certificate :=
  ledger0965.certificate_search ranks0965 checkedHeader0965 verified0965_0012

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0956 : ledger0956.sortedSlot ranks0956 0=true :=
  by decide +kernel

private theorem ordered_1_0956 : ledger0956.sortedSlot ranks0956 1=true :=
  by decide +kernel

private theorem ordered_2_0956 : ledger0956.sortedSlot ranks0956 2=true :=
  by decide +kernel

private theorem ordered_3_0956 : ledger0956.sortedSlot ranks0956 3=true :=
  by decide +kernel

private theorem ordered_4_0956 : ledger0956.sortedSlot ranks0956 4=true :=
  by decide +kernel

private theorem ordered_5_0956 : ledger0956.sortedSlot ranks0956 5=true :=
  by decide +kernel

private theorem ordered_6_0956 : ledger0956.sortedSlot ranks0956 6=true :=
  by decide +kernel

private theorem ordered_7_0956 : ledger0956.sortedSlot ranks0956 7=true :=
  by decide +kernel

private theorem names_0_0956 : ledger0956.coveredSlot ranks0956 0=true :=
  by decide +kernel

private theorem names_1_0956 : ledger0956.coveredSlot ranks0956 1=true :=
  by decide +kernel

private theorem names_2_0956 : ledger0956.coveredSlot ranks0956 2=true :=
  by decide +kernel

private theorem names_3_0956 : ledger0956.coveredSlot ranks0956 3=true :=
  by decide +kernel

private theorem names_4_0956 : ledger0956.coveredSlot ranks0956 4=true :=
  by decide +kernel

private theorem names_5_0956 : ledger0956.coveredSlot ranks0956 5=true :=
  by decide +kernel

private theorem names_6_0956 : ledger0956.coveredSlot ranks0956 6=true :=
  by decide +kernel

private theorem names_7_0956 : ledger0956.coveredSlot ranks0956 7=true :=
  by decide +kernel

private theorem checkedSlots0956 : ledger0956.slotChecks ranks0956=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0956.sortedSlot ranks0956 u && ledger0956.coveredSlot ranks0956 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0956,names_0_0956⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0956,names_1_0956⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0956,names_2_0956⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0956,names_3_0956⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0956,names_4_0956⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0956,names_5_0956⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0956,names_6_0956⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0956,names_7_0956⟩)

private theorem pair0_2_0956 : ledger0956.rawTestPair ranks0956 0 2=true :=
  by decide +kernel

private theorem pair0_3_0956 : ledger0956.rawTestPair ranks0956 0 3=true :=
  by decide +kernel

private theorem pair0_4_0956 : ledger0956.rawTestPair ranks0956 0 4=true :=
  by decide +kernel

private theorem pair0_5_0956 : ledger0956.rawTestPair ranks0956 0 5=true :=
  by decide +kernel

private theorem pair0_6_0956 : ledger0956.rawTestPair ranks0956 0 6=true :=
  by decide +kernel

private theorem pair0_7_0956 : ledger0956.rawTestPair ranks0956 0 7=true :=
  by decide +kernel

private theorem pairs0_0956 : (List.finRange 8).all (ledger0956.rawTestPair ranks0956 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0956.rawTestPair ranks0956 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0956 pair0_3_0956 pair0_4_0956 pair0_5_0956 pair0_6_0956 pair0_7_0956

private theorem pairs1_0956 : (List.finRange 8).all (ledger0956.rawTestPair ranks0956 1)=true :=
  by decide +kernel

private theorem pairs2_0956 : (List.finRange 8).all (ledger0956.rawTestPair ranks0956 2)=true :=
  by decide +kernel

private theorem pairs3_0956 : (List.finRange 8).all (ledger0956.rawTestPair ranks0956 3)=true :=
  by decide +kernel

private theorem pairs4_0956 : (List.finRange 8).all (ledger0956.rawTestPair ranks0956 4)=true :=
  by decide +kernel

private theorem pairs5_0956 : (List.finRange 8).all (ledger0956.rawTestPair ranks0956 5)=true :=
  by decide +kernel

private theorem pairs6_0956 : (List.finRange 8).all (ledger0956.rawTestPair ranks0956 6)=true :=
  by decide +kernel

private theorem pairs7_0956 : (List.finRange 8).all (ledger0956.rawTestPair ranks0956 7)=true :=
  by decide +kernel

private theorem tail_0_0956 : ledger0956.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0956 : ledger0956.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0956 : ledger0956.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0956 : ledger0956.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0956 : ledger0956.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0956 : ledger0956.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0956 : ledger0956.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0956 : ledger0956.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0956 : ledger0956.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0956 : ledger0956.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0956 : ledger0956.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0956 : ledger0956.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0956 : ledger0956.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0956 : ledger0956.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0956 : ledger0956.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0956 : ledger0956.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0956 : ledger0956.searchHeader ranks0956=true :=
  ledger0956.header_of_parts ranks0956 checkedSlots0956
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0956.rawTestPair ranks0956 u)) pairs0_0956 pairs1_0956 pairs2_0956 pairs3_0956 pairs4_0956 pairs5_0956 pairs6_0956 pairs7_0956)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0956.tailWindow) tail_0_0956 tail_1_0956 tail_2_0956 tail_3_0956 tail_4_0956 tail_5_0956 tail_6_0956 tail_7_0956 tail_8_0956 tail_9_0956 tail_10_0956 tail_11_0956 tail_12_0956 tail_13_0956 tail_14_0956 tail_15_0956)

private def state0956_0000 : PriceSearch.SearchPosition := ⟨1,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2),(2,1,2)],[0],1577582592⟩

private theorem verified0956_0000 : state0956_0000.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0001 : PriceSearch.SearchPosition := ⟨2,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2)],[0,2],1400635392⟩

private def saved0956_0001 : PriceSearch.Saved ledger0956 ranks0956 :=
  PriceSearch.Saved.insert state0956_0000 verified0956_0000 (
    PriceSearch.Saved.empty ledger0956 ranks0956)

private theorem verified0956_0001 : state0956_0001.Tested ledger0956 ranks0956 :=
  saved0956_0001.completes state0956_0001 (by decide +kernel)

private def state0956_0002 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,8)],[0,2],1369178112⟩

private theorem verified0956_0002 : state0956_0002.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0003 : PriceSearch.SearchPosition := ⟨2,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,6)],[0,2],1365245952⟩

private theorem verified0956_0003 : state0956_0003.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0004 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3)],[0,1,2],1215823872⟩

private def saved0956_0004 : PriceSearch.Saved ledger0956 ranks0956 :=
  PriceSearch.Saved.insert state0956_0001 verified0956_0001 (
    PriceSearch.Saved.insert state0956_0002 verified0956_0002 (
    PriceSearch.Saved.insert state0956_0003 verified0956_0003 (
    PriceSearch.Saved.empty ledger0956 ranks0956)))

private theorem verified0956_0004 : state0956_0004.Tested ledger0956 ranks0956 :=
  saved0956_0004.completes state0956_0004 (by decide +kernel)

private def state0956_0005 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,8)],[0,1,2],1139146752⟩

private theorem verified0956_0005 : state0956_0005.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0006 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,7)],[0,1,2],1137180672⟩

private theorem verified0956_0006 : state0956_0006.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0007 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,6)],[0,1,2],1129316352⟩

private theorem verified0956_0007 : state0956_0007.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0008 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,5)],[0,1,2],1133248512⟩

private theorem verified0956_0008 : state0956_0008.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0009 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,4)],[0,1,2],1137180672⟩

private theorem verified0956_0009 : state0956_0009.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0010 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,4)],[0,1,2,7],975962112⟩

private def saved0956_0010 : PriceSearch.Saved ledger0956 ranks0956 :=
  PriceSearch.Saved.insert state0956_0004 verified0956_0004 (
    PriceSearch.Saved.insert state0956_0005 verified0956_0005 (
    PriceSearch.Saved.insert state0956_0006 verified0956_0006 (
    PriceSearch.Saved.insert state0956_0007 verified0956_0007 (
    PriceSearch.Saved.insert state0956_0008 verified0956_0008 (
    PriceSearch.Saved.insert state0956_0009 verified0956_0009 (
    PriceSearch.Saved.empty ledger0956 ranks0956))))))

private theorem verified0956_0010 : state0956_0010.Tested ledger0956 ranks0956 :=
  saved0956_0010.completes state0956_0010 (by decide +kernel)

private def state0956_0011 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(4,1,3),(5,0,4),(6,1,8)],[0,1,2,7],902234112⟩

private theorem verified0956_0011 : state0956_0011.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0012 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,6)],[0,1,2,7],899284992⟩

private theorem verified0956_0012 : state0956_0012.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0013 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,5)],[0,1,2,7],897318912⟩

private theorem verified0956_0013 : state0956_0013.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0014 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,7)],[0,1,2,7],891420672⟩

private theorem verified0956_0014 : state0956_0014.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0015 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,3)],[0,1,2,7],897318912⟩

private theorem verified0956_0015 : state0956_0015.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0016 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,2)],[0,1,2,7],895352832⟩

private theorem verified0956_0016 : state0956_0016.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0017 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(4,1,3),(5,0,4),(6,1,0)],[0,1,2,7],867827712⟩

private theorem verified0956_0017 : state0956_0017.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0018 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(4,1,3),(5,0,8),(1,0,2)],[0,2,6,7],899284992⟩

private theorem verified0956_0018 : state0956_0018.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0019 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,4)],[0,1,2,6,7],736100352⟩

private def saved0956_0019 : PriceSearch.Saved ledger0956 ranks0956 :=
  PriceSearch.Saved.insert state0956_0010 verified0956_0010 (
    PriceSearch.Saved.insert state0956_0011 verified0956_0011 (
    PriceSearch.Saved.insert state0956_0012 verified0956_0012 (
    PriceSearch.Saved.insert state0956_0013 verified0956_0013 (
    PriceSearch.Saved.insert state0956_0014 verified0956_0014 (
    PriceSearch.Saved.insert state0956_0015 verified0956_0015 (
    PriceSearch.Saved.insert state0956_0016 verified0956_0016 (
    PriceSearch.Saved.insert state0956_0017 verified0956_0017 (
    PriceSearch.Saved.empty ledger0956 ranks0956))))))))

private theorem verified0956_0019 : state0956_0019.Tested ledger0956 ranks0956 :=
  saved0956_0019.completes state0956_0019 (by decide +kernel)

private def state0956_0020 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,6)],[0,1,2,6,7],673185792⟩

private theorem verified0956_0020 : state0956_0020.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0021 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,7)],[0,1,2,6,7],669253632⟩

private theorem verified0956_0021 : state0956_0021.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0022 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,5)],[0,1,2,6,7],673185792⟩

private theorem verified0956_0022 : state0956_0022.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0023 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,3)],[0,1,2,6,7],677117952⟩

private theorem verified0956_0023 : state0956_0023.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0024 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,2)],[0,1,2,6,7],665321472⟩

private theorem verified0956_0024 : state0956_0024.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0025 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(4,1,3),(5,0,8)],[0,1,2,6,7],681050112⟩

private def saved0956_0025 : PriceSearch.Saved ledger0956 ranks0956 :=
  PriceSearch.Saved.insert state0956_0018 verified0956_0018 (
    PriceSearch.Saved.empty ledger0956 ranks0956)

private theorem verified0956_0025 : state0956_0025.Tested ledger0956 ranks0956 :=
  saved0956_0025.completes state0956_0025 (by decide +kernel)

private def state0956_0026 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,1)],[0,1,2,6,7],665321472⟩

private theorem verified0956_0026 : state0956_0026.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0027 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,2,4)],[0,1,2,6,7],618135552⟩

private theorem verified0956_0027 : state0956_0027.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0028 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(4,1,3),(5,8,4)],[0,1,2,6,7],627965952⟩

private theorem verified0956_0028 : state0956_0028.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0029 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,4),(5,0,4)],[0,1,2,6,7],677117952⟩

private theorem verified0956_0029 : state0956_0029.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0030 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,7),(1,0,2)],[0,2,5,6,7],677117952⟩

private theorem verified0956_0030 : state0956_0030.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0031 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(4,1,8),(6,1,4),(1,0,2)],[0,2,5,7],907149312⟩

private theorem verified0956_0031 : state0956_0031.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0032 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(4,1,8),(6,1,4)],[0,1,2,5,7],683016192⟩

private def saved0956_0032 : PriceSearch.Saved ledger0956 ranks0956 :=
  PriceSearch.Saved.insert state0956_0031 verified0956_0031 (
    PriceSearch.Saved.empty ledger0956 ranks0956)

private theorem verified0956_0032 : state0956_0032.Tested ledger0956 ranks0956 :=
  saved0956_0032.completes state0956_0032 (by decide +kernel)

private def state0956_0033 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,8),(6,1,9)],[0,1,2,5,7],629932032⟩

private theorem verified0956_0033 : state0956_0033.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0034 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,5),(5,0,4)],[0,1,2,6,7],677117952⟩

private theorem verified0956_0034 : state0956_0034.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0035 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,6),(5,0,4)],[0,1,2,6,7],669253632⟩

private theorem verified0956_0035 : state0956_0035.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0036 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,3)],[0,1,2,5,6,7],504102912⟩

private def saved0956_0036 : PriceSearch.Saved ledger0956 ranks0956 :=
  PriceSearch.Saved.insert state0956_0019 verified0956_0019 (
    PriceSearch.Saved.insert state0956_0020 verified0956_0020 (
    PriceSearch.Saved.insert state0956_0021 verified0956_0021 (
    PriceSearch.Saved.insert state0956_0022 verified0956_0022 (
    PriceSearch.Saved.insert state0956_0023 verified0956_0023 (
    PriceSearch.Saved.insert state0956_0024 verified0956_0024 (
    PriceSearch.Saved.insert state0956_0025 verified0956_0025 (
    PriceSearch.Saved.insert state0956_0026 verified0956_0026 (
    PriceSearch.Saved.insert state0956_0027 verified0956_0027 (
    PriceSearch.Saved.insert state0956_0028 verified0956_0028 (
    PriceSearch.Saved.empty ledger0956 ranks0956))))))))))

private theorem verified0956_0036 : state0956_0036.Tested ledger0956 ranks0956 :=
  saved0956_0036.completes state0956_0036 (by decide +kernel)

private def state0956_0037 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,1,8)],[0,1,2,5,6,7],454950912⟩

private def saved0956_0037 : PriceSearch.Saved ledger0956 ranks0956 :=
  PriceSearch.Saved.insert state0956_0032 verified0956_0032 (
    PriceSearch.Saved.insert state0956_0033 verified0956_0033 (
    PriceSearch.Saved.empty ledger0956 ranks0956))

private theorem verified0956_0037 : state0956_0037.Tested ledger0956 ranks0956 :=
  saved0956_0037.completes state0956_0037 (by decide +kernel)

private def state0956_0038 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,0)],[0,1,2,5,6,7],433324032⟩

private theorem verified0956_0038 : state0956_0038.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0039 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,2)],[0,1,2,5,6,7],456916992⟩

private theorem verified0956_0039 : state0956_0039.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0040 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,7)],[0,1,2,5,6,7],452984832⟩

private def saved0956_0040 : PriceSearch.Saved ledger0956 ranks0956 :=
  PriceSearch.Saved.insert state0956_0030 verified0956_0030 (
    PriceSearch.Saved.empty ledger0956 ranks0956)

private theorem verified0956_0040 : state0956_0040.Tested ledger0956 ranks0956 :=
  saved0956_0040.completes state0956_0040 (by decide +kernel)

private def state0956_0041 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,4)],[0,1,2,5,6,7],456916992⟩

private def saved0956_0041 : PriceSearch.Saved ledger0956 ranks0956 :=
  PriceSearch.Saved.insert state0956_0029 verified0956_0029 (
    PriceSearch.Saved.empty ledger0956 ranks0956)

private theorem verified0956_0041 : state0956_0041.Tested ledger0956 ranks0956 :=
  saved0956_0041.completes state0956_0041 (by decide +kernel)

private def state0956_0042 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,5)],[0,1,2,5,6,7],445120512⟩

private def saved0956_0042 : PriceSearch.Saved ledger0956 ranks0956 :=
  PriceSearch.Saved.insert state0956_0034 verified0956_0034 (
    PriceSearch.Saved.empty ledger0956 ranks0956)

private theorem verified0956_0042 : state0956_0042.Tested ledger0956 ranks0956 :=
  saved0956_0042.completes state0956_0042 (by decide +kernel)

private def state0956_0043 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,6)],[0,1,2,5,6,7],441188352⟩

private def saved0956_0043 : PriceSearch.Saved ledger0956 ranks0956 :=
  PriceSearch.Saved.insert state0956_0035 verified0956_0035 (
    PriceSearch.Saved.empty ledger0956 ranks0956)

private theorem verified0956_0043 : state0956_0043.Tested ledger0956 ranks0956 :=
  saved0956_0043.completes state0956_0043 (by decide +kernel)

private def state0956_0044 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,8,3)],[0,1,2,5,6,7],397934592⟩

private theorem verified0956_0044 : state0956_0044.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0045 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,4,3)],[0,1,2,5,6,7],386138112⟩

private theorem verified0956_0045 : state0956_0045.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0046 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,2,3)],[0,1,2,5,6,7],390070272⟩

private theorem verified0956_0046 : state0956_0046.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0047 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,6,3)],[0,1,2,5,6,7],397934592⟩

private theorem verified0956_0047 : state0956_0047.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0048 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,5,3)],[0,1,2,5,6,7],386138112⟩

private theorem verified0956_0048 : state0956_0048.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0049 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,1)],[0,1,2,4,5,6,7],272105472⟩

private def saved0956_0049 : PriceSearch.Saved ledger0956 ranks0956 :=
  PriceSearch.Saved.insert state0956_0036 verified0956_0036 (
    PriceSearch.Saved.insert state0956_0037 verified0956_0037 (
    PriceSearch.Saved.insert state0956_0038 verified0956_0038 (
    PriceSearch.Saved.insert state0956_0039 verified0956_0039 (
    PriceSearch.Saved.insert state0956_0040 verified0956_0040 (
    PriceSearch.Saved.insert state0956_0041 verified0956_0041 (
    PriceSearch.Saved.insert state0956_0042 verified0956_0042 (
    PriceSearch.Saved.insert state0956_0043 verified0956_0043 (
    PriceSearch.Saved.insert state0956_0044 verified0956_0044 (
    PriceSearch.Saved.insert state0956_0045 verified0956_0045 (
    PriceSearch.Saved.insert state0956_0046 verified0956_0046 (
    PriceSearch.Saved.insert state0956_0047 verified0956_0047 (
    PriceSearch.Saved.insert state0956_0048 verified0956_0048 (
    PriceSearch.Saved.empty ledger0956 ranks0956)))))))))))))

private theorem verified0956_0049 : state0956_0049.Tested ledger0956 ranks0956 :=
  saved0956_0049.completes state0956_0049 (by decide +kernel)

private def state0956_0050 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,8)],[0,1,2,4,5,6,7],193462272⟩

private theorem verified0956_0050 : state0956_0050.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0051 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,2)],[0,1,2,4,5,6,7],205258752⟩

private theorem verified0956_0051 : state0956_0051.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0052 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,4)],[0,1,2,4,5,6,7],197394432⟩

private theorem verified0956_0052 : state0956_0052.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0053 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,6)],[0,1,2,4,5,6,7],185597952⟩

private theorem verified0956_0053 : state0956_0053.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0054 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,5)],[0,1,2,4,5,6,7],189530112⟩

private theorem verified0956_0054 : state0956_0054.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0055 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,7)],[0,1,2,4,5,6,7],185597952⟩

private theorem verified0956_0055 : state0956_0055.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0056 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,3)],[0,1,2,4,5,6,7],197394432⟩

private theorem verified0956_0056 : state0956_0056.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0057 : PriceSearch.SearchPosition := ⟨7,8,[(3,3,1)],[0,1,2,4,5,6,7],162004992⟩

private theorem verified0956_0057 : state0956_0057.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0058 : PriceSearch.SearchPosition := ⟨7,9,[(3,8,1)],[0,1,2,4,5,6,7],162004992⟩

private theorem verified0956_0058 : state0956_0058.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0059 : PriceSearch.SearchPosition := ⟨7,8,[(3,5,1)],[0,1,2,4,5,6,7],146276352⟩

private theorem verified0956_0059 : state0956_0059.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0060 : PriceSearch.SearchPosition := ⟨7,8,[(3,2,1)],[0,1,2,4,5,6,7],162004992⟩

private theorem verified0956_0060 : state0956_0060.Tested ledger0956 ranks0956 :=
  by decide +kernel

private def state0956_0061 : PriceSearch.SearchPosition := ledger0956.rootPosition

private def saved0956_0061 : PriceSearch.Saved ledger0956 ranks0956 :=
  PriceSearch.Saved.insert state0956_0049 verified0956_0049 (
    PriceSearch.Saved.insert state0956_0050 verified0956_0050 (
    PriceSearch.Saved.insert state0956_0051 verified0956_0051 (
    PriceSearch.Saved.insert state0956_0052 verified0956_0052 (
    PriceSearch.Saved.insert state0956_0053 verified0956_0053 (
    PriceSearch.Saved.insert state0956_0054 verified0956_0054 (
    PriceSearch.Saved.insert state0956_0055 verified0956_0055 (
    PriceSearch.Saved.insert state0956_0056 verified0956_0056 (
    PriceSearch.Saved.insert state0956_0057 verified0956_0057 (
    PriceSearch.Saved.insert state0956_0058 verified0956_0058 (
    PriceSearch.Saved.insert state0956_0059 verified0956_0059 (
    PriceSearch.Saved.insert state0956_0060 verified0956_0060 (
    PriceSearch.Saved.empty ledger0956 ranks0956))))))))))))

private theorem verified0956_0061 : state0956_0061.Tested ledger0956 ranks0956 :=
  saved0956_0061.completes state0956_0061 (by decide +kernel)

theorem covered0956 : ledger0956.Certificate :=
  ledger0956.certificate_search ranks0956 checkedHeader0956 verified0956_0061

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0968 : ledger0968.sortedSlot ranks0968 0=true :=
  by decide +kernel

private theorem ordered_1_0968 : ledger0968.sortedSlot ranks0968 1=true :=
  by decide +kernel

private theorem ordered_2_0968 : ledger0968.sortedSlot ranks0968 2=true :=
  by decide +kernel

private theorem ordered_3_0968 : ledger0968.sortedSlot ranks0968 3=true :=
  by decide +kernel

private theorem ordered_4_0968 : ledger0968.sortedSlot ranks0968 4=true :=
  by decide +kernel

private theorem ordered_5_0968 : ledger0968.sortedSlot ranks0968 5=true :=
  by decide +kernel

private theorem ordered_6_0968 : ledger0968.sortedSlot ranks0968 6=true :=
  by decide +kernel

private theorem ordered_7_0968 : ledger0968.sortedSlot ranks0968 7=true :=
  by decide +kernel

private theorem names_0_0968 : ledger0968.coveredSlot ranks0968 0=true :=
  by decide +kernel

private theorem names_1_0968 : ledger0968.coveredSlot ranks0968 1=true :=
  by decide +kernel

private theorem names_2_0968 : ledger0968.coveredSlot ranks0968 2=true :=
  by decide +kernel

private theorem names_3_0968 : ledger0968.coveredSlot ranks0968 3=true :=
  by decide +kernel

private theorem names_4_0968 : ledger0968.coveredSlot ranks0968 4=true :=
  by decide +kernel

private theorem names_5_0968 : ledger0968.coveredSlot ranks0968 5=true :=
  by decide +kernel

private theorem names_6_0968 : ledger0968.coveredSlot ranks0968 6=true :=
  by decide +kernel

private theorem names_7_0968 : ledger0968.coveredSlot ranks0968 7=true :=
  by decide +kernel

private theorem checkedSlots0968 : ledger0968.slotChecks ranks0968=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0968.sortedSlot ranks0968 u && ledger0968.coveredSlot ranks0968 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0968,names_0_0968⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0968,names_1_0968⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0968,names_2_0968⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0968,names_3_0968⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0968,names_4_0968⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0968,names_5_0968⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0968,names_6_0968⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0968,names_7_0968⟩)

private theorem pair0_2_0968 : ledger0968.rawTestPair ranks0968 0 2=true :=
  by decide +kernel

private theorem pair0_3_0968 : ledger0968.rawTestPair ranks0968 0 3=true :=
  by decide +kernel

private theorem pairs0_0968 : (List.finRange 8).all (ledger0968.rawTestPair ranks0968 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0968.rawTestPair ranks0968 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0968 pair0_3_0968 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0968 : (List.finRange 8).all (ledger0968.rawTestPair ranks0968 1)=true :=
  by decide +kernel

private theorem pairs2_0968 : (List.finRange 8).all (ledger0968.rawTestPair ranks0968 2)=true :=
  by decide +kernel

private theorem pairs3_0968 : (List.finRange 8).all (ledger0968.rawTestPair ranks0968 3)=true :=
  by decide +kernel

private theorem pairs4_0968 : (List.finRange 8).all (ledger0968.rawTestPair ranks0968 4)=true :=
  by decide +kernel

private theorem pairs5_0968 : (List.finRange 8).all (ledger0968.rawTestPair ranks0968 5)=true :=
  by decide +kernel

private theorem pairs6_0968 : (List.finRange 8).all (ledger0968.rawTestPair ranks0968 6)=true :=
  by decide +kernel

private theorem pairs7_0968 : (List.finRange 8).all (ledger0968.rawTestPair ranks0968 7)=true :=
  by decide +kernel

private theorem tail_0_0968 : ledger0968.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0968 : ledger0968.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0968 : ledger0968.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0968 : ledger0968.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0968 : ledger0968.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0968 : ledger0968.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0968 : ledger0968.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0968 : ledger0968.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0968 : ledger0968.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0968 : ledger0968.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0968 : ledger0968.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0968 : ledger0968.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0968 : ledger0968.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0968 : ledger0968.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0968 : ledger0968.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0968 : ledger0968.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0968 : ledger0968.searchHeader ranks0968=true :=
  ledger0968.header_of_parts ranks0968 checkedSlots0968
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0968.rawTestPair ranks0968 u)) pairs0_0968 pairs1_0968 pairs2_0968 pairs3_0968 pairs4_0968 pairs5_0968 pairs6_0968 pairs7_0968)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0968.tailWindow) tail_0_0968 tail_1_0968 tail_2_0968 tail_3_0968 tail_4_0968 tail_5_0968 tail_6_0968 tail_7_0968 tail_8_0968 tail_9_0968 tail_10_0968 tail_11_0968 tail_12_0968 tail_13_0968 tail_14_0968 tail_15_0968)

private def state0968_0000 : PriceSearch.SearchPosition := ⟨2,8,[(3,0,1),(1,0,2),(5,0,4),(4,1,3),(6,1,4),(7,0,3)],[0,2],1396703232⟩

private theorem verified0968_0000 : state0968_0000.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0001 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(5,0,4),(4,1,3),(6,1,4),(7,0,8)],[0,2],1335754752⟩

private theorem verified0968_0001 : state0968_0001.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0002 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(1,0,2),(5,0,4),(4,1,3),(6,1,4)],[0,2,7],1176502272⟩

private def saved0968_0002 : PriceSearch.Saved ledger0968 ranks0968 :=
  PriceSearch.Saved.insert state0968_0000 verified0968_0000 (
    PriceSearch.Saved.insert state0968_0001 verified0968_0001 (
    PriceSearch.Saved.empty ledger0968 ranks0968))

private theorem verified0968_0002 : state0968_0002.Tested ledger0968 ranks0968 :=
  saved0968_0002.completes state0968_0002 (by decide +kernel)

private def state0968_0003 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(5,0,4),(4,1,3),(6,1,8)],[0,2,7],1108672512⟩

private theorem verified0968_0003 : state0968_0003.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0004 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(1,0,2),(5,0,4),(4,1,3),(6,1,6)],[0,2,7],1109655552⟩

private theorem verified0968_0004 : state0968_0004.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0005 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(1,0,2),(5,0,4),(4,1,3)],[0,2,6,7],940572672⟩

private def saved0968_0005 : PriceSearch.Saved ledger0968 ranks0968 :=
  PriceSearch.Saved.insert state0968_0002 verified0968_0002 (
    PriceSearch.Saved.insert state0968_0003 verified0968_0003 (
    PriceSearch.Saved.insert state0968_0004 verified0968_0004 (
    PriceSearch.Saved.empty ledger0968 ranks0968)))

private theorem verified0968_0005 : state0968_0005.Tested ledger0968 ranks0968 :=
  saved0968_0005.completes state0968_0005 (by decide +kernel)

private def state0968_0006 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(5,0,4),(4,1,8)],[0,2,6,7],901251072⟩

private theorem verified0968_0006 : state0968_0006.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0007 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(1,0,2),(5,0,4),(4,1,6)],[0,2,6,7],897318912⟩

private theorem verified0968_0007 : state0968_0007.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0008 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(1,0,2),(5,0,4),(4,1,7)],[0,2,6,7],901251072⟩

private theorem verified0968_0008 : state0968_0008.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0009 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(1,0,2),(5,0,4),(4,1,4)],[0,2,6,7],893386752⟩

private theorem verified0968_0009 : state0968_0009.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0010 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(1,0,2),(5,0,4),(4,1,5)],[0,2,6,7],885522432⟩

private theorem verified0968_0010 : state0968_0010.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0011 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(1,0,2),(5,0,4),(4,1,2)],[0,2,6,7],893386752⟩

private theorem verified0968_0011 : state0968_0011.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0012 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(5,0,8),(4,1,3)],[0,2,6,7],899284992⟩

private theorem verified0968_0012 : state0968_0012.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0013 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(5,0,7)],[0,2,4,6,7],673185792⟩

private theorem verified0968_0013 : state0968_0013.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0014 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(5,0,4)],[0,2,4,6,7],736100352⟩

private def saved0968_0014 : PriceSearch.Saved ledger0968 ranks0968 :=
  PriceSearch.Saved.insert state0968_0005 verified0968_0005 (
    PriceSearch.Saved.insert state0968_0006 verified0968_0006 (
    PriceSearch.Saved.insert state0968_0007 verified0968_0007 (
    PriceSearch.Saved.insert state0968_0008 verified0968_0008 (
    PriceSearch.Saved.insert state0968_0009 verified0968_0009 (
    PriceSearch.Saved.insert state0968_0010 verified0968_0010 (
    PriceSearch.Saved.insert state0968_0011 verified0968_0011 (
    PriceSearch.Saved.empty ledger0968 ranks0968)))))))

private theorem verified0968_0014 : state0968_0014.Tested ledger0968 ranks0968 :=
  saved0968_0014.completes state0968_0014 (by decide +kernel)

private def state0968_0015 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(5,0,6)],[0,2,4,6,7],677117952⟩

private theorem verified0968_0015 : state0968_0015.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0016 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(5,0,5)],[0,2,4,6,7],673185792⟩

private theorem verified0968_0016 : state0968_0016.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0017 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(5,0,3)],[0,2,4,6,7],673185792⟩

private theorem verified0968_0017 : state0968_0017.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0018 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(5,0,8)],[0,2,4,6,7],681050112⟩

private def saved0968_0018 : PriceSearch.Saved ledger0968 ranks0968 :=
  PriceSearch.Saved.insert state0968_0012 verified0968_0012 (
    PriceSearch.Saved.empty ledger0968 ranks0968)

private theorem verified0968_0018 : state0968_0018.Tested ledger0968 ranks0968 :=
  saved0968_0018.completes state0968_0018 (by decide +kernel)

private def state0968_0019 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(5,0,1)],[0,2,4,6,7],669253632⟩

private theorem verified0968_0019 : state0968_0019.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0020 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(5,0,2)],[0,2,4,6,7],673185792⟩

private theorem verified0968_0020 : state0968_0020.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0021 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(5,8,4)],[0,2,4,6,7],631898112⟩

private theorem verified0968_0021 : state0968_0021.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0022 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(5,2,4)],[0,2,4,6,7],629932032⟩

private theorem verified0968_0022 : state0968_0022.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0023 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(5,3,4)],[0,2,4,6,7],610271232⟩

private theorem verified0968_0023 : state0968_0023.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0024 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(5,6,4)],[0,2,4,6,7],629932032⟩

private theorem verified0968_0024 : state0968_0024.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0025 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(5,7,4)],[0,2,4,6,7],625999872⟩

private theorem verified0968_0025 : state0968_0025.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0026 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(5,5,4)],[0,2,4,6,7],610271232⟩

private theorem verified0968_0026 : state0968_0026.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0027 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(5,1,4)],[0,2,4,6,7],610271232⟩

private theorem verified0968_0027 : state0968_0027.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0028 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(5,2,1)],[0,2,4,6,7],563085312⟩

private theorem verified0968_0028 : state0968_0028.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0029 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(5,2,5)],[0,2,4,6,7],563085312⟩

private theorem verified0968_0029 : state0968_0029.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0030 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(5,8,5)],[0,2,4,6,7],570949632⟩

private theorem verified0968_0030 : state0968_0030.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0031 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(5,8,1)],[0,2,4,6,7],570949632⟩

private theorem verified0968_0031 : state0968_0031.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0032 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(5,2,8)],[0,2,4,6,7],563085312⟩

private theorem verified0968_0032 : state0968_0032.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0033 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,8,9)],[0,2,4,6,7],563085312⟩

private theorem verified0968_0033 : state0968_0033.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0034 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,1),(5,0,4)],[0,2,4,6,7],684982272⟩

private theorem verified0968_0034 : state0968_0034.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0035 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,3),(5,0,4)],[0,2,4,6,7],673185792⟩

private theorem verified0968_0035 : state0968_0035.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0036 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,7),(5,0,4)],[0,2,4,6,7],673185792⟩

private theorem verified0968_0036 : state0968_0036.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0037 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(5,0,4)],[0,2,4,6,7],679084032⟩

private theorem verified0968_0037 : state0968_0037.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0038 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(5,0,5)],[0,2,4,6,7],620101632⟩

private theorem verified0968_0038 : state0968_0038.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0039 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(5,0,7)],[0,2,4,6,7],620101632⟩

private theorem verified0968_0039 : state0968_0039.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0040 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,6),(6,1,4)],[0,2,4,5,7],669253632⟩

private theorem verified0968_0040 : state0968_0040.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0041 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],504102912⟩

private def saved0968_0041 : PriceSearch.Saved ledger0968 ranks0968 :=
  PriceSearch.Saved.insert state0968_0013 verified0968_0013 (
    PriceSearch.Saved.insert state0968_0014 verified0968_0014 (
    PriceSearch.Saved.insert state0968_0015 verified0968_0015 (
    PriceSearch.Saved.insert state0968_0016 verified0968_0016 (
    PriceSearch.Saved.insert state0968_0017 verified0968_0017 (
    PriceSearch.Saved.insert state0968_0018 verified0968_0018 (
    PriceSearch.Saved.insert state0968_0019 verified0968_0019 (
    PriceSearch.Saved.insert state0968_0020 verified0968_0020 (
    PriceSearch.Saved.insert state0968_0021 verified0968_0021 (
    PriceSearch.Saved.insert state0968_0022 verified0968_0022 (
    PriceSearch.Saved.insert state0968_0023 verified0968_0023 (
    PriceSearch.Saved.insert state0968_0024 verified0968_0024 (
    PriceSearch.Saved.insert state0968_0025 verified0968_0025 (
    PriceSearch.Saved.insert state0968_0026 verified0968_0026 (
    PriceSearch.Saved.insert state0968_0027 verified0968_0027 (
    PriceSearch.Saved.insert state0968_0028 verified0968_0028 (
    PriceSearch.Saved.insert state0968_0029 verified0968_0029 (
    PriceSearch.Saved.insert state0968_0030 verified0968_0030 (
    PriceSearch.Saved.insert state0968_0031 verified0968_0031 (
    PriceSearch.Saved.insert state0968_0032 verified0968_0032 (
    PriceSearch.Saved.insert state0968_0033 verified0968_0033 (
    PriceSearch.Saved.empty ledger0968 ranks0968)))))))))))))))))))))

private theorem verified0968_0041 : state0968_0041.Tested ledger0968 ranks0968 :=
  saved0968_0041.completes state0968_0041 (by decide +kernel)

private def state0968_0042 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],452984832⟩

private def saved0968_0042 : PriceSearch.Saved ledger0968 ranks0968 :=
  PriceSearch.Saved.insert state0968_0037 verified0968_0037 (
    PriceSearch.Saved.insert state0968_0038 verified0968_0038 (
    PriceSearch.Saved.insert state0968_0039 verified0968_0039 (
    PriceSearch.Saved.empty ledger0968 ranks0968)))

private theorem verified0968_0042 : state0968_0042.Tested ledger0968 ranks0968 :=
  saved0968_0042.completes state0968_0042 (by decide +kernel)

private def state0968_0043 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],452984832⟩

private def saved0968_0043 : PriceSearch.Saved ledger0968 ranks0968 :=
  PriceSearch.Saved.insert state0968_0035 verified0968_0035 (
    PriceSearch.Saved.empty ledger0968 ranks0968)

private theorem verified0968_0043 : state0968_0043.Tested ledger0968 ranks0968 :=
  saved0968_0043.completes state0968_0043 (by decide +kernel)

private def state0968_0044 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],437256192⟩

private theorem verified0968_0044 : state0968_0044.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0045 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],452984832⟩

private def saved0968_0045 : PriceSearch.Saved ledger0968 ranks0968 :=
  PriceSearch.Saved.insert state0968_0034 verified0968_0034 (
    PriceSearch.Saved.empty ledger0968 ranks0968)

private theorem verified0968_0045 : state0968_0045.Tested ledger0968 ranks0968 :=
  saved0968_0045.completes state0968_0045 (by decide +kernel)

private def state0968_0046 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],449052672⟩

private def saved0968_0046 : PriceSearch.Saved ledger0968 ranks0968 :=
  PriceSearch.Saved.insert state0968_0036 verified0968_0036 (
    PriceSearch.Saved.empty ledger0968 ranks0968)

private theorem verified0968_0046 : state0968_0046.Tested ledger0968 ranks0968 :=
  saved0968_0046.completes state0968_0046 (by decide +kernel)

private def state0968_0047 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],452984832⟩

private theorem verified0968_0047 : state0968_0047.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0048 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],441188352⟩

private def saved0968_0048 : PriceSearch.Saved ledger0968 ranks0968 :=
  PriceSearch.Saved.insert state0968_0040 verified0968_0040 (
    PriceSearch.Saved.empty ledger0968 ranks0968)

private theorem verified0968_0048 : state0968_0048.Tested ledger0968 ranks0968 :=
  saved0968_0048.completes state0968_0048 (by decide +kernel)

private def state0968_0049 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,2)],[0,2,4,5,6,7],394002432⟩

private theorem verified0968_0049 : state0968_0049.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0050 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,3,2)],[0,2,4,5,6,7],390070272⟩

private theorem verified0968_0050 : state0968_0050.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0051 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,6,2)],[0,2,4,5,6,7],397934592⟩

private theorem verified0968_0051 : state0968_0051.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0052 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,4,2)],[0,2,4,5,6,7],394002432⟩

private theorem verified0968_0052 : state0968_0052.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0053 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,1)],[0,1,2,4,5,6,7],272105472⟩

private def saved0968_0053 : PriceSearch.Saved ledger0968 ranks0968 :=
  PriceSearch.Saved.insert state0968_0041 verified0968_0041 (
    PriceSearch.Saved.insert state0968_0042 verified0968_0042 (
    PriceSearch.Saved.insert state0968_0043 verified0968_0043 (
    PriceSearch.Saved.insert state0968_0044 verified0968_0044 (
    PriceSearch.Saved.insert state0968_0045 verified0968_0045 (
    PriceSearch.Saved.insert state0968_0046 verified0968_0046 (
    PriceSearch.Saved.insert state0968_0047 verified0968_0047 (
    PriceSearch.Saved.insert state0968_0048 verified0968_0048 (
    PriceSearch.Saved.insert state0968_0049 verified0968_0049 (
    PriceSearch.Saved.insert state0968_0050 verified0968_0050 (
    PriceSearch.Saved.insert state0968_0051 verified0968_0051 (
    PriceSearch.Saved.insert state0968_0052 verified0968_0052 (
    PriceSearch.Saved.empty ledger0968 ranks0968))))))))))))

private theorem verified0968_0053 : state0968_0053.Tested ledger0968 ranks0968 :=
  saved0968_0053.completes state0968_0053 (by decide +kernel)

private def state0968_0054 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,8)],[0,1,2,4,5,6,7],193462272⟩

private theorem verified0968_0054 : state0968_0054.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0055 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,2)],[0,1,2,4,5,6,7],205258752⟩

private theorem verified0968_0055 : state0968_0055.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0056 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,3)],[0,1,2,4,5,6,7],197394432⟩

private theorem verified0968_0056 : state0968_0056.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0057 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,6)],[0,1,2,4,5,6,7],193462272⟩

private theorem verified0968_0057 : state0968_0057.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0058 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,4)],[0,1,2,4,5,6,7],197394432⟩

private theorem verified0968_0058 : state0968_0058.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0059 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,5)],[0,1,2,4,5,6,7],181665792⟩

private theorem verified0968_0059 : state0968_0059.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0060 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,7)],[0,1,2,4,5,6,7],177733632⟩

private theorem verified0968_0060 : state0968_0060.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0061 : PriceSearch.SearchPosition := ⟨7,8,[(3,3,1)],[0,1,2,4,5,6,7],162004992⟩

private theorem verified0968_0061 : state0968_0061.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0062 : PriceSearch.SearchPosition := ⟨7,9,[(3,8,1)],[0,1,2,4,5,6,7],162004992⟩

private theorem verified0968_0062 : state0968_0062.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0063 : PriceSearch.SearchPosition := ⟨7,8,[(3,2,1)],[0,1,2,4,5,6,7],162004992⟩

private theorem verified0968_0063 : state0968_0063.Tested ledger0968 ranks0968 :=
  by decide +kernel

private def state0968_0064 : PriceSearch.SearchPosition := ledger0968.rootPosition

private def saved0968_0064 : PriceSearch.Saved ledger0968 ranks0968 :=
  PriceSearch.Saved.insert state0968_0053 verified0968_0053 (
    PriceSearch.Saved.insert state0968_0054 verified0968_0054 (
    PriceSearch.Saved.insert state0968_0055 verified0968_0055 (
    PriceSearch.Saved.insert state0968_0056 verified0968_0056 (
    PriceSearch.Saved.insert state0968_0057 verified0968_0057 (
    PriceSearch.Saved.insert state0968_0058 verified0968_0058 (
    PriceSearch.Saved.insert state0968_0059 verified0968_0059 (
    PriceSearch.Saved.insert state0968_0060 verified0968_0060 (
    PriceSearch.Saved.insert state0968_0061 verified0968_0061 (
    PriceSearch.Saved.insert state0968_0062 verified0968_0062 (
    PriceSearch.Saved.insert state0968_0063 verified0968_0063 (
    PriceSearch.Saved.empty ledger0968 ranks0968)))))))))))

private theorem verified0968_0064 : state0968_0064.Tested ledger0968 ranks0968 :=
  saved0968_0064.completes state0968_0064 (by decide +kernel)

theorem covered0968 : ledger0968.Certificate :=
  ledger0968.certificate_search ranks0968 checkedHeader0968 verified0968_0064

end Levine.BookPair.PriceChecks
