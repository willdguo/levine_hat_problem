import Levine.BookPairPriceData.Part035
import Levine.BookPairPriceData.Part036
import Levine.BookPairPriceRankData.Part035
import Levine.BookPairPriceRankData.Part036
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0352 : ledger0352.sortedSlot ranks0352 0=true :=
  by decide +kernel

private theorem ordered_1_0352 : ledger0352.sortedSlot ranks0352 1=true :=
  by decide +kernel

private theorem ordered_2_0352 : ledger0352.sortedSlot ranks0352 2=true :=
  by decide +kernel

private theorem ordered_3_0352 : ledger0352.sortedSlot ranks0352 3=true :=
  by decide +kernel

private theorem ordered_4_0352 : ledger0352.sortedSlot ranks0352 4=true :=
  by decide +kernel

private theorem ordered_5_0352 : ledger0352.sortedSlot ranks0352 5=true :=
  by decide +kernel

private theorem ordered_6_0352 : ledger0352.sortedSlot ranks0352 6=true :=
  by decide +kernel

private theorem ordered_7_0352 : ledger0352.sortedSlot ranks0352 7=true :=
  by decide +kernel

private theorem names_0_0352 : ledger0352.coveredSlot ranks0352 0=true :=
  by decide +kernel

private theorem names_1_0352 : ledger0352.coveredSlot ranks0352 1=true :=
  by decide +kernel

private theorem names_2_0352 : ledger0352.coveredSlot ranks0352 2=true :=
  by decide +kernel

private theorem names_3_0352 : ledger0352.coveredSlot ranks0352 3=true :=
  by decide +kernel

private theorem names_4_0352 : ledger0352.coveredSlot ranks0352 4=true :=
  by decide +kernel

private theorem names_5_0352 : ledger0352.coveredSlot ranks0352 5=true :=
  by decide +kernel

private theorem names_6_0352 : ledger0352.coveredSlot ranks0352 6=true :=
  by decide +kernel

private theorem names_7_0352 : ledger0352.coveredSlot ranks0352 7=true :=
  by decide +kernel

private theorem checkedSlots0352 : ledger0352.slotChecks ranks0352=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0352.sortedSlot ranks0352 u && ledger0352.coveredSlot ranks0352 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0352,names_0_0352⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0352,names_1_0352⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0352,names_2_0352⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0352,names_3_0352⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0352,names_4_0352⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0352,names_5_0352⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0352,names_6_0352⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0352,names_7_0352⟩)

theorem covered0352 : ledger0352.Certificate :=
  ledger0352.certificate_fixed ranks0352 checkedSlots0352 (by decide +kernel)

private theorem ordered_0_0356 : ledger0356.sortedSlot ranks0356 0=true :=
  by decide +kernel

private theorem ordered_1_0356 : ledger0356.sortedSlot ranks0356 1=true :=
  by decide +kernel

private theorem ordered_2_0356 : ledger0356.sortedSlot ranks0356 2=true :=
  by decide +kernel

private theorem ordered_3_0356 : ledger0356.sortedSlot ranks0356 3=true :=
  by decide +kernel

private theorem ordered_4_0356 : ledger0356.sortedSlot ranks0356 4=true :=
  by decide +kernel

private theorem ordered_5_0356 : ledger0356.sortedSlot ranks0356 5=true :=
  by decide +kernel

private theorem ordered_6_0356 : ledger0356.sortedSlot ranks0356 6=true :=
  by decide +kernel

private theorem ordered_7_0356 : ledger0356.sortedSlot ranks0356 7=true :=
  by decide +kernel

private theorem names_0_0356 : ledger0356.coveredSlot ranks0356 0=true :=
  by decide +kernel

private theorem names_1_0356 : ledger0356.coveredSlot ranks0356 1=true :=
  by decide +kernel

private theorem names_2_0356 : ledger0356.coveredSlot ranks0356 2=true :=
  by decide +kernel

private theorem names_3_0356 : ledger0356.coveredSlot ranks0356 3=true :=
  by decide +kernel

private theorem names_4_0356 : ledger0356.coveredSlot ranks0356 4=true :=
  by decide +kernel

private theorem names_5_0356 : ledger0356.coveredSlot ranks0356 5=true :=
  by decide +kernel

private theorem names_6_0356 : ledger0356.coveredSlot ranks0356 6=true :=
  by decide +kernel

private theorem names_7_0356 : ledger0356.coveredSlot ranks0356 7=true :=
  by decide +kernel

private theorem checkedSlots0356 : ledger0356.slotChecks ranks0356=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0356.sortedSlot ranks0356 u && ledger0356.coveredSlot ranks0356 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0356,names_0_0356⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0356,names_1_0356⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0356,names_2_0356⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0356,names_3_0356⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0356,names_4_0356⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0356,names_5_0356⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0356,names_6_0356⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0356,names_7_0356⟩)

theorem covered0356 : ledger0356.Certificate :=
  ledger0356.certificate_fixed ranks0356 checkedSlots0356 (by decide +kernel)

private theorem ordered_0_0321 : ledger0321.sortedSlot ranks0321 0=true :=
  by decide +kernel

private theorem ordered_1_0321 : ledger0321.sortedSlot ranks0321 1=true :=
  by decide +kernel

private theorem ordered_2_0321 : ledger0321.sortedSlot ranks0321 2=true :=
  by decide +kernel

private theorem ordered_3_0321 : ledger0321.sortedSlot ranks0321 3=true :=
  by decide +kernel

private theorem ordered_4_0321 : ledger0321.sortedSlot ranks0321 4=true :=
  by decide +kernel

private theorem ordered_5_0321 : ledger0321.sortedSlot ranks0321 5=true :=
  by decide +kernel

private theorem ordered_6_0321 : ledger0321.sortedSlot ranks0321 6=true :=
  by decide +kernel

private theorem ordered_7_0321 : ledger0321.sortedSlot ranks0321 7=true :=
  by decide +kernel

private theorem names_0_0321 : ledger0321.coveredSlot ranks0321 0=true :=
  by decide +kernel

private theorem names_1_0321 : ledger0321.coveredSlot ranks0321 1=true :=
  by decide +kernel

private theorem names_2_0321 : ledger0321.coveredSlot ranks0321 2=true :=
  by decide +kernel

private theorem names_3_0321 : ledger0321.coveredSlot ranks0321 3=true :=
  by decide +kernel

private theorem names_4_0321 : ledger0321.coveredSlot ranks0321 4=true :=
  by decide +kernel

private theorem names_5_0321 : ledger0321.coveredSlot ranks0321 5=true :=
  by decide +kernel

private theorem names_6_0321 : ledger0321.coveredSlot ranks0321 6=true :=
  by decide +kernel

private theorem names_7_0321 : ledger0321.coveredSlot ranks0321 7=true :=
  by decide +kernel

private theorem checkedSlots0321 : ledger0321.slotChecks ranks0321=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0321.sortedSlot ranks0321 u && ledger0321.coveredSlot ranks0321 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0321,names_0_0321⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0321,names_1_0321⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0321,names_2_0321⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0321,names_3_0321⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0321,names_4_0321⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0321,names_5_0321⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0321,names_6_0321⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0321,names_7_0321⟩)

theorem covered0321 : ledger0321.Certificate :=
  ledger0321.certificate_fixed ranks0321 checkedSlots0321 (by decide +kernel)

private theorem ordered_0_0323 : ledger0323.sortedSlot ranks0323 0=true :=
  by decide +kernel

private theorem ordered_1_0323 : ledger0323.sortedSlot ranks0323 1=true :=
  by decide +kernel

private theorem ordered_2_0323 : ledger0323.sortedSlot ranks0323 2=true :=
  by decide +kernel

private theorem ordered_3_0323 : ledger0323.sortedSlot ranks0323 3=true :=
  by decide +kernel

private theorem ordered_4_0323 : ledger0323.sortedSlot ranks0323 4=true :=
  by decide +kernel

private theorem ordered_5_0323 : ledger0323.sortedSlot ranks0323 5=true :=
  by decide +kernel

private theorem ordered_6_0323 : ledger0323.sortedSlot ranks0323 6=true :=
  by decide +kernel

private theorem ordered_7_0323 : ledger0323.sortedSlot ranks0323 7=true :=
  by decide +kernel

private theorem names_0_0323 : ledger0323.coveredSlot ranks0323 0=true :=
  by decide +kernel

private theorem names_1_0323 : ledger0323.coveredSlot ranks0323 1=true :=
  by decide +kernel

private theorem names_2_0323 : ledger0323.coveredSlot ranks0323 2=true :=
  by decide +kernel

private theorem names_3_0323 : ledger0323.coveredSlot ranks0323 3=true :=
  by decide +kernel

private theorem names_4_0323 : ledger0323.coveredSlot ranks0323 4=true :=
  by decide +kernel

private theorem names_5_0323 : ledger0323.coveredSlot ranks0323 5=true :=
  by decide +kernel

private theorem names_6_0323 : ledger0323.coveredSlot ranks0323 6=true :=
  by decide +kernel

private theorem names_7_0323 : ledger0323.coveredSlot ranks0323 7=true :=
  by decide +kernel

private theorem checkedSlots0323 : ledger0323.slotChecks ranks0323=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0323.sortedSlot ranks0323 u && ledger0323.coveredSlot ranks0323 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0323,names_0_0323⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0323,names_1_0323⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0323,names_2_0323⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0323,names_3_0323⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0323,names_4_0323⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0323,names_5_0323⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0323,names_6_0323⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0323,names_7_0323⟩)

theorem covered0323 : ledger0323.Certificate :=
  ledger0323.certificate_fixed ranks0323 checkedSlots0323 (by decide +kernel)

private theorem ordered_0_0336 : ledger0336.sortedSlot ranks0336 0=true :=
  by decide +kernel

private theorem ordered_1_0336 : ledger0336.sortedSlot ranks0336 1=true :=
  by decide +kernel

private theorem ordered_2_0336 : ledger0336.sortedSlot ranks0336 2=true :=
  by decide +kernel

private theorem ordered_3_0336 : ledger0336.sortedSlot ranks0336 3=true :=
  by decide +kernel

private theorem ordered_4_0336 : ledger0336.sortedSlot ranks0336 4=true :=
  by decide +kernel

private theorem ordered_5_0336 : ledger0336.sortedSlot ranks0336 5=true :=
  by decide +kernel

private theorem ordered_6_0336 : ledger0336.sortedSlot ranks0336 6=true :=
  by decide +kernel

private theorem ordered_7_0336 : ledger0336.sortedSlot ranks0336 7=true :=
  by decide +kernel

private theorem names_0_0336 : ledger0336.coveredSlot ranks0336 0=true :=
  by decide +kernel

private theorem names_1_0336 : ledger0336.coveredSlot ranks0336 1=true :=
  by decide +kernel

private theorem names_2_0336 : ledger0336.coveredSlot ranks0336 2=true :=
  by decide +kernel

private theorem names_3_0336 : ledger0336.coveredSlot ranks0336 3=true :=
  by decide +kernel

private theorem names_4_0336 : ledger0336.coveredSlot ranks0336 4=true :=
  by decide +kernel

private theorem names_5_0336 : ledger0336.coveredSlot ranks0336 5=true :=
  by decide +kernel

private theorem names_6_0336 : ledger0336.coveredSlot ranks0336 6=true :=
  by decide +kernel

private theorem names_7_0336 : ledger0336.coveredSlot ranks0336 7=true :=
  by decide +kernel

private theorem checkedSlots0336 : ledger0336.slotChecks ranks0336=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0336.sortedSlot ranks0336 u && ledger0336.coveredSlot ranks0336 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0336,names_0_0336⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0336,names_1_0336⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0336,names_2_0336⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0336,names_3_0336⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0336,names_4_0336⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0336,names_5_0336⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0336,names_6_0336⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0336,names_7_0336⟩)

theorem covered0336 : ledger0336.Certificate :=
  ledger0336.certificate_fixed ranks0336 checkedSlots0336 (by decide +kernel)

private theorem ordered_0_0355 : ledger0355.sortedSlot ranks0355 0=true :=
  by decide +kernel

private theorem ordered_1_0355 : ledger0355.sortedSlot ranks0355 1=true :=
  by decide +kernel

private theorem ordered_2_0355 : ledger0355.sortedSlot ranks0355 2=true :=
  by decide +kernel

private theorem ordered_3_0355 : ledger0355.sortedSlot ranks0355 3=true :=
  by decide +kernel

private theorem ordered_4_0355 : ledger0355.sortedSlot ranks0355 4=true :=
  by decide +kernel

private theorem ordered_5_0355 : ledger0355.sortedSlot ranks0355 5=true :=
  by decide +kernel

private theorem ordered_6_0355 : ledger0355.sortedSlot ranks0355 6=true :=
  by decide +kernel

private theorem ordered_7_0355 : ledger0355.sortedSlot ranks0355 7=true :=
  by decide +kernel

private theorem names_0_0355 : ledger0355.coveredSlot ranks0355 0=true :=
  by decide +kernel

private theorem names_1_0355 : ledger0355.coveredSlot ranks0355 1=true :=
  by decide +kernel

private theorem names_2_0355 : ledger0355.coveredSlot ranks0355 2=true :=
  by decide +kernel

private theorem names_3_0355 : ledger0355.coveredSlot ranks0355 3=true :=
  by decide +kernel

private theorem names_4_0355 : ledger0355.coveredSlot ranks0355 4=true :=
  by decide +kernel

private theorem names_5_0355 : ledger0355.coveredSlot ranks0355 5=true :=
  by decide +kernel

private theorem names_6_0355 : ledger0355.coveredSlot ranks0355 6=true :=
  by decide +kernel

private theorem names_7_0355 : ledger0355.coveredSlot ranks0355 7=true :=
  by decide +kernel

private theorem checkedSlots0355 : ledger0355.slotChecks ranks0355=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0355.sortedSlot ranks0355 u && ledger0355.coveredSlot ranks0355 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0355,names_0_0355⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0355,names_1_0355⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0355,names_2_0355⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0355,names_3_0355⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0355,names_4_0355⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0355,names_5_0355⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0355,names_6_0355⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0355,names_7_0355⟩)

theorem covered0355 : ledger0355.Certificate :=
  ledger0355.certificate_fixed ranks0355 checkedSlots0355 (by decide +kernel)

private theorem ordered_0_0334 : ledger0334.sortedSlot ranks0334 0=true :=
  by decide +kernel

private theorem ordered_1_0334 : ledger0334.sortedSlot ranks0334 1=true :=
  by decide +kernel

private theorem ordered_2_0334 : ledger0334.sortedSlot ranks0334 2=true :=
  by decide +kernel

private theorem ordered_3_0334 : ledger0334.sortedSlot ranks0334 3=true :=
  by decide +kernel

private theorem ordered_4_0334 : ledger0334.sortedSlot ranks0334 4=true :=
  by decide +kernel

private theorem ordered_5_0334 : ledger0334.sortedSlot ranks0334 5=true :=
  by decide +kernel

private theorem ordered_6_0334 : ledger0334.sortedSlot ranks0334 6=true :=
  by decide +kernel

private theorem ordered_7_0334 : ledger0334.sortedSlot ranks0334 7=true :=
  by decide +kernel

private theorem names_0_0334 : ledger0334.coveredSlot ranks0334 0=true :=
  by decide +kernel

private theorem names_1_0334 : ledger0334.coveredSlot ranks0334 1=true :=
  by decide +kernel

private theorem names_2_0334 : ledger0334.coveredSlot ranks0334 2=true :=
  by decide +kernel

private theorem names_3_0334 : ledger0334.coveredSlot ranks0334 3=true :=
  by decide +kernel

private theorem names_4_0334 : ledger0334.coveredSlot ranks0334 4=true :=
  by decide +kernel

private theorem names_5_0334 : ledger0334.coveredSlot ranks0334 5=true :=
  by decide +kernel

private theorem names_6_0334 : ledger0334.coveredSlot ranks0334 6=true :=
  by decide +kernel

private theorem names_7_0334 : ledger0334.coveredSlot ranks0334 7=true :=
  by decide +kernel

private theorem checkedSlots0334 : ledger0334.slotChecks ranks0334=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0334.sortedSlot ranks0334 u && ledger0334.coveredSlot ranks0334 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0334,names_0_0334⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0334,names_1_0334⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0334,names_2_0334⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0334,names_3_0334⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0334,names_4_0334⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0334,names_5_0334⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0334,names_6_0334⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0334,names_7_0334⟩)

theorem covered0334 : ledger0334.Certificate :=
  ledger0334.certificate_fixed ranks0334 checkedSlots0334 (by decide +kernel)

private theorem ordered_0_0326 : ledger0326.sortedSlot ranks0326 0=true :=
  by decide +kernel

private theorem ordered_1_0326 : ledger0326.sortedSlot ranks0326 1=true :=
  by decide +kernel

private theorem ordered_2_0326 : ledger0326.sortedSlot ranks0326 2=true :=
  by decide +kernel

private theorem ordered_3_0326 : ledger0326.sortedSlot ranks0326 3=true :=
  by decide +kernel

private theorem ordered_4_0326 : ledger0326.sortedSlot ranks0326 4=true :=
  by decide +kernel

private theorem ordered_5_0326 : ledger0326.sortedSlot ranks0326 5=true :=
  by decide +kernel

private theorem ordered_6_0326 : ledger0326.sortedSlot ranks0326 6=true :=
  by decide +kernel

private theorem ordered_7_0326 : ledger0326.sortedSlot ranks0326 7=true :=
  by decide +kernel

private theorem names_0_0326 : ledger0326.coveredSlot ranks0326 0=true :=
  by decide +kernel

private theorem names_1_0326 : ledger0326.coveredSlot ranks0326 1=true :=
  by decide +kernel

private theorem names_2_0326 : ledger0326.coveredSlot ranks0326 2=true :=
  by decide +kernel

private theorem names_3_0326 : ledger0326.coveredSlot ranks0326 3=true :=
  by decide +kernel

private theorem names_4_0326 : ledger0326.coveredSlot ranks0326 4=true :=
  by decide +kernel

private theorem names_5_0326 : ledger0326.coveredSlot ranks0326 5=true :=
  by decide +kernel

private theorem names_6_0326 : ledger0326.coveredSlot ranks0326 6=true :=
  by decide +kernel

private theorem names_7_0326 : ledger0326.coveredSlot ranks0326 7=true :=
  by decide +kernel

private theorem checkedSlots0326 : ledger0326.slotChecks ranks0326=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0326.sortedSlot ranks0326 u && ledger0326.coveredSlot ranks0326 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0326,names_0_0326⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0326,names_1_0326⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0326,names_2_0326⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0326,names_3_0326⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0326,names_4_0326⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0326,names_5_0326⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0326,names_6_0326⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0326,names_7_0326⟩)

theorem covered0326 : ledger0326.Certificate :=
  ledger0326.certificate_fixed ranks0326 checkedSlots0326 (by decide +kernel)

private theorem ordered_0_0343 : ledger0343.sortedSlot ranks0343 0=true :=
  by decide +kernel

private theorem ordered_1_0343 : ledger0343.sortedSlot ranks0343 1=true :=
  by decide +kernel

private theorem ordered_2_0343 : ledger0343.sortedSlot ranks0343 2=true :=
  by decide +kernel

private theorem ordered_3_0343 : ledger0343.sortedSlot ranks0343 3=true :=
  by decide +kernel

private theorem ordered_4_0343 : ledger0343.sortedSlot ranks0343 4=true :=
  by decide +kernel

private theorem ordered_5_0343 : ledger0343.sortedSlot ranks0343 5=true :=
  by decide +kernel

private theorem ordered_6_0343 : ledger0343.sortedSlot ranks0343 6=true :=
  by decide +kernel

private theorem ordered_7_0343 : ledger0343.sortedSlot ranks0343 7=true :=
  by decide +kernel

private theorem names_0_0343 : ledger0343.coveredSlot ranks0343 0=true :=
  by decide +kernel

private theorem names_1_0343 : ledger0343.coveredSlot ranks0343 1=true :=
  by decide +kernel

private theorem names_2_0343 : ledger0343.coveredSlot ranks0343 2=true :=
  by decide +kernel

private theorem names_3_0343 : ledger0343.coveredSlot ranks0343 3=true :=
  by decide +kernel

private theorem names_4_0343 : ledger0343.coveredSlot ranks0343 4=true :=
  by decide +kernel

private theorem names_5_0343 : ledger0343.coveredSlot ranks0343 5=true :=
  by decide +kernel

private theorem names_6_0343 : ledger0343.coveredSlot ranks0343 6=true :=
  by decide +kernel

private theorem names_7_0343 : ledger0343.coveredSlot ranks0343 7=true :=
  by decide +kernel

private theorem checkedSlots0343 : ledger0343.slotChecks ranks0343=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0343.sortedSlot ranks0343 u && ledger0343.coveredSlot ranks0343 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0343,names_0_0343⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0343,names_1_0343⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0343,names_2_0343⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0343,names_3_0343⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0343,names_4_0343⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0343,names_5_0343⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0343,names_6_0343⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0343,names_7_0343⟩)

theorem covered0343 : ledger0343.Certificate :=
  ledger0343.certificate_fixed ranks0343 checkedSlots0343 (by decide +kernel)

private theorem ordered_0_0327 : ledger0327.sortedSlot ranks0327 0=true :=
  by decide +kernel

private theorem ordered_1_0327 : ledger0327.sortedSlot ranks0327 1=true :=
  by decide +kernel

private theorem ordered_2_0327 : ledger0327.sortedSlot ranks0327 2=true :=
  by decide +kernel

private theorem ordered_3_0327 : ledger0327.sortedSlot ranks0327 3=true :=
  by decide +kernel

private theorem ordered_4_0327 : ledger0327.sortedSlot ranks0327 4=true :=
  by decide +kernel

private theorem ordered_5_0327 : ledger0327.sortedSlot ranks0327 5=true :=
  by decide +kernel

private theorem ordered_6_0327 : ledger0327.sortedSlot ranks0327 6=true :=
  by decide +kernel

private theorem ordered_7_0327 : ledger0327.sortedSlot ranks0327 7=true :=
  by decide +kernel

private theorem names_0_0327 : ledger0327.coveredSlot ranks0327 0=true :=
  by decide +kernel

private theorem names_1_0327 : ledger0327.coveredSlot ranks0327 1=true :=
  by decide +kernel

private theorem names_2_0327 : ledger0327.coveredSlot ranks0327 2=true :=
  by decide +kernel

private theorem names_3_0327 : ledger0327.coveredSlot ranks0327 3=true :=
  by decide +kernel

private theorem names_4_0327 : ledger0327.coveredSlot ranks0327 4=true :=
  by decide +kernel

private theorem names_5_0327 : ledger0327.coveredSlot ranks0327 5=true :=
  by decide +kernel

private theorem names_6_0327 : ledger0327.coveredSlot ranks0327 6=true :=
  by decide +kernel

private theorem names_7_0327 : ledger0327.coveredSlot ranks0327 7=true :=
  by decide +kernel

private theorem checkedSlots0327 : ledger0327.slotChecks ranks0327=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0327.sortedSlot ranks0327 u && ledger0327.coveredSlot ranks0327 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0327,names_0_0327⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0327,names_1_0327⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0327,names_2_0327⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0327,names_3_0327⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0327,names_4_0327⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0327,names_5_0327⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0327,names_6_0327⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0327,names_7_0327⟩)

theorem covered0327 : ledger0327.Certificate :=
  ledger0327.certificate_fixed ranks0327 checkedSlots0327 (by decide +kernel)

private theorem ordered_0_0329 : ledger0329.sortedSlot ranks0329 0=true :=
  by decide +kernel

private theorem ordered_1_0329 : ledger0329.sortedSlot ranks0329 1=true :=
  by decide +kernel

private theorem ordered_2_0329 : ledger0329.sortedSlot ranks0329 2=true :=
  by decide +kernel

private theorem ordered_3_0329 : ledger0329.sortedSlot ranks0329 3=true :=
  by decide +kernel

private theorem ordered_4_0329 : ledger0329.sortedSlot ranks0329 4=true :=
  by decide +kernel

private theorem ordered_5_0329 : ledger0329.sortedSlot ranks0329 5=true :=
  by decide +kernel

private theorem ordered_6_0329 : ledger0329.sortedSlot ranks0329 6=true :=
  by decide +kernel

private theorem ordered_7_0329 : ledger0329.sortedSlot ranks0329 7=true :=
  by decide +kernel

private theorem names_0_0329 : ledger0329.coveredSlot ranks0329 0=true :=
  by decide +kernel

private theorem names_1_0329 : ledger0329.coveredSlot ranks0329 1=true :=
  by decide +kernel

private theorem names_2_0329 : ledger0329.coveredSlot ranks0329 2=true :=
  by decide +kernel

private theorem names_3_0329 : ledger0329.coveredSlot ranks0329 3=true :=
  by decide +kernel

private theorem names_4_0329 : ledger0329.coveredSlot ranks0329 4=true :=
  by decide +kernel

private theorem names_5_0329 : ledger0329.coveredSlot ranks0329 5=true :=
  by decide +kernel

private theorem names_6_0329 : ledger0329.coveredSlot ranks0329 6=true :=
  by decide +kernel

private theorem names_7_0329 : ledger0329.coveredSlot ranks0329 7=true :=
  by decide +kernel

private theorem checkedSlots0329 : ledger0329.slotChecks ranks0329=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0329.sortedSlot ranks0329 u && ledger0329.coveredSlot ranks0329 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0329,names_0_0329⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0329,names_1_0329⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0329,names_2_0329⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0329,names_3_0329⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0329,names_4_0329⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0329,names_5_0329⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0329,names_6_0329⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0329,names_7_0329⟩)

theorem covered0329 : ledger0329.Certificate :=
  ledger0329.certificate_fixed ranks0329 checkedSlots0329 (by decide +kernel)

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0494 : ledger0494.sortedSlot ranks0494 0=true :=
  by decide +kernel

private theorem ordered_1_0494 : ledger0494.sortedSlot ranks0494 1=true :=
  by decide +kernel

private theorem ordered_2_0494 : ledger0494.sortedSlot ranks0494 2=true :=
  by decide +kernel

private theorem ordered_3_0494 : ledger0494.sortedSlot ranks0494 3=true :=
  by decide +kernel

private theorem ordered_4_0494 : ledger0494.sortedSlot ranks0494 4=true :=
  by decide +kernel

private theorem ordered_5_0494 : ledger0494.sortedSlot ranks0494 5=true :=
  by decide +kernel

private theorem ordered_6_0494 : ledger0494.sortedSlot ranks0494 6=true :=
  by decide +kernel

private theorem ordered_7_0494 : ledger0494.sortedSlot ranks0494 7=true :=
  by decide +kernel

private theorem names_0_0494 : ledger0494.coveredSlot ranks0494 0=true :=
  by decide +kernel

private theorem names_1_0494 : ledger0494.coveredSlot ranks0494 1=true :=
  by decide +kernel

private theorem names_2_0494 : ledger0494.coveredSlot ranks0494 2=true :=
  by decide +kernel

private theorem names_3_0494 : ledger0494.coveredSlot ranks0494 3=true :=
  by decide +kernel

private theorem names_4_0494 : ledger0494.coveredSlot ranks0494 4=true :=
  by decide +kernel

private theorem names_5_0494 : ledger0494.coveredSlot ranks0494 5=true :=
  by decide +kernel

private theorem names_6_0494 : ledger0494.coveredSlot ranks0494 6=true :=
  by decide +kernel

private theorem names_7_0494 : ledger0494.coveredSlot ranks0494 7=true :=
  by decide +kernel

private theorem checkedSlots0494 : ledger0494.slotChecks ranks0494=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0494.sortedSlot ranks0494 u && ledger0494.coveredSlot ranks0494 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0494,names_0_0494⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0494,names_1_0494⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0494,names_2_0494⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0494,names_3_0494⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0494,names_4_0494⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0494,names_5_0494⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0494,names_6_0494⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0494,names_7_0494⟩)

private theorem pair0_1_0494 : ledger0494.rawTestPair ranks0494 0 1=true :=
  by decide +kernel

private theorem pair0_2_0494 : ledger0494.rawTestPair ranks0494 0 2=true :=
  by decide +kernel

private theorem pair0_3_0494 : ledger0494.rawTestPair ranks0494 0 3=true :=
  by decide +kernel

private theorem pair0_4_0494 : ledger0494.rawTestPair ranks0494 0 4=true :=
  by decide +kernel

private theorem pair0_5_0494 : ledger0494.rawTestPair ranks0494 0 5=true :=
  by decide +kernel

private theorem pair0_6_0494 : ledger0494.rawTestPair ranks0494 0 6=true :=
  by decide +kernel

private theorem pair0_7_0494 : ledger0494.rawTestPair ranks0494 0 7=true :=
  by decide +kernel

private theorem pairs0_0494 : (List.finRange 8).all (ledger0494.rawTestPair ranks0494 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0494.rawTestPair ranks0494 0)
    (by decide +kernel) pair0_1_0494 pair0_2_0494 pair0_3_0494 pair0_4_0494 pair0_5_0494 pair0_6_0494 pair0_7_0494

private theorem pairs1_0494 : (List.finRange 8).all (ledger0494.rawTestPair ranks0494 1)=true :=
  by decide +kernel

private theorem pairs2_0494 : (List.finRange 8).all (ledger0494.rawTestPair ranks0494 2)=true :=
  by decide +kernel

private theorem pairs3_0494 : (List.finRange 8).all (ledger0494.rawTestPair ranks0494 3)=true :=
  by decide +kernel

private theorem pairs4_0494 : (List.finRange 8).all (ledger0494.rawTestPair ranks0494 4)=true :=
  by decide +kernel

private theorem pairs5_0494 : (List.finRange 8).all (ledger0494.rawTestPair ranks0494 5)=true :=
  by decide +kernel

private theorem pairs6_0494 : (List.finRange 8).all (ledger0494.rawTestPair ranks0494 6)=true :=
  by decide +kernel

private theorem pairs7_0494 : (List.finRange 8).all (ledger0494.rawTestPair ranks0494 7)=true :=
  by decide +kernel

private theorem tail_0_0494 : ledger0494.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0494 : ledger0494.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0494 : ledger0494.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0494 : ledger0494.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0494 : ledger0494.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0494 : ledger0494.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0494 : ledger0494.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0494 : ledger0494.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0494 : ledger0494.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0494 : ledger0494.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0494 : ledger0494.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0494 : ledger0494.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0494 : ledger0494.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0494 : ledger0494.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0494 : ledger0494.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0494 : ledger0494.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0494 : ledger0494.searchHeader ranks0494=true :=
  ledger0494.header_of_parts ranks0494 checkedSlots0494
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0494.rawTestPair ranks0494 u)) pairs0_0494 pairs1_0494 pairs2_0494 pairs3_0494 pairs4_0494 pairs5_0494 pairs6_0494 pairs7_0494)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0494.tailWindow) tail_0_0494 tail_1_0494 tail_2_0494 tail_3_0494 tail_4_0494 tail_5_0494 tail_6_0494 tail_7_0494 tail_8_0494 tail_9_0494 tail_10_0494 tail_11_0494 tail_12_0494 tail_13_0494 tail_14_0494 tail_15_0494)

theorem covered0494 : ledger0494.Certificate :=
  ledger0494.certificate_search ranks0494 checkedHeader0494 (by decide +kernel)

private theorem ordered_0_0521 : ledger0521.sortedSlot ranks0521 0=true :=
  by decide +kernel

private theorem ordered_1_0521 : ledger0521.sortedSlot ranks0521 1=true :=
  by decide +kernel

private theorem ordered_2_0521 : ledger0521.sortedSlot ranks0521 2=true :=
  by decide +kernel

private theorem ordered_3_0521 : ledger0521.sortedSlot ranks0521 3=true :=
  by decide +kernel

private theorem ordered_4_0521 : ledger0521.sortedSlot ranks0521 4=true :=
  by decide +kernel

private theorem ordered_5_0521 : ledger0521.sortedSlot ranks0521 5=true :=
  by decide +kernel

private theorem ordered_6_0521 : ledger0521.sortedSlot ranks0521 6=true :=
  by decide +kernel

private theorem ordered_7_0521 : ledger0521.sortedSlot ranks0521 7=true :=
  by decide +kernel

private theorem names_0_0521 : ledger0521.coveredSlot ranks0521 0=true :=
  by decide +kernel

private theorem names_1_0521 : ledger0521.coveredSlot ranks0521 1=true :=
  by decide +kernel

private theorem names_2_0521 : ledger0521.coveredSlot ranks0521 2=true :=
  by decide +kernel

private theorem names_3_0521 : ledger0521.coveredSlot ranks0521 3=true :=
  by decide +kernel

private theorem names_4_0521 : ledger0521.coveredSlot ranks0521 4=true :=
  by decide +kernel

private theorem names_5_0521 : ledger0521.coveredSlot ranks0521 5=true :=
  by decide +kernel

private theorem names_6_0521 : ledger0521.coveredSlot ranks0521 6=true :=
  by decide +kernel

private theorem names_7_0521 : ledger0521.coveredSlot ranks0521 7=true :=
  by decide +kernel

private theorem checkedSlots0521 : ledger0521.slotChecks ranks0521=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0521.sortedSlot ranks0521 u && ledger0521.coveredSlot ranks0521 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0521,names_0_0521⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0521,names_1_0521⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0521,names_2_0521⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0521,names_3_0521⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0521,names_4_0521⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0521,names_5_0521⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0521,names_6_0521⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0521,names_7_0521⟩)

private theorem pairs0_0521 : (List.finRange 8).all (ledger0521.rawTestPair ranks0521 0)=true :=
  by decide +kernel

private theorem pairs1_0521 : (List.finRange 8).all (ledger0521.rawTestPair ranks0521 1)=true :=
  by decide +kernel

private theorem pair2_3_0521 : ledger0521.rawTestPair ranks0521 2 3=true :=
  by decide +kernel

private theorem pair2_4_0521 : ledger0521.rawTestPair ranks0521 2 4=true :=
  by decide +kernel

private theorem pair2_5_0521 : ledger0521.rawTestPair ranks0521 2 5=true :=
  by decide +kernel

private theorem pair2_6_0521 : ledger0521.rawTestPair ranks0521 2 6=true :=
  by decide +kernel

private theorem pair2_7_0521 : ledger0521.rawTestPair ranks0521 2 7=true :=
  by decide +kernel

private theorem pairs2_0521 : (List.finRange 8).all (ledger0521.rawTestPair ranks0521 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0521.rawTestPair ranks0521 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0521 pair2_4_0521 pair2_5_0521 pair2_6_0521 pair2_7_0521

private theorem pairs3_0521 : (List.finRange 8).all (ledger0521.rawTestPair ranks0521 3)=true :=
  by decide +kernel

private theorem pairs4_0521 : (List.finRange 8).all (ledger0521.rawTestPair ranks0521 4)=true :=
  by decide +kernel

private theorem pairs5_0521 : (List.finRange 8).all (ledger0521.rawTestPair ranks0521 5)=true :=
  by decide +kernel

private theorem pairs6_0521 : (List.finRange 8).all (ledger0521.rawTestPair ranks0521 6)=true :=
  by decide +kernel

private theorem pairs7_0521 : (List.finRange 8).all (ledger0521.rawTestPair ranks0521 7)=true :=
  by decide +kernel

private theorem tail_0_0521 : ledger0521.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0521 : ledger0521.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0521 : ledger0521.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0521 : ledger0521.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0521 : ledger0521.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0521 : ledger0521.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0521 : ledger0521.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0521 : ledger0521.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0521 : ledger0521.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0521 : ledger0521.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0521 : ledger0521.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0521 : ledger0521.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0521 : ledger0521.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0521 : ledger0521.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0521 : ledger0521.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0521 : ledger0521.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0521 : ledger0521.searchHeader ranks0521=true :=
  ledger0521.header_of_parts ranks0521 checkedSlots0521
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0521.rawTestPair ranks0521 u)) pairs0_0521 pairs1_0521 pairs2_0521 pairs3_0521 pairs4_0521 pairs5_0521 pairs6_0521 pairs7_0521)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0521.tailWindow) tail_0_0521 tail_1_0521 tail_2_0521 tail_3_0521 tail_4_0521 tail_5_0521 tail_6_0521 tail_7_0521 tail_8_0521 tail_9_0521 tail_10_0521 tail_11_0521 tail_12_0521 tail_13_0521 tail_14_0521 tail_15_0521)

theorem covered0521 : ledger0521.Certificate :=
  ledger0521.certificate_search ranks0521 checkedHeader0521 (by decide +kernel)

private theorem ordered_0_0426 : ledger0426.sortedSlot ranks0426 0=true :=
  by decide +kernel

private theorem ordered_1_0426 : ledger0426.sortedSlot ranks0426 1=true :=
  by decide +kernel

private theorem ordered_2_0426 : ledger0426.sortedSlot ranks0426 2=true :=
  by decide +kernel

private theorem ordered_3_0426 : ledger0426.sortedSlot ranks0426 3=true :=
  by decide +kernel

private theorem ordered_4_0426 : ledger0426.sortedSlot ranks0426 4=true :=
  by decide +kernel

private theorem ordered_5_0426 : ledger0426.sortedSlot ranks0426 5=true :=
  by decide +kernel

private theorem ordered_6_0426 : ledger0426.sortedSlot ranks0426 6=true :=
  by decide +kernel

private theorem ordered_7_0426 : ledger0426.sortedSlot ranks0426 7=true :=
  by decide +kernel

private theorem names_0_0426 : ledger0426.coveredSlot ranks0426 0=true :=
  by decide +kernel

private theorem names_1_0426 : ledger0426.coveredSlot ranks0426 1=true :=
  by decide +kernel

private theorem names_2_0426 : ledger0426.coveredSlot ranks0426 2=true :=
  by decide +kernel

private theorem names_3_0426 : ledger0426.coveredSlot ranks0426 3=true :=
  by decide +kernel

private theorem names_4_0426 : ledger0426.coveredSlot ranks0426 4=true :=
  by decide +kernel

private theorem names_5_0426 : ledger0426.coveredSlot ranks0426 5=true :=
  by decide +kernel

private theorem names_6_0426 : ledger0426.coveredSlot ranks0426 6=true :=
  by decide +kernel

private theorem names_7_0426 : ledger0426.coveredSlot ranks0426 7=true :=
  by decide +kernel

private theorem checkedSlots0426 : ledger0426.slotChecks ranks0426=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0426.sortedSlot ranks0426 u && ledger0426.coveredSlot ranks0426 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0426,names_0_0426⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0426,names_1_0426⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0426,names_2_0426⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0426,names_3_0426⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0426,names_4_0426⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0426,names_5_0426⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0426,names_6_0426⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0426,names_7_0426⟩)

private theorem pairs0_0426 : (List.finRange 8).all (ledger0426.rawTestPair ranks0426 0)=true :=
  by decide +kernel

private theorem pairs1_0426 : (List.finRange 8).all (ledger0426.rawTestPair ranks0426 1)=true :=
  by decide +kernel

private theorem pair2_3_0426 : ledger0426.rawTestPair ranks0426 2 3=true :=
  by decide +kernel

private theorem pair2_5_0426 : ledger0426.rawTestPair ranks0426 2 5=true :=
  by decide +kernel

private theorem pair2_6_0426 : ledger0426.rawTestPair ranks0426 2 6=true :=
  by decide +kernel

private theorem pairs2_0426 : (List.finRange 8).all (ledger0426.rawTestPair ranks0426 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0426.rawTestPair ranks0426 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0426 (by decide +kernel) pair2_5_0426 pair2_6_0426 (by decide +kernel)

private theorem pairs3_0426 : (List.finRange 8).all (ledger0426.rawTestPair ranks0426 3)=true :=
  by decide +kernel

private theorem pairs4_0426 : (List.finRange 8).all (ledger0426.rawTestPair ranks0426 4)=true :=
  by decide +kernel

private theorem pairs5_0426 : (List.finRange 8).all (ledger0426.rawTestPair ranks0426 5)=true :=
  by decide +kernel

private theorem pairs6_0426 : (List.finRange 8).all (ledger0426.rawTestPair ranks0426 6)=true :=
  by decide +kernel

private theorem pairs7_0426 : (List.finRange 8).all (ledger0426.rawTestPair ranks0426 7)=true :=
  by decide +kernel

private theorem tail_0_0426 : ledger0426.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0426 : ledger0426.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0426 : ledger0426.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0426 : ledger0426.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0426 : ledger0426.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0426 : ledger0426.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0426 : ledger0426.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0426 : ledger0426.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0426 : ledger0426.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0426 : ledger0426.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0426 : ledger0426.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0426 : ledger0426.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0426 : ledger0426.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0426 : ledger0426.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0426 : ledger0426.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0426 : ledger0426.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0426 : ledger0426.searchHeader ranks0426=true :=
  ledger0426.header_of_parts ranks0426 checkedSlots0426
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0426.rawTestPair ranks0426 u)) pairs0_0426 pairs1_0426 pairs2_0426 pairs3_0426 pairs4_0426 pairs5_0426 pairs6_0426 pairs7_0426)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0426.tailWindow) tail_0_0426 tail_1_0426 tail_2_0426 tail_3_0426 tail_4_0426 tail_5_0426 tail_6_0426 tail_7_0426 tail_8_0426 tail_9_0426 tail_10_0426 tail_11_0426 tail_12_0426 tail_13_0426 tail_14_0426 tail_15_0426)

theorem covered0426 : ledger0426.Certificate :=
  ledger0426.certificate_search ranks0426 checkedHeader0426 (by decide +kernel)

private theorem ordered_0_0457 : ledger0457.sortedSlot ranks0457 0=true :=
  by decide +kernel

private theorem ordered_1_0457 : ledger0457.sortedSlot ranks0457 1=true :=
  by decide +kernel

private theorem ordered_2_0457 : ledger0457.sortedSlot ranks0457 2=true :=
  by decide +kernel

private theorem ordered_3_0457 : ledger0457.sortedSlot ranks0457 3=true :=
  by decide +kernel

private theorem ordered_4_0457 : ledger0457.sortedSlot ranks0457 4=true :=
  by decide +kernel

private theorem ordered_5_0457 : ledger0457.sortedSlot ranks0457 5=true :=
  by decide +kernel

private theorem ordered_6_0457 : ledger0457.sortedSlot ranks0457 6=true :=
  by decide +kernel

private theorem ordered_7_0457 : ledger0457.sortedSlot ranks0457 7=true :=
  by decide +kernel

private theorem names_0_0457 : ledger0457.coveredSlot ranks0457 0=true :=
  by decide +kernel

private theorem names_1_0457 : ledger0457.coveredSlot ranks0457 1=true :=
  by decide +kernel

private theorem names_2_0457 : ledger0457.coveredSlot ranks0457 2=true :=
  by decide +kernel

private theorem names_3_0457 : ledger0457.coveredSlot ranks0457 3=true :=
  by decide +kernel

private theorem names_4_0457 : ledger0457.coveredSlot ranks0457 4=true :=
  by decide +kernel

private theorem names_5_0457 : ledger0457.coveredSlot ranks0457 5=true :=
  by decide +kernel

private theorem names_6_0457 : ledger0457.coveredSlot ranks0457 6=true :=
  by decide +kernel

private theorem names_7_0457 : ledger0457.coveredSlot ranks0457 7=true :=
  by decide +kernel

private theorem checkedSlots0457 : ledger0457.slotChecks ranks0457=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0457.sortedSlot ranks0457 u && ledger0457.coveredSlot ranks0457 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0457,names_0_0457⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0457,names_1_0457⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0457,names_2_0457⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0457,names_3_0457⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0457,names_4_0457⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0457,names_5_0457⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0457,names_6_0457⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0457,names_7_0457⟩)

private theorem pair0_1_0457 : ledger0457.rawTestPair ranks0457 0 1=true :=
  by decide +kernel

private theorem pair0_2_0457 : ledger0457.rawTestPair ranks0457 0 2=true :=
  by decide +kernel

private theorem pair0_3_0457 : ledger0457.rawTestPair ranks0457 0 3=true :=
  by decide +kernel

private theorem pair0_4_0457 : ledger0457.rawTestPair ranks0457 0 4=true :=
  by decide +kernel

private theorem pair0_5_0457 : ledger0457.rawTestPair ranks0457 0 5=true :=
  by decide +kernel

private theorem pair0_6_0457 : ledger0457.rawTestPair ranks0457 0 6=true :=
  by decide +kernel

private theorem pair0_7_0457 : ledger0457.rawTestPair ranks0457 0 7=true :=
  by decide +kernel

private theorem pairs0_0457 : (List.finRange 8).all (ledger0457.rawTestPair ranks0457 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0457.rawTestPair ranks0457 0)
    (by decide +kernel) pair0_1_0457 pair0_2_0457 pair0_3_0457 pair0_4_0457 pair0_5_0457 pair0_6_0457 pair0_7_0457

private theorem pairs1_0457 : (List.finRange 8).all (ledger0457.rawTestPair ranks0457 1)=true :=
  by decide +kernel

private theorem pairs2_0457 : (List.finRange 8).all (ledger0457.rawTestPair ranks0457 2)=true :=
  by decide +kernel

private theorem pairs3_0457 : (List.finRange 8).all (ledger0457.rawTestPair ranks0457 3)=true :=
  by decide +kernel

private theorem pairs4_0457 : (List.finRange 8).all (ledger0457.rawTestPair ranks0457 4)=true :=
  by decide +kernel

private theorem pairs5_0457 : (List.finRange 8).all (ledger0457.rawTestPair ranks0457 5)=true :=
  by decide +kernel

private theorem pairs6_0457 : (List.finRange 8).all (ledger0457.rawTestPair ranks0457 6)=true :=
  by decide +kernel

private theorem pairs7_0457 : (List.finRange 8).all (ledger0457.rawTestPair ranks0457 7)=true :=
  by decide +kernel

private theorem tail_0_0457 : ledger0457.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0457 : ledger0457.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0457 : ledger0457.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0457 : ledger0457.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0457 : ledger0457.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0457 : ledger0457.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0457 : ledger0457.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0457 : ledger0457.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0457 : ledger0457.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0457 : ledger0457.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0457 : ledger0457.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0457 : ledger0457.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0457 : ledger0457.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0457 : ledger0457.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0457 : ledger0457.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0457 : ledger0457.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0457 : ledger0457.searchHeader ranks0457=true :=
  ledger0457.header_of_parts ranks0457 checkedSlots0457
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0457.rawTestPair ranks0457 u)) pairs0_0457 pairs1_0457 pairs2_0457 pairs3_0457 pairs4_0457 pairs5_0457 pairs6_0457 pairs7_0457)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0457.tailWindow) tail_0_0457 tail_1_0457 tail_2_0457 tail_3_0457 tail_4_0457 tail_5_0457 tail_6_0457 tail_7_0457 tail_8_0457 tail_9_0457 tail_10_0457 tail_11_0457 tail_12_0457 tail_13_0457 tail_14_0457 tail_15_0457)

theorem covered0457 : ledger0457.Certificate :=
  ledger0457.certificate_search ranks0457 checkedHeader0457 (by decide +kernel)

private theorem ordered_0_0435 : ledger0435.sortedSlot ranks0435 0=true :=
  by decide +kernel

private theorem ordered_1_0435 : ledger0435.sortedSlot ranks0435 1=true :=
  by decide +kernel

private theorem ordered_2_0435 : ledger0435.sortedSlot ranks0435 2=true :=
  by decide +kernel

private theorem ordered_3_0435 : ledger0435.sortedSlot ranks0435 3=true :=
  by decide +kernel

private theorem ordered_4_0435 : ledger0435.sortedSlot ranks0435 4=true :=
  by decide +kernel

private theorem ordered_5_0435 : ledger0435.sortedSlot ranks0435 5=true :=
  by decide +kernel

private theorem ordered_6_0435 : ledger0435.sortedSlot ranks0435 6=true :=
  by decide +kernel

private theorem ordered_7_0435 : ledger0435.sortedSlot ranks0435 7=true :=
  by decide +kernel

private theorem names_0_0435 : ledger0435.coveredSlot ranks0435 0=true :=
  by decide +kernel

private theorem names_1_0435 : ledger0435.coveredSlot ranks0435 1=true :=
  by decide +kernel

private theorem names_2_0435 : ledger0435.coveredSlot ranks0435 2=true :=
  by decide +kernel

private theorem names_3_0435 : ledger0435.coveredSlot ranks0435 3=true :=
  by decide +kernel

private theorem names_4_0435 : ledger0435.coveredSlot ranks0435 4=true :=
  by decide +kernel

private theorem names_5_0435 : ledger0435.coveredSlot ranks0435 5=true :=
  by decide +kernel

private theorem names_6_0435 : ledger0435.coveredSlot ranks0435 6=true :=
  by decide +kernel

private theorem names_7_0435 : ledger0435.coveredSlot ranks0435 7=true :=
  by decide +kernel

private theorem checkedSlots0435 : ledger0435.slotChecks ranks0435=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0435.sortedSlot ranks0435 u && ledger0435.coveredSlot ranks0435 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0435,names_0_0435⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0435,names_1_0435⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0435,names_2_0435⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0435,names_3_0435⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0435,names_4_0435⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0435,names_5_0435⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0435,names_6_0435⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0435,names_7_0435⟩)

private theorem pairs0_0435 : (List.finRange 8).all (ledger0435.rawTestPair ranks0435 0)=true :=
  by decide +kernel

private theorem pairs1_0435 : (List.finRange 8).all (ledger0435.rawTestPair ranks0435 1)=true :=
  by decide +kernel

private theorem pairs2_0435 : (List.finRange 8).all (ledger0435.rawTestPair ranks0435 2)=true :=
  by decide +kernel

private theorem pairs3_0435 : (List.finRange 8).all (ledger0435.rawTestPair ranks0435 3)=true :=
  by decide +kernel

private theorem pair4_5_0435 : ledger0435.rawTestPair ranks0435 4 5=true :=
  by decide +kernel

private theorem pair4_6_0435 : ledger0435.rawTestPair ranks0435 4 6=true :=
  by decide +kernel

private theorem pair4_7_0435 : ledger0435.rawTestPair ranks0435 4 7=true :=
  by decide +kernel

private theorem pairs4_0435 : (List.finRange 8).all (ledger0435.rawTestPair ranks0435 4)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0435.rawTestPair ranks0435 4)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair4_5_0435 pair4_6_0435 pair4_7_0435

private theorem pairs5_0435 : (List.finRange 8).all (ledger0435.rawTestPair ranks0435 5)=true :=
  by decide +kernel

private theorem pairs6_0435 : (List.finRange 8).all (ledger0435.rawTestPair ranks0435 6)=true :=
  by decide +kernel

private theorem pairs7_0435 : (List.finRange 8).all (ledger0435.rawTestPair ranks0435 7)=true :=
  by decide +kernel

private theorem tail_0_0435 : ledger0435.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0435 : ledger0435.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0435 : ledger0435.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0435 : ledger0435.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0435 : ledger0435.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0435 : ledger0435.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0435 : ledger0435.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0435 : ledger0435.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0435 : ledger0435.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0435 : ledger0435.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0435 : ledger0435.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0435 : ledger0435.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0435 : ledger0435.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0435 : ledger0435.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0435 : ledger0435.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0435 : ledger0435.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0435 : ledger0435.searchHeader ranks0435=true :=
  ledger0435.header_of_parts ranks0435 checkedSlots0435
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0435.rawTestPair ranks0435 u)) pairs0_0435 pairs1_0435 pairs2_0435 pairs3_0435 pairs4_0435 pairs5_0435 pairs6_0435 pairs7_0435)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0435.tailWindow) tail_0_0435 tail_1_0435 tail_2_0435 tail_3_0435 tail_4_0435 tail_5_0435 tail_6_0435 tail_7_0435 tail_8_0435 tail_9_0435 tail_10_0435 tail_11_0435 tail_12_0435 tail_13_0435 tail_14_0435 tail_15_0435)

theorem covered0435 : ledger0435.Certificate :=
  ledger0435.certificate_search ranks0435 checkedHeader0435 (by decide +kernel)

private theorem ordered_0_0389 : ledger0389.sortedSlot ranks0389 0=true :=
  by decide +kernel

private theorem ordered_1_0389 : ledger0389.sortedSlot ranks0389 1=true :=
  by decide +kernel

private theorem ordered_2_0389 : ledger0389.sortedSlot ranks0389 2=true :=
  by decide +kernel

private theorem ordered_3_0389 : ledger0389.sortedSlot ranks0389 3=true :=
  by decide +kernel

private theorem ordered_4_0389 : ledger0389.sortedSlot ranks0389 4=true :=
  by decide +kernel

private theorem ordered_5_0389 : ledger0389.sortedSlot ranks0389 5=true :=
  by decide +kernel

private theorem ordered_6_0389 : ledger0389.sortedSlot ranks0389 6=true :=
  by decide +kernel

private theorem ordered_7_0389 : ledger0389.sortedSlot ranks0389 7=true :=
  by decide +kernel

private theorem names_0_0389 : ledger0389.coveredSlot ranks0389 0=true :=
  by decide +kernel

private theorem names_1_0389 : ledger0389.coveredSlot ranks0389 1=true :=
  by decide +kernel

private theorem names_2_0389 : ledger0389.coveredSlot ranks0389 2=true :=
  by decide +kernel

private theorem names_3_0389 : ledger0389.coveredSlot ranks0389 3=true :=
  by decide +kernel

private theorem names_4_0389 : ledger0389.coveredSlot ranks0389 4=true :=
  by decide +kernel

private theorem names_5_0389 : ledger0389.coveredSlot ranks0389 5=true :=
  by decide +kernel

private theorem names_6_0389 : ledger0389.coveredSlot ranks0389 6=true :=
  by decide +kernel

private theorem names_7_0389 : ledger0389.coveredSlot ranks0389 7=true :=
  by decide +kernel

private theorem checkedSlots0389 : ledger0389.slotChecks ranks0389=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0389.sortedSlot ranks0389 u && ledger0389.coveredSlot ranks0389 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0389,names_0_0389⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0389,names_1_0389⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0389,names_2_0389⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0389,names_3_0389⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0389,names_4_0389⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0389,names_5_0389⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0389,names_6_0389⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0389,names_7_0389⟩)

private theorem pairs0_0389 : (List.finRange 8).all (ledger0389.rawTestPair ranks0389 0)=true :=
  by decide +kernel

private theorem pairs1_0389 : (List.finRange 8).all (ledger0389.rawTestPair ranks0389 1)=true :=
  by decide +kernel

private theorem pairs2_0389 : (List.finRange 8).all (ledger0389.rawTestPair ranks0389 2)=true :=
  by decide +kernel

private theorem pairs3_0389 : (List.finRange 8).all (ledger0389.rawTestPair ranks0389 3)=true :=
  by decide +kernel

private theorem pairs4_0389 : (List.finRange 8).all (ledger0389.rawTestPair ranks0389 4)=true :=
  by decide +kernel

private theorem pairs5_0389 : (List.finRange 8).all (ledger0389.rawTestPair ranks0389 5)=true :=
  by decide +kernel

private theorem pairs6_0389 : (List.finRange 8).all (ledger0389.rawTestPair ranks0389 6)=true :=
  by decide +kernel

private theorem pairs7_0389 : (List.finRange 8).all (ledger0389.rawTestPair ranks0389 7)=true :=
  by decide +kernel

private theorem tail_0_0389 : ledger0389.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0389 : ledger0389.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0389 : ledger0389.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0389 : ledger0389.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0389 : ledger0389.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0389 : ledger0389.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0389 : ledger0389.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0389 : ledger0389.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0389 : ledger0389.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0389 : ledger0389.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0389 : ledger0389.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0389 : ledger0389.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0389 : ledger0389.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0389 : ledger0389.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0389 : ledger0389.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0389 : ledger0389.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0389 : ledger0389.searchHeader ranks0389=true :=
  ledger0389.header_of_parts ranks0389 checkedSlots0389
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0389.rawTestPair ranks0389 u)) pairs0_0389 pairs1_0389 pairs2_0389 pairs3_0389 pairs4_0389 pairs5_0389 pairs6_0389 pairs7_0389)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0389.tailWindow) tail_0_0389 tail_1_0389 tail_2_0389 tail_3_0389 tail_4_0389 tail_5_0389 tail_6_0389 tail_7_0389 tail_8_0389 tail_9_0389 tail_10_0389 tail_11_0389 tail_12_0389 tail_13_0389 tail_14_0389 tail_15_0389)

private def state0389_0000 : PriceSearch.SearchPosition := ledger0389.rootPosition

private theorem verified0389_0000 : state0389_0000.Tested ledger0389 ranks0389 :=
  by decide +kernel

theorem covered0389 : ledger0389.Certificate :=
  ledger0389.certificate_search ranks0389 checkedHeader0389 verified0389_0000

private theorem ordered_0_0496 : ledger0496.sortedSlot ranks0496 0=true :=
  by decide +kernel

private theorem ordered_1_0496 : ledger0496.sortedSlot ranks0496 1=true :=
  by decide +kernel

private theorem ordered_2_0496 : ledger0496.sortedSlot ranks0496 2=true :=
  by decide +kernel

private theorem ordered_3_0496 : ledger0496.sortedSlot ranks0496 3=true :=
  by decide +kernel

private theorem ordered_4_0496 : ledger0496.sortedSlot ranks0496 4=true :=
  by decide +kernel

private theorem ordered_5_0496 : ledger0496.sortedSlot ranks0496 5=true :=
  by decide +kernel

private theorem ordered_6_0496 : ledger0496.sortedSlot ranks0496 6=true :=
  by decide +kernel

private theorem ordered_7_0496 : ledger0496.sortedSlot ranks0496 7=true :=
  by decide +kernel

private theorem names_0_0496 : ledger0496.coveredSlot ranks0496 0=true :=
  by decide +kernel

private theorem names_1_0496 : ledger0496.coveredSlot ranks0496 1=true :=
  by decide +kernel

private theorem names_2_0496 : ledger0496.coveredSlot ranks0496 2=true :=
  by decide +kernel

private theorem names_3_0496 : ledger0496.coveredSlot ranks0496 3=true :=
  by decide +kernel

private theorem names_4_0496 : ledger0496.coveredSlot ranks0496 4=true :=
  by decide +kernel

private theorem names_5_0496 : ledger0496.coveredSlot ranks0496 5=true :=
  by decide +kernel

private theorem names_6_0496 : ledger0496.coveredSlot ranks0496 6=true :=
  by decide +kernel

private theorem names_7_0496 : ledger0496.coveredSlot ranks0496 7=true :=
  by decide +kernel

private theorem checkedSlots0496 : ledger0496.slotChecks ranks0496=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0496.sortedSlot ranks0496 u && ledger0496.coveredSlot ranks0496 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0496,names_0_0496⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0496,names_1_0496⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0496,names_2_0496⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0496,names_3_0496⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0496,names_4_0496⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0496,names_5_0496⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0496,names_6_0496⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0496,names_7_0496⟩)

private theorem pairs0_0496 : (List.finRange 8).all (ledger0496.rawTestPair ranks0496 0)=true :=
  by decide +kernel

private theorem pairs1_0496 : (List.finRange 8).all (ledger0496.rawTestPair ranks0496 1)=true :=
  by decide +kernel

private theorem pair2_3_0496 : ledger0496.rawTestPair ranks0496 2 3=true :=
  by decide +kernel

private theorem pair2_4_0496 : ledger0496.rawTestPair ranks0496 2 4=true :=
  by decide +kernel

private theorem pair2_5_0496 : ledger0496.rawTestPair ranks0496 2 5=true :=
  by decide +kernel

private theorem pair2_6_0496 : ledger0496.rawTestPair ranks0496 2 6=true :=
  by decide +kernel

private theorem pair2_7_0496 : ledger0496.rawTestPair ranks0496 2 7=true :=
  by decide +kernel

private theorem pairs2_0496 : (List.finRange 8).all (ledger0496.rawTestPair ranks0496 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0496.rawTestPair ranks0496 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0496 pair2_4_0496 pair2_5_0496 pair2_6_0496 pair2_7_0496

private theorem pairs3_0496 : (List.finRange 8).all (ledger0496.rawTestPair ranks0496 3)=true :=
  by decide +kernel

private theorem pairs4_0496 : (List.finRange 8).all (ledger0496.rawTestPair ranks0496 4)=true :=
  by decide +kernel

private theorem pairs5_0496 : (List.finRange 8).all (ledger0496.rawTestPair ranks0496 5)=true :=
  by decide +kernel

private theorem pairs6_0496 : (List.finRange 8).all (ledger0496.rawTestPair ranks0496 6)=true :=
  by decide +kernel

private theorem pairs7_0496 : (List.finRange 8).all (ledger0496.rawTestPair ranks0496 7)=true :=
  by decide +kernel

private theorem tail_0_0496 : ledger0496.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0496 : ledger0496.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0496 : ledger0496.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0496 : ledger0496.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0496 : ledger0496.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0496 : ledger0496.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0496 : ledger0496.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0496 : ledger0496.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0496 : ledger0496.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0496 : ledger0496.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0496 : ledger0496.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0496 : ledger0496.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0496 : ledger0496.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0496 : ledger0496.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0496 : ledger0496.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0496 : ledger0496.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0496 : ledger0496.searchHeader ranks0496=true :=
  ledger0496.header_of_parts ranks0496 checkedSlots0496
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0496.rawTestPair ranks0496 u)) pairs0_0496 pairs1_0496 pairs2_0496 pairs3_0496 pairs4_0496 pairs5_0496 pairs6_0496 pairs7_0496)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0496.tailWindow) tail_0_0496 tail_1_0496 tail_2_0496 tail_3_0496 tail_4_0496 tail_5_0496 tail_6_0496 tail_7_0496 tail_8_0496 tail_9_0496 tail_10_0496 tail_11_0496 tail_12_0496 tail_13_0496 tail_14_0496 tail_15_0496)

private def state0496_0000 : PriceSearch.SearchPosition := ledger0496.rootPosition

private theorem verified0496_0000 : state0496_0000.Tested ledger0496 ranks0496 :=
  by decide +kernel

theorem covered0496 : ledger0496.Certificate :=
  ledger0496.certificate_search ranks0496 checkedHeader0496 verified0496_0000

private theorem ordered_0_0506 : ledger0506.sortedSlot ranks0506 0=true :=
  by decide +kernel

private theorem ordered_1_0506 : ledger0506.sortedSlot ranks0506 1=true :=
  by decide +kernel

private theorem ordered_2_0506 : ledger0506.sortedSlot ranks0506 2=true :=
  by decide +kernel

private theorem ordered_3_0506 : ledger0506.sortedSlot ranks0506 3=true :=
  by decide +kernel

private theorem ordered_4_0506 : ledger0506.sortedSlot ranks0506 4=true :=
  by decide +kernel

private theorem ordered_5_0506 : ledger0506.sortedSlot ranks0506 5=true :=
  by decide +kernel

private theorem ordered_6_0506 : ledger0506.sortedSlot ranks0506 6=true :=
  by decide +kernel

private theorem ordered_7_0506 : ledger0506.sortedSlot ranks0506 7=true :=
  by decide +kernel

private theorem names_0_0506 : ledger0506.coveredSlot ranks0506 0=true :=
  by decide +kernel

private theorem names_1_0506 : ledger0506.coveredSlot ranks0506 1=true :=
  by decide +kernel

private theorem names_2_0506 : ledger0506.coveredSlot ranks0506 2=true :=
  by decide +kernel

private theorem names_3_0506 : ledger0506.coveredSlot ranks0506 3=true :=
  by decide +kernel

private theorem names_4_0506 : ledger0506.coveredSlot ranks0506 4=true :=
  by decide +kernel

private theorem names_5_0506 : ledger0506.coveredSlot ranks0506 5=true :=
  by decide +kernel

private theorem names_6_0506 : ledger0506.coveredSlot ranks0506 6=true :=
  by decide +kernel

private theorem names_7_0506 : ledger0506.coveredSlot ranks0506 7=true :=
  by decide +kernel

private theorem checkedSlots0506 : ledger0506.slotChecks ranks0506=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0506.sortedSlot ranks0506 u && ledger0506.coveredSlot ranks0506 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0506,names_0_0506⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0506,names_1_0506⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0506,names_2_0506⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0506,names_3_0506⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0506,names_4_0506⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0506,names_5_0506⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0506,names_6_0506⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0506,names_7_0506⟩)

private theorem pairs0_0506 : (List.finRange 8).all (ledger0506.rawTestPair ranks0506 0)=true :=
  by decide +kernel

private theorem pairs1_0506 : (List.finRange 8).all (ledger0506.rawTestPair ranks0506 1)=true :=
  by decide +kernel

private theorem pair2_3_0506 : ledger0506.rawTestPair ranks0506 2 3=true :=
  by decide +kernel

private theorem pair2_4_0506 : ledger0506.rawTestPair ranks0506 2 4=true :=
  by decide +kernel

private theorem pair2_5_0506 : ledger0506.rawTestPair ranks0506 2 5=true :=
  by decide +kernel

private theorem pair2_6_0506 : ledger0506.rawTestPair ranks0506 2 6=true :=
  by decide +kernel

private theorem pair2_7_0506 : ledger0506.rawTestPair ranks0506 2 7=true :=
  by decide +kernel

private theorem pairs2_0506 : (List.finRange 8).all (ledger0506.rawTestPair ranks0506 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0506.rawTestPair ranks0506 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0506 pair2_4_0506 pair2_5_0506 pair2_6_0506 pair2_7_0506

private theorem pairs3_0506 : (List.finRange 8).all (ledger0506.rawTestPair ranks0506 3)=true :=
  by decide +kernel

private theorem pairs4_0506 : (List.finRange 8).all (ledger0506.rawTestPair ranks0506 4)=true :=
  by decide +kernel

private theorem pairs5_0506 : (List.finRange 8).all (ledger0506.rawTestPair ranks0506 5)=true :=
  by decide +kernel

private theorem pairs6_0506 : (List.finRange 8).all (ledger0506.rawTestPair ranks0506 6)=true :=
  by decide +kernel

private theorem pairs7_0506 : (List.finRange 8).all (ledger0506.rawTestPair ranks0506 7)=true :=
  by decide +kernel

private theorem tail_0_0506 : ledger0506.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0506 : ledger0506.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0506 : ledger0506.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0506 : ledger0506.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0506 : ledger0506.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0506 : ledger0506.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0506 : ledger0506.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0506 : ledger0506.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0506 : ledger0506.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0506 : ledger0506.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0506 : ledger0506.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0506 : ledger0506.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0506 : ledger0506.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0506 : ledger0506.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0506 : ledger0506.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0506 : ledger0506.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0506 : ledger0506.searchHeader ranks0506=true :=
  ledger0506.header_of_parts ranks0506 checkedSlots0506
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0506.rawTestPair ranks0506 u)) pairs0_0506 pairs1_0506 pairs2_0506 pairs3_0506 pairs4_0506 pairs5_0506 pairs6_0506 pairs7_0506)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0506.tailWindow) tail_0_0506 tail_1_0506 tail_2_0506 tail_3_0506 tail_4_0506 tail_5_0506 tail_6_0506 tail_7_0506 tail_8_0506 tail_9_0506 tail_10_0506 tail_11_0506 tail_12_0506 tail_13_0506 tail_14_0506 tail_15_0506)

private def state0506_0000 : PriceSearch.SearchPosition := ledger0506.rootPosition

private theorem verified0506_0000 : state0506_0000.Tested ledger0506 ranks0506 :=
  by decide +kernel

theorem covered0506 : ledger0506.Certificate :=
  ledger0506.certificate_search ranks0506 checkedHeader0506 verified0506_0000

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0380 : ledger0380.sortedSlot ranks0380 0=true :=
  by decide +kernel

private theorem ordered_1_0380 : ledger0380.sortedSlot ranks0380 1=true :=
  by decide +kernel

private theorem ordered_2_0380 : ledger0380.sortedSlot ranks0380 2=true :=
  by decide +kernel

private theorem ordered_3_0380 : ledger0380.sortedSlot ranks0380 3=true :=
  by decide +kernel

private theorem ordered_4_0380 : ledger0380.sortedSlot ranks0380 4=true :=
  by decide +kernel

private theorem ordered_5_0380 : ledger0380.sortedSlot ranks0380 5=true :=
  by decide +kernel

private theorem ordered_6_0380 : ledger0380.sortedSlot ranks0380 6=true :=
  by decide +kernel

private theorem ordered_7_0380 : ledger0380.sortedSlot ranks0380 7=true :=
  by decide +kernel

private theorem names_0_0380 : ledger0380.coveredSlot ranks0380 0=true :=
  by decide +kernel

private theorem names_1_0380 : ledger0380.coveredSlot ranks0380 1=true :=
  by decide +kernel

private theorem names_2_0380 : ledger0380.coveredSlot ranks0380 2=true :=
  by decide +kernel

private theorem names_3_0380 : ledger0380.coveredSlot ranks0380 3=true :=
  by decide +kernel

private theorem names_4_0380 : ledger0380.coveredSlot ranks0380 4=true :=
  by decide +kernel

private theorem names_5_0380 : ledger0380.coveredSlot ranks0380 5=true :=
  by decide +kernel

private theorem names_6_0380 : ledger0380.coveredSlot ranks0380 6=true :=
  by decide +kernel

private theorem names_7_0380 : ledger0380.coveredSlot ranks0380 7=true :=
  by decide +kernel

private theorem checkedSlots0380 : ledger0380.slotChecks ranks0380=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0380.sortedSlot ranks0380 u && ledger0380.coveredSlot ranks0380 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0380,names_0_0380⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0380,names_1_0380⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0380,names_2_0380⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0380,names_3_0380⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0380,names_4_0380⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0380,names_5_0380⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0380,names_6_0380⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0380,names_7_0380⟩)

private theorem pair0_1_0380 : ledger0380.rawTestPair ranks0380 0 1=true :=
  by decide +kernel

private theorem pair0_2_0380 : ledger0380.rawTestPair ranks0380 0 2=true :=
  by decide +kernel

private theorem pair0_3_0380 : ledger0380.rawTestPair ranks0380 0 3=true :=
  by decide +kernel

private theorem pair0_4_0380 : ledger0380.rawTestPair ranks0380 0 4=true :=
  by decide +kernel

private theorem pair0_5_0380 : ledger0380.rawTestPair ranks0380 0 5=true :=
  by decide +kernel

private theorem pair0_6_0380 : ledger0380.rawTestPair ranks0380 0 6=true :=
  by decide +kernel

private theorem pair0_7_0380 : ledger0380.rawTestPair ranks0380 0 7=true :=
  by decide +kernel

private theorem pairs0_0380 : (List.finRange 8).all (ledger0380.rawTestPair ranks0380 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0380.rawTestPair ranks0380 0)
    (by decide +kernel) pair0_1_0380 pair0_2_0380 pair0_3_0380 pair0_4_0380 pair0_5_0380 pair0_6_0380 pair0_7_0380

private theorem pairs1_0380 : (List.finRange 8).all (ledger0380.rawTestPair ranks0380 1)=true :=
  by decide +kernel

private theorem pairs2_0380 : (List.finRange 8).all (ledger0380.rawTestPair ranks0380 2)=true :=
  by decide +kernel

private theorem pairs3_0380 : (List.finRange 8).all (ledger0380.rawTestPair ranks0380 3)=true :=
  by decide +kernel

private theorem pairs4_0380 : (List.finRange 8).all (ledger0380.rawTestPair ranks0380 4)=true :=
  by decide +kernel

private theorem pairs5_0380 : (List.finRange 8).all (ledger0380.rawTestPair ranks0380 5)=true :=
  by decide +kernel

private theorem pairs6_0380 : (List.finRange 8).all (ledger0380.rawTestPair ranks0380 6)=true :=
  by decide +kernel

private theorem pairs7_0380 : (List.finRange 8).all (ledger0380.rawTestPair ranks0380 7)=true :=
  by decide +kernel

private theorem tail_0_0380 : ledger0380.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0380 : ledger0380.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0380 : ledger0380.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0380 : ledger0380.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0380 : ledger0380.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0380 : ledger0380.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0380 : ledger0380.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0380 : ledger0380.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0380 : ledger0380.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0380 : ledger0380.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0380 : ledger0380.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0380 : ledger0380.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0380 : ledger0380.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0380 : ledger0380.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0380 : ledger0380.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0380 : ledger0380.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0380 : ledger0380.searchHeader ranks0380=true :=
  ledger0380.header_of_parts ranks0380 checkedSlots0380
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0380.rawTestPair ranks0380 u)) pairs0_0380 pairs1_0380 pairs2_0380 pairs3_0380 pairs4_0380 pairs5_0380 pairs6_0380 pairs7_0380)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0380.tailWindow) tail_0_0380 tail_1_0380 tail_2_0380 tail_3_0380 tail_4_0380 tail_5_0380 tail_6_0380 tail_7_0380 tail_8_0380 tail_9_0380 tail_10_0380 tail_11_0380 tail_12_0380 tail_13_0380 tail_14_0380 tail_15_0380)

private def state0380_0000 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,3)],[0,2,5,6,7],705429504⟩

private theorem verified0380_0000 : state0380_0000.Tested ledger0380 ranks0380 :=
  by decide +kernel

private def state0380_0001 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],254656512⟩

private def saved0380_0001 : PriceSearch.Saved ledger0380 ranks0380 :=
  PriceSearch.Saved.insert state0380_0000 verified0380_0000 (
    PriceSearch.Saved.empty ledger0380 ranks0380)

private theorem verified0380_0001 : state0380_0001.Tested ledger0380 ranks0380 :=
  saved0380_0001.completes state0380_0001 (by decide +kernel)

private def state0380_0002 : PriceSearch.SearchPosition := ledger0380.rootPosition

private def saved0380_0002 : PriceSearch.Saved ledger0380 ranks0380 :=
  PriceSearch.Saved.insert state0380_0001 verified0380_0001 (
    PriceSearch.Saved.empty ledger0380 ranks0380)

private theorem verified0380_0002 : state0380_0002.Tested ledger0380 ranks0380 :=
  saved0380_0002.completes state0380_0002 (by decide +kernel)

theorem covered0380 : ledger0380.Certificate :=
  ledger0380.certificate_search ranks0380 checkedHeader0380 verified0380_0002

end Levine.BookPair.PriceChecks
