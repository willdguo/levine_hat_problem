import Levine.RankThreeLowCharts.Chart504SharedShards.Input
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart504
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move79712 : moveTest 79712 = true := by kernel_check_true
private theorem target79712 : target (flat 79712) = 30603 := of_decide_eq_true (by kernel_check_true)

private theorem move79713 : moveTest 79713 = true := by kernel_check_true
private theorem target79713 : target (flat 79713) = 30639 := of_decide_eq_true (by kernel_check_true)

private theorem move79714 : moveTest 79714 = true := by kernel_check_true
private theorem target79714 : target (flat 79714) = 30639 := of_decide_eq_true (by kernel_check_true)

private theorem move79715 : moveTest 79715 = true := by kernel_check_true
private theorem target79715 : target (flat 79715) = 30626 := of_decide_eq_true (by kernel_check_true)

private theorem move79716 : moveTest 79716 = true := by kernel_check_true
private theorem target79716 : target (flat 79716) = 30630 := of_decide_eq_true (by kernel_check_true)

private theorem move79717 : moveTest 79717 = true := by kernel_check_true
private theorem target79717 : target (flat 79717) = 30603 := of_decide_eq_true (by kernel_check_true)

private theorem move79718 : moveTest 79718 = true := by kernel_check_true
private theorem target79718 : target (flat 79718) = 30614 := of_decide_eq_true (by kernel_check_true)

private theorem move79719 : moveTest 79719 = true := by kernel_check_true
private theorem target79719 : target (flat 79719) = 30639 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 79712 ≤ a) (hi : a < 79720) :
    CheckedAddress a := by
  have choice : a = 79712 ∨ a = 79713 ∨ a = 79714 ∨ a = 79715 ∨ a = 79716 ∨ a = 79717 ∨ a = 79718 ∨ a = 79719 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target79712]
    exact ⟨move79712, price30603⟩
  · unfold CheckedAddress
    rw [target79713]
    exact ⟨move79713, price30639⟩
  · unfold CheckedAddress
    rw [target79714]
    exact ⟨move79714, price30639⟩
  · unfold CheckedAddress
    rw [target79715]
    exact ⟨move79715, price30626⟩
  · unfold CheckedAddress
    rw [target79716]
    exact ⟨move79716, price30630⟩
  · unfold CheckedAddress
    rw [target79717]
    exact ⟨move79717, price30603⟩
  · unfold CheckedAddress
    rw [target79718]
    exact ⟨move79718, price30614⟩
  · unfold CheckedAddress
    rw [target79719]
    exact ⟨move79719, price30639⟩

end Levine.RankThreeLowCharts.Chart504
