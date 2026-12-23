import Levine.RankThreeLowCharts.Chart657SharedShards.Input
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart657
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89617 : moveTest 89617 = true := by kernel_check_true
private theorem target89617 : target (flat 89617) = 36661 := of_decide_eq_true (by kernel_check_true)

private theorem move89618 : moveTest 89618 = true := by kernel_check_true
private theorem target89618 : target (flat 89618) = 36695 := of_decide_eq_true (by kernel_check_true)

private theorem move89619 : moveTest 89619 = true := by kernel_check_true
private theorem target89619 : target (flat 89619) = 36662 := of_decide_eq_true (by kernel_check_true)

private theorem move89620 : moveTest 89620 = true := by kernel_check_true
private theorem target89620 : target (flat 89620) = 36696 := of_decide_eq_true (by kernel_check_true)

private theorem move89621 : moveTest 89621 = true := by kernel_check_true
private theorem target89621 : target (flat 89621) = 36682 := of_decide_eq_true (by kernel_check_true)

private theorem move89622 : moveTest 89622 = true := by kernel_check_true
private theorem target89622 : target (flat 89622) = 36663 := of_decide_eq_true (by kernel_check_true)

private theorem move89623 : moveTest 89623 = true := by kernel_check_true
private theorem target89623 : target (flat 89623) = 36697 := of_decide_eq_true (by kernel_check_true)

private theorem move89624 : moveTest 89624 = true := by kernel_check_true
private theorem target89624 : target (flat 89624) = 36698 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 89617 ≤ a) (hi : a < 89625) :
    CheckedAddress a := by
  have choice : a = 89617 ∨ a = 89618 ∨ a = 89619 ∨ a = 89620 ∨ a = 89621 ∨ a = 89622 ∨ a = 89623 ∨ a = 89624 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89617]
    exact ⟨move89617, price36661⟩
  · unfold CheckedAddress
    rw [target89618]
    exact ⟨move89618, price36695⟩
  · unfold CheckedAddress
    rw [target89619]
    exact ⟨move89619, price36662⟩
  · unfold CheckedAddress
    rw [target89620]
    exact ⟨move89620, price36696⟩
  · unfold CheckedAddress
    rw [target89621]
    exact ⟨move89621, price36682⟩
  · unfold CheckedAddress
    rw [target89622]
    exact ⟨move89622, price36663⟩
  · unfold CheckedAddress
    rw [target89623]
    exact ⟨move89623, price36697⟩
  · unfold CheckedAddress
    rw [target89624]
    exact ⟨move89624, price36698⟩

end Levine.RankThreeLowCharts.Chart657
