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

private theorem ordered_0_0025 : ledger0025.sortedSlot ranks0025 0=true :=
  by kernel_check_true

private theorem ordered_1_0025 : ledger0025.sortedSlot ranks0025 1=true :=
  by kernel_check_true

private theorem ordered_2_0025 : ledger0025.sortedSlot ranks0025 2=true :=
  by kernel_check_true

private theorem ordered_3_0025 : ledger0025.sortedSlot ranks0025 3=true :=
  by kernel_check_true

private theorem ordered_4_0025 : ledger0025.sortedSlot ranks0025 4=true :=
  by kernel_check_true

private theorem ordered_5_0025 : ledger0025.sortedSlot ranks0025 5=true :=
  by kernel_check_true

private theorem ordered_6_0025 : ledger0025.sortedSlot ranks0025 6=true :=
  by kernel_check_true

private theorem ordered_7_0025 : ledger0025.sortedSlot ranks0025 7=true :=
  by kernel_check_true

private theorem names_0_0025 : ledger0025.coveredSlot ranks0025 0=true :=
  by kernel_check_true

private theorem names_1_0025 : ledger0025.coveredSlot ranks0025 1=true :=
  by kernel_check_true

private theorem names_2_0025 : ledger0025.coveredSlot ranks0025 2=true :=
  by kernel_check_true

private theorem names_3_0025 : ledger0025.coveredSlot ranks0025 3=true :=
  by kernel_check_true

private theorem names_4_0025 : ledger0025.coveredSlot ranks0025 4=true :=
  by kernel_check_true

private theorem names_5_0025 : ledger0025.coveredSlot ranks0025 5=true :=
  by kernel_check_true

private theorem names_6_0025 : ledger0025.coveredSlot ranks0025 6=true :=
  by kernel_check_true

private theorem names_7_0025 : ledger0025.coveredSlot ranks0025 7=true :=
  by kernel_check_true

private theorem checkedSlots0025 : ledger0025.slotChecks ranks0025=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0025.sortedSlot ranks0025 u && ledger0025.coveredSlot ranks0025 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0025,names_0_0025⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0025,names_1_0025⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0025,names_2_0025⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0025,names_3_0025⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0025,names_4_0025⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0025,names_5_0025⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0025,names_6_0025⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0025,names_7_0025⟩)

private theorem pair0_2_0025 : ledger0025.rawTestPair ranks0025 0 2=true :=
  by kernel_check_true

private theorem pair0_3_0025 : ledger0025.rawTestPair ranks0025 0 3=true :=
  by kernel_check_true

private theorem pairs0_0025 : (List.finRange 8).all (ledger0025.rawTestPair ranks0025 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0025.rawTestPair ranks0025 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0025 pair0_3_0025 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0025 : (List.finRange 8).all (ledger0025.rawTestPair ranks0025 1)=true :=
  by kernel_check_true

private theorem pairs2_0025 : (List.finRange 8).all (ledger0025.rawTestPair ranks0025 2)=true :=
  by kernel_check_true

private theorem pairs3_0025 : (List.finRange 8).all (ledger0025.rawTestPair ranks0025 3)=true :=
  by kernel_check_true

private theorem pairs4_0025 : (List.finRange 8).all (ledger0025.rawTestPair ranks0025 4)=true :=
  by kernel_check_true

private theorem pairs5_0025 : (List.finRange 8).all (ledger0025.rawTestPair ranks0025 5)=true :=
  by kernel_check_true

private theorem pairs6_0025 : (List.finRange 8).all (ledger0025.rawTestPair ranks0025 6)=true :=
  by kernel_check_true

private theorem pairs7_0025 : (List.finRange 8).all (ledger0025.rawTestPair ranks0025 7)=true :=
  by kernel_check_true

private theorem tail_0_0025 : ledger0025.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0025 : ledger0025.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0025 : ledger0025.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0025 : ledger0025.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0025 : ledger0025.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0025 : ledger0025.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0025 : ledger0025.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0025 : ledger0025.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0025 : ledger0025.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0025 : ledger0025.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0025 : ledger0025.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0025 : ledger0025.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0025 : ledger0025.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0025 : ledger0025.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0025 : ledger0025.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0025 : ledger0025.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0025 : ledger0025.searchHeader ranks0025=true :=
  ledger0025.header_of_parts ranks0025 checkedSlots0025
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0025.rawTestPair ranks0025 u)) pairs0_0025 pairs1_0025 pairs2_0025 pairs3_0025 pairs4_0025 pairs5_0025 pairs6_0025 pairs7_0025)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0025.tailWindow) tail_0_0025 tail_1_0025 tail_2_0025 tail_3_0025 tail_4_0025 tail_5_0025 tail_6_0025 tail_7_0025 tail_8_0025 tail_9_0025 tail_10_0025 tail_11_0025 tail_12_0025 tail_13_0025 tail_14_0025 tail_15_0025)

private def state0025_0000 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(5,0,4),(4,1,3),(6,1,4),(7,0,3),(2,1,2)],[0],1548877824⟩

private theorem verified0025_0000 : state0025_0000.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0001 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(5,0,4),(4,1,3),(6,1,4),(7,0,3)],[0,2],1371930624⟩

private def saved0025_0001 : PriceSearch.Saved ledger0025 ranks0025 :=
  PriceSearch.Saved.insert state0025_0000 verified0025_0000 (
    PriceSearch.Saved.empty ledger0025 ranks0025)

private theorem verified0025_0001 : state0025_0001.Tested ledger0025 ranks0025 :=
  saved0025_0001.completes state0025_0001 (by decide +kernel)

private def state0025_0002 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(5,0,4),(4,1,3),(6,1,4)],[0,2,7],1156644864⟩

private def saved0025_0002 : PriceSearch.Saved ledger0025 ranks0025 :=
  PriceSearch.Saved.insert state0025_0001 verified0025_0001 (
    PriceSearch.Saved.empty ledger0025 ranks0025)

private theorem verified0025_0002 : state0025_0002.Tested ledger0025 ranks0025 :=
  saved0025_0002.completes state0025_0002 (by decide +kernel)

private def state0025_0003 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(5,0,4),(4,1,3),(6,1,3)],[0,2,7],1089994752⟩

private theorem verified0025_0003 : state0025_0003.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0004 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(5,0,4),(4,1,3)],[0,2,6,7],921894912⟩

private def saved0025_0004 : PriceSearch.Saved ledger0025 ranks0025 :=
  PriceSearch.Saved.insert state0025_0002 verified0025_0002 (
    PriceSearch.Saved.insert state0025_0003 verified0025_0003 (
    PriceSearch.Saved.empty ledger0025 ranks0025))

private theorem verified0025_0004 : state0025_0004.Tested ledger0025 ranks0025 :=
  saved0025_0004.completes state0025_0004 (by decide +kernel)

private def state0025_0005 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(5,0,4),(4,1,10)],[0,2,6,7],872742912⟩

private theorem verified0025_0005 : state0025_0005.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0006 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(5,0,4),(4,1,4)],[0,2,6,7],868810752⟩

private theorem verified0025_0006 : state0025_0006.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0007 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(5,0,4),(4,1,8)],[0,2,6,7],869793792⟩

private theorem verified0025_0007 : state0025_0007.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0008 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(5,0,4),(4,1,6)],[0,2,6,7],868810752⟩

private theorem verified0025_0008 : state0025_0008.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0009 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(5,0,4),(4,1,9)],[0,2,6,7],867827712⟩

private theorem verified0025_0009 : state0025_0009.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0010 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,0,4)],[0,2,4,6,7],718405632⟩

private def saved0025_0010 : PriceSearch.Saved ledger0025 ranks0025 :=
  PriceSearch.Saved.insert state0025_0004 verified0025_0004 (
    PriceSearch.Saved.insert state0025_0005 verified0025_0005 (
    PriceSearch.Saved.insert state0025_0006 verified0025_0006 (
    PriceSearch.Saved.insert state0025_0007 verified0025_0007 (
    PriceSearch.Saved.insert state0025_0008 verified0025_0008 (
    PriceSearch.Saved.insert state0025_0009 verified0025_0009 (
    PriceSearch.Saved.empty ledger0025 ranks0025))))))

private theorem verified0025_0010 : state0025_0010.Tested ledger0025 ranks0025 :=
  saved0025_0010.completes state0025_0010 (by decide +kernel)

private def state0025_0011 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,0,3)],[0,2,4,6,7],658440192⟩

private theorem verified0025_0011 : state0025_0011.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0012 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,0,8)],[0,2,4,6,7],656474112⟩

private theorem verified0025_0012 : state0025_0012.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0013 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(5,0,10)],[0,2,4,6,7],659423232⟩

private theorem verified0025_0013 : state0025_0013.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0014 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,0,6)],[0,2,4,6,7],655491072⟩

private theorem verified0025_0014 : state0025_0014.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0015 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,0,9)],[0,2,4,6,7],655491072⟩

private theorem verified0025_0015 : state0025_0015.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0016 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,0,2)],[0,2,4,6,7],648609792⟩

private theorem verified0025_0016 : state0025_0016.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0017 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,0,7)],[0,2,4,6,7],651558912⟩

private theorem verified0025_0017 : state0025_0017.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0018 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(5,0,4)],[0,2,4,6,7],667287552⟩

private theorem verified0025_0018 : state0025_0018.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0019 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],492306432⟩

private def saved0025_0019 : PriceSearch.Saved ledger0025 ranks0025 :=
  PriceSearch.Saved.insert state0025_0010 verified0025_0010 (
    PriceSearch.Saved.insert state0025_0011 verified0025_0011 (
    PriceSearch.Saved.insert state0025_0012 verified0025_0012 (
    PriceSearch.Saved.insert state0025_0013 verified0025_0013 (
    PriceSearch.Saved.insert state0025_0014 verified0025_0014 (
    PriceSearch.Saved.insert state0025_0015 verified0025_0015 (
    PriceSearch.Saved.insert state0025_0016 verified0025_0016 (
    PriceSearch.Saved.insert state0025_0017 verified0025_0017 (
    PriceSearch.Saved.empty ledger0025 ranks0025))))))))

private theorem verified0025_0019 : state0025_0019.Tested ledger0025 ranks0025 :=
  saved0025_0019.completes state0025_0019 (by decide +kernel)

private def state0025_0020 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],441188352⟩

private def saved0025_0020 : PriceSearch.Saved ledger0025 ranks0025 :=
  PriceSearch.Saved.insert state0025_0018 verified0025_0018 (
    PriceSearch.Saved.empty ledger0025 ranks0025)

private theorem verified0025_0020 : state0025_0020.Tested ledger0025 ranks0025 :=
  saved0025_0020.completes state0025_0020 (by decide +kernel)

private def state0025_0021 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,10)],[0,2,4,5,6,7],437747712⟩

private theorem verified0025_0021 : state0025_0021.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0022 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],439222272⟩

private theorem verified0025_0022 : state0025_0022.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0023 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],435290112⟩

private theorem verified0025_0023 : state0025_0023.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0024 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],434307072⟩

private theorem verified0025_0024 : state0025_0024.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0025 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],433324032⟩

private theorem verified0025_0025 : state0025_0025.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0026 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],440205312⟩

private theorem verified0025_0026 : state0025_0026.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0027 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],428408832⟩

private theorem verified0025_0027 : state0025_0027.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0028 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],426442752⟩

private theorem verified0025_0028 : state0025_0028.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0029 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,6,2)],[0,2,4,5,6,7],379256832⟩

private theorem verified0025_0029 : state0025_0029.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0030 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,8,2)],[0,2,4,5,6,7],379256832⟩

private theorem verified0025_0030 : state0025_0030.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0031 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,2)],[0,2,4,5,6,7],376307712⟩

private theorem verified0025_0031 : state0025_0031.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0032 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,2)],[0,2,4,5,6,7],378273792⟩

private theorem verified0025_0032 : state0025_0032.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0033 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(4,1,4)],[0,1,2,5,6,7],433324032⟩

private theorem verified0025_0033 : state0025_0033.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0034 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(4,1,3)],[0,1,2,5,6,7],418578432⟩

private theorem verified0025_0034 : state0025_0034.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0035 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],203784192⟩

private theorem verified0025_0035 : state0025_0035.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0036 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,8)],[0,1,2,4,5,6,7],200343552⟩

private theorem verified0025_0036 : state0025_0036.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0037 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],260308992⟩

private def saved0025_0037 : PriceSearch.Saved ledger0025 ranks0025 :=
  PriceSearch.Saved.insert state0025_0019 verified0025_0019 (
    PriceSearch.Saved.insert state0025_0020 verified0025_0020 (
    PriceSearch.Saved.insert state0025_0021 verified0025_0021 (
    PriceSearch.Saved.insert state0025_0022 verified0025_0022 (
    PriceSearch.Saved.insert state0025_0023 verified0025_0023 (
    PriceSearch.Saved.insert state0025_0024 verified0025_0024 (
    PriceSearch.Saved.insert state0025_0025 verified0025_0025 (
    PriceSearch.Saved.insert state0025_0026 verified0025_0026 (
    PriceSearch.Saved.insert state0025_0027 verified0025_0027 (
    PriceSearch.Saved.insert state0025_0028 verified0025_0028 (
    PriceSearch.Saved.insert state0025_0029 verified0025_0029 (
    PriceSearch.Saved.insert state0025_0030 verified0025_0030 (
    PriceSearch.Saved.insert state0025_0031 verified0025_0031 (
    PriceSearch.Saved.insert state0025_0032 verified0025_0032 (
    PriceSearch.Saved.empty ledger0025 ranks0025))))))))))))))

private theorem verified0025_0037 : state0025_0037.Tested ledger0025 ranks0025 :=
  saved0025_0037.completes state0025_0037 (by decide +kernel)

private def state0025_0038 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,5)],[0,1,2,4,5,6,7],194445312⟩

private theorem verified0025_0038 : state0025_0038.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0039 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,6)],[0,1,2,4,5,6,7],201326592⟩

private theorem verified0025_0039 : state0025_0039.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0040 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,2)],[0,1,2,4,5,6,7],220987392⟩

private def saved0025_0040 : PriceSearch.Saved ledger0025 ranks0025 :=
  PriceSearch.Saved.insert state0025_0033 verified0025_0033 (
    PriceSearch.Saved.insert state0025_0034 verified0025_0034 (
    PriceSearch.Saved.empty ledger0025 ranks0025))

private theorem verified0025_0040 : state0025_0040.Tested ledger0025 ranks0025 :=
  saved0025_0040.completes state0025_0040 (by decide +kernel)

private def state0025_0041 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],199360512⟩

private theorem verified0025_0041 : state0025_0041.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0042 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,7)],[0,1,2,4,5,6,7],194445312⟩

private theorem verified0025_0042 : state0025_0042.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0043 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,4)],[0,1,2,4,5,6,7],209190912⟩

private theorem verified0025_0043 : state0025_0043.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0044 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,1)],[0,1,2,4,5,6,7],151191552⟩

private theorem verified0025_0044 : state0025_0044.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0045 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,3)],[0,1,2,4,5,6,7],206241792⟩

private theorem verified0025_0045 : state0025_0045.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0046 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,1)],[0,1,2,4,5,6,7],145293312⟩

private theorem verified0025_0046 : state0025_0046.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0047 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,1)],[0,1,2,4,5,6,7],155123712⟩

private theorem verified0025_0047 : state0025_0047.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0048 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,1)],[0,1,2,4,5,6,7],156106752⟩

private theorem verified0025_0048 : state0025_0048.Tested ledger0025 ranks0025 :=
  by decide +kernel

private def state0025_0049 : PriceSearch.SearchPosition := ledger0025.rootPosition

private def saved0025_0049 : PriceSearch.Saved ledger0025 ranks0025 :=
  PriceSearch.Saved.insert state0025_0035 verified0025_0035 (
    PriceSearch.Saved.insert state0025_0036 verified0025_0036 (
    PriceSearch.Saved.insert state0025_0037 verified0025_0037 (
    PriceSearch.Saved.insert state0025_0038 verified0025_0038 (
    PriceSearch.Saved.insert state0025_0039 verified0025_0039 (
    PriceSearch.Saved.insert state0025_0040 verified0025_0040 (
    PriceSearch.Saved.insert state0025_0041 verified0025_0041 (
    PriceSearch.Saved.insert state0025_0042 verified0025_0042 (
    PriceSearch.Saved.insert state0025_0043 verified0025_0043 (
    PriceSearch.Saved.insert state0025_0044 verified0025_0044 (
    PriceSearch.Saved.insert state0025_0045 verified0025_0045 (
    PriceSearch.Saved.insert state0025_0046 verified0025_0046 (
    PriceSearch.Saved.insert state0025_0047 verified0025_0047 (
    PriceSearch.Saved.insert state0025_0048 verified0025_0048 (
    PriceSearch.Saved.empty ledger0025 ranks0025))))))))))))))

private theorem verified0025_0049 : state0025_0049.Tested ledger0025 ranks0025 :=
  saved0025_0049.completes state0025_0049 (by decide +kernel)

theorem covered0025 : ledger0025.Certificate :=
  ledger0025.certificate_search ranks0025 checkedHeader0025 verified0025_0049

end Levine.BookPair.Verified.Endpoints
