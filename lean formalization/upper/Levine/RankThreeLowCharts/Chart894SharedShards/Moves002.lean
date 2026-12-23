import Levine.RankThreeLowCharts.Chart894SharedShards.Input
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart894
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move100557 : moveTest 100557 = true := by kernel_check_true
private theorem target100557 : target (flat 100557) = 43129 := of_decide_eq_true (by kernel_check_true)

private theorem move100558 : moveTest 100558 = true := by kernel_check_true
private theorem target100558 : target (flat 100558) = 43165 := of_decide_eq_true (by kernel_check_true)

private theorem move100559 : moveTest 100559 = true := by kernel_check_true
private theorem target100559 : target (flat 100559) = 43169 := of_decide_eq_true (by kernel_check_true)

private theorem move100560 : moveTest 100560 = true := by kernel_check_true
private theorem target100560 : target (flat 100560) = 43170 := of_decide_eq_true (by kernel_check_true)

private theorem move100561 : moveTest 100561 = true := by kernel_check_true
private theorem target100561 : target (flat 100561) = 43172 := of_decide_eq_true (by kernel_check_true)

private theorem move100562 : moveTest 100562 = true := by kernel_check_true
private theorem target100562 : target (flat 100562) = 43132 := of_decide_eq_true (by kernel_check_true)

private theorem move100563 : moveTest 100563 = true := by kernel_check_true
private theorem target100563 : target (flat 100563) = 43135 := of_decide_eq_true (by kernel_check_true)

private theorem move100564 : moveTest 100564 = true := by kernel_check_true
private theorem target100564 : target (flat 100564) = 43177 := of_decide_eq_true (by kernel_check_true)

private theorem move100565 : moveTest 100565 = true := by kernel_check_true
private theorem target100565 : target (flat 100565) = 43126 := of_decide_eq_true (by kernel_check_true)

private theorem move100566 : moveTest 100566 = true := by kernel_check_true
private theorem target100566 : target (flat 100566) = 43114 := of_decide_eq_true (by kernel_check_true)

private theorem move100567 : moveTest 100567 = true := by kernel_check_true
private theorem target100567 : target (flat 100567) = 43118 := of_decide_eq_true (by kernel_check_true)

private theorem move100568 : moveTest 100568 = true := by kernel_check_true
private theorem target100568 : target (flat 100568) = 43127 := of_decide_eq_true (by kernel_check_true)

private theorem move100569 : moveTest 100569 = true := by kernel_check_true
private theorem target100569 : target (flat 100569) = 43115 := of_decide_eq_true (by kernel_check_true)

private theorem move100570 : moveTest 100570 = true := by kernel_check_true
private theorem target100570 : target (flat 100570) = 43120 := of_decide_eq_true (by kernel_check_true)

private theorem move100571 : moveTest 100571 = true := by kernel_check_true
private theorem target100571 : target (flat 100571) = 43142 := of_decide_eq_true (by kernel_check_true)

private theorem move100572 : moveTest 100572 = true := by kernel_check_true
private theorem target100572 : target (flat 100572) = 43143 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 100557 ≤ a) (hi : a < 100573) :
    CheckedAddress a := by
  have choice : a = 100557 ∨ a = 100558 ∨ a = 100559 ∨ a = 100560 ∨ a = 100561 ∨ a = 100562 ∨ a = 100563 ∨ a = 100564 ∨ a = 100565 ∨ a = 100566 ∨ a = 100567 ∨ a = 100568 ∨ a = 100569 ∨ a = 100570 ∨ a = 100571 ∨ a = 100572 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target100557]
    exact ⟨move100557, price43129⟩
  · unfold CheckedAddress
    rw [target100558]
    exact ⟨move100558, price43165⟩
  · unfold CheckedAddress
    rw [target100559]
    exact ⟨move100559, price43169⟩
  · unfold CheckedAddress
    rw [target100560]
    exact ⟨move100560, price43170⟩
  · unfold CheckedAddress
    rw [target100561]
    exact ⟨move100561, price43172⟩
  · unfold CheckedAddress
    rw [target100562]
    exact ⟨move100562, price43132⟩
  · unfold CheckedAddress
    rw [target100563]
    exact ⟨move100563, price43135⟩
  · unfold CheckedAddress
    rw [target100564]
    exact ⟨move100564, price43177⟩
  · unfold CheckedAddress
    rw [target100565]
    exact ⟨move100565, price43126⟩
  · unfold CheckedAddress
    rw [target100566]
    exact ⟨move100566, price43114⟩
  · unfold CheckedAddress
    rw [target100567]
    exact ⟨move100567, price43118⟩
  · unfold CheckedAddress
    rw [target100568]
    exact ⟨move100568, price43127⟩
  · unfold CheckedAddress
    rw [target100569]
    exact ⟨move100569, price43115⟩
  · unfold CheckedAddress
    rw [target100570]
    exact ⟨move100570, price43120⟩
  · unfold CheckedAddress
    rw [target100571]
    exact ⟨move100571, price43142⟩
  · unfold CheckedAddress
    rw [target100572]
    exact ⟨move100572, price43143⟩

end Levine.RankThreeLowCharts.Chart894
