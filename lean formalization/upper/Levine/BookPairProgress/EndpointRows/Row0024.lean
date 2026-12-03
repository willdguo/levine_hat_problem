import Levine.BookPairPriceCheckParts.GroupedRow0024_01
import Levine.BookPairPriceData.Part008
import Levine.BookPairPriceData.Part010
import Levine.BookPairPriceData.Part011
import Levine.BookPairPriceRankData.Part008
import Levine.BookPairPriceRankData.Part010
import Levine.BookPairPriceRankData.Part011
import Levine.BookPairPriceSlotChecks
import Levine.BookPairRankedHeaders
import Levine.Quotient.CensusBoolean


namespace Levine.BookPair.Verified.Endpoints
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0024 : ledger0024.sortedSlot ranks0024 0=true :=
  by kernel_check_true

private theorem ordered_1_0024 : ledger0024.sortedSlot ranks0024 1=true :=
  by kernel_check_true

private theorem ordered_2_0024 : ledger0024.sortedSlot ranks0024 2=true :=
  by kernel_check_true

private theorem ordered_3_0024 : ledger0024.sortedSlot ranks0024 3=true :=
  by kernel_check_true

private theorem ordered_4_0024 : ledger0024.sortedSlot ranks0024 4=true :=
  by kernel_check_true

private theorem ordered_5_0024 : ledger0024.sortedSlot ranks0024 5=true :=
  by kernel_check_true

private theorem ordered_6_0024 : ledger0024.sortedSlot ranks0024 6=true :=
  by kernel_check_true

private theorem ordered_7_0024 : ledger0024.sortedSlot ranks0024 7=true :=
  by kernel_check_true

private theorem names_0_0024 : ledger0024.coveredSlot ranks0024 0=true :=
  by kernel_check_true

private theorem names_1_0024 : ledger0024.coveredSlot ranks0024 1=true :=
  by kernel_check_true

private theorem names_2_0024 : ledger0024.coveredSlot ranks0024 2=true :=
  by kernel_check_true

private theorem names_3_0024 : ledger0024.coveredSlot ranks0024 3=true :=
  by kernel_check_true

private theorem names_4_0024 : ledger0024.coveredSlot ranks0024 4=true :=
  by kernel_check_true

private theorem names_5_0024 : ledger0024.coveredSlot ranks0024 5=true :=
  by kernel_check_true

private theorem names_6_0024 : ledger0024.coveredSlot ranks0024 6=true :=
  by kernel_check_true

private theorem names_7_0024 : ledger0024.coveredSlot ranks0024 7=true :=
  by kernel_check_true

private theorem checkedSlots0024 : ledger0024.slotChecks ranks0024=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0024.sortedSlot ranks0024 u && ledger0024.coveredSlot ranks0024 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0024,names_0_0024⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0024,names_1_0024⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0024,names_2_0024⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0024,names_3_0024⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0024,names_4_0024⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0024,names_5_0024⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0024,names_6_0024⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0024,names_7_0024⟩)

private theorem pair0_2_0024 : ledger0024.rawTestPair ranks0024 0 2=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0024 ranks0024 PriceChecks.Subtrees.rack0024_ok 0 2 (by kernel_check_true)

private theorem pair0_3_0024 : ledger0024.rawTestPair ranks0024 0 3=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0024 ranks0024 PriceChecks.Subtrees.rack0024_ok 0 3 (by kernel_check_true)

private theorem pair0_4_0024 : ledger0024.rawTestPair ranks0024 0 4=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0024 ranks0024 PriceChecks.Subtrees.rack0024_ok 0 4 (by kernel_check_true)

private theorem pair0_5_0024 : ledger0024.rawTestPair ranks0024 0 5=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0024 ranks0024 PriceChecks.Subtrees.rack0024_ok 0 5 (by kernel_check_true)

private theorem pair0_6_0024 : ledger0024.rawTestPair ranks0024 0 6=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0024 ranks0024 PriceChecks.Subtrees.rack0024_ok 0 6 (by kernel_check_true)

private theorem pair0_7_0024 : ledger0024.rawTestPair ranks0024 0 7=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0024 ranks0024 PriceChecks.Subtrees.rack0024_ok 0 7 (by kernel_check_true)

private theorem pairs0_0024 : (List.finRange 8).all (ledger0024.rawTestPair ranks0024 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0024.rawTestPair ranks0024 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0024 pair0_3_0024 pair0_4_0024 pair0_5_0024 pair0_6_0024 pair0_7_0024

private theorem pairs1_0024 : (List.finRange 8).all (ledger0024.rawTestPair ranks0024 1)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0024 ranks0024 PriceChecks.Subtrees.rack0024_ok 1 (by kernel_check_true)

private theorem pairs2_0024 : (List.finRange 8).all (ledger0024.rawTestPair ranks0024 2)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0024 ranks0024 PriceChecks.Subtrees.rack0024_ok 2 (by kernel_check_true)

private theorem pairs3_0024 : (List.finRange 8).all (ledger0024.rawTestPair ranks0024 3)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0024 ranks0024 PriceChecks.Subtrees.rack0024_ok 3 (by kernel_check_true)

private theorem pairs4_0024 : (List.finRange 8).all (ledger0024.rawTestPair ranks0024 4)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0024 ranks0024 PriceChecks.Subtrees.rack0024_ok 4 (by kernel_check_true)

private theorem pairs5_0024 : (List.finRange 8).all (ledger0024.rawTestPair ranks0024 5)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0024 ranks0024 PriceChecks.Subtrees.rack0024_ok 5 (by kernel_check_true)

private theorem pairs6_0024 : (List.finRange 8).all (ledger0024.rawTestPair ranks0024 6)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0024 ranks0024 PriceChecks.Subtrees.rack0024_ok 6 (by kernel_check_true)

private theorem pairs7_0024 : (List.finRange 8).all (ledger0024.rawTestPair ranks0024 7)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0024 ranks0024 PriceChecks.Subtrees.rack0024_ok 7 (by kernel_check_true)

private theorem tail_0_0024 : ledger0024.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0024 : ledger0024.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0024 : ledger0024.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0024 : ledger0024.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0024 : ledger0024.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0024 : ledger0024.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0024 : ledger0024.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0024 : ledger0024.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0024 : ledger0024.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0024 : ledger0024.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0024 : ledger0024.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0024 : ledger0024.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0024 : ledger0024.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0024 : ledger0024.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0024 : ledger0024.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0024 : ledger0024.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0024 : ledger0024.searchHeader ranks0024=true :=
  ledger0024.header_of_parts ranks0024 checkedSlots0024
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0024.rawTestPair ranks0024 u)) pairs0_0024 pairs1_0024 pairs2_0024 pairs3_0024 pairs4_0024 pairs5_0024 pairs6_0024 pairs7_0024)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0024.tailWindow) tail_0_0024 tail_1_0024 tail_2_0024 tail_3_0024 tail_4_0024 tail_5_0024 tail_6_0024 tail_7_0024 tail_8_0024 tail_9_0024 tail_10_0024 tail_11_0024 tail_12_0024 tail_13_0024 tail_14_0024 tail_15_0024)

theorem covered0024 : ledger0024.Certificate :=
  ledger0024.certificate_search ranks0024 checkedHeader0024 PriceChecks.Subtrees.verified0024_0579

end Levine.BookPair.Verified.Endpoints
