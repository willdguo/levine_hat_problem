import Levine.RankThreeLowCharts.Chart406SharedShards.Input
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart406
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move67406 : moveTest 67406 = true := by kernel_check_true
private theorem target67406 : target (flat 67406) = 23885 := of_decide_eq_true (by kernel_check_true)

private theorem move67407 : moveTest 67407 = true := by kernel_check_true
private theorem target67407 : target (flat 67407) = 23884 := of_decide_eq_true (by kernel_check_true)

private theorem move67408 : moveTest 67408 = true := by kernel_check_true
private theorem target67408 : target (flat 67408) = 23884 := of_decide_eq_true (by kernel_check_true)

private theorem move67409 : moveTest 67409 = true := by kernel_check_true
private theorem target67409 : target (flat 67409) = 23797 := of_decide_eq_true (by kernel_check_true)

private theorem move67410 : moveTest 67410 = true := by kernel_check_true
private theorem target67410 : target (flat 67410) = 23826 := of_decide_eq_true (by kernel_check_true)

private theorem move67411 : moveTest 67411 = true := by kernel_check_true
private theorem target67411 : target (flat 67411) = 23823 := of_decide_eq_true (by kernel_check_true)

private theorem move67412 : moveTest 67412 = true := by kernel_check_true
private theorem target67412 : target (flat 67412) = 23823 := of_decide_eq_true (by kernel_check_true)

private theorem move67413 : moveTest 67413 = true := by kernel_check_true
private theorem target67413 : target (flat 67413) = 23844 := of_decide_eq_true (by kernel_check_true)

private theorem move67414 : moveTest 67414 = true := by kernel_check_true
private theorem target67414 : target (flat 67414) = 23844 := of_decide_eq_true (by kernel_check_true)

private theorem move67415 : moveTest 67415 = true := by kernel_check_true
private theorem target67415 : target (flat 67415) = 23848 := of_decide_eq_true (by kernel_check_true)

private theorem move67416 : moveTest 67416 = true := by kernel_check_true
private theorem target67416 : target (flat 67416) = 23873 := of_decide_eq_true (by kernel_check_true)

private theorem move67417 : moveTest 67417 = true := by kernel_check_true
private theorem target67417 : target (flat 67417) = 23878 := of_decide_eq_true (by kernel_check_true)

private theorem move67418 : moveTest 67418 = true := by kernel_check_true
private theorem target67418 : target (flat 67418) = 23878 := of_decide_eq_true (by kernel_check_true)

private theorem move67419 : moveTest 67419 = true := by kernel_check_true
private theorem target67419 : target (flat 67419) = 23873 := of_decide_eq_true (by kernel_check_true)

private theorem move67420 : moveTest 67420 = true := by kernel_check_true
private theorem target67420 : target (flat 67420) = 23877 := of_decide_eq_true (by kernel_check_true)

private theorem move67421 : moveTest 67421 = true := by kernel_check_true
private theorem target67421 : target (flat 67421) = 23877 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 67406 ≤ a) (hi : a < 67422) :
    CheckedAddress a := by
  have choice : a = 67406 ∨ a = 67407 ∨ a = 67408 ∨ a = 67409 ∨ a = 67410 ∨ a = 67411 ∨ a = 67412 ∨ a = 67413 ∨ a = 67414 ∨ a = 67415 ∨ a = 67416 ∨ a = 67417 ∨ a = 67418 ∨ a = 67419 ∨ a = 67420 ∨ a = 67421 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target67406]
    exact ⟨move67406, price23885⟩
  · unfold CheckedAddress
    rw [target67407]
    exact ⟨move67407, price23884⟩
  · unfold CheckedAddress
    rw [target67408]
    exact ⟨move67408, price23884⟩
  · unfold CheckedAddress
    rw [target67409]
    exact ⟨move67409, price23797⟩
  · unfold CheckedAddress
    rw [target67410]
    exact ⟨move67410, price23826⟩
  · unfold CheckedAddress
    rw [target67411]
    exact ⟨move67411, price23823⟩
  · unfold CheckedAddress
    rw [target67412]
    exact ⟨move67412, price23823⟩
  · unfold CheckedAddress
    rw [target67413]
    exact ⟨move67413, price23844⟩
  · unfold CheckedAddress
    rw [target67414]
    exact ⟨move67414, price23844⟩
  · unfold CheckedAddress
    rw [target67415]
    exact ⟨move67415, price23848⟩
  · unfold CheckedAddress
    rw [target67416]
    exact ⟨move67416, price23873⟩
  · unfold CheckedAddress
    rw [target67417]
    exact ⟨move67417, price23878⟩
  · unfold CheckedAddress
    rw [target67418]
    exact ⟨move67418, price23878⟩
  · unfold CheckedAddress
    rw [target67419]
    exact ⟨move67419, price23873⟩
  · unfold CheckedAddress
    rw [target67420]
    exact ⟨move67420, price23877⟩
  · unfold CheckedAddress
    rw [target67421]
    exact ⟨move67421, price23877⟩

end Levine.RankThreeLowCharts.Chart406
