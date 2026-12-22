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

private theorem move107371 : moveTest 107371 = true := by kernel_check_true
private theorem target107371 : target (flat 107371) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107372 : moveTest 107372 = true := by kernel_check_true
private theorem target107372 : target (flat 107372) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107373 : moveTest 107373 = true := by kernel_check_true
private theorem target107373 : target (flat 107373) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107374 : moveTest 107374 = true := by kernel_check_true
private theorem target107374 : target (flat 107374) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107375 : moveTest 107375 = true := by kernel_check_true
private theorem target107375 : target (flat 107375) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107376 : moveTest 107376 = true := by kernel_check_true
private theorem target107376 : target (flat 107376) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107377 : moveTest 107377 = true := by kernel_check_true
private theorem target107377 : target (flat 107377) = 45381 := of_decide_eq_true (by kernel_check_true)

private theorem move107378 : moveTest 107378 = true := by kernel_check_true
private theorem target107378 : target (flat 107378) = 45387 := of_decide_eq_true (by kernel_check_true)


theorem moves15 (a : ℕ) (lo : 107371 ≤ a) (hi : a < 107379) :
    CheckedAddress a := by
  have choice : a = 107371 ∨ a = 107372 ∨ a = 107373 ∨ a = 107374 ∨ a = 107375 ∨ a = 107376 ∨ a = 107377 ∨ a = 107378 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107371]
    exact ⟨move107371, price45386⟩
  · unfold CheckedAddress
    rw [target107372]
    exact ⟨move107372, price45383⟩
  · unfold CheckedAddress
    rw [target107373]
    exact ⟨move107373, price45382⟩
  · unfold CheckedAddress
    rw [target107374]
    exact ⟨move107374, price45385⟩
  · unfold CheckedAddress
    rw [target107375]
    exact ⟨move107375, price45386⟩
  · unfold CheckedAddress
    rw [target107376]
    exact ⟨move107376, price45383⟩
  · unfold CheckedAddress
    rw [target107377]
    exact ⟨move107377, price45381⟩
  · unfold CheckedAddress
    rw [target107378]
    exact ⟨move107378, price45387⟩

end Levine.RankThreeLowCharts.Chart1044
