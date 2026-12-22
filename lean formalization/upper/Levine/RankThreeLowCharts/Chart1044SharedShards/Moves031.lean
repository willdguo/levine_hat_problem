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

private theorem move107499 : moveTest 107499 = true := by kernel_check_true
private theorem target107499 : target (flat 107499) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107500 : moveTest 107500 = true := by kernel_check_true
private theorem target107500 : target (flat 107500) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107501 : moveTest 107501 = true := by kernel_check_true
private theorem target107501 : target (flat 107501) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107502 : moveTest 107502 = true := by kernel_check_true
private theorem target107502 : target (flat 107502) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107503 : moveTest 107503 = true := by kernel_check_true
private theorem target107503 : target (flat 107503) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107504 : moveTest 107504 = true := by kernel_check_true
private theorem target107504 : target (flat 107504) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107505 : moveTest 107505 = true := by kernel_check_true
private theorem target107505 : target (flat 107505) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107506 : moveTest 107506 = true := by kernel_check_true
private theorem target107506 : target (flat 107506) = 45382 := of_decide_eq_true (by kernel_check_true)


theorem moves31 (a : ℕ) (lo : 107499 ≤ a) (hi : a < 107507) :
    CheckedAddress a := by
  have choice : a = 107499 ∨ a = 107500 ∨ a = 107501 ∨ a = 107502 ∨ a = 107503 ∨ a = 107504 ∨ a = 107505 ∨ a = 107506 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107499]
    exact ⟨move107499, price45383⟩
  · unfold CheckedAddress
    rw [target107500]
    exact ⟨move107500, price45385⟩
  · unfold CheckedAddress
    rw [target107501]
    exact ⟨move107501, price45386⟩
  · unfold CheckedAddress
    rw [target107502]
    exact ⟨move107502, price45382⟩
  · unfold CheckedAddress
    rw [target107503]
    exact ⟨move107503, price45383⟩
  · unfold CheckedAddress
    rw [target107504]
    exact ⟨move107504, price45385⟩
  · unfold CheckedAddress
    rw [target107505]
    exact ⟨move107505, price45386⟩
  · unfold CheckedAddress
    rw [target107506]
    exact ⟨move107506, price45382⟩

end Levine.RankThreeLowCharts.Chart1044
