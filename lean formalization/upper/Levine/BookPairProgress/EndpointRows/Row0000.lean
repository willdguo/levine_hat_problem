import Levine.BookPairPriceCheckParts.GroupedRow0000_02
import Levine.BookPairPriceData.Part000
import Levine.BookPairPriceData.Part006
import Levine.BookPairPriceData.Part009
import Levine.BookPairPriceRankData.Part000
import Levine.BookPairPriceRankData.Part006
import Levine.BookPairPriceRankData.Part009
import Levine.BookPairPriceSlotChecks
import Levine.BookPairRankedHeaders
import Levine.Quotient.CensusBoolean


namespace Levine.BookPair.Verified.Endpoints
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0000 : ledger0000.sortedSlot ranks0000 0=true :=
  by kernel_check_true

private theorem ordered_1_0000 : ledger0000.sortedSlot ranks0000 1=true :=
  by kernel_check_true

private theorem ordered_2_0000 : ledger0000.sortedSlot ranks0000 2=true :=
  by kernel_check_true

private theorem ordered_3_0000 : ledger0000.sortedSlot ranks0000 3=true :=
  by kernel_check_true

private theorem ordered_4_0000 : ledger0000.sortedSlot ranks0000 4=true :=
  by kernel_check_true

private theorem ordered_5_0000 : ledger0000.sortedSlot ranks0000 5=true :=
  by kernel_check_true

private theorem ordered_6_0000 : ledger0000.sortedSlot ranks0000 6=true :=
  by kernel_check_true

private theorem ordered_7_0000 : ledger0000.sortedSlot ranks0000 7=true :=
  by kernel_check_true

private theorem names_0_0000 : ledger0000.coveredSlot ranks0000 0=true :=
  by kernel_check_true

private theorem names_1_0000 : ledger0000.coveredSlot ranks0000 1=true :=
  by kernel_check_true

private theorem names_2_0000 : ledger0000.coveredSlot ranks0000 2=true :=
  by kernel_check_true

private theorem names_3_0000 : ledger0000.coveredSlot ranks0000 3=true :=
  by kernel_check_true

private theorem names_4_0000 : ledger0000.coveredSlot ranks0000 4=true :=
  by kernel_check_true

private theorem names_5_0000 : ledger0000.coveredSlot ranks0000 5=true :=
  by kernel_check_true

private theorem names_6_0000 : ledger0000.coveredSlot ranks0000 6=true :=
  by kernel_check_true

private theorem names_7_0000 : ledger0000.coveredSlot ranks0000 7=true :=
  by kernel_check_true

private theorem checkedSlots0000 : ledger0000.slotChecks ranks0000=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0000.sortedSlot ranks0000 u && ledger0000.coveredSlot ranks0000 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0000,names_0_0000⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0000,names_1_0000⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0000,names_2_0000⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0000,names_3_0000⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0000,names_4_0000⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0000,names_5_0000⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0000,names_6_0000⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0000,names_7_0000⟩)

private theorem pair0_1_0000 : ledger0000.rawTestPair ranks0000 0 1=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0000 ranks0000 PriceChecks.Subtrees.rack0000_ok 0 1 (by kernel_check_true)

private theorem pair0_2_0000 : ledger0000.rawTestPair ranks0000 0 2=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0000 ranks0000 PriceChecks.Subtrees.rack0000_ok 0 2 (by kernel_check_true)

private theorem pair0_3_0000 : ledger0000.rawTestPair ranks0000 0 3=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0000 ranks0000 PriceChecks.Subtrees.rack0000_ok 0 3 (by kernel_check_true)

private theorem pair0_4_0000 : ledger0000.rawTestPair ranks0000 0 4=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0000 ranks0000 PriceChecks.Subtrees.rack0000_ok 0 4 (by kernel_check_true)

private theorem pair0_5_0000 : ledger0000.rawTestPair ranks0000 0 5=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0000 ranks0000 PriceChecks.Subtrees.rack0000_ok 0 5 (by kernel_check_true)

private theorem pair0_6_0000 : ledger0000.rawTestPair ranks0000 0 6=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0000 ranks0000 PriceChecks.Subtrees.rack0000_ok 0 6 (by kernel_check_true)

private theorem pair0_7_0000 : ledger0000.rawTestPair ranks0000 0 7=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0000 ranks0000 PriceChecks.Subtrees.rack0000_ok 0 7 (by kernel_check_true)

private theorem pairs0_0000 : (List.finRange 8).all (ledger0000.rawTestPair ranks0000 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0000.rawTestPair ranks0000 0)
    (by decide +kernel) pair0_1_0000 pair0_2_0000 pair0_3_0000 pair0_4_0000 pair0_5_0000 pair0_6_0000 pair0_7_0000

private theorem pairs1_0000 : (List.finRange 8).all (ledger0000.rawTestPair ranks0000 1)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0000 ranks0000 PriceChecks.Subtrees.rack0000_ok 1 (by kernel_check_true)

private theorem pairs2_0000 : (List.finRange 8).all (ledger0000.rawTestPair ranks0000 2)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0000 ranks0000 PriceChecks.Subtrees.rack0000_ok 2 (by kernel_check_true)

private theorem pairs3_0000 : (List.finRange 8).all (ledger0000.rawTestPair ranks0000 3)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0000 ranks0000 PriceChecks.Subtrees.rack0000_ok 3 (by kernel_check_true)

private theorem pairs4_0000 : (List.finRange 8).all (ledger0000.rawTestPair ranks0000 4)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0000 ranks0000 PriceChecks.Subtrees.rack0000_ok 4 (by kernel_check_true)

private theorem pairs5_0000 : (List.finRange 8).all (ledger0000.rawTestPair ranks0000 5)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0000 ranks0000 PriceChecks.Subtrees.rack0000_ok 5 (by kernel_check_true)

private theorem pairs6_0000 : (List.finRange 8).all (ledger0000.rawTestPair ranks0000 6)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0000 ranks0000 PriceChecks.Subtrees.rack0000_ok 6 (by kernel_check_true)

private theorem pairs7_0000 : (List.finRange 8).all (ledger0000.rawTestPair ranks0000 7)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0000 ranks0000 PriceChecks.Subtrees.rack0000_ok 7 (by kernel_check_true)

private theorem tail_0_0000 : ledger0000.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0000 : ledger0000.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0000 : ledger0000.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0000 : ledger0000.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0000 : ledger0000.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0000 : ledger0000.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0000 : ledger0000.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0000 : ledger0000.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0000 : ledger0000.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0000 : ledger0000.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0000 : ledger0000.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0000 : ledger0000.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0000 : ledger0000.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0000 : ledger0000.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0000 : ledger0000.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0000 : ledger0000.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0000 : ledger0000.searchHeader ranks0000=true :=
  ledger0000.header_of_parts ranks0000 checkedSlots0000
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0000.rawTestPair ranks0000 u)) pairs0_0000 pairs1_0000 pairs2_0000 pairs3_0000 pairs4_0000 pairs5_0000 pairs6_0000 pairs7_0000)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0000.tailWindow) tail_0_0000 tail_1_0000 tail_2_0000 tail_3_0000 tail_4_0000 tail_5_0000 tail_6_0000 tail_7_0000 tail_8_0000 tail_9_0000 tail_10_0000 tail_11_0000 tail_12_0000 tail_13_0000 tail_14_0000 tail_15_0000)

theorem covered0000 : ledger0000.Certificate :=
  ledger0000.certificate_search ranks0000 checkedHeader0000 PriceChecks.Subtrees.verified0000_1305

end Levine.BookPair.Verified.Endpoints
