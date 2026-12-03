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

private theorem ordered_0_0037 : ledger0037.sortedSlot ranks0037 0=true :=
  by kernel_check_true

private theorem ordered_1_0037 : ledger0037.sortedSlot ranks0037 1=true :=
  by kernel_check_true

private theorem ordered_2_0037 : ledger0037.sortedSlot ranks0037 2=true :=
  by kernel_check_true

private theorem ordered_3_0037 : ledger0037.sortedSlot ranks0037 3=true :=
  by kernel_check_true

private theorem ordered_4_0037 : ledger0037.sortedSlot ranks0037 4=true :=
  by kernel_check_true

private theorem ordered_5_0037 : ledger0037.sortedSlot ranks0037 5=true :=
  by kernel_check_true

private theorem ordered_6_0037 : ledger0037.sortedSlot ranks0037 6=true :=
  by kernel_check_true

private theorem ordered_7_0037 : ledger0037.sortedSlot ranks0037 7=true :=
  by kernel_check_true

private theorem names_0_0037 : ledger0037.coveredSlot ranks0037 0=true :=
  by kernel_check_true

private theorem names_1_0037 : ledger0037.coveredSlot ranks0037 1=true :=
  by kernel_check_true

private theorem names_2_0037 : ledger0037.coveredSlot ranks0037 2=true :=
  by kernel_check_true

private theorem names_3_0037 : ledger0037.coveredSlot ranks0037 3=true :=
  by kernel_check_true

private theorem names_4_0037 : ledger0037.coveredSlot ranks0037 4=true :=
  by kernel_check_true

private theorem names_5_0037 : ledger0037.coveredSlot ranks0037 5=true :=
  by kernel_check_true

private theorem names_6_0037 : ledger0037.coveredSlot ranks0037 6=true :=
  by kernel_check_true

private theorem names_7_0037 : ledger0037.coveredSlot ranks0037 7=true :=
  by kernel_check_true

private theorem checkedSlots0037 : ledger0037.slotChecks ranks0037=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0037.sortedSlot ranks0037 u && ledger0037.coveredSlot ranks0037 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0037,names_0_0037⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0037,names_1_0037⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0037,names_2_0037⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0037,names_3_0037⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0037,names_4_0037⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0037,names_5_0037⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0037,names_6_0037⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0037,names_7_0037⟩)

theorem covered0037 : ledger0037.Certificate :=
  ledger0037.certificate_fixed ranks0037 checkedSlots0037 (by decide +kernel)

end Levine.BookPair.Verified.Endpoints
