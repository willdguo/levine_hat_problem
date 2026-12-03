import Levine.BookPairPriceData.Part043
import Levine.BookPairPriceSlotChecks
import Levine.BookPairPriceRankData.Part043

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1016 : ledger1016.sortedSlot ranks1016 0=true :=
  by decide +kernel

private theorem ordered_1_1016 : ledger1016.sortedSlot ranks1016 1=true :=
  by decide +kernel

private theorem ordered_2_1016 : ledger1016.sortedSlot ranks1016 2=true :=
  by decide +kernel

private theorem ordered_3_1016 : ledger1016.sortedSlot ranks1016 3=true :=
  by decide +kernel

private theorem ordered_4_1016 : ledger1016.sortedSlot ranks1016 4=true :=
  by decide +kernel

private theorem ordered_5_1016 : ledger1016.sortedSlot ranks1016 5=true :=
  by decide +kernel

private theorem ordered_6_1016 : ledger1016.sortedSlot ranks1016 6=true :=
  by decide +kernel

private theorem ordered_7_1016 : ledger1016.sortedSlot ranks1016 7=true :=
  by decide +kernel

private theorem names_0_1016 : ledger1016.coveredSlot ranks1016 0=true :=
  by decide +kernel

private theorem names_1_1016 : ledger1016.coveredSlot ranks1016 1=true :=
  by decide +kernel

private theorem names_2_1016 : ledger1016.coveredSlot ranks1016 2=true :=
  by decide +kernel

private theorem names_3_1016 : ledger1016.coveredSlot ranks1016 3=true :=
  by decide +kernel

private theorem names_4_1016 : ledger1016.coveredSlot ranks1016 4=true :=
  by decide +kernel

private theorem names_5_1016 : ledger1016.coveredSlot ranks1016 5=true :=
  by decide +kernel

private theorem names_6_1016 : ledger1016.coveredSlot ranks1016 6=true :=
  by decide +kernel

private theorem names_7_1016 : ledger1016.coveredSlot ranks1016 7=true :=
  by decide +kernel

private theorem checkedSlots1016 : ledger1016.slotChecks ranks1016=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1016.sortedSlot ranks1016 u && ledger1016.coveredSlot ranks1016 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1016,names_0_1016⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1016,names_1_1016⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1016,names_2_1016⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1016,names_3_1016⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1016,names_4_1016⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1016,names_5_1016⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1016,names_6_1016⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1016,names_7_1016⟩)

theorem covered1016 : ledger1016.Certificate :=
  ledger1016.certificate_fixed ranks1016 checkedSlots1016 (by decide +kernel)

private theorem ordered_0_1018 : ledger1018.sortedSlot ranks1018 0=true :=
  by decide +kernel

private theorem ordered_1_1018 : ledger1018.sortedSlot ranks1018 1=true :=
  by decide +kernel

private theorem ordered_2_1018 : ledger1018.sortedSlot ranks1018 2=true :=
  by decide +kernel

private theorem ordered_3_1018 : ledger1018.sortedSlot ranks1018 3=true :=
  by decide +kernel

private theorem ordered_4_1018 : ledger1018.sortedSlot ranks1018 4=true :=
  by decide +kernel

private theorem ordered_5_1018 : ledger1018.sortedSlot ranks1018 5=true :=
  by decide +kernel

private theorem ordered_6_1018 : ledger1018.sortedSlot ranks1018 6=true :=
  by decide +kernel

private theorem ordered_7_1018 : ledger1018.sortedSlot ranks1018 7=true :=
  by decide +kernel

private theorem names_0_1018 : ledger1018.coveredSlot ranks1018 0=true :=
  by decide +kernel

private theorem names_1_1018 : ledger1018.coveredSlot ranks1018 1=true :=
  by decide +kernel

private theorem names_2_1018 : ledger1018.coveredSlot ranks1018 2=true :=
  by decide +kernel

private theorem names_3_1018 : ledger1018.coveredSlot ranks1018 3=true :=
  by decide +kernel

private theorem names_4_1018 : ledger1018.coveredSlot ranks1018 4=true :=
  by decide +kernel

private theorem names_5_1018 : ledger1018.coveredSlot ranks1018 5=true :=
  by decide +kernel

private theorem names_6_1018 : ledger1018.coveredSlot ranks1018 6=true :=
  by decide +kernel

private theorem names_7_1018 : ledger1018.coveredSlot ranks1018 7=true :=
  by decide +kernel

private theorem checkedSlots1018 : ledger1018.slotChecks ranks1018=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1018.sortedSlot ranks1018 u && ledger1018.coveredSlot ranks1018 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1018,names_0_1018⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1018,names_1_1018⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1018,names_2_1018⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1018,names_3_1018⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1018,names_4_1018⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1018,names_5_1018⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1018,names_6_1018⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1018,names_7_1018⟩)

theorem covered1018 : ledger1018.Certificate :=
  ledger1018.certificate_fixed ranks1018 checkedSlots1018 (by decide +kernel)

private theorem ordered_0_1012 : ledger1012.sortedSlot ranks1012 0=true :=
  by decide +kernel

private theorem ordered_1_1012 : ledger1012.sortedSlot ranks1012 1=true :=
  by decide +kernel

private theorem ordered_2_1012 : ledger1012.sortedSlot ranks1012 2=true :=
  by decide +kernel

private theorem ordered_3_1012 : ledger1012.sortedSlot ranks1012 3=true :=
  by decide +kernel

private theorem ordered_4_1012 : ledger1012.sortedSlot ranks1012 4=true :=
  by decide +kernel

private theorem ordered_5_1012 : ledger1012.sortedSlot ranks1012 5=true :=
  by decide +kernel

private theorem ordered_6_1012 : ledger1012.sortedSlot ranks1012 6=true :=
  by decide +kernel

private theorem ordered_7_1012 : ledger1012.sortedSlot ranks1012 7=true :=
  by decide +kernel

private theorem names_0_1012 : ledger1012.coveredSlot ranks1012 0=true :=
  by decide +kernel

private theorem names_1_1012 : ledger1012.coveredSlot ranks1012 1=true :=
  by decide +kernel

private theorem names_2_1012 : ledger1012.coveredSlot ranks1012 2=true :=
  by decide +kernel

private theorem names_3_1012 : ledger1012.coveredSlot ranks1012 3=true :=
  by decide +kernel

private theorem names_4_1012 : ledger1012.coveredSlot ranks1012 4=true :=
  by decide +kernel

private theorem names_5_1012 : ledger1012.coveredSlot ranks1012 5=true :=
  by decide +kernel

private theorem names_6_1012 : ledger1012.coveredSlot ranks1012 6=true :=
  by decide +kernel

private theorem names_7_1012 : ledger1012.coveredSlot ranks1012 7=true :=
  by decide +kernel

private theorem checkedSlots1012 : ledger1012.slotChecks ranks1012=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1012.sortedSlot ranks1012 u && ledger1012.coveredSlot ranks1012 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1012,names_0_1012⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1012,names_1_1012⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1012,names_2_1012⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1012,names_3_1012⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1012,names_4_1012⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1012,names_5_1012⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1012,names_6_1012⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1012,names_7_1012⟩)

theorem covered1012 : ledger1012.Certificate :=
  ledger1012.certificate_fixed ranks1012 checkedSlots1012 (by decide +kernel)

private theorem ordered_0_1013 : ledger1013.sortedSlot ranks1013 0=true :=
  by decide +kernel

private theorem ordered_1_1013 : ledger1013.sortedSlot ranks1013 1=true :=
  by decide +kernel

private theorem ordered_2_1013 : ledger1013.sortedSlot ranks1013 2=true :=
  by decide +kernel

private theorem ordered_3_1013 : ledger1013.sortedSlot ranks1013 3=true :=
  by decide +kernel

private theorem ordered_4_1013 : ledger1013.sortedSlot ranks1013 4=true :=
  by decide +kernel

private theorem ordered_5_1013 : ledger1013.sortedSlot ranks1013 5=true :=
  by decide +kernel

private theorem ordered_6_1013 : ledger1013.sortedSlot ranks1013 6=true :=
  by decide +kernel

private theorem ordered_7_1013 : ledger1013.sortedSlot ranks1013 7=true :=
  by decide +kernel

private theorem names_0_1013 : ledger1013.coveredSlot ranks1013 0=true :=
  by decide +kernel

private theorem names_1_1013 : ledger1013.coveredSlot ranks1013 1=true :=
  by decide +kernel

private theorem names_2_1013 : ledger1013.coveredSlot ranks1013 2=true :=
  by decide +kernel

private theorem names_3_1013 : ledger1013.coveredSlot ranks1013 3=true :=
  by decide +kernel

private theorem names_4_1013 : ledger1013.coveredSlot ranks1013 4=true :=
  by decide +kernel

private theorem names_5_1013 : ledger1013.coveredSlot ranks1013 5=true :=
  by decide +kernel

private theorem names_6_1013 : ledger1013.coveredSlot ranks1013 6=true :=
  by decide +kernel

private theorem names_7_1013 : ledger1013.coveredSlot ranks1013 7=true :=
  by decide +kernel

private theorem checkedSlots1013 : ledger1013.slotChecks ranks1013=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1013.sortedSlot ranks1013 u && ledger1013.coveredSlot ranks1013 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1013,names_0_1013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1013,names_1_1013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1013,names_2_1013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1013,names_3_1013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1013,names_4_1013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1013,names_5_1013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1013,names_6_1013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1013,names_7_1013⟩)

theorem covered1013 : ledger1013.Certificate :=
  ledger1013.certificate_fixed ranks1013 checkedSlots1013 (by decide +kernel)

private theorem ordered_0_1011 : ledger1011.sortedSlot ranks1011 0=true :=
  by decide +kernel

private theorem ordered_1_1011 : ledger1011.sortedSlot ranks1011 1=true :=
  by decide +kernel

private theorem ordered_2_1011 : ledger1011.sortedSlot ranks1011 2=true :=
  by decide +kernel

private theorem ordered_3_1011 : ledger1011.sortedSlot ranks1011 3=true :=
  by decide +kernel

private theorem ordered_4_1011 : ledger1011.sortedSlot ranks1011 4=true :=
  by decide +kernel

private theorem ordered_5_1011 : ledger1011.sortedSlot ranks1011 5=true :=
  by decide +kernel

private theorem ordered_6_1011 : ledger1011.sortedSlot ranks1011 6=true :=
  by decide +kernel

private theorem ordered_7_1011 : ledger1011.sortedSlot ranks1011 7=true :=
  by decide +kernel

private theorem names_0_1011 : ledger1011.coveredSlot ranks1011 0=true :=
  by decide +kernel

private theorem names_1_1011 : ledger1011.coveredSlot ranks1011 1=true :=
  by decide +kernel

private theorem names_2_1011 : ledger1011.coveredSlot ranks1011 2=true :=
  by decide +kernel

private theorem names_3_1011 : ledger1011.coveredSlot ranks1011 3=true :=
  by decide +kernel

private theorem names_4_1011 : ledger1011.coveredSlot ranks1011 4=true :=
  by decide +kernel

private theorem names_5_1011 : ledger1011.coveredSlot ranks1011 5=true :=
  by decide +kernel

private theorem names_6_1011 : ledger1011.coveredSlot ranks1011 6=true :=
  by decide +kernel

private theorem names_7_1011 : ledger1011.coveredSlot ranks1011 7=true :=
  by decide +kernel

private theorem checkedSlots1011 : ledger1011.slotChecks ranks1011=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1011.sortedSlot ranks1011 u && ledger1011.coveredSlot ranks1011 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1011,names_0_1011⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1011,names_1_1011⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1011,names_2_1011⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1011,names_3_1011⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1011,names_4_1011⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1011,names_5_1011⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1011,names_6_1011⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1011,names_7_1011⟩)

theorem covered1011 : ledger1011.Certificate :=
  ledger1011.certificate_fixed ranks1011 checkedSlots1011 (by decide +kernel)

end Levine.BookPair.PriceChecks
