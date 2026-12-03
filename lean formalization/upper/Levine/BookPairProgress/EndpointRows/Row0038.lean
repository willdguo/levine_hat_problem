import Levine.BookPairPriceData.Part013
import Levine.BookPairPriceData.Part015
import Levine.BookPairPriceData.Part022
import Levine.BookPairPriceRankData.Part013
import Levine.BookPairPriceRankData.Part015
import Levine.BookPairPriceRankData.Part022
import Levine.BookPairPriceSlotChecks
import Levine.Quotient.CensusBoolean


namespace Levine.BookPair.Verified.Endpoints
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0038 : ledger0038.sortedSlot ranks0038 0=true :=
  by kernel_check_true

private theorem ordered_1_0038 : ledger0038.sortedSlot ranks0038 1=true :=
  by kernel_check_true

private theorem ordered_2_0038 : ledger0038.sortedSlot ranks0038 2=true :=
  by kernel_check_true

private theorem ordered_3_0038 : ledger0038.sortedSlot ranks0038 3=true :=
  by kernel_check_true

private theorem ordered_4_0038 : ledger0038.sortedSlot ranks0038 4=true :=
  by kernel_check_true

private theorem ordered_5_0038 : ledger0038.sortedSlot ranks0038 5=true :=
  by kernel_check_true

private theorem ordered_6_0038 : ledger0038.sortedSlot ranks0038 6=true :=
  by kernel_check_true

private theorem ordered_7_0038 : ledger0038.sortedSlot ranks0038 7=true :=
  by kernel_check_true

private theorem names_0_0038 : ledger0038.coveredSlot ranks0038 0=true :=
  by kernel_check_true

private theorem names_1_0038 : ledger0038.coveredSlot ranks0038 1=true :=
  by kernel_check_true

private theorem names_2_0038 : ledger0038.coveredSlot ranks0038 2=true :=
  by kernel_check_true

private theorem names_3_0038 : ledger0038.coveredSlot ranks0038 3=true :=
  by kernel_check_true

private theorem names_4_0038 : ledger0038.coveredSlot ranks0038 4=true :=
  by kernel_check_true

private theorem names_5_0038 : ledger0038.coveredSlot ranks0038 5=true :=
  by kernel_check_true

private theorem names_6_0038 : ledger0038.coveredSlot ranks0038 6=true :=
  by kernel_check_true

private theorem names_7_0038 : ledger0038.coveredSlot ranks0038 7=true :=
  by kernel_check_true

private theorem checkedSlots0038 : ledger0038.slotChecks ranks0038=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0038.sortedSlot ranks0038 u && ledger0038.coveredSlot ranks0038 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0038,names_0_0038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0038,names_1_0038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0038,names_2_0038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0038,names_3_0038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0038,names_4_0038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0038,names_5_0038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0038,names_6_0038⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0038,names_7_0038⟩)

theorem covered0038 : ledger0038.Certificate :=
  ledger0038.certificate_fixed ranks0038 checkedSlots0038 (by decide +kernel)

end Levine.BookPair.Verified.Endpoints
