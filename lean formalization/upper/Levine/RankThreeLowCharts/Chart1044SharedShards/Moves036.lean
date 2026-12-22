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

private theorem move107539 : moveTest 107539 = true := by kernel_check_true
private theorem target107539 : target (flat 107539) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107540 : moveTest 107540 = true := by kernel_check_true
private theorem target107540 : target (flat 107540) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107541 : moveTest 107541 = true := by kernel_check_true
private theorem target107541 : target (flat 107541) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107542 : moveTest 107542 = true := by kernel_check_true
private theorem target107542 : target (flat 107542) = 45381 := of_decide_eq_true (by kernel_check_true)

private theorem move107543 : moveTest 107543 = true := by kernel_check_true
private theorem target107543 : target (flat 107543) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107544 : moveTest 107544 = true := by kernel_check_true
private theorem target107544 : target (flat 107544) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107545 : moveTest 107545 = true := by kernel_check_true
private theorem target107545 : target (flat 107545) = 45381 := of_decide_eq_true (by kernel_check_true)

private theorem move107546 : moveTest 107546 = true := by kernel_check_true
private theorem target107546 : target (flat 107546) = 45387 := of_decide_eq_true (by kernel_check_true)


theorem moves36 (a : ℕ) (lo : 107539 ≤ a) (hi : a < 107547) :
    CheckedAddress a := by
  have choice : a = 107539 ∨ a = 107540 ∨ a = 107541 ∨ a = 107542 ∨ a = 107543 ∨ a = 107544 ∨ a = 107545 ∨ a = 107546 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107539]
    exact ⟨move107539, price45383⟩
  · unfold CheckedAddress
    rw [target107540]
    exact ⟨move107540, price45386⟩
  · unfold CheckedAddress
    rw [target107541]
    exact ⟨move107541, price45385⟩
  · unfold CheckedAddress
    rw [target107542]
    exact ⟨move107542, price45381⟩
  · unfold CheckedAddress
    rw [target107543]
    exact ⟨move107543, price45387⟩
  · unfold CheckedAddress
    rw [target107544]
    exact ⟨move107544, price45387⟩
  · unfold CheckedAddress
    rw [target107545]
    exact ⟨move107545, price45381⟩
  · unfold CheckedAddress
    rw [target107546]
    exact ⟨move107546, price45387⟩

end Levine.RankThreeLowCharts.Chart1044
