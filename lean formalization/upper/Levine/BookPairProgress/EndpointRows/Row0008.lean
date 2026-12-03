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

private theorem ordered_0_0008 : ledger0008.sortedSlot ranks0008 0=true :=
  by kernel_check_true

private theorem ordered_1_0008 : ledger0008.sortedSlot ranks0008 1=true :=
  by kernel_check_true

private theorem ordered_2_0008 : ledger0008.sortedSlot ranks0008 2=true :=
  by kernel_check_true

private theorem ordered_3_0008 : ledger0008.sortedSlot ranks0008 3=true :=
  by kernel_check_true

private theorem ordered_4_0008 : ledger0008.sortedSlot ranks0008 4=true :=
  by kernel_check_true

private theorem ordered_5_0008 : ledger0008.sortedSlot ranks0008 5=true :=
  by kernel_check_true

private theorem ordered_6_0008 : ledger0008.sortedSlot ranks0008 6=true :=
  by kernel_check_true

private theorem ordered_7_0008 : ledger0008.sortedSlot ranks0008 7=true :=
  by kernel_check_true

private theorem names_0_0008 : ledger0008.coveredSlot ranks0008 0=true :=
  by kernel_check_true

private theorem names_1_0008 : ledger0008.coveredSlot ranks0008 1=true :=
  by kernel_check_true

private theorem names_2_0008 : ledger0008.coveredSlot ranks0008 2=true :=
  by kernel_check_true

private theorem names_3_0008 : ledger0008.coveredSlot ranks0008 3=true :=
  by kernel_check_true

private theorem names_4_0008 : ledger0008.coveredSlot ranks0008 4=true :=
  by kernel_check_true

private theorem names_5_0008 : ledger0008.coveredSlot ranks0008 5=true :=
  by kernel_check_true

private theorem names_6_0008 : ledger0008.coveredSlot ranks0008 6=true :=
  by kernel_check_true

private theorem names_7_0008 : ledger0008.coveredSlot ranks0008 7=true :=
  by kernel_check_true

private theorem checkedSlots0008 : ledger0008.slotChecks ranks0008=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0008.sortedSlot ranks0008 u && ledger0008.coveredSlot ranks0008 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0008,names_0_0008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0008,names_1_0008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0008,names_2_0008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0008,names_3_0008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0008,names_4_0008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0008,names_5_0008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0008,names_6_0008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0008,names_7_0008⟩)

private theorem pair0_1_0008 : ledger0008.rawTestPair ranks0008 0 1=true :=
  by kernel_check_true

private theorem pair0_2_0008 : ledger0008.rawTestPair ranks0008 0 2=true :=
  by kernel_check_true

private theorem pair0_3_0008 : ledger0008.rawTestPair ranks0008 0 3=true :=
  by kernel_check_true

private theorem pair0_4_0008 : ledger0008.rawTestPair ranks0008 0 4=true :=
  by kernel_check_true

private theorem pair0_5_0008 : ledger0008.rawTestPair ranks0008 0 5=true :=
  by kernel_check_true

private theorem pair0_6_0008 : ledger0008.rawTestPair ranks0008 0 6=true :=
  by kernel_check_true

private theorem pair0_7_0008 : ledger0008.rawTestPair ranks0008 0 7=true :=
  by kernel_check_true

private theorem pairs0_0008 : (List.finRange 8).all (ledger0008.rawTestPair ranks0008 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0008.rawTestPair ranks0008 0)
    (by decide +kernel) pair0_1_0008 pair0_2_0008 pair0_3_0008 pair0_4_0008 pair0_5_0008 pair0_6_0008 pair0_7_0008

private theorem pairs1_0008 : (List.finRange 8).all (ledger0008.rawTestPair ranks0008 1)=true :=
  by kernel_check_true

private theorem pairs2_0008 : (List.finRange 8).all (ledger0008.rawTestPair ranks0008 2)=true :=
  by kernel_check_true

private theorem pairs3_0008 : (List.finRange 8).all (ledger0008.rawTestPair ranks0008 3)=true :=
  by kernel_check_true

private theorem pairs4_0008 : (List.finRange 8).all (ledger0008.rawTestPair ranks0008 4)=true :=
  by kernel_check_true

private theorem pairs5_0008 : (List.finRange 8).all (ledger0008.rawTestPair ranks0008 5)=true :=
  by kernel_check_true

private theorem pairs6_0008 : (List.finRange 8).all (ledger0008.rawTestPair ranks0008 6)=true :=
  by kernel_check_true

private theorem pairs7_0008 : (List.finRange 8).all (ledger0008.rawTestPair ranks0008 7)=true :=
  by kernel_check_true

private theorem tail_0_0008 : ledger0008.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0008 : ledger0008.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0008 : ledger0008.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0008 : ledger0008.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0008 : ledger0008.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0008 : ledger0008.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0008 : ledger0008.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0008 : ledger0008.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0008 : ledger0008.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0008 : ledger0008.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0008 : ledger0008.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0008 : ledger0008.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0008 : ledger0008.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0008 : ledger0008.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0008 : ledger0008.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0008 : ledger0008.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0008 : ledger0008.searchHeader ranks0008=true :=
  ledger0008.header_of_parts ranks0008 checkedSlots0008
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0008.rawTestPair ranks0008 u)) pairs0_0008 pairs1_0008 pairs2_0008 pairs3_0008 pairs4_0008 pairs5_0008 pairs6_0008 pairs7_0008)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0008.tailWindow) tail_0_0008 tail_1_0008 tail_2_0008 tail_3_0008 tail_4_0008 tail_5_0008 tail_6_0008 tail_7_0008 tail_8_0008 tail_9_0008 tail_10_0008 tail_11_0008 tail_12_0008 tail_13_0008 tail_14_0008 tail_15_0008)

private def state0008_0000 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1088126976⟩

private theorem verified0008_0000 : state0008_0000.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0001 : PriceSearch.SearchPosition := ⟨3,13,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,12)],[0,6,7],1042612224⟩

private theorem verified0008_0001 : state0008_0001.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0002 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8)],[0,6,7],1039908864⟩

private theorem verified0008_0002 : state0008_0002.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0003 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,11)],[0,6,7],1039908864⟩

private theorem verified0008_0003 : state0008_0003.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0004 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6)],[0,6,7],1039417344⟩

private theorem verified0008_0004 : state0008_0004.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0005 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7)],[0,6,7],1039171584⟩

private theorem verified0008_0005 : state0008_0005.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0006 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9)],[0,6,7],1039417344⟩

private theorem verified0008_0006 : state0008_0006.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0007 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],895893504⟩

private def saved0008_0007 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0000 verified0008_0000 (
    PriceSearch.Saved.insert state0008_0001 verified0008_0001 (
    PriceSearch.Saved.insert state0008_0002 verified0008_0002 (
    PriceSearch.Saved.insert state0008_0003 verified0008_0003 (
    PriceSearch.Saved.insert state0008_0004 verified0008_0004 (
    PriceSearch.Saved.insert state0008_0005 verified0008_0005 (
    PriceSearch.Saved.insert state0008_0006 verified0008_0006 (
    PriceSearch.Saved.empty ledger0008 ranks0008)))))))

private theorem verified0008_0007 : state0008_0007.Tested ledger0008 ranks0008 :=
  saved0008_0007.completes state0008_0007 (by decide +kernel)

private def state0008_0008 : PriceSearch.SearchPosition := ⟨4,13,[(3,0,1),(1,0,2),(2,1,2),(4,1,12)],[0,5,6,7],842317824⟩

private theorem verified0008_0008 : state0008_0008.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0009 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,7)],[0,5,6,7],839614464⟩

private theorem verified0008_0009 : state0008_0009.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0010 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,10)],[0,5,6,7],839614464⟩

private theorem verified0008_0010 : state0008_0010.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0011 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,6)],[0,5,6,7],839122944⟩

private theorem verified0008_0011 : state0008_0011.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0012 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],838877184⟩

private theorem verified0008_0012 : state0008_0012.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0013 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,9)],[0,5,6,7],839122944⟩

private theorem verified0008_0013 : state0008_0013.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0014 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,11)],[0,5,6,7],838877184⟩

private theorem verified0008_0014 : state0008_0014.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0015 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,5)],[0,5,6,7],836665344⟩

private theorem verified0008_0015 : state0008_0015.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0016 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,2)],[0,5,6,7],839860224⟩

private theorem verified0008_0016 : state0008_0016.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0017 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,2)],[0,4,5,6,7],679378944⟩

private def saved0008_0017 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0007 verified0008_0007 (
    PriceSearch.Saved.insert state0008_0008 verified0008_0008 (
    PriceSearch.Saved.insert state0008_0009 verified0008_0009 (
    PriceSearch.Saved.insert state0008_0010 verified0008_0010 (
    PriceSearch.Saved.insert state0008_0011 verified0008_0011 (
    PriceSearch.Saved.insert state0008_0012 verified0008_0012 (
    PriceSearch.Saved.insert state0008_0013 verified0008_0013 (
    PriceSearch.Saved.insert state0008_0014 verified0008_0014 (
    PriceSearch.Saved.insert state0008_0015 verified0008_0015 (
    PriceSearch.Saved.insert state0008_0016 verified0008_0016 (
    PriceSearch.Saved.empty ledger0008 ranks0008))))))))))

private theorem verified0008_0017 : state0008_0017.Tested ledger0008 ranks0008 :=
  saved0008_0017.completes state0008_0017 (by decide +kernel)

private def state0008_0018 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,3)],[0,4,5,6,7],631701504⟩

private theorem verified0008_0018 : state0008_0018.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0019 : PriceSearch.SearchPosition := ⟨5,13,[(3,0,1),(1,0,2),(2,1,12)],[0,4,5,6,7],625803264⟩

private theorem verified0008_0019 : state0008_0019.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0020 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,6)],[0,4,5,6,7],622608384⟩

private theorem verified0008_0020 : state0008_0020.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0021 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,9)],[0,4,5,6,7],622608384⟩

private theorem verified0008_0021 : state0008_0021.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0022 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,7)],[0,4,5,6,7],621871104⟩

private theorem verified0008_0022 : state0008_0022.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0023 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,8)],[0,4,5,6,7],621871104⟩

private theorem verified0008_0023 : state0008_0023.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0024 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,10)],[0,4,5,6,7],621871104⟩

private theorem verified0008_0024 : state0008_0024.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0025 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,11)],[0,4,5,6,7],621871104⟩

private theorem verified0008_0025 : state0008_0025.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0026 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,5)],[0,4,5,6,7],619167744⟩

private theorem verified0008_0026 : state0008_0026.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0027 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,4)],[0,4,5,6,7],631701504⟩

private theorem verified0008_0027 : state0008_0027.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0028 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,0)],[0,4,5,6,7],595427328⟩

private theorem verified0008_0028 : state0008_0028.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0029 : PriceSearch.SearchPosition := ⟨5,13,[(3,0,1),(1,0,2),(2,12,2)],[0,4,5,6,7],576282624⟩

private theorem verified0008_0029 : state0008_0029.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0030 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,4,2)],[0,4,5,6,7],571736064⟩

private theorem verified0008_0030 : state0008_0030.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0031 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,6,2)],[0,4,5,6,7],572964864⟩

private theorem verified0008_0031 : state0008_0031.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0032 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,3),(2,1,2)],[0,4,5,6,7],631701504⟩

private theorem verified0008_0032 : state0008_0032.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0033 : PriceSearch.SearchPosition := ⟨6,13,[(3,0,1),(1,0,12)],[0,2,4,5,6,7],415875072⟩

private theorem verified0008_0033 : state0008_0033.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0034 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],463552512⟩

private def saved0008_0034 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0017 verified0008_0017 (
    PriceSearch.Saved.insert state0008_0018 verified0008_0018 (
    PriceSearch.Saved.insert state0008_0019 verified0008_0019 (
    PriceSearch.Saved.insert state0008_0020 verified0008_0020 (
    PriceSearch.Saved.insert state0008_0021 verified0008_0021 (
    PriceSearch.Saved.insert state0008_0022 verified0008_0022 (
    PriceSearch.Saved.insert state0008_0023 verified0008_0023 (
    PriceSearch.Saved.insert state0008_0024 verified0008_0024 (
    PriceSearch.Saved.insert state0008_0025 verified0008_0025 (
    PriceSearch.Saved.insert state0008_0026 verified0008_0026 (
    PriceSearch.Saved.insert state0008_0027 verified0008_0027 (
    PriceSearch.Saved.insert state0008_0028 verified0008_0028 (
    PriceSearch.Saved.insert state0008_0029 verified0008_0029 (
    PriceSearch.Saved.insert state0008_0030 verified0008_0030 (
    PriceSearch.Saved.insert state0008_0031 verified0008_0031 (
    PriceSearch.Saved.empty ledger0008 ranks0008)))))))))))))))

private theorem verified0008_0034 : state0008_0034.Tested ledger0008 ranks0008 :=
  saved0008_0034.completes state0008_0034 (by decide +kernel)

private def state0008_0035 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],412680192⟩

private theorem verified0008_0035 : state0008_0035.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0036 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],412680192⟩

private theorem verified0008_0036 : state0008_0036.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0037 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],411942912⟩

private theorem verified0008_0037 : state0008_0037.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0038 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],411942912⟩

private theorem verified0008_0038 : state0008_0038.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0039 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,0,10)],[0,2,4,5,6,7],411942912⟩

private theorem verified0008_0039 : state0008_0039.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0040 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,0,11)],[0,2,4,5,6,7],411942912⟩

private theorem verified0008_0040 : state0008_0040.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0041 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],421773312⟩

private theorem verified0008_0041 : state0008_0041.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0042 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],421773312⟩

private def saved0008_0042 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0032 verified0008_0032 (
    PriceSearch.Saved.empty ledger0008 ranks0008)

private theorem verified0008_0042 : state0008_0042.Tested ledger0008 ranks0008 :=
  saved0008_0042.completes state0008_0042 (by decide +kernel)

private def state0008_0043 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],409239552⟩

private theorem verified0008_0043 : state0008_0043.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0044 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],404324352⟩

private theorem verified0008_0044 : state0008_0044.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0045 : PriceSearch.SearchPosition := ⟨6,13,[(3,0,1),(1,12,2)],[0,2,4,5,6,7],353574912⟩

private theorem verified0008_0045 : state0008_0045.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0046 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,4,2)],[0,2,4,5,6,7],349028352⟩

private theorem verified0008_0046 : state0008_0046.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0047 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,6,2)],[0,2,4,5,6,7],350257152⟩

private theorem verified0008_0047 : state0008_0047.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0048 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,9,2)],[0,2,4,5,6,7],350257152⟩

private theorem verified0008_0048 : state0008_0048.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0049 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,7,2)],[0,2,4,5,6,7],348782592⟩

private theorem verified0008_0049 : state0008_0049.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0050 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,8,2)],[0,2,4,5,6,7],348782592⟩

private theorem verified0008_0050 : state0008_0050.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0051 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,3),(1,0,2)],[0,2,4,5,6,7],410222592⟩

private theorem verified0008_0051 : state0008_0051.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0052 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,3),(1,0,4)],[0,2,4,5,6,7],417595392⟩

private theorem verified0008_0052 : state0008_0052.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0053 : PriceSearch.SearchPosition := ⟨6,13,[(3,0,3),(1,0,12)],[0,2,4,5,6,7],392036352⟩

private theorem verified0008_0053 : state0008_0053.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0054 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,3),(1,0,3)],[0,2,4,5,6,7],379551744⟩

private theorem verified0008_0054 : state0008_0054.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0055 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,3),(1,0,8)],[0,2,4,5,6,7],388595712⟩

private theorem verified0008_0055 : state0008_0055.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0056 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,3),(1,0,11)],[0,2,4,5,6,7],388595712⟩

private theorem verified0008_0056 : state0008_0056.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0057 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,4),(1,0,2)],[0,2,4,5,6,7],410222592⟩

private theorem verified0008_0057 : state0008_0057.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0058 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,4),(1,0,3)],[0,2,4,5,6,7],417595392⟩

private theorem verified0008_0058 : state0008_0058.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0059 : PriceSearch.SearchPosition := ⟨6,13,[(3,0,4),(1,0,12)],[0,2,4,5,6,7],392036352⟩

private theorem verified0008_0059 : state0008_0059.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0060 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,4),(1,0,4)],[0,2,4,5,6,7],379551744⟩

private theorem verified0008_0060 : state0008_0060.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0061 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,4),(1,0,7)],[0,2,4,5,6,7],388595712⟩

private theorem verified0008_0061 : state0008_0061.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0062 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,4),(1,0,10)],[0,2,4,5,6,7],388595712⟩

private theorem verified0008_0062 : state0008_0062.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0063 : PriceSearch.SearchPosition := ⟨6,13,[(3,0,12),(1,0,2)],[0,2,4,5,6,7],394862592⟩

private theorem verified0008_0063 : state0008_0063.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0064 : PriceSearch.SearchPosition := ⟨6,13,[(3,0,12),(1,0,3)],[0,2,4,5,6,7],389824512⟩

private theorem verified0008_0064 : state0008_0064.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0065 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,6),(1,0,2)],[0,2,4,5,6,7],392527872⟩

private theorem verified0008_0065 : state0008_0065.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0066 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,7),(1,0,2)],[0,2,4,5,6,7],392282112⟩

private theorem verified0008_0066 : state0008_0066.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0067 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,8),(1,0,2)],[0,2,4,5,6,7],392282112⟩

private theorem verified0008_0067 : state0008_0067.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0068 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,9),(1,0,2)],[0,2,4,5,6,7],392527872⟩

private theorem verified0008_0068 : state0008_0068.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0069 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,10),(1,0,2)],[0,2,4,5,6,7],392282112⟩

private theorem verified0008_0069 : state0008_0069.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0070 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,11),(1,0,2)],[0,2,4,5,6,7],392282112⟩

private theorem verified0008_0070 : state0008_0070.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0071 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,5),(1,0,2)],[0,2,4,5,6,7],389332992⟩

private theorem verified0008_0071 : state0008_0071.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0072 : PriceSearch.SearchPosition := ⟨7,13,[(3,0,12)],[0,1,2,4,5,6,7],206733312⟩

private def saved0008_0072 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0063 verified0008_0063 (
    PriceSearch.Saved.insert state0008_0064 verified0008_0064 (
    PriceSearch.Saved.empty ledger0008 ranks0008))

private theorem verified0008_0072 : state0008_0072.Tested ledger0008 ranks0008 :=
  saved0008_0072.completes state0008_0072 (by decide +kernel)

private def state0008_0073 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,1)],[0,1,2,4,5,6,7],242122752⟩

private def saved0008_0073 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0033 verified0008_0033 (
    PriceSearch.Saved.insert state0008_0034 verified0008_0034 (
    PriceSearch.Saved.insert state0008_0035 verified0008_0035 (
    PriceSearch.Saved.insert state0008_0036 verified0008_0036 (
    PriceSearch.Saved.insert state0008_0037 verified0008_0037 (
    PriceSearch.Saved.insert state0008_0038 verified0008_0038 (
    PriceSearch.Saved.insert state0008_0039 verified0008_0039 (
    PriceSearch.Saved.insert state0008_0040 verified0008_0040 (
    PriceSearch.Saved.insert state0008_0041 verified0008_0041 (
    PriceSearch.Saved.insert state0008_0042 verified0008_0042 (
    PriceSearch.Saved.insert state0008_0043 verified0008_0043 (
    PriceSearch.Saved.insert state0008_0044 verified0008_0044 (
    PriceSearch.Saved.insert state0008_0045 verified0008_0045 (
    PriceSearch.Saved.insert state0008_0046 verified0008_0046 (
    PriceSearch.Saved.insert state0008_0047 verified0008_0047 (
    PriceSearch.Saved.insert state0008_0048 verified0008_0048 (
    PriceSearch.Saved.insert state0008_0049 verified0008_0049 (
    PriceSearch.Saved.insert state0008_0050 verified0008_0050 (
    PriceSearch.Saved.empty ledger0008 ranks0008))))))))))))))))))

private theorem verified0008_0073 : state0008_0073.Tested ledger0008 ranks0008 :=
  saved0008_0073.completes state0008_0073 (by decide +kernel)

private def state0008_0074 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,3)],[0,1,2,4,5,6,7],214843392⟩

private def saved0008_0074 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0051 verified0008_0051 (
    PriceSearch.Saved.insert state0008_0052 verified0008_0052 (
    PriceSearch.Saved.insert state0008_0053 verified0008_0053 (
    PriceSearch.Saved.insert state0008_0054 verified0008_0054 (
    PriceSearch.Saved.insert state0008_0055 verified0008_0055 (
    PriceSearch.Saved.insert state0008_0056 verified0008_0056 (
    PriceSearch.Saved.empty ledger0008 ranks0008))))))

private theorem verified0008_0074 : state0008_0074.Tested ledger0008 ranks0008 :=
  saved0008_0074.completes state0008_0074 (by decide +kernel)

private def state0008_0075 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,4)],[0,1,2,4,5,6,7],214843392⟩

private def saved0008_0075 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0057 verified0008_0057 (
    PriceSearch.Saved.insert state0008_0058 verified0008_0058 (
    PriceSearch.Saved.insert state0008_0059 verified0008_0059 (
    PriceSearch.Saved.insert state0008_0060 verified0008_0060 (
    PriceSearch.Saved.insert state0008_0061 verified0008_0061 (
    PriceSearch.Saved.insert state0008_0062 verified0008_0062 (
    PriceSearch.Saved.empty ledger0008 ranks0008))))))

private theorem verified0008_0075 : state0008_0075.Tested ledger0008 ranks0008 :=
  saved0008_0075.completes state0008_0075 (by decide +kernel)

private def state0008_0076 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,6)],[0,1,2,4,5,6,7],203538432⟩

private def saved0008_0076 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0065 verified0008_0065 (
    PriceSearch.Saved.empty ledger0008 ranks0008)

private theorem verified0008_0076 : state0008_0076.Tested ledger0008 ranks0008 :=
  saved0008_0076.completes state0008_0076 (by decide +kernel)

private def state0008_0077 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,9)],[0,1,2,4,5,6,7],203538432⟩

private def saved0008_0077 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0068 verified0008_0068 (
    PriceSearch.Saved.empty ledger0008 ranks0008)

private theorem verified0008_0077 : state0008_0077.Tested ledger0008 ranks0008 :=
  saved0008_0077.completes state0008_0077 (by decide +kernel)

private def state0008_0078 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,7)],[0,1,2,4,5,6,7],203538432⟩

private def saved0008_0078 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0066 verified0008_0066 (
    PriceSearch.Saved.empty ledger0008 ranks0008)

private theorem verified0008_0078 : state0008_0078.Tested ledger0008 ranks0008 :=
  saved0008_0078.completes state0008_0078 (by decide +kernel)

private def state0008_0079 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,8)],[0,1,2,4,5,6,7],203538432⟩

private def saved0008_0079 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0067 verified0008_0067 (
    PriceSearch.Saved.empty ledger0008 ranks0008)

private theorem verified0008_0079 : state0008_0079.Tested ledger0008 ranks0008 :=
  saved0008_0079.completes state0008_0079 (by decide +kernel)

private def state0008_0080 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,10)],[0,1,2,4,5,6,7],203538432⟩

private def saved0008_0080 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0069 verified0008_0069 (
    PriceSearch.Saved.empty ledger0008 ranks0008)

private theorem verified0008_0080 : state0008_0080.Tested ledger0008 ranks0008 :=
  saved0008_0080.completes state0008_0080 (by decide +kernel)

private def state0008_0081 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,11)],[0,1,2,4,5,6,7],203538432⟩

private def saved0008_0081 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0070 verified0008_0070 (
    PriceSearch.Saved.empty ledger0008 ranks0008)

private theorem verified0008_0081 : state0008_0081.Tested ledger0008 ranks0008 :=
  saved0008_0081.completes state0008_0081 (by decide +kernel)

private def state0008_0082 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,2)],[0,1,2,4,5,6,7],214843392⟩

private theorem verified0008_0082 : state0008_0082.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0083 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,5)],[0,1,2,4,5,6,7],200097792⟩

private def saved0008_0083 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0071 verified0008_0071 (
    PriceSearch.Saved.empty ledger0008 ranks0008)

private theorem verified0008_0083 : state0008_0083.Tested ledger0008 ranks0008 :=
  saved0008_0083.completes state0008_0083 (by decide +kernel)

private def state0008_0084 : PriceSearch.SearchPosition := ⟨7,13,[(3,12,1)],[0,1,2,4,5,6,7],137428992⟩

private theorem verified0008_0084 : state0008_0084.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0085 : PriceSearch.SearchPosition := ⟨7,12,[(3,7,1)],[0,1,2,4,5,6,7],130056192⟩

private theorem verified0008_0085 : state0008_0085.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0086 : PriceSearch.SearchPosition := ⟨7,12,[(3,8,1)],[0,1,2,4,5,6,7],130056192⟩

private theorem verified0008_0086 : state0008_0086.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0087 : PriceSearch.SearchPosition := ⟨7,12,[(3,10,1)],[0,1,2,4,5,6,7],130056192⟩

private theorem verified0008_0087 : state0008_0087.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0088 : PriceSearch.SearchPosition := ⟨7,12,[(3,11,1)],[0,1,2,4,5,6,7],130056192⟩

private theorem verified0008_0088 : state0008_0088.Tested ledger0008 ranks0008 :=
  by decide +kernel

private def state0008_0089 : PriceSearch.SearchPosition := ledger0008.rootPosition

private def saved0008_0089 : PriceSearch.Saved ledger0008 ranks0008 :=
  PriceSearch.Saved.insert state0008_0072 verified0008_0072 (
    PriceSearch.Saved.insert state0008_0073 verified0008_0073 (
    PriceSearch.Saved.insert state0008_0074 verified0008_0074 (
    PriceSearch.Saved.insert state0008_0075 verified0008_0075 (
    PriceSearch.Saved.insert state0008_0076 verified0008_0076 (
    PriceSearch.Saved.insert state0008_0077 verified0008_0077 (
    PriceSearch.Saved.insert state0008_0078 verified0008_0078 (
    PriceSearch.Saved.insert state0008_0079 verified0008_0079 (
    PriceSearch.Saved.insert state0008_0080 verified0008_0080 (
    PriceSearch.Saved.insert state0008_0081 verified0008_0081 (
    PriceSearch.Saved.insert state0008_0082 verified0008_0082 (
    PriceSearch.Saved.insert state0008_0083 verified0008_0083 (
    PriceSearch.Saved.insert state0008_0084 verified0008_0084 (
    PriceSearch.Saved.insert state0008_0085 verified0008_0085 (
    PriceSearch.Saved.insert state0008_0086 verified0008_0086 (
    PriceSearch.Saved.insert state0008_0087 verified0008_0087 (
    PriceSearch.Saved.insert state0008_0088 verified0008_0088 (
    PriceSearch.Saved.empty ledger0008 ranks0008)))))))))))))))))

private theorem verified0008_0089 : state0008_0089.Tested ledger0008 ranks0008 :=
  saved0008_0089.completes state0008_0089 (by decide +kernel)

theorem covered0008 : ledger0008.Certificate :=
  ledger0008.certificate_search ranks0008 checkedHeader0008 verified0008_0089

end Levine.BookPair.Verified.Endpoints
