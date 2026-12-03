import Levine.BookPairPriceData.Part000
import Levine.BookPairPriceData.Part006
import Levine.BookPairPriceData.Part009
import Levine.BookPairPriceRankData.Part000
import Levine.BookPairPriceRankData.Part006
import Levine.BookPairPriceRankData.Part009
import Levine.BookPairPriceSlotChecks
import Levine.Quotient.CensusBoolean


namespace Levine.BookPair.Verified.Endpoints
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0021 : ledger0021.sortedSlot ranks0021 0=true :=
  by kernel_check_true

private theorem ordered_1_0021 : ledger0021.sortedSlot ranks0021 1=true :=
  by kernel_check_true

private theorem ordered_2_0021 : ledger0021.sortedSlot ranks0021 2=true :=
  by kernel_check_true

private theorem ordered_3_0021 : ledger0021.sortedSlot ranks0021 3=true :=
  by kernel_check_true

private theorem ordered_4_0021 : ledger0021.sortedSlot ranks0021 4=true :=
  by kernel_check_true

private theorem ordered_5_0021 : ledger0021.sortedSlot ranks0021 5=true :=
  by kernel_check_true

private theorem ordered_6_0021 : ledger0021.sortedSlot ranks0021 6=true :=
  by kernel_check_true

private theorem ordered_7_0021 : ledger0021.sortedSlot ranks0021 7=true :=
  by kernel_check_true

private theorem names_0_0021 : ledger0021.coveredSlot ranks0021 0=true :=
  by kernel_check_true

private theorem names_1_0021 : ledger0021.coveredSlot ranks0021 1=true :=
  by kernel_check_true

private theorem names_2_0021 : ledger0021.coveredSlot ranks0021 2=true :=
  by kernel_check_true

private theorem names_3_0021 : ledger0021.coveredSlot ranks0021 3=true :=
  by kernel_check_true

private theorem names_4_0021 : ledger0021.coveredSlot ranks0021 4=true :=
  by kernel_check_true

private theorem names_5_0021 : ledger0021.coveredSlot ranks0021 5=true :=
  by kernel_check_true

private theorem names_6_0021 : ledger0021.coveredSlot ranks0021 6=true :=
  by kernel_check_true

private theorem names_7_0021 : ledger0021.coveredSlot ranks0021 7=true :=
  by kernel_check_true

private theorem checkedSlots0021 : ledger0021.slotChecks ranks0021=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0021.sortedSlot ranks0021 u && ledger0021.coveredSlot ranks0021 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0021,names_0_0021⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0021,names_1_0021⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0021,names_2_0021⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0021,names_3_0021⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0021,names_4_0021⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0021,names_5_0021⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0021,names_6_0021⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0021,names_7_0021⟩)

theorem covered0021 : ledger0021.Certificate :=
  ledger0021.certificate_fixed ranks0021 checkedSlots0021 (by decide +kernel)

end Levine.BookPair.Verified.Endpoints
