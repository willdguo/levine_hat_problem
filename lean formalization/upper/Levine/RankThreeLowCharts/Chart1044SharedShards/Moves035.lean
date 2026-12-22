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

private theorem move107531 : moveTest 107531 = true := by kernel_check_true
private theorem target107531 : target (flat 107531) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107532 : moveTest 107532 = true := by kernel_check_true
private theorem target107532 : target (flat 107532) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107533 : moveTest 107533 = true := by kernel_check_true
private theorem target107533 : target (flat 107533) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107534 : moveTest 107534 = true := by kernel_check_true
private theorem target107534 : target (flat 107534) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107535 : moveTest 107535 = true := by kernel_check_true
private theorem target107535 : target (flat 107535) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107536 : moveTest 107536 = true := by kernel_check_true
private theorem target107536 : target (flat 107536) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107537 : moveTest 107537 = true := by kernel_check_true
private theorem target107537 : target (flat 107537) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107538 : moveTest 107538 = true := by kernel_check_true
private theorem target107538 : target (flat 107538) = 45382 := of_decide_eq_true (by kernel_check_true)


theorem moves35 (a : ℕ) (lo : 107531 ≤ a) (hi : a < 107539) :
    CheckedAddress a := by
  have choice : a = 107531 ∨ a = 107532 ∨ a = 107533 ∨ a = 107534 ∨ a = 107535 ∨ a = 107536 ∨ a = 107537 ∨ a = 107538 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107531]
    exact ⟨move107531, price45383⟩
  · unfold CheckedAddress
    rw [target107532]
    exact ⟨move107532, price45386⟩
  · unfold CheckedAddress
    rw [target107533]
    exact ⟨move107533, price45385⟩
  · unfold CheckedAddress
    rw [target107534]
    exact ⟨move107534, price45382⟩
  · unfold CheckedAddress
    rw [target107535]
    exact ⟨move107535, price45383⟩
  · unfold CheckedAddress
    rw [target107536]
    exact ⟨move107536, price45386⟩
  · unfold CheckedAddress
    rw [target107537]
    exact ⟨move107537, price45385⟩
  · unfold CheckedAddress
    rw [target107538]
    exact ⟨move107538, price45382⟩

end Levine.RankThreeLowCharts.Chart1044
