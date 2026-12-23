import Levine.RankThreeLowCharts.Chart504SharedShards.Input
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart504
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move79824 : moveTest 79824 = true := by kernel_check_true
private theorem target79824 : target (flat 79824) = 30617 := of_decide_eq_true (by kernel_check_true)

private theorem move79825 : moveTest 79825 = true := by kernel_check_true
private theorem target79825 : target (flat 79825) = 30617 := of_decide_eq_true (by kernel_check_true)

private theorem move79826 : moveTest 79826 = true := by kernel_check_true
private theorem target79826 : target (flat 79826) = 30630 := of_decide_eq_true (by kernel_check_true)

private theorem move79827 : moveTest 79827 = true := by kernel_check_true
private theorem target79827 : target (flat 79827) = 30626 := of_decide_eq_true (by kernel_check_true)

private theorem move79828 : moveTest 79828 = true := by kernel_check_true
private theorem target79828 : target (flat 79828) = 30630 := of_decide_eq_true (by kernel_check_true)

private theorem move79829 : moveTest 79829 = true := by kernel_check_true
private theorem target79829 : target (flat 79829) = 30626 := of_decide_eq_true (by kernel_check_true)

private theorem move79830 : moveTest 79830 = true := by kernel_check_true
private theorem target79830 : target (flat 79830) = 30621 := of_decide_eq_true (by kernel_check_true)

private theorem move79831 : moveTest 79831 = true := by kernel_check_true
private theorem target79831 : target (flat 79831) = 30621 := of_decide_eq_true (by kernel_check_true)

theorem moves18 (a : ℕ) (lo : 79824 ≤ a) (hi : a < 79832) :
    CheckedAddress a := by
  have choice : a = 79824 ∨ a = 79825 ∨ a = 79826 ∨ a = 79827 ∨ a = 79828 ∨ a = 79829 ∨ a = 79830 ∨ a = 79831 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target79824]
    exact ⟨move79824, price30617⟩
  · unfold CheckedAddress
    rw [target79825]
    exact ⟨move79825, price30617⟩
  · unfold CheckedAddress
    rw [target79826]
    exact ⟨move79826, price30630⟩
  · unfold CheckedAddress
    rw [target79827]
    exact ⟨move79827, price30626⟩
  · unfold CheckedAddress
    rw [target79828]
    exact ⟨move79828, price30630⟩
  · unfold CheckedAddress
    rw [target79829]
    exact ⟨move79829, price30626⟩
  · unfold CheckedAddress
    rw [target79830]
    exact ⟨move79830, price30621⟩
  · unfold CheckedAddress
    rw [target79831]
    exact ⟨move79831, price30621⟩

end Levine.RankThreeLowCharts.Chart504
