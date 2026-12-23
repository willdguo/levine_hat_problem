import Levine.RankThreeLowCharts.Chart239SharedShards.Input
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart239
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48408 : moveTest 48408 = true := by kernel_check_true
private theorem target48408 : target (flat 48408) = 16962 := of_decide_eq_true (by kernel_check_true)

private theorem move48409 : moveTest 48409 = true := by kernel_check_true
private theorem target48409 : target (flat 48409) = 16962 := of_decide_eq_true (by kernel_check_true)

private theorem move48410 : moveTest 48410 = true := by kernel_check_true
private theorem target48410 : target (flat 48410) = 16974 := of_decide_eq_true (by kernel_check_true)

private theorem move48411 : moveTest 48411 = true := by kernel_check_true
private theorem target48411 : target (flat 48411) = 16994 := of_decide_eq_true (by kernel_check_true)

private theorem move48412 : moveTest 48412 = true := by kernel_check_true
private theorem target48412 : target (flat 48412) = 16972 := of_decide_eq_true (by kernel_check_true)

private theorem move48413 : moveTest 48413 = true := by kernel_check_true
private theorem target48413 : target (flat 48413) = 16954 := of_decide_eq_true (by kernel_check_true)

private theorem move48414 : moveTest 48414 = true := by kernel_check_true
private theorem target48414 : target (flat 48414) = 16993 := of_decide_eq_true (by kernel_check_true)

private theorem move48415 : moveTest 48415 = true := by kernel_check_true
private theorem target48415 : target (flat 48415) = 17008 := of_decide_eq_true (by kernel_check_true)

private theorem move48416 : moveTest 48416 = true := by kernel_check_true
private theorem target48416 : target (flat 48416) = 17010 := of_decide_eq_true (by kernel_check_true)

private theorem move48417 : moveTest 48417 = true := by kernel_check_true
private theorem target48417 : target (flat 48417) = 16951 := of_decide_eq_true (by kernel_check_true)

private theorem move48418 : moveTest 48418 = true := by kernel_check_true
private theorem target48418 : target (flat 48418) = 16988 := of_decide_eq_true (by kernel_check_true)

private theorem move48419 : moveTest 48419 = true := by kernel_check_true
private theorem target48419 : target (flat 48419) = 16965 := of_decide_eq_true (by kernel_check_true)

private theorem move48420 : moveTest 48420 = true := by kernel_check_true
private theorem target48420 : target (flat 48420) = 17002 := of_decide_eq_true (by kernel_check_true)

private theorem move48421 : moveTest 48421 = true := by kernel_check_true
private theorem target48421 : target (flat 48421) = 17009 := of_decide_eq_true (by kernel_check_true)

private theorem move48422 : moveTest 48422 = true := by kernel_check_true
private theorem target48422 : target (flat 48422) = 16971 := of_decide_eq_true (by kernel_check_true)

private theorem move48423 : moveTest 48423 = true := by kernel_check_true
private theorem target48423 : target (flat 48423) = 16945 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 48408 ≤ a) (hi : a < 48424) :
    CheckedAddress a := by
  have choice : a = 48408 ∨ a = 48409 ∨ a = 48410 ∨ a = 48411 ∨ a = 48412 ∨ a = 48413 ∨ a = 48414 ∨ a = 48415 ∨ a = 48416 ∨ a = 48417 ∨ a = 48418 ∨ a = 48419 ∨ a = 48420 ∨ a = 48421 ∨ a = 48422 ∨ a = 48423 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48408]
    exact ⟨move48408, price16962⟩
  · unfold CheckedAddress
    rw [target48409]
    exact ⟨move48409, price16962⟩
  · unfold CheckedAddress
    rw [target48410]
    exact ⟨move48410, price16974⟩
  · unfold CheckedAddress
    rw [target48411]
    exact ⟨move48411, price16994⟩
  · unfold CheckedAddress
    rw [target48412]
    exact ⟨move48412, price16972⟩
  · unfold CheckedAddress
    rw [target48413]
    exact ⟨move48413, price16954⟩
  · unfold CheckedAddress
    rw [target48414]
    exact ⟨move48414, price16993⟩
  · unfold CheckedAddress
    rw [target48415]
    exact ⟨move48415, price17008⟩
  · unfold CheckedAddress
    rw [target48416]
    exact ⟨move48416, price17010⟩
  · unfold CheckedAddress
    rw [target48417]
    exact ⟨move48417, price16951⟩
  · unfold CheckedAddress
    rw [target48418]
    exact ⟨move48418, price16988⟩
  · unfold CheckedAddress
    rw [target48419]
    exact ⟨move48419, price16965⟩
  · unfold CheckedAddress
    rw [target48420]
    exact ⟨move48420, price17002⟩
  · unfold CheckedAddress
    rw [target48421]
    exact ⟨move48421, price17009⟩
  · unfold CheckedAddress
    rw [target48422]
    exact ⟨move48422, price16971⟩
  · unfold CheckedAddress
    rw [target48423]
    exact ⟨move48423, price16945⟩

end Levine.RankThreeLowCharts.Chart239
