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

private theorem move107291 : moveTest 107291 = true := by kernel_check_true
private theorem target107291 : target (flat 107291) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107292 : moveTest 107292 = true := by kernel_check_true
private theorem target107292 : target (flat 107292) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107293 : moveTest 107293 = true := by kernel_check_true
private theorem target107293 : target (flat 107293) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107294 : moveTest 107294 = true := by kernel_check_true
private theorem target107294 : target (flat 107294) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107295 : moveTest 107295 = true := by kernel_check_true
private theorem target107295 : target (flat 107295) = 45381 := of_decide_eq_true (by kernel_check_true)

private theorem move107296 : moveTest 107296 = true := by kernel_check_true
private theorem target107296 : target (flat 107296) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107297 : moveTest 107297 = true := by kernel_check_true
private theorem target107297 : target (flat 107297) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107298 : moveTest 107298 = true := by kernel_check_true
private theorem target107298 : target (flat 107298) = 45381 := of_decide_eq_true (by kernel_check_true)


theorem moves5 (a : ℕ) (lo : 107291 ≤ a) (hi : a < 107299) :
    CheckedAddress a := by
  have choice : a = 107291 ∨ a = 107292 ∨ a = 107293 ∨ a = 107294 ∨ a = 107295 ∨ a = 107296 ∨ a = 107297 ∨ a = 107298 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107291]
    exact ⟨move107291, price45382⟩
  · unfold CheckedAddress
    rw [target107292]
    exact ⟨move107292, price45386⟩
  · unfold CheckedAddress
    rw [target107293]
    exact ⟨move107293, price45383⟩
  · unfold CheckedAddress
    rw [target107294]
    exact ⟨move107294, price45385⟩
  · unfold CheckedAddress
    rw [target107295]
    exact ⟨move107295, price45381⟩
  · unfold CheckedAddress
    rw [target107296]
    exact ⟨move107296, price45387⟩
  · unfold CheckedAddress
    rw [target107297]
    exact ⟨move107297, price45387⟩
  · unfold CheckedAddress
    rw [target107298]
    exact ⟨move107298, price45381⟩

end Levine.RankThreeLowCharts.Chart1044
