import Levine.BookPairPriceData.Part062
import Levine.BookPairPriceSlotChecks
import Levine.BookPairPriceRankData.Part062

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_6185 : ledger6185.sortedSlot ranks6185 0=true :=
  by decide +kernel

private theorem ordered_1_6185 : ledger6185.sortedSlot ranks6185 1=true :=
  by decide +kernel

private theorem ordered_2_6185 : ledger6185.sortedSlot ranks6185 2=true :=
  by decide +kernel

private theorem ordered_3_6185 : ledger6185.sortedSlot ranks6185 3=true :=
  by decide +kernel

private theorem ordered_4_6185 : ledger6185.sortedSlot ranks6185 4=true :=
  by decide +kernel

private theorem ordered_5_6185 : ledger6185.sortedSlot ranks6185 5=true :=
  by decide +kernel

private theorem ordered_6_6185 : ledger6185.sortedSlot ranks6185 6=true :=
  by decide +kernel

private theorem ordered_7_6185 : ledger6185.sortedSlot ranks6185 7=true :=
  by decide +kernel

private theorem names_0_6185 : ledger6185.coveredSlot ranks6185 0=true :=
  by decide +kernel

private theorem names_1_6185 : ledger6185.coveredSlot ranks6185 1=true :=
  by decide +kernel

private theorem names_2_6185 : ledger6185.coveredSlot ranks6185 2=true :=
  by decide +kernel

private theorem names_3_6185 : ledger6185.coveredSlot ranks6185 3=true :=
  by decide +kernel

private theorem names_4_6185 : ledger6185.coveredSlot ranks6185 4=true :=
  by decide +kernel

private theorem names_5_6185 : ledger6185.coveredSlot ranks6185 5=true :=
  by decide +kernel

private theorem names_6_6185 : ledger6185.coveredSlot ranks6185 6=true :=
  by decide +kernel

private theorem names_7_6185 : ledger6185.coveredSlot ranks6185 7=true :=
  by decide +kernel

private theorem checkedSlots6185 : ledger6185.slotChecks ranks6185=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger6185.sortedSlot ranks6185 u && ledger6185.coveredSlot ranks6185 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_6185,names_0_6185⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_6185,names_1_6185⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_6185,names_2_6185⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_6185,names_3_6185⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_6185,names_4_6185⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_6185,names_5_6185⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_6185,names_6_6185⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_6185,names_7_6185⟩)

theorem covered6185 : ledger6185.Certificate :=
  ledger6185.certificate_fixed ranks6185 checkedSlots6185 (by decide +kernel)

private theorem ordered_0_6988 : ledger6988.sortedSlot ranks6988 0=true :=
  by decide +kernel

private theorem ordered_1_6988 : ledger6988.sortedSlot ranks6988 1=true :=
  by decide +kernel

private theorem ordered_2_6988 : ledger6988.sortedSlot ranks6988 2=true :=
  by decide +kernel

private theorem ordered_3_6988 : ledger6988.sortedSlot ranks6988 3=true :=
  by decide +kernel

private theorem ordered_4_6988 : ledger6988.sortedSlot ranks6988 4=true :=
  by decide +kernel

private theorem ordered_5_6988 : ledger6988.sortedSlot ranks6988 5=true :=
  by decide +kernel

private theorem ordered_6_6988 : ledger6988.sortedSlot ranks6988 6=true :=
  by decide +kernel

private theorem ordered_7_6988 : ledger6988.sortedSlot ranks6988 7=true :=
  by decide +kernel

private theorem names_0_6988 : ledger6988.coveredSlot ranks6988 0=true :=
  by decide +kernel

private theorem names_1_6988 : ledger6988.coveredSlot ranks6988 1=true :=
  by decide +kernel

private theorem names_2_6988 : ledger6988.coveredSlot ranks6988 2=true :=
  by decide +kernel

private theorem names_3_6988 : ledger6988.coveredSlot ranks6988 3=true :=
  by decide +kernel

private theorem names_4_6988 : ledger6988.coveredSlot ranks6988 4=true :=
  by decide +kernel

private theorem names_5_6988 : ledger6988.coveredSlot ranks6988 5=true :=
  by decide +kernel

private theorem names_6_6988 : ledger6988.coveredSlot ranks6988 6=true :=
  by decide +kernel

private theorem names_7_6988 : ledger6988.coveredSlot ranks6988 7=true :=
  by decide +kernel

private theorem checkedSlots6988 : ledger6988.slotChecks ranks6988=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger6988.sortedSlot ranks6988 u && ledger6988.coveredSlot ranks6988 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_6988,names_0_6988⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_6988,names_1_6988⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_6988,names_2_6988⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_6988,names_3_6988⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_6988,names_4_6988⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_6988,names_5_6988⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_6988,names_6_6988⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_6988,names_7_6988⟩)

theorem covered6988 : ledger6988.Certificate :=
  ledger6988.certificate_fixed ranks6988 checkedSlots6988 (by decide +kernel)

private theorem ordered_0_6189 : ledger6189.sortedSlot ranks6189 0=true :=
  by decide +kernel

private theorem ordered_1_6189 : ledger6189.sortedSlot ranks6189 1=true :=
  by decide +kernel

private theorem ordered_2_6189 : ledger6189.sortedSlot ranks6189 2=true :=
  by decide +kernel

private theorem ordered_3_6189 : ledger6189.sortedSlot ranks6189 3=true :=
  by decide +kernel

private theorem ordered_4_6189 : ledger6189.sortedSlot ranks6189 4=true :=
  by decide +kernel

private theorem ordered_5_6189 : ledger6189.sortedSlot ranks6189 5=true :=
  by decide +kernel

private theorem ordered_6_6189 : ledger6189.sortedSlot ranks6189 6=true :=
  by decide +kernel

private theorem ordered_7_6189 : ledger6189.sortedSlot ranks6189 7=true :=
  by decide +kernel

private theorem names_0_6189 : ledger6189.coveredSlot ranks6189 0=true :=
  by decide +kernel

private theorem names_1_6189 : ledger6189.coveredSlot ranks6189 1=true :=
  by decide +kernel

private theorem names_2_6189 : ledger6189.coveredSlot ranks6189 2=true :=
  by decide +kernel

private theorem names_3_6189 : ledger6189.coveredSlot ranks6189 3=true :=
  by decide +kernel

private theorem names_4_6189 : ledger6189.coveredSlot ranks6189 4=true :=
  by decide +kernel

private theorem names_5_6189 : ledger6189.coveredSlot ranks6189 5=true :=
  by decide +kernel

private theorem names_6_6189 : ledger6189.coveredSlot ranks6189 6=true :=
  by decide +kernel

private theorem names_7_6189 : ledger6189.coveredSlot ranks6189 7=true :=
  by decide +kernel

private theorem checkedSlots6189 : ledger6189.slotChecks ranks6189=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger6189.sortedSlot ranks6189 u && ledger6189.coveredSlot ranks6189 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_6189,names_0_6189⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_6189,names_1_6189⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_6189,names_2_6189⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_6189,names_3_6189⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_6189,names_4_6189⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_6189,names_5_6189⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_6189,names_6_6189⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_6189,names_7_6189⟩)

theorem covered6189 : ledger6189.Certificate :=
  ledger6189.certificate_fixed ranks6189 checkedSlots6189 (by decide +kernel)

private theorem ordered_0_7065 : ledger7065.sortedSlot ranks7065 0=true :=
  by decide +kernel

private theorem ordered_1_7065 : ledger7065.sortedSlot ranks7065 1=true :=
  by decide +kernel

private theorem ordered_2_7065 : ledger7065.sortedSlot ranks7065 2=true :=
  by decide +kernel

private theorem ordered_3_7065 : ledger7065.sortedSlot ranks7065 3=true :=
  by decide +kernel

private theorem ordered_4_7065 : ledger7065.sortedSlot ranks7065 4=true :=
  by decide +kernel

private theorem ordered_5_7065 : ledger7065.sortedSlot ranks7065 5=true :=
  by decide +kernel

private theorem ordered_6_7065 : ledger7065.sortedSlot ranks7065 6=true :=
  by decide +kernel

private theorem ordered_7_7065 : ledger7065.sortedSlot ranks7065 7=true :=
  by decide +kernel

private theorem names_0_7065 : ledger7065.coveredSlot ranks7065 0=true :=
  by decide +kernel

private theorem names_1_7065 : ledger7065.coveredSlot ranks7065 1=true :=
  by decide +kernel

private theorem names_2_7065 : ledger7065.coveredSlot ranks7065 2=true :=
  by decide +kernel

private theorem names_3_7065 : ledger7065.coveredSlot ranks7065 3=true :=
  by decide +kernel

private theorem names_4_7065 : ledger7065.coveredSlot ranks7065 4=true :=
  by decide +kernel

private theorem names_5_7065 : ledger7065.coveredSlot ranks7065 5=true :=
  by decide +kernel

private theorem names_6_7065 : ledger7065.coveredSlot ranks7065 6=true :=
  by decide +kernel

private theorem names_7_7065 : ledger7065.coveredSlot ranks7065 7=true :=
  by decide +kernel

private theorem checkedSlots7065 : ledger7065.slotChecks ranks7065=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger7065.sortedSlot ranks7065 u && ledger7065.coveredSlot ranks7065 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_7065,names_0_7065⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_7065,names_1_7065⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_7065,names_2_7065⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_7065,names_3_7065⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_7065,names_4_7065⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_7065,names_5_7065⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_7065,names_6_7065⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_7065,names_7_7065⟩)

theorem covered7065 : ledger7065.Certificate :=
  ledger7065.certificate_fixed ranks7065 checkedSlots7065 (by decide +kernel)

private theorem ordered_0_7008 : ledger7008.sortedSlot ranks7008 0=true :=
  by decide +kernel

private theorem ordered_1_7008 : ledger7008.sortedSlot ranks7008 1=true :=
  by decide +kernel

private theorem ordered_2_7008 : ledger7008.sortedSlot ranks7008 2=true :=
  by decide +kernel

private theorem ordered_3_7008 : ledger7008.sortedSlot ranks7008 3=true :=
  by decide +kernel

private theorem ordered_4_7008 : ledger7008.sortedSlot ranks7008 4=true :=
  by decide +kernel

private theorem ordered_5_7008 : ledger7008.sortedSlot ranks7008 5=true :=
  by decide +kernel

private theorem ordered_6_7008 : ledger7008.sortedSlot ranks7008 6=true :=
  by decide +kernel

private theorem ordered_7_7008 : ledger7008.sortedSlot ranks7008 7=true :=
  by decide +kernel

private theorem names_0_7008 : ledger7008.coveredSlot ranks7008 0=true :=
  by decide +kernel

private theorem names_1_7008 : ledger7008.coveredSlot ranks7008 1=true :=
  by decide +kernel

private theorem names_2_7008 : ledger7008.coveredSlot ranks7008 2=true :=
  by decide +kernel

private theorem names_3_7008 : ledger7008.coveredSlot ranks7008 3=true :=
  by decide +kernel

private theorem names_4_7008 : ledger7008.coveredSlot ranks7008 4=true :=
  by decide +kernel

private theorem names_5_7008 : ledger7008.coveredSlot ranks7008 5=true :=
  by decide +kernel

private theorem names_6_7008 : ledger7008.coveredSlot ranks7008 6=true :=
  by decide +kernel

private theorem names_7_7008 : ledger7008.coveredSlot ranks7008 7=true :=
  by decide +kernel

private theorem checkedSlots7008 : ledger7008.slotChecks ranks7008=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger7008.sortedSlot ranks7008 u && ledger7008.coveredSlot ranks7008 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_7008,names_0_7008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_7008,names_1_7008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_7008,names_2_7008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_7008,names_3_7008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_7008,names_4_7008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_7008,names_5_7008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_7008,names_6_7008⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_7008,names_7_7008⟩)

theorem covered7008 : ledger7008.Certificate :=
  ledger7008.certificate_fixed ranks7008 checkedSlots7008 (by decide +kernel)

private theorem ordered_0_6191 : ledger6191.sortedSlot ranks6191 0=true :=
  by decide +kernel

private theorem ordered_1_6191 : ledger6191.sortedSlot ranks6191 1=true :=
  by decide +kernel

private theorem ordered_2_6191 : ledger6191.sortedSlot ranks6191 2=true :=
  by decide +kernel

private theorem ordered_3_6191 : ledger6191.sortedSlot ranks6191 3=true :=
  by decide +kernel

private theorem ordered_4_6191 : ledger6191.sortedSlot ranks6191 4=true :=
  by decide +kernel

private theorem ordered_5_6191 : ledger6191.sortedSlot ranks6191 5=true :=
  by decide +kernel

private theorem ordered_6_6191 : ledger6191.sortedSlot ranks6191 6=true :=
  by decide +kernel

private theorem ordered_7_6191 : ledger6191.sortedSlot ranks6191 7=true :=
  by decide +kernel

private theorem names_0_6191 : ledger6191.coveredSlot ranks6191 0=true :=
  by decide +kernel

private theorem names_1_6191 : ledger6191.coveredSlot ranks6191 1=true :=
  by decide +kernel

private theorem names_2_6191 : ledger6191.coveredSlot ranks6191 2=true :=
  by decide +kernel

private theorem names_3_6191 : ledger6191.coveredSlot ranks6191 3=true :=
  by decide +kernel

private theorem names_4_6191 : ledger6191.coveredSlot ranks6191 4=true :=
  by decide +kernel

private theorem names_5_6191 : ledger6191.coveredSlot ranks6191 5=true :=
  by decide +kernel

private theorem names_6_6191 : ledger6191.coveredSlot ranks6191 6=true :=
  by decide +kernel

private theorem names_7_6191 : ledger6191.coveredSlot ranks6191 7=true :=
  by decide +kernel

private theorem checkedSlots6191 : ledger6191.slotChecks ranks6191=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger6191.sortedSlot ranks6191 u && ledger6191.coveredSlot ranks6191 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_6191,names_0_6191⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_6191,names_1_6191⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_6191,names_2_6191⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_6191,names_3_6191⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_6191,names_4_6191⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_6191,names_5_6191⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_6191,names_6_6191⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_6191,names_7_6191⟩)

theorem covered6191 : ledger6191.Certificate :=
  ledger6191.certificate_fixed ranks6191 checkedSlots6191 (by decide +kernel)

private theorem ordered_0_7061 : ledger7061.sortedSlot ranks7061 0=true :=
  by decide +kernel

private theorem ordered_1_7061 : ledger7061.sortedSlot ranks7061 1=true :=
  by decide +kernel

private theorem ordered_2_7061 : ledger7061.sortedSlot ranks7061 2=true :=
  by decide +kernel

private theorem ordered_3_7061 : ledger7061.sortedSlot ranks7061 3=true :=
  by decide +kernel

private theorem ordered_4_7061 : ledger7061.sortedSlot ranks7061 4=true :=
  by decide +kernel

private theorem ordered_5_7061 : ledger7061.sortedSlot ranks7061 5=true :=
  by decide +kernel

private theorem ordered_6_7061 : ledger7061.sortedSlot ranks7061 6=true :=
  by decide +kernel

private theorem ordered_7_7061 : ledger7061.sortedSlot ranks7061 7=true :=
  by decide +kernel

private theorem names_0_7061 : ledger7061.coveredSlot ranks7061 0=true :=
  by decide +kernel

private theorem names_1_7061 : ledger7061.coveredSlot ranks7061 1=true :=
  by decide +kernel

private theorem names_2_7061 : ledger7061.coveredSlot ranks7061 2=true :=
  by decide +kernel

private theorem names_3_7061 : ledger7061.coveredSlot ranks7061 3=true :=
  by decide +kernel

private theorem names_4_7061 : ledger7061.coveredSlot ranks7061 4=true :=
  by decide +kernel

private theorem names_5_7061 : ledger7061.coveredSlot ranks7061 5=true :=
  by decide +kernel

private theorem names_6_7061 : ledger7061.coveredSlot ranks7061 6=true :=
  by decide +kernel

private theorem names_7_7061 : ledger7061.coveredSlot ranks7061 7=true :=
  by decide +kernel

private theorem checkedSlots7061 : ledger7061.slotChecks ranks7061=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger7061.sortedSlot ranks7061 u && ledger7061.coveredSlot ranks7061 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_7061,names_0_7061⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_7061,names_1_7061⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_7061,names_2_7061⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_7061,names_3_7061⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_7061,names_4_7061⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_7061,names_5_7061⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_7061,names_6_7061⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_7061,names_7_7061⟩)

theorem covered7061 : ledger7061.Certificate :=
  ledger7061.certificate_fixed ranks7061 checkedSlots7061 (by decide +kernel)

private theorem ordered_0_6193 : ledger6193.sortedSlot ranks6193 0=true :=
  by decide +kernel

private theorem ordered_1_6193 : ledger6193.sortedSlot ranks6193 1=true :=
  by decide +kernel

private theorem ordered_2_6193 : ledger6193.sortedSlot ranks6193 2=true :=
  by decide +kernel

private theorem ordered_3_6193 : ledger6193.sortedSlot ranks6193 3=true :=
  by decide +kernel

private theorem ordered_4_6193 : ledger6193.sortedSlot ranks6193 4=true :=
  by decide +kernel

private theorem ordered_5_6193 : ledger6193.sortedSlot ranks6193 5=true :=
  by decide +kernel

private theorem ordered_6_6193 : ledger6193.sortedSlot ranks6193 6=true :=
  by decide +kernel

private theorem ordered_7_6193 : ledger6193.sortedSlot ranks6193 7=true :=
  by decide +kernel

private theorem names_0_6193 : ledger6193.coveredSlot ranks6193 0=true :=
  by decide +kernel

private theorem names_1_6193 : ledger6193.coveredSlot ranks6193 1=true :=
  by decide +kernel

private theorem names_2_6193 : ledger6193.coveredSlot ranks6193 2=true :=
  by decide +kernel

private theorem names_3_6193 : ledger6193.coveredSlot ranks6193 3=true :=
  by decide +kernel

private theorem names_4_6193 : ledger6193.coveredSlot ranks6193 4=true :=
  by decide +kernel

private theorem names_5_6193 : ledger6193.coveredSlot ranks6193 5=true :=
  by decide +kernel

private theorem names_6_6193 : ledger6193.coveredSlot ranks6193 6=true :=
  by decide +kernel

private theorem names_7_6193 : ledger6193.coveredSlot ranks6193 7=true :=
  by decide +kernel

private theorem checkedSlots6193 : ledger6193.slotChecks ranks6193=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger6193.sortedSlot ranks6193 u && ledger6193.coveredSlot ranks6193 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_6193,names_0_6193⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_6193,names_1_6193⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_6193,names_2_6193⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_6193,names_3_6193⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_6193,names_4_6193⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_6193,names_5_6193⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_6193,names_6_6193⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_6193,names_7_6193⟩)

theorem covered6193 : ledger6193.Certificate :=
  ledger6193.certificate_fixed ranks6193 checkedSlots6193 (by decide +kernel)

private theorem ordered_0_7059 : ledger7059.sortedSlot ranks7059 0=true :=
  by decide +kernel

private theorem ordered_1_7059 : ledger7059.sortedSlot ranks7059 1=true :=
  by decide +kernel

private theorem ordered_2_7059 : ledger7059.sortedSlot ranks7059 2=true :=
  by decide +kernel

private theorem ordered_3_7059 : ledger7059.sortedSlot ranks7059 3=true :=
  by decide +kernel

private theorem ordered_4_7059 : ledger7059.sortedSlot ranks7059 4=true :=
  by decide +kernel

private theorem ordered_5_7059 : ledger7059.sortedSlot ranks7059 5=true :=
  by decide +kernel

private theorem ordered_6_7059 : ledger7059.sortedSlot ranks7059 6=true :=
  by decide +kernel

private theorem ordered_7_7059 : ledger7059.sortedSlot ranks7059 7=true :=
  by decide +kernel

private theorem names_0_7059 : ledger7059.coveredSlot ranks7059 0=true :=
  by decide +kernel

private theorem names_1_7059 : ledger7059.coveredSlot ranks7059 1=true :=
  by decide +kernel

private theorem names_2_7059 : ledger7059.coveredSlot ranks7059 2=true :=
  by decide +kernel

private theorem names_3_7059 : ledger7059.coveredSlot ranks7059 3=true :=
  by decide +kernel

private theorem names_4_7059 : ledger7059.coveredSlot ranks7059 4=true :=
  by decide +kernel

private theorem names_5_7059 : ledger7059.coveredSlot ranks7059 5=true :=
  by decide +kernel

private theorem names_6_7059 : ledger7059.coveredSlot ranks7059 6=true :=
  by decide +kernel

private theorem names_7_7059 : ledger7059.coveredSlot ranks7059 7=true :=
  by decide +kernel

private theorem checkedSlots7059 : ledger7059.slotChecks ranks7059=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger7059.sortedSlot ranks7059 u && ledger7059.coveredSlot ranks7059 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_7059,names_0_7059⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_7059,names_1_7059⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_7059,names_2_7059⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_7059,names_3_7059⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_7059,names_4_7059⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_7059,names_5_7059⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_7059,names_6_7059⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_7059,names_7_7059⟩)

theorem covered7059 : ledger7059.Certificate :=
  ledger7059.certificate_fixed ranks7059 checkedSlots7059 (by decide +kernel)

end Levine.BookPair.PriceChecks
