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

private theorem ordered_0_0007 : ledger0007.sortedSlot ranks0007 0=true :=
  by kernel_check_true

private theorem ordered_1_0007 : ledger0007.sortedSlot ranks0007 1=true :=
  by kernel_check_true

private theorem ordered_2_0007 : ledger0007.sortedSlot ranks0007 2=true :=
  by kernel_check_true

private theorem ordered_3_0007 : ledger0007.sortedSlot ranks0007 3=true :=
  by kernel_check_true

private theorem ordered_4_0007 : ledger0007.sortedSlot ranks0007 4=true :=
  by kernel_check_true

private theorem ordered_5_0007 : ledger0007.sortedSlot ranks0007 5=true :=
  by kernel_check_true

private theorem ordered_6_0007 : ledger0007.sortedSlot ranks0007 6=true :=
  by kernel_check_true

private theorem ordered_7_0007 : ledger0007.sortedSlot ranks0007 7=true :=
  by kernel_check_true

private theorem names_0_0007 : ledger0007.coveredSlot ranks0007 0=true :=
  by kernel_check_true

private theorem names_1_0007 : ledger0007.coveredSlot ranks0007 1=true :=
  by kernel_check_true

private theorem names_2_0007 : ledger0007.coveredSlot ranks0007 2=true :=
  by kernel_check_true

private theorem names_3_0007 : ledger0007.coveredSlot ranks0007 3=true :=
  by kernel_check_true

private theorem names_4_0007 : ledger0007.coveredSlot ranks0007 4=true :=
  by kernel_check_true

private theorem names_5_0007 : ledger0007.coveredSlot ranks0007 5=true :=
  by kernel_check_true

private theorem names_6_0007 : ledger0007.coveredSlot ranks0007 6=true :=
  by kernel_check_true

private theorem names_7_0007 : ledger0007.coveredSlot ranks0007 7=true :=
  by kernel_check_true

private theorem checkedSlots0007 : ledger0007.slotChecks ranks0007=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0007.sortedSlot ranks0007 u && ledger0007.coveredSlot ranks0007 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0007,names_0_0007⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0007,names_1_0007⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0007,names_2_0007⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0007,names_3_0007⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0007,names_4_0007⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0007,names_5_0007⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0007,names_6_0007⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0007,names_7_0007⟩)

private theorem pair0_6_0007 : ledger0007.rawTestPair ranks0007 0 6=true :=
  by kernel_check_true

private theorem pairs0_0007 : (List.finRange 8).all (ledger0007.rawTestPair ranks0007 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0007.rawTestPair ranks0007 0)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair0_6_0007 (by decide +kernel)

private theorem pair1_4_0007 : ledger0007.rawTestPair ranks0007 1 4=true :=
  by kernel_check_true

private theorem pair1_7_0007 : ledger0007.rawTestPair ranks0007 1 7=true :=
  by kernel_check_true

private theorem pairs1_0007 : (List.finRange 8).all (ledger0007.rawTestPair ranks0007 1)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0007.rawTestPair ranks0007 1)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair1_4_0007 (by decide +kernel) (by decide +kernel) pair1_7_0007

private theorem pair2_4_0007 : ledger0007.rawTestPair ranks0007 2 4=true :=
  by kernel_check_true

private theorem pair2_7_0007 : ledger0007.rawTestPair ranks0007 2 7=true :=
  by kernel_check_true

private theorem pairs2_0007 : (List.finRange 8).all (ledger0007.rawTestPair ranks0007 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0007.rawTestPair ranks0007 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_4_0007 (by decide +kernel) (by decide +kernel) pair2_7_0007

private theorem pairs3_0007 : (List.finRange 8).all (ledger0007.rawTestPair ranks0007 3)=true :=
  by kernel_check_true

private theorem pairs4_0007 : (List.finRange 8).all (ledger0007.rawTestPair ranks0007 4)=true :=
  by kernel_check_true

private theorem pairs5_0007 : (List.finRange 8).all (ledger0007.rawTestPair ranks0007 5)=true :=
  by kernel_check_true

private theorem pairs6_0007 : (List.finRange 8).all (ledger0007.rawTestPair ranks0007 6)=true :=
  by kernel_check_true

private theorem pairs7_0007 : (List.finRange 8).all (ledger0007.rawTestPair ranks0007 7)=true :=
  by kernel_check_true

private theorem tail_0_0007 : ledger0007.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0007 : ledger0007.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0007 : ledger0007.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0007 : ledger0007.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0007 : ledger0007.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0007 : ledger0007.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0007 : ledger0007.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0007 : ledger0007.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0007 : ledger0007.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0007 : ledger0007.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0007 : ledger0007.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0007 : ledger0007.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0007 : ledger0007.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0007 : ledger0007.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0007 : ledger0007.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0007 : ledger0007.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0007 : ledger0007.searchHeader ranks0007=true :=
  ledger0007.header_of_parts ranks0007 checkedSlots0007
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0007.rawTestPair ranks0007 u)) pairs0_0007 pairs1_0007 pairs2_0007 pairs3_0007 pairs4_0007 pairs5_0007 pairs6_0007 pairs7_0007)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0007.tailWindow) tail_0_0007 tail_1_0007 tail_2_0007 tail_3_0007 tail_4_0007 tail_5_0007 tail_6_0007 tail_7_0007 tail_8_0007 tail_9_0007 tail_10_0007 tail_11_0007 tail_12_0007 tail_13_0007 tail_14_0007 tail_15_0007)

private def state0007_0000 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,2),(7,0,3),(2,1,2)],[0,3,4,5,6],664141824⟩

private theorem verified0007_0000 : state0007_0000.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0001 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(7,0,3)],[0,2,3,4,5,6],439222272⟩

private def saved0007_0001 : PriceSearch.Saved ledger0007 ranks0007 :=
  PriceSearch.Saved.insert state0007_0000 verified0007_0000 (
    PriceSearch.Saved.empty ledger0007 ranks0007)

private theorem verified0007_0001 : state0007_0001.Tested ledger0007 ranks0007 :=
  saved0007_0001.completes state0007_0001 (by decide +kernel)

private def state0007_0002 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(7,0,2)],[0,2,3,4,5,6],403341312⟩

private theorem verified0007_0002 : state0007_0002.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0003 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(7,0,1)],[0,2,3,4,5,6],408748032⟩

private theorem verified0007_0003 : state0007_0003.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0004 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,2),(7,0,11)],[0,2,3,4,5,6],405307392⟩

private theorem verified0007_0004 : state0007_0004.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0005 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(7,0,4)],[0,2,3,4,5,6],410222592⟩

private theorem verified0007_0005 : state0007_0005.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0006 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,3),(7,0,2),(2,1,3),(4,1,2)],[0,3,5,6],866648064⟩

private theorem verified0007_0006 : state0007_0006.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0007 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,3),(7,0,2),(2,1,3)],[0,3,4,5,6],664141824⟩

private def saved0007_0007 : PriceSearch.Saved ledger0007 ranks0007 :=
  PriceSearch.Saved.insert state0007_0006 verified0007_0006 (
    PriceSearch.Saved.empty ledger0007 ranks0007)

private theorem verified0007_0007 : state0007_0007.Tested ledger0007 ranks0007 :=
  saved0007_0007.completes state0007_0007 (by decide +kernel)

private def state0007_0008 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,3),(7,0,2),(2,1,4)],[0,3,4,5,6],603684864⟩

private theorem verified0007_0008 : state0007_0008.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0009 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,3),(7,0,2)],[0,2,3,4,5,6],439222272⟩

private def saved0007_0009 : PriceSearch.Saved ledger0007 ranks0007 :=
  PriceSearch.Saved.insert state0007_0007 verified0007_0007 (
    PriceSearch.Saved.insert state0007_0008 verified0007_0008 (
    PriceSearch.Saved.empty ledger0007 ranks0007))

private theorem verified0007_0009 : state0007_0009.Tested ledger0007 ranks0007 :=
  saved0007_0009.completes state0007_0009 (by decide +kernel)

private def state0007_0010 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,3),(7,0,3)],[0,2,3,4,5,6],403341312⟩

private theorem verified0007_0010 : state0007_0010.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0011 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,3),(7,0,1)],[0,2,3,4,5,6],408748032⟩

private theorem verified0007_0011 : state0007_0011.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0012 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,3),(7,0,11)],[0,2,3,4,5,6],405307392⟩

private theorem verified0007_0012 : state0007_0012.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0013 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,3),(7,0,4)],[0,2,3,4,5,6],410222592⟩

private theorem verified0007_0013 : state0007_0013.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0014 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,3),(7,0,7)],[0,2,3,4,5,6],399409152⟩

private theorem verified0007_0014 : state0007_0014.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0015 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(4,1,2)],[0,2,3,5,6,7],385646592⟩

private theorem verified0007_0015 : state0007_0015.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0016 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(4,1,0)],[0,2,3,5,6,7],384958464⟩

private theorem verified0007_0016 : state0007_0016.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0017 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(4,1,3)],[0,2,3,5,6,7],416612352⟩

private theorem verified0007_0017 : state0007_0017.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0018 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(4,1,2)],[0,2,3,5,6,7],416612352⟩

private theorem verified0007_0018 : state0007_0018.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0019 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,11),(4,1,2)],[0,2,3,5,6,7],409239552⟩

private theorem verified0007_0019 : state0007_0019.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0020 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,11),(4,1,3)],[0,2,3,5,6,7],409239552⟩

private theorem verified0007_0020 : state0007_0020.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0021 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,11),(4,1,9)],[0,2,3,5,6,7],386629632⟩

private theorem verified0007_0021 : state0007_0021.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0022 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,11),(4,1,8)],[0,2,3,5,6,7],386629632⟩

private theorem verified0007_0022 : state0007_0022.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0023 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,11),(4,1,10)],[0,2,3,5,6,7],386138112⟩

private theorem verified0007_0023 : state0007_0023.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0024 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,11),(4,1,6)],[0,2,3,5,6,7],386138112⟩

private theorem verified0007_0024 : state0007_0024.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0025 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,6),(4,1,2)],[0,2,3,5,6,7],406290432⟩

private theorem verified0007_0025 : state0007_0025.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0026 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,6),(4,1,11)],[0,2,3,5,6,7],386629632⟩

private theorem verified0007_0026 : state0007_0026.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0027 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,6),(4,1,3)],[0,2,3,5,6,7],405798912⟩

private theorem verified0007_0027 : state0007_0027.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0028 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,6),(4,1,9)],[0,2,3,5,6,7],381222912⟩

private theorem verified0007_0028 : state0007_0028.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0029 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(4,1,2)],[0,2,3,5,6,7],405798912⟩

private theorem verified0007_0029 : state0007_0029.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0030 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(4,1,11)],[0,2,3,5,6,7],386629632⟩

private theorem verified0007_0030 : state0007_0030.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0031 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(4,1,3)],[0,2,3,5,6,7],406290432⟩

private theorem verified0007_0031 : state0007_0031.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0032 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(4,1,9)],[0,2,3,5,6,7],382205952⟩

private theorem verified0007_0032 : state0007_0032.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0033 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(4,1,2)],[0,2,3,5,6,7],405798912⟩

private theorem verified0007_0033 : state0007_0033.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0034 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,8),(4,1,11)],[0,2,3,5,6,7],386138112⟩

private theorem verified0007_0034 : state0007_0034.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0035 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(4,1,3)],[0,2,3,5,6,7],405307392⟩

private theorem verified0007_0035 : state0007_0035.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0036 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(4,1,2)],[0,2,3,5,6,7],405307392⟩

private theorem verified0007_0036 : state0007_0036.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0037 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,9),(4,1,11)],[0,2,3,5,6,7],386138112⟩

private theorem verified0007_0037 : state0007_0037.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0038 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(4,1,3)],[0,2,3,5,6,7],405798912⟩

private theorem verified0007_0038 : state0007_0038.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0039 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,5),(3,0,2)],[0,2,4,5,6,7],382205952⟩

private theorem verified0007_0039 : state0007_0039.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0040 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,5),(3,0,11)],[0,2,4,5,6,7],382205952⟩

private theorem verified0007_0040 : state0007_0040.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0041 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,5),(3,0,4)],[0,2,4,5,6,7],403341312⟩

private theorem verified0007_0041 : state0007_0041.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0042 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(3,0,2)],[0,2,4,5,6,7],382205952⟩

private theorem verified0007_0042 : state0007_0042.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0043 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,7),(3,0,11)],[0,2,4,5,6,7],381714432⟩

private theorem verified0007_0043 : state0007_0043.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0044 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(3,0,4)],[0,2,4,5,6,7],403341312⟩

private theorem verified0007_0044 : state0007_0044.Tested ledger0007 ranks0007 :=
  by decide +kernel

private def state0007_0045 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,3)],[0,2,3,4,5,6,7],230817792⟩

private def saved0007_0045 : PriceSearch.Saved ledger0007 ranks0007 :=
  PriceSearch.Saved.insert state0007_0009 verified0007_0009 (
    PriceSearch.Saved.insert state0007_0010 verified0007_0010 (
    PriceSearch.Saved.insert state0007_0011 verified0007_0011 (
    PriceSearch.Saved.insert state0007_0012 verified0007_0012 (
    PriceSearch.Saved.insert state0007_0013 verified0007_0013 (
    PriceSearch.Saved.insert state0007_0014 verified0007_0014 (
    PriceSearch.Saved.empty ledger0007 ranks0007))))))

private theorem verified0007_0045 : state0007_0045.Tested ledger0007 ranks0007 :=
  saved0007_0045.completes state0007_0045 (by decide +kernel)

private def state0007_0046 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,9)],[0,2,3,4,5,6,7],208699392⟩

private def saved0007_0046 : PriceSearch.Saved ledger0007 ranks0007 :=
  PriceSearch.Saved.insert state0007_0036 verified0007_0036 (
    PriceSearch.Saved.insert state0007_0037 verified0007_0037 (
    PriceSearch.Saved.insert state0007_0038 verified0007_0038 (
    PriceSearch.Saved.empty ledger0007 ranks0007)))

private theorem verified0007_0046 : state0007_0046.Tested ledger0007 ranks0007 :=
  saved0007_0046.completes state0007_0046 (by decide +kernel)

private def state0007_0047 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,5)],[0,2,3,4,5,6,7],205750272⟩

private def saved0007_0047 : PriceSearch.Saved ledger0007 ranks0007 :=
  PriceSearch.Saved.insert state0007_0039 verified0007_0039 (
    PriceSearch.Saved.insert state0007_0040 verified0007_0040 (
    PriceSearch.Saved.insert state0007_0041 verified0007_0041 (
    PriceSearch.Saved.empty ledger0007 ranks0007)))

private theorem verified0007_0047 : state0007_0047.Tested ledger0007 ranks0007 :=
  saved0007_0047.completes state0007_0047 (by decide +kernel)

private def state0007_0048 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,8)],[0,2,3,4,5,6,7],208699392⟩

private def saved0007_0048 : PriceSearch.Saved ledger0007 ranks0007 :=
  PriceSearch.Saved.insert state0007_0033 verified0007_0033 (
    PriceSearch.Saved.insert state0007_0034 verified0007_0034 (
    PriceSearch.Saved.insert state0007_0035 verified0007_0035 (
    PriceSearch.Saved.empty ledger0007 ranks0007)))

private theorem verified0007_0048 : state0007_0048.Tested ledger0007 ranks0007 :=
  saved0007_0048.completes state0007_0048 (by decide +kernel)

private def state0007_0049 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,7)],[0,2,3,4,5,6,7],205750272⟩

private def saved0007_0049 : PriceSearch.Saved ledger0007 ranks0007 :=
  PriceSearch.Saved.insert state0007_0042 verified0007_0042 (
    PriceSearch.Saved.insert state0007_0043 verified0007_0043 (
    PriceSearch.Saved.insert state0007_0044 verified0007_0044 (
    PriceSearch.Saved.empty ledger0007 ranks0007)))

private theorem verified0007_0049 : state0007_0049.Tested ledger0007 ranks0007 :=
  saved0007_0049.completes state0007_0049 (by decide +kernel)

private def state0007_0050 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,4)],[0,2,3,4,5,6,7],216563712⟩

private def saved0007_0050 : PriceSearch.Saved ledger0007 ranks0007 :=
  PriceSearch.Saved.insert state0007_0015 verified0007_0015 (
    PriceSearch.Saved.empty ledger0007 ranks0007)

private theorem verified0007_0050 : state0007_0050.Tested ledger0007 ranks0007 :=
  saved0007_0050.completes state0007_0050 (by decide +kernel)

private def state0007_0051 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,2)],[0,2,3,4,5,6,7],230817792⟩

private def saved0007_0051 : PriceSearch.Saved ledger0007 ranks0007 :=
  PriceSearch.Saved.insert state0007_0001 verified0007_0001 (
    PriceSearch.Saved.insert state0007_0002 verified0007_0002 (
    PriceSearch.Saved.insert state0007_0003 verified0007_0003 (
    PriceSearch.Saved.insert state0007_0004 verified0007_0004 (
    PriceSearch.Saved.insert state0007_0005 verified0007_0005 (
    PriceSearch.Saved.empty ledger0007 ranks0007)))))

private theorem verified0007_0051 : state0007_0051.Tested ledger0007 ranks0007 :=
  saved0007_0051.completes state0007_0051 (by decide +kernel)

private def state0007_0052 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,6)],[0,2,3,4,5,6,7],209190912⟩

private def saved0007_0052 : PriceSearch.Saved ledger0007 ranks0007 :=
  PriceSearch.Saved.insert state0007_0025 verified0007_0025 (
    PriceSearch.Saved.insert state0007_0026 verified0007_0026 (
    PriceSearch.Saved.insert state0007_0027 verified0007_0027 (
    PriceSearch.Saved.insert state0007_0028 verified0007_0028 (
    PriceSearch.Saved.empty ledger0007 ranks0007))))

private theorem verified0007_0052 : state0007_0052.Tested ledger0007 ranks0007 :=
  saved0007_0052.completes state0007_0052 (by decide +kernel)

private def state0007_0053 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,10)],[0,2,3,4,5,6,7],209190912⟩

private def saved0007_0053 : PriceSearch.Saved ledger0007 ranks0007 :=
  PriceSearch.Saved.insert state0007_0029 verified0007_0029 (
    PriceSearch.Saved.insert state0007_0030 verified0007_0030 (
    PriceSearch.Saved.insert state0007_0031 verified0007_0031 (
    PriceSearch.Saved.insert state0007_0032 verified0007_0032 (
    PriceSearch.Saved.empty ledger0007 ranks0007))))

private theorem verified0007_0053 : state0007_0053.Tested ledger0007 ranks0007 :=
  saved0007_0053.completes state0007_0053 (by decide +kernel)

private def state0007_0054 : PriceSearch.SearchPosition := ⟨7,12,[(1,0,11)],[0,2,3,4,5,6,7],212877312⟩

private def saved0007_0054 : PriceSearch.Saved ledger0007 ranks0007 :=
  PriceSearch.Saved.insert state0007_0019 verified0007_0019 (
    PriceSearch.Saved.insert state0007_0020 verified0007_0020 (
    PriceSearch.Saved.insert state0007_0021 verified0007_0021 (
    PriceSearch.Saved.insert state0007_0022 verified0007_0022 (
    PriceSearch.Saved.insert state0007_0023 verified0007_0023 (
    PriceSearch.Saved.insert state0007_0024 verified0007_0024 (
    PriceSearch.Saved.empty ledger0007 ranks0007))))))

private theorem verified0007_0054 : state0007_0054.Tested ledger0007 ranks0007 :=
  saved0007_0054.completes state0007_0054 (by decide +kernel)

private def state0007_0055 : PriceSearch.SearchPosition := ledger0007.rootPosition

private def saved0007_0055 : PriceSearch.Saved ledger0007 ranks0007 :=
  PriceSearch.Saved.insert state0007_0045 verified0007_0045 (
    PriceSearch.Saved.insert state0007_0046 verified0007_0046 (
    PriceSearch.Saved.insert state0007_0047 verified0007_0047 (
    PriceSearch.Saved.insert state0007_0048 verified0007_0048 (
    PriceSearch.Saved.insert state0007_0049 verified0007_0049 (
    PriceSearch.Saved.insert state0007_0050 verified0007_0050 (
    PriceSearch.Saved.insert state0007_0051 verified0007_0051 (
    PriceSearch.Saved.insert state0007_0052 verified0007_0052 (
    PriceSearch.Saved.insert state0007_0053 verified0007_0053 (
    PriceSearch.Saved.insert state0007_0054 verified0007_0054 (
    PriceSearch.Saved.insert state0007_0016 verified0007_0016 (
    PriceSearch.Saved.insert state0007_0017 verified0007_0017 (
    PriceSearch.Saved.insert state0007_0018 verified0007_0018 (
    PriceSearch.Saved.empty ledger0007 ranks0007)))))))))))))

private theorem verified0007_0055 : state0007_0055.Tested ledger0007 ranks0007 :=
  saved0007_0055.completes state0007_0055 (by decide +kernel)

theorem covered0007 : ledger0007.Certificate :=
  ledger0007.certificate_search ranks0007 checkedHeader0007 verified0007_0055

end Levine.BookPair.Verified.Endpoints
