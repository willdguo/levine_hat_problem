import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45681 : moveTest 45681 = true := by kernel_check_true
private theorem target45681 : target (flat 45681) = 16637 := of_decide_eq_true (by kernel_check_true)

private theorem move45682 : moveTest 45682 = true := by kernel_check_true
private theorem target45682 : target (flat 45682) = 16637 := of_decide_eq_true (by kernel_check_true)

private theorem move45683 : moveTest 45683 = true := by kernel_check_true
private theorem target45683 : target (flat 45683) = 16638 := of_decide_eq_true (by kernel_check_true)

private theorem move45684 : moveTest 45684 = true := by kernel_check_true
private theorem target45684 : target (flat 45684) = 16638 := of_decide_eq_true (by kernel_check_true)

private theorem move45685 : moveTest 45685 = true := by kernel_check_true
private theorem target45685 : target (flat 45685) = 16632 := of_decide_eq_true (by kernel_check_true)

private theorem move45686 : moveTest 45686 = true := by kernel_check_true
private theorem target45686 : target (flat 45686) = 16630 := of_decide_eq_true (by kernel_check_true)

private theorem move45687 : moveTest 45687 = true := by kernel_check_true
private theorem target45687 : target (flat 45687) = 16622 := of_decide_eq_true (by kernel_check_true)

private theorem move45688 : moveTest 45688 = true := by kernel_check_true
private theorem target45688 : target (flat 45688) = 16621 := of_decide_eq_true (by kernel_check_true)

theorem moves36 (a : ℕ) (lo : 45681 ≤ a) (hi : a < 45689) :
    CheckedAddress a := by
  have choice : a = 45681 ∨ a = 45682 ∨ a = 45683 ∨ a = 45684 ∨ a = 45685 ∨ a = 45686 ∨ a = 45687 ∨ a = 45688 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45681]
    exact ⟨move45681, price16637⟩
  · unfold CheckedAddress
    rw [target45682]
    exact ⟨move45682, price16637⟩
  · unfold CheckedAddress
    rw [target45683]
    exact ⟨move45683, price16638⟩
  · unfold CheckedAddress
    rw [target45684]
    exact ⟨move45684, price16638⟩
  · unfold CheckedAddress
    rw [target45685]
    exact ⟨move45685, price16632⟩
  · unfold CheckedAddress
    rw [target45686]
    exact ⟨move45686, price16630⟩
  · unfold CheckedAddress
    rw [target45687]
    exact ⟨move45687, price16622⟩
  · unfold CheckedAddress
    rw [target45688]
    exact ⟨move45688, price16621⟩

end Levine.RankThreeLowCharts.Chart219
