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

private theorem move45641 : moveTest 45641 = true := by kernel_check_true
private theorem target45641 : target (flat 45641) = 16621 := of_decide_eq_true (by kernel_check_true)

private theorem move45642 : moveTest 45642 = true := by kernel_check_true
private theorem target45642 : target (flat 45642) = 16622 := of_decide_eq_true (by kernel_check_true)

private theorem move45643 : moveTest 45643 = true := by kernel_check_true
private theorem target45643 : target (flat 45643) = 16639 := of_decide_eq_true (by kernel_check_true)

private theorem move45644 : moveTest 45644 = true := by kernel_check_true
private theorem target45644 : target (flat 45644) = 16639 := of_decide_eq_true (by kernel_check_true)

private theorem move45645 : moveTest 45645 = true := by kernel_check_true
private theorem target45645 : target (flat 45645) = 16640 := of_decide_eq_true (by kernel_check_true)

private theorem move45646 : moveTest 45646 = true := by kernel_check_true
private theorem target45646 : target (flat 45646) = 16640 := of_decide_eq_true (by kernel_check_true)

private theorem move45647 : moveTest 45647 = true := by kernel_check_true
private theorem target45647 : target (flat 45647) = 16631 := of_decide_eq_true (by kernel_check_true)

private theorem move45648 : moveTest 45648 = true := by kernel_check_true
private theorem target45648 : target (flat 45648) = 16629 := of_decide_eq_true (by kernel_check_true)

theorem moves31 (a : ℕ) (lo : 45641 ≤ a) (hi : a < 45649) :
    CheckedAddress a := by
  have choice : a = 45641 ∨ a = 45642 ∨ a = 45643 ∨ a = 45644 ∨ a = 45645 ∨ a = 45646 ∨ a = 45647 ∨ a = 45648 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45641]
    exact ⟨move45641, price16621⟩
  · unfold CheckedAddress
    rw [target45642]
    exact ⟨move45642, price16622⟩
  · unfold CheckedAddress
    rw [target45643]
    exact ⟨move45643, price16639⟩
  · unfold CheckedAddress
    rw [target45644]
    exact ⟨move45644, price16639⟩
  · unfold CheckedAddress
    rw [target45645]
    exact ⟨move45645, price16640⟩
  · unfold CheckedAddress
    rw [target45646]
    exact ⟨move45646, price16640⟩
  · unfold CheckedAddress
    rw [target45647]
    exact ⟨move45647, price16631⟩
  · unfold CheckedAddress
    rw [target45648]
    exact ⟨move45648, price16629⟩

end Levine.RankThreeLowCharts.Chart219
