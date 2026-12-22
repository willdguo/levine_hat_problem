import Levine.RankThreeLowCharts.Chart1044SharedShards.Input
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1044
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107451 : moveTest 107451 = true := by kernel_check_true
private theorem target107451 : target (flat 107451) = 45381 := of_decide_eq_true (by kernel_check_true)

private theorem move107452 : moveTest 107452 = true := by kernel_check_true
private theorem target107452 : target (flat 107452) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107453 : moveTest 107453 = true := by kernel_check_true
private theorem target107453 : target (flat 107453) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107454 : moveTest 107454 = true := by kernel_check_true
private theorem target107454 : target (flat 107454) = 45380 := of_decide_eq_true (by kernel_check_true)

private theorem move107455 : moveTest 107455 = true := by kernel_check_true
private theorem target107455 : target (flat 107455) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107456 : moveTest 107456 = true := by kernel_check_true
private theorem target107456 : target (flat 107456) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107457 : moveTest 107457 = true := by kernel_check_true
private theorem target107457 : target (flat 107457) = 45380 := of_decide_eq_true (by kernel_check_true)

private theorem move107458 : moveTest 107458 = true := by kernel_check_true
private theorem target107458 : target (flat 107458) = 45384 := of_decide_eq_true (by kernel_check_true)


theorem moves25 (a : ℕ) (lo : 107451 ≤ a) (hi : a < 107459) :
    CheckedAddress a := by
  have choice : a = 107451 ∨ a = 107452 ∨ a = 107453 ∨ a = 107454 ∨ a = 107455 ∨ a = 107456 ∨ a = 107457 ∨ a = 107458 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107451]
    exact ⟨move107451, price45381⟩
  · unfold CheckedAddress
    rw [target107452]
    exact ⟨move107452, price45387⟩
  · unfold CheckedAddress
    rw [target107453]
    exact ⟨move107453, price45387⟩
  · unfold CheckedAddress
    rw [target107454]
    exact ⟨move107454, price45380⟩
  · unfold CheckedAddress
    rw [target107455]
    exact ⟨move107455, price45384⟩
  · unfold CheckedAddress
    rw [target107456]
    exact ⟨move107456, price45384⟩
  · unfold CheckedAddress
    rw [target107457]
    exact ⟨move107457, price45380⟩
  · unfold CheckedAddress
    rw [target107458]
    exact ⟨move107458, price45384⟩

end Levine.RankThreeLowCharts.Chart1044
