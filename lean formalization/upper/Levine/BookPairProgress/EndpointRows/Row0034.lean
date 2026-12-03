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

end Levine.BookPair.Verified.Endpoints
