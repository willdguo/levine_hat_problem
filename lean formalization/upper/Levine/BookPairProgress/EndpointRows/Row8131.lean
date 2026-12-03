import Levine.BookPairPriceCheckParts.GroupedRow8131_03
import Levine.BookPairPriceData.Part065
import Levine.BookPairPriceData.Part070
import Levine.BookPairPriceRankData.Part065
import Levine.BookPairPriceRankData.Part070
import Levine.BookPairPriceSlotChecks
import Levine.BookPairRankedHeaders
import Levine.Quotient.CensusBoolean


namespace Levine.BookPair.Verified.Endpoints
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8131 : ledger8131.sortedSlot ranks8131 0=true :=
  by kernel_check_true

private theorem ordered_1_8131 : ledger8131.sortedSlot ranks8131 1=true :=
  by kernel_check_true

private theorem ordered_2_8131 : ledger8131.sortedSlot ranks8131 2=true :=
  by kernel_check_true

private theorem ordered_3_8131 : ledger8131.sortedSlot ranks8131 3=true :=
  by kernel_check_true

private theorem ordered_4_8131 : ledger8131.sortedSlot ranks8131 4=true :=
  by kernel_check_true

private theorem ordered_5_8131 : ledger8131.sortedSlot ranks8131 5=true :=
  by kernel_check_true

private theorem ordered_6_8131 : ledger8131.sortedSlot ranks8131 6=true :=
  by kernel_check_true

private theorem ordered_7_8131 : ledger8131.sortedSlot ranks8131 7=true :=
  by kernel_check_true

private theorem names_0_8131 : ledger8131.coveredSlot ranks8131 0=true :=
  by kernel_check_true

private theorem names_1_8131 : ledger8131.coveredSlot ranks8131 1=true :=
  by kernel_check_true

private theorem names_2_8131 : ledger8131.coveredSlot ranks8131 2=true :=
  by kernel_check_true

private theorem names_3_8131 : ledger8131.coveredSlot ranks8131 3=true :=
  by kernel_check_true

private theorem names_4_8131 : ledger8131.coveredSlot ranks8131 4=true :=
  by kernel_check_true

private theorem names_5_8131 : ledger8131.coveredSlot ranks8131 5=true :=
  by kernel_check_true

private theorem names_6_8131 : ledger8131.coveredSlot ranks8131 6=true :=
  by kernel_check_true

private theorem names_7_8131 : ledger8131.coveredSlot ranks8131 7=true :=
  by kernel_check_true

private theorem checkedSlots8131 : ledger8131.slotChecks ranks8131=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8131.sortedSlot ranks8131 u && ledger8131.coveredSlot ranks8131 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8131,names_0_8131⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8131,names_1_8131⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8131,names_2_8131⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8131,names_3_8131⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8131,names_4_8131⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8131,names_5_8131⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8131,names_6_8131⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8131,names_7_8131⟩)

private theorem pair0_1_8131 : ledger8131.rawTestPair ranks8131 0 1=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8131 ranks8131 PriceChecks.Subtrees.rack8131_ok 0 1 (by kernel_check_true)

private theorem pair0_2_8131 : ledger8131.rawTestPair ranks8131 0 2=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8131 ranks8131 PriceChecks.Subtrees.rack8131_ok 0 2 (by kernel_check_true)

private theorem pair0_3_8131 : ledger8131.rawTestPair ranks8131 0 3=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8131 ranks8131 PriceChecks.Subtrees.rack8131_ok 0 3 (by kernel_check_true)

private theorem pair0_4_8131 : ledger8131.rawTestPair ranks8131 0 4=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8131 ranks8131 PriceChecks.Subtrees.rack8131_ok 0 4 (by kernel_check_true)

private theorem pair0_5_8131 : ledger8131.rawTestPair ranks8131 0 5=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8131 ranks8131 PriceChecks.Subtrees.rack8131_ok 0 5 (by kernel_check_true)

private theorem pair0_6_8131 : ledger8131.rawTestPair ranks8131 0 6=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8131 ranks8131 PriceChecks.Subtrees.rack8131_ok 0 6 (by kernel_check_true)

private theorem pair0_7_8131 : ledger8131.rawTestPair ranks8131 0 7=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8131 ranks8131 PriceChecks.Subtrees.rack8131_ok 0 7 (by kernel_check_true)

private theorem pairs0_8131 : (List.finRange 8).all (ledger8131.rawTestPair ranks8131 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8131.rawTestPair ranks8131 0)
    (by decide +kernel) pair0_1_8131 pair0_2_8131 pair0_3_8131 pair0_4_8131 pair0_5_8131 pair0_6_8131 pair0_7_8131

private theorem pairs1_8131 : (List.finRange 8).all (ledger8131.rawTestPair ranks8131 1)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8131 ranks8131 PriceChecks.Subtrees.rack8131_ok 1 (by kernel_check_true)

private theorem pairs2_8131 : (List.finRange 8).all (ledger8131.rawTestPair ranks8131 2)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8131 ranks8131 PriceChecks.Subtrees.rack8131_ok 2 (by kernel_check_true)

private theorem pairs3_8131 : (List.finRange 8).all (ledger8131.rawTestPair ranks8131 3)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8131 ranks8131 PriceChecks.Subtrees.rack8131_ok 3 (by kernel_check_true)

private theorem pairs4_8131 : (List.finRange 8).all (ledger8131.rawTestPair ranks8131 4)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8131 ranks8131 PriceChecks.Subtrees.rack8131_ok 4 (by kernel_check_true)

private theorem pairs5_8131 : (List.finRange 8).all (ledger8131.rawTestPair ranks8131 5)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8131 ranks8131 PriceChecks.Subtrees.rack8131_ok 5 (by kernel_check_true)

private theorem pairs6_8131 : (List.finRange 8).all (ledger8131.rawTestPair ranks8131 6)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8131 ranks8131 PriceChecks.Subtrees.rack8131_ok 6 (by kernel_check_true)

private theorem pairs7_8131 : (List.finRange 8).all (ledger8131.rawTestPair ranks8131 7)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8131 ranks8131 PriceChecks.Subtrees.rack8131_ok 7 (by kernel_check_true)

private theorem tail_0_8131 : ledger8131.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8131 : ledger8131.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8131 : ledger8131.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8131 : ledger8131.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8131 : ledger8131.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8131 : ledger8131.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8131 : ledger8131.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8131 : ledger8131.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8131 : ledger8131.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8131 : ledger8131.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8131 : ledger8131.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8131 : ledger8131.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8131 : ledger8131.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8131 : ledger8131.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8131 : ledger8131.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8131 : ledger8131.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8131 : ledger8131.searchHeader ranks8131=true :=
  ledger8131.header_of_parts ranks8131 checkedSlots8131
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8131.rawTestPair ranks8131 u)) pairs0_8131 pairs1_8131 pairs2_8131 pairs3_8131 pairs4_8131 pairs5_8131 pairs6_8131 pairs7_8131)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8131.tailWindow) tail_0_8131 tail_1_8131 tail_2_8131 tail_3_8131 tail_4_8131 tail_5_8131 tail_6_8131 tail_7_8131 tail_8_8131 tail_9_8131 tail_10_8131 tail_11_8131 tail_12_8131 tail_13_8131 tail_14_8131 tail_15_8131)

theorem covered8131 : ledger8131.Certificate :=
  ledger8131.certificate_search ranks8131 checkedHeader8131 PriceChecks.Subtrees.verified8131_1349

end Levine.BookPair.Verified.Endpoints
