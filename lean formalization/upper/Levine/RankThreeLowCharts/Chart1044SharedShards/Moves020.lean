import Levine.RankThreeLowCharts.Chart1044SharedShards.Input
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1044
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107411 : moveTest 107411 = true := by kernel_check_true
private theorem target107411 : target (flat 107411) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107412 : moveTest 107412 = true := by kernel_check_true
private theorem target107412 : target (flat 107412) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107413 : moveTest 107413 = true := by kernel_check_true
private theorem target107413 : target (flat 107413) = 45381 := of_decide_eq_true (by kernel_check_true)

private theorem move107414 : moveTest 107414 = true := by kernel_check_true
private theorem target107414 : target (flat 107414) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107415 : moveTest 107415 = true := by kernel_check_true
private theorem target107415 : target (flat 107415) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107416 : moveTest 107416 = true := by kernel_check_true
private theorem target107416 : target (flat 107416) = 45381 := of_decide_eq_true (by kernel_check_true)

private theorem move107417 : moveTest 107417 = true := by kernel_check_true
private theorem target107417 : target (flat 107417) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107418 : moveTest 107418 = true := by kernel_check_true
private theorem target107418 : target (flat 107418) = 45387 := of_decide_eq_true (by kernel_check_true)


theorem moves20 (a : ℕ) (lo : 107411 ≤ a) (hi : a < 107419) :
    CheckedAddress a := by
  have choice : a = 107411 ∨ a = 107412 ∨ a = 107413 ∨ a = 107414 ∨ a = 107415 ∨ a = 107416 ∨ a = 107417 ∨ a = 107418 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107411]
    exact ⟨move107411, price45385⟩
  · unfold CheckedAddress
    rw [target107412]
    exact ⟨move107412, price45383⟩
  · unfold CheckedAddress
    rw [target107413]
    exact ⟨move107413, price45381⟩
  · unfold CheckedAddress
    rw [target107414]
    exact ⟨move107414, price45387⟩
  · unfold CheckedAddress
    rw [target107415]
    exact ⟨move107415, price45387⟩
  · unfold CheckedAddress
    rw [target107416]
    exact ⟨move107416, price45381⟩
  · unfold CheckedAddress
    rw [target107417]
    exact ⟨move107417, price45387⟩
  · unfold CheckedAddress
    rw [target107418]
    exact ⟨move107418, price45387⟩

end Levine.RankThreeLowCharts.Chart1044
