import Levine.RankThreeLowCharts.Chart481SharedShards.Input
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices025

namespace Levine.RankThreeLowCharts.Chart481
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move77281 : moveTest 77281 = true := by kernel_check_true
private theorem target77281 : target (flat 77281) = 29433 := of_decide_eq_true (by kernel_check_true)

private theorem move77282 : moveTest 77282 = true := by kernel_check_true
private theorem target77282 : target (flat 77282) = 29457 := of_decide_eq_true (by kernel_check_true)

private theorem move77283 : moveTest 77283 = true := by kernel_check_true
private theorem target77283 : target (flat 77283) = 29458 := of_decide_eq_true (by kernel_check_true)

private theorem move77284 : moveTest 77284 = true := by kernel_check_true
private theorem target77284 : target (flat 77284) = 29429 := of_decide_eq_true (by kernel_check_true)

private theorem move77285 : moveTest 77285 = true := by kernel_check_true
private theorem target77285 : target (flat 77285) = 29474 := of_decide_eq_true (by kernel_check_true)

private theorem move77286 : moveTest 77286 = true := by kernel_check_true
private theorem target77286 : target (flat 77286) = 29467 := of_decide_eq_true (by kernel_check_true)

private theorem move77287 : moveTest 77287 = true := by kernel_check_true
private theorem target77287 : target (flat 77287) = 29465 := of_decide_eq_true (by kernel_check_true)

private theorem move77288 : moveTest 77288 = true := by kernel_check_true
private theorem target77288 : target (flat 77288) = 29449 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 77281 ≤ a) (hi : a < 77289) :
    CheckedAddress a := by
  have choice : a = 77281 ∨ a = 77282 ∨ a = 77283 ∨ a = 77284 ∨ a = 77285 ∨ a = 77286 ∨ a = 77287 ∨ a = 77288 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target77281]
    exact ⟨move77281, price29433⟩
  · unfold CheckedAddress
    rw [target77282]
    exact ⟨move77282, price29457⟩
  · unfold CheckedAddress
    rw [target77283]
    exact ⟨move77283, price29458⟩
  · unfold CheckedAddress
    rw [target77284]
    exact ⟨move77284, price29429⟩
  · unfold CheckedAddress
    rw [target77285]
    exact ⟨move77285, price29474⟩
  · unfold CheckedAddress
    rw [target77286]
    exact ⟨move77286, price29467⟩
  · unfold CheckedAddress
    rw [target77287]
    exact ⟨move77287, price29465⟩
  · unfold CheckedAddress
    rw [target77288]
    exact ⟨move77288, price29449⟩

end Levine.RankThreeLowCharts.Chart481
