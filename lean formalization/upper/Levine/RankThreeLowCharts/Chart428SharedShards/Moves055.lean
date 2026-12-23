import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68435 : moveTest 68435 = true := by kernel_check_true
private theorem target68435 : target (flat 68435) = 24088 := of_decide_eq_true (by kernel_check_true)

private theorem move68436 : moveTest 68436 = true := by kernel_check_true
private theorem target68436 : target (flat 68436) = 24083 := of_decide_eq_true (by kernel_check_true)

private theorem move68437 : moveTest 68437 = true := by kernel_check_true
private theorem target68437 : target (flat 68437) = 24085 := of_decide_eq_true (by kernel_check_true)

private theorem move68438 : moveTest 68438 = true := by kernel_check_true
private theorem target68438 : target (flat 68438) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68439 : moveTest 68439 = true := by kernel_check_true
private theorem target68439 : target (flat 68439) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68440 : moveTest 68440 = true := by kernel_check_true
private theorem target68440 : target (flat 68440) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68441 : moveTest 68441 = true := by kernel_check_true
private theorem target68441 : target (flat 68441) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68442 : moveTest 68442 = true := by kernel_check_true
private theorem target68442 : target (flat 68442) = 24108 := of_decide_eq_true (by kernel_check_true)

theorem moves55 (a : ℕ) (lo : 68435 ≤ a) (hi : a < 68443) :
    CheckedAddress a := by
  have choice : a = 68435 ∨ a = 68436 ∨ a = 68437 ∨ a = 68438 ∨ a = 68439 ∨ a = 68440 ∨ a = 68441 ∨ a = 68442 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68435]
    exact ⟨move68435, price24088⟩
  · unfold CheckedAddress
    rw [target68436]
    exact ⟨move68436, price24083⟩
  · unfold CheckedAddress
    rw [target68437]
    exact ⟨move68437, price24085⟩
  · unfold CheckedAddress
    rw [target68438]
    exact ⟨move68438, price24091⟩
  · unfold CheckedAddress
    rw [target68439]
    exact ⟨move68439, price24091⟩
  · unfold CheckedAddress
    rw [target68440]
    exact ⟨move68440, price24107⟩
  · unfold CheckedAddress
    rw [target68441]
    exact ⟨move68441, price24107⟩
  · unfold CheckedAddress
    rw [target68442]
    exact ⟨move68442, price24108⟩

end Levine.RankThreeLowCharts.Chart428
