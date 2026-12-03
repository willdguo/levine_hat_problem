import Levine.BookPairPriceCheckParts.GroupedRow0004_01
import Levine.BookPairPriceData.Part002
import Levine.BookPairPriceData.Part003
import Levine.BookPairPriceData.Part004
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part002
import Levine.BookPairPriceRankData.Part003
import Levine.BookPairPriceRankData.Part004
import Levine.BookPairPriceSlotChecks
import Levine.BookPairRankedHeaders
import Levine.Quotient.CensusBoolean


namespace Levine.BookPair.Verified.Endpoints
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0004 : ledger0004.sortedSlot ranks0004 0=true :=
  by kernel_check_true

private theorem ordered_1_0004 : ledger0004.sortedSlot ranks0004 1=true :=
  by kernel_check_true

private theorem ordered_2_0004 : ledger0004.sortedSlot ranks0004 2=true :=
  by kernel_check_true

private theorem ordered_3_0004 : ledger0004.sortedSlot ranks0004 3=true :=
  by kernel_check_true

private theorem ordered_4_0004 : ledger0004.sortedSlot ranks0004 4=true :=
  by kernel_check_true

private theorem ordered_5_0004 : ledger0004.sortedSlot ranks0004 5=true :=
  by kernel_check_true

private theorem ordered_6_0004 : ledger0004.sortedSlot ranks0004 6=true :=
  by kernel_check_true

private theorem ordered_7_0004 : ledger0004.sortedSlot ranks0004 7=true :=
  by kernel_check_true

private theorem names_0_0004 : ledger0004.coveredSlot ranks0004 0=true :=
  by kernel_check_true

private theorem names_1_0004 : ledger0004.coveredSlot ranks0004 1=true :=
  by kernel_check_true

private theorem names_2_0004 : ledger0004.coveredSlot ranks0004 2=true :=
  by kernel_check_true

private theorem names_3_0004 : ledger0004.coveredSlot ranks0004 3=true :=
  by kernel_check_true

private theorem names_4_0004 : ledger0004.coveredSlot ranks0004 4=true :=
  by kernel_check_true

private theorem names_5_0004 : ledger0004.coveredSlot ranks0004 5=true :=
  by kernel_check_true

private theorem names_6_0004 : ledger0004.coveredSlot ranks0004 6=true :=
  by kernel_check_true

private theorem names_7_0004 : ledger0004.coveredSlot ranks0004 7=true :=
  by kernel_check_true

private theorem checkedSlots0004 : ledger0004.slotChecks ranks0004=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0004.sortedSlot ranks0004 u && ledger0004.coveredSlot ranks0004 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0004,names_0_0004⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0004,names_1_0004⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0004,names_2_0004⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0004,names_3_0004⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0004,names_4_0004⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0004,names_5_0004⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0004,names_6_0004⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0004,names_7_0004⟩)

private theorem pair0_1_0004 : ledger0004.rawTestPair ranks0004 0 1=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0004 ranks0004 PriceChecks.Subtrees.rack0004_ok 0 1 (by kernel_check_true)

private theorem pair0_2_0004 : ledger0004.rawTestPair ranks0004 0 2=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0004 ranks0004 PriceChecks.Subtrees.rack0004_ok 0 2 (by kernel_check_true)

private theorem pair0_3_0004 : ledger0004.rawTestPair ranks0004 0 3=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0004 ranks0004 PriceChecks.Subtrees.rack0004_ok 0 3 (by kernel_check_true)

private theorem pair0_4_0004 : ledger0004.rawTestPair ranks0004 0 4=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0004 ranks0004 PriceChecks.Subtrees.rack0004_ok 0 4 (by kernel_check_true)

private theorem pair0_5_0004 : ledger0004.rawTestPair ranks0004 0 5=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0004 ranks0004 PriceChecks.Subtrees.rack0004_ok 0 5 (by kernel_check_true)

private theorem pair0_6_0004 : ledger0004.rawTestPair ranks0004 0 6=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0004 ranks0004 PriceChecks.Subtrees.rack0004_ok 0 6 (by kernel_check_true)

private theorem pair0_7_0004 : ledger0004.rawTestPair ranks0004 0 7=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0004 ranks0004 PriceChecks.Subtrees.rack0004_ok 0 7 (by kernel_check_true)

private theorem pairs0_0004 : (List.finRange 8).all (ledger0004.rawTestPair ranks0004 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0004.rawTestPair ranks0004 0)
    (by decide +kernel) pair0_1_0004 pair0_2_0004 pair0_3_0004 pair0_4_0004 pair0_5_0004 pair0_6_0004 pair0_7_0004

private theorem pairs1_0004 : (List.finRange 8).all (ledger0004.rawTestPair ranks0004 1)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0004 ranks0004 PriceChecks.Subtrees.rack0004_ok 1 (by kernel_check_true)

private theorem pairs2_0004 : (List.finRange 8).all (ledger0004.rawTestPair ranks0004 2)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0004 ranks0004 PriceChecks.Subtrees.rack0004_ok 2 (by kernel_check_true)

private theorem pairs3_0004 : (List.finRange 8).all (ledger0004.rawTestPair ranks0004 3)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0004 ranks0004 PriceChecks.Subtrees.rack0004_ok 3 (by kernel_check_true)

private theorem pairs4_0004 : (List.finRange 8).all (ledger0004.rawTestPair ranks0004 4)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0004 ranks0004 PriceChecks.Subtrees.rack0004_ok 4 (by kernel_check_true)

private theorem pairs5_0004 : (List.finRange 8).all (ledger0004.rawTestPair ranks0004 5)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0004 ranks0004 PriceChecks.Subtrees.rack0004_ok 5 (by kernel_check_true)

private theorem pairs6_0004 : (List.finRange 8).all (ledger0004.rawTestPair ranks0004 6)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0004 ranks0004 PriceChecks.Subtrees.rack0004_ok 6 (by kernel_check_true)

private theorem pairs7_0004 : (List.finRange 8).all (ledger0004.rawTestPair ranks0004 7)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0004 ranks0004 PriceChecks.Subtrees.rack0004_ok 7 (by kernel_check_true)

private theorem tail_0_0004 : ledger0004.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0004 : ledger0004.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0004 : ledger0004.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0004 : ledger0004.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0004 : ledger0004.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0004 : ledger0004.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0004 : ledger0004.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0004 : ledger0004.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0004 : ledger0004.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0004 : ledger0004.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0004 : ledger0004.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0004 : ledger0004.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0004 : ledger0004.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0004 : ledger0004.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0004 : ledger0004.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0004 : ledger0004.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0004 : ledger0004.searchHeader ranks0004=true :=
  ledger0004.header_of_parts ranks0004 checkedSlots0004
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0004.rawTestPair ranks0004 u)) pairs0_0004 pairs1_0004 pairs2_0004 pairs3_0004 pairs4_0004 pairs5_0004 pairs6_0004 pairs7_0004)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0004.tailWindow) tail_0_0004 tail_1_0004 tail_2_0004 tail_3_0004 tail_4_0004 tail_5_0004 tail_6_0004 tail_7_0004 tail_8_0004 tail_9_0004 tail_10_0004 tail_11_0004 tail_12_0004 tail_13_0004 tail_14_0004 tail_15_0004)

theorem covered0004 : ledger0004.Certificate :=
  ledger0004.certificate_search ranks0004 checkedHeader0004 PriceChecks.Subtrees.verified0004_0828

end Levine.BookPair.Verified.Endpoints
