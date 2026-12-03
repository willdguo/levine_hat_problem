import Levine.BookPairPriceCheckParts.GroupedRow8226_03
import Levine.BookPairPriceData.Part073
import Levine.BookPairPriceData.Part083
import Levine.BookPairPriceRankData.Part073
import Levine.BookPairPriceRankData.Part083
import Levine.BookPairPriceSlotChecks
import Levine.BookPairRankedHeaders
import Levine.Quotient.CensusBoolean


namespace Levine.BookPair.Verified.Endpoints
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8226 : ledger8226.sortedSlot ranks8226 0=true :=
  by kernel_check_true

private theorem ordered_1_8226 : ledger8226.sortedSlot ranks8226 1=true :=
  by kernel_check_true

private theorem ordered_2_8226 : ledger8226.sortedSlot ranks8226 2=true :=
  by kernel_check_true

private theorem ordered_3_8226 : ledger8226.sortedSlot ranks8226 3=true :=
  by kernel_check_true

private theorem ordered_4_8226 : ledger8226.sortedSlot ranks8226 4=true :=
  by kernel_check_true

private theorem ordered_5_8226 : ledger8226.sortedSlot ranks8226 5=true :=
  by kernel_check_true

private theorem ordered_6_8226 : ledger8226.sortedSlot ranks8226 6=true :=
  by kernel_check_true

private theorem ordered_7_8226 : ledger8226.sortedSlot ranks8226 7=true :=
  by kernel_check_true

private theorem names_0_8226 : ledger8226.coveredSlot ranks8226 0=true :=
  by kernel_check_true

private theorem names_1_8226 : ledger8226.coveredSlot ranks8226 1=true :=
  by kernel_check_true

private theorem names_2_8226 : ledger8226.coveredSlot ranks8226 2=true :=
  by kernel_check_true

private theorem names_3_8226 : ledger8226.coveredSlot ranks8226 3=true :=
  by kernel_check_true

private theorem names_4_8226 : ledger8226.coveredSlot ranks8226 4=true :=
  by kernel_check_true

private theorem names_5_8226 : ledger8226.coveredSlot ranks8226 5=true :=
  by kernel_check_true

private theorem names_6_8226 : ledger8226.coveredSlot ranks8226 6=true :=
  by kernel_check_true

private theorem names_7_8226 : ledger8226.coveredSlot ranks8226 7=true :=
  by kernel_check_true

private theorem checkedSlots8226 : ledger8226.slotChecks ranks8226=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8226.sortedSlot ranks8226 u && ledger8226.coveredSlot ranks8226 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8226,names_0_8226⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8226,names_1_8226⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8226,names_2_8226⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8226,names_3_8226⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8226,names_4_8226⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8226,names_5_8226⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8226,names_6_8226⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8226,names_7_8226⟩)

private theorem pair0_1_8226 : ledger8226.rawTestPair ranks8226 0 1=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8226 ranks8226 PriceChecks.Subtrees.rack8226_ok 0 1 (by kernel_check_true)

private theorem pair0_2_8226 : ledger8226.rawTestPair ranks8226 0 2=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8226 ranks8226 PriceChecks.Subtrees.rack8226_ok 0 2 (by kernel_check_true)

private theorem pair0_3_8226 : ledger8226.rawTestPair ranks8226 0 3=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8226 ranks8226 PriceChecks.Subtrees.rack8226_ok 0 3 (by kernel_check_true)

private theorem pair0_4_8226 : ledger8226.rawTestPair ranks8226 0 4=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8226 ranks8226 PriceChecks.Subtrees.rack8226_ok 0 4 (by kernel_check_true)

private theorem pair0_5_8226 : ledger8226.rawTestPair ranks8226 0 5=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8226 ranks8226 PriceChecks.Subtrees.rack8226_ok 0 5 (by kernel_check_true)

private theorem pair0_6_8226 : ledger8226.rawTestPair ranks8226 0 6=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8226 ranks8226 PriceChecks.Subtrees.rack8226_ok 0 6 (by kernel_check_true)

private theorem pair0_7_8226 : ledger8226.rawTestPair ranks8226 0 7=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8226 ranks8226 PriceChecks.Subtrees.rack8226_ok 0 7 (by kernel_check_true)

private theorem pairs0_8226 : (List.finRange 8).all (ledger8226.rawTestPair ranks8226 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8226.rawTestPair ranks8226 0)
    (by decide +kernel) pair0_1_8226 pair0_2_8226 pair0_3_8226 pair0_4_8226 pair0_5_8226 pair0_6_8226 pair0_7_8226

private theorem pairs1_8226 : (List.finRange 8).all (ledger8226.rawTestPair ranks8226 1)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8226 ranks8226 PriceChecks.Subtrees.rack8226_ok 1 (by kernel_check_true)

private theorem pairs2_8226 : (List.finRange 8).all (ledger8226.rawTestPair ranks8226 2)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8226 ranks8226 PriceChecks.Subtrees.rack8226_ok 2 (by kernel_check_true)

private theorem pairs3_8226 : (List.finRange 8).all (ledger8226.rawTestPair ranks8226 3)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8226 ranks8226 PriceChecks.Subtrees.rack8226_ok 3 (by kernel_check_true)

private theorem pairs4_8226 : (List.finRange 8).all (ledger8226.rawTestPair ranks8226 4)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8226 ranks8226 PriceChecks.Subtrees.rack8226_ok 4 (by kernel_check_true)

private theorem pairs5_8226 : (List.finRange 8).all (ledger8226.rawTestPair ranks8226 5)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8226 ranks8226 PriceChecks.Subtrees.rack8226_ok 5 (by kernel_check_true)

private theorem pairs6_8226 : (List.finRange 8).all (ledger8226.rawTestPair ranks8226 6)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8226 ranks8226 PriceChecks.Subtrees.rack8226_ok 6 (by kernel_check_true)

private theorem pairs7_8226 : (List.finRange 8).all (ledger8226.rawTestPair ranks8226 7)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8226 ranks8226 PriceChecks.Subtrees.rack8226_ok 7 (by kernel_check_true)

private theorem tail_0_8226 : ledger8226.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8226 : ledger8226.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8226 : ledger8226.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8226 : ledger8226.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8226 : ledger8226.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8226 : ledger8226.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8226 : ledger8226.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8226 : ledger8226.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8226 : ledger8226.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8226 : ledger8226.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8226 : ledger8226.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8226 : ledger8226.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8226 : ledger8226.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8226 : ledger8226.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8226 : ledger8226.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8226 : ledger8226.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8226 : ledger8226.searchHeader ranks8226=true :=
  ledger8226.header_of_parts ranks8226 checkedSlots8226
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8226.rawTestPair ranks8226 u)) pairs0_8226 pairs1_8226 pairs2_8226 pairs3_8226 pairs4_8226 pairs5_8226 pairs6_8226 pairs7_8226)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8226.tailWindow) tail_0_8226 tail_1_8226 tail_2_8226 tail_3_8226 tail_4_8226 tail_5_8226 tail_6_8226 tail_7_8226 tail_8_8226 tail_9_8226 tail_10_8226 tail_11_8226 tail_12_8226 tail_13_8226 tail_14_8226 tail_15_8226)

theorem covered8226 : ledger8226.Certificate :=
  ledger8226.certificate_search ranks8226 checkedHeader8226 PriceChecks.Subtrees.verified8226_1364

end Levine.BookPair.Verified.Endpoints
