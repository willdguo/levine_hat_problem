import Levine.BookPairPriceData.Part050
import Levine.BookPairPriceSlotChecks
import Levine.BookPairPriceRankData.Part050

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_1410 : ledger1410.sortedSlot ranks1410 0=true :=
  by decide +kernel

private theorem ordered_1_1410 : ledger1410.sortedSlot ranks1410 1=true :=
  by decide +kernel

private theorem ordered_2_1410 : ledger1410.sortedSlot ranks1410 2=true :=
  by decide +kernel

private theorem ordered_3_1410 : ledger1410.sortedSlot ranks1410 3=true :=
  by decide +kernel

private theorem ordered_4_1410 : ledger1410.sortedSlot ranks1410 4=true :=
  by decide +kernel

private theorem ordered_5_1410 : ledger1410.sortedSlot ranks1410 5=true :=
  by decide +kernel

private theorem ordered_6_1410 : ledger1410.sortedSlot ranks1410 6=true :=
  by decide +kernel

private theorem ordered_7_1410 : ledger1410.sortedSlot ranks1410 7=true :=
  by decide +kernel

private theorem names_0_1410 : ledger1410.coveredSlot ranks1410 0=true :=
  by decide +kernel

private theorem names_1_1410 : ledger1410.coveredSlot ranks1410 1=true :=
  by decide +kernel

private theorem names_2_1410 : ledger1410.coveredSlot ranks1410 2=true :=
  by decide +kernel

private theorem names_3_1410 : ledger1410.coveredSlot ranks1410 3=true :=
  by decide +kernel

private theorem names_4_1410 : ledger1410.coveredSlot ranks1410 4=true :=
  by decide +kernel

private theorem names_5_1410 : ledger1410.coveredSlot ranks1410 5=true :=
  by decide +kernel

private theorem names_6_1410 : ledger1410.coveredSlot ranks1410 6=true :=
  by decide +kernel

private theorem names_7_1410 : ledger1410.coveredSlot ranks1410 7=true :=
  by decide +kernel

private theorem checkedSlots1410 : ledger1410.slotChecks ranks1410=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1410.sortedSlot ranks1410 u && ledger1410.coveredSlot ranks1410 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1410,names_0_1410⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1410,names_1_1410⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1410,names_2_1410⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1410,names_3_1410⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1410,names_4_1410⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1410,names_5_1410⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1410,names_6_1410⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1410,names_7_1410⟩)

theorem covered1410 : ledger1410.Certificate :=
  ledger1410.certificate_fixed ranks1410 checkedSlots1410 (by decide +kernel)

private theorem ordered_0_1397 : ledger1397.sortedSlot ranks1397 0=true :=
  by decide +kernel

private theorem ordered_1_1397 : ledger1397.sortedSlot ranks1397 1=true :=
  by decide +kernel

private theorem ordered_2_1397 : ledger1397.sortedSlot ranks1397 2=true :=
  by decide +kernel

private theorem ordered_3_1397 : ledger1397.sortedSlot ranks1397 3=true :=
  by decide +kernel

private theorem ordered_4_1397 : ledger1397.sortedSlot ranks1397 4=true :=
  by decide +kernel

private theorem ordered_5_1397 : ledger1397.sortedSlot ranks1397 5=true :=
  by decide +kernel

private theorem ordered_6_1397 : ledger1397.sortedSlot ranks1397 6=true :=
  by decide +kernel

private theorem ordered_7_1397 : ledger1397.sortedSlot ranks1397 7=true :=
  by decide +kernel

private theorem names_0_1397 : ledger1397.coveredSlot ranks1397 0=true :=
  by decide +kernel

private theorem names_1_1397 : ledger1397.coveredSlot ranks1397 1=true :=
  by decide +kernel

private theorem names_2_1397 : ledger1397.coveredSlot ranks1397 2=true :=
  by decide +kernel

private theorem names_3_1397 : ledger1397.coveredSlot ranks1397 3=true :=
  by decide +kernel

private theorem names_4_1397 : ledger1397.coveredSlot ranks1397 4=true :=
  by decide +kernel

private theorem names_5_1397 : ledger1397.coveredSlot ranks1397 5=true :=
  by decide +kernel

private theorem names_6_1397 : ledger1397.coveredSlot ranks1397 6=true :=
  by decide +kernel

private theorem names_7_1397 : ledger1397.coveredSlot ranks1397 7=true :=
  by decide +kernel

private theorem checkedSlots1397 : ledger1397.slotChecks ranks1397=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1397.sortedSlot ranks1397 u && ledger1397.coveredSlot ranks1397 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1397,names_0_1397⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1397,names_1_1397⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1397,names_2_1397⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1397,names_3_1397⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1397,names_4_1397⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1397,names_5_1397⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1397,names_6_1397⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1397,names_7_1397⟩)

theorem covered1397 : ledger1397.Certificate :=
  ledger1397.certificate_fixed ranks1397 checkedSlots1397 (by decide +kernel)

private theorem ordered_0_1411 : ledger1411.sortedSlot ranks1411 0=true :=
  by decide +kernel

private theorem ordered_1_1411 : ledger1411.sortedSlot ranks1411 1=true :=
  by decide +kernel

private theorem ordered_2_1411 : ledger1411.sortedSlot ranks1411 2=true :=
  by decide +kernel

private theorem ordered_3_1411 : ledger1411.sortedSlot ranks1411 3=true :=
  by decide +kernel

private theorem ordered_4_1411 : ledger1411.sortedSlot ranks1411 4=true :=
  by decide +kernel

private theorem ordered_5_1411 : ledger1411.sortedSlot ranks1411 5=true :=
  by decide +kernel

private theorem ordered_6_1411 : ledger1411.sortedSlot ranks1411 6=true :=
  by decide +kernel

private theorem ordered_7_1411 : ledger1411.sortedSlot ranks1411 7=true :=
  by decide +kernel

private theorem names_0_1411 : ledger1411.coveredSlot ranks1411 0=true :=
  by decide +kernel

private theorem names_1_1411 : ledger1411.coveredSlot ranks1411 1=true :=
  by decide +kernel

private theorem names_2_1411 : ledger1411.coveredSlot ranks1411 2=true :=
  by decide +kernel

private theorem names_3_1411 : ledger1411.coveredSlot ranks1411 3=true :=
  by decide +kernel

private theorem names_4_1411 : ledger1411.coveredSlot ranks1411 4=true :=
  by decide +kernel

private theorem names_5_1411 : ledger1411.coveredSlot ranks1411 5=true :=
  by decide +kernel

private theorem names_6_1411 : ledger1411.coveredSlot ranks1411 6=true :=
  by decide +kernel

private theorem names_7_1411 : ledger1411.coveredSlot ranks1411 7=true :=
  by decide +kernel

private theorem checkedSlots1411 : ledger1411.slotChecks ranks1411=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1411.sortedSlot ranks1411 u && ledger1411.coveredSlot ranks1411 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1411,names_0_1411⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1411,names_1_1411⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1411,names_2_1411⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1411,names_3_1411⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1411,names_4_1411⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1411,names_5_1411⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1411,names_6_1411⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1411,names_7_1411⟩)

theorem covered1411 : ledger1411.Certificate :=
  ledger1411.certificate_fixed ranks1411 checkedSlots1411 (by decide +kernel)

private theorem ordered_0_1428 : ledger1428.sortedSlot ranks1428 0=true :=
  by decide +kernel

private theorem ordered_1_1428 : ledger1428.sortedSlot ranks1428 1=true :=
  by decide +kernel

private theorem ordered_2_1428 : ledger1428.sortedSlot ranks1428 2=true :=
  by decide +kernel

private theorem ordered_3_1428 : ledger1428.sortedSlot ranks1428 3=true :=
  by decide +kernel

private theorem ordered_4_1428 : ledger1428.sortedSlot ranks1428 4=true :=
  by decide +kernel

private theorem ordered_5_1428 : ledger1428.sortedSlot ranks1428 5=true :=
  by decide +kernel

private theorem ordered_6_1428 : ledger1428.sortedSlot ranks1428 6=true :=
  by decide +kernel

private theorem ordered_7_1428 : ledger1428.sortedSlot ranks1428 7=true :=
  by decide +kernel

private theorem names_0_1428 : ledger1428.coveredSlot ranks1428 0=true :=
  by decide +kernel

private theorem names_1_1428 : ledger1428.coveredSlot ranks1428 1=true :=
  by decide +kernel

private theorem names_2_1428 : ledger1428.coveredSlot ranks1428 2=true :=
  by decide +kernel

private theorem names_3_1428 : ledger1428.coveredSlot ranks1428 3=true :=
  by decide +kernel

private theorem names_4_1428 : ledger1428.coveredSlot ranks1428 4=true :=
  by decide +kernel

private theorem names_5_1428 : ledger1428.coveredSlot ranks1428 5=true :=
  by decide +kernel

private theorem names_6_1428 : ledger1428.coveredSlot ranks1428 6=true :=
  by decide +kernel

private theorem names_7_1428 : ledger1428.coveredSlot ranks1428 7=true :=
  by decide +kernel

private theorem checkedSlots1428 : ledger1428.slotChecks ranks1428=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1428.sortedSlot ranks1428 u && ledger1428.coveredSlot ranks1428 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1428,names_0_1428⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1428,names_1_1428⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1428,names_2_1428⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1428,names_3_1428⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1428,names_4_1428⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1428,names_5_1428⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1428,names_6_1428⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1428,names_7_1428⟩)

theorem covered1428 : ledger1428.Certificate :=
  ledger1428.certificate_fixed ranks1428 checkedSlots1428 (by decide +kernel)

private theorem ordered_0_1430 : ledger1430.sortedSlot ranks1430 0=true :=
  by decide +kernel

private theorem ordered_1_1430 : ledger1430.sortedSlot ranks1430 1=true :=
  by decide +kernel

private theorem ordered_2_1430 : ledger1430.sortedSlot ranks1430 2=true :=
  by decide +kernel

private theorem ordered_3_1430 : ledger1430.sortedSlot ranks1430 3=true :=
  by decide +kernel

private theorem ordered_4_1430 : ledger1430.sortedSlot ranks1430 4=true :=
  by decide +kernel

private theorem ordered_5_1430 : ledger1430.sortedSlot ranks1430 5=true :=
  by decide +kernel

private theorem ordered_6_1430 : ledger1430.sortedSlot ranks1430 6=true :=
  by decide +kernel

private theorem ordered_7_1430 : ledger1430.sortedSlot ranks1430 7=true :=
  by decide +kernel

private theorem names_0_1430 : ledger1430.coveredSlot ranks1430 0=true :=
  by decide +kernel

private theorem names_1_1430 : ledger1430.coveredSlot ranks1430 1=true :=
  by decide +kernel

private theorem names_2_1430 : ledger1430.coveredSlot ranks1430 2=true :=
  by decide +kernel

private theorem names_3_1430 : ledger1430.coveredSlot ranks1430 3=true :=
  by decide +kernel

private theorem names_4_1430 : ledger1430.coveredSlot ranks1430 4=true :=
  by decide +kernel

private theorem names_5_1430 : ledger1430.coveredSlot ranks1430 5=true :=
  by decide +kernel

private theorem names_6_1430 : ledger1430.coveredSlot ranks1430 6=true :=
  by decide +kernel

private theorem names_7_1430 : ledger1430.coveredSlot ranks1430 7=true :=
  by decide +kernel

private theorem checkedSlots1430 : ledger1430.slotChecks ranks1430=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1430.sortedSlot ranks1430 u && ledger1430.coveredSlot ranks1430 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1430,names_0_1430⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1430,names_1_1430⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1430,names_2_1430⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1430,names_3_1430⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1430,names_4_1430⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1430,names_5_1430⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1430,names_6_1430⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1430,names_7_1430⟩)

theorem covered1430 : ledger1430.Certificate :=
  ledger1430.certificate_fixed ranks1430 checkedSlots1430 (by decide +kernel)

private theorem ordered_0_1408 : ledger1408.sortedSlot ranks1408 0=true :=
  by decide +kernel

private theorem ordered_1_1408 : ledger1408.sortedSlot ranks1408 1=true :=
  by decide +kernel

private theorem ordered_2_1408 : ledger1408.sortedSlot ranks1408 2=true :=
  by decide +kernel

private theorem ordered_3_1408 : ledger1408.sortedSlot ranks1408 3=true :=
  by decide +kernel

private theorem ordered_4_1408 : ledger1408.sortedSlot ranks1408 4=true :=
  by decide +kernel

private theorem ordered_5_1408 : ledger1408.sortedSlot ranks1408 5=true :=
  by decide +kernel

private theorem ordered_6_1408 : ledger1408.sortedSlot ranks1408 6=true :=
  by decide +kernel

private theorem ordered_7_1408 : ledger1408.sortedSlot ranks1408 7=true :=
  by decide +kernel

private theorem names_0_1408 : ledger1408.coveredSlot ranks1408 0=true :=
  by decide +kernel

private theorem names_1_1408 : ledger1408.coveredSlot ranks1408 1=true :=
  by decide +kernel

private theorem names_2_1408 : ledger1408.coveredSlot ranks1408 2=true :=
  by decide +kernel

private theorem names_3_1408 : ledger1408.coveredSlot ranks1408 3=true :=
  by decide +kernel

private theorem names_4_1408 : ledger1408.coveredSlot ranks1408 4=true :=
  by decide +kernel

private theorem names_5_1408 : ledger1408.coveredSlot ranks1408 5=true :=
  by decide +kernel

private theorem names_6_1408 : ledger1408.coveredSlot ranks1408 6=true :=
  by decide +kernel

private theorem names_7_1408 : ledger1408.coveredSlot ranks1408 7=true :=
  by decide +kernel

private theorem checkedSlots1408 : ledger1408.slotChecks ranks1408=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1408.sortedSlot ranks1408 u && ledger1408.coveredSlot ranks1408 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1408,names_0_1408⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1408,names_1_1408⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1408,names_2_1408⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1408,names_3_1408⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1408,names_4_1408⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1408,names_5_1408⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1408,names_6_1408⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1408,names_7_1408⟩)

theorem covered1408 : ledger1408.Certificate :=
  ledger1408.certificate_fixed ranks1408 checkedSlots1408 (by decide +kernel)

private theorem ordered_0_1432 : ledger1432.sortedSlot ranks1432 0=true :=
  by decide +kernel

private theorem ordered_1_1432 : ledger1432.sortedSlot ranks1432 1=true :=
  by decide +kernel

private theorem ordered_2_1432 : ledger1432.sortedSlot ranks1432 2=true :=
  by decide +kernel

private theorem ordered_3_1432 : ledger1432.sortedSlot ranks1432 3=true :=
  by decide +kernel

private theorem ordered_4_1432 : ledger1432.sortedSlot ranks1432 4=true :=
  by decide +kernel

private theorem ordered_5_1432 : ledger1432.sortedSlot ranks1432 5=true :=
  by decide +kernel

private theorem ordered_6_1432 : ledger1432.sortedSlot ranks1432 6=true :=
  by decide +kernel

private theorem ordered_7_1432 : ledger1432.sortedSlot ranks1432 7=true :=
  by decide +kernel

private theorem names_0_1432 : ledger1432.coveredSlot ranks1432 0=true :=
  by decide +kernel

private theorem names_1_1432 : ledger1432.coveredSlot ranks1432 1=true :=
  by decide +kernel

private theorem names_2_1432 : ledger1432.coveredSlot ranks1432 2=true :=
  by decide +kernel

private theorem names_3_1432 : ledger1432.coveredSlot ranks1432 3=true :=
  by decide +kernel

private theorem names_4_1432 : ledger1432.coveredSlot ranks1432 4=true :=
  by decide +kernel

private theorem names_5_1432 : ledger1432.coveredSlot ranks1432 5=true :=
  by decide +kernel

private theorem names_6_1432 : ledger1432.coveredSlot ranks1432 6=true :=
  by decide +kernel

private theorem names_7_1432 : ledger1432.coveredSlot ranks1432 7=true :=
  by decide +kernel

private theorem checkedSlots1432 : ledger1432.slotChecks ranks1432=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger1432.sortedSlot ranks1432 u && ledger1432.coveredSlot ranks1432 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_1432,names_0_1432⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_1432,names_1_1432⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_1432,names_2_1432⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_1432,names_3_1432⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_1432,names_4_1432⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_1432,names_5_1432⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_1432,names_6_1432⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_1432,names_7_1432⟩)

theorem covered1432 : ledger1432.Certificate :=
  ledger1432.certificate_fixed ranks1432 checkedSlots1432 (by decide +kernel)

end Levine.BookPair.PriceChecks
