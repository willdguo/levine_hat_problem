import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48286 : moveTest 48286 = true := by kernel_check_true
private theorem target48286 : target (flat 48286) = 16909 := of_decide_eq_true (by kernel_check_true)

private theorem move48287 : moveTest 48287 = true := by kernel_check_true
private theorem target48287 : target (flat 48287) = 16905 := of_decide_eq_true (by kernel_check_true)

private theorem move48288 : moveTest 48288 = true := by kernel_check_true
private theorem target48288 : target (flat 48288) = 16924 := of_decide_eq_true (by kernel_check_true)

private theorem move48289 : moveTest 48289 = true := by kernel_check_true
private theorem target48289 : target (flat 48289) = 16929 := of_decide_eq_true (by kernel_check_true)

private theorem move48290 : moveTest 48290 = true := by kernel_check_true
private theorem target48290 : target (flat 48290) = 16916 := of_decide_eq_true (by kernel_check_true)

private theorem move48291 : moveTest 48291 = true := by kernel_check_true
private theorem target48291 : target (flat 48291) = 16906 := of_decide_eq_true (by kernel_check_true)

private theorem move48292 : moveTest 48292 = true := by kernel_check_true
private theorem target48292 : target (flat 48292) = 16925 := of_decide_eq_true (by kernel_check_true)

private theorem move48293 : moveTest 48293 = true := by kernel_check_true
private theorem target48293 : target (flat 48293) = 16925 := of_decide_eq_true (by kernel_check_true)

theorem moves16 (a : ℕ) (lo : 48286 ≤ a) (hi : a < 48294) :
    CheckedAddress a := by
  have choice : a = 48286 ∨ a = 48287 ∨ a = 48288 ∨ a = 48289 ∨ a = 48290 ∨ a = 48291 ∨ a = 48292 ∨ a = 48293 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48286]
    exact ⟨move48286, price16909⟩
  · unfold CheckedAddress
    rw [target48287]
    exact ⟨move48287, price16905⟩
  · unfold CheckedAddress
    rw [target48288]
    exact ⟨move48288, price16924⟩
  · unfold CheckedAddress
    rw [target48289]
    exact ⟨move48289, price16929⟩
  · unfold CheckedAddress
    rw [target48290]
    exact ⟨move48290, price16916⟩
  · unfold CheckedAddress
    rw [target48291]
    exact ⟨move48291, price16906⟩
  · unfold CheckedAddress
    rw [target48292]
    exact ⟨move48292, price16925⟩
  · unfold CheckedAddress
    rw [target48293]
    exact ⟨move48293, price16925⟩

end Levine.RankThreeLowCharts.Chart236
