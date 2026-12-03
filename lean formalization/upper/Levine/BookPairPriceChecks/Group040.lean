import Levine.BookPairPriceData.Part063
import Levine.BookPairPriceData.Part064
import Levine.BookPairPriceRankData.Part063
import Levine.BookPairPriceRankData.Part064
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_7655 : ledger7655.sortedSlot ranks7655 0=true :=
  by decide +kernel

private theorem ordered_1_7655 : ledger7655.sortedSlot ranks7655 1=true :=
  by decide +kernel

private theorem ordered_2_7655 : ledger7655.sortedSlot ranks7655 2=true :=
  by decide +kernel

private theorem ordered_3_7655 : ledger7655.sortedSlot ranks7655 3=true :=
  by decide +kernel

private theorem ordered_4_7655 : ledger7655.sortedSlot ranks7655 4=true :=
  by decide +kernel

private theorem ordered_5_7655 : ledger7655.sortedSlot ranks7655 5=true :=
  by decide +kernel

private theorem ordered_6_7655 : ledger7655.sortedSlot ranks7655 6=true :=
  by decide +kernel

private theorem ordered_7_7655 : ledger7655.sortedSlot ranks7655 7=true :=
  by decide +kernel

private theorem names_0_7655 : ledger7655.coveredSlot ranks7655 0=true :=
  by decide +kernel

private theorem names_1_7655 : ledger7655.coveredSlot ranks7655 1=true :=
  by decide +kernel

private theorem names_2_7655 : ledger7655.coveredSlot ranks7655 2=true :=
  by decide +kernel

private theorem names_3_7655 : ledger7655.coveredSlot ranks7655 3=true :=
  by decide +kernel

private theorem names_4_7655 : ledger7655.coveredSlot ranks7655 4=true :=
  by decide +kernel

private theorem names_5_7655 : ledger7655.coveredSlot ranks7655 5=true :=
  by decide +kernel

private theorem names_6_7655 : ledger7655.coveredSlot ranks7655 6=true :=
  by decide +kernel

private theorem names_7_7655 : ledger7655.coveredSlot ranks7655 7=true :=
  by decide +kernel

private theorem checkedSlots7655 : ledger7655.slotChecks ranks7655=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger7655.sortedSlot ranks7655 u && ledger7655.coveredSlot ranks7655 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_7655,names_0_7655⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_7655,names_1_7655⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_7655,names_2_7655⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_7655,names_3_7655⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_7655,names_4_7655⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_7655,names_5_7655⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_7655,names_6_7655⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_7655,names_7_7655⟩)

theorem covered7655 : ledger7655.Certificate :=
  ledger7655.certificate_fixed ranks7655 checkedSlots7655 (by decide +kernel)

private theorem ordered_0_7778 : ledger7778.sortedSlot ranks7778 0=true :=
  by decide +kernel

private theorem ordered_1_7778 : ledger7778.sortedSlot ranks7778 1=true :=
  by decide +kernel

private theorem ordered_2_7778 : ledger7778.sortedSlot ranks7778 2=true :=
  by decide +kernel

private theorem ordered_3_7778 : ledger7778.sortedSlot ranks7778 3=true :=
  by decide +kernel

private theorem ordered_4_7778 : ledger7778.sortedSlot ranks7778 4=true :=
  by decide +kernel

private theorem ordered_5_7778 : ledger7778.sortedSlot ranks7778 5=true :=
  by decide +kernel

private theorem ordered_6_7778 : ledger7778.sortedSlot ranks7778 6=true :=
  by decide +kernel

private theorem ordered_7_7778 : ledger7778.sortedSlot ranks7778 7=true :=
  by decide +kernel

private theorem names_0_7778 : ledger7778.coveredSlot ranks7778 0=true :=
  by decide +kernel

private theorem names_1_7778 : ledger7778.coveredSlot ranks7778 1=true :=
  by decide +kernel

private theorem names_2_7778 : ledger7778.coveredSlot ranks7778 2=true :=
  by decide +kernel

private theorem names_3_7778 : ledger7778.coveredSlot ranks7778 3=true :=
  by decide +kernel

private theorem names_4_7778 : ledger7778.coveredSlot ranks7778 4=true :=
  by decide +kernel

private theorem names_5_7778 : ledger7778.coveredSlot ranks7778 5=true :=
  by decide +kernel

private theorem names_6_7778 : ledger7778.coveredSlot ranks7778 6=true :=
  by decide +kernel

private theorem names_7_7778 : ledger7778.coveredSlot ranks7778 7=true :=
  by decide +kernel

private theorem checkedSlots7778 : ledger7778.slotChecks ranks7778=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger7778.sortedSlot ranks7778 u && ledger7778.coveredSlot ranks7778 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_7778,names_0_7778⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_7778,names_1_7778⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_7778,names_2_7778⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_7778,names_3_7778⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_7778,names_4_7778⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_7778,names_5_7778⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_7778,names_6_7778⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_7778,names_7_7778⟩)

theorem covered7778 : ledger7778.Certificate :=
  ledger7778.certificate_fixed ranks7778 checkedSlots7778 (by decide +kernel)

private theorem ordered_0_7067 : ledger7067.sortedSlot ranks7067 0=true :=
  by decide +kernel

private theorem ordered_1_7067 : ledger7067.sortedSlot ranks7067 1=true :=
  by decide +kernel

private theorem ordered_2_7067 : ledger7067.sortedSlot ranks7067 2=true :=
  by decide +kernel

private theorem ordered_3_7067 : ledger7067.sortedSlot ranks7067 3=true :=
  by decide +kernel

private theorem ordered_4_7067 : ledger7067.sortedSlot ranks7067 4=true :=
  by decide +kernel

private theorem ordered_5_7067 : ledger7067.sortedSlot ranks7067 5=true :=
  by decide +kernel

private theorem ordered_6_7067 : ledger7067.sortedSlot ranks7067 6=true :=
  by decide +kernel

private theorem ordered_7_7067 : ledger7067.sortedSlot ranks7067 7=true :=
  by decide +kernel

private theorem names_0_7067 : ledger7067.coveredSlot ranks7067 0=true :=
  by decide +kernel

private theorem names_1_7067 : ledger7067.coveredSlot ranks7067 1=true :=
  by decide +kernel

private theorem names_2_7067 : ledger7067.coveredSlot ranks7067 2=true :=
  by decide +kernel

private theorem names_3_7067 : ledger7067.coveredSlot ranks7067 3=true :=
  by decide +kernel

private theorem names_4_7067 : ledger7067.coveredSlot ranks7067 4=true :=
  by decide +kernel

private theorem names_5_7067 : ledger7067.coveredSlot ranks7067 5=true :=
  by decide +kernel

private theorem names_6_7067 : ledger7067.coveredSlot ranks7067 6=true :=
  by decide +kernel

private theorem names_7_7067 : ledger7067.coveredSlot ranks7067 7=true :=
  by decide +kernel

private theorem checkedSlots7067 : ledger7067.slotChecks ranks7067=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger7067.sortedSlot ranks7067 u && ledger7067.coveredSlot ranks7067 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_7067,names_0_7067⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_7067,names_1_7067⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_7067,names_2_7067⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_7067,names_3_7067⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_7067,names_4_7067⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_7067,names_5_7067⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_7067,names_6_7067⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_7067,names_7_7067⟩)

theorem covered7067 : ledger7067.Certificate :=
  ledger7067.certificate_fixed ranks7067 checkedSlots7067 (by decide +kernel)

private theorem ordered_0_7366 : ledger7366.sortedSlot ranks7366 0=true :=
  by decide +kernel

private theorem ordered_1_7366 : ledger7366.sortedSlot ranks7366 1=true :=
  by decide +kernel

private theorem ordered_2_7366 : ledger7366.sortedSlot ranks7366 2=true :=
  by decide +kernel

private theorem ordered_3_7366 : ledger7366.sortedSlot ranks7366 3=true :=
  by decide +kernel

private theorem ordered_4_7366 : ledger7366.sortedSlot ranks7366 4=true :=
  by decide +kernel

private theorem ordered_5_7366 : ledger7366.sortedSlot ranks7366 5=true :=
  by decide +kernel

private theorem ordered_6_7366 : ledger7366.sortedSlot ranks7366 6=true :=
  by decide +kernel

private theorem ordered_7_7366 : ledger7366.sortedSlot ranks7366 7=true :=
  by decide +kernel

private theorem names_0_7366 : ledger7366.coveredSlot ranks7366 0=true :=
  by decide +kernel

private theorem names_1_7366 : ledger7366.coveredSlot ranks7366 1=true :=
  by decide +kernel

private theorem names_2_7366 : ledger7366.coveredSlot ranks7366 2=true :=
  by decide +kernel

private theorem names_3_7366 : ledger7366.coveredSlot ranks7366 3=true :=
  by decide +kernel

private theorem names_4_7366 : ledger7366.coveredSlot ranks7366 4=true :=
  by decide +kernel

private theorem names_5_7366 : ledger7366.coveredSlot ranks7366 5=true :=
  by decide +kernel

private theorem names_6_7366 : ledger7366.coveredSlot ranks7366 6=true :=
  by decide +kernel

private theorem names_7_7366 : ledger7366.coveredSlot ranks7366 7=true :=
  by decide +kernel

private theorem checkedSlots7366 : ledger7366.slotChecks ranks7366=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger7366.sortedSlot ranks7366 u && ledger7366.coveredSlot ranks7366 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_7366,names_0_7366⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_7366,names_1_7366⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_7366,names_2_7366⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_7366,names_3_7366⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_7366,names_4_7366⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_7366,names_5_7366⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_7366,names_6_7366⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_7366,names_7_7366⟩)

theorem covered7366 : ledger7366.Certificate :=
  ledger7366.certificate_fixed ranks7366 checkedSlots7366 (by decide +kernel)

private theorem ordered_0_7707 : ledger7707.sortedSlot ranks7707 0=true :=
  by decide +kernel

private theorem ordered_1_7707 : ledger7707.sortedSlot ranks7707 1=true :=
  by decide +kernel

private theorem ordered_2_7707 : ledger7707.sortedSlot ranks7707 2=true :=
  by decide +kernel

private theorem ordered_3_7707 : ledger7707.sortedSlot ranks7707 3=true :=
  by decide +kernel

private theorem ordered_4_7707 : ledger7707.sortedSlot ranks7707 4=true :=
  by decide +kernel

private theorem ordered_5_7707 : ledger7707.sortedSlot ranks7707 5=true :=
  by decide +kernel

private theorem ordered_6_7707 : ledger7707.sortedSlot ranks7707 6=true :=
  by decide +kernel

private theorem ordered_7_7707 : ledger7707.sortedSlot ranks7707 7=true :=
  by decide +kernel

private theorem names_0_7707 : ledger7707.coveredSlot ranks7707 0=true :=
  by decide +kernel

private theorem names_1_7707 : ledger7707.coveredSlot ranks7707 1=true :=
  by decide +kernel

private theorem names_2_7707 : ledger7707.coveredSlot ranks7707 2=true :=
  by decide +kernel

private theorem names_3_7707 : ledger7707.coveredSlot ranks7707 3=true :=
  by decide +kernel

private theorem names_4_7707 : ledger7707.coveredSlot ranks7707 4=true :=
  by decide +kernel

private theorem names_5_7707 : ledger7707.coveredSlot ranks7707 5=true :=
  by decide +kernel

private theorem names_6_7707 : ledger7707.coveredSlot ranks7707 6=true :=
  by decide +kernel

private theorem names_7_7707 : ledger7707.coveredSlot ranks7707 7=true :=
  by decide +kernel

private theorem checkedSlots7707 : ledger7707.slotChecks ranks7707=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger7707.sortedSlot ranks7707 u && ledger7707.coveredSlot ranks7707 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_7707,names_0_7707⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_7707,names_1_7707⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_7707,names_2_7707⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_7707,names_3_7707⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_7707,names_4_7707⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_7707,names_5_7707⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_7707,names_6_7707⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_7707,names_7_7707⟩)

theorem covered7707 : ledger7707.Certificate :=
  ledger7707.certificate_fixed ranks7707 checkedSlots7707 (by decide +kernel)

private theorem ordered_0_7822 : ledger7822.sortedSlot ranks7822 0=true :=
  by decide +kernel

private theorem ordered_1_7822 : ledger7822.sortedSlot ranks7822 1=true :=
  by decide +kernel

private theorem ordered_2_7822 : ledger7822.sortedSlot ranks7822 2=true :=
  by decide +kernel

private theorem ordered_3_7822 : ledger7822.sortedSlot ranks7822 3=true :=
  by decide +kernel

private theorem ordered_4_7822 : ledger7822.sortedSlot ranks7822 4=true :=
  by decide +kernel

private theorem ordered_5_7822 : ledger7822.sortedSlot ranks7822 5=true :=
  by decide +kernel

private theorem ordered_6_7822 : ledger7822.sortedSlot ranks7822 6=true :=
  by decide +kernel

private theorem ordered_7_7822 : ledger7822.sortedSlot ranks7822 7=true :=
  by decide +kernel

private theorem names_0_7822 : ledger7822.coveredSlot ranks7822 0=true :=
  by decide +kernel

private theorem names_1_7822 : ledger7822.coveredSlot ranks7822 1=true :=
  by decide +kernel

private theorem names_2_7822 : ledger7822.coveredSlot ranks7822 2=true :=
  by decide +kernel

private theorem names_3_7822 : ledger7822.coveredSlot ranks7822 3=true :=
  by decide +kernel

private theorem names_4_7822 : ledger7822.coveredSlot ranks7822 4=true :=
  by decide +kernel

private theorem names_5_7822 : ledger7822.coveredSlot ranks7822 5=true :=
  by decide +kernel

private theorem names_6_7822 : ledger7822.coveredSlot ranks7822 6=true :=
  by decide +kernel

private theorem names_7_7822 : ledger7822.coveredSlot ranks7822 7=true :=
  by decide +kernel

private theorem checkedSlots7822 : ledger7822.slotChecks ranks7822=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger7822.sortedSlot ranks7822 u && ledger7822.coveredSlot ranks7822 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_7822,names_0_7822⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_7822,names_1_7822⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_7822,names_2_7822⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_7822,names_3_7822⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_7822,names_4_7822⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_7822,names_5_7822⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_7822,names_6_7822⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_7822,names_7_7822⟩)

theorem covered7822 : ledger7822.Certificate :=
  ledger7822.certificate_fixed ranks7822 checkedSlots7822 (by decide +kernel)

private theorem ordered_0_7260 : ledger7260.sortedSlot ranks7260 0=true :=
  by decide +kernel

private theorem ordered_1_7260 : ledger7260.sortedSlot ranks7260 1=true :=
  by decide +kernel

private theorem ordered_2_7260 : ledger7260.sortedSlot ranks7260 2=true :=
  by decide +kernel

private theorem ordered_3_7260 : ledger7260.sortedSlot ranks7260 3=true :=
  by decide +kernel

private theorem ordered_4_7260 : ledger7260.sortedSlot ranks7260 4=true :=
  by decide +kernel

private theorem ordered_5_7260 : ledger7260.sortedSlot ranks7260 5=true :=
  by decide +kernel

private theorem ordered_6_7260 : ledger7260.sortedSlot ranks7260 6=true :=
  by decide +kernel

private theorem ordered_7_7260 : ledger7260.sortedSlot ranks7260 7=true :=
  by decide +kernel

private theorem names_0_7260 : ledger7260.coveredSlot ranks7260 0=true :=
  by decide +kernel

private theorem names_1_7260 : ledger7260.coveredSlot ranks7260 1=true :=
  by decide +kernel

private theorem names_2_7260 : ledger7260.coveredSlot ranks7260 2=true :=
  by decide +kernel

private theorem names_3_7260 : ledger7260.coveredSlot ranks7260 3=true :=
  by decide +kernel

private theorem names_4_7260 : ledger7260.coveredSlot ranks7260 4=true :=
  by decide +kernel

private theorem names_5_7260 : ledger7260.coveredSlot ranks7260 5=true :=
  by decide +kernel

private theorem names_6_7260 : ledger7260.coveredSlot ranks7260 6=true :=
  by decide +kernel

private theorem names_7_7260 : ledger7260.coveredSlot ranks7260 7=true :=
  by decide +kernel

private theorem checkedSlots7260 : ledger7260.slotChecks ranks7260=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger7260.sortedSlot ranks7260 u && ledger7260.coveredSlot ranks7260 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_7260,names_0_7260⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_7260,names_1_7260⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_7260,names_2_7260⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_7260,names_3_7260⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_7260,names_4_7260⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_7260,names_5_7260⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_7260,names_6_7260⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_7260,names_7_7260⟩)

theorem covered7260 : ledger7260.Certificate :=
  ledger7260.certificate_fixed ranks7260 checkedSlots7260 (by decide +kernel)

private theorem ordered_0_7069 : ledger7069.sortedSlot ranks7069 0=true :=
  by decide +kernel

private theorem ordered_1_7069 : ledger7069.sortedSlot ranks7069 1=true :=
  by decide +kernel

private theorem ordered_2_7069 : ledger7069.sortedSlot ranks7069 2=true :=
  by decide +kernel

private theorem ordered_3_7069 : ledger7069.sortedSlot ranks7069 3=true :=
  by decide +kernel

private theorem ordered_4_7069 : ledger7069.sortedSlot ranks7069 4=true :=
  by decide +kernel

private theorem ordered_5_7069 : ledger7069.sortedSlot ranks7069 5=true :=
  by decide +kernel

private theorem ordered_6_7069 : ledger7069.sortedSlot ranks7069 6=true :=
  by decide +kernel

private theorem ordered_7_7069 : ledger7069.sortedSlot ranks7069 7=true :=
  by decide +kernel

private theorem names_0_7069 : ledger7069.coveredSlot ranks7069 0=true :=
  by decide +kernel

private theorem names_1_7069 : ledger7069.coveredSlot ranks7069 1=true :=
  by decide +kernel

private theorem names_2_7069 : ledger7069.coveredSlot ranks7069 2=true :=
  by decide +kernel

private theorem names_3_7069 : ledger7069.coveredSlot ranks7069 3=true :=
  by decide +kernel

private theorem names_4_7069 : ledger7069.coveredSlot ranks7069 4=true :=
  by decide +kernel

private theorem names_5_7069 : ledger7069.coveredSlot ranks7069 5=true :=
  by decide +kernel

private theorem names_6_7069 : ledger7069.coveredSlot ranks7069 6=true :=
  by decide +kernel

private theorem names_7_7069 : ledger7069.coveredSlot ranks7069 7=true :=
  by decide +kernel

private theorem checkedSlots7069 : ledger7069.slotChecks ranks7069=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger7069.sortedSlot ranks7069 u && ledger7069.coveredSlot ranks7069 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_7069,names_0_7069⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_7069,names_1_7069⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_7069,names_2_7069⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_7069,names_3_7069⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_7069,names_4_7069⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_7069,names_5_7069⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_7069,names_6_7069⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_7069,names_7_7069⟩)

theorem covered7069 : ledger7069.Certificate :=
  ledger7069.certificate_fixed ranks7069 checkedSlots7069 (by decide +kernel)

private theorem ordered_0_7641 : ledger7641.sortedSlot ranks7641 0=true :=
  by decide +kernel

private theorem ordered_1_7641 : ledger7641.sortedSlot ranks7641 1=true :=
  by decide +kernel

private theorem ordered_2_7641 : ledger7641.sortedSlot ranks7641 2=true :=
  by decide +kernel

private theorem ordered_3_7641 : ledger7641.sortedSlot ranks7641 3=true :=
  by decide +kernel

private theorem ordered_4_7641 : ledger7641.sortedSlot ranks7641 4=true :=
  by decide +kernel

private theorem ordered_5_7641 : ledger7641.sortedSlot ranks7641 5=true :=
  by decide +kernel

private theorem ordered_6_7641 : ledger7641.sortedSlot ranks7641 6=true :=
  by decide +kernel

private theorem ordered_7_7641 : ledger7641.sortedSlot ranks7641 7=true :=
  by decide +kernel

private theorem names_0_7641 : ledger7641.coveredSlot ranks7641 0=true :=
  by decide +kernel

private theorem names_1_7641 : ledger7641.coveredSlot ranks7641 1=true :=
  by decide +kernel

private theorem names_2_7641 : ledger7641.coveredSlot ranks7641 2=true :=
  by decide +kernel

private theorem names_3_7641 : ledger7641.coveredSlot ranks7641 3=true :=
  by decide +kernel

private theorem names_4_7641 : ledger7641.coveredSlot ranks7641 4=true :=
  by decide +kernel

private theorem names_5_7641 : ledger7641.coveredSlot ranks7641 5=true :=
  by decide +kernel

private theorem names_6_7641 : ledger7641.coveredSlot ranks7641 6=true :=
  by decide +kernel

private theorem names_7_7641 : ledger7641.coveredSlot ranks7641 7=true :=
  by decide +kernel

private theorem checkedSlots7641 : ledger7641.slotChecks ranks7641=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger7641.sortedSlot ranks7641 u && ledger7641.coveredSlot ranks7641 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_7641,names_0_7641⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_7641,names_1_7641⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_7641,names_2_7641⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_7641,names_3_7641⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_7641,names_4_7641⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_7641,names_5_7641⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_7641,names_6_7641⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_7641,names_7_7641⟩)

theorem covered7641 : ledger7641.Certificate :=
  ledger7641.certificate_fixed ranks7641 checkedSlots7641 (by decide +kernel)

private theorem ordered_0_7893 : ledger7893.sortedSlot ranks7893 0=true :=
  by decide +kernel

private theorem ordered_1_7893 : ledger7893.sortedSlot ranks7893 1=true :=
  by decide +kernel

private theorem ordered_2_7893 : ledger7893.sortedSlot ranks7893 2=true :=
  by decide +kernel

private theorem ordered_3_7893 : ledger7893.sortedSlot ranks7893 3=true :=
  by decide +kernel

private theorem ordered_4_7893 : ledger7893.sortedSlot ranks7893 4=true :=
  by decide +kernel

private theorem ordered_5_7893 : ledger7893.sortedSlot ranks7893 5=true :=
  by decide +kernel

private theorem ordered_6_7893 : ledger7893.sortedSlot ranks7893 6=true :=
  by decide +kernel

private theorem ordered_7_7893 : ledger7893.sortedSlot ranks7893 7=true :=
  by decide +kernel

private theorem names_0_7893 : ledger7893.coveredSlot ranks7893 0=true :=
  by decide +kernel

private theorem names_1_7893 : ledger7893.coveredSlot ranks7893 1=true :=
  by decide +kernel

private theorem names_2_7893 : ledger7893.coveredSlot ranks7893 2=true :=
  by decide +kernel

private theorem names_3_7893 : ledger7893.coveredSlot ranks7893 3=true :=
  by decide +kernel

private theorem names_4_7893 : ledger7893.coveredSlot ranks7893 4=true :=
  by decide +kernel

private theorem names_5_7893 : ledger7893.coveredSlot ranks7893 5=true :=
  by decide +kernel

private theorem names_6_7893 : ledger7893.coveredSlot ranks7893 6=true :=
  by decide +kernel

private theorem names_7_7893 : ledger7893.coveredSlot ranks7893 7=true :=
  by decide +kernel

private theorem checkedSlots7893 : ledger7893.slotChecks ranks7893=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger7893.sortedSlot ranks7893 u && ledger7893.coveredSlot ranks7893 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_7893,names_0_7893⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_7893,names_1_7893⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_7893,names_2_7893⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_7893,names_3_7893⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_7893,names_4_7893⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_7893,names_5_7893⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_7893,names_6_7893⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_7893,names_7_7893⟩)

theorem covered7893 : ledger7893.Certificate :=
  ledger7893.certificate_fixed ranks7893 checkedSlots7893 (by decide +kernel)

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_7947 : ledger7947.sortedSlot ranks7947 0=true :=
  by decide +kernel

private theorem ordered_1_7947 : ledger7947.sortedSlot ranks7947 1=true :=
  by decide +kernel

private theorem ordered_2_7947 : ledger7947.sortedSlot ranks7947 2=true :=
  by decide +kernel

private theorem ordered_3_7947 : ledger7947.sortedSlot ranks7947 3=true :=
  by decide +kernel

private theorem ordered_4_7947 : ledger7947.sortedSlot ranks7947 4=true :=
  by decide +kernel

private theorem ordered_5_7947 : ledger7947.sortedSlot ranks7947 5=true :=
  by decide +kernel

private theorem ordered_6_7947 : ledger7947.sortedSlot ranks7947 6=true :=
  by decide +kernel

private theorem ordered_7_7947 : ledger7947.sortedSlot ranks7947 7=true :=
  by decide +kernel

private theorem names_0_7947 : ledger7947.coveredSlot ranks7947 0=true :=
  by decide +kernel

private theorem names_1_7947 : ledger7947.coveredSlot ranks7947 1=true :=
  by decide +kernel

private theorem names_2_7947 : ledger7947.coveredSlot ranks7947 2=true :=
  by decide +kernel

private theorem names_3_7947 : ledger7947.coveredSlot ranks7947 3=true :=
  by decide +kernel

private theorem names_4_7947 : ledger7947.coveredSlot ranks7947 4=true :=
  by decide +kernel

private theorem names_5_7947 : ledger7947.coveredSlot ranks7947 5=true :=
  by decide +kernel

private theorem names_6_7947 : ledger7947.coveredSlot ranks7947 6=true :=
  by decide +kernel

private theorem names_7_7947 : ledger7947.coveredSlot ranks7947 7=true :=
  by decide +kernel

private theorem checkedSlots7947 : ledger7947.slotChecks ranks7947=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger7947.sortedSlot ranks7947 u && ledger7947.coveredSlot ranks7947 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_7947,names_0_7947⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_7947,names_1_7947⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_7947,names_2_7947⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_7947,names_3_7947⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_7947,names_4_7947⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_7947,names_5_7947⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_7947,names_6_7947⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_7947,names_7_7947⟩)

private theorem pair0_1_7947 : ledger7947.rawTestPair ranks7947 0 1=true :=
  by decide +kernel

private theorem pair0_2_7947 : ledger7947.rawTestPair ranks7947 0 2=true :=
  by decide +kernel

private theorem pair0_3_7947 : ledger7947.rawTestPair ranks7947 0 3=true :=
  by decide +kernel

private theorem pair0_4_7947 : ledger7947.rawTestPair ranks7947 0 4=true :=
  by decide +kernel

private theorem pair0_5_7947 : ledger7947.rawTestPair ranks7947 0 5=true :=
  by decide +kernel

private theorem pair0_6_7947 : ledger7947.rawTestPair ranks7947 0 6=true :=
  by decide +kernel

private theorem pair0_7_7947 : ledger7947.rawTestPair ranks7947 0 7=true :=
  by decide +kernel

private theorem pairs0_7947 : (List.finRange 8).all (ledger7947.rawTestPair ranks7947 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger7947.rawTestPair ranks7947 0)
    (by decide +kernel) pair0_1_7947 pair0_2_7947 pair0_3_7947 pair0_4_7947 pair0_5_7947 pair0_6_7947 pair0_7_7947

private theorem pairs1_7947 : (List.finRange 8).all (ledger7947.rawTestPair ranks7947 1)=true :=
  by decide +kernel

private theorem pairs2_7947 : (List.finRange 8).all (ledger7947.rawTestPair ranks7947 2)=true :=
  by decide +kernel

private theorem pairs3_7947 : (List.finRange 8).all (ledger7947.rawTestPair ranks7947 3)=true :=
  by decide +kernel

private theorem pairs4_7947 : (List.finRange 8).all (ledger7947.rawTestPair ranks7947 4)=true :=
  by decide +kernel

private theorem pairs5_7947 : (List.finRange 8).all (ledger7947.rawTestPair ranks7947 5)=true :=
  by decide +kernel

private theorem pairs6_7947 : (List.finRange 8).all (ledger7947.rawTestPair ranks7947 6)=true :=
  by decide +kernel

private theorem pairs7_7947 : (List.finRange 8).all (ledger7947.rawTestPair ranks7947 7)=true :=
  by decide +kernel

private theorem tail_0_7947 : ledger7947.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_7947 : ledger7947.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_7947 : ledger7947.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_7947 : ledger7947.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_7947 : ledger7947.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_7947 : ledger7947.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_7947 : ledger7947.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_7947 : ledger7947.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_7947 : ledger7947.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_7947 : ledger7947.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_7947 : ledger7947.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_7947 : ledger7947.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_7947 : ledger7947.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_7947 : ledger7947.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_7947 : ledger7947.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_7947 : ledger7947.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader7947 : ledger7947.searchHeader ranks7947=true :=
  ledger7947.header_of_parts ranks7947 checkedSlots7947
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger7947.rawTestPair ranks7947 u)) pairs0_7947 pairs1_7947 pairs2_7947 pairs3_7947 pairs4_7947 pairs5_7947 pairs6_7947 pairs7_7947)
    (PriceSearch.PriceLedger.sixteen (p:=ledger7947.tailWindow) tail_0_7947 tail_1_7947 tail_2_7947 tail_3_7947 tail_4_7947 tail_5_7947 tail_6_7947 tail_7_7947 tail_8_7947 tail_9_7947 tail_10_7947 tail_11_7947 tail_12_7947 tail_13_7947 tail_14_7947 tail_15_7947)

theorem covered7947 : ledger7947.Certificate :=
  ledger7947.certificate_search ranks7947 checkedHeader7947 (by decide +kernel)

private theorem ordered_0_8024 : ledger8024.sortedSlot ranks8024 0=true :=
  by decide +kernel

private theorem ordered_1_8024 : ledger8024.sortedSlot ranks8024 1=true :=
  by decide +kernel

private theorem ordered_2_8024 : ledger8024.sortedSlot ranks8024 2=true :=
  by decide +kernel

private theorem ordered_3_8024 : ledger8024.sortedSlot ranks8024 3=true :=
  by decide +kernel

private theorem ordered_4_8024 : ledger8024.sortedSlot ranks8024 4=true :=
  by decide +kernel

private theorem ordered_5_8024 : ledger8024.sortedSlot ranks8024 5=true :=
  by decide +kernel

private theorem ordered_6_8024 : ledger8024.sortedSlot ranks8024 6=true :=
  by decide +kernel

private theorem ordered_7_8024 : ledger8024.sortedSlot ranks8024 7=true :=
  by decide +kernel

private theorem names_0_8024 : ledger8024.coveredSlot ranks8024 0=true :=
  by decide +kernel

private theorem names_1_8024 : ledger8024.coveredSlot ranks8024 1=true :=
  by decide +kernel

private theorem names_2_8024 : ledger8024.coveredSlot ranks8024 2=true :=
  by decide +kernel

private theorem names_3_8024 : ledger8024.coveredSlot ranks8024 3=true :=
  by decide +kernel

private theorem names_4_8024 : ledger8024.coveredSlot ranks8024 4=true :=
  by decide +kernel

private theorem names_5_8024 : ledger8024.coveredSlot ranks8024 5=true :=
  by decide +kernel

private theorem names_6_8024 : ledger8024.coveredSlot ranks8024 6=true :=
  by decide +kernel

private theorem names_7_8024 : ledger8024.coveredSlot ranks8024 7=true :=
  by decide +kernel

private theorem checkedSlots8024 : ledger8024.slotChecks ranks8024=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8024.sortedSlot ranks8024 u && ledger8024.coveredSlot ranks8024 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8024,names_0_8024⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8024,names_1_8024⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8024,names_2_8024⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8024,names_3_8024⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8024,names_4_8024⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8024,names_5_8024⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8024,names_6_8024⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8024,names_7_8024⟩)

private theorem pair0_1_8024 : ledger8024.rawTestPair ranks8024 0 1=true :=
  by decide +kernel

private theorem pair0_2_8024 : ledger8024.rawTestPair ranks8024 0 2=true :=
  by decide +kernel

private theorem pair0_3_8024 : ledger8024.rawTestPair ranks8024 0 3=true :=
  by decide +kernel

private theorem pair0_4_8024 : ledger8024.rawTestPair ranks8024 0 4=true :=
  by decide +kernel

private theorem pair0_5_8024 : ledger8024.rawTestPair ranks8024 0 5=true :=
  by decide +kernel

private theorem pair0_6_8024 : ledger8024.rawTestPair ranks8024 0 6=true :=
  by decide +kernel

private theorem pair0_7_8024 : ledger8024.rawTestPair ranks8024 0 7=true :=
  by decide +kernel

private theorem pairs0_8024 : (List.finRange 8).all (ledger8024.rawTestPair ranks8024 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8024.rawTestPair ranks8024 0)
    (by decide +kernel) pair0_1_8024 pair0_2_8024 pair0_3_8024 pair0_4_8024 pair0_5_8024 pair0_6_8024 pair0_7_8024

private theorem pairs1_8024 : (List.finRange 8).all (ledger8024.rawTestPair ranks8024 1)=true :=
  by decide +kernel

private theorem pairs2_8024 : (List.finRange 8).all (ledger8024.rawTestPair ranks8024 2)=true :=
  by decide +kernel

private theorem pairs3_8024 : (List.finRange 8).all (ledger8024.rawTestPair ranks8024 3)=true :=
  by decide +kernel

private theorem pairs4_8024 : (List.finRange 8).all (ledger8024.rawTestPair ranks8024 4)=true :=
  by decide +kernel

private theorem pairs5_8024 : (List.finRange 8).all (ledger8024.rawTestPair ranks8024 5)=true :=
  by decide +kernel

private theorem pairs6_8024 : (List.finRange 8).all (ledger8024.rawTestPair ranks8024 6)=true :=
  by decide +kernel

private theorem pairs7_8024 : (List.finRange 8).all (ledger8024.rawTestPair ranks8024 7)=true :=
  by decide +kernel

private theorem tail_0_8024 : ledger8024.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8024 : ledger8024.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8024 : ledger8024.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8024 : ledger8024.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8024 : ledger8024.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8024 : ledger8024.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8024 : ledger8024.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8024 : ledger8024.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8024 : ledger8024.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8024 : ledger8024.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8024 : ledger8024.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8024 : ledger8024.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8024 : ledger8024.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8024 : ledger8024.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8024 : ledger8024.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8024 : ledger8024.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8024 : ledger8024.searchHeader ranks8024=true :=
  ledger8024.header_of_parts ranks8024 checkedSlots8024
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8024.rawTestPair ranks8024 u)) pairs0_8024 pairs1_8024 pairs2_8024 pairs3_8024 pairs4_8024 pairs5_8024 pairs6_8024 pairs7_8024)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8024.tailWindow) tail_0_8024 tail_1_8024 tail_2_8024 tail_3_8024 tail_4_8024 tail_5_8024 tail_6_8024 tail_7_8024 tail_8_8024 tail_9_8024 tail_10_8024 tail_11_8024 tail_12_8024 tail_13_8024 tail_14_8024 tail_15_8024)

theorem covered8024 : ledger8024.Certificate :=
  ledger8024.certificate_search ranks8024 checkedHeader8024 (by decide +kernel)

private theorem ordered_0_8078 : ledger8078.sortedSlot ranks8078 0=true :=
  by decide +kernel

private theorem ordered_1_8078 : ledger8078.sortedSlot ranks8078 1=true :=
  by decide +kernel

private theorem ordered_2_8078 : ledger8078.sortedSlot ranks8078 2=true :=
  by decide +kernel

private theorem ordered_3_8078 : ledger8078.sortedSlot ranks8078 3=true :=
  by decide +kernel

private theorem ordered_4_8078 : ledger8078.sortedSlot ranks8078 4=true :=
  by decide +kernel

private theorem ordered_5_8078 : ledger8078.sortedSlot ranks8078 5=true :=
  by decide +kernel

private theorem ordered_6_8078 : ledger8078.sortedSlot ranks8078 6=true :=
  by decide +kernel

private theorem ordered_7_8078 : ledger8078.sortedSlot ranks8078 7=true :=
  by decide +kernel

private theorem names_0_8078 : ledger8078.coveredSlot ranks8078 0=true :=
  by decide +kernel

private theorem names_1_8078 : ledger8078.coveredSlot ranks8078 1=true :=
  by decide +kernel

private theorem names_2_8078 : ledger8078.coveredSlot ranks8078 2=true :=
  by decide +kernel

private theorem names_3_8078 : ledger8078.coveredSlot ranks8078 3=true :=
  by decide +kernel

private theorem names_4_8078 : ledger8078.coveredSlot ranks8078 4=true :=
  by decide +kernel

private theorem names_5_8078 : ledger8078.coveredSlot ranks8078 5=true :=
  by decide +kernel

private theorem names_6_8078 : ledger8078.coveredSlot ranks8078 6=true :=
  by decide +kernel

private theorem names_7_8078 : ledger8078.coveredSlot ranks8078 7=true :=
  by decide +kernel

private theorem checkedSlots8078 : ledger8078.slotChecks ranks8078=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8078.sortedSlot ranks8078 u && ledger8078.coveredSlot ranks8078 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8078,names_0_8078⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8078,names_1_8078⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8078,names_2_8078⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8078,names_3_8078⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8078,names_4_8078⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8078,names_5_8078⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8078,names_6_8078⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8078,names_7_8078⟩)

private theorem pair0_1_8078 : ledger8078.rawTestPair ranks8078 0 1=true :=
  by decide +kernel

private theorem pair0_2_8078 : ledger8078.rawTestPair ranks8078 0 2=true :=
  by decide +kernel

private theorem pair0_3_8078 : ledger8078.rawTestPair ranks8078 0 3=true :=
  by decide +kernel

private theorem pair0_4_8078 : ledger8078.rawTestPair ranks8078 0 4=true :=
  by decide +kernel

private theorem pair0_5_8078 : ledger8078.rawTestPair ranks8078 0 5=true :=
  by decide +kernel

private theorem pair0_6_8078 : ledger8078.rawTestPair ranks8078 0 6=true :=
  by decide +kernel

private theorem pair0_7_8078 : ledger8078.rawTestPair ranks8078 0 7=true :=
  by decide +kernel

private theorem pairs0_8078 : (List.finRange 8).all (ledger8078.rawTestPair ranks8078 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8078.rawTestPair ranks8078 0)
    (by decide +kernel) pair0_1_8078 pair0_2_8078 pair0_3_8078 pair0_4_8078 pair0_5_8078 pair0_6_8078 pair0_7_8078

private theorem pairs1_8078 : (List.finRange 8).all (ledger8078.rawTestPair ranks8078 1)=true :=
  by decide +kernel

private theorem pairs2_8078 : (List.finRange 8).all (ledger8078.rawTestPair ranks8078 2)=true :=
  by decide +kernel

private theorem pairs3_8078 : (List.finRange 8).all (ledger8078.rawTestPair ranks8078 3)=true :=
  by decide +kernel

private theorem pairs4_8078 : (List.finRange 8).all (ledger8078.rawTestPair ranks8078 4)=true :=
  by decide +kernel

private theorem pairs5_8078 : (List.finRange 8).all (ledger8078.rawTestPair ranks8078 5)=true :=
  by decide +kernel

private theorem pairs6_8078 : (List.finRange 8).all (ledger8078.rawTestPair ranks8078 6)=true :=
  by decide +kernel

private theorem pairs7_8078 : (List.finRange 8).all (ledger8078.rawTestPair ranks8078 7)=true :=
  by decide +kernel

private theorem tail_0_8078 : ledger8078.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8078 : ledger8078.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8078 : ledger8078.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8078 : ledger8078.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8078 : ledger8078.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8078 : ledger8078.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8078 : ledger8078.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8078 : ledger8078.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8078 : ledger8078.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8078 : ledger8078.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8078 : ledger8078.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8078 : ledger8078.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8078 : ledger8078.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8078 : ledger8078.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8078 : ledger8078.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8078 : ledger8078.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8078 : ledger8078.searchHeader ranks8078=true :=
  ledger8078.header_of_parts ranks8078 checkedSlots8078
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8078.rawTestPair ranks8078 u)) pairs0_8078 pairs1_8078 pairs2_8078 pairs3_8078 pairs4_8078 pairs5_8078 pairs6_8078 pairs7_8078)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8078.tailWindow) tail_0_8078 tail_1_8078 tail_2_8078 tail_3_8078 tail_4_8078 tail_5_8078 tail_6_8078 tail_7_8078 tail_8_8078 tail_9_8078 tail_10_8078 tail_11_8078 tail_12_8078 tail_13_8078 tail_14_8078 tail_15_8078)

theorem covered8078 : ledger8078.Certificate :=
  ledger8078.certificate_search ranks8078 checkedHeader8078 (by decide +kernel)

private theorem ordered_0_8089 : ledger8089.sortedSlot ranks8089 0=true :=
  by decide +kernel

private theorem ordered_1_8089 : ledger8089.sortedSlot ranks8089 1=true :=
  by decide +kernel

private theorem ordered_2_8089 : ledger8089.sortedSlot ranks8089 2=true :=
  by decide +kernel

private theorem ordered_3_8089 : ledger8089.sortedSlot ranks8089 3=true :=
  by decide +kernel

private theorem ordered_4_8089 : ledger8089.sortedSlot ranks8089 4=true :=
  by decide +kernel

private theorem ordered_5_8089 : ledger8089.sortedSlot ranks8089 5=true :=
  by decide +kernel

private theorem ordered_6_8089 : ledger8089.sortedSlot ranks8089 6=true :=
  by decide +kernel

private theorem ordered_7_8089 : ledger8089.sortedSlot ranks8089 7=true :=
  by decide +kernel

private theorem names_0_8089 : ledger8089.coveredSlot ranks8089 0=true :=
  by decide +kernel

private theorem names_1_8089 : ledger8089.coveredSlot ranks8089 1=true :=
  by decide +kernel

private theorem names_2_8089 : ledger8089.coveredSlot ranks8089 2=true :=
  by decide +kernel

private theorem names_3_8089 : ledger8089.coveredSlot ranks8089 3=true :=
  by decide +kernel

private theorem names_4_8089 : ledger8089.coveredSlot ranks8089 4=true :=
  by decide +kernel

private theorem names_5_8089 : ledger8089.coveredSlot ranks8089 5=true :=
  by decide +kernel

private theorem names_6_8089 : ledger8089.coveredSlot ranks8089 6=true :=
  by decide +kernel

private theorem names_7_8089 : ledger8089.coveredSlot ranks8089 7=true :=
  by decide +kernel

private theorem checkedSlots8089 : ledger8089.slotChecks ranks8089=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8089.sortedSlot ranks8089 u && ledger8089.coveredSlot ranks8089 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8089,names_0_8089⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8089,names_1_8089⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8089,names_2_8089⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8089,names_3_8089⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8089,names_4_8089⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8089,names_5_8089⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8089,names_6_8089⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8089,names_7_8089⟩)

private theorem pairs0_8089 : (List.finRange 8).all (ledger8089.rawTestPair ranks8089 0)=true :=
  by decide +kernel

private theorem pairs1_8089 : (List.finRange 8).all (ledger8089.rawTestPair ranks8089 1)=true :=
  by decide +kernel

private theorem pair2_3_8089 : ledger8089.rawTestPair ranks8089 2 3=true :=
  by decide +kernel

private theorem pair2_4_8089 : ledger8089.rawTestPair ranks8089 2 4=true :=
  by decide +kernel

private theorem pair2_5_8089 : ledger8089.rawTestPair ranks8089 2 5=true :=
  by decide +kernel

private theorem pair2_6_8089 : ledger8089.rawTestPair ranks8089 2 6=true :=
  by decide +kernel

private theorem pair2_7_8089 : ledger8089.rawTestPair ranks8089 2 7=true :=
  by decide +kernel

private theorem pairs2_8089 : (List.finRange 8).all (ledger8089.rawTestPair ranks8089 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8089.rawTestPair ranks8089 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_8089 pair2_4_8089 pair2_5_8089 pair2_6_8089 pair2_7_8089

private theorem pairs3_8089 : (List.finRange 8).all (ledger8089.rawTestPair ranks8089 3)=true :=
  by decide +kernel

private theorem pairs4_8089 : (List.finRange 8).all (ledger8089.rawTestPair ranks8089 4)=true :=
  by decide +kernel

private theorem pairs5_8089 : (List.finRange 8).all (ledger8089.rawTestPair ranks8089 5)=true :=
  by decide +kernel

private theorem pairs6_8089 : (List.finRange 8).all (ledger8089.rawTestPair ranks8089 6)=true :=
  by decide +kernel

private theorem pairs7_8089 : (List.finRange 8).all (ledger8089.rawTestPair ranks8089 7)=true :=
  by decide +kernel

private theorem tail_0_8089 : ledger8089.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8089 : ledger8089.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8089 : ledger8089.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8089 : ledger8089.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8089 : ledger8089.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8089 : ledger8089.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8089 : ledger8089.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8089 : ledger8089.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8089 : ledger8089.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8089 : ledger8089.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8089 : ledger8089.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8089 : ledger8089.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8089 : ledger8089.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8089 : ledger8089.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8089 : ledger8089.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8089 : ledger8089.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8089 : ledger8089.searchHeader ranks8089=true :=
  ledger8089.header_of_parts ranks8089 checkedSlots8089
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8089.rawTestPair ranks8089 u)) pairs0_8089 pairs1_8089 pairs2_8089 pairs3_8089 pairs4_8089 pairs5_8089 pairs6_8089 pairs7_8089)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8089.tailWindow) tail_0_8089 tail_1_8089 tail_2_8089 tail_3_8089 tail_4_8089 tail_5_8089 tail_6_8089 tail_7_8089 tail_8_8089 tail_9_8089 tail_10_8089 tail_11_8089 tail_12_8089 tail_13_8089 tail_14_8089 tail_15_8089)

theorem covered8089 : ledger8089.Certificate :=
  ledger8089.certificate_search ranks8089 checkedHeader8089 (by decide +kernel)

private theorem ordered_0_7958 : ledger7958.sortedSlot ranks7958 0=true :=
  by decide +kernel

private theorem ordered_1_7958 : ledger7958.sortedSlot ranks7958 1=true :=
  by decide +kernel

private theorem ordered_2_7958 : ledger7958.sortedSlot ranks7958 2=true :=
  by decide +kernel

private theorem ordered_3_7958 : ledger7958.sortedSlot ranks7958 3=true :=
  by decide +kernel

private theorem ordered_4_7958 : ledger7958.sortedSlot ranks7958 4=true :=
  by decide +kernel

private theorem ordered_5_7958 : ledger7958.sortedSlot ranks7958 5=true :=
  by decide +kernel

private theorem ordered_6_7958 : ledger7958.sortedSlot ranks7958 6=true :=
  by decide +kernel

private theorem ordered_7_7958 : ledger7958.sortedSlot ranks7958 7=true :=
  by decide +kernel

private theorem names_0_7958 : ledger7958.coveredSlot ranks7958 0=true :=
  by decide +kernel

private theorem names_1_7958 : ledger7958.coveredSlot ranks7958 1=true :=
  by decide +kernel

private theorem names_2_7958 : ledger7958.coveredSlot ranks7958 2=true :=
  by decide +kernel

private theorem names_3_7958 : ledger7958.coveredSlot ranks7958 3=true :=
  by decide +kernel

private theorem names_4_7958 : ledger7958.coveredSlot ranks7958 4=true :=
  by decide +kernel

private theorem names_5_7958 : ledger7958.coveredSlot ranks7958 5=true :=
  by decide +kernel

private theorem names_6_7958 : ledger7958.coveredSlot ranks7958 6=true :=
  by decide +kernel

private theorem names_7_7958 : ledger7958.coveredSlot ranks7958 7=true :=
  by decide +kernel

private theorem checkedSlots7958 : ledger7958.slotChecks ranks7958=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger7958.sortedSlot ranks7958 u && ledger7958.coveredSlot ranks7958 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_7958,names_0_7958⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_7958,names_1_7958⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_7958,names_2_7958⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_7958,names_3_7958⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_7958,names_4_7958⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_7958,names_5_7958⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_7958,names_6_7958⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_7958,names_7_7958⟩)

private theorem pairs0_7958 : (List.finRange 8).all (ledger7958.rawTestPair ranks7958 0)=true :=
  by decide +kernel

private theorem pairs1_7958 : (List.finRange 8).all (ledger7958.rawTestPair ranks7958 1)=true :=
  by decide +kernel

private theorem pair2_3_7958 : ledger7958.rawTestPair ranks7958 2 3=true :=
  by decide +kernel

private theorem pair2_4_7958 : ledger7958.rawTestPair ranks7958 2 4=true :=
  by decide +kernel

private theorem pair2_5_7958 : ledger7958.rawTestPair ranks7958 2 5=true :=
  by decide +kernel

private theorem pair2_6_7958 : ledger7958.rawTestPair ranks7958 2 6=true :=
  by decide +kernel

private theorem pair2_7_7958 : ledger7958.rawTestPair ranks7958 2 7=true :=
  by decide +kernel

private theorem pairs2_7958 : (List.finRange 8).all (ledger7958.rawTestPair ranks7958 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger7958.rawTestPair ranks7958 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_7958 pair2_4_7958 pair2_5_7958 pair2_6_7958 pair2_7_7958

private theorem pairs3_7958 : (List.finRange 8).all (ledger7958.rawTestPair ranks7958 3)=true :=
  by decide +kernel

private theorem pairs4_7958 : (List.finRange 8).all (ledger7958.rawTestPair ranks7958 4)=true :=
  by decide +kernel

private theorem pairs5_7958 : (List.finRange 8).all (ledger7958.rawTestPair ranks7958 5)=true :=
  by decide +kernel

private theorem pairs6_7958 : (List.finRange 8).all (ledger7958.rawTestPair ranks7958 6)=true :=
  by decide +kernel

private theorem pairs7_7958 : (List.finRange 8).all (ledger7958.rawTestPair ranks7958 7)=true :=
  by decide +kernel

private theorem tail_0_7958 : ledger7958.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_7958 : ledger7958.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_7958 : ledger7958.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_7958 : ledger7958.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_7958 : ledger7958.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_7958 : ledger7958.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_7958 : ledger7958.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_7958 : ledger7958.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_7958 : ledger7958.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_7958 : ledger7958.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_7958 : ledger7958.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_7958 : ledger7958.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_7958 : ledger7958.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_7958 : ledger7958.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_7958 : ledger7958.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_7958 : ledger7958.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader7958 : ledger7958.searchHeader ranks7958=true :=
  ledger7958.header_of_parts ranks7958 checkedSlots7958
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger7958.rawTestPair ranks7958 u)) pairs0_7958 pairs1_7958 pairs2_7958 pairs3_7958 pairs4_7958 pairs5_7958 pairs6_7958 pairs7_7958)
    (PriceSearch.PriceLedger.sixteen (p:=ledger7958.tailWindow) tail_0_7958 tail_1_7958 tail_2_7958 tail_3_7958 tail_4_7958 tail_5_7958 tail_6_7958 tail_7_7958 tail_8_7958 tail_9_7958 tail_10_7958 tail_11_7958 tail_12_7958 tail_13_7958 tail_14_7958 tail_15_7958)

theorem covered7958 : ledger7958.Certificate :=
  ledger7958.certificate_search ranks7958 checkedHeader7958 (by decide +kernel)

private theorem ordered_0_8050 : ledger8050.sortedSlot ranks8050 0=true :=
  by decide +kernel

private theorem ordered_1_8050 : ledger8050.sortedSlot ranks8050 1=true :=
  by decide +kernel

private theorem ordered_2_8050 : ledger8050.sortedSlot ranks8050 2=true :=
  by decide +kernel

private theorem ordered_3_8050 : ledger8050.sortedSlot ranks8050 3=true :=
  by decide +kernel

private theorem ordered_4_8050 : ledger8050.sortedSlot ranks8050 4=true :=
  by decide +kernel

private theorem ordered_5_8050 : ledger8050.sortedSlot ranks8050 5=true :=
  by decide +kernel

private theorem ordered_6_8050 : ledger8050.sortedSlot ranks8050 6=true :=
  by decide +kernel

private theorem ordered_7_8050 : ledger8050.sortedSlot ranks8050 7=true :=
  by decide +kernel

private theorem names_0_8050 : ledger8050.coveredSlot ranks8050 0=true :=
  by decide +kernel

private theorem names_1_8050 : ledger8050.coveredSlot ranks8050 1=true :=
  by decide +kernel

private theorem names_2_8050 : ledger8050.coveredSlot ranks8050 2=true :=
  by decide +kernel

private theorem names_3_8050 : ledger8050.coveredSlot ranks8050 3=true :=
  by decide +kernel

private theorem names_4_8050 : ledger8050.coveredSlot ranks8050 4=true :=
  by decide +kernel

private theorem names_5_8050 : ledger8050.coveredSlot ranks8050 5=true :=
  by decide +kernel

private theorem names_6_8050 : ledger8050.coveredSlot ranks8050 6=true :=
  by decide +kernel

private theorem names_7_8050 : ledger8050.coveredSlot ranks8050 7=true :=
  by decide +kernel

private theorem checkedSlots8050 : ledger8050.slotChecks ranks8050=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8050.sortedSlot ranks8050 u && ledger8050.coveredSlot ranks8050 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8050,names_0_8050⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8050,names_1_8050⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8050,names_2_8050⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8050,names_3_8050⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8050,names_4_8050⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8050,names_5_8050⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8050,names_6_8050⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8050,names_7_8050⟩)

private theorem pair0_1_8050 : ledger8050.rawTestPair ranks8050 0 1=true :=
  by decide +kernel

private theorem pair0_2_8050 : ledger8050.rawTestPair ranks8050 0 2=true :=
  by decide +kernel

private theorem pair0_3_8050 : ledger8050.rawTestPair ranks8050 0 3=true :=
  by decide +kernel

private theorem pair0_4_8050 : ledger8050.rawTestPair ranks8050 0 4=true :=
  by decide +kernel

private theorem pair0_5_8050 : ledger8050.rawTestPair ranks8050 0 5=true :=
  by decide +kernel

private theorem pair0_6_8050 : ledger8050.rawTestPair ranks8050 0 6=true :=
  by decide +kernel

private theorem pair0_7_8050 : ledger8050.rawTestPair ranks8050 0 7=true :=
  by decide +kernel

private theorem pairs0_8050 : (List.finRange 8).all (ledger8050.rawTestPair ranks8050 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8050.rawTestPair ranks8050 0)
    (by decide +kernel) pair0_1_8050 pair0_2_8050 pair0_3_8050 pair0_4_8050 pair0_5_8050 pair0_6_8050 pair0_7_8050

private theorem pairs1_8050 : (List.finRange 8).all (ledger8050.rawTestPair ranks8050 1)=true :=
  by decide +kernel

private theorem pairs2_8050 : (List.finRange 8).all (ledger8050.rawTestPair ranks8050 2)=true :=
  by decide +kernel

private theorem pairs3_8050 : (List.finRange 8).all (ledger8050.rawTestPair ranks8050 3)=true :=
  by decide +kernel

private theorem pairs4_8050 : (List.finRange 8).all (ledger8050.rawTestPair ranks8050 4)=true :=
  by decide +kernel

private theorem pairs5_8050 : (List.finRange 8).all (ledger8050.rawTestPair ranks8050 5)=true :=
  by decide +kernel

private theorem pairs6_8050 : (List.finRange 8).all (ledger8050.rawTestPair ranks8050 6)=true :=
  by decide +kernel

private theorem pairs7_8050 : (List.finRange 8).all (ledger8050.rawTestPair ranks8050 7)=true :=
  by decide +kernel

private theorem tail_0_8050 : ledger8050.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8050 : ledger8050.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8050 : ledger8050.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8050 : ledger8050.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8050 : ledger8050.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8050 : ledger8050.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8050 : ledger8050.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8050 : ledger8050.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8050 : ledger8050.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8050 : ledger8050.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8050 : ledger8050.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8050 : ledger8050.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8050 : ledger8050.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8050 : ledger8050.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8050 : ledger8050.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8050 : ledger8050.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8050 : ledger8050.searchHeader ranks8050=true :=
  ledger8050.header_of_parts ranks8050 checkedSlots8050
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8050.rawTestPair ranks8050 u)) pairs0_8050 pairs1_8050 pairs2_8050 pairs3_8050 pairs4_8050 pairs5_8050 pairs6_8050 pairs7_8050)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8050.tailWindow) tail_0_8050 tail_1_8050 tail_2_8050 tail_3_8050 tail_4_8050 tail_5_8050 tail_6_8050 tail_7_8050 tail_8_8050 tail_9_8050 tail_10_8050 tail_11_8050 tail_12_8050 tail_13_8050 tail_14_8050 tail_15_8050)

theorem covered8050 : ledger8050.Certificate :=
  ledger8050.certificate_search ranks8050 checkedHeader8050 (by decide +kernel)

private theorem ordered_0_8000 : ledger8000.sortedSlot ranks8000 0=true :=
  by decide +kernel

private theorem ordered_1_8000 : ledger8000.sortedSlot ranks8000 1=true :=
  by decide +kernel

private theorem ordered_2_8000 : ledger8000.sortedSlot ranks8000 2=true :=
  by decide +kernel

private theorem ordered_3_8000 : ledger8000.sortedSlot ranks8000 3=true :=
  by decide +kernel

private theorem ordered_4_8000 : ledger8000.sortedSlot ranks8000 4=true :=
  by decide +kernel

private theorem ordered_5_8000 : ledger8000.sortedSlot ranks8000 5=true :=
  by decide +kernel

private theorem ordered_6_8000 : ledger8000.sortedSlot ranks8000 6=true :=
  by decide +kernel

private theorem ordered_7_8000 : ledger8000.sortedSlot ranks8000 7=true :=
  by decide +kernel

private theorem names_0_8000 : ledger8000.coveredSlot ranks8000 0=true :=
  by decide +kernel

private theorem names_1_8000 : ledger8000.coveredSlot ranks8000 1=true :=
  by decide +kernel

private theorem names_2_8000 : ledger8000.coveredSlot ranks8000 2=true :=
  by decide +kernel

private theorem names_3_8000 : ledger8000.coveredSlot ranks8000 3=true :=
  by decide +kernel

private theorem names_4_8000 : ledger8000.coveredSlot ranks8000 4=true :=
  by decide +kernel

private theorem names_5_8000 : ledger8000.coveredSlot ranks8000 5=true :=
  by decide +kernel

private theorem names_6_8000 : ledger8000.coveredSlot ranks8000 6=true :=
  by decide +kernel

private theorem names_7_8000 : ledger8000.coveredSlot ranks8000 7=true :=
  by decide +kernel

private theorem checkedSlots8000 : ledger8000.slotChecks ranks8000=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8000.sortedSlot ranks8000 u && ledger8000.coveredSlot ranks8000 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8000,names_0_8000⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8000,names_1_8000⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8000,names_2_8000⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8000,names_3_8000⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8000,names_4_8000⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8000,names_5_8000⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8000,names_6_8000⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8000,names_7_8000⟩)

private theorem pair0_1_8000 : ledger8000.rawTestPair ranks8000 0 1=true :=
  by decide +kernel

private theorem pair0_3_8000 : ledger8000.rawTestPair ranks8000 0 3=true :=
  by decide +kernel

private theorem pair0_4_8000 : ledger8000.rawTestPair ranks8000 0 4=true :=
  by decide +kernel

private theorem pair0_5_8000 : ledger8000.rawTestPair ranks8000 0 5=true :=
  by decide +kernel

private theorem pair0_6_8000 : ledger8000.rawTestPair ranks8000 0 6=true :=
  by decide +kernel

private theorem pair0_7_8000 : ledger8000.rawTestPair ranks8000 0 7=true :=
  by decide +kernel

private theorem pairs0_8000 : (List.finRange 8).all (ledger8000.rawTestPair ranks8000 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8000.rawTestPair ranks8000 0)
    (by decide +kernel) pair0_1_8000 (by decide +kernel) pair0_3_8000 pair0_4_8000 pair0_5_8000 pair0_6_8000 pair0_7_8000

private theorem pairs1_8000 : (List.finRange 8).all (ledger8000.rawTestPair ranks8000 1)=true :=
  by decide +kernel

private theorem pairs2_8000 : (List.finRange 8).all (ledger8000.rawTestPair ranks8000 2)=true :=
  by decide +kernel

private theorem pairs3_8000 : (List.finRange 8).all (ledger8000.rawTestPair ranks8000 3)=true :=
  by decide +kernel

private theorem pairs4_8000 : (List.finRange 8).all (ledger8000.rawTestPair ranks8000 4)=true :=
  by decide +kernel

private theorem pairs5_8000 : (List.finRange 8).all (ledger8000.rawTestPair ranks8000 5)=true :=
  by decide +kernel

private theorem pairs6_8000 : (List.finRange 8).all (ledger8000.rawTestPair ranks8000 6)=true :=
  by decide +kernel

private theorem pairs7_8000 : (List.finRange 8).all (ledger8000.rawTestPair ranks8000 7)=true :=
  by decide +kernel

private theorem tail_0_8000 : ledger8000.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8000 : ledger8000.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8000 : ledger8000.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8000 : ledger8000.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8000 : ledger8000.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8000 : ledger8000.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8000 : ledger8000.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8000 : ledger8000.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8000 : ledger8000.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8000 : ledger8000.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8000 : ledger8000.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8000 : ledger8000.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8000 : ledger8000.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8000 : ledger8000.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8000 : ledger8000.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8000 : ledger8000.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8000 : ledger8000.searchHeader ranks8000=true :=
  ledger8000.header_of_parts ranks8000 checkedSlots8000
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8000.rawTestPair ranks8000 u)) pairs0_8000 pairs1_8000 pairs2_8000 pairs3_8000 pairs4_8000 pairs5_8000 pairs6_8000 pairs7_8000)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8000.tailWindow) tail_0_8000 tail_1_8000 tail_2_8000 tail_3_8000 tail_4_8000 tail_5_8000 tail_6_8000 tail_7_8000 tail_8_8000 tail_9_8000 tail_10_8000 tail_11_8000 tail_12_8000 tail_13_8000 tail_14_8000 tail_15_8000)

theorem covered8000 : ledger8000.Certificate :=
  ledger8000.certificate_search ranks8000 checkedHeader8000 (by decide +kernel)

private theorem ordered_0_8077 : ledger8077.sortedSlot ranks8077 0=true :=
  by decide +kernel

private theorem ordered_1_8077 : ledger8077.sortedSlot ranks8077 1=true :=
  by decide +kernel

private theorem ordered_2_8077 : ledger8077.sortedSlot ranks8077 2=true :=
  by decide +kernel

private theorem ordered_3_8077 : ledger8077.sortedSlot ranks8077 3=true :=
  by decide +kernel

private theorem ordered_4_8077 : ledger8077.sortedSlot ranks8077 4=true :=
  by decide +kernel

private theorem ordered_5_8077 : ledger8077.sortedSlot ranks8077 5=true :=
  by decide +kernel

private theorem ordered_6_8077 : ledger8077.sortedSlot ranks8077 6=true :=
  by decide +kernel

private theorem ordered_7_8077 : ledger8077.sortedSlot ranks8077 7=true :=
  by decide +kernel

private theorem names_0_8077 : ledger8077.coveredSlot ranks8077 0=true :=
  by decide +kernel

private theorem names_1_8077 : ledger8077.coveredSlot ranks8077 1=true :=
  by decide +kernel

private theorem names_2_8077 : ledger8077.coveredSlot ranks8077 2=true :=
  by decide +kernel

private theorem names_3_8077 : ledger8077.coveredSlot ranks8077 3=true :=
  by decide +kernel

private theorem names_4_8077 : ledger8077.coveredSlot ranks8077 4=true :=
  by decide +kernel

private theorem names_5_8077 : ledger8077.coveredSlot ranks8077 5=true :=
  by decide +kernel

private theorem names_6_8077 : ledger8077.coveredSlot ranks8077 6=true :=
  by decide +kernel

private theorem names_7_8077 : ledger8077.coveredSlot ranks8077 7=true :=
  by decide +kernel

private theorem checkedSlots8077 : ledger8077.slotChecks ranks8077=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8077.sortedSlot ranks8077 u && ledger8077.coveredSlot ranks8077 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8077,names_0_8077⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8077,names_1_8077⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8077,names_2_8077⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8077,names_3_8077⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8077,names_4_8077⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8077,names_5_8077⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8077,names_6_8077⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8077,names_7_8077⟩)

private theorem pair0_1_8077 : ledger8077.rawTestPair ranks8077 0 1=true :=
  by decide +kernel

private theorem pair0_2_8077 : ledger8077.rawTestPair ranks8077 0 2=true :=
  by decide +kernel

private theorem pair0_3_8077 : ledger8077.rawTestPair ranks8077 0 3=true :=
  by decide +kernel

private theorem pair0_4_8077 : ledger8077.rawTestPair ranks8077 0 4=true :=
  by decide +kernel

private theorem pair0_5_8077 : ledger8077.rawTestPair ranks8077 0 5=true :=
  by decide +kernel

private theorem pair0_6_8077 : ledger8077.rawTestPair ranks8077 0 6=true :=
  by decide +kernel

private theorem pair0_7_8077 : ledger8077.rawTestPair ranks8077 0 7=true :=
  by decide +kernel

private theorem pairs0_8077 : (List.finRange 8).all (ledger8077.rawTestPair ranks8077 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8077.rawTestPair ranks8077 0)
    (by decide +kernel) pair0_1_8077 pair0_2_8077 pair0_3_8077 pair0_4_8077 pair0_5_8077 pair0_6_8077 pair0_7_8077

private theorem pairs1_8077 : (List.finRange 8).all (ledger8077.rawTestPair ranks8077 1)=true :=
  by decide +kernel

private theorem pairs2_8077 : (List.finRange 8).all (ledger8077.rawTestPair ranks8077 2)=true :=
  by decide +kernel

private theorem pairs3_8077 : (List.finRange 8).all (ledger8077.rawTestPair ranks8077 3)=true :=
  by decide +kernel

private theorem pairs4_8077 : (List.finRange 8).all (ledger8077.rawTestPair ranks8077 4)=true :=
  by decide +kernel

private theorem pairs5_8077 : (List.finRange 8).all (ledger8077.rawTestPair ranks8077 5)=true :=
  by decide +kernel

private theorem pairs6_8077 : (List.finRange 8).all (ledger8077.rawTestPair ranks8077 6)=true :=
  by decide +kernel

private theorem pairs7_8077 : (List.finRange 8).all (ledger8077.rawTestPair ranks8077 7)=true :=
  by decide +kernel

private theorem tail_0_8077 : ledger8077.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8077 : ledger8077.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8077 : ledger8077.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8077 : ledger8077.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8077 : ledger8077.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8077 : ledger8077.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8077 : ledger8077.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8077 : ledger8077.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8077 : ledger8077.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8077 : ledger8077.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8077 : ledger8077.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8077 : ledger8077.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8077 : ledger8077.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8077 : ledger8077.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8077 : ledger8077.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8077 : ledger8077.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8077 : ledger8077.searchHeader ranks8077=true :=
  ledger8077.header_of_parts ranks8077 checkedSlots8077
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8077.rawTestPair ranks8077 u)) pairs0_8077 pairs1_8077 pairs2_8077 pairs3_8077 pairs4_8077 pairs5_8077 pairs6_8077 pairs7_8077)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8077.tailWindow) tail_0_8077 tail_1_8077 tail_2_8077 tail_3_8077 tail_4_8077 tail_5_8077 tail_6_8077 tail_7_8077 tail_8_8077 tail_9_8077 tail_10_8077 tail_11_8077 tail_12_8077 tail_13_8077 tail_14_8077 tail_15_8077)

private def state8077_0000 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(2,1,2)],[0,4,5,6,7],735510528⟩

private theorem verified8077_0000 : state8077_0000.Tested ledger8077 ranks8077 :=
  by decide +kernel

private def state8077_0001 : PriceSearch.SearchPosition := ledger8077.rootPosition

private def saved8077_0001 : PriceSearch.Saved ledger8077 ranks8077 :=
  PriceSearch.Saved.insert state8077_0000 verified8077_0000 (
    PriceSearch.Saved.empty ledger8077 ranks8077)

private theorem verified8077_0001 : state8077_0001.Tested ledger8077 ranks8077 :=
  saved8077_0001.completes state8077_0001 (by decide +kernel)

theorem covered8077 : ledger8077.Certificate :=
  ledger8077.certificate_search ranks8077 checkedHeader8077 verified8077_0001

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8023 : ledger8023.sortedSlot ranks8023 0=true :=
  by decide +kernel

private theorem ordered_1_8023 : ledger8023.sortedSlot ranks8023 1=true :=
  by decide +kernel

private theorem ordered_2_8023 : ledger8023.sortedSlot ranks8023 2=true :=
  by decide +kernel

private theorem ordered_3_8023 : ledger8023.sortedSlot ranks8023 3=true :=
  by decide +kernel

private theorem ordered_4_8023 : ledger8023.sortedSlot ranks8023 4=true :=
  by decide +kernel

private theorem ordered_5_8023 : ledger8023.sortedSlot ranks8023 5=true :=
  by decide +kernel

private theorem ordered_6_8023 : ledger8023.sortedSlot ranks8023 6=true :=
  by decide +kernel

private theorem ordered_7_8023 : ledger8023.sortedSlot ranks8023 7=true :=
  by decide +kernel

private theorem names_0_8023 : ledger8023.coveredSlot ranks8023 0=true :=
  by decide +kernel

private theorem names_1_8023 : ledger8023.coveredSlot ranks8023 1=true :=
  by decide +kernel

private theorem names_2_8023 : ledger8023.coveredSlot ranks8023 2=true :=
  by decide +kernel

private theorem names_3_8023 : ledger8023.coveredSlot ranks8023 3=true :=
  by decide +kernel

private theorem names_4_8023 : ledger8023.coveredSlot ranks8023 4=true :=
  by decide +kernel

private theorem names_5_8023 : ledger8023.coveredSlot ranks8023 5=true :=
  by decide +kernel

private theorem names_6_8023 : ledger8023.coveredSlot ranks8023 6=true :=
  by decide +kernel

private theorem names_7_8023 : ledger8023.coveredSlot ranks8023 7=true :=
  by decide +kernel

private theorem checkedSlots8023 : ledger8023.slotChecks ranks8023=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8023.sortedSlot ranks8023 u && ledger8023.coveredSlot ranks8023 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8023,names_0_8023⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8023,names_1_8023⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8023,names_2_8023⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8023,names_3_8023⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8023,names_4_8023⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8023,names_5_8023⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8023,names_6_8023⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8023,names_7_8023⟩)

private theorem pair0_1_8023 : ledger8023.rawTestPair ranks8023 0 1=true :=
  by decide +kernel

private theorem pair0_2_8023 : ledger8023.rawTestPair ranks8023 0 2=true :=
  by decide +kernel

private theorem pair0_3_8023 : ledger8023.rawTestPair ranks8023 0 3=true :=
  by decide +kernel

private theorem pair0_4_8023 : ledger8023.rawTestPair ranks8023 0 4=true :=
  by decide +kernel

private theorem pair0_5_8023 : ledger8023.rawTestPair ranks8023 0 5=true :=
  by decide +kernel

private theorem pair0_6_8023 : ledger8023.rawTestPair ranks8023 0 6=true :=
  by decide +kernel

private theorem pair0_7_8023 : ledger8023.rawTestPair ranks8023 0 7=true :=
  by decide +kernel

private theorem pairs0_8023 : (List.finRange 8).all (ledger8023.rawTestPair ranks8023 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8023.rawTestPair ranks8023 0)
    (by decide +kernel) pair0_1_8023 pair0_2_8023 pair0_3_8023 pair0_4_8023 pair0_5_8023 pair0_6_8023 pair0_7_8023

private theorem pairs1_8023 : (List.finRange 8).all (ledger8023.rawTestPair ranks8023 1)=true :=
  by decide +kernel

private theorem pairs2_8023 : (List.finRange 8).all (ledger8023.rawTestPair ranks8023 2)=true :=
  by decide +kernel

private theorem pairs3_8023 : (List.finRange 8).all (ledger8023.rawTestPair ranks8023 3)=true :=
  by decide +kernel

private theorem pairs4_8023 : (List.finRange 8).all (ledger8023.rawTestPair ranks8023 4)=true :=
  by decide +kernel

private theorem pairs5_8023 : (List.finRange 8).all (ledger8023.rawTestPair ranks8023 5)=true :=
  by decide +kernel

private theorem pairs6_8023 : (List.finRange 8).all (ledger8023.rawTestPair ranks8023 6)=true :=
  by decide +kernel

private theorem pairs7_8023 : (List.finRange 8).all (ledger8023.rawTestPair ranks8023 7)=true :=
  by decide +kernel

private theorem tail_0_8023 : ledger8023.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8023 : ledger8023.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8023 : ledger8023.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8023 : ledger8023.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8023 : ledger8023.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8023 : ledger8023.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8023 : ledger8023.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8023 : ledger8023.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8023 : ledger8023.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8023 : ledger8023.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8023 : ledger8023.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8023 : ledger8023.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8023 : ledger8023.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8023 : ledger8023.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8023 : ledger8023.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8023 : ledger8023.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8023 : ledger8023.searchHeader ranks8023=true :=
  ledger8023.header_of_parts ranks8023 checkedSlots8023
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8023.rawTestPair ranks8023 u)) pairs0_8023 pairs1_8023 pairs2_8023 pairs3_8023 pairs4_8023 pairs5_8023 pairs6_8023 pairs7_8023)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8023.tailWindow) tail_0_8023 tail_1_8023 tail_2_8023 tail_3_8023 tail_4_8023 tail_5_8023 tail_6_8023 tail_7_8023 tail_8_8023 tail_9_8023 tail_10_8023 tail_11_8023 tail_12_8023 tail_13_8023 tail_14_8023 tail_15_8023)

private def state8023_0000 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],967507968⟩

private theorem verified8023_0000 : state8023_0000.Tested ledger8023 ranks8023 :=
  by decide +kernel

private def state8023_0001 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],502792192⟩

private def saved8023_0001 : PriceSearch.Saved ledger8023 ranks8023 :=
  PriceSearch.Saved.insert state8023_0000 verified8023_0000 (
    PriceSearch.Saved.empty ledger8023 ranks8023)

private theorem verified8023_0001 : state8023_0001.Tested ledger8023 ranks8023 :=
  saved8023_0001.completes state8023_0001 (by decide +kernel)

private def state8023_0002 : PriceSearch.SearchPosition := ledger8023.rootPosition

private def saved8023_0002 : PriceSearch.Saved ledger8023 ranks8023 :=
  PriceSearch.Saved.insert state8023_0001 verified8023_0001 (
    PriceSearch.Saved.empty ledger8023 ranks8023)

private theorem verified8023_0002 : state8023_0002.Tested ledger8023 ranks8023 :=
  saved8023_0002.completes state8023_0002 (by decide +kernel)

theorem covered8023 : ledger8023.Certificate :=
  ledger8023.certificate_search ranks8023 checkedHeader8023 verified8023_0002

end Levine.BookPair.PriceChecks
