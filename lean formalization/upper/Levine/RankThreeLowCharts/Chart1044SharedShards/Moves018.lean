import Levine.RankThreeLowCharts.Chart1044SharedShards.Input
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1044
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107395 : moveTest 107395 = true := by kernel_check_true
private theorem target107395 : target (flat 107395) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107396 : moveTest 107396 = true := by kernel_check_true
private theorem target107396 : target (flat 107396) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107397 : moveTest 107397 = true := by kernel_check_true
private theorem target107397 : target (flat 107397) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107398 : moveTest 107398 = true := by kernel_check_true
private theorem target107398 : target (flat 107398) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107399 : moveTest 107399 = true := by kernel_check_true
private theorem target107399 : target (flat 107399) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107400 : moveTest 107400 = true := by kernel_check_true
private theorem target107400 : target (flat 107400) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107401 : moveTest 107401 = true := by kernel_check_true
private theorem target107401 : target (flat 107401) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107402 : moveTest 107402 = true := by kernel_check_true
private theorem target107402 : target (flat 107402) = 45386 := of_decide_eq_true (by kernel_check_true)


theorem moves18 (a : ℕ) (lo : 107395 ≤ a) (hi : a < 107403) :
    CheckedAddress a := by
  have choice : a = 107395 ∨ a = 107396 ∨ a = 107397 ∨ a = 107398 ∨ a = 107399 ∨ a = 107400 ∨ a = 107401 ∨ a = 107402 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107395]
    exact ⟨move107395, price45385⟩
  · unfold CheckedAddress
    rw [target107396]
    exact ⟨move107396, price45383⟩
  · unfold CheckedAddress
    rw [target107397]
    exact ⟨move107397, price45382⟩
  · unfold CheckedAddress
    rw [target107398]
    exact ⟨move107398, price45386⟩
  · unfold CheckedAddress
    rw [target107399]
    exact ⟨move107399, price45385⟩
  · unfold CheckedAddress
    rw [target107400]
    exact ⟨move107400, price45383⟩
  · unfold CheckedAddress
    rw [target107401]
    exact ⟨move107401, price45382⟩
  · unfold CheckedAddress
    rw [target107402]
    exact ⟨move107402, price45386⟩

end Levine.RankThreeLowCharts.Chart1044
