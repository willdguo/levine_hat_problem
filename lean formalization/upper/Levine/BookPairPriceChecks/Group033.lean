import Levine.BookPairPriceData.Part049
import Levine.BookPairPriceData.Part050
import Levine.BookPairPriceData.Part052
import Levine.BookPairPriceData.Part055
import Levine.BookPairPriceData.Part058
import Levine.BookPairPriceRankData.Part049
import Levine.BookPairPriceRankData.Part050
import Levine.BookPairPriceRankData.Part052
import Levine.BookPairPriceRankData.Part055
import Levine.BookPairPriceRankData.Part058
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1378 : ledger1378.sortedSlot ranks1378 0=true :=
  by decide +kernel

private theorem ordered_1_1378 : ledger1378.sortedSlot ranks1378 1=true :=
  by decide +kernel

private theorem ordered_2_1378 : ledger1378.sortedSlot ranks1378 2=true :=
  by decide +kernel

private theorem ordered_3_1378 : ledger1378.sortedSlot ranks1378 3=true :=
  by decide +kernel

private theorem ordered_4_1378 : ledger1378.sortedSlot ranks1378 4=true :=
  by decide +kernel

private theorem ordered_5_1378 : ledger1378.sortedSlot ranks1378 5=true :=
  by decide +kernel

private theorem ordered_6_1378 : ledger1378.sortedSlot ranks1378 6=true :=
  by decide +kernel

private theorem ordered_7_1378 : ledger1378.sortedSlot ranks1378 7=true :=
  by decide +kernel

private theorem names_0_1378 : ledger1378.coveredSlot ranks1378 0=true :=
  by decide +kernel

private theorem names_1_1378 : ledger1378.coveredSlot ranks1378 1=true :=
  by decide +kernel

private theorem names_2_1378 : ledger1378.coveredSlot ranks1378 2=true :=
  by decide +kernel

private theorem names_3_1378 : ledger1378.coveredSlot ranks1378 3=true :=
  by decide +kernel

private theorem names_4_1378 : ledger1378.coveredSlot ranks1378 4=true :=
  by decide +kernel

private theorem names_5_1378 : ledger1378.coveredSlot ranks1378 5=true :=
  by decide +kernel

private theorem names_6_1378 : ledger1378.coveredSlot ranks1378 6=true :=
  by decide +kernel

private theorem names_7_1378 : ledger1378.coveredSlot ranks1378 7=true :=
  by decide +kernel

private theorem checkedSlots1378 : ledger1378.slotChecks ranks1378=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1378.sortedSlot ranks1378 u && ledger1378.coveredSlot ranks1378 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1378,names_0_1378⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1378,names_1_1378⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1378,names_2_1378⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1378,names_3_1378⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1378,names_4_1378⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1378,names_5_1378⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1378,names_6_1378⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1378,names_7_1378⟩)

private theorem pair0_1_1378 : ledger1378.rawTestPair ranks1378 0 1=true :=
  by decide +kernel

private theorem pair0_2_1378 : ledger1378.rawTestPair ranks1378 0 2=true :=
  by decide +kernel

private theorem pair0_3_1378 : ledger1378.rawTestPair ranks1378 0 3=true :=
  by decide +kernel

private theorem pair0_4_1378 : ledger1378.rawTestPair ranks1378 0 4=true :=
  by decide +kernel

private theorem pair0_5_1378 : ledger1378.rawTestPair ranks1378 0 5=true :=
  by decide +kernel

private theorem pair0_6_1378 : ledger1378.rawTestPair ranks1378 0 6=true :=
  by decide +kernel

private theorem pair0_7_1378 : ledger1378.rawTestPair ranks1378 0 7=true :=
  by decide +kernel

private theorem pairs0_1378 : (List.finRange 8).all (ledger1378.rawTestPair ranks1378 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1378.rawTestPair ranks1378 0)
    (by decide +kernel) pair0_1_1378 pair0_2_1378 pair0_3_1378 pair0_4_1378 pair0_5_1378 pair0_6_1378 pair0_7_1378

private theorem pairs1_1378 : (List.finRange 8).all (ledger1378.rawTestPair ranks1378 1)=true :=
  by decide +kernel

private theorem pairs2_1378 : (List.finRange 8).all (ledger1378.rawTestPair ranks1378 2)=true :=
  by decide +kernel

private theorem pairs3_1378 : (List.finRange 8).all (ledger1378.rawTestPair ranks1378 3)=true :=
  by decide +kernel

private theorem pairs4_1378 : (List.finRange 8).all (ledger1378.rawTestPair ranks1378 4)=true :=
  by decide +kernel

private theorem pairs5_1378 : (List.finRange 8).all (ledger1378.rawTestPair ranks1378 5)=true :=
  by decide +kernel

private theorem pairs6_1378 : (List.finRange 8).all (ledger1378.rawTestPair ranks1378 6)=true :=
  by decide +kernel

private theorem pairs7_1378 : (List.finRange 8).all (ledger1378.rawTestPair ranks1378 7)=true :=
  by decide +kernel

private theorem tail_0_1378 : ledger1378.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1378 : ledger1378.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1378 : ledger1378.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1378 : ledger1378.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1378 : ledger1378.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1378 : ledger1378.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1378 : ledger1378.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1378 : ledger1378.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1378 : ledger1378.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1378 : ledger1378.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1378 : ledger1378.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1378 : ledger1378.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1378 : ledger1378.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1378 : ledger1378.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1378 : ledger1378.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1378 : ledger1378.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1378 : ledger1378.searchHeader ranks1378=true :=
  ledger1378.header_of_parts ranks1378 checkedSlots1378
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1378.rawTestPair ranks1378 u)) pairs0_1378 pairs1_1378 pairs2_1378 pairs3_1378 pairs4_1378 pairs5_1378 pairs6_1378 pairs7_1378)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1378.tailWindow) tail_0_1378 tail_1_1378 tail_2_1378 tail_3_1378 tail_4_1378 tail_5_1378 tail_6_1378 tail_7_1378 tail_8_1378 tail_9_1378 tail_10_1378 tail_11_1378 tail_12_1378 tail_13_1378 tail_14_1378 tail_15_1378)

private def state1378_0000 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1166426112⟩

private theorem verified1378_0000 : state1378_0000.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0001 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],970801152⟩

private def saved1378_0001 : PriceSearch.Saved ledger1378 ranks1378 :=
  PriceSearch.Saved.insert state1378_0000 verified1378_0000 (
    PriceSearch.Saved.empty ledger1378 ranks1378)

private theorem verified1378_0001 : state1378_0001.Tested ledger1378 ranks1378 :=
  saved1378_0001.completes state1378_0001 (by decide +kernel)

private def state1378_0002 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10)],[0,5,6,7],915468288⟩

private theorem verified1378_0002 : state1378_0002.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0003 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7)],[0,5,6,7],911106048⟩

private theorem verified1378_0003 : state1378_0003.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0004 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],911720448⟩

private theorem verified1378_0004 : state1378_0004.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0005 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9)],[0,5,6,7],911720448⟩

private theorem verified1378_0005 : state1378_0005.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0006 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,2)],[0,5,6,7],910123008⟩

private theorem verified1378_0006 : state1378_0006.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0007 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,4)],[0,5,6,7],909017088⟩

private theorem verified1378_0007 : state1378_0007.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0008 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5)],[0,5,6,7],914055168⟩

private theorem verified1378_0008 : state1378_0008.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0009 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,6)],[0,5,6,7],901275648⟩

private theorem verified1378_0009 : state1378_0009.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0010 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,2)],[0,4,5,6,7],748142592⟩

private def saved1378_0010 : PriceSearch.Saved ledger1378 ranks1378 :=
  PriceSearch.Saved.insert state1378_0001 verified1378_0001 (
    PriceSearch.Saved.insert state1378_0002 verified1378_0002 (
    PriceSearch.Saved.insert state1378_0003 verified1378_0003 (
    PriceSearch.Saved.insert state1378_0004 verified1378_0004 (
    PriceSearch.Saved.insert state1378_0005 verified1378_0005 (
    PriceSearch.Saved.insert state1378_0006 verified1378_0006 (
    PriceSearch.Saved.insert state1378_0007 verified1378_0007 (
    PriceSearch.Saved.insert state1378_0008 verified1378_0008 (
    PriceSearch.Saved.insert state1378_0009 verified1378_0009 (
    PriceSearch.Saved.empty ledger1378 ranks1378)))))))))

private theorem verified1378_0010 : state1378_0010.Tested ledger1378 ranks1378 :=
  saved1378_0010.completes state1378_0010 (by decide +kernel)

private def state1378_0011 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,10)],[0,4,5,6,7],688361472⟩

private theorem verified1378_0011 : state1378_0011.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0012 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,5)],[0,4,5,6,7],685473792⟩

private theorem verified1378_0012 : state1378_0012.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0013 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,6)],[0,4,5,6,7],685473792⟩

private theorem verified1378_0013 : state1378_0013.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0014 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,3)],[0,4,5,6,7],687194112⟩

private theorem verified1378_0014 : state1378_0014.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0015 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,8)],[0,4,5,6,7],684367872⟩

private theorem verified1378_0015 : state1378_0015.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0016 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,9)],[0,4,5,6,7],684367872⟩

private theorem verified1378_0016 : state1378_0016.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0017 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,4)],[0,4,5,6,7],687194112⟩

private theorem verified1378_0017 : state1378_0017.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0018 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,7)],[0,4,5,6,7],674414592⟩

private theorem verified1378_0018 : state1378_0018.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0019 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,0)],[0,4,5,6,7],665616384⟩

private theorem verified1378_0019 : state1378_0019.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0020 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,10,2)],[0,4,5,6,7],638840832⟩

private theorem verified1378_0020 : state1378_0020.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0021 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,8,2)],[0,4,5,6,7],634109952⟩

private theorem verified1378_0021 : state1378_0021.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0022 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,9,2)],[0,4,5,6,7],634109952⟩

private theorem verified1378_0022 : state1378_0022.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0023 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,3,2)],[0,4,5,6,7],632512512⟩

private theorem verified1378_0023 : state1378_0023.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0024 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,4,2)],[0,4,5,6,7],632512512⟩

private theorem verified1378_0024 : state1378_0024.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0025 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,2)],[0,4,5,6,7],688361472⟩

private theorem verified1378_0025 : state1378_0025.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0026 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,10),(2,1,11)],[0,4,5,6,7],636678144⟩

private theorem verified1378_0026 : state1378_0026.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0027 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,10)],[0,4,5,6,7],649027584⟩

private theorem verified1378_0027 : state1378_0027.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0028 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,2)],[0,4,5,6,7],687194112⟩

private theorem verified1378_0028 : state1378_0028.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0029 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,1,2)],[0,4,5,6,7],687194112⟩

private theorem verified1378_0029 : state1378_0029.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0030 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(5,0,4)],[0,2,4,6,7],681172992⟩

private theorem verified1378_0030 : state1378_0030.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0031 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(5,0,4)],[0,2,4,6,7],683876352⟩

private theorem verified1378_0031 : state1378_0031.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0032 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(5,0,4)],[0,2,4,6,7],681787392⟩

private theorem verified1378_0032 : state1378_0032.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0033 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(5,0,4)],[0,2,4,6,7],681787392⟩

private theorem verified1378_0033 : state1378_0033.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0034 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,10)],[0,2,4,5,6,7],461279232⟩

private def saved1378_0034 : PriceSearch.Saved ledger1378 ranks1378 :=
  PriceSearch.Saved.insert state1378_0025 verified1378_0025 (
    PriceSearch.Saved.insert state1378_0026 verified1378_0026 (
    PriceSearch.Saved.insert state1378_0027 verified1378_0027 (
    PriceSearch.Saved.empty ledger1378 ranks1378)))

private theorem verified1378_0034 : state1378_0034.Tested ledger1378 ranks1378 :=
  saved1378_0034.completes state1378_0034 (by decide +kernel)

private def state1378_0035 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],459988992⟩

private def saved1378_0035 : PriceSearch.Saved ledger1378 ranks1378 :=
  PriceSearch.Saved.insert state1378_0028 verified1378_0028 (
    PriceSearch.Saved.empty ledger1378 ranks1378)

private theorem verified1378_0035 : state1378_0035.Tested ledger1378 ranks1378 :=
  saved1378_0035.completes state1378_0035 (by decide +kernel)

private def state1378_0036 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],509018112⟩

private def saved1378_0036 : PriceSearch.Saved ledger1378 ranks1378 :=
  PriceSearch.Saved.insert state1378_0010 verified1378_0010 (
    PriceSearch.Saved.insert state1378_0011 verified1378_0011 (
    PriceSearch.Saved.insert state1378_0012 verified1378_0012 (
    PriceSearch.Saved.insert state1378_0013 verified1378_0013 (
    PriceSearch.Saved.insert state1378_0014 verified1378_0014 (
    PriceSearch.Saved.insert state1378_0015 verified1378_0015 (
    PriceSearch.Saved.insert state1378_0016 verified1378_0016 (
    PriceSearch.Saved.insert state1378_0017 verified1378_0017 (
    PriceSearch.Saved.insert state1378_0018 verified1378_0018 (
    PriceSearch.Saved.insert state1378_0019 verified1378_0019 (
    PriceSearch.Saved.insert state1378_0020 verified1378_0020 (
    PriceSearch.Saved.insert state1378_0021 verified1378_0021 (
    PriceSearch.Saved.insert state1378_0022 verified1378_0022 (
    PriceSearch.Saved.insert state1378_0023 verified1378_0023 (
    PriceSearch.Saved.insert state1378_0024 verified1378_0024 (
    PriceSearch.Saved.empty ledger1378 ranks1378)))))))))))))))

private theorem verified1378_0036 : state1378_0036.Tested ledger1378 ranks1378 :=
  saved1378_0036.completes state1378_0036 (by decide +kernel)

private def state1378_0037 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],459988992⟩

private def saved1378_0037 : PriceSearch.Saved ledger1378 ranks1378 :=
  PriceSearch.Saved.insert state1378_0029 verified1378_0029 (
    PriceSearch.Saved.empty ledger1378 ranks1378)

private theorem verified1378_0037 : state1378_0037.Tested ledger1378 ranks1378 :=
  saved1378_0037.completes state1378_0037 (by decide +kernel)

private def state1378_0038 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],458268672⟩

private def saved1378_0038 : PriceSearch.Saved ledger1378 ranks1378 :=
  PriceSearch.Saved.insert state1378_0031 verified1378_0031 (
    PriceSearch.Saved.empty ledger1378 ranks1378)

private theorem verified1378_0038 : state1378_0038.Tested ledger1378 ranks1378 :=
  saved1378_0038.completes state1378_0038 (by decide +kernel)

private def state1378_0039 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],457162752⟩

private def saved1378_0039 : PriceSearch.Saved ledger1378 ranks1378 :=
  PriceSearch.Saved.insert state1378_0032 verified1378_0032 (
    PriceSearch.Saved.empty ledger1378 ranks1378)

private theorem verified1378_0039 : state1378_0039.Tested ledger1378 ranks1378 :=
  saved1378_0039.completes state1378_0039 (by decide +kernel)

private def state1378_0040 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],457162752⟩

private def saved1378_0040 : PriceSearch.Saved ledger1378 ranks1378 :=
  PriceSearch.Saved.insert state1378_0033 verified1378_0033 (
    PriceSearch.Saved.empty ledger1378 ranks1378)

private theorem verified1378_0040 : state1378_0040.Tested ledger1378 ranks1378 :=
  saved1378_0040.completes state1378_0040 (by decide +kernel)

private def state1378_0041 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],446717952⟩

private theorem verified1378_0041 : state1378_0041.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0042 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],458268672⟩

private def saved1378_0042 : PriceSearch.Saved ledger1378 ranks1378 :=
  PriceSearch.Saved.insert state1378_0030 verified1378_0030 (
    PriceSearch.Saved.empty ledger1378 ranks1378)

private theorem verified1378_0042 : state1378_0042.Tested ledger1378 ranks1378 :=
  saved1378_0042.completes state1378_0042 (by decide +kernel)

private def state1378_0043 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],454754304⟩

private theorem verified1378_0043 : state1378_0043.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0044 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,2)],[0,2,4,5,6,7],401805312⟩

private theorem verified1378_0044 : state1378_0044.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0045 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,1,2)],[0,2,4,5,6,7],383188992⟩

private theorem verified1378_0045 : state1378_0045.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0046 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,2)],[0,2,4,5,6,7],394371072⟩

private theorem verified1378_0046 : state1378_0046.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0047 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,8,2)],[0,2,4,5,6,7],397197312⟩

private theorem verified1378_0047 : state1378_0047.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0048 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,2)],[0,2,4,5,6,7],397197312⟩

private theorem verified1378_0048 : state1378_0048.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0049 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,3,2)],[0,2,4,5,6,7],395599872⟩

private theorem verified1378_0049 : state1378_0049.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0050 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,2)],[0,2,4,5,6,7],395599872⟩

private theorem verified1378_0050 : state1378_0050.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0051 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,5,2)],[0,2,4,5,6,7],394125312⟩

private theorem verified1378_0051 : state1378_0051.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0052 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,6,2)],[0,2,4,5,6,7],394125312⟩

private theorem verified1378_0052 : state1378_0052.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0053 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,1)],[0,2,4,5,6,7],353329152⟩

private theorem verified1378_0053 : state1378_0053.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0054 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,7,10)],[0,2,4,5,6,7],350380032⟩

private theorem verified1378_0054 : state1378_0054.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0055 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,8)],[0,2,4,5,6,7],351363072⟩

private theorem verified1378_0055 : state1378_0055.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0056 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,9)],[0,2,4,5,6,7],351363072⟩

private theorem verified1378_0056 : state1378_0056.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0057 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,5)],[0,2,4,5,6,7],347676672⟩

private theorem verified1378_0057 : state1378_0057.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0058 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,6)],[0,2,4,5,6,7],347676672⟩

private theorem verified1378_0058 : state1378_0058.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0059 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,3)],[0,2,4,5,6,7],349396992⟩

private theorem verified1378_0059 : state1378_0059.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0060 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,4)],[0,2,4,5,6,7],349396992⟩

private theorem verified1378_0060 : state1378_0060.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0061 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,5)],[0,2,4,5,6,7],348413952⟩

private theorem verified1378_0061 : state1378_0061.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0062 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,6)],[0,2,4,5,6,7],348413952⟩

private theorem verified1378_0062 : state1378_0062.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0063 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,1)],[0,2,4,5,6,7],350748672⟩

private theorem verified1378_0063 : state1378_0063.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0064 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,3,1)],[0,2,4,5,6,7],348782592⟩

private theorem verified1378_0064 : state1378_0064.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0065 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,1)],[0,2,4,5,6,7],348782592⟩

private theorem verified1378_0065 : state1378_0065.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0066 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],271613952⟩

private def saved1378_0066 : PriceSearch.Saved ledger1378 ranks1378 :=
  PriceSearch.Saved.insert state1378_0034 verified1378_0034 (
    PriceSearch.Saved.insert state1378_0035 verified1378_0035 (
    PriceSearch.Saved.insert state1378_0036 verified1378_0036 (
    PriceSearch.Saved.insert state1378_0037 verified1378_0037 (
    PriceSearch.Saved.insert state1378_0038 verified1378_0038 (
    PriceSearch.Saved.insert state1378_0039 verified1378_0039 (
    PriceSearch.Saved.insert state1378_0040 verified1378_0040 (
    PriceSearch.Saved.insert state1378_0041 verified1378_0041 (
    PriceSearch.Saved.insert state1378_0042 verified1378_0042 (
    PriceSearch.Saved.insert state1378_0043 verified1378_0043 (
    PriceSearch.Saved.insert state1378_0044 verified1378_0044 (
    PriceSearch.Saved.insert state1378_0045 verified1378_0045 (
    PriceSearch.Saved.insert state1378_0046 verified1378_0046 (
    PriceSearch.Saved.insert state1378_0047 verified1378_0047 (
    PriceSearch.Saved.insert state1378_0048 verified1378_0048 (
    PriceSearch.Saved.insert state1378_0049 verified1378_0049 (
    PriceSearch.Saved.insert state1378_0050 verified1378_0050 (
    PriceSearch.Saved.insert state1378_0051 verified1378_0051 (
    PriceSearch.Saved.insert state1378_0052 verified1378_0052 (
    PriceSearch.Saved.insert state1378_0053 verified1378_0053 (
    PriceSearch.Saved.insert state1378_0054 verified1378_0054 (
    PriceSearch.Saved.insert state1378_0055 verified1378_0055 (
    PriceSearch.Saved.insert state1378_0056 verified1378_0056 (
    PriceSearch.Saved.insert state1378_0057 verified1378_0057 (
    PriceSearch.Saved.insert state1378_0058 verified1378_0058 (
    PriceSearch.Saved.insert state1378_0059 verified1378_0059 (
    PriceSearch.Saved.insert state1378_0060 verified1378_0060 (
    PriceSearch.Saved.insert state1378_0061 verified1378_0061 (
    PriceSearch.Saved.insert state1378_0062 verified1378_0062 (
    PriceSearch.Saved.insert state1378_0063 verified1378_0063 (
    PriceSearch.Saved.insert state1378_0064 verified1378_0064 (
    PriceSearch.Saved.insert state1378_0065 verified1378_0065 (
    PriceSearch.Saved.empty ledger1378 ranks1378))))))))))))))))))))))))))))))))

private theorem verified1378_0066 : state1378_0066.Tested ledger1378 ranks1378 :=
  saved1378_0066.completes state1378_0066 (by decide +kernel)

private def state1378_0067 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],174661632⟩

private theorem verified1378_0067 : state1378_0067.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0068 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,3)],[0,1,2,4,5,6,7],179208192⟩

private theorem verified1378_0068 : state1378_0068.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0069 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,4)],[0,1,2,4,5,6,7],179208192⟩

private theorem verified1378_0069 : state1378_0069.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0070 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,2)],[0,1,2,4,5,6,7],179208192⟩

private theorem verified1378_0070 : state1378_0070.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0071 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,5)],[0,1,2,4,5,6,7],173555712⟩

private theorem verified1378_0071 : state1378_0071.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0072 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,6)],[0,1,2,4,5,6,7],173555712⟩

private theorem verified1378_0072 : state1378_0072.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0073 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,7)],[0,1,2,4,5,6,7],173555712⟩

private theorem verified1378_0073 : state1378_0073.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0074 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,8)],[0,1,2,4,5,6,7],166674432⟩

private theorem verified1378_0074 : state1378_0074.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0075 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],166674432⟩

private theorem verified1378_0075 : state1378_0075.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0076 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,1)],[0,1,2,4,5,6,7],152174592⟩

private theorem verified1378_0076 : state1378_0076.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0077 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,1)],[0,1,2,4,5,6,7],152174592⟩

private theorem verified1378_0077 : state1378_0077.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0078 : PriceSearch.SearchPosition := ⟨7,10,[(3,3,1)],[0,1,2,4,5,6,7],152174592⟩

private theorem verified1378_0078 : state1378_0078.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0079 : PriceSearch.SearchPosition := ⟨7,10,[(3,4,1)],[0,1,2,4,5,6,7],152174592⟩

private theorem verified1378_0079 : state1378_0079.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0080 : PriceSearch.SearchPosition := ⟨7,10,[(3,5,1)],[0,1,2,4,5,6,7],146767872⟩

private theorem verified1378_0080 : state1378_0080.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0081 : PriceSearch.SearchPosition := ⟨7,10,[(3,6,1)],[0,1,2,4,5,6,7],146767872⟩

private theorem verified1378_0081 : state1378_0081.Tested ledger1378 ranks1378 :=
  by decide +kernel

private def state1378_0082 : PriceSearch.SearchPosition := ledger1378.rootPosition

private def saved1378_0082 : PriceSearch.Saved ledger1378 ranks1378 :=
  PriceSearch.Saved.insert state1378_0066 verified1378_0066 (
    PriceSearch.Saved.insert state1378_0067 verified1378_0067 (
    PriceSearch.Saved.insert state1378_0068 verified1378_0068 (
    PriceSearch.Saved.insert state1378_0069 verified1378_0069 (
    PriceSearch.Saved.insert state1378_0070 verified1378_0070 (
    PriceSearch.Saved.insert state1378_0071 verified1378_0071 (
    PriceSearch.Saved.insert state1378_0072 verified1378_0072 (
    PriceSearch.Saved.insert state1378_0073 verified1378_0073 (
    PriceSearch.Saved.insert state1378_0074 verified1378_0074 (
    PriceSearch.Saved.insert state1378_0075 verified1378_0075 (
    PriceSearch.Saved.insert state1378_0076 verified1378_0076 (
    PriceSearch.Saved.insert state1378_0077 verified1378_0077 (
    PriceSearch.Saved.insert state1378_0078 verified1378_0078 (
    PriceSearch.Saved.insert state1378_0079 verified1378_0079 (
    PriceSearch.Saved.insert state1378_0080 verified1378_0080 (
    PriceSearch.Saved.insert state1378_0081 verified1378_0081 (
    PriceSearch.Saved.empty ledger1378 ranks1378))))))))))))))))

private theorem verified1378_0082 : state1378_0082.Tested ledger1378 ranks1378 :=
  saved1378_0082.completes state1378_0082 (by decide +kernel)

theorem covered1378 : ledger1378.Certificate :=
  ledger1378.certificate_search ranks1378 checkedHeader1378 verified1378_0082

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1404 : ledger1404.sortedSlot ranks1404 0=true :=
  by decide +kernel

private theorem ordered_1_1404 : ledger1404.sortedSlot ranks1404 1=true :=
  by decide +kernel

private theorem ordered_2_1404 : ledger1404.sortedSlot ranks1404 2=true :=
  by decide +kernel

private theorem ordered_3_1404 : ledger1404.sortedSlot ranks1404 3=true :=
  by decide +kernel

private theorem ordered_4_1404 : ledger1404.sortedSlot ranks1404 4=true :=
  by decide +kernel

private theorem ordered_5_1404 : ledger1404.sortedSlot ranks1404 5=true :=
  by decide +kernel

private theorem ordered_6_1404 : ledger1404.sortedSlot ranks1404 6=true :=
  by decide +kernel

private theorem ordered_7_1404 : ledger1404.sortedSlot ranks1404 7=true :=
  by decide +kernel

private theorem names_0_1404 : ledger1404.coveredSlot ranks1404 0=true :=
  by decide +kernel

private theorem names_1_1404 : ledger1404.coveredSlot ranks1404 1=true :=
  by decide +kernel

private theorem names_2_1404 : ledger1404.coveredSlot ranks1404 2=true :=
  by decide +kernel

private theorem names_3_1404 : ledger1404.coveredSlot ranks1404 3=true :=
  by decide +kernel

private theorem names_4_1404 : ledger1404.coveredSlot ranks1404 4=true :=
  by decide +kernel

private theorem names_5_1404 : ledger1404.coveredSlot ranks1404 5=true :=
  by decide +kernel

private theorem names_6_1404 : ledger1404.coveredSlot ranks1404 6=true :=
  by decide +kernel

private theorem names_7_1404 : ledger1404.coveredSlot ranks1404 7=true :=
  by decide +kernel

private theorem checkedSlots1404 : ledger1404.slotChecks ranks1404=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1404.sortedSlot ranks1404 u && ledger1404.coveredSlot ranks1404 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1404,names_0_1404⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1404,names_1_1404⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1404,names_2_1404⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1404,names_3_1404⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1404,names_4_1404⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1404,names_5_1404⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1404,names_6_1404⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1404,names_7_1404⟩)

private theorem pair0_2_1404 : ledger1404.rawTestPair ranks1404 0 2=true :=
  by decide +kernel

private theorem pair0_3_1404 : ledger1404.rawTestPair ranks1404 0 3=true :=
  by decide +kernel

private theorem pair0_4_1404 : ledger1404.rawTestPair ranks1404 0 4=true :=
  by decide +kernel

private theorem pair0_5_1404 : ledger1404.rawTestPair ranks1404 0 5=true :=
  by decide +kernel

private theorem pair0_6_1404 : ledger1404.rawTestPair ranks1404 0 6=true :=
  by decide +kernel

private theorem pair0_7_1404 : ledger1404.rawTestPair ranks1404 0 7=true :=
  by decide +kernel

private theorem pairs0_1404 : (List.finRange 8).all (ledger1404.rawTestPair ranks1404 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1404.rawTestPair ranks1404 0)
    (by decide +kernel) (by decide +kernel) pair0_2_1404 pair0_3_1404 pair0_4_1404 pair0_5_1404 pair0_6_1404 pair0_7_1404

private theorem pairs1_1404 : (List.finRange 8).all (ledger1404.rawTestPair ranks1404 1)=true :=
  by decide +kernel

private theorem pairs2_1404 : (List.finRange 8).all (ledger1404.rawTestPair ranks1404 2)=true :=
  by decide +kernel

private theorem pairs3_1404 : (List.finRange 8).all (ledger1404.rawTestPair ranks1404 3)=true :=
  by decide +kernel

private theorem pairs4_1404 : (List.finRange 8).all (ledger1404.rawTestPair ranks1404 4)=true :=
  by decide +kernel

private theorem pairs5_1404 : (List.finRange 8).all (ledger1404.rawTestPair ranks1404 5)=true :=
  by decide +kernel

private theorem pairs6_1404 : (List.finRange 8).all (ledger1404.rawTestPair ranks1404 6)=true :=
  by decide +kernel

private theorem pairs7_1404 : (List.finRange 8).all (ledger1404.rawTestPair ranks1404 7)=true :=
  by decide +kernel

private theorem tail_0_1404 : ledger1404.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1404 : ledger1404.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1404 : ledger1404.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1404 : ledger1404.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1404 : ledger1404.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1404 : ledger1404.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1404 : ledger1404.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1404 : ledger1404.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1404 : ledger1404.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1404 : ledger1404.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1404 : ledger1404.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1404 : ledger1404.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1404 : ledger1404.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1404 : ledger1404.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1404 : ledger1404.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1404 : ledger1404.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1404 : ledger1404.searchHeader ranks1404=true :=
  ledger1404.header_of_parts ranks1404 checkedSlots1404
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1404.rawTestPair ranks1404 u)) pairs0_1404 pairs1_1404 pairs2_1404 pairs3_1404 pairs4_1404 pairs5_1404 pairs6_1404 pairs7_1404)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1404.tailWindow) tail_0_1404 tail_1_1404 tail_2_1404 tail_3_1404 tail_4_1404 tail_5_1404 tail_6_1404 tail_7_1404 tail_8_1404 tail_9_1404 tail_10_1404 tail_11_1404 tail_12_1404 tail_13_1404 tail_14_1404 tail_15_1404)

theorem covered1404 : ledger1404.Certificate :=
  ledger1404.certificate_search ranks1404 checkedHeader1404 (by decide +kernel)

private theorem ordered_0_1419 : ledger1419.sortedSlot ranks1419 0=true :=
  by decide +kernel

private theorem ordered_1_1419 : ledger1419.sortedSlot ranks1419 1=true :=
  by decide +kernel

private theorem ordered_2_1419 : ledger1419.sortedSlot ranks1419 2=true :=
  by decide +kernel

private theorem ordered_3_1419 : ledger1419.sortedSlot ranks1419 3=true :=
  by decide +kernel

private theorem ordered_4_1419 : ledger1419.sortedSlot ranks1419 4=true :=
  by decide +kernel

private theorem ordered_5_1419 : ledger1419.sortedSlot ranks1419 5=true :=
  by decide +kernel

private theorem ordered_6_1419 : ledger1419.sortedSlot ranks1419 6=true :=
  by decide +kernel

private theorem ordered_7_1419 : ledger1419.sortedSlot ranks1419 7=true :=
  by decide +kernel

private theorem names_0_1419 : ledger1419.coveredSlot ranks1419 0=true :=
  by decide +kernel

private theorem names_1_1419 : ledger1419.coveredSlot ranks1419 1=true :=
  by decide +kernel

private theorem names_2_1419 : ledger1419.coveredSlot ranks1419 2=true :=
  by decide +kernel

private theorem names_3_1419 : ledger1419.coveredSlot ranks1419 3=true :=
  by decide +kernel

private theorem names_4_1419 : ledger1419.coveredSlot ranks1419 4=true :=
  by decide +kernel

private theorem names_5_1419 : ledger1419.coveredSlot ranks1419 5=true :=
  by decide +kernel

private theorem names_6_1419 : ledger1419.coveredSlot ranks1419 6=true :=
  by decide +kernel

private theorem names_7_1419 : ledger1419.coveredSlot ranks1419 7=true :=
  by decide +kernel

private theorem checkedSlots1419 : ledger1419.slotChecks ranks1419=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1419.sortedSlot ranks1419 u && ledger1419.coveredSlot ranks1419 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1419,names_0_1419⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1419,names_1_1419⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1419,names_2_1419⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1419,names_3_1419⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1419,names_4_1419⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1419,names_5_1419⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1419,names_6_1419⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1419,names_7_1419⟩)

private theorem pair0_1_1419 : ledger1419.rawTestPair ranks1419 0 1=true :=
  by decide +kernel

private theorem pair0_2_1419 : ledger1419.rawTestPair ranks1419 0 2=true :=
  by decide +kernel

private theorem pair0_3_1419 : ledger1419.rawTestPair ranks1419 0 3=true :=
  by decide +kernel

private theorem pair0_4_1419 : ledger1419.rawTestPair ranks1419 0 4=true :=
  by decide +kernel

private theorem pair0_5_1419 : ledger1419.rawTestPair ranks1419 0 5=true :=
  by decide +kernel

private theorem pair0_6_1419 : ledger1419.rawTestPair ranks1419 0 6=true :=
  by decide +kernel

private theorem pair0_7_1419 : ledger1419.rawTestPair ranks1419 0 7=true :=
  by decide +kernel

private theorem pairs0_1419 : (List.finRange 8).all (ledger1419.rawTestPair ranks1419 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1419.rawTestPair ranks1419 0)
    (by decide +kernel) pair0_1_1419 pair0_2_1419 pair0_3_1419 pair0_4_1419 pair0_5_1419 pair0_6_1419 pair0_7_1419

private theorem pairs1_1419 : (List.finRange 8).all (ledger1419.rawTestPair ranks1419 1)=true :=
  by decide +kernel

private theorem pairs2_1419 : (List.finRange 8).all (ledger1419.rawTestPair ranks1419 2)=true :=
  by decide +kernel

private theorem pairs3_1419 : (List.finRange 8).all (ledger1419.rawTestPair ranks1419 3)=true :=
  by decide +kernel

private theorem pairs4_1419 : (List.finRange 8).all (ledger1419.rawTestPair ranks1419 4)=true :=
  by decide +kernel

private theorem pairs5_1419 : (List.finRange 8).all (ledger1419.rawTestPair ranks1419 5)=true :=
  by decide +kernel

private theorem pairs6_1419 : (List.finRange 8).all (ledger1419.rawTestPair ranks1419 6)=true :=
  by decide +kernel

private theorem pairs7_1419 : (List.finRange 8).all (ledger1419.rawTestPair ranks1419 7)=true :=
  by decide +kernel

private theorem tail_0_1419 : ledger1419.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1419 : ledger1419.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1419 : ledger1419.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1419 : ledger1419.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1419 : ledger1419.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1419 : ledger1419.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1419 : ledger1419.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1419 : ledger1419.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1419 : ledger1419.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1419 : ledger1419.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1419 : ledger1419.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1419 : ledger1419.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1419 : ledger1419.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1419 : ledger1419.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1419 : ledger1419.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1419 : ledger1419.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1419 : ledger1419.searchHeader ranks1419=true :=
  ledger1419.header_of_parts ranks1419 checkedSlots1419
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1419.rawTestPair ranks1419 u)) pairs0_1419 pairs1_1419 pairs2_1419 pairs3_1419 pairs4_1419 pairs5_1419 pairs6_1419 pairs7_1419)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1419.tailWindow) tail_0_1419 tail_1_1419 tail_2_1419 tail_3_1419 tail_4_1419 tail_5_1419 tail_6_1419 tail_7_1419 tail_8_1419 tail_9_1419 tail_10_1419 tail_11_1419 tail_12_1419 tail_13_1419 tail_14_1419 tail_15_1419)

private def state1419_0000 : PriceSearch.SearchPosition := ledger1419.rootPosition

private theorem verified1419_0000 : state1419_0000.Tested ledger1419 ranks1419 :=
  by decide +kernel

theorem covered1419 : ledger1419.Certificate :=
  ledger1419.certificate_search ranks1419 checkedHeader1419 verified1419_0000

private theorem ordered_0_1418 : ledger1418.sortedSlot ranks1418 0=true :=
  by decide +kernel

private theorem ordered_1_1418 : ledger1418.sortedSlot ranks1418 1=true :=
  by decide +kernel

private theorem ordered_2_1418 : ledger1418.sortedSlot ranks1418 2=true :=
  by decide +kernel

private theorem ordered_3_1418 : ledger1418.sortedSlot ranks1418 3=true :=
  by decide +kernel

private theorem ordered_4_1418 : ledger1418.sortedSlot ranks1418 4=true :=
  by decide +kernel

private theorem ordered_5_1418 : ledger1418.sortedSlot ranks1418 5=true :=
  by decide +kernel

private theorem ordered_6_1418 : ledger1418.sortedSlot ranks1418 6=true :=
  by decide +kernel

private theorem ordered_7_1418 : ledger1418.sortedSlot ranks1418 7=true :=
  by decide +kernel

private theorem names_0_1418 : ledger1418.coveredSlot ranks1418 0=true :=
  by decide +kernel

private theorem names_1_1418 : ledger1418.coveredSlot ranks1418 1=true :=
  by decide +kernel

private theorem names_2_1418 : ledger1418.coveredSlot ranks1418 2=true :=
  by decide +kernel

private theorem names_3_1418 : ledger1418.coveredSlot ranks1418 3=true :=
  by decide +kernel

private theorem names_4_1418 : ledger1418.coveredSlot ranks1418 4=true :=
  by decide +kernel

private theorem names_5_1418 : ledger1418.coveredSlot ranks1418 5=true :=
  by decide +kernel

private theorem names_6_1418 : ledger1418.coveredSlot ranks1418 6=true :=
  by decide +kernel

private theorem names_7_1418 : ledger1418.coveredSlot ranks1418 7=true :=
  by decide +kernel

private theorem checkedSlots1418 : ledger1418.slotChecks ranks1418=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1418.sortedSlot ranks1418 u && ledger1418.coveredSlot ranks1418 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1418,names_0_1418⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1418,names_1_1418⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1418,names_2_1418⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1418,names_3_1418⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1418,names_4_1418⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1418,names_5_1418⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1418,names_6_1418⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1418,names_7_1418⟩)

private theorem pair0_1_1418 : ledger1418.rawTestPair ranks1418 0 1=true :=
  by decide +kernel

private theorem pair0_2_1418 : ledger1418.rawTestPair ranks1418 0 2=true :=
  by decide +kernel

private theorem pair0_3_1418 : ledger1418.rawTestPair ranks1418 0 3=true :=
  by decide +kernel

private theorem pair0_4_1418 : ledger1418.rawTestPair ranks1418 0 4=true :=
  by decide +kernel

private theorem pair0_5_1418 : ledger1418.rawTestPair ranks1418 0 5=true :=
  by decide +kernel

private theorem pair0_6_1418 : ledger1418.rawTestPair ranks1418 0 6=true :=
  by decide +kernel

private theorem pair0_7_1418 : ledger1418.rawTestPair ranks1418 0 7=true :=
  by decide +kernel

private theorem pairs0_1418 : (List.finRange 8).all (ledger1418.rawTestPair ranks1418 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1418.rawTestPair ranks1418 0)
    (by decide +kernel) pair0_1_1418 pair0_2_1418 pair0_3_1418 pair0_4_1418 pair0_5_1418 pair0_6_1418 pair0_7_1418

private theorem pairs1_1418 : (List.finRange 8).all (ledger1418.rawTestPair ranks1418 1)=true :=
  by decide +kernel

private theorem pairs2_1418 : (List.finRange 8).all (ledger1418.rawTestPair ranks1418 2)=true :=
  by decide +kernel

private theorem pairs3_1418 : (List.finRange 8).all (ledger1418.rawTestPair ranks1418 3)=true :=
  by decide +kernel

private theorem pairs4_1418 : (List.finRange 8).all (ledger1418.rawTestPair ranks1418 4)=true :=
  by decide +kernel

private theorem pairs5_1418 : (List.finRange 8).all (ledger1418.rawTestPair ranks1418 5)=true :=
  by decide +kernel

private theorem pairs6_1418 : (List.finRange 8).all (ledger1418.rawTestPair ranks1418 6)=true :=
  by decide +kernel

private theorem pairs7_1418 : (List.finRange 8).all (ledger1418.rawTestPair ranks1418 7)=true :=
  by decide +kernel

private theorem tail_0_1418 : ledger1418.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1418 : ledger1418.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1418 : ledger1418.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1418 : ledger1418.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1418 : ledger1418.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1418 : ledger1418.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1418 : ledger1418.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1418 : ledger1418.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1418 : ledger1418.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1418 : ledger1418.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1418 : ledger1418.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1418 : ledger1418.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1418 : ledger1418.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1418 : ledger1418.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1418 : ledger1418.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1418 : ledger1418.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1418 : ledger1418.searchHeader ranks1418=true :=
  ledger1418.header_of_parts ranks1418 checkedSlots1418
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1418.rawTestPair ranks1418 u)) pairs0_1418 pairs1_1418 pairs2_1418 pairs3_1418 pairs4_1418 pairs5_1418 pairs6_1418 pairs7_1418)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1418.tailWindow) tail_0_1418 tail_1_1418 tail_2_1418 tail_3_1418 tail_4_1418 tail_5_1418 tail_6_1418 tail_7_1418 tail_8_1418 tail_9_1418 tail_10_1418 tail_11_1418 tail_12_1418 tail_13_1418 tail_14_1418 tail_15_1418)

private def state1418_0000 : PriceSearch.SearchPosition := ledger1418.rootPosition

private theorem verified1418_0000 : state1418_0000.Tested ledger1418 ranks1418 :=
  by decide +kernel

theorem covered1418 : ledger1418.Certificate :=
  ledger1418.certificate_search ranks1418 checkedHeader1418 verified1418_0000

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1431 : ledger1431.sortedSlot ranks1431 0=true :=
  by decide +kernel

private theorem ordered_1_1431 : ledger1431.sortedSlot ranks1431 1=true :=
  by decide +kernel

private theorem ordered_2_1431 : ledger1431.sortedSlot ranks1431 2=true :=
  by decide +kernel

private theorem ordered_3_1431 : ledger1431.sortedSlot ranks1431 3=true :=
  by decide +kernel

private theorem ordered_4_1431 : ledger1431.sortedSlot ranks1431 4=true :=
  by decide +kernel

private theorem ordered_5_1431 : ledger1431.sortedSlot ranks1431 5=true :=
  by decide +kernel

private theorem ordered_6_1431 : ledger1431.sortedSlot ranks1431 6=true :=
  by decide +kernel

private theorem ordered_7_1431 : ledger1431.sortedSlot ranks1431 7=true :=
  by decide +kernel

private theorem names_0_1431 : ledger1431.coveredSlot ranks1431 0=true :=
  by decide +kernel

private theorem names_1_1431 : ledger1431.coveredSlot ranks1431 1=true :=
  by decide +kernel

private theorem names_2_1431 : ledger1431.coveredSlot ranks1431 2=true :=
  by decide +kernel

private theorem names_3_1431 : ledger1431.coveredSlot ranks1431 3=true :=
  by decide +kernel

private theorem names_4_1431 : ledger1431.coveredSlot ranks1431 4=true :=
  by decide +kernel

private theorem names_5_1431 : ledger1431.coveredSlot ranks1431 5=true :=
  by decide +kernel

private theorem names_6_1431 : ledger1431.coveredSlot ranks1431 6=true :=
  by decide +kernel

private theorem names_7_1431 : ledger1431.coveredSlot ranks1431 7=true :=
  by decide +kernel

private theorem checkedSlots1431 : ledger1431.slotChecks ranks1431=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1431.sortedSlot ranks1431 u && ledger1431.coveredSlot ranks1431 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1431,names_0_1431⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1431,names_1_1431⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1431,names_2_1431⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1431,names_3_1431⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1431,names_4_1431⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1431,names_5_1431⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1431,names_6_1431⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1431,names_7_1431⟩)

private theorem pair0_1_1431 : ledger1431.rawTestPair ranks1431 0 1=true :=
  by decide +kernel

private theorem pair0_2_1431 : ledger1431.rawTestPair ranks1431 0 2=true :=
  by decide +kernel

private theorem pair0_3_1431 : ledger1431.rawTestPair ranks1431 0 3=true :=
  by decide +kernel

private theorem pair0_4_1431 : ledger1431.rawTestPair ranks1431 0 4=true :=
  by decide +kernel

private theorem pair0_5_1431 : ledger1431.rawTestPair ranks1431 0 5=true :=
  by decide +kernel

private theorem pair0_6_1431 : ledger1431.rawTestPair ranks1431 0 6=true :=
  by decide +kernel

private theorem pair0_7_1431 : ledger1431.rawTestPair ranks1431 0 7=true :=
  by decide +kernel

private theorem pairs0_1431 : (List.finRange 8).all (ledger1431.rawTestPair ranks1431 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1431.rawTestPair ranks1431 0)
    (by decide +kernel) pair0_1_1431 pair0_2_1431 pair0_3_1431 pair0_4_1431 pair0_5_1431 pair0_6_1431 pair0_7_1431

private theorem pairs1_1431 : (List.finRange 8).all (ledger1431.rawTestPair ranks1431 1)=true :=
  by decide +kernel

private theorem pairs2_1431 : (List.finRange 8).all (ledger1431.rawTestPair ranks1431 2)=true :=
  by decide +kernel

private theorem pairs3_1431 : (List.finRange 8).all (ledger1431.rawTestPair ranks1431 3)=true :=
  by decide +kernel

private theorem pairs4_1431 : (List.finRange 8).all (ledger1431.rawTestPair ranks1431 4)=true :=
  by decide +kernel

private theorem pairs5_1431 : (List.finRange 8).all (ledger1431.rawTestPair ranks1431 5)=true :=
  by decide +kernel

private theorem pairs6_1431 : (List.finRange 8).all (ledger1431.rawTestPair ranks1431 6)=true :=
  by decide +kernel

private theorem pairs7_1431 : (List.finRange 8).all (ledger1431.rawTestPair ranks1431 7)=true :=
  by decide +kernel

private theorem tail_0_1431 : ledger1431.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1431 : ledger1431.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1431 : ledger1431.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1431 : ledger1431.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1431 : ledger1431.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1431 : ledger1431.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1431 : ledger1431.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1431 : ledger1431.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1431 : ledger1431.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1431 : ledger1431.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1431 : ledger1431.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1431 : ledger1431.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1431 : ledger1431.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1431 : ledger1431.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1431 : ledger1431.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1431 : ledger1431.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1431 : ledger1431.searchHeader ranks1431=true :=
  ledger1431.header_of_parts ranks1431 checkedSlots1431
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1431.rawTestPair ranks1431 u)) pairs0_1431 pairs1_1431 pairs2_1431 pairs3_1431 pairs4_1431 pairs5_1431 pairs6_1431 pairs7_1431)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1431.tailWindow) tail_0_1431 tail_1_1431 tail_2_1431 tail_3_1431 tail_4_1431 tail_5_1431 tail_6_1431 tail_7_1431 tail_8_1431 tail_9_1431 tail_10_1431 tail_11_1431 tail_12_1431 tail_13_1431 tail_14_1431 tail_15_1431)

private def state1431_0000 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,2)],[0,4,5,6,7],702234624⟩

private theorem verified1431_0000 : state1431_0000.Tested ledger1431 ranks1431 :=
  by decide +kernel

private def state1431_0001 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],472915968⟩

private def saved1431_0001 : PriceSearch.Saved ledger1431 ranks1431 :=
  PriceSearch.Saved.insert state1431_0000 verified1431_0000 (
    PriceSearch.Saved.empty ledger1431 ranks1431)

private theorem verified1431_0001 : state1431_0001.Tested ledger1431 ranks1431 :=
  saved1431_0001.completes state1431_0001 (by decide +kernel)

private def state1431_0002 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,1)],[0,1,2,4,5,6,7],246349824⟩

private def saved1431_0002 : PriceSearch.Saved ledger1431 ranks1431 :=
  PriceSearch.Saved.insert state1431_0001 verified1431_0001 (
    PriceSearch.Saved.empty ledger1431 ranks1431)

private theorem verified1431_0002 : state1431_0002.Tested ledger1431 ranks1431 :=
  saved1431_0002.completes state1431_0002 (by decide +kernel)

private def state1431_0003 : PriceSearch.SearchPosition := ledger1431.rootPosition

private def saved1431_0003 : PriceSearch.Saved ledger1431 ranks1431 :=
  PriceSearch.Saved.insert state1431_0002 verified1431_0002 (
    PriceSearch.Saved.empty ledger1431 ranks1431)

private theorem verified1431_0003 : state1431_0003.Tested ledger1431 ranks1431 :=
  saved1431_0003.completes state1431_0003 (by decide +kernel)

theorem covered1431 : ledger1431.Certificate :=
  ledger1431.certificate_search ranks1431 checkedHeader1431 verified1431_0003

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1694 : ledger1694.sortedSlot ranks1694 0=true :=
  by decide +kernel

private theorem ordered_1_1694 : ledger1694.sortedSlot ranks1694 1=true :=
  by decide +kernel

private theorem ordered_2_1694 : ledger1694.sortedSlot ranks1694 2=true :=
  by decide +kernel

private theorem ordered_3_1694 : ledger1694.sortedSlot ranks1694 3=true :=
  by decide +kernel

private theorem ordered_4_1694 : ledger1694.sortedSlot ranks1694 4=true :=
  by decide +kernel

private theorem ordered_5_1694 : ledger1694.sortedSlot ranks1694 5=true :=
  by decide +kernel

private theorem ordered_6_1694 : ledger1694.sortedSlot ranks1694 6=true :=
  by decide +kernel

private theorem ordered_7_1694 : ledger1694.sortedSlot ranks1694 7=true :=
  by decide +kernel

private theorem names_0_1694 : ledger1694.coveredSlot ranks1694 0=true :=
  by decide +kernel

private theorem names_1_1694 : ledger1694.coveredSlot ranks1694 1=true :=
  by decide +kernel

private theorem names_2_1694 : ledger1694.coveredSlot ranks1694 2=true :=
  by decide +kernel

private theorem names_3_1694 : ledger1694.coveredSlot ranks1694 3=true :=
  by decide +kernel

private theorem names_4_1694 : ledger1694.coveredSlot ranks1694 4=true :=
  by decide +kernel

private theorem names_5_1694 : ledger1694.coveredSlot ranks1694 5=true :=
  by decide +kernel

private theorem names_6_1694 : ledger1694.coveredSlot ranks1694 6=true :=
  by decide +kernel

private theorem names_7_1694 : ledger1694.coveredSlot ranks1694 7=true :=
  by decide +kernel

private theorem checkedSlots1694 : ledger1694.slotChecks ranks1694=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1694.sortedSlot ranks1694 u && ledger1694.coveredSlot ranks1694 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1694,names_0_1694⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1694,names_1_1694⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1694,names_2_1694⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1694,names_3_1694⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1694,names_4_1694⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1694,names_5_1694⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1694,names_6_1694⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1694,names_7_1694⟩)

private theorem pair0_1_1694 : ledger1694.rawTestPair ranks1694 0 1=true :=
  by decide +kernel

private theorem pair0_2_1694 : ledger1694.rawTestPair ranks1694 0 2=true :=
  by decide +kernel

private theorem pair0_4_1694 : ledger1694.rawTestPair ranks1694 0 4=true :=
  by decide +kernel

private theorem pair0_5_1694 : ledger1694.rawTestPair ranks1694 0 5=true :=
  by decide +kernel

private theorem pair0_6_1694 : ledger1694.rawTestPair ranks1694 0 6=true :=
  by decide +kernel

private theorem pair0_7_1694 : ledger1694.rawTestPair ranks1694 0 7=true :=
  by decide +kernel

private theorem pairs0_1694 : (List.finRange 8).all (ledger1694.rawTestPair ranks1694 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1694.rawTestPair ranks1694 0)
    (by decide +kernel) pair0_1_1694 pair0_2_1694 (by decide +kernel) pair0_4_1694 pair0_5_1694 pair0_6_1694 pair0_7_1694

private theorem pairs1_1694 : (List.finRange 8).all (ledger1694.rawTestPair ranks1694 1)=true :=
  by decide +kernel

private theorem pairs2_1694 : (List.finRange 8).all (ledger1694.rawTestPair ranks1694 2)=true :=
  by decide +kernel

private theorem pairs3_1694 : (List.finRange 8).all (ledger1694.rawTestPair ranks1694 3)=true :=
  by decide +kernel

private theorem pairs4_1694 : (List.finRange 8).all (ledger1694.rawTestPair ranks1694 4)=true :=
  by decide +kernel

private theorem pairs5_1694 : (List.finRange 8).all (ledger1694.rawTestPair ranks1694 5)=true :=
  by decide +kernel

private theorem pairs6_1694 : (List.finRange 8).all (ledger1694.rawTestPair ranks1694 6)=true :=
  by decide +kernel

private theorem pairs7_1694 : (List.finRange 8).all (ledger1694.rawTestPair ranks1694 7)=true :=
  by decide +kernel

private theorem tail_0_1694 : ledger1694.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1694 : ledger1694.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1694 : ledger1694.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1694 : ledger1694.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1694 : ledger1694.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1694 : ledger1694.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1694 : ledger1694.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1694 : ledger1694.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1694 : ledger1694.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1694 : ledger1694.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1694 : ledger1694.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1694 : ledger1694.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1694 : ledger1694.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1694 : ledger1694.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1694 : ledger1694.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1694 : ledger1694.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1694 : ledger1694.searchHeader ranks1694=true :=
  ledger1694.header_of_parts ranks1694 checkedSlots1694
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1694.rawTestPair ranks1694 u)) pairs0_1694 pairs1_1694 pairs2_1694 pairs3_1694 pairs4_1694 pairs5_1694 pairs6_1694 pairs7_1694)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1694.tailWindow) tail_0_1694 tail_1_1694 tail_2_1694 tail_3_1694 tail_4_1694 tail_5_1694 tail_6_1694 tail_7_1694 tail_8_1694 tail_9_1694 tail_10_1694 tail_11_1694 tail_12_1694 tail_13_1694 tail_14_1694 tail_15_1694)

theorem covered1694 : ledger1694.Certificate :=
  ledger1694.certificate_search ranks1694 checkedHeader1694 (by decide +kernel)

private theorem ordered_0_1695 : ledger1695.sortedSlot ranks1695 0=true :=
  by decide +kernel

private theorem ordered_1_1695 : ledger1695.sortedSlot ranks1695 1=true :=
  by decide +kernel

private theorem ordered_2_1695 : ledger1695.sortedSlot ranks1695 2=true :=
  by decide +kernel

private theorem ordered_3_1695 : ledger1695.sortedSlot ranks1695 3=true :=
  by decide +kernel

private theorem ordered_4_1695 : ledger1695.sortedSlot ranks1695 4=true :=
  by decide +kernel

private theorem ordered_5_1695 : ledger1695.sortedSlot ranks1695 5=true :=
  by decide +kernel

private theorem ordered_6_1695 : ledger1695.sortedSlot ranks1695 6=true :=
  by decide +kernel

private theorem ordered_7_1695 : ledger1695.sortedSlot ranks1695 7=true :=
  by decide +kernel

private theorem names_0_1695 : ledger1695.coveredSlot ranks1695 0=true :=
  by decide +kernel

private theorem names_1_1695 : ledger1695.coveredSlot ranks1695 1=true :=
  by decide +kernel

private theorem names_2_1695 : ledger1695.coveredSlot ranks1695 2=true :=
  by decide +kernel

private theorem names_3_1695 : ledger1695.coveredSlot ranks1695 3=true :=
  by decide +kernel

private theorem names_4_1695 : ledger1695.coveredSlot ranks1695 4=true :=
  by decide +kernel

private theorem names_5_1695 : ledger1695.coveredSlot ranks1695 5=true :=
  by decide +kernel

private theorem names_6_1695 : ledger1695.coveredSlot ranks1695 6=true :=
  by decide +kernel

private theorem names_7_1695 : ledger1695.coveredSlot ranks1695 7=true :=
  by decide +kernel

private theorem checkedSlots1695 : ledger1695.slotChecks ranks1695=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1695.sortedSlot ranks1695 u && ledger1695.coveredSlot ranks1695 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1695,names_0_1695⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1695,names_1_1695⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1695,names_2_1695⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1695,names_3_1695⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1695,names_4_1695⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1695,names_5_1695⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1695,names_6_1695⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1695,names_7_1695⟩)

private theorem pair0_1_1695 : ledger1695.rawTestPair ranks1695 0 1=true :=
  by decide +kernel

private theorem pair0_2_1695 : ledger1695.rawTestPair ranks1695 0 2=true :=
  by decide +kernel

private theorem pair0_4_1695 : ledger1695.rawTestPair ranks1695 0 4=true :=
  by decide +kernel

private theorem pair0_5_1695 : ledger1695.rawTestPair ranks1695 0 5=true :=
  by decide +kernel

private theorem pair0_6_1695 : ledger1695.rawTestPair ranks1695 0 6=true :=
  by decide +kernel

private theorem pair0_7_1695 : ledger1695.rawTestPair ranks1695 0 7=true :=
  by decide +kernel

private theorem pairs0_1695 : (List.finRange 8).all (ledger1695.rawTestPair ranks1695 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger1695.rawTestPair ranks1695 0)
    (by decide +kernel) pair0_1_1695 pair0_2_1695 (by decide +kernel) pair0_4_1695 pair0_5_1695 pair0_6_1695 pair0_7_1695

private theorem pairs1_1695 : (List.finRange 8).all (ledger1695.rawTestPair ranks1695 1)=true :=
  by decide +kernel

private theorem pairs2_1695 : (List.finRange 8).all (ledger1695.rawTestPair ranks1695 2)=true :=
  by decide +kernel

private theorem pairs3_1695 : (List.finRange 8).all (ledger1695.rawTestPair ranks1695 3)=true :=
  by decide +kernel

private theorem pairs4_1695 : (List.finRange 8).all (ledger1695.rawTestPair ranks1695 4)=true :=
  by decide +kernel

private theorem pairs5_1695 : (List.finRange 8).all (ledger1695.rawTestPair ranks1695 5)=true :=
  by decide +kernel

private theorem pairs6_1695 : (List.finRange 8).all (ledger1695.rawTestPair ranks1695 6)=true :=
  by decide +kernel

private theorem pairs7_1695 : (List.finRange 8).all (ledger1695.rawTestPair ranks1695 7)=true :=
  by decide +kernel

private theorem tail_0_1695 : ledger1695.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_1695 : ledger1695.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_1695 : ledger1695.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_1695 : ledger1695.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_1695 : ledger1695.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_1695 : ledger1695.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_1695 : ledger1695.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_1695 : ledger1695.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_1695 : ledger1695.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_1695 : ledger1695.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_1695 : ledger1695.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_1695 : ledger1695.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_1695 : ledger1695.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_1695 : ledger1695.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_1695 : ledger1695.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_1695 : ledger1695.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader1695 : ledger1695.searchHeader ranks1695=true :=
  ledger1695.header_of_parts ranks1695 checkedSlots1695
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger1695.rawTestPair ranks1695 u)) pairs0_1695 pairs1_1695 pairs2_1695 pairs3_1695 pairs4_1695 pairs5_1695 pairs6_1695 pairs7_1695)
    (PriceSearch.PriceLedger.sixteen (p:=ledger1695.tailWindow) tail_0_1695 tail_1_1695 tail_2_1695 tail_3_1695 tail_4_1695 tail_5_1695 tail_6_1695 tail_7_1695 tail_8_1695 tail_9_1695 tail_10_1695 tail_11_1695 tail_12_1695 tail_13_1695 tail_14_1695 tail_15_1695)

theorem covered1695 : ledger1695.Certificate :=
  ledger1695.certificate_search ranks1695 checkedHeader1695 (by decide +kernel)

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_2807 : ledger2807.sortedSlot ranks2807 0=true :=
  by decide +kernel

private theorem ordered_1_2807 : ledger2807.sortedSlot ranks2807 1=true :=
  by decide +kernel

private theorem ordered_2_2807 : ledger2807.sortedSlot ranks2807 2=true :=
  by decide +kernel

private theorem ordered_3_2807 : ledger2807.sortedSlot ranks2807 3=true :=
  by decide +kernel

private theorem ordered_4_2807 : ledger2807.sortedSlot ranks2807 4=true :=
  by decide +kernel

private theorem ordered_5_2807 : ledger2807.sortedSlot ranks2807 5=true :=
  by decide +kernel

private theorem ordered_6_2807 : ledger2807.sortedSlot ranks2807 6=true :=
  by decide +kernel

private theorem ordered_7_2807 : ledger2807.sortedSlot ranks2807 7=true :=
  by decide +kernel

private theorem names_0_2807 : ledger2807.coveredSlot ranks2807 0=true :=
  by decide +kernel

private theorem names_1_2807 : ledger2807.coveredSlot ranks2807 1=true :=
  by decide +kernel

private theorem names_2_2807 : ledger2807.coveredSlot ranks2807 2=true :=
  by decide +kernel

private theorem names_3_2807 : ledger2807.coveredSlot ranks2807 3=true :=
  by decide +kernel

private theorem names_4_2807 : ledger2807.coveredSlot ranks2807 4=true :=
  by decide +kernel

private theorem names_5_2807 : ledger2807.coveredSlot ranks2807 5=true :=
  by decide +kernel

private theorem names_6_2807 : ledger2807.coveredSlot ranks2807 6=true :=
  by decide +kernel

private theorem names_7_2807 : ledger2807.coveredSlot ranks2807 7=true :=
  by decide +kernel

private theorem checkedSlots2807 : ledger2807.slotChecks ranks2807=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2807.sortedSlot ranks2807 u && ledger2807.coveredSlot ranks2807 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2807,names_0_2807⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2807,names_1_2807⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2807,names_2_2807⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2807,names_3_2807⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2807,names_4_2807⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2807,names_5_2807⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2807,names_6_2807⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2807,names_7_2807⟩)

theorem covered2807 : ledger2807.Certificate :=
  ledger2807.certificate_fixed ranks2807 checkedSlots2807 (by decide +kernel)

private theorem ordered_0_2819 : ledger2819.sortedSlot ranks2819 0=true :=
  by decide +kernel

private theorem ordered_1_2819 : ledger2819.sortedSlot ranks2819 1=true :=
  by decide +kernel

private theorem ordered_2_2819 : ledger2819.sortedSlot ranks2819 2=true :=
  by decide +kernel

private theorem ordered_3_2819 : ledger2819.sortedSlot ranks2819 3=true :=
  by decide +kernel

private theorem ordered_4_2819 : ledger2819.sortedSlot ranks2819 4=true :=
  by decide +kernel

private theorem ordered_5_2819 : ledger2819.sortedSlot ranks2819 5=true :=
  by decide +kernel

private theorem ordered_6_2819 : ledger2819.sortedSlot ranks2819 6=true :=
  by decide +kernel

private theorem ordered_7_2819 : ledger2819.sortedSlot ranks2819 7=true :=
  by decide +kernel

private theorem names_0_2819 : ledger2819.coveredSlot ranks2819 0=true :=
  by decide +kernel

private theorem names_1_2819 : ledger2819.coveredSlot ranks2819 1=true :=
  by decide +kernel

private theorem names_2_2819 : ledger2819.coveredSlot ranks2819 2=true :=
  by decide +kernel

private theorem names_3_2819 : ledger2819.coveredSlot ranks2819 3=true :=
  by decide +kernel

private theorem names_4_2819 : ledger2819.coveredSlot ranks2819 4=true :=
  by decide +kernel

private theorem names_5_2819 : ledger2819.coveredSlot ranks2819 5=true :=
  by decide +kernel

private theorem names_6_2819 : ledger2819.coveredSlot ranks2819 6=true :=
  by decide +kernel

private theorem names_7_2819 : ledger2819.coveredSlot ranks2819 7=true :=
  by decide +kernel

private theorem checkedSlots2819 : ledger2819.slotChecks ranks2819=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2819.sortedSlot ranks2819 u && ledger2819.coveredSlot ranks2819 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2819,names_0_2819⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2819,names_1_2819⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2819,names_2_2819⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2819,names_3_2819⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2819,names_4_2819⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2819,names_5_2819⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2819,names_6_2819⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2819,names_7_2819⟩)

theorem covered2819 : ledger2819.Certificate :=
  ledger2819.certificate_fixed ranks2819 checkedSlots2819 (by decide +kernel)

private theorem ordered_0_2881 : ledger2881.sortedSlot ranks2881 0=true :=
  by decide +kernel

private theorem ordered_1_2881 : ledger2881.sortedSlot ranks2881 1=true :=
  by decide +kernel

private theorem ordered_2_2881 : ledger2881.sortedSlot ranks2881 2=true :=
  by decide +kernel

private theorem ordered_3_2881 : ledger2881.sortedSlot ranks2881 3=true :=
  by decide +kernel

private theorem ordered_4_2881 : ledger2881.sortedSlot ranks2881 4=true :=
  by decide +kernel

private theorem ordered_5_2881 : ledger2881.sortedSlot ranks2881 5=true :=
  by decide +kernel

private theorem ordered_6_2881 : ledger2881.sortedSlot ranks2881 6=true :=
  by decide +kernel

private theorem ordered_7_2881 : ledger2881.sortedSlot ranks2881 7=true :=
  by decide +kernel

private theorem names_0_2881 : ledger2881.coveredSlot ranks2881 0=true :=
  by decide +kernel

private theorem names_1_2881 : ledger2881.coveredSlot ranks2881 1=true :=
  by decide +kernel

private theorem names_2_2881 : ledger2881.coveredSlot ranks2881 2=true :=
  by decide +kernel

private theorem names_3_2881 : ledger2881.coveredSlot ranks2881 3=true :=
  by decide +kernel

private theorem names_4_2881 : ledger2881.coveredSlot ranks2881 4=true :=
  by decide +kernel

private theorem names_5_2881 : ledger2881.coveredSlot ranks2881 5=true :=
  by decide +kernel

private theorem names_6_2881 : ledger2881.coveredSlot ranks2881 6=true :=
  by decide +kernel

private theorem names_7_2881 : ledger2881.coveredSlot ranks2881 7=true :=
  by decide +kernel

private theorem checkedSlots2881 : ledger2881.slotChecks ranks2881=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2881.sortedSlot ranks2881 u && ledger2881.coveredSlot ranks2881 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2881,names_0_2881⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2881,names_1_2881⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2881,names_2_2881⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2881,names_3_2881⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2881,names_4_2881⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2881,names_5_2881⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2881,names_6_2881⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2881,names_7_2881⟩)

theorem covered2881 : ledger2881.Certificate :=
  ledger2881.certificate_fixed ranks2881 checkedSlots2881 (by decide +kernel)

private theorem ordered_0_2799 : ledger2799.sortedSlot ranks2799 0=true :=
  by decide +kernel

private theorem ordered_1_2799 : ledger2799.sortedSlot ranks2799 1=true :=
  by decide +kernel

private theorem ordered_2_2799 : ledger2799.sortedSlot ranks2799 2=true :=
  by decide +kernel

private theorem ordered_3_2799 : ledger2799.sortedSlot ranks2799 3=true :=
  by decide +kernel

private theorem ordered_4_2799 : ledger2799.sortedSlot ranks2799 4=true :=
  by decide +kernel

private theorem ordered_5_2799 : ledger2799.sortedSlot ranks2799 5=true :=
  by decide +kernel

private theorem ordered_6_2799 : ledger2799.sortedSlot ranks2799 6=true :=
  by decide +kernel

private theorem ordered_7_2799 : ledger2799.sortedSlot ranks2799 7=true :=
  by decide +kernel

private theorem names_0_2799 : ledger2799.coveredSlot ranks2799 0=true :=
  by decide +kernel

private theorem names_1_2799 : ledger2799.coveredSlot ranks2799 1=true :=
  by decide +kernel

private theorem names_2_2799 : ledger2799.coveredSlot ranks2799 2=true :=
  by decide +kernel

private theorem names_3_2799 : ledger2799.coveredSlot ranks2799 3=true :=
  by decide +kernel

private theorem names_4_2799 : ledger2799.coveredSlot ranks2799 4=true :=
  by decide +kernel

private theorem names_5_2799 : ledger2799.coveredSlot ranks2799 5=true :=
  by decide +kernel

private theorem names_6_2799 : ledger2799.coveredSlot ranks2799 6=true :=
  by decide +kernel

private theorem names_7_2799 : ledger2799.coveredSlot ranks2799 7=true :=
  by decide +kernel

private theorem checkedSlots2799 : ledger2799.slotChecks ranks2799=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2799.sortedSlot ranks2799 u && ledger2799.coveredSlot ranks2799 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2799,names_0_2799⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2799,names_1_2799⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2799,names_2_2799⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2799,names_3_2799⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2799,names_4_2799⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2799,names_5_2799⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2799,names_6_2799⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2799,names_7_2799⟩)

theorem covered2799 : ledger2799.Certificate :=
  ledger2799.certificate_fixed ranks2799 checkedSlots2799 (by decide +kernel)

private theorem ordered_0_2873 : ledger2873.sortedSlot ranks2873 0=true :=
  by decide +kernel

private theorem ordered_1_2873 : ledger2873.sortedSlot ranks2873 1=true :=
  by decide +kernel

private theorem ordered_2_2873 : ledger2873.sortedSlot ranks2873 2=true :=
  by decide +kernel

private theorem ordered_3_2873 : ledger2873.sortedSlot ranks2873 3=true :=
  by decide +kernel

private theorem ordered_4_2873 : ledger2873.sortedSlot ranks2873 4=true :=
  by decide +kernel

private theorem ordered_5_2873 : ledger2873.sortedSlot ranks2873 5=true :=
  by decide +kernel

private theorem ordered_6_2873 : ledger2873.sortedSlot ranks2873 6=true :=
  by decide +kernel

private theorem ordered_7_2873 : ledger2873.sortedSlot ranks2873 7=true :=
  by decide +kernel

private theorem names_0_2873 : ledger2873.coveredSlot ranks2873 0=true :=
  by decide +kernel

private theorem names_1_2873 : ledger2873.coveredSlot ranks2873 1=true :=
  by decide +kernel

private theorem names_2_2873 : ledger2873.coveredSlot ranks2873 2=true :=
  by decide +kernel

private theorem names_3_2873 : ledger2873.coveredSlot ranks2873 3=true :=
  by decide +kernel

private theorem names_4_2873 : ledger2873.coveredSlot ranks2873 4=true :=
  by decide +kernel

private theorem names_5_2873 : ledger2873.coveredSlot ranks2873 5=true :=
  by decide +kernel

private theorem names_6_2873 : ledger2873.coveredSlot ranks2873 6=true :=
  by decide +kernel

private theorem names_7_2873 : ledger2873.coveredSlot ranks2873 7=true :=
  by decide +kernel

private theorem checkedSlots2873 : ledger2873.slotChecks ranks2873=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2873.sortedSlot ranks2873 u && ledger2873.coveredSlot ranks2873 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2873,names_0_2873⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2873,names_1_2873⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2873,names_2_2873⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2873,names_3_2873⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2873,names_4_2873⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2873,names_5_2873⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2873,names_6_2873⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2873,names_7_2873⟩)

theorem covered2873 : ledger2873.Certificate :=
  ledger2873.certificate_fixed ranks2873 checkedSlots2873 (by decide +kernel)

private theorem ordered_0_2787 : ledger2787.sortedSlot ranks2787 0=true :=
  by decide +kernel

private theorem ordered_1_2787 : ledger2787.sortedSlot ranks2787 1=true :=
  by decide +kernel

private theorem ordered_2_2787 : ledger2787.sortedSlot ranks2787 2=true :=
  by decide +kernel

private theorem ordered_3_2787 : ledger2787.sortedSlot ranks2787 3=true :=
  by decide +kernel

private theorem ordered_4_2787 : ledger2787.sortedSlot ranks2787 4=true :=
  by decide +kernel

private theorem ordered_5_2787 : ledger2787.sortedSlot ranks2787 5=true :=
  by decide +kernel

private theorem ordered_6_2787 : ledger2787.sortedSlot ranks2787 6=true :=
  by decide +kernel

private theorem ordered_7_2787 : ledger2787.sortedSlot ranks2787 7=true :=
  by decide +kernel

private theorem names_0_2787 : ledger2787.coveredSlot ranks2787 0=true :=
  by decide +kernel

private theorem names_1_2787 : ledger2787.coveredSlot ranks2787 1=true :=
  by decide +kernel

private theorem names_2_2787 : ledger2787.coveredSlot ranks2787 2=true :=
  by decide +kernel

private theorem names_3_2787 : ledger2787.coveredSlot ranks2787 3=true :=
  by decide +kernel

private theorem names_4_2787 : ledger2787.coveredSlot ranks2787 4=true :=
  by decide +kernel

private theorem names_5_2787 : ledger2787.coveredSlot ranks2787 5=true :=
  by decide +kernel

private theorem names_6_2787 : ledger2787.coveredSlot ranks2787 6=true :=
  by decide +kernel

private theorem names_7_2787 : ledger2787.coveredSlot ranks2787 7=true :=
  by decide +kernel

private theorem checkedSlots2787 : ledger2787.slotChecks ranks2787=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2787.sortedSlot ranks2787 u && ledger2787.coveredSlot ranks2787 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2787,names_0_2787⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2787,names_1_2787⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2787,names_2_2787⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2787,names_3_2787⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2787,names_4_2787⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2787,names_5_2787⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2787,names_6_2787⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2787,names_7_2787⟩)

theorem covered2787 : ledger2787.Certificate :=
  ledger2787.certificate_fixed ranks2787 checkedSlots2787 (by decide +kernel)

private theorem ordered_0_2783 : ledger2783.sortedSlot ranks2783 0=true :=
  by decide +kernel

private theorem ordered_1_2783 : ledger2783.sortedSlot ranks2783 1=true :=
  by decide +kernel

private theorem ordered_2_2783 : ledger2783.sortedSlot ranks2783 2=true :=
  by decide +kernel

private theorem ordered_3_2783 : ledger2783.sortedSlot ranks2783 3=true :=
  by decide +kernel

private theorem ordered_4_2783 : ledger2783.sortedSlot ranks2783 4=true :=
  by decide +kernel

private theorem ordered_5_2783 : ledger2783.sortedSlot ranks2783 5=true :=
  by decide +kernel

private theorem ordered_6_2783 : ledger2783.sortedSlot ranks2783 6=true :=
  by decide +kernel

private theorem ordered_7_2783 : ledger2783.sortedSlot ranks2783 7=true :=
  by decide +kernel

private theorem names_0_2783 : ledger2783.coveredSlot ranks2783 0=true :=
  by decide +kernel

private theorem names_1_2783 : ledger2783.coveredSlot ranks2783 1=true :=
  by decide +kernel

private theorem names_2_2783 : ledger2783.coveredSlot ranks2783 2=true :=
  by decide +kernel

private theorem names_3_2783 : ledger2783.coveredSlot ranks2783 3=true :=
  by decide +kernel

private theorem names_4_2783 : ledger2783.coveredSlot ranks2783 4=true :=
  by decide +kernel

private theorem names_5_2783 : ledger2783.coveredSlot ranks2783 5=true :=
  by decide +kernel

private theorem names_6_2783 : ledger2783.coveredSlot ranks2783 6=true :=
  by decide +kernel

private theorem names_7_2783 : ledger2783.coveredSlot ranks2783 7=true :=
  by decide +kernel

private theorem checkedSlots2783 : ledger2783.slotChecks ranks2783=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2783.sortedSlot ranks2783 u && ledger2783.coveredSlot ranks2783 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2783,names_0_2783⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2783,names_1_2783⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2783,names_2_2783⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2783,names_3_2783⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2783,names_4_2783⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2783,names_5_2783⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2783,names_6_2783⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2783,names_7_2783⟩)

theorem covered2783 : ledger2783.Certificate :=
  ledger2783.certificate_fixed ranks2783 checkedSlots2783 (by decide +kernel)

private theorem ordered_0_2857 : ledger2857.sortedSlot ranks2857 0=true :=
  by decide +kernel

private theorem ordered_1_2857 : ledger2857.sortedSlot ranks2857 1=true :=
  by decide +kernel

private theorem ordered_2_2857 : ledger2857.sortedSlot ranks2857 2=true :=
  by decide +kernel

private theorem ordered_3_2857 : ledger2857.sortedSlot ranks2857 3=true :=
  by decide +kernel

private theorem ordered_4_2857 : ledger2857.sortedSlot ranks2857 4=true :=
  by decide +kernel

private theorem ordered_5_2857 : ledger2857.sortedSlot ranks2857 5=true :=
  by decide +kernel

private theorem ordered_6_2857 : ledger2857.sortedSlot ranks2857 6=true :=
  by decide +kernel

private theorem ordered_7_2857 : ledger2857.sortedSlot ranks2857 7=true :=
  by decide +kernel

private theorem names_0_2857 : ledger2857.coveredSlot ranks2857 0=true :=
  by decide +kernel

private theorem names_1_2857 : ledger2857.coveredSlot ranks2857 1=true :=
  by decide +kernel

private theorem names_2_2857 : ledger2857.coveredSlot ranks2857 2=true :=
  by decide +kernel

private theorem names_3_2857 : ledger2857.coveredSlot ranks2857 3=true :=
  by decide +kernel

private theorem names_4_2857 : ledger2857.coveredSlot ranks2857 4=true :=
  by decide +kernel

private theorem names_5_2857 : ledger2857.coveredSlot ranks2857 5=true :=
  by decide +kernel

private theorem names_6_2857 : ledger2857.coveredSlot ranks2857 6=true :=
  by decide +kernel

private theorem names_7_2857 : ledger2857.coveredSlot ranks2857 7=true :=
  by decide +kernel

private theorem checkedSlots2857 : ledger2857.slotChecks ranks2857=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2857.sortedSlot ranks2857 u && ledger2857.coveredSlot ranks2857 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2857,names_0_2857⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2857,names_1_2857⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2857,names_2_2857⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2857,names_3_2857⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2857,names_4_2857⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2857,names_5_2857⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2857,names_6_2857⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2857,names_7_2857⟩)

theorem covered2857 : ledger2857.Certificate :=
  ledger2857.certificate_fixed ranks2857 checkedSlots2857 (by decide +kernel)

private theorem ordered_0_2861 : ledger2861.sortedSlot ranks2861 0=true :=
  by decide +kernel

private theorem ordered_1_2861 : ledger2861.sortedSlot ranks2861 1=true :=
  by decide +kernel

private theorem ordered_2_2861 : ledger2861.sortedSlot ranks2861 2=true :=
  by decide +kernel

private theorem ordered_3_2861 : ledger2861.sortedSlot ranks2861 3=true :=
  by decide +kernel

private theorem ordered_4_2861 : ledger2861.sortedSlot ranks2861 4=true :=
  by decide +kernel

private theorem ordered_5_2861 : ledger2861.sortedSlot ranks2861 5=true :=
  by decide +kernel

private theorem ordered_6_2861 : ledger2861.sortedSlot ranks2861 6=true :=
  by decide +kernel

private theorem ordered_7_2861 : ledger2861.sortedSlot ranks2861 7=true :=
  by decide +kernel

private theorem names_0_2861 : ledger2861.coveredSlot ranks2861 0=true :=
  by decide +kernel

private theorem names_1_2861 : ledger2861.coveredSlot ranks2861 1=true :=
  by decide +kernel

private theorem names_2_2861 : ledger2861.coveredSlot ranks2861 2=true :=
  by decide +kernel

private theorem names_3_2861 : ledger2861.coveredSlot ranks2861 3=true :=
  by decide +kernel

private theorem names_4_2861 : ledger2861.coveredSlot ranks2861 4=true :=
  by decide +kernel

private theorem names_5_2861 : ledger2861.coveredSlot ranks2861 5=true :=
  by decide +kernel

private theorem names_6_2861 : ledger2861.coveredSlot ranks2861 6=true :=
  by decide +kernel

private theorem names_7_2861 : ledger2861.coveredSlot ranks2861 7=true :=
  by decide +kernel

private theorem checkedSlots2861 : ledger2861.slotChecks ranks2861=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2861.sortedSlot ranks2861 u && ledger2861.coveredSlot ranks2861 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2861,names_0_2861⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2861,names_1_2861⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2861,names_2_2861⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2861,names_3_2861⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2861,names_4_2861⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2861,names_5_2861⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2861,names_6_2861⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2861,names_7_2861⟩)

theorem covered2861 : ledger2861.Certificate :=
  ledger2861.certificate_fixed ranks2861 checkedSlots2861 (by decide +kernel)

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_2941 : ledger2941.sortedSlot ranks2941 0=true :=
  by decide +kernel

private theorem ordered_1_2941 : ledger2941.sortedSlot ranks2941 1=true :=
  by decide +kernel

private theorem ordered_2_2941 : ledger2941.sortedSlot ranks2941 2=true :=
  by decide +kernel

private theorem ordered_3_2941 : ledger2941.sortedSlot ranks2941 3=true :=
  by decide +kernel

private theorem ordered_4_2941 : ledger2941.sortedSlot ranks2941 4=true :=
  by decide +kernel

private theorem ordered_5_2941 : ledger2941.sortedSlot ranks2941 5=true :=
  by decide +kernel

private theorem ordered_6_2941 : ledger2941.sortedSlot ranks2941 6=true :=
  by decide +kernel

private theorem ordered_7_2941 : ledger2941.sortedSlot ranks2941 7=true :=
  by decide +kernel

private theorem names_0_2941 : ledger2941.coveredSlot ranks2941 0=true :=
  by decide +kernel

private theorem names_1_2941 : ledger2941.coveredSlot ranks2941 1=true :=
  by decide +kernel

private theorem names_2_2941 : ledger2941.coveredSlot ranks2941 2=true :=
  by decide +kernel

private theorem names_3_2941 : ledger2941.coveredSlot ranks2941 3=true :=
  by decide +kernel

private theorem names_4_2941 : ledger2941.coveredSlot ranks2941 4=true :=
  by decide +kernel

private theorem names_5_2941 : ledger2941.coveredSlot ranks2941 5=true :=
  by decide +kernel

private theorem names_6_2941 : ledger2941.coveredSlot ranks2941 6=true :=
  by decide +kernel

private theorem names_7_2941 : ledger2941.coveredSlot ranks2941 7=true :=
  by decide +kernel

private theorem checkedSlots2941 : ledger2941.slotChecks ranks2941=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2941.sortedSlot ranks2941 u && ledger2941.coveredSlot ranks2941 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2941,names_0_2941⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2941,names_1_2941⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2941,names_2_2941⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2941,names_3_2941⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2941,names_4_2941⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2941,names_5_2941⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2941,names_6_2941⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2941,names_7_2941⟩)

private theorem pairs0_2941 : (List.finRange 8).all (ledger2941.rawTestPair ranks2941 0)=true :=
  by decide +kernel

private theorem pairs1_2941 : (List.finRange 8).all (ledger2941.rawTestPair ranks2941 1)=true :=
  by decide +kernel

private theorem pair2_3_2941 : ledger2941.rawTestPair ranks2941 2 3=true :=
  by decide +kernel

private theorem pair2_4_2941 : ledger2941.rawTestPair ranks2941 2 4=true :=
  by decide +kernel

private theorem pair2_5_2941 : ledger2941.rawTestPair ranks2941 2 5=true :=
  by decide +kernel

private theorem pair2_6_2941 : ledger2941.rawTestPair ranks2941 2 6=true :=
  by decide +kernel

private theorem pair2_7_2941 : ledger2941.rawTestPair ranks2941 2 7=true :=
  by decide +kernel

private theorem pairs2_2941 : (List.finRange 8).all (ledger2941.rawTestPair ranks2941 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger2941.rawTestPair ranks2941 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_2941 pair2_4_2941 pair2_5_2941 pair2_6_2941 pair2_7_2941

private theorem pairs3_2941 : (List.finRange 8).all (ledger2941.rawTestPair ranks2941 3)=true :=
  by decide +kernel

private theorem pairs4_2941 : (List.finRange 8).all (ledger2941.rawTestPair ranks2941 4)=true :=
  by decide +kernel

private theorem pairs5_2941 : (List.finRange 8).all (ledger2941.rawTestPair ranks2941 5)=true :=
  by decide +kernel

private theorem pairs6_2941 : (List.finRange 8).all (ledger2941.rawTestPair ranks2941 6)=true :=
  by decide +kernel

private theorem pairs7_2941 : (List.finRange 8).all (ledger2941.rawTestPair ranks2941 7)=true :=
  by decide +kernel

private theorem tail_0_2941 : ledger2941.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_2941 : ledger2941.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_2941 : ledger2941.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_2941 : ledger2941.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_2941 : ledger2941.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_2941 : ledger2941.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_2941 : ledger2941.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_2941 : ledger2941.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_2941 : ledger2941.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_2941 : ledger2941.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_2941 : ledger2941.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_2941 : ledger2941.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_2941 : ledger2941.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_2941 : ledger2941.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_2941 : ledger2941.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_2941 : ledger2941.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader2941 : ledger2941.searchHeader ranks2941=true :=
  ledger2941.header_of_parts ranks2941 checkedSlots2941
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger2941.rawTestPair ranks2941 u)) pairs0_2941 pairs1_2941 pairs2_2941 pairs3_2941 pairs4_2941 pairs5_2941 pairs6_2941 pairs7_2941)
    (PriceSearch.PriceLedger.sixteen (p:=ledger2941.tailWindow) tail_0_2941 tail_1_2941 tail_2_2941 tail_3_2941 tail_4_2941 tail_5_2941 tail_6_2941 tail_7_2941 tail_8_2941 tail_9_2941 tail_10_2941 tail_11_2941 tail_12_2941 tail_13_2941 tail_14_2941 tail_15_2941)

private def state2941_0000 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,4),(1,0,1),(0,1,2)],[2,3,5,6,7],695353344⟩

private theorem verified2941_0000 : state2941_0000.Tested ledger2941 ranks2941 :=
  by decide +kernel

private def state2941_0001 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,4),(1,0,1)],[0,2,3,5,6,7],462618624⟩

private def saved2941_0001 : PriceSearch.Saved ledger2941 ranks2941 :=
  PriceSearch.Saved.insert state2941_0000 verified2941_0000 (
    PriceSearch.Saved.empty ledger2941 ranks2941)

private theorem verified2941_0001 : state2941_0001.Tested ledger2941 ranks2941 :=
  saved2941_0001.completes state2941_0001 (by decide +kernel)

private def state2941_0002 : PriceSearch.SearchPosition := ⟨4,10,[(4,1,5),(1,0,1),(3,0,2),(6,1,3)],[0,2,5,7],915468288⟩

private theorem verified2941_0002 : state2941_0002.Tested ledger2941 ranks2941 :=
  by decide +kernel

private def state2941_0003 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,5),(1,0,1),(3,0,2)],[0,2,5,6,7],714866688⟩

private def saved2941_0003 : PriceSearch.Saved ledger2941 ranks2941 :=
  PriceSearch.Saved.insert state2941_0002 verified2941_0002 (
    PriceSearch.Saved.empty ledger2941 ranks2941)

private theorem verified2941_0003 : state2941_0003.Tested ledger2941 ranks2941 :=
  saved2941_0003.completes state2941_0003 (by decide +kernel)

private def state2941_0004 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,5),(1,0,1),(3,0,6)],[0,2,5,6,7],661192704⟩

private theorem verified2941_0004 : state2941_0004.Tested ledger2941 ranks2941 :=
  by decide +kernel

private def state2941_0005 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,5),(1,0,1),(3,0,8)],[0,2,5,6,7],660209664⟩

private theorem verified2941_0005 : state2941_0005.Tested ledger2941 ranks2941 :=
  by decide +kernel

private def state2941_0006 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,5),(1,0,1),(3,0,7)],[0,2,5,6,7],659226624⟩

private theorem verified2941_0006 : state2941_0006.Tested ledger2941 ranks2941 :=
  by decide +kernel

private def state2941_0007 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,5),(1,0,1)],[0,2,3,5,6,7],483852288⟩

private def saved2941_0007 : PriceSearch.Saved ledger2941 ranks2941 :=
  PriceSearch.Saved.insert state2941_0003 verified2941_0003 (
    PriceSearch.Saved.insert state2941_0004 verified2941_0004 (
    PriceSearch.Saved.insert state2941_0005 verified2941_0005 (
    PriceSearch.Saved.insert state2941_0006 verified2941_0006 (
    PriceSearch.Saved.empty ledger2941 ranks2941))))

private theorem verified2941_0007 : state2941_0007.Tested ledger2941 ranks2941 :=
  saved2941_0007.completes state2941_0007 (by decide +kernel)

private def state2941_0008 : PriceSearch.SearchPosition := ⟨7,10,[(4,1,7)],[0,1,2,3,5,6,7],221011968⟩

private theorem verified2941_0008 : state2941_0008.Tested ledger2941 ranks2941 :=
  by decide +kernel

private def state2941_0009 : PriceSearch.SearchPosition := ⟨7,11,[(4,1,10)],[0,1,2,3,5,6,7],214315008⟩

private theorem verified2941_0009 : state2941_0009.Tested ledger2941 ranks2941 :=
  by decide +kernel

private def state2941_0010 : PriceSearch.SearchPosition := ⟨7,10,[(4,1,5)],[0,1,2,3,5,6,7],234774528⟩

private def saved2941_0010 : PriceSearch.Saved ledger2941 ranks2941 :=
  PriceSearch.Saved.insert state2941_0007 verified2941_0007 (
    PriceSearch.Saved.empty ledger2941 ranks2941)

private theorem verified2941_0010 : state2941_0010.Tested ledger2941 ranks2941 :=
  saved2941_0010.completes state2941_0010 (by decide +kernel)

private def state2941_0011 : PriceSearch.SearchPosition := ⟨7,10,[(4,1,4)],[0,1,2,3,5,6,7],246423552⟩

private def saved2941_0011 : PriceSearch.Saved ledger2941 ranks2941 :=
  PriceSearch.Saved.insert state2941_0001 verified2941_0001 (
    PriceSearch.Saved.empty ledger2941 ranks2941)

private theorem verified2941_0011 : state2941_0011.Tested ledger2941 ranks2941 :=
  saved2941_0011.completes state2941_0011 (by decide +kernel)

private def state2941_0012 : PriceSearch.SearchPosition := ⟨7,10,[(4,1,8)],[0,1,2,3,5,6,7],215789568⟩

private theorem verified2941_0012 : state2941_0012.Tested ledger2941 ranks2941 :=
  by decide +kernel

private def state2941_0013 : PriceSearch.SearchPosition := ⟨7,10,[(4,1,2)],[0,1,2,3,5,6,7],212840448⟩

private theorem verified2941_0013 : state2941_0013.Tested ledger2941 ranks2941 :=
  by decide +kernel

private def state2941_0014 : PriceSearch.SearchPosition := ledger2941.rootPosition

private def saved2941_0014 : PriceSearch.Saved ledger2941 ranks2941 :=
  PriceSearch.Saved.insert state2941_0008 verified2941_0008 (
    PriceSearch.Saved.insert state2941_0009 verified2941_0009 (
    PriceSearch.Saved.insert state2941_0010 verified2941_0010 (
    PriceSearch.Saved.insert state2941_0011 verified2941_0011 (
    PriceSearch.Saved.insert state2941_0012 verified2941_0012 (
    PriceSearch.Saved.insert state2941_0013 verified2941_0013 (
    PriceSearch.Saved.empty ledger2941 ranks2941))))))

private theorem verified2941_0014 : state2941_0014.Tested ledger2941 ranks2941 :=
  saved2941_0014.completes state2941_0014 (by decide +kernel)

theorem covered2941 : ledger2941.Certificate :=
  ledger2941.certificate_search ranks2941 checkedHeader2941 verified2941_0014

end Levine.BookPair.PriceChecks
