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

private theorem move107419 : moveTest 107419 = true := by kernel_check_true
private theorem target107419 : target (flat 107419) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107420 : moveTest 107420 = true := by kernel_check_true
private theorem target107420 : target (flat 107420) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107421 : moveTest 107421 = true := by kernel_check_true
private theorem target107421 : target (flat 107421) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107422 : moveTest 107422 = true := by kernel_check_true
private theorem target107422 : target (flat 107422) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107423 : moveTest 107423 = true := by kernel_check_true
private theorem target107423 : target (flat 107423) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107424 : moveTest 107424 = true := by kernel_check_true
private theorem target107424 : target (flat 107424) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107425 : moveTest 107425 = true := by kernel_check_true
private theorem target107425 : target (flat 107425) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107426 : moveTest 107426 = true := by kernel_check_true
private theorem target107426 : target (flat 107426) = 45383 := of_decide_eq_true (by kernel_check_true)


theorem moves21 (a : ℕ) (lo : 107419 ≤ a) (hi : a < 107427) :
    CheckedAddress a := by
  have choice : a = 107419 ∨ a = 107420 ∨ a = 107421 ∨ a = 107422 ∨ a = 107423 ∨ a = 107424 ∨ a = 107425 ∨ a = 107426 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107419]
    exact ⟨move107419, price45382⟩
  · unfold CheckedAddress
    rw [target107420]
    exact ⟨move107420, price45385⟩
  · unfold CheckedAddress
    rw [target107421]
    exact ⟨move107421, price45386⟩
  · unfold CheckedAddress
    rw [target107422]
    exact ⟨move107422, price45383⟩
  · unfold CheckedAddress
    rw [target107423]
    exact ⟨move107423, price45382⟩
  · unfold CheckedAddress
    rw [target107424]
    exact ⟨move107424, price45385⟩
  · unfold CheckedAddress
    rw [target107425]
    exact ⟨move107425, price45386⟩
  · unfold CheckedAddress
    rw [target107426]
    exact ⟨move107426, price45383⟩

end Levine.RankThreeLowCharts.Chart1044
