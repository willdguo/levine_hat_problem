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

private theorem ordered_0_0026 : ledger0026.sortedSlot ranks0026 0=true :=
  by kernel_check_true

private theorem ordered_1_0026 : ledger0026.sortedSlot ranks0026 1=true :=
  by kernel_check_true

private theorem ordered_2_0026 : ledger0026.sortedSlot ranks0026 2=true :=
  by kernel_check_true

private theorem ordered_3_0026 : ledger0026.sortedSlot ranks0026 3=true :=
  by kernel_check_true

private theorem ordered_4_0026 : ledger0026.sortedSlot ranks0026 4=true :=
  by kernel_check_true

private theorem ordered_5_0026 : ledger0026.sortedSlot ranks0026 5=true :=
  by kernel_check_true

private theorem ordered_6_0026 : ledger0026.sortedSlot ranks0026 6=true :=
  by kernel_check_true

private theorem ordered_7_0026 : ledger0026.sortedSlot ranks0026 7=true :=
  by kernel_check_true

private theorem names_0_0026 : ledger0026.coveredSlot ranks0026 0=true :=
  by kernel_check_true

private theorem names_1_0026 : ledger0026.coveredSlot ranks0026 1=true :=
  by kernel_check_true

private theorem names_2_0026 : ledger0026.coveredSlot ranks0026 2=true :=
  by kernel_check_true

private theorem names_3_0026 : ledger0026.coveredSlot ranks0026 3=true :=
  by kernel_check_true

private theorem names_4_0026 : ledger0026.coveredSlot ranks0026 4=true :=
  by kernel_check_true

private theorem names_5_0026 : ledger0026.coveredSlot ranks0026 5=true :=
  by kernel_check_true

private theorem names_6_0026 : ledger0026.coveredSlot ranks0026 6=true :=
  by kernel_check_true

private theorem names_7_0026 : ledger0026.coveredSlot ranks0026 7=true :=
  by kernel_check_true

private theorem checkedSlots0026 : ledger0026.slotChecks ranks0026=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0026.sortedSlot ranks0026 u && ledger0026.coveredSlot ranks0026 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0026,names_0_0026⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0026,names_1_0026⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0026,names_2_0026⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0026,names_3_0026⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0026,names_4_0026⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0026,names_5_0026⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0026,names_6_0026⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0026,names_7_0026⟩)

private theorem pair0_2_0026 : ledger0026.rawTestPair ranks0026 0 2=true :=
  by kernel_check_true

private theorem pairs0_0026 : (List.finRange 8).all (ledger0026.rawTestPair ranks0026 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0026.rawTestPair ranks0026 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0026 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0026 : (List.finRange 8).all (ledger0026.rawTestPair ranks0026 1)=true :=
  by kernel_check_true

private theorem pairs2_0026 : (List.finRange 8).all (ledger0026.rawTestPair ranks0026 2)=true :=
  by kernel_check_true

private theorem pairs3_0026 : (List.finRange 8).all (ledger0026.rawTestPair ranks0026 3)=true :=
  by kernel_check_true

private theorem pairs4_0026 : (List.finRange 8).all (ledger0026.rawTestPair ranks0026 4)=true :=
  by kernel_check_true

private theorem pairs5_0026 : (List.finRange 8).all (ledger0026.rawTestPair ranks0026 5)=true :=
  by kernel_check_true

private theorem pairs6_0026 : (List.finRange 8).all (ledger0026.rawTestPair ranks0026 6)=true :=
  by kernel_check_true

private theorem pairs7_0026 : (List.finRange 8).all (ledger0026.rawTestPair ranks0026 7)=true :=
  by kernel_check_true

private theorem tail_0_0026 : ledger0026.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0026 : ledger0026.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0026 : ledger0026.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0026 : ledger0026.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0026 : ledger0026.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0026 : ledger0026.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0026 : ledger0026.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0026 : ledger0026.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0026 : ledger0026.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0026 : ledger0026.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0026 : ledger0026.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0026 : ledger0026.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0026 : ledger0026.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0026 : ledger0026.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0026 : ledger0026.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0026 : ledger0026.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0026 : ledger0026.searchHeader ranks0026=true :=
  ledger0026.header_of_parts ranks0026 checkedSlots0026
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0026.rawTestPair ranks0026 u)) pairs0_0026 pairs1_0026 pairs2_0026 pairs3_0026 pairs4_0026 pairs5_0026 pairs6_0026 pairs7_0026)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0026.tailWindow) tail_0_0026 tail_1_0026 tail_2_0026 tail_3_0026 tail_4_0026 tail_5_0026 tail_6_0026 tail_7_0026 tail_8_0026 tail_9_0026 tail_10_0026 tail_11_0026 tail_12_0026 tail_13_0026 tail_14_0026 tail_15_0026)

private def state0026_0000 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(3,0,2)],[0,2,4,5,6,7],454754304⟩

private theorem verified0026_0000 : state0026_0000.Tested ledger0026 ranks0026 :=
  by decide +kernel

private def state0026_0001 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,1)],[0,2,3,4,5,6,7],233275392⟩

private def saved0026_0001 : PriceSearch.Saved ledger0026 ranks0026 :=
  PriceSearch.Saved.insert state0026_0000 verified0026_0000 (
    PriceSearch.Saved.empty ledger0026 ranks0026)

private theorem verified0026_0001 : state0026_0001.Tested ledger0026 ranks0026 :=
  saved0026_0001.completes state0026_0001 (by decide +kernel)

private def state0026_0002 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,6)],[0,2,3,4,5,6,7],199852032⟩

private theorem verified0026_0002 : state0026_0002.Tested ledger0026 ranks0026 :=
  by decide +kernel

private def state0026_0003 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,2)],[0,2,3,4,5,6,7],221478912⟩

private theorem verified0026_0003 : state0026_0003.Tested ledger0026 ranks0026 :=
  by decide +kernel

private def state0026_0004 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,9)],[0,2,3,4,5,6,7],197885952⟩

private theorem verified0026_0004 : state0026_0004.Tested ledger0026 ranks0026 :=
  by decide +kernel

private def state0026_0005 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,10)],[0,2,3,4,5,6,7],197885952⟩

private theorem verified0026_0005 : state0026_0005.Tested ledger0026 ranks0026 :=
  by decide +kernel

private def state0026_0006 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,7)],[0,2,3,4,5,6,7],198377472⟩

private theorem verified0026_0006 : state0026_0006.Tested ledger0026 ranks0026 :=
  by decide +kernel

private def state0026_0007 : PriceSearch.SearchPosition := ledger0026.rootPosition

private def saved0026_0007 : PriceSearch.Saved ledger0026 ranks0026 :=
  PriceSearch.Saved.insert state0026_0001 verified0026_0001 (
    PriceSearch.Saved.insert state0026_0002 verified0026_0002 (
    PriceSearch.Saved.insert state0026_0003 verified0026_0003 (
    PriceSearch.Saved.insert state0026_0004 verified0026_0004 (
    PriceSearch.Saved.insert state0026_0005 verified0026_0005 (
    PriceSearch.Saved.insert state0026_0006 verified0026_0006 (
    PriceSearch.Saved.empty ledger0026 ranks0026))))))

private theorem verified0026_0007 : state0026_0007.Tested ledger0026 ranks0026 :=
  saved0026_0007.completes state0026_0007 (by decide +kernel)

theorem covered0026 : ledger0026.Certificate :=
  ledger0026.certificate_search ranks0026 checkedHeader0026 verified0026_0007

end Levine.BookPair.Verified.Endpoints
