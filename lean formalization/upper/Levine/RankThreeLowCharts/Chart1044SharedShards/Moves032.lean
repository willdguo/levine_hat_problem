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

private theorem move107507 : moveTest 107507 = true := by kernel_check_true
private theorem target107507 : target (flat 107507) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107508 : moveTest 107508 = true := by kernel_check_true
private theorem target107508 : target (flat 107508) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107509 : moveTest 107509 = true := by kernel_check_true
private theorem target107509 : target (flat 107509) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107510 : moveTest 107510 = true := by kernel_check_true
private theorem target107510 : target (flat 107510) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107511 : moveTest 107511 = true := by kernel_check_true
private theorem target107511 : target (flat 107511) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107512 : moveTest 107512 = true := by kernel_check_true
private theorem target107512 : target (flat 107512) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107513 : moveTest 107513 = true := by kernel_check_true
private theorem target107513 : target (flat 107513) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107514 : moveTest 107514 = true := by kernel_check_true
private theorem target107514 : target (flat 107514) = 45382 := of_decide_eq_true (by kernel_check_true)


theorem moves32 (a : ℕ) (lo : 107507 ≤ a) (hi : a < 107515) :
    CheckedAddress a := by
  have choice : a = 107507 ∨ a = 107508 ∨ a = 107509 ∨ a = 107510 ∨ a = 107511 ∨ a = 107512 ∨ a = 107513 ∨ a = 107514 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107507]
    exact ⟨move107507, price45383⟩
  · unfold CheckedAddress
    rw [target107508]
    exact ⟨move107508, price45385⟩
  · unfold CheckedAddress
    rw [target107509]
    exact ⟨move107509, price45386⟩
  · unfold CheckedAddress
    rw [target107510]
    exact ⟨move107510, price45382⟩
  · unfold CheckedAddress
    rw [target107511]
    exact ⟨move107511, price45383⟩
  · unfold CheckedAddress
    rw [target107512]
    exact ⟨move107512, price45385⟩
  · unfold CheckedAddress
    rw [target107513]
    exact ⟨move107513, price45386⟩
  · unfold CheckedAddress
    rw [target107514]
    exact ⟨move107514, price45382⟩

end Levine.RankThreeLowCharts.Chart1044
