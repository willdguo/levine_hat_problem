import Levine.BookPairPriceCheckParts.GroupedRow0015_01
import Levine.BookPairPriceData.Part005
import Levine.BookPairPriceData.Part007
import Levine.BookPairPriceData.Part008
import Levine.BookPairPriceRankData.Part005
import Levine.BookPairPriceRankData.Part007
import Levine.BookPairPriceRankData.Part008
import Levine.BookPairPriceSlotChecks
import Levine.BookPairRankedHeaders
import Levine.Quotient.CensusBoolean


namespace Levine.BookPair.Verified.Endpoints
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0015 : ledger0015.sortedSlot ranks0015 0=true :=
  by kernel_check_true

private theorem ordered_1_0015 : ledger0015.sortedSlot ranks0015 1=true :=
  by kernel_check_true

private theorem ordered_2_0015 : ledger0015.sortedSlot ranks0015 2=true :=
  by kernel_check_true

private theorem ordered_3_0015 : ledger0015.sortedSlot ranks0015 3=true :=
  by kernel_check_true

private theorem ordered_4_0015 : ledger0015.sortedSlot ranks0015 4=true :=
  by kernel_check_true

private theorem ordered_5_0015 : ledger0015.sortedSlot ranks0015 5=true :=
  by kernel_check_true

private theorem ordered_6_0015 : ledger0015.sortedSlot ranks0015 6=true :=
  by kernel_check_true

private theorem ordered_7_0015 : ledger0015.sortedSlot ranks0015 7=true :=
  by kernel_check_true

private theorem names_0_0015 : ledger0015.coveredSlot ranks0015 0=true :=
  by kernel_check_true

private theorem names_1_0015 : ledger0015.coveredSlot ranks0015 1=true :=
  by kernel_check_true

private theorem names_2_0015 : ledger0015.coveredSlot ranks0015 2=true :=
  by kernel_check_true

private theorem names_3_0015 : ledger0015.coveredSlot ranks0015 3=true :=
  by kernel_check_true

private theorem names_4_0015 : ledger0015.coveredSlot ranks0015 4=true :=
  by kernel_check_true

private theorem names_5_0015 : ledger0015.coveredSlot ranks0015 5=true :=
  by kernel_check_true

private theorem names_6_0015 : ledger0015.coveredSlot ranks0015 6=true :=
  by kernel_check_true

private theorem names_7_0015 : ledger0015.coveredSlot ranks0015 7=true :=
  by kernel_check_true

private theorem checkedSlots0015 : ledger0015.slotChecks ranks0015=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0015.sortedSlot ranks0015 u && ledger0015.coveredSlot ranks0015 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0015,names_0_0015⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0015,names_1_0015⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0015,names_2_0015⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0015,names_3_0015⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0015,names_4_0015⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0015,names_5_0015⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0015,names_6_0015⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0015,names_7_0015⟩)

private theorem pairs0_0015 : (List.finRange 8).all (ledger0015.rawTestPair ranks0015 0)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0015 ranks0015 PriceChecks.Subtrees.rack0015_ok 0 (by kernel_check_true)

private theorem pair1_2_0015 : ledger0015.rawTestPair ranks0015 1 2=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0015 ranks0015 PriceChecks.Subtrees.rack0015_ok 1 2 (by kernel_check_true)

private theorem pairs1_0015 : (List.finRange 8).all (ledger0015.rawTestPair ranks0015 1)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0015.rawTestPair ranks0015 1)
    (by decide +kernel) (by decide +kernel) pair1_2_0015 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pair2_3_0015 : ledger0015.rawTestPair ranks0015 2 3=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0015 ranks0015 PriceChecks.Subtrees.rack0015_ok 2 3 (by kernel_check_true)

private theorem pair2_4_0015 : ledger0015.rawTestPair ranks0015 2 4=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0015 ranks0015 PriceChecks.Subtrees.rack0015_ok 2 4 (by kernel_check_true)

private theorem pair2_5_0015 : ledger0015.rawTestPair ranks0015 2 5=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0015 ranks0015 PriceChecks.Subtrees.rack0015_ok 2 5 (by kernel_check_true)

private theorem pair2_6_0015 : ledger0015.rawTestPair ranks0015 2 6=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0015 ranks0015 PriceChecks.Subtrees.rack0015_ok 2 6 (by kernel_check_true)

private theorem pair2_7_0015 : ledger0015.rawTestPair ranks0015 2 7=true :=
  PriceSearch.ProgramReplay.pair_of_codes _ ledger0015 ranks0015 PriceChecks.Subtrees.rack0015_ok 2 7 (by kernel_check_true)

private theorem pairs2_0015 : (List.finRange 8).all (ledger0015.rawTestPair ranks0015 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0015.rawTestPair ranks0015 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0015 pair2_4_0015 pair2_5_0015 pair2_6_0015 pair2_7_0015

private theorem pairs3_0015 : (List.finRange 8).all (ledger0015.rawTestPair ranks0015 3)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0015 ranks0015 PriceChecks.Subtrees.rack0015_ok 3 (by kernel_check_true)

private theorem pairs4_0015 : (List.finRange 8).all (ledger0015.rawTestPair ranks0015 4)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0015 ranks0015 PriceChecks.Subtrees.rack0015_ok 4 (by kernel_check_true)

private theorem pairs5_0015 : (List.finRange 8).all (ledger0015.rawTestPair ranks0015 5)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0015 ranks0015 PriceChecks.Subtrees.rack0015_ok 5 (by kernel_check_true)

private theorem pairs6_0015 : (List.finRange 8).all (ledger0015.rawTestPair ranks0015 6)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0015 ranks0015 PriceChecks.Subtrees.rack0015_ok 6 (by kernel_check_true)

private theorem pairs7_0015 : (List.finRange 8).all (ledger0015.rawTestPair ranks0015 7)=true :=
  PriceSearch.ProgramReplay.pair_row_of_codes _ ledger0015 ranks0015 PriceChecks.Subtrees.rack0015_ok 7 (by kernel_check_true)

private theorem tail_0_0015 : ledger0015.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0015 : ledger0015.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0015 : ledger0015.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0015 : ledger0015.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0015 : ledger0015.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0015 : ledger0015.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0015 : ledger0015.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0015 : ledger0015.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0015 : ledger0015.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0015 : ledger0015.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0015 : ledger0015.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0015 : ledger0015.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0015 : ledger0015.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0015 : ledger0015.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0015 : ledger0015.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0015 : ledger0015.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0015 : ledger0015.searchHeader ranks0015=true :=
  ledger0015.header_of_parts ranks0015 checkedSlots0015
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0015.rawTestPair ranks0015 u)) pairs0_0015 pairs1_0015 pairs2_0015 pairs3_0015 pairs4_0015 pairs5_0015 pairs6_0015 pairs7_0015)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0015.tailWindow) tail_0_0015 tail_1_0015 tail_2_0015 tail_3_0015 tail_4_0015 tail_5_0015 tail_6_0015 tail_7_0015 tail_8_0015 tail_9_0015 tail_10_0015 tail_11_0015 tail_12_0015 tail_13_0015 tail_14_0015 tail_15_0015)

theorem covered0015 : ledger0015.Certificate :=
  ledger0015.certificate_search ranks0015 checkedHeader0015 PriceChecks.Subtrees.verified0015_0579

end Levine.BookPair.Verified.Endpoints
