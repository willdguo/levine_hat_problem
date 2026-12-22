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

private theorem move107331 : moveTest 107331 = true := by kernel_check_true
private theorem target107331 : target (flat 107331) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107332 : moveTest 107332 = true := by kernel_check_true
private theorem target107332 : target (flat 107332) = 45380 := of_decide_eq_true (by kernel_check_true)

private theorem move107333 : moveTest 107333 = true := by kernel_check_true
private theorem target107333 : target (flat 107333) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107334 : moveTest 107334 = true := by kernel_check_true
private theorem target107334 : target (flat 107334) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107335 : moveTest 107335 = true := by kernel_check_true
private theorem target107335 : target (flat 107335) = 45381 := of_decide_eq_true (by kernel_check_true)

private theorem move107336 : moveTest 107336 = true := by kernel_check_true
private theorem target107336 : target (flat 107336) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107337 : moveTest 107337 = true := by kernel_check_true
private theorem target107337 : target (flat 107337) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107338 : moveTest 107338 = true := by kernel_check_true
private theorem target107338 : target (flat 107338) = 45382 := of_decide_eq_true (by kernel_check_true)


theorem moves10 (a : ℕ) (lo : 107331 ≤ a) (hi : a < 107339) :
    CheckedAddress a := by
  have choice : a = 107331 ∨ a = 107332 ∨ a = 107333 ∨ a = 107334 ∨ a = 107335 ∨ a = 107336 ∨ a = 107337 ∨ a = 107338 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107331]
    exact ⟨move107331, price45384⟩
  · unfold CheckedAddress
    rw [target107332]
    exact ⟨move107332, price45380⟩
  · unfold CheckedAddress
    rw [target107333]
    exact ⟨move107333, price45384⟩
  · unfold CheckedAddress
    rw [target107334]
    exact ⟨move107334, price45384⟩
  · unfold CheckedAddress
    rw [target107335]
    exact ⟨move107335, price45381⟩
  · unfold CheckedAddress
    rw [target107336]
    exact ⟨move107336, price45387⟩
  · unfold CheckedAddress
    rw [target107337]
    exact ⟨move107337, price45387⟩
  · unfold CheckedAddress
    rw [target107338]
    exact ⟨move107338, price45382⟩

end Levine.RankThreeLowCharts.Chart1044
