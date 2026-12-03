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

end Levine.BookPair.Verified.Endpoints
