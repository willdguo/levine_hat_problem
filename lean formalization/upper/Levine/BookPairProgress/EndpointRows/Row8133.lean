import Levine.BookPairPriceCheckParts.GroupedRow8133_02
import Levine.BookPairPriceData.Part067
import Levine.BookPairPriceData.Part068
import Levine.BookPairPriceData.Part071
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part067
import Levine.BookPairPriceRankData.Part068
import Levine.BookPairPriceRankData.Part071
import Levine.BookPairPriceSlotChecks
import Levine.BookPairRankedHeaders
import Levine.Quotient.CensusBoolean


namespace Levine.BookPair.Verified.Endpoints
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8133 : ledger8133.sortedSlot ranks8133 0=true :=
  by kernel_check_true

private theorem ordered_1_8133 : ledger8133.sortedSlot ranks8133 1=true :=
  by kernel_check_true

private theorem ordered_2_8133 : ledger8133.sortedSlot ranks8133 2=true :=
  by kernel_check_true

private theorem ordered_3_8133 : ledger8133.sortedSlot ranks8133 3=true :=
  by kernel_check_true

private theorem ordered_4_8133 : ledger8133.sortedSlot ranks8133 4=true :=
  by kernel_check_true

private theorem ordered_5_8133 : ledger8133.sortedSlot ranks8133 5=true :=
  by kernel_check_true

private theorem ordered_6_8133 : ledger8133.sortedSlot ranks8133 6=true :=
  by kernel_check_true

private theorem ordered_7_8133 : ledger8133.sortedSlot ranks8133 7=true :=
  by kernel_check_true

private theorem names_0_8133 : ledger8133.coveredSlot ranks8133 0=true :=
  by kernel_check_true

private theorem names_1_8133 : ledger8133.coveredSlot ranks8133 1=true :=
  by kernel_check_true

private theorem names_2_8133 : ledger8133.coveredSlot ranks8133 2=true :=
  by kernel_check_true

private theorem names_3_8133 : ledger8133.coveredSlot ranks8133 3=true :=
  by kernel_check_true

private theorem names_4_8133 : ledger8133.coveredSlot ranks8133 4=true :=
  by kernel_check_true

private theorem names_5_8133 : ledger8133.coveredSlot ranks8133 5=true :=
  by kernel_check_true

private theorem names_6_8133 : ledger8133.coveredSlot ranks8133 6=true :=
  by kernel_check_true

private theorem names_7_8133 : ledger8133.coveredSlot ranks8133 7=true :=
  by kernel_check_true

private theorem checkedSlots8133 : ledger8133.slotChecks ranks8133=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8133.sortedSlot ranks8133 u && ledger8133.coveredSlot ranks8133 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8133,names_0_8133⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8133,names_1_8133⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8133,names_2_8133⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8133,names_3_8133⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8133,names_4_8133⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8133,names_5_8133⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8133,names_6_8133⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8133,names_7_8133⟩)

private theorem pair0_1_8133 : ledger8133.rawTestPair ranks8133 0 1=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8133 ranks8133 PriceChecks.Subtrees.rack8133_ok 0 1 (by kernel_check_true)

private theorem pair0_2_8133 : ledger8133.rawTestPair ranks8133 0 2=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8133 ranks8133 PriceChecks.Subtrees.rack8133_ok 0 2 (by kernel_check_true)

private theorem pair0_3_8133 : ledger8133.rawTestPair ranks8133 0 3=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8133 ranks8133 PriceChecks.Subtrees.rack8133_ok 0 3 (by kernel_check_true)

private theorem pair0_4_8133 : ledger8133.rawTestPair ranks8133 0 4=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8133 ranks8133 PriceChecks.Subtrees.rack8133_ok 0 4 (by kernel_check_true)

private theorem pair0_5_8133 : ledger8133.rawTestPair ranks8133 0 5=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8133 ranks8133 PriceChecks.Subtrees.rack8133_ok 0 5 (by kernel_check_true)

private theorem pair0_6_8133 : ledger8133.rawTestPair ranks8133 0 6=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8133 ranks8133 PriceChecks.Subtrees.rack8133_ok 0 6 (by kernel_check_true)

private theorem pair0_7_8133 : ledger8133.rawTestPair ranks8133 0 7=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger8133 ranks8133 PriceChecks.Subtrees.rack8133_ok 0 7 (by kernel_check_true)

private theorem pairs0_8133 : (List.finRange 8).all (ledger8133.rawTestPair ranks8133 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8133.rawTestPair ranks8133 0)
    (by decide +kernel) pair0_1_8133 pair0_2_8133 pair0_3_8133 pair0_4_8133 pair0_5_8133 pair0_6_8133 pair0_7_8133

private theorem pairs1_8133 : (List.finRange 8).all (ledger8133.rawTestPair ranks8133 1)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8133 ranks8133 PriceChecks.Subtrees.rack8133_ok 1 (by kernel_check_true)

private theorem pairs2_8133 : (List.finRange 8).all (ledger8133.rawTestPair ranks8133 2)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8133 ranks8133 PriceChecks.Subtrees.rack8133_ok 2 (by kernel_check_true)

private theorem pairs3_8133 : (List.finRange 8).all (ledger8133.rawTestPair ranks8133 3)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8133 ranks8133 PriceChecks.Subtrees.rack8133_ok 3 (by kernel_check_true)

private theorem pairs4_8133 : (List.finRange 8).all (ledger8133.rawTestPair ranks8133 4)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8133 ranks8133 PriceChecks.Subtrees.rack8133_ok 4 (by kernel_check_true)

private theorem pairs5_8133 : (List.finRange 8).all (ledger8133.rawTestPair ranks8133 5)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8133 ranks8133 PriceChecks.Subtrees.rack8133_ok 5 (by kernel_check_true)

private theorem pairs6_8133 : (List.finRange 8).all (ledger8133.rawTestPair ranks8133 6)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8133 ranks8133 PriceChecks.Subtrees.rack8133_ok 6 (by kernel_check_true)

private theorem pairs7_8133 : (List.finRange 8).all (ledger8133.rawTestPair ranks8133 7)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger8133 ranks8133 PriceChecks.Subtrees.rack8133_ok 7 (by kernel_check_true)

private theorem tail_0_8133 : ledger8133.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8133 : ledger8133.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8133 : ledger8133.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8133 : ledger8133.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8133 : ledger8133.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8133 : ledger8133.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8133 : ledger8133.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8133 : ledger8133.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8133 : ledger8133.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8133 : ledger8133.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8133 : ledger8133.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8133 : ledger8133.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8133 : ledger8133.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8133 : ledger8133.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8133 : ledger8133.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8133 : ledger8133.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8133 : ledger8133.searchHeader ranks8133=true :=
  ledger8133.header_of_parts ranks8133 checkedSlots8133
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8133.rawTestPair ranks8133 u)) pairs0_8133 pairs1_8133 pairs2_8133 pairs3_8133 pairs4_8133 pairs5_8133 pairs6_8133 pairs7_8133)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8133.tailWindow) tail_0_8133 tail_1_8133 tail_2_8133 tail_3_8133 tail_4_8133 tail_5_8133 tail_6_8133 tail_7_8133 tail_8_8133 tail_9_8133 tail_10_8133 tail_11_8133 tail_12_8133 tail_13_8133 tail_14_8133 tail_15_8133)

theorem covered8133 : ledger8133.Certificate :=
  ledger8133.certificate_search ranks8133 checkedHeader8133 PriceChecks.Subtrees.verified8133_1290

end Levine.BookPair.Verified.Endpoints
