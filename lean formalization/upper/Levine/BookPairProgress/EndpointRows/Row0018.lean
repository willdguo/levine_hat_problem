import Levine.BookPairPriceData.Part008
import Levine.BookPairPriceData.Part010
import Levine.BookPairPriceData.Part011
import Levine.BookPairPriceRankData.Part008
import Levine.BookPairPriceRankData.Part010
import Levine.BookPairPriceRankData.Part011
import Levine.BookPairPriceSlotChecks
import Levine.Quotient.CensusBoolean


namespace Levine.BookPair.Verified.Endpoints
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0018 : ledger0018.sortedSlot ranks0018 0=true :=
  by kernel_check_true

private theorem ordered_1_0018 : ledger0018.sortedSlot ranks0018 1=true :=
  by kernel_check_true

private theorem ordered_2_0018 : ledger0018.sortedSlot ranks0018 2=true :=
  by kernel_check_true

private theorem ordered_3_0018 : ledger0018.sortedSlot ranks0018 3=true :=
  by kernel_check_true

private theorem ordered_4_0018 : ledger0018.sortedSlot ranks0018 4=true :=
  by kernel_check_true

private theorem ordered_5_0018 : ledger0018.sortedSlot ranks0018 5=true :=
  by kernel_check_true

private theorem ordered_6_0018 : ledger0018.sortedSlot ranks0018 6=true :=
  by kernel_check_true

private theorem ordered_7_0018 : ledger0018.sortedSlot ranks0018 7=true :=
  by kernel_check_true

private theorem names_0_0018 : ledger0018.coveredSlot ranks0018 0=true :=
  by kernel_check_true

private theorem names_1_0018 : ledger0018.coveredSlot ranks0018 1=true :=
  by kernel_check_true

private theorem names_2_0018 : ledger0018.coveredSlot ranks0018 2=true :=
  by kernel_check_true

private theorem names_3_0018 : ledger0018.coveredSlot ranks0018 3=true :=
  by kernel_check_true

private theorem names_4_0018 : ledger0018.coveredSlot ranks0018 4=true :=
  by kernel_check_true

private theorem names_5_0018 : ledger0018.coveredSlot ranks0018 5=true :=
  by kernel_check_true

private theorem names_6_0018 : ledger0018.coveredSlot ranks0018 6=true :=
  by kernel_check_true

private theorem names_7_0018 : ledger0018.coveredSlot ranks0018 7=true :=
  by kernel_check_true

private theorem checkedSlots0018 : ledger0018.slotChecks ranks0018=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0018.sortedSlot ranks0018 u && ledger0018.coveredSlot ranks0018 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0018,names_0_0018⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0018,names_1_0018⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0018,names_2_0018⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0018,names_3_0018⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0018,names_4_0018⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0018,names_5_0018⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0018,names_6_0018⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0018,names_7_0018⟩)

private theorem pair0_4_0018 : ledger0018.rawTestPair ranks0018 0 4=true :=
  by kernel_check_true

private theorem pairs0_0018 : (List.finRange 8).all (ledger0018.rawTestPair ranks0018 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0018.rawTestPair ranks0018 0)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair0_4_0018 (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0018 : (List.finRange 8).all (ledger0018.rawTestPair ranks0018 1)=true :=
  by kernel_check_true

private theorem pair2_4_0018 : ledger0018.rawTestPair ranks0018 2 4=true :=
  by kernel_check_true

private theorem pairs2_0018 : (List.finRange 8).all (ledger0018.rawTestPair ranks0018 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0018.rawTestPair ranks0018 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_4_0018 (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs3_0018 : (List.finRange 8).all (ledger0018.rawTestPair ranks0018 3)=true :=
  by kernel_check_true

private theorem pair4_5_0018 : ledger0018.rawTestPair ranks0018 4 5=true :=
  by kernel_check_true

private theorem pair4_6_0018 : ledger0018.rawTestPair ranks0018 4 6=true :=
  by kernel_check_true

private theorem pair4_7_0018 : ledger0018.rawTestPair ranks0018 4 7=true :=
  by kernel_check_true

private theorem pairs4_0018 : (List.finRange 8).all (ledger0018.rawTestPair ranks0018 4)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0018.rawTestPair ranks0018 4)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair4_5_0018 pair4_6_0018 pair4_7_0018

private theorem pairs5_0018 : (List.finRange 8).all (ledger0018.rawTestPair ranks0018 5)=true :=
  by kernel_check_true

private theorem pairs6_0018 : (List.finRange 8).all (ledger0018.rawTestPair ranks0018 6)=true :=
  by kernel_check_true

private theorem pairs7_0018 : (List.finRange 8).all (ledger0018.rawTestPair ranks0018 7)=true :=
  by kernel_check_true

private theorem tail_0_0018 : ledger0018.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0018 : ledger0018.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0018 : ledger0018.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0018 : ledger0018.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0018 : ledger0018.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0018 : ledger0018.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0018 : ledger0018.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0018 : ledger0018.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0018 : ledger0018.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0018 : ledger0018.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0018 : ledger0018.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0018 : ledger0018.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0018 : ledger0018.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0018 : ledger0018.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0018 : ledger0018.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0018 : ledger0018.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0018 : ledger0018.searchHeader ranks0018=true :=
  ledger0018.header_of_parts ranks0018 checkedSlots0018
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0018.rawTestPair ranks0018 u)) pairs0_0018 pairs1_0018 pairs2_0018 pairs3_0018 pairs4_0018 pairs5_0018 pairs6_0018 pairs7_0018)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0018.tailWindow) tail_0_0018 tail_1_0018 tail_2_0018 tail_3_0018 tail_4_0018 tail_5_0018 tail_6_0018 tail_7_0018 tail_8_0018 tail_9_0018 tail_10_0018 tail_11_0018 tail_12_0018 tail_13_0018 tail_14_0018 tail_15_0018)

private def state0018_0000 : PriceSearch.SearchPosition := ⟨1,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,4),(3,0,3),(6,1,2),(2,1,4)],[4],1560674304⟩

private theorem verified0018_0000 : state0018_0000.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0001 : PriceSearch.SearchPosition := ⟨2,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,4),(3,0,3),(6,1,2)],[2,4],1363083264⟩

private def saved0018_0001 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0000 verified0018_0000 (
    PriceSearch.Saved.empty ledger0018 ranks0018)

private theorem verified0018_0001 : state0018_0001.Tested ledger0018 ranks0018 :=
  saved0018_0001.completes state0018_0001 (by decide +kernel)

private def state0018_0002 : PriceSearch.SearchPosition := ⟨2,11,[(7,0,1),(5,0,2),(0,1,3),(1,0,4),(3,0,3),(6,1,10)],[2,4],1301643264⟩

private theorem verified0018_0002 : state0018_0002.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0003 : PriceSearch.SearchPosition := ⟨3,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,4),(3,0,3)],[2,4,6],1151926272⟩

private def saved0018_0003 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0001 verified0018_0001 (
    PriceSearch.Saved.insert state0018_0002 verified0018_0002 (
    PriceSearch.Saved.empty ledger0018 ranks0018))

private theorem verified0018_0003 : state0018_0003.Tested ledger0018 ranks0018 :=
  saved0018_0003.completes state0018_0003 (by decide +kernel)

private def state0018_0004 : PriceSearch.SearchPosition := ⟨3,11,[(7,0,1),(5,0,2),(0,1,3),(1,0,4),(3,0,10)],[2,4,6],1079672832⟩

private theorem verified0018_0004 : state0018_0004.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0005 : PriceSearch.SearchPosition := ⟨3,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,4),(3,0,9)],[2,4,6],1074069504⟩

private theorem verified0018_0005 : state0018_0005.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0006 : PriceSearch.SearchPosition := ⟨3,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,4),(3,0,8)],[2,4,6],1077215232⟩

private theorem verified0018_0006 : state0018_0006.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0007 : PriceSearch.SearchPosition := ⟨3,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,4),(3,0,4)],[2,4,6],1071316992⟩

private theorem verified0018_0007 : state0018_0007.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0008 : PriceSearch.SearchPosition := ⟨3,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,4),(3,0,6)],[2,4,6],1078001664⟩

private theorem verified0018_0008 : state0018_0008.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0009 : PriceSearch.SearchPosition := ⟨3,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,4),(3,0,2)],[2,4,6],1078198272⟩

private theorem verified0018_0009 : state0018_0009.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0010 : PriceSearch.SearchPosition := ⟨3,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,4),(3,0,7)],[2,4,6],1070137344⟩

private theorem verified0018_0010 : state0018_0010.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0011 : PriceSearch.SearchPosition := ⟨4,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,4)],[2,3,4,6],918945792⟩

private def saved0018_0011 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0003 verified0018_0003 (
    PriceSearch.Saved.insert state0018_0004 verified0018_0004 (
    PriceSearch.Saved.insert state0018_0005 verified0018_0005 (
    PriceSearch.Saved.insert state0018_0006 verified0018_0006 (
    PriceSearch.Saved.insert state0018_0007 verified0018_0007 (
    PriceSearch.Saved.insert state0018_0008 verified0018_0008 (
    PriceSearch.Saved.insert state0018_0009 verified0018_0009 (
    PriceSearch.Saved.insert state0018_0010 verified0018_0010 (
    PriceSearch.Saved.empty ledger0018 ranks0018))))))))

private theorem verified0018_0011 : state0018_0011.Tested ledger0018 ranks0018 :=
  saved0018_0011.completes state0018_0011 (by decide +kernel)

private def state0018_0012 : PriceSearch.SearchPosition := ⟨4,11,[(7,0,1),(5,0,2),(0,1,3),(1,0,10)],[2,3,4,6],870776832⟩

private theorem verified0018_0012 : state0018_0012.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0013 : PriceSearch.SearchPosition := ⟨4,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,8)],[2,3,4,6],866648064⟩

private theorem verified0018_0013 : state0018_0013.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0014 : PriceSearch.SearchPosition := ⟨4,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,9)],[2,3,4,6],867631104⟩

private theorem verified0018_0014 : state0018_0014.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0015 : PriceSearch.SearchPosition := ⟨4,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,5)],[2,3,4,6],864681984⟩

private theorem verified0018_0015 : state0018_0015.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0016 : PriceSearch.SearchPosition := ⟨4,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,7)],[2,3,4,6],861732864⟩

private theorem verified0018_0016 : state0018_0016.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0017 : PriceSearch.SearchPosition := ⟨4,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,3)],[2,3,4,6],863895552⟩

private theorem verified0018_0017 : state0018_0017.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0018 : PriceSearch.SearchPosition := ⟨4,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,6)],[2,3,4,6],862715904⟩

private theorem verified0018_0018 : state0018_0018.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0019 : PriceSearch.SearchPosition := ⟨4,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,2)],[2,3,4,6],848953344⟩

private theorem verified0018_0019 : state0018_0019.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0020 : PriceSearch.SearchPosition := ⟨4,11,[(7,0,1),(5,0,2),(0,1,3),(1,10,4)],[2,3,4,6],816709632⟩

private theorem verified0018_0020 : state0018_0020.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0021 : PriceSearch.SearchPosition := ⟨4,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,1)],[2,3,4,6],861732864⟩

private theorem verified0018_0021 : state0018_0021.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0022 : PriceSearch.SearchPosition := ⟨4,10,[(7,0,1),(5,0,2),(0,1,3),(1,2,4)],[2,3,4,6],826540032⟩

private theorem verified0018_0022 : state0018_0022.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0023 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,1,3)],[1,2,3,4,6],708575232⟩

private def saved0018_0023 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0011 verified0018_0011 (
    PriceSearch.Saved.insert state0018_0012 verified0018_0012 (
    PriceSearch.Saved.insert state0018_0013 verified0018_0013 (
    PriceSearch.Saved.insert state0018_0014 verified0018_0014 (
    PriceSearch.Saved.insert state0018_0015 verified0018_0015 (
    PriceSearch.Saved.insert state0018_0016 verified0018_0016 (
    PriceSearch.Saved.insert state0018_0017 verified0018_0017 (
    PriceSearch.Saved.insert state0018_0018 verified0018_0018 (
    PriceSearch.Saved.insert state0018_0019 verified0018_0019 (
    PriceSearch.Saved.insert state0018_0020 verified0018_0020 (
    PriceSearch.Saved.insert state0018_0021 verified0018_0021 (
    PriceSearch.Saved.insert state0018_0022 verified0018_0022 (
    PriceSearch.Saved.empty ledger0018 ranks0018))))))))))))

private theorem verified0018_0023 : state0018_0023.Tested ledger0018 ranks0018 :=
  saved0018_0023.completes state0018_0023 (by decide +kernel)

private def state0018_0024 : PriceSearch.SearchPosition := ⟨5,11,[(7,0,1),(5,0,2),(0,1,10)],[1,2,3,4,6],650084352⟩

private theorem verified0018_0024 : state0018_0024.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0025 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,1,9)],[1,2,3,4,6],646643712⟩

private theorem verified0018_0025 : state0018_0025.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0026 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,1,8)],[1,2,3,4,6],648609792⟩

private theorem verified0018_0026 : state0018_0026.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0027 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,1,6)],[1,2,3,4,6],650575872⟩

private theorem verified0018_0027 : state0018_0027.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0028 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,1,4)],[1,2,3,4,6],644677632⟩

private theorem verified0018_0028 : state0018_0028.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0029 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,1,2)],[1,2,3,4,6],640745472⟩

private theorem verified0018_0029 : state0018_0029.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0030 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,1,0)],[1,2,3,4,6],640745472⟩

private theorem verified0018_0030 : state0018_0030.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0031 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,1,7)],[1,2,3,4,6],645660672⟩

private theorem verified0018_0031 : state0018_0031.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0032 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,1,5)],[1,2,3,4,6],642711552⟩

private theorem verified0018_0032 : state0018_0032.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0033 : PriceSearch.SearchPosition := ⟨5,11,[(7,0,1),(5,0,2),(0,10,3)],[1,2,3,4,6],599457792⟩

private theorem verified0018_0033 : state0018_0033.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0034 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,8,3)],[1,2,3,4,6],598474752⟩

private theorem verified0018_0034 : state0018_0034.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0035 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,9,3)],[1,2,3,4,6],596508672⟩

private theorem verified0018_0035 : state0018_0035.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0036 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,7),(0,1,3)],[1,2,3,4,6],652541952⟩

private theorem verified0018_0036 : state0018_0036.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0037 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,3),(1,0,4)],[0,2,3,4,6],650575872⟩

private theorem verified0018_0037 : state0018_0037.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0038 : PriceSearch.SearchPosition := ⟨5,11,[(7,0,1),(5,0,10),(0,1,3)],[1,2,3,4,6],654999552⟩

private theorem verified0018_0038 : state0018_0038.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0039 : PriceSearch.SearchPosition := ⟨5,12,[(7,0,1),(5,0,10),(0,1,11)],[1,2,3,4,6],602406912⟩

private theorem verified0018_0039 : state0018_0039.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0040 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,1),(1,0,4)],[0,2,3,4,6],644677632⟩

private theorem verified0018_0040 : state0018_0040.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0041 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,8),(0,1,3)],[1,2,3,4,6],650575872⟩

private theorem verified0018_0041 : state0018_0041.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0042 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,9),(0,1,3)],[1,2,3,4,6],650575872⟩

private theorem verified0018_0042 : state0018_0042.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0043 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,5),(0,1,3)],[1,2,3,4,6],647626752⟩

private theorem verified0018_0043 : state0018_0043.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0044 : PriceSearch.SearchPosition := ⟨5,10,[(7,0,1),(5,0,6),(0,1,3)],[1,2,3,4,6],648609792⟩

private theorem verified0018_0044 : state0018_0044.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0045 : PriceSearch.SearchPosition := ⟨6,11,[(7,0,1),(5,0,10)],[0,1,2,3,4,6],431849472⟩

private def saved0018_0045 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0038 verified0018_0038 (
    PriceSearch.Saved.insert state0018_0039 verified0018_0039 (
    PriceSearch.Saved.empty ledger0018 ranks0018))

private theorem verified0018_0045 : state0018_0045.Tested ledger0018 ranks0018 :=
  saved0018_0045.completes state0018_0045 (by decide +kernel)

private def state0018_0046 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,0,2)],[0,1,2,3,4,6],476577792⟩

private def saved0018_0046 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0023 verified0018_0023 (
    PriceSearch.Saved.insert state0018_0024 verified0018_0024 (
    PriceSearch.Saved.insert state0018_0025 verified0018_0025 (
    PriceSearch.Saved.insert state0018_0026 verified0018_0026 (
    PriceSearch.Saved.insert state0018_0027 verified0018_0027 (
    PriceSearch.Saved.insert state0018_0028 verified0018_0028 (
    PriceSearch.Saved.insert state0018_0029 verified0018_0029 (
    PriceSearch.Saved.insert state0018_0030 verified0018_0030 (
    PriceSearch.Saved.insert state0018_0031 verified0018_0031 (
    PriceSearch.Saved.insert state0018_0032 verified0018_0032 (
    PriceSearch.Saved.insert state0018_0033 verified0018_0033 (
    PriceSearch.Saved.insert state0018_0034 verified0018_0034 (
    PriceSearch.Saved.insert state0018_0035 verified0018_0035 (
    PriceSearch.Saved.empty ledger0018 ranks0018)))))))))))))

private theorem verified0018_0046 : state0018_0046.Tested ledger0018 ranks0018 :=
  saved0018_0046.completes state0018_0046 (by decide +kernel)

private def state0018_0047 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,0,7)],[0,1,2,3,4,6],431357952⟩

private def saved0018_0047 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0036 verified0018_0036 (
    PriceSearch.Saved.empty ledger0018 ranks0018)

private theorem verified0018_0047 : state0018_0047.Tested ledger0018 ranks0018 :=
  saved0018_0047.completes state0018_0047 (by decide +kernel)

private def state0018_0048 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,0,9)],[0,1,2,3,4,6],428408832⟩

private def saved0018_0048 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0042 verified0018_0042 (
    PriceSearch.Saved.empty ledger0018 ranks0018)

private theorem verified0018_0048 : state0018_0048.Tested ledger0018 ranks0018 :=
  saved0018_0048.completes state0018_0048 (by decide +kernel)

private def state0018_0049 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,0,3)],[0,1,2,3,4,6],434307072⟩

private def saved0018_0049 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0037 verified0018_0037 (
    PriceSearch.Saved.empty ledger0018 ranks0018)

private theorem verified0018_0049 : state0018_0049.Tested ledger0018 ranks0018 :=
  saved0018_0049.completes state0018_0049 (by decide +kernel)

private def state0018_0050 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,0,4)],[0,1,2,3,4,6],434307072⟩

private theorem verified0018_0050 : state0018_0050.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0051 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,0,8)],[0,1,2,3,4,6],424476672⟩

private def saved0018_0051 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0041 verified0018_0041 (
    PriceSearch.Saved.empty ledger0018 ranks0018)

private theorem verified0018_0051 : state0018_0051.Tested ledger0018 ranks0018 :=
  saved0018_0051.completes state0018_0051 (by decide +kernel)

private def state0018_0052 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,0,1)],[0,1,2,3,4,6],411697152⟩

private def saved0018_0052 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0040 verified0018_0040 (
    PriceSearch.Saved.empty ledger0018 ranks0018)

private theorem verified0018_0052 : state0018_0052.Tested ledger0018 ranks0018 :=
  saved0018_0052.completes state0018_0052 (by decide +kernel)

private def state0018_0053 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,0,6)],[0,1,2,3,4,6],422510592⟩

private def saved0018_0053 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0044 verified0018_0044 (
    PriceSearch.Saved.empty ledger0018 ranks0018)

private theorem verified0018_0053 : state0018_0053.Tested ledger0018 ranks0018 :=
  saved0018_0053.completes state0018_0053 (by decide +kernel)

private def state0018_0054 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,0,5)],[0,1,2,3,4,6],422510592⟩

private def saved0018_0054 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0043 verified0018_0043 (
    PriceSearch.Saved.empty ledger0018 ranks0018)

private theorem verified0018_0054 : state0018_0054.Tested ledger0018 ranks0018 :=
  saved0018_0054.completes state0018_0054 (by decide +kernel)

private def state0018_0055 : PriceSearch.SearchPosition := ⟨6,11,[(7,0,1),(5,10,2)],[0,1,2,3,4,6],373850112⟩

private theorem verified0018_0055 : state0018_0055.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0056 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,4,2)],[0,1,2,3,4,6],367460352⟩

private theorem verified0018_0056 : state0018_0056.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0057 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,8,2)],[0,1,2,3,4,6],371392512⟩

private theorem verified0018_0057 : state0018_0057.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0058 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,5,2)],[0,1,2,3,4,6],363528192⟩

private theorem verified0018_0058 : state0018_0058.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0059 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(5,9,2)],[0,1,2,3,4,6],366477312⟩

private theorem verified0018_0059 : state0018_0059.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0060 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,2),(0,1,3)],[1,2,3,4,5,6],414646272⟩

private theorem verified0018_0060 : state0018_0060.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0061 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,4)],[0,1,2,3,4,5,6],209190912⟩

private theorem verified0018_0061 : state0018_0061.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0062 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,1)],[0,1,2,3,4,5,6],260308992⟩

private def saved0018_0062 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0045 verified0018_0045 (
    PriceSearch.Saved.insert state0018_0046 verified0018_0046 (
    PriceSearch.Saved.insert state0018_0047 verified0018_0047 (
    PriceSearch.Saved.insert state0018_0048 verified0018_0048 (
    PriceSearch.Saved.insert state0018_0049 verified0018_0049 (
    PriceSearch.Saved.insert state0018_0050 verified0018_0050 (
    PriceSearch.Saved.insert state0018_0051 verified0018_0051 (
    PriceSearch.Saved.insert state0018_0052 verified0018_0052 (
    PriceSearch.Saved.insert state0018_0053 verified0018_0053 (
    PriceSearch.Saved.insert state0018_0054 verified0018_0054 (
    PriceSearch.Saved.insert state0018_0055 verified0018_0055 (
    PriceSearch.Saved.insert state0018_0056 verified0018_0056 (
    PriceSearch.Saved.insert state0018_0057 verified0018_0057 (
    PriceSearch.Saved.insert state0018_0058 verified0018_0058 (
    PriceSearch.Saved.insert state0018_0059 verified0018_0059 (
    PriceSearch.Saved.empty ledger0018 ranks0018)))))))))))))))

private theorem verified0018_0062 : state0018_0062.Tested ledger0018 ranks0018 :=
  saved0018_0062.completes state0018_0062 (by decide +kernel)

private def state0018_0063 : PriceSearch.SearchPosition := ⟨7,11,[(7,0,10)],[0,1,2,3,4,5,6],200835072⟩

private theorem verified0018_0063 : state0018_0063.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0064 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,2)],[0,1,2,3,4,5,6],203292672⟩

private def saved0018_0064 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0060 verified0018_0060 (
    PriceSearch.Saved.empty ledger0018 ranks0018)

private theorem verified0018_0064 : state0018_0064.Tested ledger0018 ranks0018 :=
  saved0018_0064.completes state0018_0064 (by decide +kernel)

private def state0018_0065 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,8)],[0,1,2,3,4,5,6],209190912⟩

private theorem verified0018_0065 : state0018_0065.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0066 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,3)],[0,1,2,3,4,5,6],209190912⟩

private theorem verified0018_0066 : state0018_0066.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0067 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,5)],[0,1,2,3,4,5,6],191496192⟩

private theorem verified0018_0067 : state0018_0067.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0068 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,9)],[0,1,2,3,4,5,6],192479232⟩

private theorem verified0018_0068 : state0018_0068.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0069 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,6)],[0,1,2,3,4,5,6],191496192⟩

private theorem verified0018_0069 : state0018_0069.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0070 : PriceSearch.SearchPosition := ⟨7,10,[(7,0,7)],[0,1,2,3,4,5,6],198377472⟩

private theorem verified0018_0070 : state0018_0070.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0071 : PriceSearch.SearchPosition := ⟨7,10,[(7,3,1)],[0,1,2,3,4,5,6],149225472⟩

private theorem verified0018_0071 : state0018_0071.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0072 : PriceSearch.SearchPosition := ⟨7,11,[(7,10,1)],[0,1,2,3,4,5,6],150208512⟩

private theorem verified0018_0072 : state0018_0072.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0073 : PriceSearch.SearchPosition := ⟨7,10,[(7,9,1)],[0,1,2,3,4,5,6],153157632⟩

private theorem verified0018_0073 : state0018_0073.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0074 : PriceSearch.SearchPosition := ⟨7,10,[(7,7,1)],[0,1,2,3,4,5,6],147259392⟩

private theorem verified0018_0074 : state0018_0074.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0075 : PriceSearch.SearchPosition := ⟨7,10,[(7,2,1)],[0,1,2,3,4,5,6],141361152⟩

private theorem verified0018_0075 : state0018_0075.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0076 : PriceSearch.SearchPosition := ⟨7,10,[(7,5,1)],[0,1,2,3,4,5,6],135462912⟩

private theorem verified0018_0076 : state0018_0076.Tested ledger0018 ranks0018 :=
  by decide +kernel

private def state0018_0077 : PriceSearch.SearchPosition := ledger0018.rootPosition

private def saved0018_0077 : PriceSearch.Saved ledger0018 ranks0018 :=
  PriceSearch.Saved.insert state0018_0061 verified0018_0061 (
    PriceSearch.Saved.insert state0018_0062 verified0018_0062 (
    PriceSearch.Saved.insert state0018_0063 verified0018_0063 (
    PriceSearch.Saved.insert state0018_0064 verified0018_0064 (
    PriceSearch.Saved.insert state0018_0065 verified0018_0065 (
    PriceSearch.Saved.insert state0018_0066 verified0018_0066 (
    PriceSearch.Saved.insert state0018_0067 verified0018_0067 (
    PriceSearch.Saved.insert state0018_0068 verified0018_0068 (
    PriceSearch.Saved.insert state0018_0069 verified0018_0069 (
    PriceSearch.Saved.insert state0018_0070 verified0018_0070 (
    PriceSearch.Saved.insert state0018_0071 verified0018_0071 (
    PriceSearch.Saved.insert state0018_0072 verified0018_0072 (
    PriceSearch.Saved.insert state0018_0073 verified0018_0073 (
    PriceSearch.Saved.insert state0018_0074 verified0018_0074 (
    PriceSearch.Saved.insert state0018_0075 verified0018_0075 (
    PriceSearch.Saved.insert state0018_0076 verified0018_0076 (
    PriceSearch.Saved.empty ledger0018 ranks0018))))))))))))))))

private theorem verified0018_0077 : state0018_0077.Tested ledger0018 ranks0018 :=
  saved0018_0077.completes state0018_0077 (by decide +kernel)

theorem covered0018 : ledger0018.Certificate :=
  ledger0018.certificate_search ranks0018 checkedHeader0018 verified0018_0077

end Levine.BookPair.Verified.Endpoints
