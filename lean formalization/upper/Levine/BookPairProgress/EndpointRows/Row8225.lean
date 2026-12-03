import Levine.BookPairPriceCheckParts.GroupedRow8225_02
import Levine.BookPairPriceData.Part072
import Levine.BookPairPriceData.Part082
import Levine.BookPairPriceRankData.Part072
import Levine.BookPairPriceRankData.Part082
import Levine.BookPairPriceSlotChecks
import Levine.BookPairRankedHeaders
import Levine.Quotient.CensusBoolean


namespace Levine.BookPair.Verified.Endpoints
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8225 : ledger8225.sortedSlot ranks8225 0=true :=
  by kernel_check_true

private theorem ordered_1_8225 : ledger8225.sortedSlot ranks8225 1=true :=
  by kernel_check_true

private theorem ordered_2_8225 : ledger8225.sortedSlot ranks8225 2=true :=
  by kernel_check_true

private theorem ordered_3_8225 : ledger8225.sortedSlot ranks8225 3=true :=
  by kernel_check_true

private theorem ordered_4_8225 : ledger8225.sortedSlot ranks8225 4=true :=
  by kernel_check_true

private theorem ordered_5_8225 : ledger8225.sortedSlot ranks8225 5=true :=
  by kernel_check_true

private theorem ordered_6_8225 : ledger8225.sortedSlot ranks8225 6=true :=
  by kernel_check_true

private theorem ordered_7_8225 : ledger8225.sortedSlot ranks8225 7=true :=
  by kernel_check_true

private theorem names_0_8225 : ledger8225.coveredSlot ranks8225 0=true :=
  by kernel_check_true

private theorem names_1_8225 : ledger8225.coveredSlot ranks8225 1=true :=
  by kernel_check_true

private theorem names_2_8225 : ledger8225.coveredSlot ranks8225 2=true :=
  by kernel_check_true

private theorem names_3_8225 : ledger8225.coveredSlot ranks8225 3=true :=
  by kernel_check_true

private theorem names_4_8225 : ledger8225.coveredSlot ranks8225 4=true :=
  by kernel_check_true

private theorem names_5_8225 : ledger8225.coveredSlot ranks8225 5=true :=
  by kernel_check_true

private theorem names_6_8225 : ledger8225.coveredSlot ranks8225 6=true :=
  by kernel_check_true

private theorem names_7_8225 : ledger8225.coveredSlot ranks8225 7=true :=
  by kernel_check_true

private theorem checkedSlots8225 : ledger8225.slotChecks ranks8225=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8225.sortedSlot ranks8225 u && ledger8225.coveredSlot ranks8225 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8225,names_0_8225⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8225,names_1_8225⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8225,names_2_8225⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8225,names_3_8225⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8225,names_4_8225⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8225,names_5_8225⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8225,names_6_8225⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8225,names_7_8225⟩)

private theorem pair0_1_8225 : ledger8225.rawTestPair ranks8225 0 1=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8225 ranks8225 PriceChecks.Subtrees.rack8225_ok 0 1 (by kernel_check_true)

private theorem pair0_2_8225 : ledger8225.rawTestPair ranks8225 0 2=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8225 ranks8225 PriceChecks.Subtrees.rack8225_ok 0 2 (by kernel_check_true)

private theorem pair0_3_8225 : ledger8225.rawTestPair ranks8225 0 3=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8225 ranks8225 PriceChecks.Subtrees.rack8225_ok 0 3 (by kernel_check_true)

private theorem pair0_4_8225 : ledger8225.rawTestPair ranks8225 0 4=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8225 ranks8225 PriceChecks.Subtrees.rack8225_ok 0 4 (by kernel_check_true)

private theorem pair0_5_8225 : ledger8225.rawTestPair ranks8225 0 5=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8225 ranks8225 PriceChecks.Subtrees.rack8225_ok 0 5 (by kernel_check_true)

private theorem pair0_6_8225 : ledger8225.rawTestPair ranks8225 0 6=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8225 ranks8225 PriceChecks.Subtrees.rack8225_ok 0 6 (by kernel_check_true)

private theorem pair0_7_8225 : ledger8225.rawTestPair ranks8225 0 7=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8225 ranks8225 PriceChecks.Subtrees.rack8225_ok 0 7 (by kernel_check_true)

private theorem pairs0_8225 : (List.finRange 8).all (ledger8225.rawTestPair ranks8225 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8225.rawTestPair ranks8225 0)
    (by decide +kernel) pair0_1_8225 pair0_2_8225 pair0_3_8225 pair0_4_8225 pair0_5_8225 pair0_6_8225 pair0_7_8225

private theorem pairs1_8225 : (List.finRange 8).all (ledger8225.rawTestPair ranks8225 1)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8225 ranks8225 PriceChecks.Subtrees.rack8225_ok 1 (by kernel_check_true)

private theorem pairs2_8225 : (List.finRange 8).all (ledger8225.rawTestPair ranks8225 2)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8225 ranks8225 PriceChecks.Subtrees.rack8225_ok 2 (by kernel_check_true)

private theorem pairs3_8225 : (List.finRange 8).all (ledger8225.rawTestPair ranks8225 3)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8225 ranks8225 PriceChecks.Subtrees.rack8225_ok 3 (by kernel_check_true)

private theorem pairs4_8225 : (List.finRange 8).all (ledger8225.rawTestPair ranks8225 4)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8225 ranks8225 PriceChecks.Subtrees.rack8225_ok 4 (by kernel_check_true)

private theorem pairs5_8225 : (List.finRange 8).all (ledger8225.rawTestPair ranks8225 5)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8225 ranks8225 PriceChecks.Subtrees.rack8225_ok 5 (by kernel_check_true)

private theorem pairs6_8225 : (List.finRange 8).all (ledger8225.rawTestPair ranks8225 6)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8225 ranks8225 PriceChecks.Subtrees.rack8225_ok 6 (by kernel_check_true)

private theorem pairs7_8225 : (List.finRange 8).all (ledger8225.rawTestPair ranks8225 7)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8225 ranks8225 PriceChecks.Subtrees.rack8225_ok 7 (by kernel_check_true)

private theorem tail_0_8225 : ledger8225.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8225 : ledger8225.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8225 : ledger8225.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8225 : ledger8225.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8225 : ledger8225.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8225 : ledger8225.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8225 : ledger8225.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8225 : ledger8225.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8225 : ledger8225.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8225 : ledger8225.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8225 : ledger8225.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8225 : ledger8225.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8225 : ledger8225.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8225 : ledger8225.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8225 : ledger8225.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8225 : ledger8225.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8225 : ledger8225.searchHeader ranks8225=true :=
  ledger8225.header_of_parts ranks8225 checkedSlots8225
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8225.rawTestPair ranks8225 u)) pairs0_8225 pairs1_8225 pairs2_8225 pairs3_8225 pairs4_8225 pairs5_8225 pairs6_8225 pairs7_8225)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8225.tailWindow) tail_0_8225 tail_1_8225 tail_2_8225 tail_3_8225 tail_4_8225 tail_5_8225 tail_6_8225 tail_7_8225 tail_8_8225 tail_9_8225 tail_10_8225 tail_11_8225 tail_12_8225 tail_13_8225 tail_14_8225 tail_15_8225)

theorem covered8225 : ledger8225.Certificate :=
  ledger8225.certificate_search ranks8225 checkedHeader8225 PriceChecks.Subtrees.verified8225_1322

end Levine.BookPair.Verified.Endpoints
