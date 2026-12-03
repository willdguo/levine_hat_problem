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

private theorem ordered_0_0035 : ledger0035.sortedSlot ranks0035 0=true :=
  by kernel_check_true

private theorem ordered_1_0035 : ledger0035.sortedSlot ranks0035 1=true :=
  by kernel_check_true

private theorem ordered_2_0035 : ledger0035.sortedSlot ranks0035 2=true :=
  by kernel_check_true

private theorem ordered_3_0035 : ledger0035.sortedSlot ranks0035 3=true :=
  by kernel_check_true

private theorem ordered_4_0035 : ledger0035.sortedSlot ranks0035 4=true :=
  by kernel_check_true

private theorem ordered_5_0035 : ledger0035.sortedSlot ranks0035 5=true :=
  by kernel_check_true

private theorem ordered_6_0035 : ledger0035.sortedSlot ranks0035 6=true :=
  by kernel_check_true

private theorem ordered_7_0035 : ledger0035.sortedSlot ranks0035 7=true :=
  by kernel_check_true

private theorem names_0_0035 : ledger0035.coveredSlot ranks0035 0=true :=
  by kernel_check_true

private theorem names_1_0035 : ledger0035.coveredSlot ranks0035 1=true :=
  by kernel_check_true

private theorem names_2_0035 : ledger0035.coveredSlot ranks0035 2=true :=
  by kernel_check_true

private theorem names_3_0035 : ledger0035.coveredSlot ranks0035 3=true :=
  by kernel_check_true

private theorem names_4_0035 : ledger0035.coveredSlot ranks0035 4=true :=
  by kernel_check_true

private theorem names_5_0035 : ledger0035.coveredSlot ranks0035 5=true :=
  by kernel_check_true

private theorem names_6_0035 : ledger0035.coveredSlot ranks0035 6=true :=
  by kernel_check_true

private theorem names_7_0035 : ledger0035.coveredSlot ranks0035 7=true :=
  by kernel_check_true

private theorem checkedSlots0035 : ledger0035.slotChecks ranks0035=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0035.sortedSlot ranks0035 u && ledger0035.coveredSlot ranks0035 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0035,names_0_0035⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0035,names_1_0035⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0035,names_2_0035⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0035,names_3_0035⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0035,names_4_0035⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0035,names_5_0035⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0035,names_6_0035⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0035,names_7_0035⟩)

private theorem pair0_1_0035 : ledger0035.rawTestPair ranks0035 0 1=true :=
  by kernel_check_true

private theorem pair0_2_0035 : ledger0035.rawTestPair ranks0035 0 2=true :=
  by kernel_check_true

private theorem pair0_3_0035 : ledger0035.rawTestPair ranks0035 0 3=true :=
  by kernel_check_true

private theorem pair0_4_0035 : ledger0035.rawTestPair ranks0035 0 4=true :=
  by kernel_check_true

private theorem pair0_5_0035 : ledger0035.rawTestPair ranks0035 0 5=true :=
  by kernel_check_true

private theorem pair0_6_0035 : ledger0035.rawTestPair ranks0035 0 6=true :=
  by kernel_check_true

private theorem pair0_7_0035 : ledger0035.rawTestPair ranks0035 0 7=true :=
  by kernel_check_true

private theorem pairs0_0035 : (List.finRange 8).all (ledger0035.rawTestPair ranks0035 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0035.rawTestPair ranks0035 0)
    (by decide +kernel) pair0_1_0035 pair0_2_0035 pair0_3_0035 pair0_4_0035 pair0_5_0035 pair0_6_0035 pair0_7_0035

private theorem pairs1_0035 : (List.finRange 8).all (ledger0035.rawTestPair ranks0035 1)=true :=
  by kernel_check_true

private theorem pairs2_0035 : (List.finRange 8).all (ledger0035.rawTestPair ranks0035 2)=true :=
  by kernel_check_true

private theorem pairs3_0035 : (List.finRange 8).all (ledger0035.rawTestPair ranks0035 3)=true :=
  by kernel_check_true

private theorem pairs4_0035 : (List.finRange 8).all (ledger0035.rawTestPair ranks0035 4)=true :=
  by kernel_check_true

private theorem pairs5_0035 : (List.finRange 8).all (ledger0035.rawTestPair ranks0035 5)=true :=
  by kernel_check_true

private theorem pairs6_0035 : (List.finRange 8).all (ledger0035.rawTestPair ranks0035 6)=true :=
  by kernel_check_true

private theorem pairs7_0035 : (List.finRange 8).all (ledger0035.rawTestPair ranks0035 7)=true :=
  by kernel_check_true

private theorem tail_0_0035 : ledger0035.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0035 : ledger0035.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0035 : ledger0035.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0035 : ledger0035.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0035 : ledger0035.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0035 : ledger0035.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0035 : ledger0035.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0035 : ledger0035.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0035 : ledger0035.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0035 : ledger0035.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0035 : ledger0035.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0035 : ledger0035.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0035 : ledger0035.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0035 : ledger0035.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0035 : ledger0035.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0035 : ledger0035.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0035 : ledger0035.searchHeader ranks0035=true :=
  ledger0035.header_of_parts ranks0035 checkedSlots0035
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0035.rawTestPair ranks0035 u)) pairs0_0035 pairs1_0035 pairs2_0035 pairs3_0035 pairs4_0035 pairs5_0035 pairs6_0035 pairs7_0035)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0035.tailWindow) tail_0_0035 tail_1_0035 tail_2_0035 tail_3_0035 tail_4_0035 tail_5_0035 tail_6_0035 tail_7_0035 tail_8_0035 tail_9_0035 tail_10_0035 tail_11_0035 tail_12_0035 tail_13_0035 tail_14_0035 tail_15_0035)

private def state0035_0000 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1570762752⟩

private theorem verified0035_0000 : state0035_0000.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0001 : PriceSearch.SearchPosition := ⟨1,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,11)],[0],1518710784⟩

private theorem verified0035_0001 : state0035_0001.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0002 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3)],[0,6],1374265344⟩

private def saved0035_0002 : PriceSearch.Saved ledger0035 ranks0035 :=
  PriceSearch.Saved.insert state0035_0000 verified0035_0000 (
    PriceSearch.Saved.insert state0035_0001 verified0035_0001 (
    PriceSearch.Saved.empty ledger0035 ranks0035))

private theorem verified0035_0002 : state0035_0002.Tested ledger0035 ranks0035 :=
  saved0035_0002.completes state0035_0002 (by decide +kernel)

private def state0035_0003 : PriceSearch.SearchPosition := ⟨2,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,11)],[0,6],1305759744⟩

private theorem verified0035_0003 : state0035_0003.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0004 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1155345408⟩

private def saved0035_0004 : PriceSearch.Saved ledger0035 ranks0035 :=
  PriceSearch.Saved.insert state0035_0002 verified0035_0002 (
    PriceSearch.Saved.insert state0035_0003 verified0035_0003 (
    PriceSearch.Saved.empty ledger0035 ranks0035))

private theorem verified0035_0004 : state0035_0004.Tested ledger0035 ranks0035 :=
  saved0035_0004.completes state0035_0004 (by decide +kernel)

private def state0035_0005 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,11)],[0,6,7],1103253504⟩

private theorem verified0035_0005 : state0035_0005.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0006 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8)],[0,6,7],1101717504⟩

private theorem verified0035_0006 : state0035_0006.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0007 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9)],[0,6,7],1098891264⟩

private theorem verified0035_0007 : state0035_0007.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0008 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10)],[0,6,7],1099874304⟩

private theorem verified0035_0008 : state0035_0008.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0009 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5)],[0,6,7],1096065024⟩

private theorem verified0035_0009 : state0035_0009.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0010 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7)],[0,6,7],1100857344⟩

private theorem verified0035_0010 : state0035_0010.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0011 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2)],[0,6,7],1085251584⟩

private theorem verified0035_0011 : state0035_0011.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0012 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],952786944⟩

private def saved0035_0012 : PriceSearch.Saved ledger0035 ranks0035 :=
  PriceSearch.Saved.insert state0035_0004 verified0035_0004 (
    PriceSearch.Saved.insert state0035_0005 verified0035_0005 (
    PriceSearch.Saved.insert state0035_0006 verified0035_0006 (
    PriceSearch.Saved.insert state0035_0007 verified0035_0007 (
    PriceSearch.Saved.insert state0035_0008 verified0035_0008 (
    PriceSearch.Saved.insert state0035_0009 verified0035_0009 (
    PriceSearch.Saved.insert state0035_0010 verified0035_0010 (
    PriceSearch.Saved.insert state0035_0011 verified0035_0011 (
    PriceSearch.Saved.empty ledger0035 ranks0035))))))))

private theorem verified0035_0012 : state0035_0012.Tested ledger0035 ranks0035 :=
  saved0035_0012.completes state0035_0012 (by decide +kernel)

private def state0035_0013 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,11)],[0,5,6,7],890978304⟩

private theorem verified0035_0013 : state0035_0013.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0014 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,9)],[0,5,6,7],890486784⟩

private theorem verified0035_0014 : state0035_0014.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0015 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],889995264⟩

private theorem verified0035_0015 : state0035_0015.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0016 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10)],[0,5,6,7],886185984⟩

private theorem verified0035_0016 : state0035_0016.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0017 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,6)],[0,5,6,7],886063104⟩

private theorem verified0035_0017 : state0035_0017.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0018 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,7)],[0,5,6,7],884588544⟩

private theorem verified0035_0018 : state0035_0018.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0019 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,2)],[0,5,6,7],886800384⟩

private theorem verified0035_0019 : state0035_0019.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0020 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,4)],[0,5,6,7],882008064⟩

private theorem verified0035_0020 : state0035_0020.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0021 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,0)],[0,5,6,7],876601344⟩

private theorem verified0035_0021 : state0035_0021.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0022 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,5)],[0,5,6,7],879550464⟩

private theorem verified0035_0022 : state0035_0022.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0023 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,2)],[0,4,5,6,7],730564608⟩

private def saved0035_0023 : PriceSearch.Saved ledger0035 ranks0035 :=
  PriceSearch.Saved.insert state0035_0012 verified0035_0012 (
    PriceSearch.Saved.insert state0035_0013 verified0035_0013 (
    PriceSearch.Saved.insert state0035_0014 verified0035_0014 (
    PriceSearch.Saved.insert state0035_0015 verified0035_0015 (
    PriceSearch.Saved.insert state0035_0016 verified0035_0016 (
    PriceSearch.Saved.insert state0035_0017 verified0035_0017 (
    PriceSearch.Saved.insert state0035_0018 verified0035_0018 (
    PriceSearch.Saved.insert state0035_0019 verified0035_0019 (
    PriceSearch.Saved.insert state0035_0020 verified0035_0020 (
    PriceSearch.Saved.insert state0035_0021 verified0035_0021 (
    PriceSearch.Saved.insert state0035_0022 verified0035_0022 (
    PriceSearch.Saved.empty ledger0035 ranks0035)))))))))))

private theorem verified0035_0023 : state0035_0023.Tested ledger0035 ranks0035 :=
  saved0035_0023.completes state0035_0023 (by decide +kernel)

private def state0035_0024 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,11)],[0,4,5,6,7],663548928⟩

private theorem verified0035_0024 : state0035_0024.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0025 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,3)],[0,4,5,6,7],667066368⟩

private theorem verified0035_0025 : state0035_0025.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0026 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,10)],[0,4,5,6,7],661260288⟩

private theorem verified0035_0026 : state0035_0026.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0027 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,5)],[0,4,5,6,7],659939328⟩

private theorem verified0035_0027 : state0035_0027.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0028 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,6)],[0,4,5,6,7],659939328⟩

private theorem verified0035_0028 : state0035_0028.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0029 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,7)],[0,4,5,6,7],659232768⟩

private theorem verified0035_0029 : state0035_0029.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0030 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,9)],[0,4,5,6,7],656744448⟩

private theorem verified0035_0030 : state0035_0030.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0031 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,4)],[0,4,5,6,7],667066368⟩

private theorem verified0035_0031 : state0035_0031.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0032 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,8)],[0,4,5,6,7],654041088⟩

private theorem verified0035_0032 : state0035_0032.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0033 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,0)],[0,4,5,6,7],637390848⟩

private theorem verified0035_0033 : state0035_0033.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0034 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,11,2)],[0,4,5,6,7],617730048⟩

private theorem verified0035_0034 : state0035_0034.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0035 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,8,2)],[0,4,5,6,7],614842368⟩

private theorem verified0035_0035 : state0035_0035.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0036 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,9,2)],[0,4,5,6,7],614043648⟩

private theorem verified0035_0036 : state0035_0036.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0037 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,3,2)],[0,4,5,6,7],613106688⟩

private theorem verified0035_0037 : state0035_0037.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0038 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,3),(5,0,4)],[0,2,4,6,7],660323328⟩

private theorem verified0035_0038 : state0035_0038.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0039 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,11),(4,1,3)],[0,2,5,6,7],662780928⟩

private theorem verified0035_0039 : state0035_0039.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0040 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,2)],[0,4,5,6,7],661260288⟩

private theorem verified0035_0040 : state0035_0040.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0041 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],494333952⟩

private def saved0035_0041 : PriceSearch.Saved ledger0035 ranks0035 :=
  PriceSearch.Saved.insert state0035_0023 verified0035_0023 (
    PriceSearch.Saved.insert state0035_0024 verified0035_0024 (
    PriceSearch.Saved.insert state0035_0025 verified0035_0025 (
    PriceSearch.Saved.insert state0035_0026 verified0035_0026 (
    PriceSearch.Saved.insert state0035_0027 verified0035_0027 (
    PriceSearch.Saved.insert state0035_0028 verified0035_0028 (
    PriceSearch.Saved.insert state0035_0029 verified0035_0029 (
    PriceSearch.Saved.insert state0035_0030 verified0035_0030 (
    PriceSearch.Saved.insert state0035_0031 verified0035_0031 (
    PriceSearch.Saved.insert state0035_0032 verified0035_0032 (
    PriceSearch.Saved.insert state0035_0033 verified0035_0033 (
    PriceSearch.Saved.insert state0035_0034 verified0035_0034 (
    PriceSearch.Saved.insert state0035_0035 verified0035_0035 (
    PriceSearch.Saved.insert state0035_0036 verified0035_0036 (
    PriceSearch.Saved.insert state0035_0037 verified0035_0037 (
    PriceSearch.Saved.empty ledger0035 ranks0035)))))))))))))))

private theorem verified0035_0041 : state0035_0041.Tested ledger0035 ranks0035 :=
  saved0035_0041.completes state0035_0041 (by decide +kernel)

private def state0035_0042 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],438669312⟩

private theorem verified0035_0042 : state0035_0042.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0043 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],438669312⟩

private theorem verified0035_0043 : state0035_0043.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0044 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],434122752⟩

private theorem verified0035_0044 : state0035_0044.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0045 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],430374912⟩

private theorem verified0035_0045 : state0035_0045.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0046 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,0,11)],[0,2,4,5,6,7],442847232⟩

private def saved0035_0046 : PriceSearch.Saved ledger0035 ranks0035 :=
  PriceSearch.Saved.insert state0035_0039 verified0035_0039 (
    PriceSearch.Saved.empty ledger0035 ranks0035)

private theorem verified0035_0046 : state0035_0046.Tested ledger0035 ranks0035 :=
  saved0035_0046.completes state0035_0046 (by decide +kernel)

private def state0035_0047 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],439652352⟩

private theorem verified0035_0047 : state0035_0047.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0048 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],446042112⟩

private theorem verified0035_0048 : state0035_0048.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0049 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,10)],[0,2,4,5,6,7],441987072⟩

private def saved0035_0049 : PriceSearch.Saved ledger0035 ranks0035 :=
  PriceSearch.Saved.insert state0035_0040 verified0035_0040 (
    PriceSearch.Saved.empty ledger0035 ranks0035)

private theorem verified0035_0049 : state0035_0049.Tested ledger0035 ranks0035 :=
  saved0035_0049.completes state0035_0049 (by decide +kernel)

private def state0035_0050 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],432279552⟩

private theorem verified0035_0050 : state0035_0050.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0051 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],446042112⟩

private def saved0035_0051 : PriceSearch.Saved ledger0035 ranks0035 :=
  PriceSearch.Saved.insert state0035_0038 verified0035_0038 (
    PriceSearch.Saved.empty ledger0035 ranks0035)

private theorem verified0035_0051 : state0035_0051.Tested ledger0035 ranks0035 :=
  saved0035_0051.completes state0035_0051 (by decide +kernel)

private def state0035_0052 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,4,2)],[0,2,4,5,6,7],380178432⟩

private theorem verified0035_0052 : state0035_0052.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0053 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,11,2)],[0,2,4,5,6,7],384663552⟩

private theorem verified0035_0053 : state0035_0053.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0054 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,8,2)],[0,2,4,5,6,7],382451712⟩

private theorem verified0035_0054 : state0035_0054.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0055 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,3,2)],[0,2,4,5,6,7],380178432⟩

private theorem verified0035_0055 : state0035_0055.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0056 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,9,2)],[0,2,4,5,6,7],381161472⟩

private theorem verified0035_0056 : state0035_0056.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0057 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,5,2)],[0,2,4,5,6,7],377782272⟩

private theorem verified0035_0057 : state0035_0057.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0058 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,6,2)],[0,2,4,5,6,7],377782272⟩

private theorem verified0035_0058 : state0035_0058.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0059 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,1)],[0,1,2,4,5,6,7],267927552⟩

private def saved0035_0059 : PriceSearch.Saved ledger0035 ranks0035 :=
  PriceSearch.Saved.insert state0035_0041 verified0035_0041 (
    PriceSearch.Saved.insert state0035_0042 verified0035_0042 (
    PriceSearch.Saved.insert state0035_0043 verified0035_0043 (
    PriceSearch.Saved.insert state0035_0044 verified0035_0044 (
    PriceSearch.Saved.insert state0035_0045 verified0035_0045 (
    PriceSearch.Saved.insert state0035_0046 verified0035_0046 (
    PriceSearch.Saved.insert state0035_0047 verified0035_0047 (
    PriceSearch.Saved.insert state0035_0048 verified0035_0048 (
    PriceSearch.Saved.insert state0035_0049 verified0035_0049 (
    PriceSearch.Saved.insert state0035_0050 verified0035_0050 (
    PriceSearch.Saved.insert state0035_0051 verified0035_0051 (
    PriceSearch.Saved.insert state0035_0052 verified0035_0052 (
    PriceSearch.Saved.insert state0035_0053 verified0035_0053 (
    PriceSearch.Saved.insert state0035_0054 verified0035_0054 (
    PriceSearch.Saved.insert state0035_0055 verified0035_0055 (
    PriceSearch.Saved.insert state0035_0056 verified0035_0056 (
    PriceSearch.Saved.insert state0035_0057 verified0035_0057 (
    PriceSearch.Saved.insert state0035_0058 verified0035_0058 (
    PriceSearch.Saved.empty ledger0035 ranks0035))))))))))))))))))

private theorem verified0035_0059 : state0035_0059.Tested ledger0035 ranks0035 :=
  saved0035_0059.completes state0035_0059 (by decide +kernel)

private def state0035_0060 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,11)],[0,1,2,4,5,6,7],200220672⟩

private theorem verified0035_0060 : state0035_0060.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0061 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,2)],[0,1,2,4,5,6,7],206303232⟩

private theorem verified0035_0061 : state0035_0061.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0062 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,4)],[0,1,2,4,5,6,7],207962112⟩

private theorem verified0035_0062 : state0035_0062.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0063 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,9)],[0,1,2,4,5,6,7],204521472⟩

private theorem verified0035_0063 : state0035_0063.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0064 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,8)],[0,1,2,4,5,6,7],200466432⟩

private theorem verified0035_0064 : state0035_0064.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0065 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],197087232⟩

private theorem verified0035_0065 : state0035_0065.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0066 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,6)],[0,1,2,4,5,6,7],196902912⟩

private theorem verified0035_0066 : state0035_0066.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0067 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,5)],[0,1,2,4,5,6,7],196902912⟩

private theorem verified0035_0067 : state0035_0067.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0068 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,3)],[0,1,2,4,5,6,7],207962112⟩

private theorem verified0035_0068 : state0035_0068.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0069 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,7)],[0,1,2,4,5,6,7],185966592⟩

private theorem verified0035_0069 : state0035_0069.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0070 : PriceSearch.SearchPosition := ⟨7,11,[(3,3,1)],[0,1,2,4,5,6,7],154632192⟩

private theorem verified0035_0070 : state0035_0070.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0071 : PriceSearch.SearchPosition := ⟨7,11,[(3,8,1)],[0,1,2,4,5,6,7],149778432⟩

private theorem verified0035_0071 : state0035_0071.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0072 : PriceSearch.SearchPosition := ⟨7,12,[(3,11,1)],[0,1,2,4,5,6,7],155860992⟩

private theorem verified0035_0072 : state0035_0072.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0073 : PriceSearch.SearchPosition := ⟨7,11,[(3,5,1)],[0,1,2,4,5,6,7],144125952⟩

private theorem verified0035_0073 : state0035_0073.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0074 : PriceSearch.SearchPosition := ⟨7,11,[(3,6,1)],[0,1,2,4,5,6,7],144125952⟩

private theorem verified0035_0074 : state0035_0074.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0075 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,1)],[0,1,2,4,5,6,7],152727552⟩

private theorem verified0035_0075 : state0035_0075.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0076 : PriceSearch.SearchPosition := ⟨7,11,[(3,9,1)],[0,1,2,4,5,6,7],151068672⟩

private theorem verified0035_0076 : state0035_0076.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0077 : PriceSearch.SearchPosition := ⟨7,11,[(3,2,1)],[0,1,2,4,5,6,7],153833472⟩

private theorem verified0035_0077 : state0035_0077.Tested ledger0035 ranks0035 :=
  by decide +kernel

private def state0035_0078 : PriceSearch.SearchPosition := ledger0035.rootPosition

private def saved0035_0078 : PriceSearch.Saved ledger0035 ranks0035 :=
  PriceSearch.Saved.insert state0035_0059 verified0035_0059 (
    PriceSearch.Saved.insert state0035_0060 verified0035_0060 (
    PriceSearch.Saved.insert state0035_0061 verified0035_0061 (
    PriceSearch.Saved.insert state0035_0062 verified0035_0062 (
    PriceSearch.Saved.insert state0035_0063 verified0035_0063 (
    PriceSearch.Saved.insert state0035_0064 verified0035_0064 (
    PriceSearch.Saved.insert state0035_0065 verified0035_0065 (
    PriceSearch.Saved.insert state0035_0066 verified0035_0066 (
    PriceSearch.Saved.insert state0035_0067 verified0035_0067 (
    PriceSearch.Saved.insert state0035_0068 verified0035_0068 (
    PriceSearch.Saved.insert state0035_0069 verified0035_0069 (
    PriceSearch.Saved.insert state0035_0070 verified0035_0070 (
    PriceSearch.Saved.insert state0035_0071 verified0035_0071 (
    PriceSearch.Saved.insert state0035_0072 verified0035_0072 (
    PriceSearch.Saved.insert state0035_0073 verified0035_0073 (
    PriceSearch.Saved.insert state0035_0074 verified0035_0074 (
    PriceSearch.Saved.insert state0035_0075 verified0035_0075 (
    PriceSearch.Saved.insert state0035_0076 verified0035_0076 (
    PriceSearch.Saved.insert state0035_0077 verified0035_0077 (
    PriceSearch.Saved.empty ledger0035 ranks0035)))))))))))))))))))

private theorem verified0035_0078 : state0035_0078.Tested ledger0035 ranks0035 :=
  saved0035_0078.completes state0035_0078 (by decide +kernel)

theorem covered0035 : ledger0035.Certificate :=
  ledger0035.certificate_search ranks0035 checkedHeader0035 verified0035_0078

end Levine.BookPair.Verified.Endpoints
