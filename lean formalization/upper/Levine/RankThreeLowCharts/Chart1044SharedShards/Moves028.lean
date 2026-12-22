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

private theorem move107475 : moveTest 107475 = true := by kernel_check_true
private theorem target107475 : target (flat 107475) = 45381 := of_decide_eq_true (by kernel_check_true)

private theorem move107476 : moveTest 107476 = true := by kernel_check_true
private theorem target107476 : target (flat 107476) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107477 : moveTest 107477 = true := by kernel_check_true
private theorem target107477 : target (flat 107477) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107478 : moveTest 107478 = true := by kernel_check_true
private theorem target107478 : target (flat 107478) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107479 : moveTest 107479 = true := by kernel_check_true
private theorem target107479 : target (flat 107479) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107480 : moveTest 107480 = true := by kernel_check_true
private theorem target107480 : target (flat 107480) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107481 : moveTest 107481 = true := by kernel_check_true
private theorem target107481 : target (flat 107481) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107482 : moveTest 107482 = true := by kernel_check_true
private theorem target107482 : target (flat 107482) = 45382 := of_decide_eq_true (by kernel_check_true)


theorem moves28 (a : ℕ) (lo : 107475 ≤ a) (hi : a < 107483) :
    CheckedAddress a := by
  have choice : a = 107475 ∨ a = 107476 ∨ a = 107477 ∨ a = 107478 ∨ a = 107479 ∨ a = 107480 ∨ a = 107481 ∨ a = 107482 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107475]
    exact ⟨move107475, price45381⟩
  · unfold CheckedAddress
    rw [target107476]
    exact ⟨move107476, price45387⟩
  · unfold CheckedAddress
    rw [target107477]
    exact ⟨move107477, price45387⟩
  · unfold CheckedAddress
    rw [target107478]
    exact ⟨move107478, price45382⟩
  · unfold CheckedAddress
    rw [target107479]
    exact ⟨move107479, price45383⟩
  · unfold CheckedAddress
    rw [target107480]
    exact ⟨move107480, price45386⟩
  · unfold CheckedAddress
    rw [target107481]
    exact ⟨move107481, price45385⟩
  · unfold CheckedAddress
    rw [target107482]
    exact ⟨move107482, price45382⟩

end Levine.RankThreeLowCharts.Chart1044
