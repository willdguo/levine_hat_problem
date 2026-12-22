import Levine.RankThreeLowCharts.Chart513SharedShards.Input
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart513
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80632 : moveTest 80632 = true := by kernel_check_true
private theorem target80632 : target (flat 80632) = 30820 := of_decide_eq_true (by kernel_check_true)

private theorem move80633 : moveTest 80633 = true := by kernel_check_true
private theorem target80633 : target (flat 80633) = 30830 := of_decide_eq_true (by kernel_check_true)

private theorem move80634 : moveTest 80634 = true := by kernel_check_true
private theorem target80634 : target (flat 80634) = 30824 := of_decide_eq_true (by kernel_check_true)

private theorem move80635 : moveTest 80635 = true := by kernel_check_true
private theorem target80635 : target (flat 80635) = 30819 := of_decide_eq_true (by kernel_check_true)

private theorem move80636 : moveTest 80636 = true := by kernel_check_true
private theorem target80636 : target (flat 80636) = 30833 := of_decide_eq_true (by kernel_check_true)

private theorem move80637 : moveTest 80637 = true := by kernel_check_true
private theorem target80637 : target (flat 80637) = 30825 := of_decide_eq_true (by kernel_check_true)

private theorem move80638 : moveTest 80638 = true := by kernel_check_true
private theorem target80638 : target (flat 80638) = 30823 := of_decide_eq_true (by kernel_check_true)

private theorem move80639 : moveTest 80639 = true := by kernel_check_true
private theorem target80639 : target (flat 80639) = 30819 := of_decide_eq_true (by kernel_check_true)


theorem moves19 (a : ℕ) (lo : 80632 ≤ a) (hi : a < 80640) :
    CheckedAddress a := by
  have choice : a = 80632 ∨ a = 80633 ∨ a = 80634 ∨ a = 80635 ∨ a = 80636 ∨ a = 80637 ∨ a = 80638 ∨ a = 80639 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80632]
    exact ⟨move80632, price30820⟩
  · unfold CheckedAddress
    rw [target80633]
    exact ⟨move80633, price30830⟩
  · unfold CheckedAddress
    rw [target80634]
    exact ⟨move80634, price30824⟩
  · unfold CheckedAddress
    rw [target80635]
    exact ⟨move80635, price30819⟩
  · unfold CheckedAddress
    rw [target80636]
    exact ⟨move80636, price30833⟩
  · unfold CheckedAddress
    rw [target80637]
    exact ⟨move80637, price30825⟩
  · unfold CheckedAddress
    rw [target80638]
    exact ⟨move80638, price30823⟩
  · unfold CheckedAddress
    rw [target80639]
    exact ⟨move80639, price30819⟩

end Levine.RankThreeLowCharts.Chart513
