import Levine.BookPairPriceData.Part042
import Levine.BookPairPriceData.Part043
import Levine.BookPairPriceData.Part044
import Levine.BookPairPriceRankData.Part042
import Levine.BookPairPriceRankData.Part043
import Levine.BookPairPriceRankData.Part044
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0988 : ledger0988.sortedSlot ranks0988 0=true :=
  by decide +kernel

private theorem ordered_1_0988 : ledger0988.sortedSlot ranks0988 1=true :=
  by decide +kernel

private theorem ordered_2_0988 : ledger0988.sortedSlot ranks0988 2=true :=
  by decide +kernel

private theorem ordered_3_0988 : ledger0988.sortedSlot ranks0988 3=true :=
  by decide +kernel

private theorem ordered_4_0988 : ledger0988.sortedSlot ranks0988 4=true :=
  by decide +kernel

private theorem ordered_5_0988 : ledger0988.sortedSlot ranks0988 5=true :=
  by decide +kernel

private theorem ordered_6_0988 : ledger0988.sortedSlot ranks0988 6=true :=
  by decide +kernel

private theorem ordered_7_0988 : ledger0988.sortedSlot ranks0988 7=true :=
  by decide +kernel

private theorem names_0_0988 : ledger0988.coveredSlot ranks0988 0=true :=
  by decide +kernel

private theorem names_1_0988 : ledger0988.coveredSlot ranks0988 1=true :=
  by decide +kernel

private theorem names_2_0988 : ledger0988.coveredSlot ranks0988 2=true :=
  by decide +kernel

private theorem names_3_0988 : ledger0988.coveredSlot ranks0988 3=true :=
  by decide +kernel

private theorem names_4_0988 : ledger0988.coveredSlot ranks0988 4=true :=
  by decide +kernel

private theorem names_5_0988 : ledger0988.coveredSlot ranks0988 5=true :=
  by decide +kernel

private theorem names_6_0988 : ledger0988.coveredSlot ranks0988 6=true :=
  by decide +kernel

private theorem names_7_0988 : ledger0988.coveredSlot ranks0988 7=true :=
  by decide +kernel

private theorem checkedSlots0988 : ledger0988.slotChecks ranks0988=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0988.sortedSlot ranks0988 u && ledger0988.coveredSlot ranks0988 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0988,names_0_0988⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0988,names_1_0988⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0988,names_2_0988⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0988,names_3_0988⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0988,names_4_0988⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0988,names_5_0988⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0988,names_6_0988⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0988,names_7_0988⟩)

private theorem pair0_2_0988 : ledger0988.rawTestPair ranks0988 0 2=true :=
  by decide +kernel

private theorem pairs0_0988 : (List.finRange 8).all (ledger0988.rawTestPair ranks0988 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0988.rawTestPair ranks0988 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0988 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0988 : (List.finRange 8).all (ledger0988.rawTestPair ranks0988 1)=true :=
  by decide +kernel

private theorem pairs2_0988 : (List.finRange 8).all (ledger0988.rawTestPair ranks0988 2)=true :=
  by decide +kernel

private theorem pairs3_0988 : (List.finRange 8).all (ledger0988.rawTestPair ranks0988 3)=true :=
  by decide +kernel

private theorem pairs4_0988 : (List.finRange 8).all (ledger0988.rawTestPair ranks0988 4)=true :=
  by decide +kernel

private theorem pairs5_0988 : (List.finRange 8).all (ledger0988.rawTestPair ranks0988 5)=true :=
  by decide +kernel

private theorem pairs6_0988 : (List.finRange 8).all (ledger0988.rawTestPair ranks0988 6)=true :=
  by decide +kernel

private theorem pairs7_0988 : (List.finRange 8).all (ledger0988.rawTestPair ranks0988 7)=true :=
  by decide +kernel

private theorem tail_0_0988 : ledger0988.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0988 : ledger0988.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0988 : ledger0988.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0988 : ledger0988.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0988 : ledger0988.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0988 : ledger0988.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0988 : ledger0988.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0988 : ledger0988.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0988 : ledger0988.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0988 : ledger0988.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0988 : ledger0988.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0988 : ledger0988.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0988 : ledger0988.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0988 : ledger0988.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0988 : ledger0988.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0988 : ledger0988.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0988 : ledger0988.searchHeader ranks0988=true :=
  ledger0988.header_of_parts ranks0988 checkedSlots0988
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0988.rawTestPair ranks0988 u)) pairs0_0988 pairs1_0988 pairs2_0988 pairs3_0988 pairs4_0988 pairs5_0988 pairs6_0988 pairs7_0988)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0988.tailWindow) tail_0_0988 tail_1_0988 tail_2_0988 tail_3_0988 tail_4_0988 tail_5_0988 tail_6_0988 tail_7_0988 tail_8_0988 tail_9_0988 tail_10_0988 tail_11_0988 tail_12_0988 tail_13_0988 tail_14_0988 tail_15_0988)

private def state0988_0000 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3)],[0,2],1388838912⟩

private theorem verified0988_0000 : state0988_0000.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0001 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,1),(4,1,3),(5,0,4),(6,1,4)],[0,2,7],1162739712⟩

private def saved0988_0001 : PriceSearch.Saved ledger0988 ranks0988 :=
  PriceSearch.Saved.insert state0988_0000 verified0988_0000 (
    PriceSearch.Saved.empty ledger0988 ranks0988)

private theorem verified0988_0001 : state0988_0001.Tested ledger0988 ranks0988 :=
  saved0988_0001.completes state0988_0001 (by decide +kernel)

private def state0988_0002 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,1),(4,1,3),(5,0,4)],[0,2,6,7],928776192⟩

private def saved0988_0002 : PriceSearch.Saved ledger0988 ranks0988 :=
  PriceSearch.Saved.insert state0988_0001 verified0988_0001 (
    PriceSearch.Saved.empty ledger0988 ranks0988)

private theorem verified0988_0002 : state0988_0002.Tested ledger0988 ranks0988 :=
  saved0988_0002.completes state0988_0002 (by decide +kernel)

private def state0988_0003 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,1),(4,1,3),(5,0,3)],[0,2,6,7],905183232⟩

private theorem verified0988_0003 : state0988_0003.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0004 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,1),(4,1,4),(6,1,4)],[0,2,5,7],905183232⟩

private theorem verified0988_0004 : state0988_0004.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0005 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(4,1,3)],[0,2,5,6,7],706609152⟩

private def saved0988_0005 : PriceSearch.Saved ledger0988 ranks0988 :=
  PriceSearch.Saved.insert state0988_0002 verified0988_0002 (
    PriceSearch.Saved.insert state0988_0003 verified0988_0003 (
    PriceSearch.Saved.empty ledger0988 ranks0988))

private theorem verified0988_0005 : state0988_0005.Tested ledger0988 ranks0988 :=
  saved0988_0005.completes state0988_0005 (by decide +kernel)

private def state0988_0006 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(4,1,4)],[0,2,5,6,7],690880512⟩

private def saved0988_0006 : PriceSearch.Saved ledger0988 ranks0988 :=
  PriceSearch.Saved.insert state0988_0004 verified0988_0004 (
    PriceSearch.Saved.empty ledger0988 ranks0988)

private theorem verified0988_0006 : state0988_0006.Tested ledger0988 ranks0988 :=
  saved0988_0006.completes state0988_0006 (by decide +kernel)

private def state0988_0007 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(4,1,9)],[0,2,5,6,7],661389312⟩

private theorem verified0988_0007 : state0988_0007.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0008 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(4,1,2)],[0,2,5,6,7],671219712⟩

private theorem verified0988_0008 : state0988_0008.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0009 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(4,1,7)],[0,2,5,6,7],657457152⟩

private theorem verified0988_0009 : state0988_0009.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0010 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(4,1,8)],[0,2,5,6,7],657457152⟩

private theorem verified0988_0010 : state0988_0010.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0011 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(7,0,3),(6,1,4),(2,1,2)],[0],1569718272⟩

private theorem verified0988_0011 : state0988_0011.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0012 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(7,0,3),(6,1,4),(2,1,9)],[0],1524498432⟩

private theorem verified0988_0012 : state0988_0012.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0013 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(7,0,3),(6,1,4),(2,1,7)],[0],1522532352⟩

private theorem verified0988_0013 : state0988_0013.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0014 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(7,0,3),(6,1,4),(2,1,8)],[0],1522532352⟩

private theorem verified0988_0014 : state0988_0014.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0015 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(7,0,3),(6,1,4),(2,1,6)],[0],1520566272⟩

private theorem verified0988_0015 : state0988_0015.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0016 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0,2],1414397952⟩

private def saved0988_0016 : PriceSearch.Saved ledger0988 ranks0988 :=
  PriceSearch.Saved.insert state0988_0011 verified0988_0011 (
    PriceSearch.Saved.insert state0988_0012 verified0988_0012 (
    PriceSearch.Saved.insert state0988_0013 verified0988_0013 (
    PriceSearch.Saved.insert state0988_0014 verified0988_0014 (
    PriceSearch.Saved.insert state0988_0015 verified0988_0015 (
    PriceSearch.Saved.empty ledger0988 ranks0988)))))

private theorem verified0988_0016 : state0988_0016.Tested ledger0988 ranks0988 :=
  saved0988_0016.completes state0988_0016 (by decide +kernel)

private def state0988_0017 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(7,0,3),(6,1,9)],[0,2],1348534272⟩

private theorem verified0988_0017 : state0988_0017.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0018 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(7,0,3),(6,1,6)],[0,2],1345585152⟩

private theorem verified0988_0018 : state0988_0018.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0019 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(7,0,3),(6,1,7)],[0,2],1345585152⟩

private theorem verified0988_0019 : state0988_0019.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0020 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(7,0,3),(6,1,8)],[0,2],1345585152⟩

private theorem verified0988_0020 : state0988_0020.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0021 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(7,0,3)],[0,2,6],1184366592⟩

private def saved0988_0021 : PriceSearch.Saved ledger0988 ranks0988 :=
  PriceSearch.Saved.insert state0988_0016 verified0988_0016 (
    PriceSearch.Saved.insert state0988_0017 verified0988_0017 (
    PriceSearch.Saved.insert state0988_0018 verified0988_0018 (
    PriceSearch.Saved.insert state0988_0019 verified0988_0019 (
    PriceSearch.Saved.insert state0988_0020 verified0988_0020 (
    PriceSearch.Saved.empty ledger0988 ranks0988)))))

private theorem verified0988_0021 : state0988_0021.Tested ledger0988 ranks0988 :=
  saved0988_0021.completes state0988_0021 (by decide +kernel)

private def state0988_0022 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(7,0,9)],[0,2,6],1117519872⟩

private theorem verified0988_0022 : state0988_0022.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0023 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(7,0,6)],[0,2,6],1113587712⟩

private theorem verified0988_0023 : state0988_0023.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0024 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(7,0,7)],[0,2,6],1113587712⟩

private theorem verified0988_0024 : state0988_0024.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0025 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(7,0,8)],[0,2,6],1113587712⟩

private theorem verified0988_0025 : state0988_0025.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0026 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(7,0,4)],[0,2,6],1121452032⟩

private theorem verified0988_0026 : state0988_0026.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0027 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(4,1,3),(5,0,9)],[0,2,6,7],903217152⟩

private theorem verified0988_0027 : state0988_0027.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0028 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4)],[0,2,6,7],946470912⟩

private def saved0988_0028 : PriceSearch.Saved ledger0988 ranks0988 :=
  PriceSearch.Saved.insert state0988_0021 verified0988_0021 (
    PriceSearch.Saved.insert state0988_0022 verified0988_0022 (
    PriceSearch.Saved.insert state0988_0023 verified0988_0023 (
    PriceSearch.Saved.insert state0988_0024 verified0988_0024 (
    PriceSearch.Saved.insert state0988_0025 verified0988_0025 (
    PriceSearch.Saved.insert state0988_0026 verified0988_0026 (
    PriceSearch.Saved.empty ledger0988 ranks0988))))))

private theorem verified0988_0028 : state0988_0028.Tested ledger0988 ranks0988 :=
  saved0988_0028.completes state0988_0028 (by decide +kernel)

private def state0988_0029 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,3)],[0,2,6,7],899284992⟩

private theorem verified0988_0029 : state0988_0029.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0030 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,7)],[0,2,6,7],899284992⟩

private theorem verified0988_0030 : state0988_0030.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0031 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,8)],[0,2,6,7],899284992⟩

private theorem verified0988_0031 : state0988_0031.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0032 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,6)],[0,2,6,7],897318912⟩

private theorem verified0988_0032 : state0988_0032.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0033 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,5)],[0,2,6,7],891420672⟩

private theorem verified0988_0033 : state0988_0033.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0034 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(4,1,9),(5,0,4)],[0,2,6,7],903217152⟩

private theorem verified0988_0034 : state0988_0034.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0035 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,4)],[0,2,5,6,7],681050112⟩

private theorem verified0988_0035 : state0988_0035.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0036 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,3)],[0,2,5,6,7],740032512⟩

private def saved0988_0036 : PriceSearch.Saved ledger0988 ranks0988 :=
  PriceSearch.Saved.insert state0988_0027 verified0988_0027 (
    PriceSearch.Saved.insert state0988_0028 verified0988_0028 (
    PriceSearch.Saved.insert state0988_0029 verified0988_0029 (
    PriceSearch.Saved.insert state0988_0030 verified0988_0030 (
    PriceSearch.Saved.insert state0988_0031 verified0988_0031 (
    PriceSearch.Saved.insert state0988_0032 verified0988_0032 (
    PriceSearch.Saved.insert state0988_0033 verified0988_0033 (
    PriceSearch.Saved.empty ledger0988 ranks0988)))))))

private theorem verified0988_0036 : state0988_0036.Tested ledger0988 ranks0988 :=
  saved0988_0036.completes state0988_0036 (by decide +kernel)

private def state0988_0037 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,7)],[0,2,5,6,7],679084032⟩

private theorem verified0988_0037 : state0988_0037.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0038 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,8)],[0,2,5,6,7],679084032⟩

private theorem verified0988_0038 : state0988_0038.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0039 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,6)],[0,2,5,6,7],675151872⟩

private theorem verified0988_0039 : state0988_0039.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0040 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,2)],[0,2,5,6,7],684982272⟩

private theorem verified0988_0040 : state0988_0040.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0041 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,5)],[0,2,5,6,7],669253632⟩

private theorem verified0988_0041 : state0988_0041.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0042 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,9)],[0,2,5,6,7],683016192⟩

private def saved0988_0042 : PriceSearch.Saved ledger0988 ranks0988 :=
  PriceSearch.Saved.insert state0988_0034 verified0988_0034 (
    PriceSearch.Saved.empty ledger0988 ranks0988)

private theorem verified0988_0042 : state0988_0042.Tested ledger0988 ranks0988 :=
  saved0988_0042.completes state0988_0042 (by decide +kernel)

private def state0988_0043 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,0)],[0,2,5,6,7],667287552⟩

private theorem verified0988_0043 : state0988_0043.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0044 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(5,0,4)],[0,2,4,6,7],681050112⟩

private theorem verified0988_0044 : state0988_0044.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0045 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(4,1,3)],[0,2,5,6,7],677117952⟩

private theorem verified0988_0045 : state0988_0045.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0046 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(4,1,3)],[0,2,5,6,7],677117952⟩

private theorem verified0988_0046 : state0988_0046.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0047 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(4,1,3)],[0,2,5,6,7],677117952⟩

private theorem verified0988_0047 : state0988_0047.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0048 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(4,1,3)],[0,2,5,6,7],671219712⟩

private theorem verified0988_0048 : state0988_0048.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0049 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],439222272⟩

private theorem verified0988_0049 : state0988_0049.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0050 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],476577792⟩

private def saved0988_0050 : PriceSearch.Saved ledger0988 ranks0988 :=
  PriceSearch.Saved.insert state0988_0005 verified0988_0005 (
    PriceSearch.Saved.insert state0988_0006 verified0988_0006 (
    PriceSearch.Saved.insert state0988_0007 verified0988_0007 (
    PriceSearch.Saved.insert state0988_0008 verified0988_0008 (
    PriceSearch.Saved.insert state0988_0009 verified0988_0009 (
    PriceSearch.Saved.insert state0988_0010 verified0988_0010 (
    PriceSearch.Saved.empty ledger0988 ranks0988))))))

private theorem verified0988_0050 : state0988_0050.Tested ledger0988 ranks0988 :=
  saved0988_0050.completes state0988_0050 (by decide +kernel)

private def state0988_0051 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],506068992⟩

private def saved0988_0051 : PriceSearch.Saved ledger0988 ranks0988 :=
  PriceSearch.Saved.insert state0988_0035 verified0988_0035 (
    PriceSearch.Saved.insert state0988_0036 verified0988_0036 (
    PriceSearch.Saved.insert state0988_0037 verified0988_0037 (
    PriceSearch.Saved.insert state0988_0038 verified0988_0038 (
    PriceSearch.Saved.insert state0988_0039 verified0988_0039 (
    PriceSearch.Saved.insert state0988_0040 verified0988_0040 (
    PriceSearch.Saved.insert state0988_0041 verified0988_0041 (
    PriceSearch.Saved.insert state0988_0042 verified0988_0042 (
    PriceSearch.Saved.insert state0988_0043 verified0988_0043 (
    PriceSearch.Saved.empty ledger0988 ranks0988)))))))))

private theorem verified0988_0051 : state0988_0051.Tested ledger0988 ranks0988 :=
  saved0988_0051.completes state0988_0051 (by decide +kernel)

private def state0988_0052 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],452984832⟩

private def saved0988_0052 : PriceSearch.Saved ledger0988 ranks0988 :=
  PriceSearch.Saved.insert state0988_0044 verified0988_0044 (
    PriceSearch.Saved.empty ledger0988 ranks0988)

private theorem verified0988_0052 : state0988_0052.Tested ledger0988 ranks0988 :=
  saved0988_0052.completes state0988_0052 (by decide +kernel)

private def state0988_0053 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],451018752⟩

private theorem verified0988_0053 : state0988_0053.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0054 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],449052672⟩

private def saved0988_0054 : PriceSearch.Saved ledger0988 ranks0988 :=
  PriceSearch.Saved.insert state0988_0046 verified0988_0046 (
    PriceSearch.Saved.empty ledger0988 ranks0988)

private theorem verified0988_0054 : state0988_0054.Tested ledger0988 ranks0988 :=
  saved0988_0054.completes state0988_0054 (by decide +kernel)

private def state0988_0055 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],449052672⟩

private def saved0988_0055 : PriceSearch.Saved ledger0988 ranks0988 :=
  PriceSearch.Saved.insert state0988_0047 verified0988_0047 (
    PriceSearch.Saved.empty ledger0988 ranks0988)

private theorem verified0988_0055 : state0988_0055.Tested ledger0988 ranks0988 :=
  saved0988_0055.completes state0988_0055 (by decide +kernel)

private def state0988_0056 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],451018752⟩

private def saved0988_0056 : PriceSearch.Saved ledger0988 ranks0988 :=
  PriceSearch.Saved.insert state0988_0045 verified0988_0045 (
    PriceSearch.Saved.empty ledger0988 ranks0988)

private theorem verified0988_0056 : state0988_0056.Tested ledger0988 ranks0988 :=
  saved0988_0056.completes state0988_0056 (by decide +kernel)

private def state0988_0057 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],441188352⟩

private def saved0988_0057 : PriceSearch.Saved ledger0988 ranks0988 :=
  PriceSearch.Saved.insert state0988_0048 verified0988_0048 (
    PriceSearch.Saved.empty ledger0988 ranks0988)

private theorem verified0988_0057 : state0988_0057.Tested ledger0988 ranks0988 :=
  saved0988_0057.completes state0988_0057 (by decide +kernel)

private def state0988_0058 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,2)],[0,2,4,5,6,7],395968512⟩

private theorem verified0988_0058 : state0988_0058.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0059 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,2)],[0,2,4,5,6,7],394985472⟩

private theorem verified0988_0059 : state0988_0059.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0060 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,2)],[0,2,4,5,6,7],395968512⟩

private theorem verified0988_0060 : state0988_0060.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0061 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,1)],[0,2,4,5,6,7],394002432⟩

private theorem verified0988_0061 : state0988_0061.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0062 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,2)],[0,2,4,5,6,7],392036352⟩

private theorem verified0988_0062 : state0988_0062.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0063 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,2)],[0,2,4,5,6,7],392036352⟩

private theorem verified0988_0063 : state0988_0063.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0064 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,2)],[0,2,4,5,6,7],386138112⟩

private theorem verified0988_0064 : state0988_0064.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0065 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,2),(1,0,1),(4,1,4)],[0,2,5,6,7],692846592⟩

private theorem verified0988_0065 : state0988_0065.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0066 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,0,1)],[0,2,4,5,6,7],458883072⟩

private def saved0988_0066 : PriceSearch.Saved ledger0988 ranks0988 :=
  PriceSearch.Saved.insert state0988_0065 verified0988_0065 (
    PriceSearch.Saved.empty ledger0988 ranks0988)

private theorem verified0988_0066 : state0988_0066.Tested ledger0988 ranks0988 :=
  saved0988_0066.completes state0988_0066 (by decide +kernel)

private def state0988_0067 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],272105472⟩

private def saved0988_0067 : PriceSearch.Saved ledger0988 ranks0988 :=
  PriceSearch.Saved.insert state0988_0049 verified0988_0049 (
    PriceSearch.Saved.insert state0988_0050 verified0988_0050 (
    PriceSearch.Saved.insert state0988_0051 verified0988_0051 (
    PriceSearch.Saved.insert state0988_0052 verified0988_0052 (
    PriceSearch.Saved.insert state0988_0053 verified0988_0053 (
    PriceSearch.Saved.insert state0988_0054 verified0988_0054 (
    PriceSearch.Saved.insert state0988_0055 verified0988_0055 (
    PriceSearch.Saved.insert state0988_0056 verified0988_0056 (
    PriceSearch.Saved.insert state0988_0057 verified0988_0057 (
    PriceSearch.Saved.insert state0988_0058 verified0988_0058 (
    PriceSearch.Saved.insert state0988_0059 verified0988_0059 (
    PriceSearch.Saved.insert state0988_0060 verified0988_0060 (
    PriceSearch.Saved.insert state0988_0061 verified0988_0061 (
    PriceSearch.Saved.insert state0988_0062 verified0988_0062 (
    PriceSearch.Saved.insert state0988_0063 verified0988_0063 (
    PriceSearch.Saved.insert state0988_0064 verified0988_0064 (
    PriceSearch.Saved.empty ledger0988 ranks0988))))))))))))))))

private theorem verified0988_0067 : state0988_0067.Tested ledger0988 ranks0988 :=
  saved0988_0067.completes state0988_0067 (by decide +kernel)

private def state0988_0068 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],199360512⟩

private theorem verified0988_0068 : state0988_0068.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0069 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,2)],[0,1,2,4,5,6,7],222953472⟩

private def saved0988_0069 : PriceSearch.Saved ledger0988 ranks0988 :=
  PriceSearch.Saved.insert state0988_0066 verified0988_0066 (
    PriceSearch.Saved.empty ledger0988 ranks0988)

private theorem verified0988_0069 : state0988_0069.Tested ledger0988 ranks0988 :=
  saved0988_0069.completes state0988_0069 (by decide +kernel)

private def state0988_0070 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,4)],[0,1,2,4,5,6,7],199360512⟩

private theorem verified0988_0070 : state0988_0070.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0071 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,7)],[0,1,2,4,5,6,7],195428352⟩

private theorem verified0988_0071 : state0988_0071.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0072 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,8)],[0,1,2,4,5,6,7],195428352⟩

private theorem verified0988_0072 : state0988_0072.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0073 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,5)],[0,1,2,4,5,6,7],187564032⟩

private theorem verified0988_0073 : state0988_0073.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0074 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,6)],[0,1,2,4,5,6,7],187564032⟩

private theorem verified0988_0074 : state0988_0074.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0075 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,3)],[0,1,2,4,5,6,7],199360512⟩

private theorem verified0988_0075 : state0988_0075.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0076 : PriceSearch.SearchPosition := ⟨7,9,[(3,3,1)],[0,1,2,4,5,6,7],169869312⟩

private theorem verified0988_0076 : state0988_0076.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0077 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,1)],[0,1,2,4,5,6,7],169869312⟩

private theorem verified0988_0077 : state0988_0077.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0078 : PriceSearch.SearchPosition := ⟨7,9,[(3,2,1)],[0,1,2,4,5,6,7],169869312⟩

private theorem verified0988_0078 : state0988_0078.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0079 : PriceSearch.SearchPosition := ⟨7,9,[(3,7,1)],[0,1,2,4,5,6,7],162004992⟩

private theorem verified0988_0079 : state0988_0079.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0080 : PriceSearch.SearchPosition := ⟨7,9,[(3,8,1)],[0,1,2,4,5,6,7],162004992⟩

private theorem verified0988_0080 : state0988_0080.Tested ledger0988 ranks0988 :=
  by decide +kernel

private def state0988_0081 : PriceSearch.SearchPosition := ledger0988.rootPosition

private def saved0988_0081 : PriceSearch.Saved ledger0988 ranks0988 :=
  PriceSearch.Saved.insert state0988_0067 verified0988_0067 (
    PriceSearch.Saved.insert state0988_0068 verified0988_0068 (
    PriceSearch.Saved.insert state0988_0069 verified0988_0069 (
    PriceSearch.Saved.insert state0988_0070 verified0988_0070 (
    PriceSearch.Saved.insert state0988_0071 verified0988_0071 (
    PriceSearch.Saved.insert state0988_0072 verified0988_0072 (
    PriceSearch.Saved.insert state0988_0073 verified0988_0073 (
    PriceSearch.Saved.insert state0988_0074 verified0988_0074 (
    PriceSearch.Saved.insert state0988_0075 verified0988_0075 (
    PriceSearch.Saved.insert state0988_0076 verified0988_0076 (
    PriceSearch.Saved.insert state0988_0077 verified0988_0077 (
    PriceSearch.Saved.insert state0988_0078 verified0988_0078 (
    PriceSearch.Saved.insert state0988_0079 verified0988_0079 (
    PriceSearch.Saved.insert state0988_0080 verified0988_0080 (
    PriceSearch.Saved.empty ledger0988 ranks0988))))))))))))))

private theorem verified0988_0081 : state0988_0081.Tested ledger0988 ranks0988 :=
  saved0988_0081.completes state0988_0081 (by decide +kernel)

theorem covered0988 : ledger0988.Certificate :=
  ledger0988.certificate_search ranks0988 checkedHeader0988 verified0988_0081

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1008 : ledger1008.sortedSlot ranks1008 0=true :=
  by decide +kernel

private theorem ordered_1_1008 : ledger1008.sortedSlot ranks1008 1=true :=
  by decide +kernel

private theorem ordered_2_1008 : ledger1008.sortedSlot ranks1008 2=true :=
  by decide +kernel

private theorem ordered_3_1008 : ledger1008.sortedSlot ranks1008 3=true :=
  by decide +kernel

private theorem ordered_4_1008 : ledger1008.sortedSlot ranks1008 4=true :=
  by decide +kernel

private theorem ordered_5_1008 : ledger1008.sortedSlot ranks1008 5=true :=
  by decide +kernel

private theorem ordered_6_1008 : ledger1008.sortedSlot ranks1008 6=true :=
  by decide +kernel

private theorem ordered_7_1008 : ledger1008.sortedSlot ranks1008 7=true :=
  by decide +kernel

private theorem names_0_1008 : ledger1008.coveredSlot ranks1008 0=true :=
  by decide +kernel

private theorem names_1_1008 : ledger1008.coveredSlot ranks1008 1=true :=
  by decide +kernel

private theorem names_2_1008 : ledger1008.coveredSlot ranks1008 2=true :=
  by decide +kernel

private theorem names_3_1008 : ledger1008.coveredSlot ranks1008 3=true :=
  by decide +kernel

private theorem names_4_1008 : ledger1008.coveredSlot ranks1008 4=true :=
  by decide +kernel

private theorem names_5_1008 : ledger1008.coveredSlot ranks1008 5=true :=
  by decide +kernel

private theorem names_6_1008 : ledger1008.coveredSlot ranks1008 6=true :=
  by decide +kernel

private theorem names_7_1008 : ledger1008.coveredSlot ranks1008 7=true :=
  by decide +kernel

private theorem checkedSlots1008 : ledger1008.slotChecks ranks1008=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1008.sortedSlot ranks1008 u && ledger1008.coveredSlot ranks1008 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1008,names_0_1008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1008,names_1_1008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1008,names_2_1008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1008,names_3_1008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1008,names_4_1008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1008,names_5_1008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1008,names_6_1008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1008,names_7_1008⟩)

private theorem pairs0_1008 : (List.finRange 8).all (ledger1008.rawTestPair ranks1008 0)=true :=
  by decide +kernel

private theorem pairs1_1008 : (List.finRange 8).all (ledger1008.rawTestPair ranks1008 1)=true :=
  by decide +kernel

private theorem pairs2_1008 : (List.finRange 8).all (ledger1008.rawTestPair ranks1008 2)=true :=
  by decide +kernel

private theorem pairs3_1008 : (List.finRange 8).all (ledger1008.rawTestPair ranks1008 3)=true :=
  by decide +kernel

private theorem pair4_5_1008 : ledger1008.rawTestPair ranks1008 4 5=true :=
  by decide +kernel

private theorem pair4_6_1008 : ledger1008.rawTestPair ranks1008 4 6=true :=
  by decide +kernel

private theorem pair4_7_1008 : ledger1008.rawTestPair ranks1008 4 7=true :=
  by decide +kernel

private theorem pairs4_1008 : (List.finRange 8).all (ledger1008.rawTestPair ranks1008 4)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1008.rawTestPair ranks1008 4)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair4_5_1008 pair4_6_1008 pair4_7_1008

private theorem pairs5_1008 : (List.finRange 8).all (ledger1008.rawTestPair ranks1008 5)=true :=
  by decide +kernel

private theorem pairs6_1008 : (List.finRange 8).all (ledger1008.rawTestPair ranks1008 6)=true :=
  by decide +kernel

private theorem pairs7_1008 : (List.finRange 8).all (ledger1008.rawTestPair ranks1008 7)=true :=
  by decide +kernel

private theorem tail_0_1008 : ledger1008.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1008 : ledger1008.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1008 : ledger1008.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1008 : ledger1008.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1008 : ledger1008.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1008 : ledger1008.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1008 : ledger1008.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1008 : ledger1008.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1008 : ledger1008.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1008 : ledger1008.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1008 : ledger1008.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1008 : ledger1008.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1008 : ledger1008.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1008 : ledger1008.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1008 : ledger1008.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1008 : ledger1008.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1008 : ledger1008.searchHeader ranks1008=true :=
  ledger1008.header_of_parts ranks1008 checkedSlots1008
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1008.rawTestPair ranks1008 u)) pairs0_1008 pairs1_1008 pairs2_1008 pairs3_1008 pairs4_1008 pairs5_1008 pairs6_1008 pairs7_1008)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1008.tailWindow) tail_0_1008 tail_1_1008 tail_2_1008 tail_3_1008 tail_4_1008 tail_5_1008 tail_6_1008 tail_7_1008 tail_8_1008 tail_9_1008 tail_10_1008 tail_11_1008 tail_12_1008 tail_13_1008 tail_14_1008 tail_15_1008)

theorem covered1008 : ledger1008.Certificate :=
  ledger1008.certificate_search ranks1008 checkedHeader1008 (by decide +kernel)

private theorem ordered_0_1000 : ledger1000.sortedSlot ranks1000 0=true :=
  by decide +kernel

private theorem ordered_1_1000 : ledger1000.sortedSlot ranks1000 1=true :=
  by decide +kernel

private theorem ordered_2_1000 : ledger1000.sortedSlot ranks1000 2=true :=
  by decide +kernel

private theorem ordered_3_1000 : ledger1000.sortedSlot ranks1000 3=true :=
  by decide +kernel

private theorem ordered_4_1000 : ledger1000.sortedSlot ranks1000 4=true :=
  by decide +kernel

private theorem ordered_5_1000 : ledger1000.sortedSlot ranks1000 5=true :=
  by decide +kernel

private theorem ordered_6_1000 : ledger1000.sortedSlot ranks1000 6=true :=
  by decide +kernel

private theorem ordered_7_1000 : ledger1000.sortedSlot ranks1000 7=true :=
  by decide +kernel

private theorem names_0_1000 : ledger1000.coveredSlot ranks1000 0=true :=
  by decide +kernel

private theorem names_1_1000 : ledger1000.coveredSlot ranks1000 1=true :=
  by decide +kernel

private theorem names_2_1000 : ledger1000.coveredSlot ranks1000 2=true :=
  by decide +kernel

private theorem names_3_1000 : ledger1000.coveredSlot ranks1000 3=true :=
  by decide +kernel

private theorem names_4_1000 : ledger1000.coveredSlot ranks1000 4=true :=
  by decide +kernel

private theorem names_5_1000 : ledger1000.coveredSlot ranks1000 5=true :=
  by decide +kernel

private theorem names_6_1000 : ledger1000.coveredSlot ranks1000 6=true :=
  by decide +kernel

private theorem names_7_1000 : ledger1000.coveredSlot ranks1000 7=true :=
  by decide +kernel

private theorem checkedSlots1000 : ledger1000.slotChecks ranks1000=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1000.sortedSlot ranks1000 u && ledger1000.coveredSlot ranks1000 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1000,names_0_1000⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1000,names_1_1000⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1000,names_2_1000⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1000,names_3_1000⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1000,names_4_1000⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1000,names_5_1000⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1000,names_6_1000⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1000,names_7_1000⟩)

private theorem pairs0_1000 : (List.finRange 8).all (ledger1000.rawTestPair ranks1000 0)=true :=
  by decide +kernel

private theorem pairs1_1000 : (List.finRange 8).all (ledger1000.rawTestPair ranks1000 1)=true :=
  by decide +kernel

private theorem pairs2_1000 : (List.finRange 8).all (ledger1000.rawTestPair ranks1000 2)=true :=
  by decide +kernel

private theorem pairs3_1000 : (List.finRange 8).all (ledger1000.rawTestPair ranks1000 3)=true :=
  by decide +kernel

private theorem pairs4_1000 : (List.finRange 8).all (ledger1000.rawTestPair ranks1000 4)=true :=
  by decide +kernel

private theorem pairs5_1000 : (List.finRange 8).all (ledger1000.rawTestPair ranks1000 5)=true :=
  by decide +kernel

private theorem pairs6_1000 : (List.finRange 8).all (ledger1000.rawTestPair ranks1000 6)=true :=
  by decide +kernel

private theorem pairs7_1000 : (List.finRange 8).all (ledger1000.rawTestPair ranks1000 7)=true :=
  by decide +kernel

private theorem tail_0_1000 : ledger1000.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1000 : ledger1000.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1000 : ledger1000.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1000 : ledger1000.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1000 : ledger1000.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1000 : ledger1000.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1000 : ledger1000.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1000 : ledger1000.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1000 : ledger1000.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1000 : ledger1000.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1000 : ledger1000.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1000 : ledger1000.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1000 : ledger1000.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1000 : ledger1000.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1000 : ledger1000.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1000 : ledger1000.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1000 : ledger1000.searchHeader ranks1000=true :=
  ledger1000.header_of_parts ranks1000 checkedSlots1000
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1000.rawTestPair ranks1000 u)) pairs0_1000 pairs1_1000 pairs2_1000 pairs3_1000 pairs4_1000 pairs5_1000 pairs6_1000 pairs7_1000)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1000.tailWindow) tail_0_1000 tail_1_1000 tail_2_1000 tail_3_1000 tail_4_1000 tail_5_1000 tail_6_1000 tail_7_1000 tail_8_1000 tail_9_1000 tail_10_1000 tail_11_1000 tail_12_1000 tail_13_1000 tail_14_1000 tail_15_1000)

theorem covered1000 : ledger1000.Certificate :=
  ledger1000.certificate_search ranks1000 checkedHeader1000 (by decide +kernel)

private theorem ordered_0_1002 : ledger1002.sortedSlot ranks1002 0=true :=
  by decide +kernel

private theorem ordered_1_1002 : ledger1002.sortedSlot ranks1002 1=true :=
  by decide +kernel

private theorem ordered_2_1002 : ledger1002.sortedSlot ranks1002 2=true :=
  by decide +kernel

private theorem ordered_3_1002 : ledger1002.sortedSlot ranks1002 3=true :=
  by decide +kernel

private theorem ordered_4_1002 : ledger1002.sortedSlot ranks1002 4=true :=
  by decide +kernel

private theorem ordered_5_1002 : ledger1002.sortedSlot ranks1002 5=true :=
  by decide +kernel

private theorem ordered_6_1002 : ledger1002.sortedSlot ranks1002 6=true :=
  by decide +kernel

private theorem ordered_7_1002 : ledger1002.sortedSlot ranks1002 7=true :=
  by decide +kernel

private theorem names_0_1002 : ledger1002.coveredSlot ranks1002 0=true :=
  by decide +kernel

private theorem names_1_1002 : ledger1002.coveredSlot ranks1002 1=true :=
  by decide +kernel

private theorem names_2_1002 : ledger1002.coveredSlot ranks1002 2=true :=
  by decide +kernel

private theorem names_3_1002 : ledger1002.coveredSlot ranks1002 3=true :=
  by decide +kernel

private theorem names_4_1002 : ledger1002.coveredSlot ranks1002 4=true :=
  by decide +kernel

private theorem names_5_1002 : ledger1002.coveredSlot ranks1002 5=true :=
  by decide +kernel

private theorem names_6_1002 : ledger1002.coveredSlot ranks1002 6=true :=
  by decide +kernel

private theorem names_7_1002 : ledger1002.coveredSlot ranks1002 7=true :=
  by decide +kernel

private theorem checkedSlots1002 : ledger1002.slotChecks ranks1002=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1002.sortedSlot ranks1002 u && ledger1002.coveredSlot ranks1002 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1002,names_0_1002⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1002,names_1_1002⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1002,names_2_1002⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1002,names_3_1002⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1002,names_4_1002⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1002,names_5_1002⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1002,names_6_1002⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1002,names_7_1002⟩)

private theorem pairs0_1002 : (List.finRange 8).all (ledger1002.rawTestPair ranks1002 0)=true :=
  by decide +kernel

private theorem pairs1_1002 : (List.finRange 8).all (ledger1002.rawTestPair ranks1002 1)=true :=
  by decide +kernel

private theorem pairs2_1002 : (List.finRange 8).all (ledger1002.rawTestPair ranks1002 2)=true :=
  by decide +kernel

private theorem pairs3_1002 : (List.finRange 8).all (ledger1002.rawTestPair ranks1002 3)=true :=
  by decide +kernel

private theorem pairs4_1002 : (List.finRange 8).all (ledger1002.rawTestPair ranks1002 4)=true :=
  by decide +kernel

private theorem pairs5_1002 : (List.finRange 8).all (ledger1002.rawTestPair ranks1002 5)=true :=
  by decide +kernel

private theorem pairs6_1002 : (List.finRange 8).all (ledger1002.rawTestPair ranks1002 6)=true :=
  by decide +kernel

private theorem pairs7_1002 : (List.finRange 8).all (ledger1002.rawTestPair ranks1002 7)=true :=
  by decide +kernel

private theorem tail_0_1002 : ledger1002.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1002 : ledger1002.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1002 : ledger1002.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1002 : ledger1002.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1002 : ledger1002.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1002 : ledger1002.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1002 : ledger1002.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1002 : ledger1002.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1002 : ledger1002.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1002 : ledger1002.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1002 : ledger1002.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1002 : ledger1002.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1002 : ledger1002.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1002 : ledger1002.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1002 : ledger1002.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1002 : ledger1002.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1002 : ledger1002.searchHeader ranks1002=true :=
  ledger1002.header_of_parts ranks1002 checkedSlots1002
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1002.rawTestPair ranks1002 u)) pairs0_1002 pairs1_1002 pairs2_1002 pairs3_1002 pairs4_1002 pairs5_1002 pairs6_1002 pairs7_1002)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1002.tailWindow) tail_0_1002 tail_1_1002 tail_2_1002 tail_3_1002 tail_4_1002 tail_5_1002 tail_6_1002 tail_7_1002 tail_8_1002 tail_9_1002 tail_10_1002 tail_11_1002 tail_12_1002 tail_13_1002 tail_14_1002 tail_15_1002)

theorem covered1002 : ledger1002.Certificate :=
  ledger1002.certificate_search ranks1002 checkedHeader1002 (by decide +kernel)

private theorem ordered_0_0996 : ledger0996.sortedSlot ranks0996 0=true :=
  by decide +kernel

private theorem ordered_1_0996 : ledger0996.sortedSlot ranks0996 1=true :=
  by decide +kernel

private theorem ordered_2_0996 : ledger0996.sortedSlot ranks0996 2=true :=
  by decide +kernel

private theorem ordered_3_0996 : ledger0996.sortedSlot ranks0996 3=true :=
  by decide +kernel

private theorem ordered_4_0996 : ledger0996.sortedSlot ranks0996 4=true :=
  by decide +kernel

private theorem ordered_5_0996 : ledger0996.sortedSlot ranks0996 5=true :=
  by decide +kernel

private theorem ordered_6_0996 : ledger0996.sortedSlot ranks0996 6=true :=
  by decide +kernel

private theorem ordered_7_0996 : ledger0996.sortedSlot ranks0996 7=true :=
  by decide +kernel

private theorem names_0_0996 : ledger0996.coveredSlot ranks0996 0=true :=
  by decide +kernel

private theorem names_1_0996 : ledger0996.coveredSlot ranks0996 1=true :=
  by decide +kernel

private theorem names_2_0996 : ledger0996.coveredSlot ranks0996 2=true :=
  by decide +kernel

private theorem names_3_0996 : ledger0996.coveredSlot ranks0996 3=true :=
  by decide +kernel

private theorem names_4_0996 : ledger0996.coveredSlot ranks0996 4=true :=
  by decide +kernel

private theorem names_5_0996 : ledger0996.coveredSlot ranks0996 5=true :=
  by decide +kernel

private theorem names_6_0996 : ledger0996.coveredSlot ranks0996 6=true :=
  by decide +kernel

private theorem names_7_0996 : ledger0996.coveredSlot ranks0996 7=true :=
  by decide +kernel

private theorem checkedSlots0996 : ledger0996.slotChecks ranks0996=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0996.sortedSlot ranks0996 u && ledger0996.coveredSlot ranks0996 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0996,names_0_0996⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0996,names_1_0996⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0996,names_2_0996⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0996,names_3_0996⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0996,names_4_0996⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0996,names_5_0996⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0996,names_6_0996⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0996,names_7_0996⟩)

private theorem pairs0_0996 : (List.finRange 8).all (ledger0996.rawTestPair ranks0996 0)=true :=
  by decide +kernel

private theorem pairs1_0996 : (List.finRange 8).all (ledger0996.rawTestPair ranks0996 1)=true :=
  by decide +kernel

private theorem pairs2_0996 : (List.finRange 8).all (ledger0996.rawTestPair ranks0996 2)=true :=
  by decide +kernel

private theorem pairs3_0996 : (List.finRange 8).all (ledger0996.rawTestPair ranks0996 3)=true :=
  by decide +kernel

private theorem pairs4_0996 : (List.finRange 8).all (ledger0996.rawTestPair ranks0996 4)=true :=
  by decide +kernel

private theorem pairs5_0996 : (List.finRange 8).all (ledger0996.rawTestPair ranks0996 5)=true :=
  by decide +kernel

private theorem pairs6_0996 : (List.finRange 8).all (ledger0996.rawTestPair ranks0996 6)=true :=
  by decide +kernel

private theorem pairs7_0996 : (List.finRange 8).all (ledger0996.rawTestPair ranks0996 7)=true :=
  by decide +kernel

private theorem tail_0_0996 : ledger0996.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0996 : ledger0996.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0996 : ledger0996.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0996 : ledger0996.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0996 : ledger0996.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0996 : ledger0996.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0996 : ledger0996.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0996 : ledger0996.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0996 : ledger0996.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0996 : ledger0996.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0996 : ledger0996.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0996 : ledger0996.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0996 : ledger0996.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0996 : ledger0996.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0996 : ledger0996.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0996 : ledger0996.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0996 : ledger0996.searchHeader ranks0996=true :=
  ledger0996.header_of_parts ranks0996 checkedSlots0996
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0996.rawTestPair ranks0996 u)) pairs0_0996 pairs1_0996 pairs2_0996 pairs3_0996 pairs4_0996 pairs5_0996 pairs6_0996 pairs7_0996)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0996.tailWindow) tail_0_0996 tail_1_0996 tail_2_0996 tail_3_0996 tail_4_0996 tail_5_0996 tail_6_0996 tail_7_0996 tail_8_0996 tail_9_0996 tail_10_0996 tail_11_0996 tail_12_0996 tail_13_0996 tail_14_0996 tail_15_0996)

private def state0996_0000 : PriceSearch.SearchPosition := ledger0996.rootPosition

private theorem verified0996_0000 : state0996_0000.Tested ledger0996 ranks0996 :=
  by decide +kernel

theorem covered0996 : ledger0996.Certificate :=
  ledger0996.certificate_search ranks0996 checkedHeader0996 verified0996_0000

private theorem ordered_0_0995 : ledger0995.sortedSlot ranks0995 0=true :=
  by decide +kernel

private theorem ordered_1_0995 : ledger0995.sortedSlot ranks0995 1=true :=
  by decide +kernel

private theorem ordered_2_0995 : ledger0995.sortedSlot ranks0995 2=true :=
  by decide +kernel

private theorem ordered_3_0995 : ledger0995.sortedSlot ranks0995 3=true :=
  by decide +kernel

private theorem ordered_4_0995 : ledger0995.sortedSlot ranks0995 4=true :=
  by decide +kernel

private theorem ordered_5_0995 : ledger0995.sortedSlot ranks0995 5=true :=
  by decide +kernel

private theorem ordered_6_0995 : ledger0995.sortedSlot ranks0995 6=true :=
  by decide +kernel

private theorem ordered_7_0995 : ledger0995.sortedSlot ranks0995 7=true :=
  by decide +kernel

private theorem names_0_0995 : ledger0995.coveredSlot ranks0995 0=true :=
  by decide +kernel

private theorem names_1_0995 : ledger0995.coveredSlot ranks0995 1=true :=
  by decide +kernel

private theorem names_2_0995 : ledger0995.coveredSlot ranks0995 2=true :=
  by decide +kernel

private theorem names_3_0995 : ledger0995.coveredSlot ranks0995 3=true :=
  by decide +kernel

private theorem names_4_0995 : ledger0995.coveredSlot ranks0995 4=true :=
  by decide +kernel

private theorem names_5_0995 : ledger0995.coveredSlot ranks0995 5=true :=
  by decide +kernel

private theorem names_6_0995 : ledger0995.coveredSlot ranks0995 6=true :=
  by decide +kernel

private theorem names_7_0995 : ledger0995.coveredSlot ranks0995 7=true :=
  by decide +kernel

private theorem checkedSlots0995 : ledger0995.slotChecks ranks0995=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0995.sortedSlot ranks0995 u && ledger0995.coveredSlot ranks0995 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0995,names_0_0995⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0995,names_1_0995⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0995,names_2_0995⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0995,names_3_0995⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0995,names_4_0995⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0995,names_5_0995⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0995,names_6_0995⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0995,names_7_0995⟩)

private theorem pairs0_0995 : (List.finRange 8).all (ledger0995.rawTestPair ranks0995 0)=true :=
  by decide +kernel

private theorem pairs1_0995 : (List.finRange 8).all (ledger0995.rawTestPair ranks0995 1)=true :=
  by decide +kernel

private theorem pairs2_0995 : (List.finRange 8).all (ledger0995.rawTestPair ranks0995 2)=true :=
  by decide +kernel

private theorem pairs3_0995 : (List.finRange 8).all (ledger0995.rawTestPair ranks0995 3)=true :=
  by decide +kernel

private theorem pairs4_0995 : (List.finRange 8).all (ledger0995.rawTestPair ranks0995 4)=true :=
  by decide +kernel

private theorem pairs5_0995 : (List.finRange 8).all (ledger0995.rawTestPair ranks0995 5)=true :=
  by decide +kernel

private theorem pairs6_0995 : (List.finRange 8).all (ledger0995.rawTestPair ranks0995 6)=true :=
  by decide +kernel

private theorem pairs7_0995 : (List.finRange 8).all (ledger0995.rawTestPair ranks0995 7)=true :=
  by decide +kernel

private theorem tail_0_0995 : ledger0995.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0995 : ledger0995.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0995 : ledger0995.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0995 : ledger0995.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0995 : ledger0995.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0995 : ledger0995.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0995 : ledger0995.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0995 : ledger0995.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0995 : ledger0995.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0995 : ledger0995.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0995 : ledger0995.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0995 : ledger0995.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0995 : ledger0995.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0995 : ledger0995.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0995 : ledger0995.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0995 : ledger0995.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0995 : ledger0995.searchHeader ranks0995=true :=
  ledger0995.header_of_parts ranks0995 checkedSlots0995
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0995.rawTestPair ranks0995 u)) pairs0_0995 pairs1_0995 pairs2_0995 pairs3_0995 pairs4_0995 pairs5_0995 pairs6_0995 pairs7_0995)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0995.tailWindow) tail_0_0995 tail_1_0995 tail_2_0995 tail_3_0995 tail_4_0995 tail_5_0995 tail_6_0995 tail_7_0995 tail_8_0995 tail_9_0995 tail_10_0995 tail_11_0995 tail_12_0995 tail_13_0995 tail_14_0995 tail_15_0995)

private def state0995_0000 : PriceSearch.SearchPosition := ledger0995.rootPosition

private theorem verified0995_0000 : state0995_0000.Tested ledger0995 ranks0995 :=
  by decide +kernel

theorem covered0995 : ledger0995.Certificate :=
  ledger0995.certificate_search ranks0995 checkedHeader0995 verified0995_0000

private theorem ordered_0_1001 : ledger1001.sortedSlot ranks1001 0=true :=
  by decide +kernel

private theorem ordered_1_1001 : ledger1001.sortedSlot ranks1001 1=true :=
  by decide +kernel

private theorem ordered_2_1001 : ledger1001.sortedSlot ranks1001 2=true :=
  by decide +kernel

private theorem ordered_3_1001 : ledger1001.sortedSlot ranks1001 3=true :=
  by decide +kernel

private theorem ordered_4_1001 : ledger1001.sortedSlot ranks1001 4=true :=
  by decide +kernel

private theorem ordered_5_1001 : ledger1001.sortedSlot ranks1001 5=true :=
  by decide +kernel

private theorem ordered_6_1001 : ledger1001.sortedSlot ranks1001 6=true :=
  by decide +kernel

private theorem ordered_7_1001 : ledger1001.sortedSlot ranks1001 7=true :=
  by decide +kernel

private theorem names_0_1001 : ledger1001.coveredSlot ranks1001 0=true :=
  by decide +kernel

private theorem names_1_1001 : ledger1001.coveredSlot ranks1001 1=true :=
  by decide +kernel

private theorem names_2_1001 : ledger1001.coveredSlot ranks1001 2=true :=
  by decide +kernel

private theorem names_3_1001 : ledger1001.coveredSlot ranks1001 3=true :=
  by decide +kernel

private theorem names_4_1001 : ledger1001.coveredSlot ranks1001 4=true :=
  by decide +kernel

private theorem names_5_1001 : ledger1001.coveredSlot ranks1001 5=true :=
  by decide +kernel

private theorem names_6_1001 : ledger1001.coveredSlot ranks1001 6=true :=
  by decide +kernel

private theorem names_7_1001 : ledger1001.coveredSlot ranks1001 7=true :=
  by decide +kernel

private theorem checkedSlots1001 : ledger1001.slotChecks ranks1001=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1001.sortedSlot ranks1001 u && ledger1001.coveredSlot ranks1001 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1001,names_0_1001⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1001,names_1_1001⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1001,names_2_1001⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1001,names_3_1001⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1001,names_4_1001⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1001,names_5_1001⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1001,names_6_1001⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1001,names_7_1001⟩)

private theorem pairs0_1001 : (List.finRange 8).all (ledger1001.rawTestPair ranks1001 0)=true :=
  by decide +kernel

private theorem pairs1_1001 : (List.finRange 8).all (ledger1001.rawTestPair ranks1001 1)=true :=
  by decide +kernel

private theorem pairs2_1001 : (List.finRange 8).all (ledger1001.rawTestPair ranks1001 2)=true :=
  by decide +kernel

private theorem pairs3_1001 : (List.finRange 8).all (ledger1001.rawTestPair ranks1001 3)=true :=
  by decide +kernel

private theorem pairs4_1001 : (List.finRange 8).all (ledger1001.rawTestPair ranks1001 4)=true :=
  by decide +kernel

private theorem pairs5_1001 : (List.finRange 8).all (ledger1001.rawTestPair ranks1001 5)=true :=
  by decide +kernel

private theorem pairs6_1001 : (List.finRange 8).all (ledger1001.rawTestPair ranks1001 6)=true :=
  by decide +kernel

private theorem pairs7_1001 : (List.finRange 8).all (ledger1001.rawTestPair ranks1001 7)=true :=
  by decide +kernel

private theorem tail_0_1001 : ledger1001.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1001 : ledger1001.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1001 : ledger1001.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1001 : ledger1001.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1001 : ledger1001.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1001 : ledger1001.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1001 : ledger1001.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1001 : ledger1001.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1001 : ledger1001.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1001 : ledger1001.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1001 : ledger1001.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1001 : ledger1001.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1001 : ledger1001.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1001 : ledger1001.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1001 : ledger1001.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1001 : ledger1001.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1001 : ledger1001.searchHeader ranks1001=true :=
  ledger1001.header_of_parts ranks1001 checkedSlots1001
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1001.rawTestPair ranks1001 u)) pairs0_1001 pairs1_1001 pairs2_1001 pairs3_1001 pairs4_1001 pairs5_1001 pairs6_1001 pairs7_1001)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1001.tailWindow) tail_0_1001 tail_1_1001 tail_2_1001 tail_3_1001 tail_4_1001 tail_5_1001 tail_6_1001 tail_7_1001 tail_8_1001 tail_9_1001 tail_10_1001 tail_11_1001 tail_12_1001 tail_13_1001 tail_14_1001 tail_15_1001)

private def state1001_0000 : PriceSearch.SearchPosition := ledger1001.rootPosition

private theorem verified1001_0000 : state1001_0000.Tested ledger1001 ranks1001 :=
  by decide +kernel

theorem covered1001 : ledger1001.Certificate :=
  ledger1001.certificate_search ranks1001 checkedHeader1001 verified1001_0000

private theorem ordered_0_0994 : ledger0994.sortedSlot ranks0994 0=true :=
  by decide +kernel

private theorem ordered_1_0994 : ledger0994.sortedSlot ranks0994 1=true :=
  by decide +kernel

private theorem ordered_2_0994 : ledger0994.sortedSlot ranks0994 2=true :=
  by decide +kernel

private theorem ordered_3_0994 : ledger0994.sortedSlot ranks0994 3=true :=
  by decide +kernel

private theorem ordered_4_0994 : ledger0994.sortedSlot ranks0994 4=true :=
  by decide +kernel

private theorem ordered_5_0994 : ledger0994.sortedSlot ranks0994 5=true :=
  by decide +kernel

private theorem ordered_6_0994 : ledger0994.sortedSlot ranks0994 6=true :=
  by decide +kernel

private theorem ordered_7_0994 : ledger0994.sortedSlot ranks0994 7=true :=
  by decide +kernel

private theorem names_0_0994 : ledger0994.coveredSlot ranks0994 0=true :=
  by decide +kernel

private theorem names_1_0994 : ledger0994.coveredSlot ranks0994 1=true :=
  by decide +kernel

private theorem names_2_0994 : ledger0994.coveredSlot ranks0994 2=true :=
  by decide +kernel

private theorem names_3_0994 : ledger0994.coveredSlot ranks0994 3=true :=
  by decide +kernel

private theorem names_4_0994 : ledger0994.coveredSlot ranks0994 4=true :=
  by decide +kernel

private theorem names_5_0994 : ledger0994.coveredSlot ranks0994 5=true :=
  by decide +kernel

private theorem names_6_0994 : ledger0994.coveredSlot ranks0994 6=true :=
  by decide +kernel

private theorem names_7_0994 : ledger0994.coveredSlot ranks0994 7=true :=
  by decide +kernel

private theorem checkedSlots0994 : ledger0994.slotChecks ranks0994=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0994.sortedSlot ranks0994 u && ledger0994.coveredSlot ranks0994 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0994,names_0_0994⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0994,names_1_0994⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0994,names_2_0994⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0994,names_3_0994⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0994,names_4_0994⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0994,names_5_0994⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0994,names_6_0994⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0994,names_7_0994⟩)

private theorem pairs0_0994 : (List.finRange 8).all (ledger0994.rawTestPair ranks0994 0)=true :=
  by decide +kernel

private theorem pairs1_0994 : (List.finRange 8).all (ledger0994.rawTestPair ranks0994 1)=true :=
  by decide +kernel

private theorem pairs2_0994 : (List.finRange 8).all (ledger0994.rawTestPair ranks0994 2)=true :=
  by decide +kernel

private theorem pairs3_0994 : (List.finRange 8).all (ledger0994.rawTestPair ranks0994 3)=true :=
  by decide +kernel

private theorem pairs4_0994 : (List.finRange 8).all (ledger0994.rawTestPair ranks0994 4)=true :=
  by decide +kernel

private theorem pairs5_0994 : (List.finRange 8).all (ledger0994.rawTestPair ranks0994 5)=true :=
  by decide +kernel

private theorem pairs6_0994 : (List.finRange 8).all (ledger0994.rawTestPair ranks0994 6)=true :=
  by decide +kernel

private theorem pairs7_0994 : (List.finRange 8).all (ledger0994.rawTestPair ranks0994 7)=true :=
  by decide +kernel

private theorem tail_0_0994 : ledger0994.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0994 : ledger0994.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0994 : ledger0994.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0994 : ledger0994.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0994 : ledger0994.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0994 : ledger0994.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0994 : ledger0994.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0994 : ledger0994.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0994 : ledger0994.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0994 : ledger0994.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0994 : ledger0994.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0994 : ledger0994.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0994 : ledger0994.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0994 : ledger0994.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0994 : ledger0994.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0994 : ledger0994.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0994 : ledger0994.searchHeader ranks0994=true :=
  ledger0994.header_of_parts ranks0994 checkedSlots0994
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0994.rawTestPair ranks0994 u)) pairs0_0994 pairs1_0994 pairs2_0994 pairs3_0994 pairs4_0994 pairs5_0994 pairs6_0994 pairs7_0994)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0994.tailWindow) tail_0_0994 tail_1_0994 tail_2_0994 tail_3_0994 tail_4_0994 tail_5_0994 tail_6_0994 tail_7_0994 tail_8_0994 tail_9_0994 tail_10_0994 tail_11_0994 tail_12_0994 tail_13_0994 tail_14_0994 tail_15_0994)

private def state0994_0000 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(4,1,4),(7,0,4)],[0,2,3,5,6],717225984⟩

private theorem verified0994_0000 : state0994_0000.Tested ledger0994 ranks0994 :=
  by decide +kernel

private def state0994_0001 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(4,1,3)],[0,2,3,5,6,7],456916992⟩

private theorem verified0994_0001 : state0994_0001.Tested ledger0994 ranks0994 :=
  by decide +kernel

private def state0994_0002 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,2)],[0,2,3,4,5,6,7],236716032⟩

private theorem verified0994_0002 : state0994_0002.Tested ledger0994 ranks0994 :=
  by decide +kernel

private def state0994_0003 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,1)],[0,2,3,4,5,6,7],256376832⟩

private def saved0994_0003 : PriceSearch.Saved ledger0994 ranks0994 :=
  PriceSearch.Saved.insert state0994_0001 verified0994_0001 (
    PriceSearch.Saved.insert state0994_0000 verified0994_0000 (
    PriceSearch.Saved.empty ledger0994 ranks0994))

private theorem verified0994_0003 : state0994_0003.Tested ledger0994 ranks0994 :=
  saved0994_0003.completes state0994_0003 (by decide +kernel)

private def state0994_0004 : PriceSearch.SearchPosition := ledger0994.rootPosition

private def saved0994_0004 : PriceSearch.Saved ledger0994 ranks0994 :=
  PriceSearch.Saved.insert state0994_0002 verified0994_0002 (
    PriceSearch.Saved.insert state0994_0003 verified0994_0003 (
    PriceSearch.Saved.empty ledger0994 ranks0994))

private theorem verified0994_0004 : state0994_0004.Tested ledger0994 ranks0994 :=
  saved0994_0004.completes state0994_0004 (by decide +kernel)

theorem covered0994 : ledger0994.Certificate :=
  ledger0994.certificate_search ranks0994 checkedHeader0994 verified0994_0004

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1003 : ledger1003.sortedSlot ranks1003 0=true :=
  by decide +kernel

private theorem ordered_1_1003 : ledger1003.sortedSlot ranks1003 1=true :=
  by decide +kernel

private theorem ordered_2_1003 : ledger1003.sortedSlot ranks1003 2=true :=
  by decide +kernel

private theorem ordered_3_1003 : ledger1003.sortedSlot ranks1003 3=true :=
  by decide +kernel

private theorem ordered_4_1003 : ledger1003.sortedSlot ranks1003 4=true :=
  by decide +kernel

private theorem ordered_5_1003 : ledger1003.sortedSlot ranks1003 5=true :=
  by decide +kernel

private theorem ordered_6_1003 : ledger1003.sortedSlot ranks1003 6=true :=
  by decide +kernel

private theorem ordered_7_1003 : ledger1003.sortedSlot ranks1003 7=true :=
  by decide +kernel

private theorem names_0_1003 : ledger1003.coveredSlot ranks1003 0=true :=
  by decide +kernel

private theorem names_1_1003 : ledger1003.coveredSlot ranks1003 1=true :=
  by decide +kernel

private theorem names_2_1003 : ledger1003.coveredSlot ranks1003 2=true :=
  by decide +kernel

private theorem names_3_1003 : ledger1003.coveredSlot ranks1003 3=true :=
  by decide +kernel

private theorem names_4_1003 : ledger1003.coveredSlot ranks1003 4=true :=
  by decide +kernel

private theorem names_5_1003 : ledger1003.coveredSlot ranks1003 5=true :=
  by decide +kernel

private theorem names_6_1003 : ledger1003.coveredSlot ranks1003 6=true :=
  by decide +kernel

private theorem names_7_1003 : ledger1003.coveredSlot ranks1003 7=true :=
  by decide +kernel

private theorem checkedSlots1003 : ledger1003.slotChecks ranks1003=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1003.sortedSlot ranks1003 u && ledger1003.coveredSlot ranks1003 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1003,names_0_1003⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1003,names_1_1003⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1003,names_2_1003⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1003,names_3_1003⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1003,names_4_1003⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1003,names_5_1003⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1003,names_6_1003⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1003,names_7_1003⟩)

private theorem pair0_4_1003 : ledger1003.rawTestPair ranks1003 0 4=true :=
  by decide +kernel

private theorem pairs0_1003 : (List.finRange 8).all (ledger1003.rawTestPair ranks1003 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1003.rawTestPair ranks1003 0)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair0_4_1003 (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_1003 : (List.finRange 8).all (ledger1003.rawTestPair ranks1003 1)=true :=
  by decide +kernel

private theorem pairs2_1003 : (List.finRange 8).all (ledger1003.rawTestPair ranks1003 2)=true :=
  by decide +kernel

private theorem pairs3_1003 : (List.finRange 8).all (ledger1003.rawTestPair ranks1003 3)=true :=
  by decide +kernel

private theorem pairs4_1003 : (List.finRange 8).all (ledger1003.rawTestPair ranks1003 4)=true :=
  by decide +kernel

private theorem pairs5_1003 : (List.finRange 8).all (ledger1003.rawTestPair ranks1003 5)=true :=
  by decide +kernel

private theorem pairs6_1003 : (List.finRange 8).all (ledger1003.rawTestPair ranks1003 6)=true :=
  by decide +kernel

private theorem pairs7_1003 : (List.finRange 8).all (ledger1003.rawTestPair ranks1003 7)=true :=
  by decide +kernel

private theorem tail_0_1003 : ledger1003.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1003 : ledger1003.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1003 : ledger1003.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1003 : ledger1003.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1003 : ledger1003.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1003 : ledger1003.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1003 : ledger1003.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1003 : ledger1003.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1003 : ledger1003.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1003 : ledger1003.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1003 : ledger1003.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1003 : ledger1003.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1003 : ledger1003.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1003 : ledger1003.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1003 : ledger1003.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1003 : ledger1003.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1003 : ledger1003.searchHeader ranks1003=true :=
  ledger1003.header_of_parts ranks1003 checkedSlots1003
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1003.rawTestPair ranks1003 u)) pairs0_1003 pairs1_1003 pairs2_1003 pairs3_1003 pairs4_1003 pairs5_1003 pairs6_1003 pairs7_1003)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1003.tailWindow) tail_0_1003 tail_1_1003 tail_2_1003 tail_3_1003 tail_4_1003 tail_5_1003 tail_6_1003 tail_7_1003 tail_8_1003 tail_9_1003 tail_10_1003 tail_11_1003 tail_12_1003 tail_13_1003 tail_14_1003 tail_15_1003)

private def state1003_0000 : PriceSearch.SearchPosition := ⟨2,9,[(6,1,2),(7,0,1),(1,0,4),(5,0,2),(2,1,4),(3,0,3)],[0,4],1358954496⟩

private theorem verified1003_0000 : state1003_0000.Tested ledger1003 ranks1003 :=
  by decide +kernel

private def state1003_0001 : PriceSearch.SearchPosition := ⟨5,9,[(6,1,2),(7,0,1),(1,0,4)],[0,2,3,4,5],702676992⟩

private def saved1003_0001 : PriceSearch.Saved ledger1003 ranks1003 :=
  PriceSearch.Saved.insert state1003_0000 verified1003_0000 (
    PriceSearch.Saved.empty ledger1003 ranks1003)

private theorem verified1003_0001 : state1003_0001.Tested ledger1003 ranks1003 :=
  saved1003_0001.completes state1003_0001 (by decide +kernel)

private def state1003_0002 : PriceSearch.SearchPosition := ⟨7,9,[(6,1,2)],[0,1,2,3,4,5,7],238682112⟩

private def saved1003_0002 : PriceSearch.Saved ledger1003 ranks1003 :=
  PriceSearch.Saved.insert state1003_0001 verified1003_0001 (
    PriceSearch.Saved.empty ledger1003 ranks1003)

private theorem verified1003_0002 : state1003_0002.Tested ledger1003 ranks1003 :=
  saved1003_0002.completes state1003_0002 (by decide +kernel)

private def state1003_0003 : PriceSearch.SearchPosition := ⟨7,9,[(6,1,4)],[0,1,2,3,4,5,7],217055232⟩

private theorem verified1003_0003 : state1003_0003.Tested ledger1003 ranks1003 :=
  by decide +kernel

private def state1003_0004 : PriceSearch.SearchPosition := ⟨7,9,[(6,1,3)],[0,1,2,3,4,5,7],217055232⟩

private theorem verified1003_0004 : state1003_0004.Tested ledger1003 ranks1003 :=
  by decide +kernel

private def state1003_0005 : PriceSearch.SearchPosition := ledger1003.rootPosition

private def saved1003_0005 : PriceSearch.Saved ledger1003 ranks1003 :=
  PriceSearch.Saved.insert state1003_0002 verified1003_0002 (
    PriceSearch.Saved.insert state1003_0003 verified1003_0003 (
    PriceSearch.Saved.insert state1003_0004 verified1003_0004 (
    PriceSearch.Saved.empty ledger1003 ranks1003)))

private theorem verified1003_0005 : state1003_0005.Tested ledger1003 ranks1003 :=
  saved1003_0005.completes state1003_0005 (by decide +kernel)

theorem covered1003 : ledger1003.Certificate :=
  ledger1003.certificate_search ranks1003 checkedHeader1003 verified1003_0005

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0998 : ledger0998.sortedSlot ranks0998 0=true :=
  by decide +kernel

private theorem ordered_1_0998 : ledger0998.sortedSlot ranks0998 1=true :=
  by decide +kernel

private theorem ordered_2_0998 : ledger0998.sortedSlot ranks0998 2=true :=
  by decide +kernel

private theorem ordered_3_0998 : ledger0998.sortedSlot ranks0998 3=true :=
  by decide +kernel

private theorem ordered_4_0998 : ledger0998.sortedSlot ranks0998 4=true :=
  by decide +kernel

private theorem ordered_5_0998 : ledger0998.sortedSlot ranks0998 5=true :=
  by decide +kernel

private theorem ordered_6_0998 : ledger0998.sortedSlot ranks0998 6=true :=
  by decide +kernel

private theorem ordered_7_0998 : ledger0998.sortedSlot ranks0998 7=true :=
  by decide +kernel

private theorem names_0_0998 : ledger0998.coveredSlot ranks0998 0=true :=
  by decide +kernel

private theorem names_1_0998 : ledger0998.coveredSlot ranks0998 1=true :=
  by decide +kernel

private theorem names_2_0998 : ledger0998.coveredSlot ranks0998 2=true :=
  by decide +kernel

private theorem names_3_0998 : ledger0998.coveredSlot ranks0998 3=true :=
  by decide +kernel

private theorem names_4_0998 : ledger0998.coveredSlot ranks0998 4=true :=
  by decide +kernel

private theorem names_5_0998 : ledger0998.coveredSlot ranks0998 5=true :=
  by decide +kernel

private theorem names_6_0998 : ledger0998.coveredSlot ranks0998 6=true :=
  by decide +kernel

private theorem names_7_0998 : ledger0998.coveredSlot ranks0998 7=true :=
  by decide +kernel

private theorem checkedSlots0998 : ledger0998.slotChecks ranks0998=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0998.sortedSlot ranks0998 u && ledger0998.coveredSlot ranks0998 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0998,names_0_0998⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0998,names_1_0998⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0998,names_2_0998⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0998,names_3_0998⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0998,names_4_0998⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0998,names_5_0998⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0998,names_6_0998⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0998,names_7_0998⟩)

private theorem pair0_2_0998 : ledger0998.rawTestPair ranks0998 0 2=true :=
  by decide +kernel

private theorem pair0_3_0998 : ledger0998.rawTestPair ranks0998 0 3=true :=
  by decide +kernel

private theorem pairs0_0998 : (List.finRange 8).all (ledger0998.rawTestPair ranks0998 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0998.rawTestPair ranks0998 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0998 pair0_3_0998 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0998 : (List.finRange 8).all (ledger0998.rawTestPair ranks0998 1)=true :=
  by decide +kernel

private theorem pairs2_0998 : (List.finRange 8).all (ledger0998.rawTestPair ranks0998 2)=true :=
  by decide +kernel

private theorem pairs3_0998 : (List.finRange 8).all (ledger0998.rawTestPair ranks0998 3)=true :=
  by decide +kernel

private theorem pairs4_0998 : (List.finRange 8).all (ledger0998.rawTestPair ranks0998 4)=true :=
  by decide +kernel

private theorem pairs5_0998 : (List.finRange 8).all (ledger0998.rawTestPair ranks0998 5)=true :=
  by decide +kernel

private theorem pairs6_0998 : (List.finRange 8).all (ledger0998.rawTestPair ranks0998 6)=true :=
  by decide +kernel

private theorem pairs7_0998 : (List.finRange 8).all (ledger0998.rawTestPair ranks0998 7)=true :=
  by decide +kernel

private theorem tail_0_0998 : ledger0998.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0998 : ledger0998.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0998 : ledger0998.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0998 : ledger0998.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0998 : ledger0998.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0998 : ledger0998.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0998 : ledger0998.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0998 : ledger0998.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0998 : ledger0998.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0998 : ledger0998.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0998 : ledger0998.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0998 : ledger0998.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0998 : ledger0998.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0998 : ledger0998.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0998 : ledger0998.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0998 : ledger0998.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0998 : ledger0998.searchHeader ranks0998=true :=
  ledger0998.header_of_parts ranks0998 checkedSlots0998
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0998.rawTestPair ranks0998 u)) pairs0_0998 pairs1_0998 pairs2_0998 pairs3_0998 pairs4_0998 pairs5_0998 pairs6_0998 pairs7_0998)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0998.tailWindow) tail_0_0998 tail_1_0998 tail_2_0998 tail_3_0998 tail_4_0998 tail_5_0998 tail_6_0998 tail_7_0998 tail_8_0998 tail_9_0998 tail_10_0998 tail_11_0998 tail_12_0998 tail_13_0998 tail_14_0998 tail_15_0998)

private def state0998_0000 : PriceSearch.SearchPosition := ⟨2,9,[(4,1,3),(3,0,1),(5,0,4),(7,0,3),(6,1,4),(1,0,2)],[0,2],1358954496⟩

private theorem verified0998_0000 : state0998_0000.Tested ledger0998 ranks0998 :=
  by decide +kernel

private def state0998_0001 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,3),(3,0,1),(5,0,4)],[0,1,2,6,7],702676992⟩

private def saved0998_0001 : PriceSearch.Saved ledger0998 ranks0998 :=
  PriceSearch.Saved.insert state0998_0000 verified0998_0000 (
    PriceSearch.Saved.empty ledger0998 ranks0998)

private theorem verified0998_0001 : state0998_0001.Tested ledger0998 ranks0998 :=
  saved0998_0001.completes state0998_0001 (by decide +kernel)

private def state0998_0002 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,3)],[0,1,2,3,5,6,7],238682112⟩

private def saved0998_0002 : PriceSearch.Saved ledger0998 ranks0998 :=
  PriceSearch.Saved.insert state0998_0001 verified0998_0001 (
    PriceSearch.Saved.empty ledger0998 ranks0998)

private theorem verified0998_0002 : state0998_0002.Tested ledger0998 ranks0998 :=
  saved0998_0002.completes state0998_0002 (by decide +kernel)

private def state0998_0003 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,4)],[0,1,2,3,5,6,7],217055232⟩

private theorem verified0998_0003 : state0998_0003.Tested ledger0998 ranks0998 :=
  by decide +kernel

private def state0998_0004 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,2)],[0,1,2,3,5,6,7],217055232⟩

private theorem verified0998_0004 : state0998_0004.Tested ledger0998 ranks0998 :=
  by decide +kernel

private def state0998_0005 : PriceSearch.SearchPosition := ledger0998.rootPosition

private def saved0998_0005 : PriceSearch.Saved ledger0998 ranks0998 :=
  PriceSearch.Saved.insert state0998_0002 verified0998_0002 (
    PriceSearch.Saved.insert state0998_0003 verified0998_0003 (
    PriceSearch.Saved.insert state0998_0004 verified0998_0004 (
    PriceSearch.Saved.empty ledger0998 ranks0998)))

private theorem verified0998_0005 : state0998_0005.Tested ledger0998 ranks0998 :=
  saved0998_0005.completes state0998_0005 (by decide +kernel)

theorem covered0998 : ledger0998.Certificate :=
  ledger0998.certificate_search ranks0998 checkedHeader0998 verified0998_0005

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0993 : ledger0993.sortedSlot ranks0993 0=true :=
  by decide +kernel

private theorem ordered_1_0993 : ledger0993.sortedSlot ranks0993 1=true :=
  by decide +kernel

private theorem ordered_2_0993 : ledger0993.sortedSlot ranks0993 2=true :=
  by decide +kernel

private theorem ordered_3_0993 : ledger0993.sortedSlot ranks0993 3=true :=
  by decide +kernel

private theorem ordered_4_0993 : ledger0993.sortedSlot ranks0993 4=true :=
  by decide +kernel

private theorem ordered_5_0993 : ledger0993.sortedSlot ranks0993 5=true :=
  by decide +kernel

private theorem ordered_6_0993 : ledger0993.sortedSlot ranks0993 6=true :=
  by decide +kernel

private theorem ordered_7_0993 : ledger0993.sortedSlot ranks0993 7=true :=
  by decide +kernel

private theorem names_0_0993 : ledger0993.coveredSlot ranks0993 0=true :=
  by decide +kernel

private theorem names_1_0993 : ledger0993.coveredSlot ranks0993 1=true :=
  by decide +kernel

private theorem names_2_0993 : ledger0993.coveredSlot ranks0993 2=true :=
  by decide +kernel

private theorem names_3_0993 : ledger0993.coveredSlot ranks0993 3=true :=
  by decide +kernel

private theorem names_4_0993 : ledger0993.coveredSlot ranks0993 4=true :=
  by decide +kernel

private theorem names_5_0993 : ledger0993.coveredSlot ranks0993 5=true :=
  by decide +kernel

private theorem names_6_0993 : ledger0993.coveredSlot ranks0993 6=true :=
  by decide +kernel

private theorem names_7_0993 : ledger0993.coveredSlot ranks0993 7=true :=
  by decide +kernel

private theorem checkedSlots0993 : ledger0993.slotChecks ranks0993=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0993.sortedSlot ranks0993 u && ledger0993.coveredSlot ranks0993 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0993,names_0_0993⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0993,names_1_0993⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0993,names_2_0993⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0993,names_3_0993⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0993,names_4_0993⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0993,names_5_0993⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0993,names_6_0993⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0993,names_7_0993⟩)

private theorem pairs0_0993 : (List.finRange 8).all (ledger0993.rawTestPair ranks0993 0)=true :=
  by decide +kernel

private theorem pairs1_0993 : (List.finRange 8).all (ledger0993.rawTestPair ranks0993 1)=true :=
  by decide +kernel

private theorem pairs2_0993 : (List.finRange 8).all (ledger0993.rawTestPair ranks0993 2)=true :=
  by decide +kernel

private theorem pairs3_0993 : (List.finRange 8).all (ledger0993.rawTestPair ranks0993 3)=true :=
  by decide +kernel

private theorem pairs4_0993 : (List.finRange 8).all (ledger0993.rawTestPair ranks0993 4)=true :=
  by decide +kernel

private theorem pairs5_0993 : (List.finRange 8).all (ledger0993.rawTestPair ranks0993 5)=true :=
  by decide +kernel

private theorem pairs6_0993 : (List.finRange 8).all (ledger0993.rawTestPair ranks0993 6)=true :=
  by decide +kernel

private theorem pairs7_0993 : (List.finRange 8).all (ledger0993.rawTestPair ranks0993 7)=true :=
  by decide +kernel

private theorem tail_0_0993 : ledger0993.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0993 : ledger0993.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0993 : ledger0993.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0993 : ledger0993.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0993 : ledger0993.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0993 : ledger0993.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0993 : ledger0993.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0993 : ledger0993.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0993 : ledger0993.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0993 : ledger0993.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0993 : ledger0993.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0993 : ledger0993.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0993 : ledger0993.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0993 : ledger0993.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0993 : ledger0993.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0993 : ledger0993.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0993 : ledger0993.searchHeader ranks0993=true :=
  ledger0993.header_of_parts ranks0993 checkedSlots0993
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0993.rawTestPair ranks0993 u)) pairs0_0993 pairs1_0993 pairs2_0993 pairs3_0993 pairs4_0993 pairs5_0993 pairs6_0993 pairs7_0993)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0993.tailWindow) tail_0_0993 tail_1_0993 tail_2_0993 tail_3_0993 tail_4_0993 tail_5_0993 tail_6_0993 tail_7_0993 tail_8_0993 tail_9_0993 tail_10_0993 tail_11_0993 tail_12_0993 tail_13_0993 tail_14_0993 tail_15_0993)

private def state0993_0000 : PriceSearch.SearchPosition := ⟨3,9,[(4,1,3),(3,0,1),(7,0,3),(1,0,2),(5,0,4)],[0,2,6],1134034944⟩

private theorem verified0993_0000 : state0993_0000.Tested ledger0993 ranks0993 :=
  by decide +kernel

private def state0993_0001 : PriceSearch.SearchPosition := ⟨4,9,[(4,1,3),(3,0,1),(7,0,3),(1,0,2)],[0,2,5,6],935460864⟩

private def saved0993_0001 : PriceSearch.Saved ledger0993 ranks0993 :=
  PriceSearch.Saved.insert state0993_0000 verified0993_0000 (
    PriceSearch.Saved.empty ledger0993 ranks0993)

private theorem verified0993_0001 : state0993_0001.Tested ledger0993 ranks0993 :=
  saved0993_0001.completes state0993_0001 (by decide +kernel)

private def state0993_0002 : PriceSearch.SearchPosition := ⟨4,10,[(4,1,3),(3,0,1),(7,0,3),(1,0,9)],[0,2,5,6],874512384⟩

private theorem verified0993_0002 : state0993_0002.Tested ledger0993 ranks0993 :=
  by decide +kernel

private def state0993_0003 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,3),(3,0,1),(7,0,3)],[0,1,2,5,6],701497344⟩

private def saved0993_0003 : PriceSearch.Saved ledger0993 ranks0993 :=
  PriceSearch.Saved.insert state0993_0001 verified0993_0001 (
    PriceSearch.Saved.insert state0993_0002 verified0993_0002 (
    PriceSearch.Saved.empty ledger0993 ranks0993))

private theorem verified0993_0003 : state0993_0003.Tested ledger0993 ranks0993 :=
  saved0993_0003.completes state0993_0003 (by decide +kernel)

private def state0993_0004 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,3),(3,0,1),(7,0,2)],[0,1,2,5,6],661389312⟩

private theorem verified0993_0004 : state0993_0004.Tested ledger0993 ranks0993 :=
  by decide +kernel

private def state0993_0005 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,3),(3,0,1),(7,0,4)],[0,1,2,5,6],661389312⟩

private theorem verified0993_0005 : state0993_0005.Tested ledger0993 ranks0993 :=
  by decide +kernel

private def state0993_0006 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,3),(3,0,1),(7,0,9)],[0,1,2,5,6],647430144⟩

private theorem verified0993_0006 : state0993_0006.Tested ledger0993 ranks0993 :=
  by decide +kernel

private def state0993_0007 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(3,0,1)],[0,1,2,5,6,7],482476032⟩

private def saved0993_0007 : PriceSearch.Saved ledger0993 ranks0993 :=
  PriceSearch.Saved.insert state0993_0003 verified0993_0003 (
    PriceSearch.Saved.insert state0993_0004 verified0993_0004 (
    PriceSearch.Saved.insert state0993_0005 verified0993_0005 (
    PriceSearch.Saved.insert state0993_0006 verified0993_0006 (
    PriceSearch.Saved.empty ledger0993 ranks0993))))

private theorem verified0993_0007 : state0993_0007.Tested ledger0993 ranks0993 :=
  saved0993_0007.completes state0993_0007 (by decide +kernel)

private def state0993_0008 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,2)],[0,1,2,3,5,6,7],230817792⟩

private theorem verified0993_0008 : state0993_0008.Tested ledger0993 ranks0993 :=
  by decide +kernel

private def state0993_0009 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,4)],[0,1,2,3,5,6,7],230817792⟩

private theorem verified0993_0009 : state0993_0009.Tested ledger0993 ranks0993 :=
  by decide +kernel

private def state0993_0010 : PriceSearch.SearchPosition := ⟨7,10,[(4,1,9)],[0,1,2,3,5,6,7],208207872⟩

private theorem verified0993_0010 : state0993_0010.Tested ledger0993 ranks0993 :=
  by decide +kernel

private def state0993_0011 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,3)],[0,1,2,3,5,6,7],238682112⟩

private def saved0993_0011 : PriceSearch.Saved ledger0993 ranks0993 :=
  PriceSearch.Saved.insert state0993_0007 verified0993_0007 (
    PriceSearch.Saved.empty ledger0993 ranks0993)

private theorem verified0993_0011 : state0993_0011.Tested ledger0993 ranks0993 :=
  saved0993_0011.completes state0993_0011 (by decide +kernel)

private def state0993_0012 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,8)],[0,1,2,3,5,6,7],203292672⟩

private theorem verified0993_0012 : state0993_0012.Tested ledger0993 ranks0993 :=
  by decide +kernel

private def state0993_0013 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,7)],[0,1,2,3,5,6,7],203292672⟩

private theorem verified0993_0013 : state0993_0013.Tested ledger0993 ranks0993 :=
  by decide +kernel

private def state0993_0014 : PriceSearch.SearchPosition := ledger0993.rootPosition

private def saved0993_0014 : PriceSearch.Saved ledger0993 ranks0993 :=
  PriceSearch.Saved.insert state0993_0008 verified0993_0008 (
    PriceSearch.Saved.insert state0993_0009 verified0993_0009 (
    PriceSearch.Saved.insert state0993_0010 verified0993_0010 (
    PriceSearch.Saved.insert state0993_0011 verified0993_0011 (
    PriceSearch.Saved.insert state0993_0012 verified0993_0012 (
    PriceSearch.Saved.insert state0993_0013 verified0993_0013 (
    PriceSearch.Saved.empty ledger0993 ranks0993))))))

private theorem verified0993_0014 : state0993_0014.Tested ledger0993 ranks0993 :=
  saved0993_0014.completes state0993_0014 (by decide +kernel)

theorem covered0993 : ledger0993.Certificate :=
  ledger0993.certificate_search ranks0993 checkedHeader0993 verified0993_0014

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1027 : ledger1027.sortedSlot ranks1027 0=true :=
  by decide +kernel

private theorem ordered_1_1027 : ledger1027.sortedSlot ranks1027 1=true :=
  by decide +kernel

private theorem ordered_2_1027 : ledger1027.sortedSlot ranks1027 2=true :=
  by decide +kernel

private theorem ordered_3_1027 : ledger1027.sortedSlot ranks1027 3=true :=
  by decide +kernel

private theorem ordered_4_1027 : ledger1027.sortedSlot ranks1027 4=true :=
  by decide +kernel

private theorem ordered_5_1027 : ledger1027.sortedSlot ranks1027 5=true :=
  by decide +kernel

private theorem ordered_6_1027 : ledger1027.sortedSlot ranks1027 6=true :=
  by decide +kernel

private theorem ordered_7_1027 : ledger1027.sortedSlot ranks1027 7=true :=
  by decide +kernel

private theorem names_0_1027 : ledger1027.coveredSlot ranks1027 0=true :=
  by decide +kernel

private theorem names_1_1027 : ledger1027.coveredSlot ranks1027 1=true :=
  by decide +kernel

private theorem names_2_1027 : ledger1027.coveredSlot ranks1027 2=true :=
  by decide +kernel

private theorem names_3_1027 : ledger1027.coveredSlot ranks1027 3=true :=
  by decide +kernel

private theorem names_4_1027 : ledger1027.coveredSlot ranks1027 4=true :=
  by decide +kernel

private theorem names_5_1027 : ledger1027.coveredSlot ranks1027 5=true :=
  by decide +kernel

private theorem names_6_1027 : ledger1027.coveredSlot ranks1027 6=true :=
  by decide +kernel

private theorem names_7_1027 : ledger1027.coveredSlot ranks1027 7=true :=
  by decide +kernel

private theorem checkedSlots1027 : ledger1027.slotChecks ranks1027=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1027.sortedSlot ranks1027 u && ledger1027.coveredSlot ranks1027 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1027,names_0_1027⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1027,names_1_1027⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1027,names_2_1027⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1027,names_3_1027⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1027,names_4_1027⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1027,names_5_1027⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1027,names_6_1027⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1027,names_7_1027⟩)

private theorem pair0_1_1027 : ledger1027.rawTestPair ranks1027 0 1=true :=
  by decide +kernel

private theorem pair0_2_1027 : ledger1027.rawTestPair ranks1027 0 2=true :=
  by decide +kernel

private theorem pair0_3_1027 : ledger1027.rawTestPair ranks1027 0 3=true :=
  by decide +kernel

private theorem pair0_4_1027 : ledger1027.rawTestPair ranks1027 0 4=true :=
  by decide +kernel

private theorem pair0_5_1027 : ledger1027.rawTestPair ranks1027 0 5=true :=
  by decide +kernel

private theorem pair0_6_1027 : ledger1027.rawTestPair ranks1027 0 6=true :=
  by decide +kernel

private theorem pair0_7_1027 : ledger1027.rawTestPair ranks1027 0 7=true :=
  by decide +kernel

private theorem pairs0_1027 : (List.finRange 8).all (ledger1027.rawTestPair ranks1027 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1027.rawTestPair ranks1027 0)
    (by decide +kernel) pair0_1_1027 pair0_2_1027 pair0_3_1027 pair0_4_1027 pair0_5_1027 pair0_6_1027 pair0_7_1027

private theorem pairs1_1027 : (List.finRange 8).all (ledger1027.rawTestPair ranks1027 1)=true :=
  by decide +kernel

private theorem pairs2_1027 : (List.finRange 8).all (ledger1027.rawTestPair ranks1027 2)=true :=
  by decide +kernel

private theorem pairs3_1027 : (List.finRange 8).all (ledger1027.rawTestPair ranks1027 3)=true :=
  by decide +kernel

private theorem pairs4_1027 : (List.finRange 8).all (ledger1027.rawTestPair ranks1027 4)=true :=
  by decide +kernel

private theorem pairs5_1027 : (List.finRange 8).all (ledger1027.rawTestPair ranks1027 5)=true :=
  by decide +kernel

private theorem pairs6_1027 : (List.finRange 8).all (ledger1027.rawTestPair ranks1027 6)=true :=
  by decide +kernel

private theorem pairs7_1027 : (List.finRange 8).all (ledger1027.rawTestPair ranks1027 7)=true :=
  by decide +kernel

private theorem tail_0_1027 : ledger1027.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1027 : ledger1027.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1027 : ledger1027.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1027 : ledger1027.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1027 : ledger1027.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1027 : ledger1027.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1027 : ledger1027.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1027 : ledger1027.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1027 : ledger1027.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1027 : ledger1027.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1027 : ledger1027.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1027 : ledger1027.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1027 : ledger1027.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1027 : ledger1027.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1027 : ledger1027.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1027 : ledger1027.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1027 : ledger1027.searchHeader ranks1027=true :=
  ledger1027.header_of_parts ranks1027 checkedSlots1027
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1027.rawTestPair ranks1027 u)) pairs0_1027 pairs1_1027 pairs2_1027 pairs3_1027 pairs4_1027 pairs5_1027 pairs6_1027 pairs7_1027)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1027.tailWindow) tail_0_1027 tail_1_1027 tail_2_1027 tail_3_1027 tail_4_1027 tail_5_1027 tail_6_1027 tail_7_1027 tail_8_1027 tail_9_1027 tail_10_1027 tail_11_1027 tail_12_1027 tail_13_1027 tail_14_1027 tail_15_1027)

private def state1027_0000 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(4,1,3),(5,0,4)],[0,2,6,7],914571264⟩

private theorem verified1027_0000 : state1027_0000.Tested ledger1027 ranks1027 :=
  by decide +kernel

private def state1027_0001 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,3)],[0,2,5,6,7],713048064⟩

private def saved1027_0001 : PriceSearch.Saved ledger1027 ranks1027 :=
  PriceSearch.Saved.insert state1027_0000 verified1027_0000 (
    PriceSearch.Saved.empty ledger1027 ranks1027)

private theorem verified1027_0001 : state1027_0001.Tested ledger1027 ranks1027 :=
  saved1027_0001.completes state1027_0001 (by decide +kernel)

private def state1027_0002 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],487231488⟩

private def saved1027_0002 : PriceSearch.Saved ledger1027 ranks1027 :=
  PriceSearch.Saved.insert state1027_0001 verified1027_0001 (
    PriceSearch.Saved.empty ledger1027 ranks1027)

private theorem verified1027_0002 : state1027_0002.Tested ledger1027 ranks1027 :=
  saved1027_0002.completes state1027_0002 (by decide +kernel)

private def state1027_0003 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,10)],[0,2,4,5,6,7],434601984⟩

private theorem verified1027_0003 : state1027_0003.Tested ledger1027 ranks1027 :=
  by decide +kernel

private def state1027_0004 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],434601984⟩

private theorem verified1027_0004 : state1027_0004.Tested ledger1027 ranks1027 :=
  by decide +kernel

private def state1027_0005 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],434601984⟩

private theorem verified1027_0005 : state1027_0005.Tested ledger1027 ranks1027 :=
  by decide +kernel

private def state1027_0006 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],255516672⟩

private def saved1027_0006 : PriceSearch.Saved ledger1027 ranks1027 :=
  PriceSearch.Saved.insert state1027_0002 verified1027_0002 (
    PriceSearch.Saved.insert state1027_0003 verified1027_0003 (
    PriceSearch.Saved.insert state1027_0004 verified1027_0004 (
    PriceSearch.Saved.insert state1027_0005 verified1027_0005 (
    PriceSearch.Saved.empty ledger1027 ranks1027))))

private theorem verified1027_0006 : state1027_0006.Tested ledger1027 ranks1027 :=
  saved1027_0006.completes state1027_0006 (by decide +kernel)

private def state1027_0007 : PriceSearch.SearchPosition := ledger1027.rootPosition

private def saved1027_0007 : PriceSearch.Saved ledger1027 ranks1027 :=
  PriceSearch.Saved.insert state1027_0006 verified1027_0006 (
    PriceSearch.Saved.empty ledger1027 ranks1027)

private theorem verified1027_0007 : state1027_0007.Tested ledger1027 ranks1027 :=
  saved1027_0007.completes state1027_0007 (by decide +kernel)

theorem covered1027 : ledger1027.Certificate :=
  ledger1027.certificate_search ranks1027 checkedHeader1027 verified1027_0007

end Levine.BookPair.PriceChecks
