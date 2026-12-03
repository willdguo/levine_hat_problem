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

end Levine.BookPair.Verified.Endpoints
