import Levine.BookPairPriceData.Part002
import Levine.BookPairPriceData.Part003
import Levine.BookPairPriceData.Part004
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part002
import Levine.BookPairPriceRankData.Part003
import Levine.BookPairPriceRankData.Part004
import Levine.BookPairPriceSlotChecks
import Levine.Quotient.CensusBoolean


namespace Levine.BookPair.Verified.Endpoints
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0006 : ledger0006.sortedSlot ranks0006 0=true :=
  by kernel_check_true

private theorem ordered_1_0006 : ledger0006.sortedSlot ranks0006 1=true :=
  by kernel_check_true

private theorem ordered_2_0006 : ledger0006.sortedSlot ranks0006 2=true :=
  by kernel_check_true

private theorem ordered_3_0006 : ledger0006.sortedSlot ranks0006 3=true :=
  by kernel_check_true

private theorem ordered_4_0006 : ledger0006.sortedSlot ranks0006 4=true :=
  by kernel_check_true

private theorem ordered_5_0006 : ledger0006.sortedSlot ranks0006 5=true :=
  by kernel_check_true

private theorem ordered_6_0006 : ledger0006.sortedSlot ranks0006 6=true :=
  by kernel_check_true

private theorem ordered_7_0006 : ledger0006.sortedSlot ranks0006 7=true :=
  by kernel_check_true

private theorem names_0_0006 : ledger0006.coveredSlot ranks0006 0=true :=
  by kernel_check_true

private theorem names_1_0006 : ledger0006.coveredSlot ranks0006 1=true :=
  by kernel_check_true

private theorem names_2_0006 : ledger0006.coveredSlot ranks0006 2=true :=
  by kernel_check_true

private theorem names_3_0006 : ledger0006.coveredSlot ranks0006 3=true :=
  by kernel_check_true

private theorem names_4_0006 : ledger0006.coveredSlot ranks0006 4=true :=
  by kernel_check_true

private theorem names_5_0006 : ledger0006.coveredSlot ranks0006 5=true :=
  by kernel_check_true

private theorem names_6_0006 : ledger0006.coveredSlot ranks0006 6=true :=
  by kernel_check_true

private theorem names_7_0006 : ledger0006.coveredSlot ranks0006 7=true :=
  by kernel_check_true

private theorem checkedSlots0006 : ledger0006.slotChecks ranks0006=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0006.sortedSlot ranks0006 u && ledger0006.coveredSlot ranks0006 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0006,names_0_0006⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0006,names_1_0006⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0006,names_2_0006⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0006,names_3_0006⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0006,names_4_0006⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0006,names_5_0006⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0006,names_6_0006⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0006,names_7_0006⟩)

private theorem pairs0_0006 : (List.finRange 8).all (ledger0006.rawTestPair ranks0006 0)=true :=
  by kernel_check_true

private theorem pairs1_0006 : (List.finRange 8).all (ledger0006.rawTestPair ranks0006 1)=true :=
  by kernel_check_true

private theorem pairs2_0006 : (List.finRange 8).all (ledger0006.rawTestPair ranks0006 2)=true :=
  by kernel_check_true

private theorem pairs3_0006 : (List.finRange 8).all (ledger0006.rawTestPair ranks0006 3)=true :=
  by kernel_check_true

private theorem pairs4_0006 : (List.finRange 8).all (ledger0006.rawTestPair ranks0006 4)=true :=
  by kernel_check_true

private theorem pairs5_0006 : (List.finRange 8).all (ledger0006.rawTestPair ranks0006 5)=true :=
  by kernel_check_true

private theorem pairs6_0006 : (List.finRange 8).all (ledger0006.rawTestPair ranks0006 6)=true :=
  by kernel_check_true

private theorem pairs7_0006 : (List.finRange 8).all (ledger0006.rawTestPair ranks0006 7)=true :=
  by kernel_check_true

private theorem tail_0_0006 : ledger0006.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0006 : ledger0006.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0006 : ledger0006.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0006 : ledger0006.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0006 : ledger0006.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0006 : ledger0006.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0006 : ledger0006.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0006 : ledger0006.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0006 : ledger0006.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0006 : ledger0006.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0006 : ledger0006.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0006 : ledger0006.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0006 : ledger0006.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0006 : ledger0006.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0006 : ledger0006.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0006 : ledger0006.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0006 : ledger0006.searchHeader ranks0006=true :=
  ledger0006.header_of_parts ranks0006 checkedSlots0006
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0006.rawTestPair ranks0006 u)) pairs0_0006 pairs1_0006 pairs2_0006 pairs3_0006 pairs4_0006 pairs5_0006 pairs6_0006 pairs7_0006)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0006.tailWindow) tail_0_0006 tail_1_0006 tail_2_0006 tail_3_0006 tail_4_0006 tail_5_0006 tail_6_0006 tail_7_0006 tail_8_0006 tail_9_0006 tail_10_0006 tail_11_0006 tail_12_0006 tail_13_0006 tail_14_0006 tail_15_0006)

private def state0006_0000 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,2),(4,1,2)],[0,2,3,5,6],640548864⟩

private theorem verified0006_0000 : state0006_0000.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0001 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,2),(4,1,4)],[0,2,3,5,6],651558912⟩

private theorem verified0006_0001 : state0006_0001.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0002 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,3),(4,1,3)],[0,2,3,5,6],640548864⟩

private theorem verified0006_0002 : state0006_0002.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0003 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,3),(4,1,4)],[0,2,3,5,6],651558912⟩

private theorem verified0006_0003 : state0006_0003.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0004 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,3),(4,1,2)],[0,2,3,5,6],622067712⟩

private theorem verified0006_0004 : state0006_0004.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0005 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(7,0,4),(3,0,2),(5,0,3)],[0,2,4,6],865665024⟩

private theorem verified0006_0005 : state0006_0005.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0006 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,4),(3,0,2)],[0,2,4,5,6],672006144⟩

private def saved0006_0006 : PriceSearch.Saved ledger0006 ranks0006 :=
  PriceSearch.Saved.insert state0006_0005 verified0006_0005 (
    PriceSearch.Saved.empty ledger0006 ranks0006)

private theorem verified0006_0006 : state0006_0006.Tested ledger0006 ranks0006 :=
  saved0006_0006.completes state0006_0006 (by decide +kernel)

private def state0006_0007 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,4),(3,0,1)],[0,2,4,5,6],638779392⟩

private theorem verified0006_0007 : state0006_0007.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0008 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,4),(3,0,4)],[0,2,4,5,6],630718464⟩

private theorem verified0006_0008 : state0006_0008.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0009 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(7,0,4),(3,0,10)],[0,2,4,5,6],625311744⟩

private theorem verified0006_0009 : state0006_0009.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0010 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,4),(3,0,3)],[0,2,4,5,6],618921984⟩

private theorem verified0006_0010 : state0006_0010.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0011 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(7,0,10),(4,1,4)],[0,2,3,5,6],637108224⟩

private theorem verified0006_0011 : state0006_0011.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0012 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,0,4)],[0,2,3,4,5,6],465764352⟩

private def saved0006_0012 : PriceSearch.Saved ledger0006 ranks0006 :=
  PriceSearch.Saved.insert state0006_0006 verified0006_0006 (
    PriceSearch.Saved.insert state0006_0007 verified0006_0007 (
    PriceSearch.Saved.insert state0006_0008 verified0006_0008 (
    PriceSearch.Saved.insert state0006_0009 verified0006_0009 (
    PriceSearch.Saved.insert state0006_0010 verified0006_0010 (
    PriceSearch.Saved.empty ledger0006 ranks0006)))))

private theorem verified0006_0012 : state0006_0012.Tested ledger0006 ranks0006 :=
  saved0006_0012.completes state0006_0012 (by decide +kernel)

private def state0006_0013 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,0,2)],[0,2,3,4,5,6],432340992⟩

private def saved0006_0013 : PriceSearch.Saved ledger0006 ranks0006 :=
  PriceSearch.Saved.insert state0006_0000 verified0006_0000 (
    PriceSearch.Saved.insert state0006_0001 verified0006_0001 (
    PriceSearch.Saved.empty ledger0006 ranks0006))

private theorem verified0006_0013 : state0006_0013.Tested ledger0006 ranks0006 :=
  saved0006_0013.completes state0006_0013 (by decide +kernel)

private def state0006_0014 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,0,6)],[0,2,3,4,5,6],419561472⟩

private theorem verified0006_0014 : state0006_0014.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0015 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,0,9)],[0,2,3,4,5,6],419561472⟩

private theorem verified0006_0015 : state0006_0015.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0016 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(7,0,10)],[0,2,3,4,5,6],423002112⟩

private def saved0006_0016 : PriceSearch.Saved ledger0006 ranks0006 :=
  PriceSearch.Saved.insert state0006_0011 verified0006_0011 (
    PriceSearch.Saved.empty ledger0006 ranks0006)

private theorem verified0006_0016 : state0006_0016.Tested ledger0006 ranks0006 :=
  saved0006_0016.completes state0006_0016 (by decide +kernel)

private def state0006_0017 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,0,3)],[0,2,3,4,5,6],432340992⟩

private def saved0006_0017 : PriceSearch.Saved ledger0006 ranks0006 :=
  PriceSearch.Saved.insert state0006_0002 verified0006_0002 (
    PriceSearch.Saved.insert state0006_0003 verified0006_0003 (
    PriceSearch.Saved.insert state0006_0004 verified0006_0004 (
    PriceSearch.Saved.empty ledger0006 ranks0006)))

private theorem verified0006_0017 : state0006_0017.Tested ledger0006 ranks0006 :=
  saved0006_0017.completes state0006_0017 (by decide +kernel)

private def state0006_0018 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,0,5)],[0,2,3,4,5,6],415629312⟩

private theorem verified0006_0018 : state0006_0018.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0019 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,0,7)],[0,2,3,4,5,6],415629312⟩

private theorem verified0006_0019 : state0006_0019.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0020 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,0,8)],[0,2,3,4,5,6],415629312⟩

private theorem verified0006_0020 : state0006_0020.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0021 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,0,1)],[0,2,3,4,5,6],398721024⟩

private theorem verified0006_0021 : state0006_0021.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0022 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(4,1,2),(7,0,2)],[0,2,3,5,6],633864192⟩

private theorem verified0006_0022 : state0006_0022.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0023 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,2),(4,1,3),(7,0,3),(3,0,1)],[0,2,5,6],897122304⟩

private theorem verified0006_0023 : state0006_0023.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0024 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(4,1,3),(7,0,3)],[0,2,3,5,6],671023104⟩

private def saved0006_0024 : PriceSearch.Saved ledger0006 ranks0006 :=
  PriceSearch.Saved.insert state0006_0023 verified0006_0023 (
    PriceSearch.Saved.empty ledger0006 ranks0006)

private theorem verified0006_0024 : state0006_0024.Tested ledger0006 ranks0006 :=
  saved0006_0024.completes state0006_0024 (by decide +kernel)

private def state0006_0025 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(4,1,3),(7,0,4)],[0,2,3,5,6],621477888⟩

private theorem verified0006_0025 : state0006_0025.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0026 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(4,1,3),(7,0,2)],[0,2,3,5,6],613220352⟩

private theorem verified0006_0026 : state0006_0026.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0027 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(4,1,4),(7,0,4)],[0,2,3,5,6],655294464⟩

private theorem verified0006_0027 : state0006_0027.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0028 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(4,1,3)],[0,2,3,5,6,7],451018752⟩

private def saved0006_0028 : PriceSearch.Saved ledger0006 ranks0006 :=
  PriceSearch.Saved.insert state0006_0024 verified0006_0024 (
    PriceSearch.Saved.insert state0006_0025 verified0006_0025 (
    PriceSearch.Saved.insert state0006_0026 verified0006_0026 (
    PriceSearch.Saved.empty ledger0006 ranks0006)))

private theorem verified0006_0028 : state0006_0028.Tested ledger0006 ranks0006 :=
  saved0006_0028.completes state0006_0028 (by decide +kernel)

private def state0006_0029 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(4,1,2)],[0,2,3,5,6,7],431357952⟩

private def saved0006_0029 : PriceSearch.Saved ledger0006 ranks0006 :=
  PriceSearch.Saved.insert state0006_0022 verified0006_0022 (
    PriceSearch.Saved.empty ledger0006 ranks0006)

private theorem verified0006_0029 : state0006_0029.Tested ledger0006 ranks0006 :=
  saved0006_0029.completes state0006_0029 (by decide +kernel)

private def state0006_0030 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(4,1,4)],[0,2,3,5,6,7],431357952⟩

private def saved0006_0030 : PriceSearch.Saved ledger0006 ranks0006 :=
  PriceSearch.Saved.insert state0006_0027 verified0006_0027 (
    PriceSearch.Saved.empty ledger0006 ranks0006)

private theorem verified0006_0030 : state0006_0030.Tested ledger0006 ranks0006 :=
  saved0006_0030.completes state0006_0030 (by decide +kernel)

private def state0006_0031 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(4,1,10)],[0,2,3,5,6,7],414154752⟩

private theorem verified0006_0031 : state0006_0031.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0032 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(4,1,6)],[0,2,3,5,6,7],410714112⟩

private theorem verified0006_0032 : state0006_0032.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0033 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(4,1,9)],[0,2,3,5,6,7],410714112⟩

private theorem verified0006_0033 : state0006_0033.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0034 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(4,1,8)],[0,2,3,5,6,7],407764992⟩

private theorem verified0006_0034 : state0006_0034.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0035 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(4,1,5)],[0,2,3,5,6,7],407764992⟩

private theorem verified0006_0035 : state0006_0035.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0036 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,3),(4,1,2),(7,0,2),(3,0,4)],[0,2,5,6],858783744⟩

private theorem verified0006_0036 : state0006_0036.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0037 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(4,1,2),(7,0,2)],[0,2,3,5,6],671023104⟩

private def saved0006_0037 : PriceSearch.Saved ledger0006 ranks0006 :=
  PriceSearch.Saved.insert state0006_0036 verified0006_0036 (
    PriceSearch.Saved.empty ledger0006 ranks0006)

private theorem verified0006_0037 : state0006_0037.Tested ledger0006 ranks0006 :=
  saved0006_0037.completes state0006_0037 (by decide +kernel)

private def state0006_0038 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(4,1,2),(7,0,4)],[0,2,3,5,6],621477888⟩

private theorem verified0006_0038 : state0006_0038.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0039 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(4,1,2),(7,0,3)],[0,2,3,5,6],613220352⟩

private theorem verified0006_0039 : state0006_0039.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0040 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,3),(4,1,2),(7,0,10)],[0,2,3,5,6],610762752⟩

private theorem verified0006_0040 : state0006_0040.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0041 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(4,1,3),(7,0,3)],[0,2,3,5,6],633864192⟩

private theorem verified0006_0041 : state0006_0041.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0042 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(4,1,4),(7,0,4)],[0,2,3,5,6],655294464⟩

private theorem verified0006_0042 : state0006_0042.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0043 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(4,1,2)],[0,2,3,5,6,7],451018752⟩

private def saved0006_0043 : PriceSearch.Saved ledger0006 ranks0006 :=
  PriceSearch.Saved.insert state0006_0037 verified0006_0037 (
    PriceSearch.Saved.insert state0006_0038 verified0006_0038 (
    PriceSearch.Saved.insert state0006_0039 verified0006_0039 (
    PriceSearch.Saved.insert state0006_0040 verified0006_0040 (
    PriceSearch.Saved.empty ledger0006 ranks0006))))

private theorem verified0006_0043 : state0006_0043.Tested ledger0006 ranks0006 :=
  saved0006_0043.completes state0006_0043 (by decide +kernel)

private def state0006_0044 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(4,1,3)],[0,2,3,5,6,7],431357952⟩

private def saved0006_0044 : PriceSearch.Saved ledger0006 ranks0006 :=
  PriceSearch.Saved.insert state0006_0041 verified0006_0041 (
    PriceSearch.Saved.empty ledger0006 ranks0006)

private theorem verified0006_0044 : state0006_0044.Tested ledger0006 ranks0006 :=
  saved0006_0044.completes state0006_0044 (by decide +kernel)

private def state0006_0045 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(4,1,4)],[0,2,3,5,6,7],431357952⟩

private def saved0006_0045 : PriceSearch.Saved ledger0006 ranks0006 :=
  PriceSearch.Saved.insert state0006_0042 verified0006_0042 (
    PriceSearch.Saved.empty ledger0006 ranks0006)

private theorem verified0006_0045 : state0006_0045.Tested ledger0006 ranks0006 :=
  saved0006_0045.completes state0006_0045 (by decide +kernel)

private def state0006_0046 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,3),(4,1,10)],[0,2,3,5,6,7],414154752⟩

private theorem verified0006_0046 : state0006_0046.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0047 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(4,1,9)],[0,2,3,5,6,7],410714112⟩

private theorem verified0006_0047 : state0006_0047.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0048 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(4,1,6)],[0,2,3,5,6,7],410714112⟩

private theorem verified0006_0048 : state0006_0048.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0049 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(4,1,7)],[0,2,3,5,6,7],407764992⟩

private theorem verified0006_0049 : state0006_0049.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0050 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(4,1,8)],[0,2,3,5,6,7],407764992⟩

private theorem verified0006_0050 : state0006_0050.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0051 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,1,2)],[0,2,3,5,6,7],388104192⟩

private theorem verified0006_0051 : state0006_0051.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0052 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(4,1,2)],[0,2,3,5,6,7],413171712⟩

private theorem verified0006_0052 : state0006_0052.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0053 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(4,1,3)],[0,2,3,5,6,7],413171712⟩

private theorem verified0006_0053 : state0006_0053.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0054 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(4,1,4)],[0,2,3,5,6,7],406781952⟩

private theorem verified0006_0054 : state0006_0054.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0055 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(4,1,11)],[0,2,3,5,6,7],393265152⟩

private theorem verified0006_0055 : state0006_0055.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0056 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(4,1,0)],[0,2,3,5,6,7],394493952⟩

private theorem verified0006_0056 : state0006_0056.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0057 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(4,1,9)],[0,2,3,5,6,7],390070272⟩

private theorem verified0006_0057 : state0006_0057.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0058 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(4,1,6)],[0,2,3,5,6,7],390070272⟩

private theorem verified0006_0058 : state0006_0058.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0059 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(4,1,2)],[0,2,3,5,6,7],410714112⟩

private theorem verified0006_0059 : state0006_0059.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0060 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(4,1,3)],[0,2,3,5,6,7],410714112⟩

private theorem verified0006_0060 : state0006_0060.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0061 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(4,1,4)],[0,2,3,5,6,7],404815872⟩

private theorem verified0006_0061 : state0006_0061.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0062 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,6),(4,1,10)],[0,2,3,5,6,7],391053312⟩

private theorem verified0006_0062 : state0006_0062.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0063 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(4,1,0)],[0,2,3,5,6,7],392036352⟩

private theorem verified0006_0063 : state0006_0063.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0064 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(4,1,2)],[0,2,3,5,6,7],410714112⟩

private theorem verified0006_0064 : state0006_0064.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0065 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(4,1,3)],[0,2,3,5,6,7],410714112⟩

private theorem verified0006_0065 : state0006_0065.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0066 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(4,1,4)],[0,2,3,5,6,7],404815872⟩

private theorem verified0006_0066 : state0006_0066.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0067 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(4,1,10)],[0,2,3,5,6,7],391053312⟩

private theorem verified0006_0067 : state0006_0067.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0068 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(4,1,0)],[0,2,3,5,6,7],392036352⟩

private theorem verified0006_0068 : state0006_0068.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0069 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(4,1,2)],[0,2,3,5,6,7],407764992⟩

private theorem verified0006_0069 : state0006_0069.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0070 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(4,1,3)],[0,2,3,5,6,7],407764992⟩

private theorem verified0006_0070 : state0006_0070.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0071 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(4,1,4)],[0,2,3,5,6,7],401866752⟩

private theorem verified0006_0071 : state0006_0071.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0072 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,5),(4,1,10)],[0,2,3,5,6,7],388595712⟩

private theorem verified0006_0072 : state0006_0072.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0073 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(4,1,2)],[0,2,3,5,6,7],407764992⟩

private theorem verified0006_0073 : state0006_0073.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0074 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(4,1,3)],[0,2,3,5,6,7],407764992⟩

private theorem verified0006_0074 : state0006_0074.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0075 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(4,1,4)],[0,2,3,5,6,7],401866752⟩

private theorem verified0006_0075 : state0006_0075.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0076 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(4,1,10)],[0,2,3,5,6,7],388595712⟩

private theorem verified0006_0076 : state0006_0076.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0077 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(4,1,2)],[0,2,3,5,6,7],405798912⟩

private theorem verified0006_0077 : state0006_0077.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0078 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(4,1,3)],[0,2,3,5,6,7],405798912⟩

private theorem verified0006_0078 : state0006_0078.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0079 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(4,1,4)],[0,2,3,5,6,7],399900672⟩

private theorem verified0006_0079 : state0006_0079.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0080 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,8)],[0,2,3,4,5,6,7],204275712⟩

private def saved0006_0080 : PriceSearch.Saved ledger0006 ranks0006 :=
  PriceSearch.Saved.insert state0006_0077 verified0006_0077 (
    PriceSearch.Saved.insert state0006_0078 verified0006_0078 (
    PriceSearch.Saved.insert state0006_0079 verified0006_0079 (
    PriceSearch.Saved.empty ledger0006 ranks0006)))

private theorem verified0006_0080 : state0006_0080.Tested ledger0006 ranks0006 :=
  saved0006_0080.completes state0006_0080 (by decide +kernel)

private def state0006_0081 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,3)],[0,2,3,4,5,6,7],229834752⟩

private def saved0006_0081 : PriceSearch.Saved ledger0006 ranks0006 :=
  PriceSearch.Saved.insert state0006_0043 verified0006_0043 (
    PriceSearch.Saved.insert state0006_0044 verified0006_0044 (
    PriceSearch.Saved.insert state0006_0045 verified0006_0045 (
    PriceSearch.Saved.insert state0006_0046 verified0006_0046 (
    PriceSearch.Saved.insert state0006_0047 verified0006_0047 (
    PriceSearch.Saved.insert state0006_0048 verified0006_0048 (
    PriceSearch.Saved.insert state0006_0049 verified0006_0049 (
    PriceSearch.Saved.insert state0006_0050 verified0006_0050 (
    PriceSearch.Saved.empty ledger0006 ranks0006))))))))

private theorem verified0006_0081 : state0006_0081.Tested ledger0006 ranks0006 :=
  saved0006_0081.completes state0006_0081 (by decide +kernel)

private def state0006_0082 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,5)],[0,2,3,4,5,6,7],206241792⟩

private def saved0006_0082 : PriceSearch.Saved ledger0006 ranks0006 :=
  PriceSearch.Saved.insert state0006_0069 verified0006_0069 (
    PriceSearch.Saved.insert state0006_0070 verified0006_0070 (
    PriceSearch.Saved.insert state0006_0071 verified0006_0071 (
    PriceSearch.Saved.insert state0006_0072 verified0006_0072 (
    PriceSearch.Saved.empty ledger0006 ranks0006))))

private theorem verified0006_0082 : state0006_0082.Tested ledger0006 ranks0006 :=
  saved0006_0082.completes state0006_0082 (by decide +kernel)

private def state0006_0083 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,7)],[0,2,3,4,5,6,7],206241792⟩

private def saved0006_0083 : PriceSearch.Saved ledger0006 ranks0006 :=
  PriceSearch.Saved.insert state0006_0073 verified0006_0073 (
    PriceSearch.Saved.insert state0006_0074 verified0006_0074 (
    PriceSearch.Saved.insert state0006_0075 verified0006_0075 (
    PriceSearch.Saved.insert state0006_0076 verified0006_0076 (
    PriceSearch.Saved.empty ledger0006 ranks0006))))

private theorem verified0006_0083 : state0006_0083.Tested ledger0006 ranks0006 :=
  saved0006_0083.completes state0006_0083 (by decide +kernel)

private def state0006_0084 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,10)],[0,2,3,4,5,6,7],212631552⟩

private def saved0006_0084 : PriceSearch.Saved ledger0006 ranks0006 :=
  PriceSearch.Saved.insert state0006_0052 verified0006_0052 (
    PriceSearch.Saved.insert state0006_0053 verified0006_0053 (
    PriceSearch.Saved.insert state0006_0054 verified0006_0054 (
    PriceSearch.Saved.insert state0006_0055 verified0006_0055 (
    PriceSearch.Saved.insert state0006_0056 verified0006_0056 (
    PriceSearch.Saved.insert state0006_0057 verified0006_0057 (
    PriceSearch.Saved.insert state0006_0058 verified0006_0058 (
    PriceSearch.Saved.empty ledger0006 ranks0006)))))))

private theorem verified0006_0084 : state0006_0084.Tested ledger0006 ranks0006 :=
  saved0006_0084.completes state0006_0084 (by decide +kernel)

private def state0006_0085 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,4)],[0,2,3,4,5,6,7],214106112⟩

private def saved0006_0085 : PriceSearch.Saved ledger0006 ranks0006 :=
  PriceSearch.Saved.insert state0006_0051 verified0006_0051 (
    PriceSearch.Saved.empty ledger0006 ranks0006)

private theorem verified0006_0085 : state0006_0085.Tested ledger0006 ranks0006 :=
  saved0006_0085.completes state0006_0085 (by decide +kernel)

private def state0006_0086 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,6)],[0,2,3,4,5,6,7],210173952⟩

private def saved0006_0086 : PriceSearch.Saved ledger0006 ranks0006 :=
  PriceSearch.Saved.insert state0006_0059 verified0006_0059 (
    PriceSearch.Saved.insert state0006_0060 verified0006_0060 (
    PriceSearch.Saved.insert state0006_0061 verified0006_0061 (
    PriceSearch.Saved.insert state0006_0062 verified0006_0062 (
    PriceSearch.Saved.insert state0006_0063 verified0006_0063 (
    PriceSearch.Saved.empty ledger0006 ranks0006)))))

private theorem verified0006_0086 : state0006_0086.Tested ledger0006 ranks0006 :=
  saved0006_0086.completes state0006_0086 (by decide +kernel)

private def state0006_0087 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,9)],[0,2,3,4,5,6,7],210173952⟩

private def saved0006_0087 : PriceSearch.Saved ledger0006 ranks0006 :=
  PriceSearch.Saved.insert state0006_0064 verified0006_0064 (
    PriceSearch.Saved.insert state0006_0065 verified0006_0065 (
    PriceSearch.Saved.insert state0006_0066 verified0006_0066 (
    PriceSearch.Saved.insert state0006_0067 verified0006_0067 (
    PriceSearch.Saved.insert state0006_0068 verified0006_0068 (
    PriceSearch.Saved.empty ledger0006 ranks0006)))))

private theorem verified0006_0087 : state0006_0087.Tested ledger0006 ranks0006 :=
  saved0006_0087.completes state0006_0087 (by decide +kernel)

private def state0006_0088 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,2)],[0,2,3,4,5,6,7],229834752⟩

private def saved0006_0088 : PriceSearch.Saved ledger0006 ranks0006 :=
  PriceSearch.Saved.insert state0006_0028 verified0006_0028 (
    PriceSearch.Saved.insert state0006_0029 verified0006_0029 (
    PriceSearch.Saved.insert state0006_0030 verified0006_0030 (
    PriceSearch.Saved.insert state0006_0031 verified0006_0031 (
    PriceSearch.Saved.insert state0006_0032 verified0006_0032 (
    PriceSearch.Saved.insert state0006_0033 verified0006_0033 (
    PriceSearch.Saved.insert state0006_0034 verified0006_0034 (
    PriceSearch.Saved.insert state0006_0035 verified0006_0035 (
    PriceSearch.Saved.empty ledger0006 ranks0006))))))))

private theorem verified0006_0088 : state0006_0088.Tested ledger0006 ranks0006 :=
  saved0006_0088.completes state0006_0088 (by decide +kernel)

private def state0006_0089 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,1)],[0,2,3,4,5,6,7],240648192⟩

private def saved0006_0089 : PriceSearch.Saved ledger0006 ranks0006 :=
  PriceSearch.Saved.insert state0006_0012 verified0006_0012 (
    PriceSearch.Saved.insert state0006_0013 verified0006_0013 (
    PriceSearch.Saved.insert state0006_0014 verified0006_0014 (
    PriceSearch.Saved.insert state0006_0015 verified0006_0015 (
    PriceSearch.Saved.insert state0006_0016 verified0006_0016 (
    PriceSearch.Saved.insert state0006_0017 verified0006_0017 (
    PriceSearch.Saved.insert state0006_0018 verified0006_0018 (
    PriceSearch.Saved.insert state0006_0019 verified0006_0019 (
    PriceSearch.Saved.insert state0006_0020 verified0006_0020 (
    PriceSearch.Saved.insert state0006_0021 verified0006_0021 (
    PriceSearch.Saved.empty ledger0006 ranks0006))))))))))

private theorem verified0006_0089 : state0006_0089.Tested ledger0006 ranks0006 :=
  saved0006_0089.completes state0006_0089 (by decide +kernel)

private def state0006_0090 : PriceSearch.SearchPosition := ⟨7,10,[(1,4,1)],[0,2,3,4,5,6,7],133496832⟩

private theorem verified0006_0090 : state0006_0090.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0091 : PriceSearch.SearchPosition := ⟨7,11,[(1,10,1)],[0,2,3,4,5,6,7],131530752⟩

private theorem verified0006_0091 : state0006_0091.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0092 : PriceSearch.SearchPosition := ⟨7,10,[(1,6,1)],[0,2,3,4,5,6,7],126615552⟩

private theorem verified0006_0092 : state0006_0092.Tested ledger0006 ranks0006 :=
  by decide +kernel

private def state0006_0093 : PriceSearch.SearchPosition := ledger0006.rootPosition

private def saved0006_0093 : PriceSearch.Saved ledger0006 ranks0006 :=
  PriceSearch.Saved.insert state0006_0080 verified0006_0080 (
    PriceSearch.Saved.insert state0006_0081 verified0006_0081 (
    PriceSearch.Saved.insert state0006_0082 verified0006_0082 (
    PriceSearch.Saved.insert state0006_0083 verified0006_0083 (
    PriceSearch.Saved.insert state0006_0084 verified0006_0084 (
    PriceSearch.Saved.insert state0006_0085 verified0006_0085 (
    PriceSearch.Saved.insert state0006_0086 verified0006_0086 (
    PriceSearch.Saved.insert state0006_0087 verified0006_0087 (
    PriceSearch.Saved.insert state0006_0088 verified0006_0088 (
    PriceSearch.Saved.insert state0006_0089 verified0006_0089 (
    PriceSearch.Saved.insert state0006_0090 verified0006_0090 (
    PriceSearch.Saved.insert state0006_0091 verified0006_0091 (
    PriceSearch.Saved.insert state0006_0092 verified0006_0092 (
    PriceSearch.Saved.empty ledger0006 ranks0006)))))))))))))

private theorem verified0006_0093 : state0006_0093.Tested ledger0006 ranks0006 :=
  saved0006_0093.completes state0006_0093 (by decide +kernel)

theorem covered0006 : ledger0006.Certificate :=
  ledger0006.certificate_search ranks0006 checkedHeader0006 verified0006_0093

end Levine.BookPair.Verified.Endpoints
