import Levine.BookPairPriceArithmetic.Part082
import Levine.BookPairPriceData.Part072
import Levine.BookPairPriceData.Part082
import Levine.BookPairPriceProgramSound
import Levine.BookPairPriceRankData.Part072
import Levine.BookPairPriceRankData.Part082
import Levine.BookPairPriceSlotChecks
import Levine.BookPairProgress.Lists
import Levine.Quotient.CensusBoolean

namespace Levine.BookPair.Verified.EndpointGroup3
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8274 : ledger8274.sortedSlot ranks8274 0=true :=
  by kernel_check_true

private theorem ordered_1_8274 : ledger8274.sortedSlot ranks8274 1=true :=
  by kernel_check_true

private theorem ordered_2_8274 : ledger8274.sortedSlot ranks8274 2=true :=
  by kernel_check_true

private theorem ordered_3_8274 : ledger8274.sortedSlot ranks8274 3=true :=
  by kernel_check_true

private theorem ordered_4_8274 : ledger8274.sortedSlot ranks8274 4=true :=
  by kernel_check_true

private theorem ordered_5_8274 : ledger8274.sortedSlot ranks8274 5=true :=
  by kernel_check_true

private theorem ordered_6_8274 : ledger8274.sortedSlot ranks8274 6=true :=
  by kernel_check_true

private theorem ordered_7_8274 : ledger8274.sortedSlot ranks8274 7=true :=
  by kernel_check_true

private theorem names_0_8274 : ledger8274.coveredSlot ranks8274 0=true :=
  by kernel_check_true

private theorem names_1_8274 : ledger8274.coveredSlot ranks8274 1=true :=
  by kernel_check_true

private theorem names_2_8274 : ledger8274.coveredSlot ranks8274 2=true :=
  by kernel_check_true

private theorem names_3_8274 : ledger8274.coveredSlot ranks8274 3=true :=
  by kernel_check_true

private theorem names_4_8274 : ledger8274.coveredSlot ranks8274 4=true :=
  by kernel_check_true

private theorem names_5_8274 : ledger8274.coveredSlot ranks8274 5=true :=
  by kernel_check_true

private theorem names_6_8274 : ledger8274.coveredSlot ranks8274 6=true :=
  by kernel_check_true

private theorem names_7_8274 : ledger8274.coveredSlot ranks8274 7=true :=
  by kernel_check_true

private theorem checkedSlots8274 : ledger8274.slotChecks ranks8274=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8274.sortedSlot ranks8274 u && ledger8274.coveredSlot ranks8274 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8274,names_0_8274⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8274,names_1_8274⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8274,names_2_8274⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8274,names_3_8274⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8274,names_4_8274⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8274,names_5_8274⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8274,names_6_8274⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8274,names_7_8274⟩)

private theorem pair0_1_8274 : ledger8274.rawTestPair ranks8274 0 1=true :=
  by kernel_check_true

private theorem pair0_2_8274 : ledger8274.rawTestPair ranks8274 0 2=true :=
  by kernel_check_true

private theorem pair0_4_8274 : ledger8274.rawTestPair ranks8274 0 4=true :=
  by kernel_check_true

private theorem pair0_5_8274 : ledger8274.rawTestPair ranks8274 0 5=true :=
  by kernel_check_true

private theorem pair0_6_8274 : ledger8274.rawTestPair ranks8274 0 6=true :=
  by kernel_check_true

private theorem pair0_7_8274 : ledger8274.rawTestPair ranks8274 0 7=true :=
  by kernel_check_true

private theorem pairs0_8274 : (List.finRange 8).all (ledger8274.rawTestPair ranks8274 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8274.rawTestPair ranks8274 0)
    (by decide +kernel) pair0_1_8274 pair0_2_8274 (by decide +kernel) pair0_4_8274 pair0_5_8274 pair0_6_8274 pair0_7_8274

private theorem pairs1_8274 : (List.finRange 8).all (ledger8274.rawTestPair ranks8274 1)=true :=
  by kernel_check_true

private theorem pairs2_8274 : (List.finRange 8).all (ledger8274.rawTestPair ranks8274 2)=true :=
  by kernel_check_true

private theorem pairs3_8274 : (List.finRange 8).all (ledger8274.rawTestPair ranks8274 3)=true :=
  by kernel_check_true

private theorem pairs4_8274 : (List.finRange 8).all (ledger8274.rawTestPair ranks8274 4)=true :=
  by kernel_check_true

private theorem pairs5_8274 : (List.finRange 8).all (ledger8274.rawTestPair ranks8274 5)=true :=
  by kernel_check_true

private theorem pairs6_8274 : (List.finRange 8).all (ledger8274.rawTestPair ranks8274 6)=true :=
  by kernel_check_true

private theorem pairs7_8274 : (List.finRange 8).all (ledger8274.rawTestPair ranks8274 7)=true :=
  by kernel_check_true

private theorem tail_0_8274 : ledger8274.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8274 : ledger8274.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8274 : ledger8274.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8274 : ledger8274.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8274 : ledger8274.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8274 : ledger8274.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8274 : ledger8274.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8274 : ledger8274.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8274 : ledger8274.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8274 : ledger8274.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8274 : ledger8274.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8274 : ledger8274.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8274 : ledger8274.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8274 : ledger8274.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8274 : ledger8274.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8274 : ledger8274.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8274 : ledger8274.searchHeader ranks8274=true :=
  ledger8274.header_of_parts ranks8274 checkedSlots8274
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8274.rawTestPair ranks8274 u)) pairs0_8274 pairs1_8274 pairs2_8274 pairs3_8274 pairs4_8274 pairs5_8274 pairs6_8274 pairs7_8274)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8274.tailWindow) tail_0_8274 tail_1_8274 tail_2_8274 tail_3_8274 tail_4_8274 tail_5_8274 tail_6_8274 tail_7_8274 tail_8_8274 tail_9_8274 tail_10_8274 tail_11_8274 tail_12_8274 tail_13_8274 tail_14_8274 tail_15_8274)

private def state8274_0000 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(2,1,2)],[0,1,4,5,6,7],484319232⟩

private theorem verified8274_0000 : state8274_0000.Tested ledger8274 ranks8274 :=
  by decide +kernel

private def state8274_0001 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,2)],[0,1,2,4,5,6,7],243965952⟩

private def saved8274_0001 : PriceSearch.Saved ledger8274 ranks8274 :=
  PriceSearch.Saved.insert state8274_0000 verified8274_0000 (
    PriceSearch.Saved.empty ledger8274 ranks8274)

private theorem verified8274_0001 : state8274_0001.Tested ledger8274 ranks8274 :=
  saved8274_0001.completes state8274_0001 (by decide +kernel)

private def state8274_0002 : PriceSearch.SearchPosition := ledger8274.rootPosition

private def saved8274_0002 : PriceSearch.Saved ledger8274 ranks8274 :=
  PriceSearch.Saved.insert state8274_0001 verified8274_0001 (
    PriceSearch.Saved.empty ledger8274 ranks8274)

private theorem verified8274_0002 : state8274_0002.Tested ledger8274 ranks8274 :=
  saved8274_0002.completes state8274_0002 (by decide +kernel)

private theorem covered8274 : ledger8274.Certificate :=
  ledger8274.certificate_search ranks8274 checkedHeader8274 verified8274_0002

private theorem ordered_0_8264 : ledger8264.sortedSlot ranks8264 0=true :=
  by kernel_check_true

private theorem ordered_1_8264 : ledger8264.sortedSlot ranks8264 1=true :=
  by kernel_check_true

private theorem ordered_2_8264 : ledger8264.sortedSlot ranks8264 2=true :=
  by kernel_check_true

private theorem ordered_3_8264 : ledger8264.sortedSlot ranks8264 3=true :=
  by kernel_check_true

private theorem ordered_4_8264 : ledger8264.sortedSlot ranks8264 4=true :=
  by kernel_check_true

private theorem ordered_5_8264 : ledger8264.sortedSlot ranks8264 5=true :=
  by kernel_check_true

private theorem ordered_6_8264 : ledger8264.sortedSlot ranks8264 6=true :=
  by kernel_check_true

private theorem ordered_7_8264 : ledger8264.sortedSlot ranks8264 7=true :=
  by kernel_check_true

private theorem names_0_8264 : ledger8264.coveredSlot ranks8264 0=true :=
  by kernel_check_true

private theorem names_1_8264 : ledger8264.coveredSlot ranks8264 1=true :=
  by kernel_check_true

private theorem names_2_8264 : ledger8264.coveredSlot ranks8264 2=true :=
  by kernel_check_true

private theorem names_3_8264 : ledger8264.coveredSlot ranks8264 3=true :=
  by kernel_check_true

private theorem names_4_8264 : ledger8264.coveredSlot ranks8264 4=true :=
  by kernel_check_true

private theorem names_5_8264 : ledger8264.coveredSlot ranks8264 5=true :=
  by kernel_check_true

private theorem names_6_8264 : ledger8264.coveredSlot ranks8264 6=true :=
  by kernel_check_true

private theorem names_7_8264 : ledger8264.coveredSlot ranks8264 7=true :=
  by kernel_check_true

private theorem checkedSlots8264 : ledger8264.slotChecks ranks8264=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8264.sortedSlot ranks8264 u && ledger8264.coveredSlot ranks8264 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8264,names_0_8264⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8264,names_1_8264⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8264,names_2_8264⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8264,names_3_8264⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8264,names_4_8264⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8264,names_5_8264⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8264,names_6_8264⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8264,names_7_8264⟩)

private theorem pair0_1_8264 : ledger8264.rawTestPair ranks8264 0 1=true :=
  by kernel_check_true

private theorem pair0_2_8264 : ledger8264.rawTestPair ranks8264 0 2=true :=
  by kernel_check_true

private theorem pair0_3_8264 : ledger8264.rawTestPair ranks8264 0 3=true :=
  by kernel_check_true

private theorem pair0_4_8264 : ledger8264.rawTestPair ranks8264 0 4=true :=
  by kernel_check_true

private theorem pair0_5_8264 : ledger8264.rawTestPair ranks8264 0 5=true :=
  by kernel_check_true

private theorem pair0_6_8264 : ledger8264.rawTestPair ranks8264 0 6=true :=
  by kernel_check_true

private theorem pair0_7_8264 : ledger8264.rawTestPair ranks8264 0 7=true :=
  by kernel_check_true

private theorem pairs0_8264 : (List.finRange 8).all (ledger8264.rawTestPair ranks8264 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8264.rawTestPair ranks8264 0)
    (by decide +kernel) pair0_1_8264 pair0_2_8264 pair0_3_8264 pair0_4_8264 pair0_5_8264 pair0_6_8264 pair0_7_8264

private theorem pairs1_8264 : (List.finRange 8).all (ledger8264.rawTestPair ranks8264 1)=true :=
  by kernel_check_true

private theorem pairs2_8264 : (List.finRange 8).all (ledger8264.rawTestPair ranks8264 2)=true :=
  by kernel_check_true

private theorem pairs3_8264 : (List.finRange 8).all (ledger8264.rawTestPair ranks8264 3)=true :=
  by kernel_check_true

private theorem pairs4_8264 : (List.finRange 8).all (ledger8264.rawTestPair ranks8264 4)=true :=
  by kernel_check_true

private theorem pairs5_8264 : (List.finRange 8).all (ledger8264.rawTestPair ranks8264 5)=true :=
  by kernel_check_true

private theorem pairs6_8264 : (List.finRange 8).all (ledger8264.rawTestPair ranks8264 6)=true :=
  by kernel_check_true

private theorem pairs7_8264 : (List.finRange 8).all (ledger8264.rawTestPair ranks8264 7)=true :=
  by kernel_check_true

private theorem tail_0_8264 : ledger8264.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8264 : ledger8264.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8264 : ledger8264.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8264 : ledger8264.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8264 : ledger8264.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8264 : ledger8264.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8264 : ledger8264.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8264 : ledger8264.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8264 : ledger8264.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8264 : ledger8264.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8264 : ledger8264.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8264 : ledger8264.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8264 : ledger8264.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8264 : ledger8264.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8264 : ledger8264.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8264 : ledger8264.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8264 : ledger8264.searchHeader ranks8264=true :=
  ledger8264.header_of_parts ranks8264 checkedSlots8264
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8264.rawTestPair ranks8264 u)) pairs0_8264 pairs1_8264 pairs2_8264 pairs3_8264 pairs4_8264 pairs5_8264 pairs6_8264 pairs7_8264)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8264.tailWindow) tail_0_8264 tail_1_8264 tail_2_8264 tail_3_8264 tail_4_8264 tail_5_8264 tail_6_8264 tail_7_8264 tail_8_8264 tail_9_8264 tail_10_8264 tail_11_8264 tail_12_8264 tail_13_8264 tail_14_8264 tail_15_8264)

private def state8264_0000 : PriceSearch.SearchPosition := ⟨5,11,[(4,1,5),(2,1,3),(1,0,4)],[0,3,5,6,7],671576064⟩

private theorem verified8264_0000 : state8264_0000.Tested ledger8264 ranks8264 :=
  by decide +kernel

private def state8264_0001 : PriceSearch.SearchPosition := ⟨6,11,[(4,1,5),(2,1,3)],[0,1,3,5,6,7],443756544⟩

private def saved8264_0001 : PriceSearch.Saved ledger8264 ranks8264 :=
  PriceSearch.Saved.insert state8264_0000 verified8264_0000 (
    PriceSearch.Saved.empty ledger8264 ranks8264)

private theorem verified8264_0001 : state8264_0001.Tested ledger8264 ranks8264 :=
  saved8264_0001.completes state8264_0001 (by decide +kernel)

private def state8264_0002 : PriceSearch.SearchPosition := ⟨6,12,[(4,1,5),(2,1,11)],[0,1,3,5,6,7],395065344⟩

private theorem verified8264_0002 : state8264_0002.Tested ledger8264 ranks8264 :=
  by decide +kernel

private def state8264_0003 : PriceSearch.SearchPosition := ⟨6,11,[(4,1,5),(2,1,6)],[0,1,3,5,6,7],390733824⟩

private theorem verified8264_0003 : state8264_0003.Tested ledger8264 ranks8264 :=
  by decide +kernel

private def state8264_0004 : PriceSearch.SearchPosition := ⟨7,11,[(4,1,10)],[0,1,2,3,5,6,7],224538624⟩

private theorem verified8264_0004 : state8264_0004.Tested ledger8264 ranks8264 :=
  by decide +kernel

private def state8264_0005 : PriceSearch.SearchPosition := ⟨7,11,[(4,1,5)],[0,1,2,3,5,6,7],242393088⟩

private def saved8264_0005 : PriceSearch.Saved ledger8264 ranks8264 :=
  PriceSearch.Saved.insert state8264_0001 verified8264_0001 (
    PriceSearch.Saved.insert state8264_0002 verified8264_0002 (
    PriceSearch.Saved.insert state8264_0003 verified8264_0003 (
    PriceSearch.Saved.empty ledger8264 ranks8264)))

private theorem verified8264_0005 : state8264_0005.Tested ledger8264 ranks8264 :=
  saved8264_0005.completes state8264_0005 (by decide +kernel)

private def state8264_0006 : PriceSearch.SearchPosition := ⟨7,12,[(4,1,11)],[0,1,2,3,5,6,7],203126784⟩

private theorem verified8264_0006 : state8264_0006.Tested ledger8264 ranks8264 :=
  by decide +kernel

private def state8264_0007 : PriceSearch.SearchPosition := ⟨7,11,[(4,1,4)],[0,1,2,3,5,6,7],198242304⟩

private theorem verified8264_0007 : state8264_0007.Tested ledger8264 ranks8264 :=
  by decide +kernel

private def state8264_0008 : PriceSearch.SearchPosition := ⟨7,11,[(4,1,6)],[0,1,2,3,5,6,7],198242304⟩

private theorem verified8264_0008 : state8264_0008.Tested ledger8264 ranks8264 :=
  by decide +kernel

private def state8264_0009 : PriceSearch.SearchPosition := ledger8264.rootPosition

private def saved8264_0009 : PriceSearch.Saved ledger8264 ranks8264 :=
  PriceSearch.Saved.insert state8264_0004 verified8264_0004 (
    PriceSearch.Saved.insert state8264_0005 verified8264_0005 (
    PriceSearch.Saved.insert state8264_0006 verified8264_0006 (
    PriceSearch.Saved.insert state8264_0007 verified8264_0007 (
    PriceSearch.Saved.insert state8264_0008 verified8264_0008 (
    PriceSearch.Saved.empty ledger8264 ranks8264)))))

private theorem verified8264_0009 : state8264_0009.Tested ledger8264 ranks8264 :=
  saved8264_0009.completes state8264_0009 (by decide +kernel)

private theorem covered8264 : ledger8264.Certificate :=
  ledger8264.certificate_search ranks8264 checkedHeader8264 verified8264_0009

def rows : List (Fin 8371) := [8274,8264]

theorem prices : AllPriced rows :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate ledger8274 (catalogue 8274) (by decide +kernel) covered8274 PriceArithmetic.numeric8274,
    PriceSearch.PriceLedger.priced_of_certificate ledger8264 (catalogue 8264) (by decide +kernel) covered8264 PriceArithmetic.numeric8264,
    True.intro⟩

end Levine.BookPair.Verified.EndpointGroup3
