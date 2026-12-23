import Levine.RankThreeLowCharts.Chart255SharedShards.Input
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart255
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move51092 : moveTest 51092 = true := by kernel_check_true
private theorem target51092 : target (flat 51092) = 17473 := of_decide_eq_true (by kernel_check_true)

private theorem move51093 : moveTest 51093 = true := by kernel_check_true
private theorem target51093 : target (flat 51093) = 17490 := of_decide_eq_true (by kernel_check_true)

private theorem move51094 : moveTest 51094 = true := by kernel_check_true
private theorem target51094 : target (flat 51094) = 17505 := of_decide_eq_true (by kernel_check_true)

private theorem move51095 : moveTest 51095 = true := by kernel_check_true
private theorem target51095 : target (flat 51095) = 17485 := of_decide_eq_true (by kernel_check_true)

private theorem move51096 : moveTest 51096 = true := by kernel_check_true
private theorem target51096 : target (flat 51096) = 17500 := of_decide_eq_true (by kernel_check_true)

private theorem move51097 : moveTest 51097 = true := by kernel_check_true
private theorem target51097 : target (flat 51097) = 17475 := of_decide_eq_true (by kernel_check_true)

private theorem move51098 : moveTest 51098 = true := by kernel_check_true
private theorem target51098 : target (flat 51098) = 17509 := of_decide_eq_true (by kernel_check_true)

private theorem move51099 : moveTest 51099 = true := by kernel_check_true
private theorem target51099 : target (flat 51099) = 17498 := of_decide_eq_true (by kernel_check_true)

private theorem move51100 : moveTest 51100 = true := by kernel_check_true
private theorem target51100 : target (flat 51100) = 17541 := of_decide_eq_true (by kernel_check_true)

private theorem move51101 : moveTest 51101 = true := by kernel_check_true
private theorem target51101 : target (flat 51101) = 17533 := of_decide_eq_true (by kernel_check_true)

private theorem move51102 : moveTest 51102 = true := by kernel_check_true
private theorem target51102 : target (flat 51102) = 17518 := of_decide_eq_true (by kernel_check_true)

private theorem move51103 : moveTest 51103 = true := by kernel_check_true
private theorem target51103 : target (flat 51103) = 17510 := of_decide_eq_true (by kernel_check_true)

private theorem move51104 : moveTest 51104 = true := by kernel_check_true
private theorem target51104 : target (flat 51104) = 17516 := of_decide_eq_true (by kernel_check_true)

private theorem move51105 : moveTest 51105 = true := by kernel_check_true
private theorem target51105 : target (flat 51105) = 17491 := of_decide_eq_true (by kernel_check_true)

private theorem move51106 : moveTest 51106 = true := by kernel_check_true
private theorem target51106 : target (flat 51106) = 17502 := of_decide_eq_true (by kernel_check_true)

private theorem move51107 : moveTest 51107 = true := by kernel_check_true
private theorem target51107 : target (flat 51107) = 17545 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 51092 ≤ a) (hi : a < 51108) :
    CheckedAddress a := by
  have choice : a = 51092 ∨ a = 51093 ∨ a = 51094 ∨ a = 51095 ∨ a = 51096 ∨ a = 51097 ∨ a = 51098 ∨ a = 51099 ∨ a = 51100 ∨ a = 51101 ∨ a = 51102 ∨ a = 51103 ∨ a = 51104 ∨ a = 51105 ∨ a = 51106 ∨ a = 51107 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target51092]
    exact ⟨move51092, price17473⟩
  · unfold CheckedAddress
    rw [target51093]
    exact ⟨move51093, price17490⟩
  · unfold CheckedAddress
    rw [target51094]
    exact ⟨move51094, price17505⟩
  · unfold CheckedAddress
    rw [target51095]
    exact ⟨move51095, price17485⟩
  · unfold CheckedAddress
    rw [target51096]
    exact ⟨move51096, price17500⟩
  · unfold CheckedAddress
    rw [target51097]
    exact ⟨move51097, price17475⟩
  · unfold CheckedAddress
    rw [target51098]
    exact ⟨move51098, price17509⟩
  · unfold CheckedAddress
    rw [target51099]
    exact ⟨move51099, price17498⟩
  · unfold CheckedAddress
    rw [target51100]
    exact ⟨move51100, price17541⟩
  · unfold CheckedAddress
    rw [target51101]
    exact ⟨move51101, price17533⟩
  · unfold CheckedAddress
    rw [target51102]
    exact ⟨move51102, price17518⟩
  · unfold CheckedAddress
    rw [target51103]
    exact ⟨move51103, price17510⟩
  · unfold CheckedAddress
    rw [target51104]
    exact ⟨move51104, price17516⟩
  · unfold CheckedAddress
    rw [target51105]
    exact ⟨move51105, price17491⟩
  · unfold CheckedAddress
    rw [target51106]
    exact ⟨move51106, price17502⟩
  · unfold CheckedAddress
    rw [target51107]
    exact ⟨move51107, price17545⟩

end Levine.RankThreeLowCharts.Chart255
