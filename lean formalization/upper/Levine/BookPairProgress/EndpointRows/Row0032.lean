import Levine.BookPairPriceCheckParts.GroupedRow0032_01
import Levine.BookPairPriceData.Part013
import Levine.BookPairPriceData.Part015
import Levine.BookPairPriceData.Part022
import Levine.BookPairPriceRankData.Part013
import Levine.BookPairPriceRankData.Part015
import Levine.BookPairPriceRankData.Part022
import Levine.BookPairPriceSlotChecks
import Levine.BookPairRankedHeaders
import Levine.Quotient.CensusBoolean


namespace Levine.BookPair.Verified.Endpoints
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0032 : ledger0032.sortedSlot ranks0032 0=true :=
  by kernel_check_true

private theorem ordered_1_0032 : ledger0032.sortedSlot ranks0032 1=true :=
  by kernel_check_true

private theorem ordered_2_0032 : ledger0032.sortedSlot ranks0032 2=true :=
  by kernel_check_true

private theorem ordered_3_0032 : ledger0032.sortedSlot ranks0032 3=true :=
  by kernel_check_true

private theorem ordered_4_0032 : ledger0032.sortedSlot ranks0032 4=true :=
  by kernel_check_true

private theorem ordered_5_0032 : ledger0032.sortedSlot ranks0032 5=true :=
  by kernel_check_true

private theorem ordered_6_0032 : ledger0032.sortedSlot ranks0032 6=true :=
  by kernel_check_true

private theorem ordered_7_0032 : ledger0032.sortedSlot ranks0032 7=true :=
  by kernel_check_true

private theorem names_0_0032 : ledger0032.coveredSlot ranks0032 0=true :=
  by kernel_check_true

private theorem names_1_0032 : ledger0032.coveredSlot ranks0032 1=true :=
  by kernel_check_true

private theorem names_2_0032 : ledger0032.coveredSlot ranks0032 2=true :=
  by kernel_check_true

private theorem names_3_0032 : ledger0032.coveredSlot ranks0032 3=true :=
  by kernel_check_true

private theorem names_4_0032 : ledger0032.coveredSlot ranks0032 4=true :=
  by kernel_check_true

private theorem names_5_0032 : ledger0032.coveredSlot ranks0032 5=true :=
  by kernel_check_true

private theorem names_6_0032 : ledger0032.coveredSlot ranks0032 6=true :=
  by kernel_check_true

private theorem names_7_0032 : ledger0032.coveredSlot ranks0032 7=true :=
  by kernel_check_true

private theorem checkedSlots0032 : ledger0032.slotChecks ranks0032=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0032.sortedSlot ranks0032 u && ledger0032.coveredSlot ranks0032 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0032,names_0_0032⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0032,names_1_0032⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0032,names_2_0032⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0032,names_3_0032⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0032,names_4_0032⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0032,names_5_0032⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0032,names_6_0032⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0032,names_7_0032⟩)

private theorem pair0_1_0032 : ledger0032.rawTestPair ranks0032 0 1=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0032 ranks0032 PriceChecks.Subtrees.rack0032_ok 0 1 (by kernel_check_true)

private theorem pair0_2_0032 : ledger0032.rawTestPair ranks0032 0 2=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0032 ranks0032 PriceChecks.Subtrees.rack0032_ok 0 2 (by kernel_check_true)

private theorem pair0_3_0032 : ledger0032.rawTestPair ranks0032 0 3=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0032 ranks0032 PriceChecks.Subtrees.rack0032_ok 0 3 (by kernel_check_true)

private theorem pair0_4_0032 : ledger0032.rawTestPair ranks0032 0 4=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0032 ranks0032 PriceChecks.Subtrees.rack0032_ok 0 4 (by kernel_check_true)

private theorem pair0_5_0032 : ledger0032.rawTestPair ranks0032 0 5=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0032 ranks0032 PriceChecks.Subtrees.rack0032_ok 0 5 (by kernel_check_true)

private theorem pair0_6_0032 : ledger0032.rawTestPair ranks0032 0 6=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0032 ranks0032 PriceChecks.Subtrees.rack0032_ok 0 6 (by kernel_check_true)

private theorem pair0_7_0032 : ledger0032.rawTestPair ranks0032 0 7=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0032 ranks0032 PriceChecks.Subtrees.rack0032_ok 0 7 (by kernel_check_true)

private theorem pairs0_0032 : (List.finRange 8).all (ledger0032.rawTestPair ranks0032 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0032.rawTestPair ranks0032 0)
    (by decide +kernel) pair0_1_0032 pair0_2_0032 pair0_3_0032 pair0_4_0032 pair0_5_0032 pair0_6_0032 pair0_7_0032

private theorem pairs1_0032 : (List.finRange 8).all (ledger0032.rawTestPair ranks0032 1)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0032 ranks0032 PriceChecks.Subtrees.rack0032_ok 1 (by kernel_check_true)

private theorem pairs2_0032 : (List.finRange 8).all (ledger0032.rawTestPair ranks0032 2)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0032 ranks0032 PriceChecks.Subtrees.rack0032_ok 2 (by kernel_check_true)

private theorem pairs3_0032 : (List.finRange 8).all (ledger0032.rawTestPair ranks0032 3)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0032 ranks0032 PriceChecks.Subtrees.rack0032_ok 3 (by kernel_check_true)

private theorem pairs4_0032 : (List.finRange 8).all (ledger0032.rawTestPair ranks0032 4)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0032 ranks0032 PriceChecks.Subtrees.rack0032_ok 4 (by kernel_check_true)

private theorem pairs5_0032 : (List.finRange 8).all (ledger0032.rawTestPair ranks0032 5)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0032 ranks0032 PriceChecks.Subtrees.rack0032_ok 5 (by kernel_check_true)

private theorem pairs6_0032 : (List.finRange 8).all (ledger0032.rawTestPair ranks0032 6)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0032 ranks0032 PriceChecks.Subtrees.rack0032_ok 6 (by kernel_check_true)

private theorem pairs7_0032 : (List.finRange 8).all (ledger0032.rawTestPair ranks0032 7)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0032 ranks0032 PriceChecks.Subtrees.rack0032_ok 7 (by kernel_check_true)

private theorem tail_0_0032 : ledger0032.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0032 : ledger0032.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0032 : ledger0032.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0032 : ledger0032.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0032 : ledger0032.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0032 : ledger0032.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0032 : ledger0032.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0032 : ledger0032.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0032 : ledger0032.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0032 : ledger0032.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0032 : ledger0032.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0032 : ledger0032.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0032 : ledger0032.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0032 : ledger0032.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0032 : ledger0032.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0032 : ledger0032.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0032 : ledger0032.searchHeader ranks0032=true :=
  ledger0032.header_of_parts ranks0032 checkedSlots0032
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0032.rawTestPair ranks0032 u)) pairs0_0032 pairs1_0032 pairs2_0032 pairs3_0032 pairs4_0032 pairs5_0032 pairs6_0032 pairs7_0032)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0032.tailWindow) tail_0_0032 tail_1_0032 tail_2_0032 tail_3_0032 tail_4_0032 tail_5_0032 tail_6_0032 tail_7_0032 tail_8_0032 tail_9_0032 tail_10_0032 tail_11_0032 tail_12_0032 tail_13_0032 tail_14_0032 tail_15_0032)

theorem covered0032 : ledger0032.Certificate :=
  ledger0032.certificate_search ranks0032 checkedHeader0032 PriceChecks.Subtrees.verified0032_0546

end Levine.BookPair.Verified.Endpoints
