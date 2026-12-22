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

private theorem move107339 : moveTest 107339 = true := by kernel_check_true
private theorem target107339 : target (flat 107339) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107340 : moveTest 107340 = true := by kernel_check_true
private theorem target107340 : target (flat 107340) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107341 : moveTest 107341 = true := by kernel_check_true
private theorem target107341 : target (flat 107341) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107342 : moveTest 107342 = true := by kernel_check_true
private theorem target107342 : target (flat 107342) = 45381 := of_decide_eq_true (by kernel_check_true)

private theorem move107343 : moveTest 107343 = true := by kernel_check_true
private theorem target107343 : target (flat 107343) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107344 : moveTest 107344 = true := by kernel_check_true
private theorem target107344 : target (flat 107344) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107345 : moveTest 107345 = true := by kernel_check_true
private theorem target107345 : target (flat 107345) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107346 : moveTest 107346 = true := by kernel_check_true
private theorem target107346 : target (flat 107346) = 45386 := of_decide_eq_true (by kernel_check_true)


theorem moves11 (a : ℕ) (lo : 107339 ≤ a) (hi : a < 107347) :
    CheckedAddress a := by
  have choice : a = 107339 ∨ a = 107340 ∨ a = 107341 ∨ a = 107342 ∨ a = 107343 ∨ a = 107344 ∨ a = 107345 ∨ a = 107346 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107339]
    exact ⟨move107339, price45386⟩
  · unfold CheckedAddress
    rw [target107340]
    exact ⟨move107340, price45385⟩
  · unfold CheckedAddress
    rw [target107341]
    exact ⟨move107341, price45383⟩
  · unfold CheckedAddress
    rw [target107342]
    exact ⟨move107342, price45381⟩
  · unfold CheckedAddress
    rw [target107343]
    exact ⟨move107343, price45387⟩
  · unfold CheckedAddress
    rw [target107344]
    exact ⟨move107344, price45387⟩
  · unfold CheckedAddress
    rw [target107345]
    exact ⟨move107345, price45382⟩
  · unfold CheckedAddress
    rw [target107346]
    exact ⟨move107346, price45386⟩

end Levine.RankThreeLowCharts.Chart1044
