import Levine.BookPairPriceCheckParts.GroupedRow8227_03
import Levine.BookPairPriceData.Part074
import Levine.BookPairPriceRankData.Part074
import Levine.BookPairPriceSlotChecks
import Levine.BookPairRankedHeaders
import Levine.Quotient.CensusBoolean


namespace Levine.BookPair.Verified.Endpoints
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8227 : ledger8227.sortedSlot ranks8227 0=true :=
  by kernel_check_true

private theorem ordered_1_8227 : ledger8227.sortedSlot ranks8227 1=true :=
  by kernel_check_true

private theorem ordered_2_8227 : ledger8227.sortedSlot ranks8227 2=true :=
  by kernel_check_true

private theorem ordered_3_8227 : ledger8227.sortedSlot ranks8227 3=true :=
  by kernel_check_true

private theorem ordered_4_8227 : ledger8227.sortedSlot ranks8227 4=true :=
  by kernel_check_true

private theorem ordered_5_8227 : ledger8227.sortedSlot ranks8227 5=true :=
  by kernel_check_true

private theorem ordered_6_8227 : ledger8227.sortedSlot ranks8227 6=true :=
  by kernel_check_true

private theorem ordered_7_8227 : ledger8227.sortedSlot ranks8227 7=true :=
  by kernel_check_true

private theorem names_0_8227 : ledger8227.coveredSlot ranks8227 0=true :=
  by kernel_check_true

private theorem names_1_8227 : ledger8227.coveredSlot ranks8227 1=true :=
  by kernel_check_true

private theorem names_2_8227 : ledger8227.coveredSlot ranks8227 2=true :=
  by kernel_check_true

private theorem names_3_8227 : ledger8227.coveredSlot ranks8227 3=true :=
  by kernel_check_true

private theorem names_4_8227 : ledger8227.coveredSlot ranks8227 4=true :=
  by kernel_check_true

private theorem names_5_8227 : ledger8227.coveredSlot ranks8227 5=true :=
  by kernel_check_true

private theorem names_6_8227 : ledger8227.coveredSlot ranks8227 6=true :=
  by kernel_check_true

private theorem names_7_8227 : ledger8227.coveredSlot ranks8227 7=true :=
  by kernel_check_true

private theorem checkedSlots8227 : ledger8227.slotChecks ranks8227=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8227.sortedSlot ranks8227 u && ledger8227.coveredSlot ranks8227 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8227,names_0_8227⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8227,names_1_8227⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8227,names_2_8227⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8227,names_3_8227⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8227,names_4_8227⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8227,names_5_8227⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8227,names_6_8227⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8227,names_7_8227⟩)

private theorem pair0_1_8227 : ledger8227.rawTestPair ranks8227 0 1=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8227 ranks8227 PriceChecks.Subtrees.rack8227_ok 0 1 (by kernel_check_true)

private theorem pair0_2_8227 : ledger8227.rawTestPair ranks8227 0 2=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8227 ranks8227 PriceChecks.Subtrees.rack8227_ok 0 2 (by kernel_check_true)

private theorem pair0_3_8227 : ledger8227.rawTestPair ranks8227 0 3=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8227 ranks8227 PriceChecks.Subtrees.rack8227_ok 0 3 (by kernel_check_true)

private theorem pair0_4_8227 : ledger8227.rawTestPair ranks8227 0 4=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8227 ranks8227 PriceChecks.Subtrees.rack8227_ok 0 4 (by kernel_check_true)

private theorem pair0_5_8227 : ledger8227.rawTestPair ranks8227 0 5=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8227 ranks8227 PriceChecks.Subtrees.rack8227_ok 0 5 (by kernel_check_true)

private theorem pair0_6_8227 : ledger8227.rawTestPair ranks8227 0 6=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8227 ranks8227 PriceChecks.Subtrees.rack8227_ok 0 6 (by kernel_check_true)

private theorem pair0_7_8227 : ledger8227.rawTestPair ranks8227 0 7=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8227 ranks8227 PriceChecks.Subtrees.rack8227_ok 0 7 (by kernel_check_true)

private theorem pairs0_8227 : (List.finRange 8).all (ledger8227.rawTestPair ranks8227 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8227.rawTestPair ranks8227 0)
    (by decide +kernel) pair0_1_8227 pair0_2_8227 pair0_3_8227 pair0_4_8227 pair0_5_8227 pair0_6_8227 pair0_7_8227

private theorem pairs1_8227 : (List.finRange 8).all (ledger8227.rawTestPair ranks8227 1)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8227 ranks8227 PriceChecks.Subtrees.rack8227_ok 1 (by kernel_check_true)

private theorem pairs2_8227 : (List.finRange 8).all (ledger8227.rawTestPair ranks8227 2)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8227 ranks8227 PriceChecks.Subtrees.rack8227_ok 2 (by kernel_check_true)

private theorem pairs3_8227 : (List.finRange 8).all (ledger8227.rawTestPair ranks8227 3)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8227 ranks8227 PriceChecks.Subtrees.rack8227_ok 3 (by kernel_check_true)

private theorem pairs4_8227 : (List.finRange 8).all (ledger8227.rawTestPair ranks8227 4)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8227 ranks8227 PriceChecks.Subtrees.rack8227_ok 4 (by kernel_check_true)

private theorem pairs5_8227 : (List.finRange 8).all (ledger8227.rawTestPair ranks8227 5)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8227 ranks8227 PriceChecks.Subtrees.rack8227_ok 5 (by kernel_check_true)

private theorem pairs6_8227 : (List.finRange 8).all (ledger8227.rawTestPair ranks8227 6)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8227 ranks8227 PriceChecks.Subtrees.rack8227_ok 6 (by kernel_check_true)

private theorem pairs7_8227 : (List.finRange 8).all (ledger8227.rawTestPair ranks8227 7)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8227 ranks8227 PriceChecks.Subtrees.rack8227_ok 7 (by kernel_check_true)

private theorem tail_0_8227 : ledger8227.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8227 : ledger8227.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8227 : ledger8227.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8227 : ledger8227.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8227 : ledger8227.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8227 : ledger8227.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8227 : ledger8227.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8227 : ledger8227.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8227 : ledger8227.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8227 : ledger8227.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8227 : ledger8227.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8227 : ledger8227.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8227 : ledger8227.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8227 : ledger8227.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8227 : ledger8227.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8227 : ledger8227.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8227 : ledger8227.searchHeader ranks8227=true :=
  ledger8227.header_of_parts ranks8227 checkedSlots8227
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8227.rawTestPair ranks8227 u)) pairs0_8227 pairs1_8227 pairs2_8227 pairs3_8227 pairs4_8227 pairs5_8227 pairs6_8227 pairs7_8227)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8227.tailWindow) tail_0_8227 tail_1_8227 tail_2_8227 tail_3_8227 tail_4_8227 tail_5_8227 tail_6_8227 tail_7_8227 tail_8_8227 tail_9_8227 tail_10_8227 tail_11_8227 tail_12_8227 tail_13_8227 tail_14_8227 tail_15_8227)

theorem covered8227 : ledger8227.Certificate :=
  ledger8227.certificate_search ranks8227 checkedHeader8227 PriceChecks.Subtrees.verified8227_1346

end Levine.BookPair.Verified.Endpoints
