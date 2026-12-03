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

private theorem ordered_0_0016 : ledger0016.sortedSlot ranks0016 0=true :=
  by kernel_check_true

private theorem ordered_1_0016 : ledger0016.sortedSlot ranks0016 1=true :=
  by kernel_check_true

private theorem ordered_2_0016 : ledger0016.sortedSlot ranks0016 2=true :=
  by kernel_check_true

private theorem ordered_3_0016 : ledger0016.sortedSlot ranks0016 3=true :=
  by kernel_check_true

private theorem ordered_4_0016 : ledger0016.sortedSlot ranks0016 4=true :=
  by kernel_check_true

private theorem ordered_5_0016 : ledger0016.sortedSlot ranks0016 5=true :=
  by kernel_check_true

private theorem ordered_6_0016 : ledger0016.sortedSlot ranks0016 6=true :=
  by kernel_check_true

private theorem ordered_7_0016 : ledger0016.sortedSlot ranks0016 7=true :=
  by kernel_check_true

private theorem names_0_0016 : ledger0016.coveredSlot ranks0016 0=true :=
  by kernel_check_true

private theorem names_1_0016 : ledger0016.coveredSlot ranks0016 1=true :=
  by kernel_check_true

private theorem names_2_0016 : ledger0016.coveredSlot ranks0016 2=true :=
  by kernel_check_true

private theorem names_3_0016 : ledger0016.coveredSlot ranks0016 3=true :=
  by kernel_check_true

private theorem names_4_0016 : ledger0016.coveredSlot ranks0016 4=true :=
  by kernel_check_true

private theorem names_5_0016 : ledger0016.coveredSlot ranks0016 5=true :=
  by kernel_check_true

private theorem names_6_0016 : ledger0016.coveredSlot ranks0016 6=true :=
  by kernel_check_true

private theorem names_7_0016 : ledger0016.coveredSlot ranks0016 7=true :=
  by kernel_check_true

private theorem checkedSlots0016 : ledger0016.slotChecks ranks0016=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0016.sortedSlot ranks0016 u && ledger0016.coveredSlot ranks0016 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0016,names_0_0016⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0016,names_1_0016⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0016,names_2_0016⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0016,names_3_0016⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0016,names_4_0016⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0016,names_5_0016⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0016,names_6_0016⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0016,names_7_0016⟩)

private theorem pair0_2_0016 : ledger0016.rawTestPair ranks0016 0 2=true :=
  by kernel_check_true

private theorem pairs0_0016 : (List.finRange 8).all (ledger0016.rawTestPair ranks0016 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0016.rawTestPair ranks0016 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0016 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0016 : (List.finRange 8).all (ledger0016.rawTestPair ranks0016 1)=true :=
  by kernel_check_true

private theorem pair2_3_0016 : ledger0016.rawTestPair ranks0016 2 3=true :=
  by kernel_check_true

private theorem pair2_4_0016 : ledger0016.rawTestPair ranks0016 2 4=true :=
  by kernel_check_true

private theorem pair2_5_0016 : ledger0016.rawTestPair ranks0016 2 5=true :=
  by kernel_check_true

private theorem pair2_6_0016 : ledger0016.rawTestPair ranks0016 2 6=true :=
  by kernel_check_true

private theorem pair2_7_0016 : ledger0016.rawTestPair ranks0016 2 7=true :=
  by kernel_check_true

private theorem pairs2_0016 : (List.finRange 8).all (ledger0016.rawTestPair ranks0016 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0016.rawTestPair ranks0016 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0016 pair2_4_0016 pair2_5_0016 pair2_6_0016 pair2_7_0016

private theorem pairs3_0016 : (List.finRange 8).all (ledger0016.rawTestPair ranks0016 3)=true :=
  by kernel_check_true

private theorem pairs4_0016 : (List.finRange 8).all (ledger0016.rawTestPair ranks0016 4)=true :=
  by kernel_check_true

private theorem pairs5_0016 : (List.finRange 8).all (ledger0016.rawTestPair ranks0016 5)=true :=
  by kernel_check_true

private theorem pairs6_0016 : (List.finRange 8).all (ledger0016.rawTestPair ranks0016 6)=true :=
  by kernel_check_true

private theorem pairs7_0016 : (List.finRange 8).all (ledger0016.rawTestPair ranks0016 7)=true :=
  by kernel_check_true

private theorem tail_0_0016 : ledger0016.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0016 : ledger0016.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0016 : ledger0016.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0016 : ledger0016.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0016 : ledger0016.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0016 : ledger0016.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0016 : ledger0016.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0016 : ledger0016.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0016 : ledger0016.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0016 : ledger0016.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0016 : ledger0016.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0016 : ledger0016.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0016 : ledger0016.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0016 : ledger0016.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0016 : ledger0016.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0016 : ledger0016.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0016 : ledger0016.searchHeader ranks0016=true :=
  ledger0016.header_of_parts ranks0016 checkedSlots0016
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0016.rawTestPair ranks0016 u)) pairs0_0016 pairs1_0016 pairs2_0016 pairs3_0016 pairs4_0016 pairs5_0016 pairs6_0016 pairs7_0016)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0016.tailWindow) tail_0_0016 tail_1_0016 tail_2_0016 tail_3_0016 tail_4_0016 tail_5_0016 tail_6_0016 tail_7_0016 tail_8_0016 tail_9_0016 tail_10_0016 tail_11_0016 tail_12_0016 tail_13_0016 tail_14_0016 tail_15_0016)

private def state0016_0000 : PriceSearch.SearchPosition := ⟨1,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,3),(0,1,2),(3,0,2),(6,1,3)],[2],1560674304⟩

private theorem verified0016_0000 : state0016_0000.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0001 : PriceSearch.SearchPosition := ⟨2,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,3),(0,1,2),(3,0,2)],[2,6],1363083264⟩

private def saved0016_0001 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0000 verified0016_0000 (
    PriceSearch.Saved.empty ledger0016 ranks0016)

private theorem verified0016_0001 : state0016_0001.Tested ledger0016 ranks0016 :=
  saved0016_0001.completes state0016_0001 (by decide +kernel)

private def state0016_0002 : PriceSearch.SearchPosition := ⟨2,11,[(1,0,1),(4,1,4),(7,0,4),(5,0,3),(0,1,2),(3,0,10)],[2,6],1295745024⟩

private theorem verified0016_0002 : state0016_0002.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0003 : PriceSearch.SearchPosition := ⟨2,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,3),(0,1,2),(3,0,9)],[2,6],1292304384⟩

private theorem verified0016_0003 : state0016_0003.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0004 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,3),(0,1,2)],[2,3,6],1142882304⟩

private def saved0016_0004 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0001 verified0016_0001 (
    PriceSearch.Saved.insert state0016_0002 verified0016_0002 (
    PriceSearch.Saved.insert state0016_0003 verified0016_0003 (
    PriceSearch.Saved.empty ledger0016 ranks0016)))

private theorem verified0016_0004 : state0016_0004.Tested ledger0016 ranks0016 :=
  saved0016_0004.completes state0016_0004 (by decide +kernel)

private def state0016_0005 : PriceSearch.SearchPosition := ⟨3,11,[(1,0,1),(4,1,4),(7,0,4),(5,0,3),(0,1,10)],[2,3,6],1092747264⟩

private theorem verified0016_0005 : state0016_0005.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0006 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,3),(0,1,4)],[2,3,6],1087832064⟩

private theorem verified0016_0006 : state0016_0006.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0007 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,3),(0,1,5)],[2,3,6],1089798144⟩

private theorem verified0016_0007 : state0016_0007.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0008 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,3),(0,1,9)],[2,3,6],1089798144⟩

private theorem verified0016_0008 : state0016_0008.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0009 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,3),(0,1,7)],[2,3,6],1089798144⟩

private theorem verified0016_0009 : state0016_0009.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0010 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,3),(0,1,6)],[2,3,6],1086849024⟩

private theorem verified0016_0010 : state0016_0010.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0011 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,3),(0,1,3)],[2,3,6],1082916864⟩

private theorem verified0016_0011 : state0016_0011.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0012 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,3),(0,1,0)],[2,3,6],1082916864⟩

private theorem verified0016_0012 : state0016_0012.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0013 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,3)],[0,2,3,6],939393024⟩

private def saved0016_0013 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0004 verified0016_0004 (
    PriceSearch.Saved.insert state0016_0005 verified0016_0005 (
    PriceSearch.Saved.insert state0016_0006 verified0016_0006 (
    PriceSearch.Saved.insert state0016_0007 verified0016_0007 (
    PriceSearch.Saved.insert state0016_0008 verified0016_0008 (
    PriceSearch.Saved.insert state0016_0009 verified0016_0009 (
    PriceSearch.Saved.insert state0016_0010 verified0016_0010 (
    PriceSearch.Saved.insert state0016_0011 verified0016_0011 (
    PriceSearch.Saved.insert state0016_0012 verified0016_0012 (
    PriceSearch.Saved.empty ledger0016 ranks0016)))))))))

private theorem verified0016_0013 : state0016_0013.Tested ledger0016 ranks0016 :=
  saved0016_0013.completes state0016_0013 (by decide +kernel)

private def state0016_0014 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(4,1,4),(7,0,4),(5,0,10)],[0,2,3,6],878444544⟩

private theorem verified0016_0014 : state0016_0014.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0015 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,7)],[0,2,3,6],883359744⟩

private theorem verified0016_0015 : state0016_0015.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0016 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,6)],[0,2,3,6],876478464⟩

private theorem verified0016_0016 : state0016_0016.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0017 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,9)],[0,2,3,6],867631104⟩

private theorem verified0016_0017 : state0016_0017.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0018 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,8)],[0,2,3,6],871563264⟩

private theorem verified0016_0018 : state0016_0018.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0019 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,5)],[0,2,3,6],869597184⟩

private theorem verified0016_0019 : state0016_0019.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0020 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,1)],[0,2,3,6],868614144⟩

private theorem verified0016_0020 : state0016_0020.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0021 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,2)],[0,2,3,6],865665024⟩

private theorem verified0016_0021 : state0016_0021.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0022 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(7,0,4),(5,0,4)],[0,2,3,6],873529344⟩

private theorem verified0016_0022 : state0016_0022.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0023 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(7,0,4)],[0,2,3,5,6],707395584⟩

private def saved0016_0023 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0013 verified0016_0013 (
    PriceSearch.Saved.insert state0016_0014 verified0016_0014 (
    PriceSearch.Saved.insert state0016_0015 verified0016_0015 (
    PriceSearch.Saved.insert state0016_0016 verified0016_0016 (
    PriceSearch.Saved.insert state0016_0017 verified0016_0017 (
    PriceSearch.Saved.insert state0016_0018 verified0016_0018 (
    PriceSearch.Saved.insert state0016_0019 verified0016_0019 (
    PriceSearch.Saved.insert state0016_0020 verified0016_0020 (
    PriceSearch.Saved.insert state0016_0021 verified0016_0021 (
    PriceSearch.Saved.insert state0016_0022 verified0016_0022 (
    PriceSearch.Saved.empty ledger0016 ranks0016))))))))))

private theorem verified0016_0023 : state0016_0023.Tested ledger0016 ranks0016 :=
  saved0016_0023.completes state0016_0023 (by decide +kernel)

private def state0016_0024 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(4,1,4),(7,0,10)],[0,2,3,5,6],648118272⟩

private theorem verified0016_0024 : state0016_0024.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0025 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(7,0,8)],[0,2,3,5,6],648609792⟩

private theorem verified0016_0025 : state0016_0025.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0026 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(7,0,2)],[0,2,3,5,6],648609792⟩

private theorem verified0016_0026 : state0016_0026.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0027 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(7,0,7)],[0,2,3,5,6],643694592⟩

private theorem verified0016_0027 : state0016_0027.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0028 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(7,0,5)],[0,2,3,5,6],642711552⟩

private theorem verified0016_0028 : state0016_0028.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0029 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(7,0,9)],[0,2,3,5,6],644677632⟩

private theorem verified0016_0029 : state0016_0029.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0030 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(7,0,6)],[0,2,3,5,6],640745472⟩

private theorem verified0016_0030 : state0016_0030.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0031 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(7,0,3)],[0,2,3,5,6],651558912⟩

private theorem verified0016_0031 : state0016_0031.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0032 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(7,0,1)],[0,2,3,5,6],611254272⟩

private theorem verified0016_0032 : state0016_0032.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0033 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(4,1,4),(7,10,4)],[0,2,3,5,6],602210304⟩

private theorem verified0016_0033 : state0016_0033.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0034 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(7,3,4)],[0,2,3,5,6],599261184⟩

private theorem verified0016_0034 : state0016_0034.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0035 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(7,7,4)],[0,2,3,5,6],599261184⟩

private theorem verified0016_0035 : state0016_0035.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0036 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(7,5,4)],[0,2,3,5,6],598278144⟩

private theorem verified0016_0036 : state0016_0036.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0037 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,3),(7,0,4)],[0,2,3,5,6],651558912⟩

private theorem verified0016_0037 : state0016_0037.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0038 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,5),(7,0,4)],[0,2,3,5,6],646643712⟩

private theorem verified0016_0038 : state0016_0038.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0039 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,8),(7,0,4)],[0,2,3,5,6],648609792⟩

private theorem verified0016_0039 : state0016_0039.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0040 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(4,1,10),(7,0,4)],[0,2,3,5,6],648118272⟩

private theorem verified0016_0040 : state0016_0040.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0041 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(4,1,10),(7,0,10)],[0,2,3,5,6],615972864⟩

private theorem verified0016_0041 : state0016_0041.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0042 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,2),(7,0,4)],[0,2,3,5,6],648609792⟩

private theorem verified0016_0042 : state0016_0042.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0043 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,9),(7,0,4)],[0,2,3,5,6],644677632⟩

private theorem verified0016_0043 : state0016_0043.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0044 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,7),(7,0,4)],[0,2,3,5,6],643694592⟩

private theorem verified0016_0044 : state0016_0044.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0045 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,6),(7,0,4)],[0,2,3,5,6],640745472⟩

private theorem verified0016_0045 : state0016_0045.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0046 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,8)],[0,2,3,5,6,7],431357952⟩

private def saved0016_0046 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0039 verified0016_0039 (
    PriceSearch.Saved.empty ledger0016 ranks0016)

private theorem verified0016_0046 : state0016_0046.Tested ledger0016 ranks0016 :=
  saved0016_0046.completes state0016_0046 (by decide +kernel)

private def state0016_0047 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,4)],[0,2,3,5,6,7],479526912⟩

private def saved0016_0047 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0023 verified0016_0023 (
    PriceSearch.Saved.insert state0016_0024 verified0016_0024 (
    PriceSearch.Saved.insert state0016_0025 verified0016_0025 (
    PriceSearch.Saved.insert state0016_0026 verified0016_0026 (
    PriceSearch.Saved.insert state0016_0027 verified0016_0027 (
    PriceSearch.Saved.insert state0016_0028 verified0016_0028 (
    PriceSearch.Saved.insert state0016_0029 verified0016_0029 (
    PriceSearch.Saved.insert state0016_0030 verified0016_0030 (
    PriceSearch.Saved.insert state0016_0031 verified0016_0031 (
    PriceSearch.Saved.insert state0016_0032 verified0016_0032 (
    PriceSearch.Saved.insert state0016_0033 verified0016_0033 (
    PriceSearch.Saved.insert state0016_0034 verified0016_0034 (
    PriceSearch.Saved.insert state0016_0035 verified0016_0035 (
    PriceSearch.Saved.insert state0016_0036 verified0016_0036 (
    PriceSearch.Saved.empty ledger0016 ranks0016))))))))))))))

private theorem verified0016_0047 : state0016_0047.Tested ledger0016 ranks0016 :=
  saved0016_0047.completes state0016_0047 (by decide +kernel)

private def state0016_0048 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(4,1,10)],[0,2,3,5,6,7],431849472⟩

private def saved0016_0048 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0040 verified0016_0040 (
    PriceSearch.Saved.insert state0016_0041 verified0016_0041 (
    PriceSearch.Saved.empty ledger0016 ranks0016))

private theorem verified0016_0048 : state0016_0048.Tested ledger0016 ranks0016 :=
  saved0016_0048.completes state0016_0048 (by decide +kernel)

private def state0016_0049 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,7)],[0,2,3,5,6,7],426442752⟩

private def saved0016_0049 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0044 verified0016_0044 (
    PriceSearch.Saved.empty ledger0016 ranks0016)

private theorem verified0016_0049 : state0016_0049.Tested ledger0016 ranks0016 :=
  saved0016_0049.completes state0016_0049 (by decide +kernel)

private def state0016_0050 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,2)],[0,2,3,5,6,7],431357952⟩

private def saved0016_0050 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0042 verified0016_0042 (
    PriceSearch.Saved.empty ledger0016 ranks0016)

private theorem verified0016_0050 : state0016_0050.Tested ledger0016 ranks0016 :=
  saved0016_0050.completes state0016_0050 (by decide +kernel)

private def state0016_0051 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,5)],[0,2,3,5,6,7],431357952⟩

private def saved0016_0051 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0038 verified0016_0038 (
    PriceSearch.Saved.empty ledger0016 ranks0016)

private theorem verified0016_0051 : state0016_0051.Tested ledger0016 ranks0016 :=
  saved0016_0051.completes state0016_0051 (by decide +kernel)

private def state0016_0052 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,9)],[0,2,3,5,6,7],428408832⟩

private def saved0016_0052 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0043 verified0016_0043 (
    PriceSearch.Saved.empty ledger0016 ranks0016)

private theorem verified0016_0052 : state0016_0052.Tested ledger0016 ranks0016 :=
  saved0016_0052.completes state0016_0052 (by decide +kernel)

private def state0016_0053 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,6)],[0,2,3,5,6,7],423493632⟩

private def saved0016_0053 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0045 verified0016_0045 (
    PriceSearch.Saved.empty ledger0016 ranks0016)

private theorem verified0016_0053 : state0016_0053.Tested ledger0016 ranks0016 :=
  saved0016_0053.completes state0016_0053 (by decide +kernel)

private def state0016_0054 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,3)],[0,2,3,5,6,7],434307072⟩

private def saved0016_0054 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0037 verified0016_0037 (
    PriceSearch.Saved.empty ledger0016 ranks0016)

private theorem verified0016_0054 : state0016_0054.Tested ledger0016 ranks0016 :=
  saved0016_0054.completes state0016_0054 (by decide +kernel)

private def state0016_0055 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,0)],[0,2,3,5,6,7],411697152⟩

private theorem verified0016_0055 : state0016_0055.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0056 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(4,10,4)],[0,2,3,5,6,7],370409472⟩

private theorem verified0016_0056 : state0016_0056.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0057 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,5,4)],[0,2,3,5,6,7],366477312⟩

private theorem verified0016_0057 : state0016_0057.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0058 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,3,4)],[0,2,3,5,6,7],367460352⟩

private theorem verified0016_0058 : state0016_0058.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0059 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,7,4)],[0,2,3,5,6,7],367460352⟩

private theorem verified0016_0059 : state0016_0059.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0060 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,6,4)],[0,2,3,5,6,7],364511232⟩

private theorem verified0016_0060 : state0016_0060.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0061 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(4,1,4)],[0,2,3,5,6,7],411697152⟩

private theorem verified0016_0061 : state0016_0061.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0062 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(4,1,2)],[0,2,3,5,6,7],410714112⟩

private theorem verified0016_0062 : state0016_0062.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0063 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(4,1,4)],[0,2,3,5,6,7],408748032⟩

private theorem verified0016_0063 : state0016_0063.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0064 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(4,1,3)],[0,2,3,5,6,7],410714112⟩

private theorem verified0016_0064 : state0016_0064.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0065 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,3)],[0,2,3,4,5,6,7],209190912⟩

private def saved0016_0065 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0061 verified0016_0061 (
    PriceSearch.Saved.insert state0016_0062 verified0016_0062 (
    PriceSearch.Saved.empty ledger0016 ranks0016))

private theorem verified0016_0065 : state0016_0065.Tested ledger0016 ranks0016 :=
  saved0016_0065.completes state0016_0065 (by decide +kernel)

private def state0016_0066 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,10)],[0,2,3,4,5,6,7],200835072⟩

private theorem verified0016_0066 : state0016_0066.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0067 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,1)],[0,2,3,4,5,6,7],260308992⟩

private def saved0016_0067 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0046 verified0016_0046 (
    PriceSearch.Saved.insert state0016_0047 verified0016_0047 (
    PriceSearch.Saved.insert state0016_0048 verified0016_0048 (
    PriceSearch.Saved.insert state0016_0049 verified0016_0049 (
    PriceSearch.Saved.insert state0016_0050 verified0016_0050 (
    PriceSearch.Saved.insert state0016_0051 verified0016_0051 (
    PriceSearch.Saved.insert state0016_0052 verified0016_0052 (
    PriceSearch.Saved.insert state0016_0053 verified0016_0053 (
    PriceSearch.Saved.insert state0016_0054 verified0016_0054 (
    PriceSearch.Saved.insert state0016_0055 verified0016_0055 (
    PriceSearch.Saved.insert state0016_0056 verified0016_0056 (
    PriceSearch.Saved.insert state0016_0057 verified0016_0057 (
    PriceSearch.Saved.insert state0016_0058 verified0016_0058 (
    PriceSearch.Saved.insert state0016_0059 verified0016_0059 (
    PriceSearch.Saved.insert state0016_0060 verified0016_0060 (
    PriceSearch.Saved.empty ledger0016 ranks0016)))))))))))))))

private theorem verified0016_0067 : state0016_0067.Tested ledger0016 ranks0016 :=
  saved0016_0067.completes state0016_0067 (by decide +kernel)

private def state0016_0068 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,2)],[0,2,3,4,5,6,7],206241792⟩

private def saved0016_0068 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0063 verified0016_0063 (
    PriceSearch.Saved.insert state0016_0064 verified0016_0064 (
    PriceSearch.Saved.empty ledger0016 ranks0016))

private theorem verified0016_0068 : state0016_0068.Tested ledger0016 ranks0016 :=
  saved0016_0068.completes state0016_0068 (by decide +kernel)

private def state0016_0069 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,5)],[0,2,3,4,5,6,7],203292672⟩

private theorem verified0016_0069 : state0016_0069.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0070 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,9)],[0,2,3,4,5,6,7],199360512⟩

private theorem verified0016_0070 : state0016_0070.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0071 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,6)],[0,2,3,4,5,6,7],195428352⟩

private theorem verified0016_0071 : state0016_0071.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0072 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,7)],[0,2,3,4,5,6,7],194445312⟩

private theorem verified0016_0072 : state0016_0072.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0073 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,8)],[0,2,3,4,5,6,7],191496192⟩

private theorem verified0016_0073 : state0016_0073.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0074 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,4)],[0,2,3,4,5,6,7],206241792⟩

private theorem verified0016_0074 : state0016_0074.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0075 : PriceSearch.SearchPosition := ⟨7,10,[(1,4,1)],[0,2,3,4,5,6,7],147259392⟩

private theorem verified0016_0075 : state0016_0075.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0076 : PriceSearch.SearchPosition := ⟨7,11,[(1,10,1)],[0,2,3,4,5,6,7],150208512⟩

private theorem verified0016_0076 : state0016_0076.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0077 : PriceSearch.SearchPosition := ⟨7,10,[(1,3,1)],[0,2,3,4,5,6,7],149225472⟩

private theorem verified0016_0077 : state0016_0077.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0078 : PriceSearch.SearchPosition := ⟨7,10,[(1,6,1)],[0,2,3,4,5,6,7],145293312⟩

private theorem verified0016_0078 : state0016_0078.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0079 : PriceSearch.SearchPosition := ⟨7,10,[(1,7,1)],[0,2,3,4,5,6,7],145293312⟩

private theorem verified0016_0079 : state0016_0079.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0080 : PriceSearch.SearchPosition := ⟨7,10,[(1,2,1)],[0,2,3,4,5,6,7],143327232⟩

private theorem verified0016_0080 : state0016_0080.Tested ledger0016 ranks0016 :=
  by decide +kernel

private def state0016_0081 : PriceSearch.SearchPosition := ledger0016.rootPosition

private def saved0016_0081 : PriceSearch.Saved ledger0016 ranks0016 :=
  PriceSearch.Saved.insert state0016_0065 verified0016_0065 (
    PriceSearch.Saved.insert state0016_0066 verified0016_0066 (
    PriceSearch.Saved.insert state0016_0067 verified0016_0067 (
    PriceSearch.Saved.insert state0016_0068 verified0016_0068 (
    PriceSearch.Saved.insert state0016_0069 verified0016_0069 (
    PriceSearch.Saved.insert state0016_0070 verified0016_0070 (
    PriceSearch.Saved.insert state0016_0071 verified0016_0071 (
    PriceSearch.Saved.insert state0016_0072 verified0016_0072 (
    PriceSearch.Saved.insert state0016_0073 verified0016_0073 (
    PriceSearch.Saved.insert state0016_0074 verified0016_0074 (
    PriceSearch.Saved.insert state0016_0075 verified0016_0075 (
    PriceSearch.Saved.insert state0016_0076 verified0016_0076 (
    PriceSearch.Saved.insert state0016_0077 verified0016_0077 (
    PriceSearch.Saved.insert state0016_0078 verified0016_0078 (
    PriceSearch.Saved.insert state0016_0079 verified0016_0079 (
    PriceSearch.Saved.insert state0016_0080 verified0016_0080 (
    PriceSearch.Saved.empty ledger0016 ranks0016))))))))))))))))

private theorem verified0016_0081 : state0016_0081.Tested ledger0016 ranks0016 :=
  saved0016_0081.completes state0016_0081 (by decide +kernel)

theorem covered0016 : ledger0016.Certificate :=
  ledger0016.certificate_search ranks0016 checkedHeader0016 verified0016_0081

end Levine.BookPair.Verified.Endpoints
