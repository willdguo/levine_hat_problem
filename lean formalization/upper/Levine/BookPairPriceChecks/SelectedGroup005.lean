import Levine.Quotient.CensusBoolean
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

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0027 : ledger0027.sortedSlot ranks0027 0=true :=
  by kernel_check_true

private theorem ordered_1_0027 : ledger0027.sortedSlot ranks0027 1=true :=
  by kernel_check_true

private theorem ordered_2_0027 : ledger0027.sortedSlot ranks0027 2=true :=
  by kernel_check_true

private theorem ordered_3_0027 : ledger0027.sortedSlot ranks0027 3=true :=
  by kernel_check_true

private theorem ordered_4_0027 : ledger0027.sortedSlot ranks0027 4=true :=
  by kernel_check_true

private theorem ordered_5_0027 : ledger0027.sortedSlot ranks0027 5=true :=
  by kernel_check_true

private theorem ordered_6_0027 : ledger0027.sortedSlot ranks0027 6=true :=
  by kernel_check_true

private theorem ordered_7_0027 : ledger0027.sortedSlot ranks0027 7=true :=
  by kernel_check_true

private theorem names_0_0027 : ledger0027.coveredSlot ranks0027 0=true :=
  by kernel_check_true

private theorem names_1_0027 : ledger0027.coveredSlot ranks0027 1=true :=
  by kernel_check_true

private theorem names_2_0027 : ledger0027.coveredSlot ranks0027 2=true :=
  by kernel_check_true

private theorem names_3_0027 : ledger0027.coveredSlot ranks0027 3=true :=
  by kernel_check_true

private theorem names_4_0027 : ledger0027.coveredSlot ranks0027 4=true :=
  by kernel_check_true

private theorem names_5_0027 : ledger0027.coveredSlot ranks0027 5=true :=
  by kernel_check_true

private theorem names_6_0027 : ledger0027.coveredSlot ranks0027 6=true :=
  by kernel_check_true

private theorem names_7_0027 : ledger0027.coveredSlot ranks0027 7=true :=
  by kernel_check_true

private theorem checkedSlots0027 : ledger0027.slotChecks ranks0027=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0027.sortedSlot ranks0027 u && ledger0027.coveredSlot ranks0027 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0027,names_0_0027⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0027,names_1_0027⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0027,names_2_0027⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0027,names_3_0027⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0027,names_4_0027⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0027,names_5_0027⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0027,names_6_0027⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0027,names_7_0027⟩)

private theorem pair0_1_0027 : ledger0027.rawTestPair ranks0027 0 1=true :=
  by kernel_check_true

private theorem pair0_2_0027 : ledger0027.rawTestPair ranks0027 0 2=true :=
  by kernel_check_true

private theorem pair0_3_0027 : ledger0027.rawTestPair ranks0027 0 3=true :=
  by kernel_check_true

private theorem pair0_4_0027 : ledger0027.rawTestPair ranks0027 0 4=true :=
  by kernel_check_true

private theorem pair0_5_0027 : ledger0027.rawTestPair ranks0027 0 5=true :=
  by kernel_check_true

private theorem pair0_6_0027 : ledger0027.rawTestPair ranks0027 0 6=true :=
  by kernel_check_true

private theorem pair0_7_0027 : ledger0027.rawTestPair ranks0027 0 7=true :=
  by kernel_check_true

private theorem pairs0_0027 : (List.finRange 8).all (ledger0027.rawTestPair ranks0027 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0027.rawTestPair ranks0027 0)
    (by decide +kernel) pair0_1_0027 pair0_2_0027 pair0_3_0027 pair0_4_0027 pair0_5_0027 pair0_6_0027 pair0_7_0027

private theorem pairs1_0027 : (List.finRange 8).all (ledger0027.rawTestPair ranks0027 1)=true :=
  by kernel_check_true

private theorem pairs2_0027 : (List.finRange 8).all (ledger0027.rawTestPair ranks0027 2)=true :=
  by kernel_check_true

private theorem pairs3_0027 : (List.finRange 8).all (ledger0027.rawTestPair ranks0027 3)=true :=
  by kernel_check_true

private theorem pairs4_0027 : (List.finRange 8).all (ledger0027.rawTestPair ranks0027 4)=true :=
  by kernel_check_true

private theorem pairs5_0027 : (List.finRange 8).all (ledger0027.rawTestPair ranks0027 5)=true :=
  by kernel_check_true

private theorem pairs6_0027 : (List.finRange 8).all (ledger0027.rawTestPair ranks0027 6)=true :=
  by kernel_check_true

private theorem pairs7_0027 : (List.finRange 8).all (ledger0027.rawTestPair ranks0027 7)=true :=
  by kernel_check_true

private theorem tail_0_0027 : ledger0027.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0027 : ledger0027.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0027 : ledger0027.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0027 : ledger0027.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0027 : ledger0027.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0027 : ledger0027.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0027 : ledger0027.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0027 : ledger0027.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0027 : ledger0027.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0027 : ledger0027.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0027 : ledger0027.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0027 : ledger0027.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0027 : ledger0027.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0027 : ledger0027.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0027 : ledger0027.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0027 : ledger0027.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0027 : ledger0027.searchHeader ranks0027=true :=
  ledger0027.header_of_parts ranks0027 checkedSlots0027
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0027.rawTestPair ranks0027 u)) pairs0_0027 pairs1_0027 pairs2_0027 pairs3_0027 pairs4_0027 pairs5_0027 pairs6_0027 pairs7_0027)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0027.tailWindow) tail_0_0027 tail_1_0027 tail_2_0027 tail_3_0027 tail_4_0027 tail_5_0027 tail_6_0027 tail_7_0027 tail_8_0027 tail_9_0027 tail_10_0027 tail_11_0027 tail_12_0027 tail_13_0027 tail_14_0027 tail_15_0027)

private def state0027_0000 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,3),(4,1,3),(6,1,4)],[0],1564606464⟩

private theorem verified0027_0000 : state0027_0000.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0001 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,3),(4,1,3),(6,1,10)],[0],1515454464⟩

private theorem verified0027_0001 : state0027_0001.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0002 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,3),(4,1,3)],[0,6],1368195072⟩

private def saved0027_0002 : PriceSearch.Saved ledger0027 ranks0027 :=
  PriceSearch.Saved.insert state0027_0000 verified0027_0000 (
    PriceSearch.Saved.insert state0027_0001 verified0027_0001 (
    PriceSearch.Saved.empty ledger0027 ranks0027))

private theorem verified0027_0002 : state0027_0002.Tested ledger0027 ranks0027 :=
  saved0027_0002.completes state0027_0002 (by decide +kernel)

private def state0027_0003 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,3),(4,1,10)],[0,6],1298792448⟩

private theorem verified0027_0003 : state0027_0003.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0004 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,3),(4,1,7)],[0,6],1295843328⟩

private theorem verified0027_0004 : state0027_0004.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0005 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,3),(4,1,8)],[0,6],1295843328⟩

private theorem verified0027_0005 : state0027_0005.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0006 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,3),(4,1,9)],[0,6],1293287424⟩

private theorem verified0027_0006 : state0027_0006.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0007 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,3),(4,1,5)],[0,6],1292304384⟩

private theorem verified0027_0007 : state0027_0007.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0008 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,3)],[0,4,6],1143078912⟩

private def saved0027_0008 : PriceSearch.Saved ledger0027 ranks0027 :=
  PriceSearch.Saved.insert state0027_0002 verified0027_0002 (
    PriceSearch.Saved.insert state0027_0003 verified0027_0003 (
    PriceSearch.Saved.insert state0027_0004 verified0027_0004 (
    PriceSearch.Saved.insert state0027_0005 verified0027_0005 (
    PriceSearch.Saved.insert state0027_0006 verified0027_0006 (
    PriceSearch.Saved.insert state0027_0007 verified0027_0007 (
    PriceSearch.Saved.empty ledger0027 ranks0027))))))

private theorem verified0027_0008 : state0027_0008.Tested ledger0027 ranks0027 :=
  saved0027_0008.completes state0027_0008 (by decide +kernel)

private def state0027_0009 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,10)],[0,4,6],1098645504⟩

private theorem verified0027_0009 : state0027_0009.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0010 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,7)],[0,4,6],1095696384⟩

private theorem verified0027_0010 : state0027_0010.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0011 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,8)],[0,4,6],1095696384⟩

private theorem verified0027_0011 : state0027_0011.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0012 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,2)],[0,4,6],1094713344⟩

private theorem verified0027_0012 : state0027_0012.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0013 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,9)],[0,4,6],1092747264⟩

private theorem verified0027_0013 : state0027_0013.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0014 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,5)],[0,4,6],1091764224⟩

private theorem verified0027_0014 : state0027_0014.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0015 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,6)],[0,4,6],1091764224⟩

private theorem verified0027_0015 : state0027_0015.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0016 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,1)],[0,4,6],1093730304⟩

private theorem verified0027_0016 : state0027_0016.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0017 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,0,4)],[0,4,6],1067188224⟩

private theorem verified0027_0017 : state0027_0017.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0018 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(2,1,2),(5,0,4),(1,0,2),(7,10,3)],[0,4,6],1040842752⟩

private theorem verified0027_0018 : state0027_0018.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0019 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,2)],[0,4,6,7],943521792⟩

private def saved0027_0019 : PriceSearch.Saved ledger0027 ranks0027 :=
  PriceSearch.Saved.insert state0027_0008 verified0027_0008 (
    PriceSearch.Saved.insert state0027_0009 verified0027_0009 (
    PriceSearch.Saved.insert state0027_0010 verified0027_0010 (
    PriceSearch.Saved.insert state0027_0011 verified0027_0011 (
    PriceSearch.Saved.insert state0027_0012 verified0027_0012 (
    PriceSearch.Saved.insert state0027_0013 verified0027_0013 (
    PriceSearch.Saved.insert state0027_0014 verified0027_0014 (
    PriceSearch.Saved.insert state0027_0015 verified0027_0015 (
    PriceSearch.Saved.insert state0027_0016 verified0027_0016 (
    PriceSearch.Saved.insert state0027_0017 verified0027_0017 (
    PriceSearch.Saved.insert state0027_0018 verified0027_0018 (
    PriceSearch.Saved.empty ledger0027 ranks0027)))))))))))

private theorem verified0027_0019 : state0027_0019.Tested ledger0027 ranks0027 :=
  saved0027_0019.completes state0027_0019 (by decide +kernel)

private def state0027_0020 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(2,1,2),(5,0,4),(1,0,10)],[0,4,6,7],867827712⟩

private theorem verified0027_0020 : state0027_0020.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0021 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,7)],[0,4,6,7],864878592⟩

private theorem verified0027_0021 : state0027_0021.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0022 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,8)],[0,4,6,7],864878592⟩

private theorem verified0027_0022 : state0027_0022.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0023 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,5)],[0,4,6,7],862912512⟩

private theorem verified0027_0023 : state0027_0023.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0024 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,6)],[0,4,6,7],862912512⟩

private theorem verified0027_0024 : state0027_0024.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0025 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,9)],[0,4,6,7],860946432⟩

private theorem verified0027_0025 : state0027_0025.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0026 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,3)],[0,4,6,7],862912512⟩

private theorem verified0027_0026 : state0027_0026.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0027 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,4)],[0,4,6,7],860946432⟩

private theorem verified0027_0027 : state0027_0027.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0028 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(2,1,2),(5,0,4),(1,0,1)],[0,4,6,7],844234752⟩

private theorem verified0027_0028 : state0027_0028.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0029 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(2,1,2),(5,0,4),(1,10,2)],[0,4,6,7],830472192⟩

private theorem verified0027_0029 : state0027_0029.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0030 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,0,4)],[0,1,4,6,7],710541312⟩

private def saved0027_0030 : PriceSearch.Saved ledger0027 ranks0027 :=
  PriceSearch.Saved.insert state0027_0019 verified0027_0019 (
    PriceSearch.Saved.insert state0027_0020 verified0027_0020 (
    PriceSearch.Saved.insert state0027_0021 verified0027_0021 (
    PriceSearch.Saved.insert state0027_0022 verified0027_0022 (
    PriceSearch.Saved.insert state0027_0023 verified0027_0023 (
    PriceSearch.Saved.insert state0027_0024 verified0027_0024 (
    PriceSearch.Saved.insert state0027_0025 verified0027_0025 (
    PriceSearch.Saved.insert state0027_0026 verified0027_0026 (
    PriceSearch.Saved.insert state0027_0027 verified0027_0027 (
    PriceSearch.Saved.insert state0027_0028 verified0027_0028 (
    PriceSearch.Saved.insert state0027_0029 verified0027_0029 (
    PriceSearch.Saved.empty ledger0027 ranks0027)))))))))))

private theorem verified0027_0030 : state0027_0030.Tested ledger0027 ranks0027 :=
  saved0027_0030.completes state0027_0030 (by decide +kernel)

private def state0027_0031 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(2,1,2),(5,0,10)],[0,1,4,6,7],651558912⟩

private theorem verified0027_0031 : state0027_0031.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0032 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,0,7)],[0,1,4,6,7],648609792⟩

private theorem verified0027_0032 : state0027_0032.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0033 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,0,8)],[0,1,4,6,7],648609792⟩

private theorem verified0027_0033 : state0027_0033.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0034 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,0,1)],[0,1,4,6,7],648609792⟩

private theorem verified0027_0034 : state0027_0034.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0035 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,0,2)],[0,1,4,6,7],645660672⟩

private theorem verified0027_0035 : state0027_0035.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0036 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,0,9)],[0,1,4,6,7],645660672⟩

private theorem verified0027_0036 : state0027_0036.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0037 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,0,5)],[0,1,4,6,7],644677632⟩

private theorem verified0027_0037 : state0027_0037.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0038 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,0,6)],[0,1,4,6,7],644677632⟩

private theorem verified0027_0038 : state0027_0038.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0039 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,0,3)],[0,1,4,6,7],631898112⟩

private theorem verified0027_0039 : state0027_0039.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0040 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(2,1,2),(5,10,4)],[0,1,4,6,7],603389952⟩

private theorem verified0027_0040 : state0027_0040.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0041 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,2,4)],[0,1,4,6,7],599457792⟩

private theorem verified0027_0041 : state0027_0041.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0042 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,3,4)],[0,1,4,6,7],597491712⟩

private theorem verified0027_0042 : state0027_0042.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0043 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,7,4)],[0,1,4,6,7],599457792⟩

private theorem verified0027_0043 : state0027_0043.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0044 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,2),(5,8,4)],[0,1,4,6,7],599457792⟩

private theorem verified0027_0044 : state0027_0044.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0045 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,3),(1,0,2)],[0,4,5,6,7],655491072⟩

private theorem verified0027_0045 : state0027_0045.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0046 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,4),(1,0,2)],[0,4,5,6,7],655491072⟩

private theorem verified0027_0046 : state0027_0046.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0047 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(2,1,10),(1,0,2)],[0,4,5,6,7],650575872⟩

private theorem verified0027_0047 : state0027_0047.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0048 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(2,1,10),(1,0,10)],[0,4,5,6,7],620888064⟩

private theorem verified0027_0048 : state0027_0048.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0049 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,7),(1,0,2)],[0,4,5,6,7],647626752⟩

private theorem verified0027_0049 : state0027_0049.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0050 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(2,1,8),(1,0,2)],[0,4,5,6,7],647626752⟩

private theorem verified0027_0050 : state0027_0050.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0051 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,4)],[0,1,4,5,6,7],436273152⟩

private def saved0027_0051 : PriceSearch.Saved ledger0027 ranks0027 :=
  PriceSearch.Saved.insert state0027_0046 verified0027_0046 (
    PriceSearch.Saved.empty ledger0027 ranks0027)

private theorem verified0027_0051 : state0027_0051.Tested ledger0027 ranks0027 :=
  saved0027_0051.completes state0027_0051 (by decide +kernel)

private def state0027_0052 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,3)],[0,1,4,5,6,7],436273152⟩

private def saved0027_0052 : PriceSearch.Saved ledger0027 ranks0027 :=
  PriceSearch.Saved.insert state0027_0045 verified0027_0045 (
    PriceSearch.Saved.empty ledger0027 ranks0027)

private theorem verified0027_0052 : state0027_0052.Tested ledger0027 ranks0027 :=
  saved0027_0052.completes state0027_0052 (by decide +kernel)

private def state0027_0053 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,9)],[0,1,4,5,6,7],422510592⟩

private theorem verified0027_0053 : state0027_0053.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0054 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,5)],[0,1,4,5,6,7],423493632⟩

private theorem verified0027_0054 : state0027_0054.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0055 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,6)],[0,1,4,5,6,7],423493632⟩

private theorem verified0027_0055 : state0027_0055.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0056 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,2)],[0,1,4,5,6,7],483459072⟩

private def saved0027_0056 : PriceSearch.Saved ledger0027 ranks0027 :=
  PriceSearch.Saved.insert state0027_0030 verified0027_0030 (
    PriceSearch.Saved.insert state0027_0031 verified0027_0031 (
    PriceSearch.Saved.insert state0027_0032 verified0027_0032 (
    PriceSearch.Saved.insert state0027_0033 verified0027_0033 (
    PriceSearch.Saved.insert state0027_0034 verified0027_0034 (
    PriceSearch.Saved.insert state0027_0035 verified0027_0035 (
    PriceSearch.Saved.insert state0027_0036 verified0027_0036 (
    PriceSearch.Saved.insert state0027_0037 verified0027_0037 (
    PriceSearch.Saved.insert state0027_0038 verified0027_0038 (
    PriceSearch.Saved.insert state0027_0039 verified0027_0039 (
    PriceSearch.Saved.insert state0027_0040 verified0027_0040 (
    PriceSearch.Saved.insert state0027_0041 verified0027_0041 (
    PriceSearch.Saved.insert state0027_0042 verified0027_0042 (
    PriceSearch.Saved.insert state0027_0043 verified0027_0043 (
    PriceSearch.Saved.insert state0027_0044 verified0027_0044 (
    PriceSearch.Saved.empty ledger0027 ranks0027)))))))))))))))

private theorem verified0027_0056 : state0027_0056.Tested ledger0027 ranks0027 :=
  saved0027_0056.completes state0027_0056 (by decide +kernel)

private def state0027_0057 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(2,1,10)],[0,1,4,5,6,7],431357952⟩

private def saved0027_0057 : PriceSearch.Saved ledger0027 ranks0027 :=
  PriceSearch.Saved.insert state0027_0047 verified0027_0047 (
    PriceSearch.Saved.insert state0027_0048 verified0027_0048 (
    PriceSearch.Saved.empty ledger0027 ranks0027))

private theorem verified0027_0057 : state0027_0057.Tested ledger0027 ranks0027 :=
  saved0027_0057.completes state0027_0057 (by decide +kernel)

private def state0027_0058 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,7)],[0,1,4,5,6,7],428408832⟩

private def saved0027_0058 : PriceSearch.Saved ledger0027 ranks0027 :=
  PriceSearch.Saved.insert state0027_0049 verified0027_0049 (
    PriceSearch.Saved.empty ledger0027 ranks0027)

private theorem verified0027_0058 : state0027_0058.Tested ledger0027 ranks0027 :=
  saved0027_0058.completes state0027_0058 (by decide +kernel)

private def state0027_0059 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,8)],[0,1,4,5,6,7],428408832⟩

private def saved0027_0059 : PriceSearch.Saved ledger0027 ranks0027 :=
  PriceSearch.Saved.insert state0027_0050 verified0027_0050 (
    PriceSearch.Saved.empty ledger0027 ranks0027)

private theorem verified0027_0059 : state0027_0059.Tested ledger0027 ranks0027 :=
  saved0027_0059.completes state0027_0059 (by decide +kernel)

private def state0027_0060 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,1,0)],[0,1,4,5,6,7],407764992⟩

private theorem verified0027_0060 : state0027_0060.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0061 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(2,10,2)],[0,1,4,5,6,7],371884032⟩

private theorem verified0027_0061 : state0027_0061.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0062 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,3,2)],[0,1,4,5,6,7],367460352⟩

private theorem verified0027_0062 : state0027_0062.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0063 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,4,2)],[0,1,4,5,6,7],367460352⟩

private theorem verified0027_0063 : state0027_0063.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0064 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,5,2)],[0,1,4,5,6,7],364511232⟩

private theorem verified0027_0064 : state0027_0064.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0065 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,6,2)],[0,1,4,5,6,7],364511232⟩

private theorem verified0027_0065 : state0027_0065.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0066 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(2,7,2)],[0,1,4,5,6,7],367460352⟩

private theorem verified0027_0066 : state0027_0066.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0067 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(2,1,2)],[0,1,4,5,6,7],419561472⟩

private theorem verified0027_0067 : state0027_0067.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0068 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(2,1,4)],[0,1,4,5,6,7],417595392⟩

private theorem verified0027_0068 : state0027_0068.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0069 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(2,1,2)],[0,1,4,5,6,7],419561472⟩

private theorem verified0027_0069 : state0027_0069.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0070 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,3)],[0,1,2,4,5,6,7],210173952⟩

private def saved0027_0070 : PriceSearch.Saved ledger0027 ranks0027 :=
  PriceSearch.Saved.insert state0027_0067 verified0027_0067 (
    PriceSearch.Saved.insert state0027_0068 verified0027_0068 (
    PriceSearch.Saved.empty ledger0027 ranks0027))

private theorem verified0027_0070 : state0027_0070.Tested ledger0027 ranks0027 :=
  saved0027_0070.completes state0027_0070 (by decide +kernel)

private def state0027_0071 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],262275072⟩

private def saved0027_0071 : PriceSearch.Saved ledger0027 ranks0027 :=
  PriceSearch.Saved.insert state0027_0051 verified0027_0051 (
    PriceSearch.Saved.insert state0027_0052 verified0027_0052 (
    PriceSearch.Saved.insert state0027_0053 verified0027_0053 (
    PriceSearch.Saved.insert state0027_0054 verified0027_0054 (
    PriceSearch.Saved.insert state0027_0055 verified0027_0055 (
    PriceSearch.Saved.insert state0027_0056 verified0027_0056 (
    PriceSearch.Saved.insert state0027_0057 verified0027_0057 (
    PriceSearch.Saved.insert state0027_0058 verified0027_0058 (
    PriceSearch.Saved.insert state0027_0059 verified0027_0059 (
    PriceSearch.Saved.insert state0027_0060 verified0027_0060 (
    PriceSearch.Saved.insert state0027_0061 verified0027_0061 (
    PriceSearch.Saved.insert state0027_0062 verified0027_0062 (
    PriceSearch.Saved.insert state0027_0063 verified0027_0063 (
    PriceSearch.Saved.insert state0027_0064 verified0027_0064 (
    PriceSearch.Saved.insert state0027_0065 verified0027_0065 (
    PriceSearch.Saved.insert state0027_0066 verified0027_0066 (
    PriceSearch.Saved.empty ledger0027 ranks0027))))))))))))))))

private theorem verified0027_0071 : state0027_0071.Tested ledger0027 ranks0027 :=
  saved0027_0071.completes state0027_0071 (by decide +kernel)

private def state0027_0072 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,4)],[0,1,2,4,5,6,7],210173952⟩

private def saved0027_0072 : PriceSearch.Saved ledger0027 ranks0027 :=
  PriceSearch.Saved.insert state0027_0069 verified0027_0069 (
    PriceSearch.Saved.empty ledger0027 ranks0027)

private theorem verified0027_0072 : state0027_0072.Tested ledger0027 ranks0027 :=
  saved0027_0072.completes state0027_0072 (by decide +kernel)

private def state0027_0073 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],200343552⟩

private theorem verified0027_0073 : state0027_0073.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0074 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,7)],[0,1,2,4,5,6,7],198377472⟩

private theorem verified0027_0074 : state0027_0074.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0075 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,8)],[0,1,2,4,5,6,7],198377472⟩

private theorem verified0027_0075 : state0027_0075.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0076 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],194445312⟩

private theorem verified0027_0076 : state0027_0076.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0077 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,5)],[0,1,2,4,5,6,7],192479232⟩

private theorem verified0027_0077 : state0027_0077.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0078 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,6)],[0,1,2,4,5,6,7],192479232⟩

private theorem verified0027_0078 : state0027_0078.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0079 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,2)],[0,1,2,4,5,6,7],200343552⟩

private theorem verified0027_0079 : state0027_0079.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0080 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,1)],[0,1,2,4,5,6,7],163971072⟩

private theorem verified0027_0080 : state0027_0080.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0081 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,1)],[0,1,2,4,5,6,7],158072832⟩

private theorem verified0027_0081 : state0027_0081.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0082 : PriceSearch.SearchPosition := ⟨7,10,[(3,7,1)],[0,1,2,4,5,6,7],154140672⟩

private theorem verified0027_0082 : state0027_0082.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0083 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,1)],[0,1,2,4,5,6,7],154140672⟩

private theorem verified0027_0083 : state0027_0083.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0084 : PriceSearch.SearchPosition := ⟨7,10,[(3,4,1)],[0,1,2,4,5,6,7],156106752⟩

private theorem verified0027_0084 : state0027_0084.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0085 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,1)],[0,1,2,4,5,6,7],146276352⟩

private theorem verified0027_0085 : state0027_0085.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0086 : PriceSearch.SearchPosition := ⟨7,10,[(3,3,1)],[0,1,2,4,5,6,7],156106752⟩

private theorem verified0027_0086 : state0027_0086.Tested ledger0027 ranks0027 :=
  by decide +kernel

private def state0027_0087 : PriceSearch.SearchPosition := ledger0027.rootPosition

private def saved0027_0087 : PriceSearch.Saved ledger0027 ranks0027 :=
  PriceSearch.Saved.insert state0027_0070 verified0027_0070 (
    PriceSearch.Saved.insert state0027_0071 verified0027_0071 (
    PriceSearch.Saved.insert state0027_0072 verified0027_0072 (
    PriceSearch.Saved.insert state0027_0073 verified0027_0073 (
    PriceSearch.Saved.insert state0027_0074 verified0027_0074 (
    PriceSearch.Saved.insert state0027_0075 verified0027_0075 (
    PriceSearch.Saved.insert state0027_0076 verified0027_0076 (
    PriceSearch.Saved.insert state0027_0077 verified0027_0077 (
    PriceSearch.Saved.insert state0027_0078 verified0027_0078 (
    PriceSearch.Saved.insert state0027_0079 verified0027_0079 (
    PriceSearch.Saved.insert state0027_0080 verified0027_0080 (
    PriceSearch.Saved.insert state0027_0081 verified0027_0081 (
    PriceSearch.Saved.insert state0027_0082 verified0027_0082 (
    PriceSearch.Saved.insert state0027_0083 verified0027_0083 (
    PriceSearch.Saved.insert state0027_0084 verified0027_0084 (
    PriceSearch.Saved.insert state0027_0085 verified0027_0085 (
    PriceSearch.Saved.insert state0027_0086 verified0027_0086 (
    PriceSearch.Saved.empty ledger0027 ranks0027)))))))))))))))))

private theorem verified0027_0087 : state0027_0087.Tested ledger0027 ranks0027 :=
  saved0027_0087.completes state0027_0087 (by decide +kernel)

theorem covered0027 : ledger0027.Certificate :=
  ledger0027.certificate_search ranks0027 checkedHeader0027 verified0027_0087

end Levine.BookPair.PriceChecks


namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0034 : ledger0034.sortedSlot ranks0034 0=true :=
  by kernel_check_true

private theorem ordered_1_0034 : ledger0034.sortedSlot ranks0034 1=true :=
  by kernel_check_true

private theorem ordered_2_0034 : ledger0034.sortedSlot ranks0034 2=true :=
  by kernel_check_true

private theorem ordered_3_0034 : ledger0034.sortedSlot ranks0034 3=true :=
  by kernel_check_true

private theorem ordered_4_0034 : ledger0034.sortedSlot ranks0034 4=true :=
  by kernel_check_true

private theorem ordered_5_0034 : ledger0034.sortedSlot ranks0034 5=true :=
  by kernel_check_true

private theorem ordered_6_0034 : ledger0034.sortedSlot ranks0034 6=true :=
  by kernel_check_true

private theorem ordered_7_0034 : ledger0034.sortedSlot ranks0034 7=true :=
  by kernel_check_true

private theorem names_0_0034 : ledger0034.coveredSlot ranks0034 0=true :=
  by kernel_check_true

private theorem names_1_0034 : ledger0034.coveredSlot ranks0034 1=true :=
  by kernel_check_true

private theorem names_2_0034 : ledger0034.coveredSlot ranks0034 2=true :=
  by kernel_check_true

private theorem names_3_0034 : ledger0034.coveredSlot ranks0034 3=true :=
  by kernel_check_true

private theorem names_4_0034 : ledger0034.coveredSlot ranks0034 4=true :=
  by kernel_check_true

private theorem names_5_0034 : ledger0034.coveredSlot ranks0034 5=true :=
  by kernel_check_true

private theorem names_6_0034 : ledger0034.coveredSlot ranks0034 6=true :=
  by kernel_check_true

private theorem names_7_0034 : ledger0034.coveredSlot ranks0034 7=true :=
  by kernel_check_true

private theorem checkedSlots0034 : ledger0034.slotChecks ranks0034=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0034.sortedSlot ranks0034 u && ledger0034.coveredSlot ranks0034 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0034,names_0_0034⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0034,names_1_0034⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0034,names_2_0034⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0034,names_3_0034⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0034,names_4_0034⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0034,names_5_0034⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0034,names_6_0034⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0034,names_7_0034⟩)

private theorem pair0_1_0034 : ledger0034.rawTestPair ranks0034 0 1=true :=
  by kernel_check_true

private theorem pair0_2_0034 : ledger0034.rawTestPair ranks0034 0 2=true :=
  by kernel_check_true

private theorem pair0_3_0034 : ledger0034.rawTestPair ranks0034 0 3=true :=
  by kernel_check_true

private theorem pair0_4_0034 : ledger0034.rawTestPair ranks0034 0 4=true :=
  by kernel_check_true

private theorem pair0_5_0034 : ledger0034.rawTestPair ranks0034 0 5=true :=
  by kernel_check_true

private theorem pair0_6_0034 : ledger0034.rawTestPair ranks0034 0 6=true :=
  by kernel_check_true

private theorem pair0_7_0034 : ledger0034.rawTestPair ranks0034 0 7=true :=
  by kernel_check_true

private theorem pairs0_0034 : (List.finRange 8).all (ledger0034.rawTestPair ranks0034 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0034.rawTestPair ranks0034 0)
    (by decide +kernel) pair0_1_0034 pair0_2_0034 pair0_3_0034 pair0_4_0034 pair0_5_0034 pair0_6_0034 pair0_7_0034

private theorem pairs1_0034 : (List.finRange 8).all (ledger0034.rawTestPair ranks0034 1)=true :=
  by kernel_check_true

private theorem pairs2_0034 : (List.finRange 8).all (ledger0034.rawTestPair ranks0034 2)=true :=
  by kernel_check_true

private theorem pairs3_0034 : (List.finRange 8).all (ledger0034.rawTestPair ranks0034 3)=true :=
  by kernel_check_true

private theorem pairs4_0034 : (List.finRange 8).all (ledger0034.rawTestPair ranks0034 4)=true :=
  by kernel_check_true

private theorem pairs5_0034 : (List.finRange 8).all (ledger0034.rawTestPair ranks0034 5)=true :=
  by kernel_check_true

private theorem pairs6_0034 : (List.finRange 8).all (ledger0034.rawTestPair ranks0034 6)=true :=
  by kernel_check_true

private theorem pairs7_0034 : (List.finRange 8).all (ledger0034.rawTestPair ranks0034 7)=true :=
  by kernel_check_true

private theorem tail_0_0034 : ledger0034.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0034 : ledger0034.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0034 : ledger0034.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0034 : ledger0034.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0034 : ledger0034.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0034 : ledger0034.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0034 : ledger0034.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0034 : ledger0034.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0034 : ledger0034.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0034 : ledger0034.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0034 : ledger0034.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0034 : ledger0034.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0034 : ledger0034.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0034 : ledger0034.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0034 : ledger0034.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0034 : ledger0034.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0034 : ledger0034.searchHeader ranks0034=true :=
  ledger0034.header_of_parts ranks0034 checkedSlots0034
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0034.rawTestPair ranks0034 u)) pairs0_0034 pairs1_0034 pairs2_0034 pairs3_0034 pairs4_0034 pairs5_0034 pairs6_0034 pairs7_0034)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0034.tailWindow) tail_0_0034 tail_1_0034 tail_2_0034 tail_3_0034 tail_4_0034 tail_5_0034 tail_6_0034 tail_7_0034 tail_8_0034 tail_9_0034 tail_10_0034 tail_11_0034 tail_12_0034 tail_13_0034 tail_14_0034 tail_15_0034)

private def state0034_0000 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,1,2)],[0],1566081024⟩

private theorem verified0034_0000 : state0034_0000.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0001 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(5,0,4),(7,0,3),(4,1,3),(6,1,4)],[0,2],1372766208⟩

private def saved0034_0001 : PriceSearch.Saved ledger0034 ranks0034 :=
  PriceSearch.Saved.insert state0034_0000 verified0034_0000 (
    PriceSearch.Saved.empty ledger0034 ranks0034)

private theorem verified0034_0001 : state0034_0001.Tested ledger0034 ranks0034 :=
  saved0034_0001.completes state0034_0001 (by decide +kernel)

private def state0034_0002 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(5,0,4),(7,0,3),(4,1,3)],[0,2,6],1156128768⟩

private def saved0034_0002 : PriceSearch.Saved ledger0034 ranks0034 :=
  PriceSearch.Saved.insert state0034_0001 verified0034_0001 (
    PriceSearch.Saved.empty ledger0034 ranks0034)

private theorem verified0034_0002 : state0034_0002.Tested ledger0034 ranks0034 :=
  saved0034_0002.completes state0034_0002 (by decide +kernel)

private def state0034_0003 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(5,0,4),(7,0,3)],[0,2,4,6],935006208⟩

private def saved0034_0003 : PriceSearch.Saved ledger0034 ranks0034 :=
  PriceSearch.Saved.insert state0034_0002 verified0034_0002 (
    PriceSearch.Saved.empty ledger0034 ranks0034)

private theorem verified0034_0003 : state0034_0003.Tested ledger0034 ranks0034 :=
  saved0034_0003.completes state0034_0003 (by decide +kernel)

private def state0034_0004 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(5,0,4),(7,0,10)],[0,2,4,6],880309248⟩

private theorem verified0034_0004 : state0034_0004.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0005 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,0,4)],[0,2,4,6,7],719941632⟩

private def saved0034_0005 : PriceSearch.Saved ledger0034 ranks0034 :=
  PriceSearch.Saved.insert state0034_0003 verified0034_0003 (
    PriceSearch.Saved.insert state0034_0004 verified0034_0004 (
    PriceSearch.Saved.empty ledger0034 ranks0034))

private theorem verified0034_0005 : state0034_0005.Tested ledger0034 ranks0034 :=
  saved0034_0005.completes state0034_0005 (by decide +kernel)

private def state0034_0006 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,0,2)],[0,2,4,6,7],654557184⟩

private theorem verified0034_0006 : state0034_0006.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0007 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(5,0,10)],[0,2,4,6,7],661874688⟩

private theorem verified0034_0007 : state0034_0007.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0008 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,0,3)],[0,2,4,6,7],661137408⟩

private theorem verified0034_0008 : state0034_0008.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0009 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,0,9)],[0,2,4,6,7],653856768⟩

private theorem verified0034_0009 : state0034_0009.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0010 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,0,8)],[0,2,4,6,7],656498688⟩

private theorem verified0034_0010 : state0034_0010.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0011 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],489603072⟩

private def saved0034_0011 : PriceSearch.Saved ledger0034 ranks0034 :=
  PriceSearch.Saved.insert state0034_0005 verified0034_0005 (
    PriceSearch.Saved.insert state0034_0006 verified0034_0006 (
    PriceSearch.Saved.insert state0034_0007 verified0034_0007 (
    PriceSearch.Saved.insert state0034_0008 verified0034_0008 (
    PriceSearch.Saved.insert state0034_0009 verified0034_0009 (
    PriceSearch.Saved.insert state0034_0010 verified0034_0010 (
    PriceSearch.Saved.empty ledger0034 ranks0034))))))

private theorem verified0034_0011 : state0034_0011.Tested ledger0034 ranks0034 :=
  saved0034_0011.completes state0034_0011 (by decide +kernel)

private def state0034_0012 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],437133312⟩

private theorem verified0034_0012 : state0034_0012.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0013 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,10)],[0,2,4,5,6,7],438484992⟩

private theorem verified0034_0013 : state0034_0013.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0014 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],440819712⟩

private theorem verified0034_0014 : state0034_0014.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0015 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],438239232⟩

private theorem verified0034_0015 : state0034_0015.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0016 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],432832512⟩

private theorem verified0034_0016 : state0034_0016.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0017 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],440819712⟩

private theorem verified0034_0017 : state0034_0017.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0018 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],434921472⟩

private theorem verified0034_0018 : state0034_0018.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0019 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],434921472⟩

private theorem verified0034_0019 : state0034_0019.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0020 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],424722432⟩

private theorem verified0034_0020 : state0034_0020.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0021 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,2)],[0,2,4,5,6,7],381407232⟩

private theorem verified0034_0021 : state0034_0021.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0022 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,2)],[0,2,4,5,6,7],378396672⟩

private theorem verified0034_0022 : state0034_0022.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0023 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,2)],[0,2,4,5,6,7],373850112⟩

private theorem verified0034_0023 : state0034_0023.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0024 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,6,2)],[0,2,4,5,6,7],376061952⟩

private theorem verified0034_0024 : state0034_0024.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0025 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],267067392⟩

private def saved0034_0025 : PriceSearch.Saved ledger0034 ranks0034 :=
  PriceSearch.Saved.insert state0034_0011 verified0034_0011 (
    PriceSearch.Saved.insert state0034_0012 verified0034_0012 (
    PriceSearch.Saved.insert state0034_0013 verified0034_0013 (
    PriceSearch.Saved.insert state0034_0014 verified0034_0014 (
    PriceSearch.Saved.insert state0034_0015 verified0034_0015 (
    PriceSearch.Saved.insert state0034_0016 verified0034_0016 (
    PriceSearch.Saved.insert state0034_0017 verified0034_0017 (
    PriceSearch.Saved.insert state0034_0018 verified0034_0018 (
    PriceSearch.Saved.insert state0034_0019 verified0034_0019 (
    PriceSearch.Saved.insert state0034_0020 verified0034_0020 (
    PriceSearch.Saved.insert state0034_0021 verified0034_0021 (
    PriceSearch.Saved.insert state0034_0022 verified0034_0022 (
    PriceSearch.Saved.insert state0034_0023 verified0034_0023 (
    PriceSearch.Saved.insert state0034_0024 verified0034_0024 (
    PriceSearch.Saved.empty ledger0034 ranks0034))))))))))))))

private theorem verified0034_0025 : state0034_0025.Tested ledger0034 ranks0034 :=
  saved0034_0025.completes state0034_0025 (by decide +kernel)

private def state0034_0026 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,4)],[0,1,2,4,5,6,7],207347712⟩

private theorem verified0034_0026 : state0034_0026.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0027 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,2)],[0,1,2,4,5,6,7],216809472⟩

private theorem verified0034_0027 : state0034_0027.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0028 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,8)],[0,1,2,4,5,6,7],206610432⟩

private theorem verified0034_0028 : state0034_0028.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0029 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],202063872⟩

private theorem verified0034_0029 : state0034_0029.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0030 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],200835072⟩

private theorem verified0034_0030 : state0034_0030.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0031 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,6)],[0,1,2,4,5,6,7],198500352⟩

private theorem verified0034_0031 : state0034_0031.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0032 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,5)],[0,1,2,4,5,6,7],198500352⟩

private theorem verified0034_0032 : state0034_0032.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0033 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,3)],[0,1,2,4,5,6,7],207347712⟩

private theorem verified0034_0033 : state0034_0033.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0034 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,7)],[0,1,2,4,5,6,7],187686912⟩

private theorem verified0034_0034 : state0034_0034.Tested ledger0034 ranks0034 :=
  by decide +kernel

private def state0034_0035 : PriceSearch.SearchPosition := ledger0034.rootPosition

private def saved0034_0035 : PriceSearch.Saved ledger0034 ranks0034 :=
  PriceSearch.Saved.insert state0034_0025 verified0034_0025 (
    PriceSearch.Saved.insert state0034_0026 verified0034_0026 (
    PriceSearch.Saved.insert state0034_0027 verified0034_0027 (
    PriceSearch.Saved.insert state0034_0028 verified0034_0028 (
    PriceSearch.Saved.insert state0034_0029 verified0034_0029 (
    PriceSearch.Saved.insert state0034_0030 verified0034_0030 (
    PriceSearch.Saved.insert state0034_0031 verified0034_0031 (
    PriceSearch.Saved.insert state0034_0032 verified0034_0032 (
    PriceSearch.Saved.insert state0034_0033 verified0034_0033 (
    PriceSearch.Saved.insert state0034_0034 verified0034_0034 (
    PriceSearch.Saved.empty ledger0034 ranks0034))))))))))

private theorem verified0034_0035 : state0034_0035.Tested ledger0034 ranks0034 :=
  saved0034_0035.completes state0034_0035 (by decide +kernel)

theorem covered0034 : ledger0034.Certificate :=
  ledger0034.certificate_search ranks0034 checkedHeader0034 verified0034_0035

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0033 : ledger0033.sortedSlot ranks0033 0=true :=
  by kernel_check_true

private theorem ordered_1_0033 : ledger0033.sortedSlot ranks0033 1=true :=
  by kernel_check_true

private theorem ordered_2_0033 : ledger0033.sortedSlot ranks0033 2=true :=
  by kernel_check_true

private theorem ordered_3_0033 : ledger0033.sortedSlot ranks0033 3=true :=
  by kernel_check_true

private theorem ordered_4_0033 : ledger0033.sortedSlot ranks0033 4=true :=
  by kernel_check_true

private theorem ordered_5_0033 : ledger0033.sortedSlot ranks0033 5=true :=
  by kernel_check_true

private theorem ordered_6_0033 : ledger0033.sortedSlot ranks0033 6=true :=
  by kernel_check_true

private theorem ordered_7_0033 : ledger0033.sortedSlot ranks0033 7=true :=
  by kernel_check_true

private theorem names_0_0033 : ledger0033.coveredSlot ranks0033 0=true :=
  by kernel_check_true

private theorem names_1_0033 : ledger0033.coveredSlot ranks0033 1=true :=
  by kernel_check_true

private theorem names_2_0033 : ledger0033.coveredSlot ranks0033 2=true :=
  by kernel_check_true

private theorem names_3_0033 : ledger0033.coveredSlot ranks0033 3=true :=
  by kernel_check_true

private theorem names_4_0033 : ledger0033.coveredSlot ranks0033 4=true :=
  by kernel_check_true

private theorem names_5_0033 : ledger0033.coveredSlot ranks0033 5=true :=
  by kernel_check_true

private theorem names_6_0033 : ledger0033.coveredSlot ranks0033 6=true :=
  by kernel_check_true

private theorem names_7_0033 : ledger0033.coveredSlot ranks0033 7=true :=
  by kernel_check_true

private theorem checkedSlots0033 : ledger0033.slotChecks ranks0033=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0033.sortedSlot ranks0033 u && ledger0033.coveredSlot ranks0033 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0033,names_0_0033⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0033,names_1_0033⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0033,names_2_0033⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0033,names_3_0033⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0033,names_4_0033⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0033,names_5_0033⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0033,names_6_0033⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0033,names_7_0033⟩)

private theorem pair0_1_0033 : ledger0033.rawTestPair ranks0033 0 1=true :=
  by kernel_check_true

private theorem pair0_2_0033 : ledger0033.rawTestPair ranks0033 0 2=true :=
  by kernel_check_true

private theorem pair0_3_0033 : ledger0033.rawTestPair ranks0033 0 3=true :=
  by kernel_check_true

private theorem pair0_4_0033 : ledger0033.rawTestPair ranks0033 0 4=true :=
  by kernel_check_true

private theorem pair0_5_0033 : ledger0033.rawTestPair ranks0033 0 5=true :=
  by kernel_check_true

private theorem pair0_6_0033 : ledger0033.rawTestPair ranks0033 0 6=true :=
  by kernel_check_true

private theorem pair0_7_0033 : ledger0033.rawTestPair ranks0033 0 7=true :=
  by kernel_check_true

private theorem pairs0_0033 : (List.finRange 8).all (ledger0033.rawTestPair ranks0033 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0033.rawTestPair ranks0033 0)
    (by decide +kernel) pair0_1_0033 pair0_2_0033 pair0_3_0033 pair0_4_0033 pair0_5_0033 pair0_6_0033 pair0_7_0033

private theorem pairs1_0033 : (List.finRange 8).all (ledger0033.rawTestPair ranks0033 1)=true :=
  by kernel_check_true

private theorem pairs2_0033 : (List.finRange 8).all (ledger0033.rawTestPair ranks0033 2)=true :=
  by kernel_check_true

private theorem pairs3_0033 : (List.finRange 8).all (ledger0033.rawTestPair ranks0033 3)=true :=
  by kernel_check_true

private theorem pairs4_0033 : (List.finRange 8).all (ledger0033.rawTestPair ranks0033 4)=true :=
  by kernel_check_true

private theorem pairs5_0033 : (List.finRange 8).all (ledger0033.rawTestPair ranks0033 5)=true :=
  by kernel_check_true

private theorem pairs6_0033 : (List.finRange 8).all (ledger0033.rawTestPair ranks0033 6)=true :=
  by kernel_check_true

private theorem pairs7_0033 : (List.finRange 8).all (ledger0033.rawTestPair ranks0033 7)=true :=
  by kernel_check_true

private theorem tail_0_0033 : ledger0033.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0033 : ledger0033.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0033 : ledger0033.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0033 : ledger0033.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0033 : ledger0033.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0033 : ledger0033.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0033 : ledger0033.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0033 : ledger0033.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0033 : ledger0033.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0033 : ledger0033.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0033 : ledger0033.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0033 : ledger0033.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0033 : ledger0033.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0033 : ledger0033.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0033 : ledger0033.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0033 : ledger0033.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0033 : ledger0033.searchHeader ranks0033=true :=
  ledger0033.header_of_parts ranks0033 checkedSlots0033
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0033.rawTestPair ranks0033 u)) pairs0_0033 pairs1_0033 pairs2_0033 pairs3_0033 pairs4_0033 pairs5_0033 pairs6_0033 pairs7_0033)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0033.tailWindow) tail_0_0033 tail_1_0033 tail_2_0033 tail_3_0033 tail_4_0033 tail_5_0033 tail_6_0033 tail_7_0033 tail_8_0033 tail_9_0033 tail_10_0033 tail_11_0033 tail_12_0033 tail_13_0033 tail_14_0033 tail_15_0033)

private def state0033_0000 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,3)],[0],1562615808⟩

private theorem verified0033_0000 : state0033_0000.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0001 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4)],[0,7],1369595904⟩

private def saved0033_0001 : PriceSearch.Saved ledger0033 ranks0033 :=
  PriceSearch.Saved.insert state0033_0000 verified0033_0000 (
    PriceSearch.Saved.empty ledger0033 ranks0033)

private theorem verified0033_0001 : state0033_0001.Tested ledger0033 ranks0033 :=
  saved0033_0001.completes state0033_0001 (by decide +kernel)

private def state0033_0002 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1153572864⟩

private def saved0033_0002 : PriceSearch.Saved ledger0033 ranks0033 :=
  PriceSearch.Saved.insert state0033_0001 verified0033_0001 (
    PriceSearch.Saved.empty ledger0033 ranks0033)

private theorem verified0033_0002 : state0033_0002.Tested ledger0033 ranks0033 :=
  saved0033_0002.completes state0033_0002 (by decide +kernel)

private def state0033_0003 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,11)],[0,6,7],1104605184⟩

private theorem verified0033_0003 : state0033_0003.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0004 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2)],[0,6,7],1083654144⟩

private theorem verified0033_0004 : state0033_0004.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0005 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3)],[0,6,7],1091518464⟩

private theorem verified0033_0005 : state0033_0005.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0006 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,1)],[0,6,7],1096802304⟩

private theorem verified0033_0006 : state0033_0006.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0007 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8)],[0,6,7],1103437824⟩

private theorem verified0033_0007 : state0033_0007.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0008 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9)],[0,6,7],1102700544⟩

private theorem verified0033_0008 : state0033_0008.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0009 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],953032704⟩

private def saved0033_0009 : PriceSearch.Saved ledger0033 ranks0033 :=
  PriceSearch.Saved.insert state0033_0002 verified0033_0002 (
    PriceSearch.Saved.insert state0033_0003 verified0033_0003 (
    PriceSearch.Saved.insert state0033_0004 verified0033_0004 (
    PriceSearch.Saved.insert state0033_0005 verified0033_0005 (
    PriceSearch.Saved.insert state0033_0006 verified0033_0006 (
    PriceSearch.Saved.insert state0033_0007 verified0033_0007 (
    PriceSearch.Saved.insert state0033_0008 verified0033_0008 (
    PriceSearch.Saved.empty ledger0033 ranks0033)))))))

private theorem verified0033_0009 : state0033_0009.Tested ledger0033 ranks0033 :=
  saved0033_0009.completes state0033_0009 (by decide +kernel)

private def state0033_0010 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,11)],[0,5,6,7],893005824⟩

private theorem verified0033_0010 : state0033_0010.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0011 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],892698624⟩

private theorem verified0033_0011 : state0033_0011.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0012 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10)],[0,5,6,7],892207104⟩

private theorem verified0033_0012 : state0033_0012.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0013 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,2)],[0,5,6,7],887783424⟩

private theorem verified0033_0013 : state0033_0013.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0014 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,9)],[0,5,6,7],888766464⟩

private theorem verified0033_0014 : state0033_0014.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0015 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,5)],[0,5,6,7],889012224⟩

private theorem verified0033_0015 : state0033_0015.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0016 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,7)],[0,5,6,7],888274944⟩

private theorem verified0033_0016 : state0033_0016.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0017 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,4)],[0,5,6,7],884957184⟩

private theorem verified0033_0017 : state0033_0017.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0018 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,0)],[0,5,6,7],880164864⟩

private theorem verified0033_0018 : state0033_0018.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0019 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,6)],[0,5,6,7],879058944⟩

private theorem verified0033_0019 : state0033_0019.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0020 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,2)],[0,4,5,6,7],730349568⟩

private def saved0033_0020 : PriceSearch.Saved ledger0033 ranks0033 :=
  PriceSearch.Saved.insert state0033_0009 verified0033_0009 (
    PriceSearch.Saved.insert state0033_0010 verified0033_0010 (
    PriceSearch.Saved.insert state0033_0011 verified0033_0011 (
    PriceSearch.Saved.insert state0033_0012 verified0033_0012 (
    PriceSearch.Saved.insert state0033_0013 verified0033_0013 (
    PriceSearch.Saved.insert state0033_0014 verified0033_0014 (
    PriceSearch.Saved.insert state0033_0015 verified0033_0015 (
    PriceSearch.Saved.insert state0033_0016 verified0033_0016 (
    PriceSearch.Saved.insert state0033_0017 verified0033_0017 (
    PriceSearch.Saved.insert state0033_0018 verified0033_0018 (
    PriceSearch.Saved.insert state0033_0019 verified0033_0019 (
    PriceSearch.Saved.empty ledger0033 ranks0033)))))))))))

private theorem verified0033_0020 : state0033_0020.Tested ledger0033 ranks0033 :=
  saved0033_0020.completes state0033_0020 (by decide +kernel)

private def state0033_0021 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,3)],[0,4,5,6,7],667342848⟩

private theorem verified0033_0021 : state0033_0021.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0022 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,11)],[0,4,5,6,7],664869888⟩

private theorem verified0033_0022 : state0033_0022.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0023 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,9)],[0,4,5,6,7],664756224⟩

private theorem verified0033_0023 : state0033_0023.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0024 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,8)],[0,4,5,6,7],662028288⟩

private theorem verified0033_0024 : state0033_0024.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0025 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,4)],[0,4,5,6,7],667342848⟩

private theorem verified0033_0025 : state0033_0025.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0026 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,10)],[0,4,5,6,7],661137408⟩

private theorem verified0033_0026 : state0033_0026.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0027 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,5)],[0,4,5,6,7],661106688⟩

private theorem verified0033_0027 : state0033_0027.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0028 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,6)],[0,4,5,6,7],661106688⟩

private theorem verified0033_0028 : state0033_0028.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0029 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,7)],[0,4,5,6,7],651214848⟩

private theorem verified0033_0029 : state0033_0029.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0030 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,0)],[0,4,5,6,7],636930048⟩

private theorem verified0033_0030 : state0033_0030.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0031 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,11,2)],[0,4,5,6,7],620448768⟩

private theorem verified0033_0031 : state0033_0031.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0032 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,10,2)],[0,4,5,6,7],619266048⟩

private theorem verified0033_0032 : state0033_0032.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0033 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,9,2)],[0,4,5,6,7],617975808⟩

private theorem verified0033_0033 : state0033_0033.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0034 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,8,2)],[0,4,5,6,7],618866688⟩

private theorem verified0033_0034 : state0033_0034.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0035 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,3),(2,1,2)],[0,4,5,6,7],667342848⟩

private theorem verified0033_0035 : state0033_0035.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0036 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,11),(2,1,2)],[0,4,5,6,7],664869888⟩

private theorem verified0033_0036 : state0033_0036.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0037 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],493658112⟩

private def saved0033_0037 : PriceSearch.Saved ledger0033 ranks0033 :=
  PriceSearch.Saved.insert state0033_0020 verified0033_0020 (
    PriceSearch.Saved.insert state0033_0021 verified0033_0021 (
    PriceSearch.Saved.insert state0033_0022 verified0033_0022 (
    PriceSearch.Saved.insert state0033_0023 verified0033_0023 (
    PriceSearch.Saved.insert state0033_0024 verified0033_0024 (
    PriceSearch.Saved.insert state0033_0025 verified0033_0025 (
    PriceSearch.Saved.insert state0033_0026 verified0033_0026 (
    PriceSearch.Saved.insert state0033_0027 verified0033_0027 (
    PriceSearch.Saved.insert state0033_0028 verified0033_0028 (
    PriceSearch.Saved.insert state0033_0029 verified0033_0029 (
    PriceSearch.Saved.insert state0033_0030 verified0033_0030 (
    PriceSearch.Saved.insert state0033_0031 verified0033_0031 (
    PriceSearch.Saved.insert state0033_0032 verified0033_0032 (
    PriceSearch.Saved.insert state0033_0033 verified0033_0033 (
    PriceSearch.Saved.insert state0033_0034 verified0033_0034 (
    PriceSearch.Saved.empty ledger0033 ranks0033)))))))))))))))

private theorem verified0033_0037 : state0033_0037.Tested ledger0033 ranks0033 :=
  saved0033_0037.completes state0033_0037 (by decide +kernel)

private def state0033_0038 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,10)],[0,2,4,5,6,7],442601472⟩

private theorem verified0033_0038 : state0033_0038.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0039 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],443031552⟩

private theorem verified0033_0039 : state0033_0039.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0040 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],441741312⟩

private theorem verified0033_0040 : state0033_0040.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0041 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],440881152⟩

private theorem verified0033_0041 : state0033_0041.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0042 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],446963712⟩

private theorem verified0033_0042 : state0033_0042.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0043 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],440881152⟩

private theorem verified0033_0043 : state0033_0043.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0044 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,0,11)],[0,2,4,5,6,7],444659712⟩

private def saved0033_0044 : PriceSearch.Saved ledger0033 ranks0033 :=
  PriceSearch.Saved.insert state0033_0036 verified0033_0036 (
    PriceSearch.Saved.empty ledger0033 ranks0033)

private theorem verified0033_0044 : state0033_0044.Tested ledger0033 ranks0033 :=
  saved0033_0044.completes state0033_0044 (by decide +kernel)

private def state0033_0045 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],446963712⟩

private def saved0033_0045 : PriceSearch.Saved ledger0033 ranks0033 :=
  PriceSearch.Saved.insert state0033_0035 verified0033_0035 (
    PriceSearch.Saved.empty ledger0033 ranks0033)

private theorem verified0033_0045 : state0033_0045.Tested ledger0033 ranks0033 :=
  saved0033_0045.completes state0033_0045 (by decide +kernel)

private def state0033_0046 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],430497792⟩

private theorem verified0033_0046 : state0033_0046.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0047 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],432033792⟩

private theorem verified0033_0047 : state0033_0047.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0048 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,11,2)],[0,2,4,5,6,7],385984512⟩

private theorem verified0033_0048 : state0033_0048.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0049 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,9,2)],[0,2,4,5,6,7],384479232⟩

private theorem verified0033_0049 : state0033_0049.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0050 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,2)],[0,2,4,5,6,7],384479232⟩

private theorem verified0033_0050 : state0033_0050.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0051 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,8,2)],[0,2,4,5,6,7],382328832⟩

private theorem verified0033_0051 : state0033_0051.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0052 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,3,2)],[0,2,4,5,6,7],380608512⟩

private theorem verified0033_0052 : state0033_0052.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0053 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,4,2)],[0,2,4,5,6,7],380608512⟩

private theorem verified0033_0053 : state0033_0053.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0054 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,5,2)],[0,2,4,5,6,7],378212352⟩

private theorem verified0033_0054 : state0033_0054.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0055 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,1)],[0,1,2,4,5,6,7],264056832⟩

private def saved0033_0055 : PriceSearch.Saved ledger0033 ranks0033 :=
  PriceSearch.Saved.insert state0033_0037 verified0033_0037 (
    PriceSearch.Saved.insert state0033_0038 verified0033_0038 (
    PriceSearch.Saved.insert state0033_0039 verified0033_0039 (
    PriceSearch.Saved.insert state0033_0040 verified0033_0040 (
    PriceSearch.Saved.insert state0033_0041 verified0033_0041 (
    PriceSearch.Saved.insert state0033_0042 verified0033_0042 (
    PriceSearch.Saved.insert state0033_0043 verified0033_0043 (
    PriceSearch.Saved.insert state0033_0044 verified0033_0044 (
    PriceSearch.Saved.insert state0033_0045 verified0033_0045 (
    PriceSearch.Saved.insert state0033_0046 verified0033_0046 (
    PriceSearch.Saved.insert state0033_0047 verified0033_0047 (
    PriceSearch.Saved.insert state0033_0048 verified0033_0048 (
    PriceSearch.Saved.insert state0033_0049 verified0033_0049 (
    PriceSearch.Saved.insert state0033_0050 verified0033_0050 (
    PriceSearch.Saved.insert state0033_0051 verified0033_0051 (
    PriceSearch.Saved.insert state0033_0052 verified0033_0052 (
    PriceSearch.Saved.insert state0033_0053 verified0033_0053 (
    PriceSearch.Saved.insert state0033_0054 verified0033_0054 (
    PriceSearch.Saved.empty ledger0033 ranks0033))))))))))))))))))

private theorem verified0033_0055 : state0033_0055.Tested ledger0033 ranks0033 :=
  saved0033_0055.completes state0033_0055 (by decide +kernel)

private def state0033_0056 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,4)],[0,1,2,4,5,6,7],201695232⟩

private theorem verified0033_0056 : state0033_0056.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0057 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,3)],[0,1,2,4,5,6,7],201695232⟩

private theorem verified0033_0057 : state0033_0057.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0058 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,11)],[0,1,2,4,5,6,7],194660352⟩

private theorem verified0033_0058 : state0033_0058.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0059 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,9)],[0,1,2,4,5,6,7],196411392⟩

private theorem verified0033_0059 : state0033_0059.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0060 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],196411392⟩

private theorem verified0033_0060 : state0033_0060.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0061 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,5)],[0,1,2,4,5,6,7],191373312⟩

private theorem verified0033_0061 : state0033_0061.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0062 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,6)],[0,1,2,4,5,6,7],191373312⟩

private theorem verified0033_0062 : state0033_0062.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0063 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,2)],[0,1,2,4,5,6,7],201695232⟩

private theorem verified0033_0063 : state0033_0063.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0064 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,7)],[0,1,2,4,5,6,7],191373312⟩

private theorem verified0033_0064 : state0033_0064.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0065 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,8)],[0,1,2,4,5,6,7],183017472⟩

private theorem verified0033_0065 : state0033_0065.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0066 : PriceSearch.SearchPosition := ⟨7,12,[(3,11,1)],[0,1,2,4,5,6,7],151683072⟩

private theorem verified0033_0066 : state0033_0066.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0067 : PriceSearch.SearchPosition := ⟨7,11,[(3,3,1)],[0,1,2,4,5,6,7],150392832⟩

private theorem verified0033_0067 : state0033_0067.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0068 : PriceSearch.SearchPosition := ⟨7,11,[(3,4,1)],[0,1,2,4,5,6,7],150392832⟩

private theorem verified0033_0068 : state0033_0068.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0069 : PriceSearch.SearchPosition := ⟨7,11,[(3,8,1)],[0,1,2,4,5,6,7],148426752⟩

private theorem verified0033_0069 : state0033_0069.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0070 : PriceSearch.SearchPosition := ⟨7,11,[(3,2,1)],[0,1,2,4,5,6,7],150392832⟩

private theorem verified0033_0070 : state0033_0070.Tested ledger0033 ranks0033 :=
  by decide +kernel

private def state0033_0071 : PriceSearch.SearchPosition := ledger0033.rootPosition

private def saved0033_0071 : PriceSearch.Saved ledger0033 ranks0033 :=
  PriceSearch.Saved.insert state0033_0055 verified0033_0055 (
    PriceSearch.Saved.insert state0033_0056 verified0033_0056 (
    PriceSearch.Saved.insert state0033_0057 verified0033_0057 (
    PriceSearch.Saved.insert state0033_0058 verified0033_0058 (
    PriceSearch.Saved.insert state0033_0059 verified0033_0059 (
    PriceSearch.Saved.insert state0033_0060 verified0033_0060 (
    PriceSearch.Saved.insert state0033_0061 verified0033_0061 (
    PriceSearch.Saved.insert state0033_0062 verified0033_0062 (
    PriceSearch.Saved.insert state0033_0063 verified0033_0063 (
    PriceSearch.Saved.insert state0033_0064 verified0033_0064 (
    PriceSearch.Saved.insert state0033_0065 verified0033_0065 (
    PriceSearch.Saved.insert state0033_0066 verified0033_0066 (
    PriceSearch.Saved.insert state0033_0067 verified0033_0067 (
    PriceSearch.Saved.insert state0033_0068 verified0033_0068 (
    PriceSearch.Saved.insert state0033_0069 verified0033_0069 (
    PriceSearch.Saved.insert state0033_0070 verified0033_0070 (
    PriceSearch.Saved.empty ledger0033 ranks0033))))))))))))))))

private theorem verified0033_0071 : state0033_0071.Tested ledger0033 ranks0033 :=
  saved0033_0071.completes state0033_0071 (by decide +kernel)

theorem covered0033 : ledger0033.Certificate :=
  ledger0033.certificate_search ranks0033 checkedHeader0033 verified0033_0071

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0035 : ledger0035.sortedSlot ranks0035 0=true :=
  by kernel_check_true

private theorem ordered_1_0035 : ledger0035.sortedSlot ranks0035 1=true :=
  by kernel_check_true

private theorem ordered_2_0035 : ledger0035.sortedSlot ranks0035 2=true :=
  by kernel_check_true

private theorem ordered_3_0035 : ledger0035.sortedSlot ranks0035 3=true :=
  by kernel_check_true

private theorem ordered_4_0035 : ledger0035.sortedSlot ranks0035 4=true :=
  by kernel_check_true

private theorem ordered_5_0035 : ledger0035.sortedSlot ranks0035 5=true :=
  by kernel_check_true

private theorem ordered_6_0035 : ledger0035.sortedSlot ranks0035 6=true :=
  by kernel_check_true

private theorem ordered_7_0035 : ledger0035.sortedSlot ranks0035 7=true :=
  by kernel_check_true

private theorem names_0_0035 : ledger0035.coveredSlot ranks0035 0=true :=
  by kernel_check_true

private theorem names_1_0035 : ledger0035.coveredSlot ranks0035 1=true :=
  by kernel_check_true

private theorem names_2_0035 : ledger0035.coveredSlot ranks0035 2=true :=
  by kernel_check_true

private theorem names_3_0035 : ledger0035.coveredSlot ranks0035 3=true :=
  by kernel_check_true

private theorem names_4_0035 : ledger0035.coveredSlot ranks0035 4=true :=
  by kernel_check_true

private theorem names_5_0035 : ledger0035.coveredSlot ranks0035 5=true :=
  by kernel_check_true

private theorem names_6_0035 : ledger0035.coveredSlot ranks0035 6=true :=
  by kernel_check_true

private theorem names_7_0035 : ledger0035.coveredSlot ranks0035 7=true :=
  by kernel_check_true

private theorem checkedSlots0035 : ledger0035.slotChecks ranks0035=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0035.sortedSlot ranks0035 u && ledger0035.coveredSlot ranks0035 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0035,names_0_0035⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0035,names_1_0035⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0035,names_2_0035⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0035,names_3_0035⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0035,names_4_0035⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0035,names_5_0035⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0035,names_6_0035⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0035,names_7_0035⟩)

private theorem pair0_1_0035 : ledger0035.rawTestPair ranks0035 0 1=true :=
  by kernel_check_true

private theorem pair0_2_0035 : ledger0035.rawTestPair ranks0035 0 2=true :=
  by kernel_check_true

private theorem pair0_3_0035 : ledger0035.rawTestPair ranks0035 0 3=true :=
  by kernel_check_true

private theorem pair0_4_0035 : ledger0035.rawTestPair ranks0035 0 4=true :=
  by kernel_check_true

private theorem pair0_5_0035 : ledger0035.rawTestPair ranks0035 0 5=true :=
  by kernel_check_true

private theorem pair0_6_0035 : ledger0035.rawTestPair ranks0035 0 6=true :=
  by kernel_check_true

private theorem pair0_7_0035 : ledger0035.rawTestPair ranks0035 0 7=true :=
  by kernel_check_true

private theorem pairs0_0035 : (List.finRange 8).all (ledger0035.rawTestPair ranks0035 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0035.rawTestPair ranks0035 0)
    (by decide +kernel) pair0_1_0035 pair0_2_0035 pair0_3_0035 pair0_4_0035 pair0_5_0035 pair0_6_0035 pair0_7_0035

private theorem pairs1_0035 : (List.finRange 8).all (ledger0035.rawTestPair ranks0035 1)=true :=
  by kernel_check_true

private theorem pairs2_0035 : (List.finRange 8).all (ledger0035.rawTestPair ranks0035 2)=true :=
  by kernel_check_true

private theorem pairs3_0035 : (List.finRange 8).all (ledger0035.rawTestPair ranks0035 3)=true :=
  by kernel_check_true

private theorem pairs4_0035 : (List.finRange 8).all (ledger0035.rawTestPair ranks0035 4)=true :=
  by kernel_check_true

private theorem pairs5_0035 : (List.finRange 8).all (ledger0035.rawTestPair ranks0035 5)=true :=
  by kernel_check_true

private theorem pairs6_0035 : (List.finRange 8).all (ledger0035.rawTestPair ranks0035 6)=true :=
  by kernel_check_true

private theorem pairs7_0035 : (List.finRange 8).all (ledger0035.rawTestPair ranks0035 7)=true :=
  by kernel_check_true

private theorem tail_0_0035 : ledger0035.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0035 : ledger0035.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0035 : ledger0035.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0035 : ledger0035.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0035 : ledger0035.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0035 : ledger0035.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0035 : ledger0035.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0035 : ledger0035.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0035 : ledger0035.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0035 : ledger0035.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0035 : ledger0035.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0035 : ledger0035.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0035 : ledger0035.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0035 : ledger0035.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0035 : ledger0035.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0035 : ledger0035.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0035 : ledger0035.searchHeader ranks0035=true :=
  ledger0035.header_of_parts ranks0035 checkedSlots0035
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0035.rawTestPair ranks0035 u)) pairs0_0035 pairs1_0035 pairs2_0035 pairs3_0035 pairs4_0035 pairs5_0035 pairs6_0035 pairs7_0035)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0035.tailWindow) tail_0_0035 tail_1_0035 tail_2_0035 tail_3_0035 tail_4_0035 tail_5_0035 tail_6_0035 tail_7_0035 tail_8_0035 tail_9_0035 tail_10_0035 tail_11_0035 tail_12_0035 tail_13_0035 tail_14_0035 tail_15_0035)

private def state0035_0000 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1570762752⟩

private theorem verified0035_0000 : state0035_0000.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0001 : PriceSearch.SearchPosition := ⟨1,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,11)],[0],1518710784⟩

private theorem verified0035_0001 : state0035_0001.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0002 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3)],[0,6],1374265344⟩

private def saved0035_0002 : PriceSearch.Saved ledger0035 ranks0035 :=
  PriceSearch.Saved.insert state0035_0000 verified0035_0000 (
    PriceSearch.Saved.insert state0035_0001 verified0035_0001 (
    PriceSearch.Saved.empty ledger0035 ranks0035))

private theorem verified0035_0002 : state0035_0002.Tested ledger0035 ranks0035 :=
  saved0035_0002.completes state0035_0002 (by decide +kernel)

private def state0035_0003 : PriceSearch.SearchPosition := ⟨2,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,11)],[0,6],1305759744⟩

private theorem verified0035_0003 : state0035_0003.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0004 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1155345408⟩

private def saved0035_0004 : PriceSearch.Saved ledger0035 ranks0035 :=
  PriceSearch.Saved.insert state0035_0002 verified0035_0002 (
    PriceSearch.Saved.insert state0035_0003 verified0035_0003 (
    PriceSearch.Saved.empty ledger0035 ranks0035))

private theorem verified0035_0004 : state0035_0004.Tested ledger0035 ranks0035 :=
  saved0035_0004.completes state0035_0004 (by decide +kernel)

private def state0035_0005 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,11)],[0,6,7],1103253504⟩

private theorem verified0035_0005 : state0035_0005.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0006 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8)],[0,6,7],1101717504⟩

private theorem verified0035_0006 : state0035_0006.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0007 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9)],[0,6,7],1098891264⟩

private theorem verified0035_0007 : state0035_0007.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0008 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10)],[0,6,7],1099874304⟩

private theorem verified0035_0008 : state0035_0008.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0009 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5)],[0,6,7],1096065024⟩

private theorem verified0035_0009 : state0035_0009.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0010 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7)],[0,6,7],1100857344⟩

private theorem verified0035_0010 : state0035_0010.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0011 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2)],[0,6,7],1085251584⟩

private theorem verified0035_0011 : state0035_0011.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0012 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],952786944⟩

private def saved0035_0012 : PriceSearch.Saved ledger0035 ranks0035 :=
  PriceSearch.Saved.insert state0035_0004 verified0035_0004 (
    PriceSearch.Saved.insert state0035_0005 verified0035_0005 (
    PriceSearch.Saved.insert state0035_0006 verified0035_0006 (
    PriceSearch.Saved.insert state0035_0007 verified0035_0007 (
    PriceSearch.Saved.insert state0035_0008 verified0035_0008 (
    PriceSearch.Saved.insert state0035_0009 verified0035_0009 (
    PriceSearch.Saved.insert state0035_0010 verified0035_0010 (
    PriceSearch.Saved.insert state0035_0011 verified0035_0011 (
    PriceSearch.Saved.empty ledger0035 ranks0035))))))))

private theorem verified0035_0012 : state0035_0012.Tested ledger0035 ranks0035 :=
  saved0035_0012.completes state0035_0012 (by decide +kernel)

private def state0035_0013 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,11)],[0,5,6,7],890978304⟩

private theorem verified0035_0013 : state0035_0013.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0014 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,9)],[0,5,6,7],890486784⟩

private theorem verified0035_0014 : state0035_0014.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0015 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],889995264⟩

private theorem verified0035_0015 : state0035_0015.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0016 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10)],[0,5,6,7],886185984⟩

private theorem verified0035_0016 : state0035_0016.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0017 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,6)],[0,5,6,7],886063104⟩

private theorem verified0035_0017 : state0035_0017.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0018 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,7)],[0,5,6,7],884588544⟩

private theorem verified0035_0018 : state0035_0018.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0019 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,2)],[0,5,6,7],886800384⟩

private theorem verified0035_0019 : state0035_0019.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0020 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,4)],[0,5,6,7],882008064⟩

private theorem verified0035_0020 : state0035_0020.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0021 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,0)],[0,5,6,7],876601344⟩

private theorem verified0035_0021 : state0035_0021.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0022 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,5)],[0,5,6,7],879550464⟩

private theorem verified0035_0022 : state0035_0022.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0023 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,2)],[0,4,5,6,7],730564608⟩

private def saved0035_0023 : PriceSearch.Saved ledger0035 ranks0035 :=
  PriceSearch.Saved.insert state0035_0012 verified0035_0012 (
    PriceSearch.Saved.insert state0035_0013 verified0035_0013 (
    PriceSearch.Saved.insert state0035_0014 verified0035_0014 (
    PriceSearch.Saved.insert state0035_0015 verified0035_0015 (
    PriceSearch.Saved.insert state0035_0016 verified0035_0016 (
    PriceSearch.Saved.insert state0035_0017 verified0035_0017 (
    PriceSearch.Saved.insert state0035_0018 verified0035_0018 (
    PriceSearch.Saved.insert state0035_0019 verified0035_0019 (
    PriceSearch.Saved.insert state0035_0020 verified0035_0020 (
    PriceSearch.Saved.insert state0035_0021 verified0035_0021 (
    PriceSearch.Saved.insert state0035_0022 verified0035_0022 (
    PriceSearch.Saved.empty ledger0035 ranks0035)))))))))))

private theorem verified0035_0023 : state0035_0023.Tested ledger0035 ranks0035 :=
  saved0035_0023.completes state0035_0023 (by decide +kernel)

private def state0035_0024 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,11)],[0,4,5,6,7],663548928⟩

private theorem verified0035_0024 : state0035_0024.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0025 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,3)],[0,4,5,6,7],667066368⟩

private theorem verified0035_0025 : state0035_0025.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0026 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,10)],[0,4,5,6,7],661260288⟩

private theorem verified0035_0026 : state0035_0026.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0027 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,5)],[0,4,5,6,7],659939328⟩

private theorem verified0035_0027 : state0035_0027.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0028 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,6)],[0,4,5,6,7],659939328⟩

private theorem verified0035_0028 : state0035_0028.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0029 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,7)],[0,4,5,6,7],659232768⟩

private theorem verified0035_0029 : state0035_0029.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0030 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,9)],[0,4,5,6,7],656744448⟩

private theorem verified0035_0030 : state0035_0030.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0031 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,4)],[0,4,5,6,7],667066368⟩

private theorem verified0035_0031 : state0035_0031.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0032 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,8)],[0,4,5,6,7],654041088⟩

private theorem verified0035_0032 : state0035_0032.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0033 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,0)],[0,4,5,6,7],637390848⟩

private theorem verified0035_0033 : state0035_0033.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0034 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,11,2)],[0,4,5,6,7],617730048⟩

private theorem verified0035_0034 : state0035_0034.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0035 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,8,2)],[0,4,5,6,7],614842368⟩

private theorem verified0035_0035 : state0035_0035.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0036 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,9,2)],[0,4,5,6,7],614043648⟩

private theorem verified0035_0036 : state0035_0036.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0037 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,3,2)],[0,4,5,6,7],613106688⟩

private theorem verified0035_0037 : state0035_0037.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0038 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,3),(5,0,4)],[0,2,4,6,7],660323328⟩

private theorem verified0035_0038 : state0035_0038.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0039 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,11),(4,1,3)],[0,2,5,6,7],662780928⟩

private theorem verified0035_0039 : state0035_0039.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0040 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,2)],[0,4,5,6,7],661260288⟩

private theorem verified0035_0040 : state0035_0040.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0041 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],494333952⟩

private def saved0035_0041 : PriceSearch.Saved ledger0035 ranks0035 :=
  PriceSearch.Saved.insert state0035_0023 verified0035_0023 (
    PriceSearch.Saved.insert state0035_0024 verified0035_0024 (
    PriceSearch.Saved.insert state0035_0025 verified0035_0025 (
    PriceSearch.Saved.insert state0035_0026 verified0035_0026 (
    PriceSearch.Saved.insert state0035_0027 verified0035_0027 (
    PriceSearch.Saved.insert state0035_0028 verified0035_0028 (
    PriceSearch.Saved.insert state0035_0029 verified0035_0029 (
    PriceSearch.Saved.insert state0035_0030 verified0035_0030 (
    PriceSearch.Saved.insert state0035_0031 verified0035_0031 (
    PriceSearch.Saved.insert state0035_0032 verified0035_0032 (
    PriceSearch.Saved.insert state0035_0033 verified0035_0033 (
    PriceSearch.Saved.insert state0035_0034 verified0035_0034 (
    PriceSearch.Saved.insert state0035_0035 verified0035_0035 (
    PriceSearch.Saved.insert state0035_0036 verified0035_0036 (
    PriceSearch.Saved.insert state0035_0037 verified0035_0037 (
    PriceSearch.Saved.empty ledger0035 ranks0035)))))))))))))))

private theorem verified0035_0041 : state0035_0041.Tested ledger0035 ranks0035 :=
  saved0035_0041.completes state0035_0041 (by decide +kernel)

private def state0035_0042 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],438669312⟩

private theorem verified0035_0042 : state0035_0042.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0043 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],438669312⟩

private theorem verified0035_0043 : state0035_0043.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0044 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],434122752⟩

private theorem verified0035_0044 : state0035_0044.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0045 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],430374912⟩

private theorem verified0035_0045 : state0035_0045.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0046 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,0,11)],[0,2,4,5,6,7],442847232⟩

private def saved0035_0046 : PriceSearch.Saved ledger0035 ranks0035 :=
  PriceSearch.Saved.insert state0035_0039 verified0035_0039 (
    PriceSearch.Saved.empty ledger0035 ranks0035)

private theorem verified0035_0046 : state0035_0046.Tested ledger0035 ranks0035 :=
  saved0035_0046.completes state0035_0046 (by decide +kernel)

private def state0035_0047 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],439652352⟩

private theorem verified0035_0047 : state0035_0047.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0048 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],446042112⟩

private theorem verified0035_0048 : state0035_0048.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0049 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,10)],[0,2,4,5,6,7],441987072⟩

private def saved0035_0049 : PriceSearch.Saved ledger0035 ranks0035 :=
  PriceSearch.Saved.insert state0035_0040 verified0035_0040 (
    PriceSearch.Saved.empty ledger0035 ranks0035)

private theorem verified0035_0049 : state0035_0049.Tested ledger0035 ranks0035 :=
  saved0035_0049.completes state0035_0049 (by decide +kernel)

private def state0035_0050 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],432279552⟩

private theorem verified0035_0050 : state0035_0050.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0051 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],446042112⟩

private def saved0035_0051 : PriceSearch.Saved ledger0035 ranks0035 :=
  PriceSearch.Saved.insert state0035_0038 verified0035_0038 (
    PriceSearch.Saved.empty ledger0035 ranks0035)

private theorem verified0035_0051 : state0035_0051.Tested ledger0035 ranks0035 :=
  saved0035_0051.completes state0035_0051 (by decide +kernel)

private def state0035_0052 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,4,2)],[0,2,4,5,6,7],380178432⟩

private theorem verified0035_0052 : state0035_0052.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0053 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,11,2)],[0,2,4,5,6,7],384663552⟩

private theorem verified0035_0053 : state0035_0053.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0054 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,8,2)],[0,2,4,5,6,7],382451712⟩

private theorem verified0035_0054 : state0035_0054.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0055 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,3,2)],[0,2,4,5,6,7],380178432⟩

private theorem verified0035_0055 : state0035_0055.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0056 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,9,2)],[0,2,4,5,6,7],381161472⟩

private theorem verified0035_0056 : state0035_0056.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0057 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,5,2)],[0,2,4,5,6,7],377782272⟩

private theorem verified0035_0057 : state0035_0057.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0058 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,6,2)],[0,2,4,5,6,7],377782272⟩

private theorem verified0035_0058 : state0035_0058.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0059 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,1)],[0,1,2,4,5,6,7],267927552⟩

private def saved0035_0059 : PriceSearch.Saved ledger0035 ranks0035 :=
  PriceSearch.Saved.insert state0035_0041 verified0035_0041 (
    PriceSearch.Saved.insert state0035_0042 verified0035_0042 (
    PriceSearch.Saved.insert state0035_0043 verified0035_0043 (
    PriceSearch.Saved.insert state0035_0044 verified0035_0044 (
    PriceSearch.Saved.insert state0035_0045 verified0035_0045 (
    PriceSearch.Saved.insert state0035_0046 verified0035_0046 (
    PriceSearch.Saved.insert state0035_0047 verified0035_0047 (
    PriceSearch.Saved.insert state0035_0048 verified0035_0048 (
    PriceSearch.Saved.insert state0035_0049 verified0035_0049 (
    PriceSearch.Saved.insert state0035_0050 verified0035_0050 (
    PriceSearch.Saved.insert state0035_0051 verified0035_0051 (
    PriceSearch.Saved.insert state0035_0052 verified0035_0052 (
    PriceSearch.Saved.insert state0035_0053 verified0035_0053 (
    PriceSearch.Saved.insert state0035_0054 verified0035_0054 (
    PriceSearch.Saved.insert state0035_0055 verified0035_0055 (
    PriceSearch.Saved.insert state0035_0056 verified0035_0056 (
    PriceSearch.Saved.insert state0035_0057 verified0035_0057 (
    PriceSearch.Saved.insert state0035_0058 verified0035_0058 (
    PriceSearch.Saved.empty ledger0035 ranks0035))))))))))))))))))

private theorem verified0035_0059 : state0035_0059.Tested ledger0035 ranks0035 :=
  saved0035_0059.completes state0035_0059 (by decide +kernel)

private def state0035_0060 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,11)],[0,1,2,4,5,6,7],200220672⟩

private theorem verified0035_0060 : state0035_0060.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0061 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,2)],[0,1,2,4,5,6,7],206303232⟩

private theorem verified0035_0061 : state0035_0061.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0062 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,4)],[0,1,2,4,5,6,7],207962112⟩

private theorem verified0035_0062 : state0035_0062.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0063 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,9)],[0,1,2,4,5,6,7],204521472⟩

private theorem verified0035_0063 : state0035_0063.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0064 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,8)],[0,1,2,4,5,6,7],200466432⟩

private theorem verified0035_0064 : state0035_0064.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0065 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],197087232⟩

private theorem verified0035_0065 : state0035_0065.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0066 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,6)],[0,1,2,4,5,6,7],196902912⟩

private theorem verified0035_0066 : state0035_0066.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0067 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,5)],[0,1,2,4,5,6,7],196902912⟩

private theorem verified0035_0067 : state0035_0067.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0068 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,3)],[0,1,2,4,5,6,7],207962112⟩

private theorem verified0035_0068 : state0035_0068.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0069 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,7)],[0,1,2,4,5,6,7],185966592⟩

private theorem verified0035_0069 : state0035_0069.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0070 : PriceSearch.SearchPosition := ⟨7,11,[(3,3,1)],[0,1,2,4,5,6,7],154632192⟩

private theorem verified0035_0070 : state0035_0070.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0071 : PriceSearch.SearchPosition := ⟨7,11,[(3,8,1)],[0,1,2,4,5,6,7],149778432⟩

private theorem verified0035_0071 : state0035_0071.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0072 : PriceSearch.SearchPosition := ⟨7,12,[(3,11,1)],[0,1,2,4,5,6,7],155860992⟩

private theorem verified0035_0072 : state0035_0072.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0073 : PriceSearch.SearchPosition := ⟨7,11,[(3,5,1)],[0,1,2,4,5,6,7],144125952⟩

private theorem verified0035_0073 : state0035_0073.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0074 : PriceSearch.SearchPosition := ⟨7,11,[(3,6,1)],[0,1,2,4,5,6,7],144125952⟩

private theorem verified0035_0074 : state0035_0074.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0075 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,1)],[0,1,2,4,5,6,7],152727552⟩

private theorem verified0035_0075 : state0035_0075.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0076 : PriceSearch.SearchPosition := ⟨7,11,[(3,9,1)],[0,1,2,4,5,6,7],151068672⟩

private theorem verified0035_0076 : state0035_0076.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0077 : PriceSearch.SearchPosition := ⟨7,11,[(3,2,1)],[0,1,2,4,5,6,7],153833472⟩

private theorem verified0035_0077 : state0035_0077.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0078 : PriceSearch.SearchPosition := ledger0035.rootPosition

private def saved0035_0078 : PriceSearch.Saved ledger0035 ranks0035 :=
  PriceSearch.Saved.insert state0035_0059 verified0035_0059 (
    PriceSearch.Saved.insert state0035_0060 verified0035_0060 (
    PriceSearch.Saved.insert state0035_0061 verified0035_0061 (
    PriceSearch.Saved.insert state0035_0062 verified0035_0062 (
    PriceSearch.Saved.insert state0035_0063 verified0035_0063 (
    PriceSearch.Saved.insert state0035_0064 verified0035_0064 (
    PriceSearch.Saved.insert state0035_0065 verified0035_0065 (
    PriceSearch.Saved.insert state0035_0066 verified0035_0066 (
    PriceSearch.Saved.insert state0035_0067 verified0035_0067 (
    PriceSearch.Saved.insert state0035_0068 verified0035_0068 (
    PriceSearch.Saved.insert state0035_0069 verified0035_0069 (
    PriceSearch.Saved.insert state0035_0070 verified0035_0070 (
    PriceSearch.Saved.insert state0035_0071 verified0035_0071 (
    PriceSearch.Saved.insert state0035_0072 verified0035_0072 (
    PriceSearch.Saved.insert state0035_0073 verified0035_0073 (
    PriceSearch.Saved.insert state0035_0074 verified0035_0074 (
    PriceSearch.Saved.insert state0035_0075 verified0035_0075 (
    PriceSearch.Saved.insert state0035_0076 verified0035_0076 (
    PriceSearch.Saved.insert state0035_0077 verified0035_0077 (
    PriceSearch.Saved.empty ledger0035 ranks0035)))))))))))))))))))

private theorem verified0035_0078 : state0035_0078.Tested ledger0035 ranks0035 :=
  saved0035_0078.completes state0035_0078 (by decide +kernel)

theorem covered0035 : ledger0035.Certificate :=
  ledger0035.certificate_search ranks0035 checkedHeader0035 verified0035_0078

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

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

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0147 : ledger0147.sortedSlot ranks0147 0=true :=
  by kernel_check_true

private theorem ordered_1_0147 : ledger0147.sortedSlot ranks0147 1=true :=
  by kernel_check_true

private theorem ordered_2_0147 : ledger0147.sortedSlot ranks0147 2=true :=
  by kernel_check_true

private theorem ordered_3_0147 : ledger0147.sortedSlot ranks0147 3=true :=
  by kernel_check_true

private theorem ordered_4_0147 : ledger0147.sortedSlot ranks0147 4=true :=
  by kernel_check_true

private theorem ordered_5_0147 : ledger0147.sortedSlot ranks0147 5=true :=
  by kernel_check_true

private theorem ordered_6_0147 : ledger0147.sortedSlot ranks0147 6=true :=
  by kernel_check_true

private theorem ordered_7_0147 : ledger0147.sortedSlot ranks0147 7=true :=
  by kernel_check_true

private theorem names_0_0147 : ledger0147.coveredSlot ranks0147 0=true :=
  by kernel_check_true

private theorem names_1_0147 : ledger0147.coveredSlot ranks0147 1=true :=
  by kernel_check_true

private theorem names_2_0147 : ledger0147.coveredSlot ranks0147 2=true :=
  by kernel_check_true

private theorem names_3_0147 : ledger0147.coveredSlot ranks0147 3=true :=
  by kernel_check_true

private theorem names_4_0147 : ledger0147.coveredSlot ranks0147 4=true :=
  by kernel_check_true

private theorem names_5_0147 : ledger0147.coveredSlot ranks0147 5=true :=
  by kernel_check_true

private theorem names_6_0147 : ledger0147.coveredSlot ranks0147 6=true :=
  by kernel_check_true

private theorem names_7_0147 : ledger0147.coveredSlot ranks0147 7=true :=
  by kernel_check_true

private theorem checkedSlots0147 : ledger0147.slotChecks ranks0147=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0147.sortedSlot ranks0147 u && ledger0147.coveredSlot ranks0147 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0147,names_0_0147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0147,names_1_0147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0147,names_2_0147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0147,names_3_0147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0147,names_4_0147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0147,names_5_0147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0147,names_6_0147⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0147,names_7_0147⟩)

private theorem pair0_2_0147 : ledger0147.rawTestPair ranks0147 0 2=true :=
  by kernel_check_true

private theorem pairs0_0147 : (List.finRange 8).all (ledger0147.rawTestPair ranks0147 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0147.rawTestPair ranks0147 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0147 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0147 : (List.finRange 8).all (ledger0147.rawTestPair ranks0147 1)=true :=
  by kernel_check_true

private theorem pair2_3_0147 : ledger0147.rawTestPair ranks0147 2 3=true :=
  by kernel_check_true

private theorem pair2_4_0147 : ledger0147.rawTestPair ranks0147 2 4=true :=
  by kernel_check_true

private theorem pair2_5_0147 : ledger0147.rawTestPair ranks0147 2 5=true :=
  by kernel_check_true

private theorem pair2_6_0147 : ledger0147.rawTestPair ranks0147 2 6=true :=
  by kernel_check_true

private theorem pair2_7_0147 : ledger0147.rawTestPair ranks0147 2 7=true :=
  by kernel_check_true

private theorem pairs2_0147 : (List.finRange 8).all (ledger0147.rawTestPair ranks0147 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0147.rawTestPair ranks0147 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0147 pair2_4_0147 pair2_5_0147 pair2_6_0147 pair2_7_0147

private theorem pairs3_0147 : (List.finRange 8).all (ledger0147.rawTestPair ranks0147 3)=true :=
  by kernel_check_true

private theorem pairs4_0147 : (List.finRange 8).all (ledger0147.rawTestPair ranks0147 4)=true :=
  by kernel_check_true

private theorem pairs5_0147 : (List.finRange 8).all (ledger0147.rawTestPair ranks0147 5)=true :=
  by kernel_check_true

private theorem pairs6_0147 : (List.finRange 8).all (ledger0147.rawTestPair ranks0147 6)=true :=
  by kernel_check_true

private theorem pairs7_0147 : (List.finRange 8).all (ledger0147.rawTestPair ranks0147 7)=true :=
  by kernel_check_true

private theorem tail_0_0147 : ledger0147.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0147 : ledger0147.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0147 : ledger0147.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0147 : ledger0147.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0147 : ledger0147.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0147 : ledger0147.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0147 : ledger0147.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0147 : ledger0147.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0147 : ledger0147.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0147 : ledger0147.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0147 : ledger0147.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0147 : ledger0147.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0147 : ledger0147.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0147 : ledger0147.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0147 : ledger0147.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0147 : ledger0147.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0147 : ledger0147.searchHeader ranks0147=true :=
  ledger0147.header_of_parts ranks0147 checkedSlots0147
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0147.rawTestPair ranks0147 u)) pairs0_0147 pairs1_0147 pairs2_0147 pairs3_0147 pairs4_0147 pairs5_0147 pairs6_0147 pairs7_0147)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0147.tailWindow) tail_0_0147 tail_1_0147 tail_2_0147 tail_3_0147 tail_4_0147 tail_5_0147 tail_6_0147 tail_7_0147 tail_8_0147 tail_9_0147 tail_10_0147 tail_11_0147 tail_12_0147 tail_13_0147 tail_14_0147 tail_15_0147)

theorem covered0147 : ledger0147.Certificate :=
  ledger0147.certificate_search ranks0147 checkedHeader0147 (by decide +kernel)

end Levine.BookPair.PriceChecks
