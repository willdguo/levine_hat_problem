import Levine.BookPairPriceCheckParts.GroupedRow0001_06
import Levine.BookPairPriceData.Part001
import Levine.BookPairPriceRankData.Part001
import Levine.BookPairPriceSlotChecks
import Levine.BookPairRankedHeaders
import Levine.Quotient.CensusBoolean


namespace Levine.BookPair.Verified.Endpoints
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0001 : ledger0001.sortedSlot ranks0001 0=true :=
  by kernel_check_true

private theorem ordered_1_0001 : ledger0001.sortedSlot ranks0001 1=true :=
  by kernel_check_true

private theorem ordered_2_0001 : ledger0001.sortedSlot ranks0001 2=true :=
  by kernel_check_true

private theorem ordered_3_0001 : ledger0001.sortedSlot ranks0001 3=true :=
  by kernel_check_true

private theorem ordered_4_0001 : ledger0001.sortedSlot ranks0001 4=true :=
  by kernel_check_true

private theorem ordered_5_0001 : ledger0001.sortedSlot ranks0001 5=true :=
  by kernel_check_true

private theorem ordered_6_0001 : ledger0001.sortedSlot ranks0001 6=true :=
  by kernel_check_true

private theorem ordered_7_0001 : ledger0001.sortedSlot ranks0001 7=true :=
  by kernel_check_true

private theorem names_0_0001 : ledger0001.coveredSlot ranks0001 0=true :=
  by kernel_check_true

private theorem names_1_0001 : ledger0001.coveredSlot ranks0001 1=true :=
  by kernel_check_true

private theorem names_2_0001 : ledger0001.coveredSlot ranks0001 2=true :=
  by kernel_check_true

private theorem names_3_0001 : ledger0001.coveredSlot ranks0001 3=true :=
  by kernel_check_true

private theorem names_4_0001 : ledger0001.coveredSlot ranks0001 4=true :=
  by kernel_check_true

private theorem names_5_0001 : ledger0001.coveredSlot ranks0001 5=true :=
  by kernel_check_true

private theorem names_6_0001 : ledger0001.coveredSlot ranks0001 6=true :=
  by kernel_check_true

private theorem names_7_0001 : ledger0001.coveredSlot ranks0001 7=true :=
  by kernel_check_true

private theorem checkedSlots0001 : ledger0001.slotChecks ranks0001=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0001.sortedSlot ranks0001 u && ledger0001.coveredSlot ranks0001 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0001,names_0_0001⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0001,names_1_0001⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0001,names_2_0001⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0001,names_3_0001⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0001,names_4_0001⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0001,names_5_0001⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0001,names_6_0001⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0001,names_7_0001⟩)

private theorem pair0_1_0001 : ledger0001.rawTestPair ranks0001 0 1=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0001 ranks0001 PriceChecks.Subtrees.rack0001_ok 0 1 (by kernel_check_true)

private theorem pair0_2_0001 : ledger0001.rawTestPair ranks0001 0 2=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0001 ranks0001 PriceChecks.Subtrees.rack0001_ok 0 2 (by kernel_check_true)

private theorem pair0_3_0001 : ledger0001.rawTestPair ranks0001 0 3=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0001 ranks0001 PriceChecks.Subtrees.rack0001_ok 0 3 (by kernel_check_true)

private theorem pair0_4_0001 : ledger0001.rawTestPair ranks0001 0 4=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0001 ranks0001 PriceChecks.Subtrees.rack0001_ok 0 4 (by kernel_check_true)

private theorem pair0_5_0001 : ledger0001.rawTestPair ranks0001 0 5=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0001 ranks0001 PriceChecks.Subtrees.rack0001_ok 0 5 (by kernel_check_true)

private theorem pair0_6_0001 : ledger0001.rawTestPair ranks0001 0 6=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0001 ranks0001 PriceChecks.Subtrees.rack0001_ok 0 6 (by kernel_check_true)

private theorem pair0_7_0001 : ledger0001.rawTestPair ranks0001 0 7=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0001 ranks0001 PriceChecks.Subtrees.rack0001_ok 0 7 (by kernel_check_true)

private theorem pairs0_0001 : (List.finRange 8).all (ledger0001.rawTestPair ranks0001 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0001.rawTestPair ranks0001 0)
    (by decide +kernel) pair0_1_0001 pair0_2_0001 pair0_3_0001 pair0_4_0001 pair0_5_0001 pair0_6_0001 pair0_7_0001

private theorem pairs1_0001 : (List.finRange 8).all (ledger0001.rawTestPair ranks0001 1)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0001 ranks0001 PriceChecks.Subtrees.rack0001_ok 1 (by kernel_check_true)

private theorem pairs2_0001 : (List.finRange 8).all (ledger0001.rawTestPair ranks0001 2)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0001 ranks0001 PriceChecks.Subtrees.rack0001_ok 2 (by kernel_check_true)

private theorem pairs3_0001 : (List.finRange 8).all (ledger0001.rawTestPair ranks0001 3)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0001 ranks0001 PriceChecks.Subtrees.rack0001_ok 3 (by kernel_check_true)

private theorem pairs4_0001 : (List.finRange 8).all (ledger0001.rawTestPair ranks0001 4)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0001 ranks0001 PriceChecks.Subtrees.rack0001_ok 4 (by kernel_check_true)

private theorem pairs5_0001 : (List.finRange 8).all (ledger0001.rawTestPair ranks0001 5)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0001 ranks0001 PriceChecks.Subtrees.rack0001_ok 5 (by kernel_check_true)

private theorem pairs6_0001 : (List.finRange 8).all (ledger0001.rawTestPair ranks0001 6)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0001 ranks0001 PriceChecks.Subtrees.rack0001_ok 6 (by kernel_check_true)

private theorem pairs7_0001 : (List.finRange 8).all (ledger0001.rawTestPair ranks0001 7)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0001 ranks0001 PriceChecks.Subtrees.rack0001_ok 7 (by kernel_check_true)

private theorem tail_0_0001 : ledger0001.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0001 : ledger0001.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0001 : ledger0001.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0001 : ledger0001.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0001 : ledger0001.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0001 : ledger0001.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0001 : ledger0001.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0001 : ledger0001.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0001 : ledger0001.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0001 : ledger0001.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0001 : ledger0001.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0001 : ledger0001.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0001 : ledger0001.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0001 : ledger0001.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0001 : ledger0001.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0001 : ledger0001.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0001 : ledger0001.searchHeader ranks0001=true :=
  ledger0001.header_of_parts ranks0001 checkedSlots0001
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0001.rawTestPair ranks0001 u)) pairs0_0001 pairs1_0001 pairs2_0001 pairs3_0001 pairs4_0001 pairs5_0001 pairs6_0001 pairs7_0001)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0001.tailWindow) tail_0_0001 tail_1_0001 tail_2_0001 tail_3_0001 tail_4_0001 tail_5_0001 tail_6_0001 tail_7_0001 tail_8_0001 tail_9_0001 tail_10_0001 tail_11_0001 tail_12_0001 tail_13_0001 tail_14_0001 tail_15_0001)

theorem covered0001 : ledger0001.Certificate :=
  ledger0001.certificate_search ranks0001 checkedHeader0001 PriceChecks.Subtrees.verified0001_3016

end Levine.BookPair.Verified.Endpoints
