import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68299 : moveTest 68299 = true := by kernel_check_true
private theorem target68299 : target (flat 68299) = 24108 := of_decide_eq_true (by kernel_check_true)

private theorem move68300 : moveTest 68300 = true := by kernel_check_true
private theorem target68300 : target (flat 68300) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68301 : moveTest 68301 = true := by kernel_check_true
private theorem target68301 : target (flat 68301) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68302 : moveTest 68302 = true := by kernel_check_true
private theorem target68302 : target (flat 68302) = 24110 := of_decide_eq_true (by kernel_check_true)

private theorem move68303 : moveTest 68303 = true := by kernel_check_true
private theorem target68303 : target (flat 68303) = 24110 := of_decide_eq_true (by kernel_check_true)

private theorem move68304 : moveTest 68304 = true := by kernel_check_true
private theorem target68304 : target (flat 68304) = 24109 := of_decide_eq_true (by kernel_check_true)

private theorem move68305 : moveTest 68305 = true := by kernel_check_true
private theorem target68305 : target (flat 68305) = 24109 := of_decide_eq_true (by kernel_check_true)

private theorem move68306 : moveTest 68306 = true := by kernel_check_true
private theorem target68306 : target (flat 68306) = 24096 := of_decide_eq_true (by kernel_check_true)

theorem moves38 (a : ℕ) (lo : 68299 ≤ a) (hi : a < 68307) :
    CheckedAddress a := by
  have choice : a = 68299 ∨ a = 68300 ∨ a = 68301 ∨ a = 68302 ∨ a = 68303 ∨ a = 68304 ∨ a = 68305 ∨ a = 68306 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68299]
    exact ⟨move68299, price24108⟩
  · unfold CheckedAddress
    rw [target68300]
    exact ⟨move68300, price24107⟩
  · unfold CheckedAddress
    rw [target68301]
    exact ⟨move68301, price24107⟩
  · unfold CheckedAddress
    rw [target68302]
    exact ⟨move68302, price24110⟩
  · unfold CheckedAddress
    rw [target68303]
    exact ⟨move68303, price24110⟩
  · unfold CheckedAddress
    rw [target68304]
    exact ⟨move68304, price24109⟩
  · unfold CheckedAddress
    rw [target68305]
    exact ⟨move68305, price24109⟩
  · unfold CheckedAddress
    rw [target68306]
    exact ⟨move68306, price24096⟩

end Levine.RankThreeLowCharts.Chart428
