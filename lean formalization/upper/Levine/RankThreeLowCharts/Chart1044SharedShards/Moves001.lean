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

private theorem move107259 : moveTest 107259 = true := by kernel_check_true
private theorem target107259 : target (flat 107259) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107260 : moveTest 107260 = true := by kernel_check_true
private theorem target107260 : target (flat 107260) = 45380 := of_decide_eq_true (by kernel_check_true)

private theorem move107261 : moveTest 107261 = true := by kernel_check_true
private theorem target107261 : target (flat 107261) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107262 : moveTest 107262 = true := by kernel_check_true
private theorem target107262 : target (flat 107262) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107263 : moveTest 107263 = true := by kernel_check_true
private theorem target107263 : target (flat 107263) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107264 : moveTest 107264 = true := by kernel_check_true
private theorem target107264 : target (flat 107264) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107265 : moveTest 107265 = true := by kernel_check_true
private theorem target107265 : target (flat 107265) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107266 : moveTest 107266 = true := by kernel_check_true
private theorem target107266 : target (flat 107266) = 45386 := of_decide_eq_true (by kernel_check_true)


theorem moves1 (a : ℕ) (lo : 107259 ≤ a) (hi : a < 107267) :
    CheckedAddress a := by
  have choice : a = 107259 ∨ a = 107260 ∨ a = 107261 ∨ a = 107262 ∨ a = 107263 ∨ a = 107264 ∨ a = 107265 ∨ a = 107266 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107259]
    exact ⟨move107259, price45384⟩
  · unfold CheckedAddress
    rw [target107260]
    exact ⟨move107260, price45380⟩
  · unfold CheckedAddress
    rw [target107261]
    exact ⟨move107261, price45384⟩
  · unfold CheckedAddress
    rw [target107262]
    exact ⟨move107262, price45384⟩
  · unfold CheckedAddress
    rw [target107263]
    exact ⟨move107263, price45382⟩
  · unfold CheckedAddress
    rw [target107264]
    exact ⟨move107264, price45385⟩
  · unfold CheckedAddress
    rw [target107265]
    exact ⟨move107265, price45383⟩
  · unfold CheckedAddress
    rw [target107266]
    exact ⟨move107266, price45386⟩

end Levine.RankThreeLowCharts.Chart1044
