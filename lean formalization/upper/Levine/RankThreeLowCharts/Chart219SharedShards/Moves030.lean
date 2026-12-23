import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45633 : moveTest 45633 = true := by kernel_check_true
private theorem target45633 : target (flat 45633) = 16622 := of_decide_eq_true (by kernel_check_true)

private theorem move45634 : moveTest 45634 = true := by kernel_check_true
private theorem target45634 : target (flat 45634) = 16639 := of_decide_eq_true (by kernel_check_true)

private theorem move45635 : moveTest 45635 = true := by kernel_check_true
private theorem target45635 : target (flat 45635) = 16639 := of_decide_eq_true (by kernel_check_true)

private theorem move45636 : moveTest 45636 = true := by kernel_check_true
private theorem target45636 : target (flat 45636) = 16640 := of_decide_eq_true (by kernel_check_true)

private theorem move45637 : moveTest 45637 = true := by kernel_check_true
private theorem target45637 : target (flat 45637) = 16640 := of_decide_eq_true (by kernel_check_true)

private theorem move45638 : moveTest 45638 = true := by kernel_check_true
private theorem target45638 : target (flat 45638) = 16630 := of_decide_eq_true (by kernel_check_true)

private theorem move45639 : moveTest 45639 = true := by kernel_check_true
private theorem target45639 : target (flat 45639) = 16632 := of_decide_eq_true (by kernel_check_true)

private theorem move45640 : moveTest 45640 = true := by kernel_check_true
private theorem target45640 : target (flat 45640) = 16631 := of_decide_eq_true (by kernel_check_true)

theorem moves30 (a : ℕ) (lo : 45633 ≤ a) (hi : a < 45641) :
    CheckedAddress a := by
  have choice : a = 45633 ∨ a = 45634 ∨ a = 45635 ∨ a = 45636 ∨ a = 45637 ∨ a = 45638 ∨ a = 45639 ∨ a = 45640 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45633]
    exact ⟨move45633, price16622⟩
  · unfold CheckedAddress
    rw [target45634]
    exact ⟨move45634, price16639⟩
  · unfold CheckedAddress
    rw [target45635]
    exact ⟨move45635, price16639⟩
  · unfold CheckedAddress
    rw [target45636]
    exact ⟨move45636, price16640⟩
  · unfold CheckedAddress
    rw [target45637]
    exact ⟨move45637, price16640⟩
  · unfold CheckedAddress
    rw [target45638]
    exact ⟨move45638, price16630⟩
  · unfold CheckedAddress
    rw [target45639]
    exact ⟨move45639, price16632⟩
  · unfold CheckedAddress
    rw [target45640]
    exact ⟨move45640, price16631⟩

end Levine.RankThreeLowCharts.Chart219
