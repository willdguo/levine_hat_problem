import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68283 : moveTest 68283 = true := by kernel_check_true
private theorem target68283 : target (flat 68283) = 24106 := of_decide_eq_true (by kernel_check_true)

private theorem move68284 : moveTest 68284 = true := by kernel_check_true
private theorem target68284 : target (flat 68284) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68285 : moveTest 68285 = true := by kernel_check_true
private theorem target68285 : target (flat 68285) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68286 : moveTest 68286 = true := by kernel_check_true
private theorem target68286 : target (flat 68286) = 24086 := of_decide_eq_true (by kernel_check_true)

private theorem move68287 : moveTest 68287 = true := by kernel_check_true
private theorem target68287 : target (flat 68287) = 24092 := of_decide_eq_true (by kernel_check_true)

private theorem move68288 : moveTest 68288 = true := by kernel_check_true
private theorem target68288 : target (flat 68288) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68289 : moveTest 68289 = true := by kernel_check_true
private theorem target68289 : target (flat 68289) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68290 : moveTest 68290 = true := by kernel_check_true
private theorem target68290 : target (flat 68290) = 24084 := of_decide_eq_true (by kernel_check_true)

theorem moves36 (a : ℕ) (lo : 68283 ≤ a) (hi : a < 68291) :
    CheckedAddress a := by
  have choice : a = 68283 ∨ a = 68284 ∨ a = 68285 ∨ a = 68286 ∨ a = 68287 ∨ a = 68288 ∨ a = 68289 ∨ a = 68290 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68283]
    exact ⟨move68283, price24106⟩
  · unfold CheckedAddress
    rw [target68284]
    exact ⟨move68284, price24090⟩
  · unfold CheckedAddress
    rw [target68285]
    exact ⟨move68285, price24090⟩
  · unfold CheckedAddress
    rw [target68286]
    exact ⟨move68286, price24086⟩
  · unfold CheckedAddress
    rw [target68287]
    exact ⟨move68287, price24092⟩
  · unfold CheckedAddress
    rw [target68288]
    exact ⟨move68288, price24107⟩
  · unfold CheckedAddress
    rw [target68289]
    exact ⟨move68289, price24107⟩
  · unfold CheckedAddress
    rw [target68290]
    exact ⟨move68290, price24084⟩

end Levine.RankThreeLowCharts.Chart428
