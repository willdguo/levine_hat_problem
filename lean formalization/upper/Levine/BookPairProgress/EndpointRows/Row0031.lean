import Levine.BookPairPriceCheckParts.GroupedRow0031_01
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
import Levine.BookPairRankedHeaders
import Levine.Quotient.CensusBoolean


namespace Levine.BookPair.Verified.Endpoints
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0031 : ledger0031.sortedSlot ranks0031 0=true :=
  by kernel_check_true

private theorem ordered_1_0031 : ledger0031.sortedSlot ranks0031 1=true :=
  by kernel_check_true

private theorem ordered_2_0031 : ledger0031.sortedSlot ranks0031 2=true :=
  by kernel_check_true

private theorem ordered_3_0031 : ledger0031.sortedSlot ranks0031 3=true :=
  by kernel_check_true

private theorem ordered_4_0031 : ledger0031.sortedSlot ranks0031 4=true :=
  by kernel_check_true

private theorem ordered_5_0031 : ledger0031.sortedSlot ranks0031 5=true :=
  by kernel_check_true

private theorem ordered_6_0031 : ledger0031.sortedSlot ranks0031 6=true :=
  by kernel_check_true

private theorem ordered_7_0031 : ledger0031.sortedSlot ranks0031 7=true :=
  by kernel_check_true

private theorem names_0_0031 : ledger0031.coveredSlot ranks0031 0=true :=
  by kernel_check_true

private theorem names_1_0031 : ledger0031.coveredSlot ranks0031 1=true :=
  by kernel_check_true

private theorem names_2_0031 : ledger0031.coveredSlot ranks0031 2=true :=
  by kernel_check_true

private theorem names_3_0031 : ledger0031.coveredSlot ranks0031 3=true :=
  by kernel_check_true

private theorem names_4_0031 : ledger0031.coveredSlot ranks0031 4=true :=
  by kernel_check_true

private theorem names_5_0031 : ledger0031.coveredSlot ranks0031 5=true :=
  by kernel_check_true

private theorem names_6_0031 : ledger0031.coveredSlot ranks0031 6=true :=
  by kernel_check_true

private theorem names_7_0031 : ledger0031.coveredSlot ranks0031 7=true :=
  by kernel_check_true

private theorem checkedSlots0031 : ledger0031.slotChecks ranks0031=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0031.sortedSlot ranks0031 u && ledger0031.coveredSlot ranks0031 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0031,names_0_0031⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0031,names_1_0031⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0031,names_2_0031⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0031,names_3_0031⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0031,names_4_0031⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0031,names_5_0031⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0031,names_6_0031⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0031,names_7_0031⟩)

private theorem pair0_1_0031 : ledger0031.rawTestPair ranks0031 0 1=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0031 ranks0031 PriceChecks.Subtrees.rack0031_ok 0 1 (by kernel_check_true)

private theorem pair0_2_0031 : ledger0031.rawTestPair ranks0031 0 2=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0031 ranks0031 PriceChecks.Subtrees.rack0031_ok 0 2 (by kernel_check_true)

private theorem pair0_3_0031 : ledger0031.rawTestPair ranks0031 0 3=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0031 ranks0031 PriceChecks.Subtrees.rack0031_ok 0 3 (by kernel_check_true)

private theorem pair0_4_0031 : ledger0031.rawTestPair ranks0031 0 4=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0031 ranks0031 PriceChecks.Subtrees.rack0031_ok 0 4 (by kernel_check_true)

private theorem pair0_5_0031 : ledger0031.rawTestPair ranks0031 0 5=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0031 ranks0031 PriceChecks.Subtrees.rack0031_ok 0 5 (by kernel_check_true)

private theorem pair0_6_0031 : ledger0031.rawTestPair ranks0031 0 6=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0031 ranks0031 PriceChecks.Subtrees.rack0031_ok 0 6 (by kernel_check_true)

private theorem pair0_7_0031 : ledger0031.rawTestPair ranks0031 0 7=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0031 ranks0031 PriceChecks.Subtrees.rack0031_ok 0 7 (by kernel_check_true)

private theorem pairs0_0031 : (List.finRange 8).all (ledger0031.rawTestPair ranks0031 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0031.rawTestPair ranks0031 0)
    (by decide +kernel) pair0_1_0031 pair0_2_0031 pair0_3_0031 pair0_4_0031 pair0_5_0031 pair0_6_0031 pair0_7_0031

private theorem pairs1_0031 : (List.finRange 8).all (ledger0031.rawTestPair ranks0031 1)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0031 ranks0031 PriceChecks.Subtrees.rack0031_ok 1 (by kernel_check_true)

private theorem pairs2_0031 : (List.finRange 8).all (ledger0031.rawTestPair ranks0031 2)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0031 ranks0031 PriceChecks.Subtrees.rack0031_ok 2 (by kernel_check_true)

private theorem pairs3_0031 : (List.finRange 8).all (ledger0031.rawTestPair ranks0031 3)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0031 ranks0031 PriceChecks.Subtrees.rack0031_ok 3 (by kernel_check_true)

private theorem pairs4_0031 : (List.finRange 8).all (ledger0031.rawTestPair ranks0031 4)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0031 ranks0031 PriceChecks.Subtrees.rack0031_ok 4 (by kernel_check_true)

private theorem pairs5_0031 : (List.finRange 8).all (ledger0031.rawTestPair ranks0031 5)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0031 ranks0031 PriceChecks.Subtrees.rack0031_ok 5 (by kernel_check_true)

private theorem pairs6_0031 : (List.finRange 8).all (ledger0031.rawTestPair ranks0031 6)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0031 ranks0031 PriceChecks.Subtrees.rack0031_ok 6 (by kernel_check_true)

private theorem pairs7_0031 : (List.finRange 8).all (ledger0031.rawTestPair ranks0031 7)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0031 ranks0031 PriceChecks.Subtrees.rack0031_ok 7 (by kernel_check_true)

private theorem tail_0_0031 : ledger0031.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0031 : ledger0031.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0031 : ledger0031.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0031 : ledger0031.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0031 : ledger0031.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0031 : ledger0031.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0031 : ledger0031.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0031 : ledger0031.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0031 : ledger0031.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0031 : ledger0031.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0031 : ledger0031.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0031 : ledger0031.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0031 : ledger0031.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0031 : ledger0031.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0031 : ledger0031.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0031 : ledger0031.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0031 : ledger0031.searchHeader ranks0031=true :=
  ledger0031.header_of_parts ranks0031 checkedSlots0031
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0031.rawTestPair ranks0031 u)) pairs0_0031 pairs1_0031 pairs2_0031 pairs3_0031 pairs4_0031 pairs5_0031 pairs6_0031 pairs7_0031)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0031.tailWindow) tail_0_0031 tail_1_0031 tail_2_0031 tail_3_0031 tail_4_0031 tail_5_0031 tail_6_0031 tail_7_0031 tail_8_0031 tail_9_0031 tail_10_0031 tail_11_0031 tail_12_0031 tail_13_0031 tail_14_0031 tail_15_0031)

theorem covered0031 : ledger0031.Certificate :=
  ledger0031.certificate_search ranks0031 checkedHeader0031 PriceChecks.Subtrees.verified0031_0549

end Levine.BookPair.Verified.Endpoints
