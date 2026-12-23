import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68419 : moveTest 68419 = true := by kernel_check_true
private theorem target68419 : target (flat 68419) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68420 : moveTest 68420 = true := by kernel_check_true
private theorem target68420 : target (flat 68420) = 24106 := of_decide_eq_true (by kernel_check_true)

private theorem move68421 : moveTest 68421 = true := by kernel_check_true
private theorem target68421 : target (flat 68421) = 24106 := of_decide_eq_true (by kernel_check_true)

private theorem move68422 : moveTest 68422 = true := by kernel_check_true
private theorem target68422 : target (flat 68422) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move68423 : moveTest 68423 = true := by kernel_check_true
private theorem target68423 : target (flat 68423) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move68424 : moveTest 68424 = true := by kernel_check_true
private theorem target68424 : target (flat 68424) = 24089 := of_decide_eq_true (by kernel_check_true)

private theorem move68425 : moveTest 68425 = true := by kernel_check_true
private theorem target68425 : target (flat 68425) = 24084 := of_decide_eq_true (by kernel_check_true)

private theorem move68426 : moveTest 68426 = true := by kernel_check_true
private theorem target68426 : target (flat 68426) = 24108 := of_decide_eq_true (by kernel_check_true)

theorem moves53 (a : ℕ) (lo : 68419 ≤ a) (hi : a < 68427) :
    CheckedAddress a := by
  have choice : a = 68419 ∨ a = 68420 ∨ a = 68421 ∨ a = 68422 ∨ a = 68423 ∨ a = 68424 ∨ a = 68425 ∨ a = 68426 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68419]
    exact ⟨move68419, price24107⟩
  · unfold CheckedAddress
    rw [target68420]
    exact ⟨move68420, price24106⟩
  · unfold CheckedAddress
    rw [target68421]
    exact ⟨move68421, price24106⟩
  · unfold CheckedAddress
    rw [target68422]
    exact ⟨move68422, price24087⟩
  · unfold CheckedAddress
    rw [target68423]
    exact ⟨move68423, price24087⟩
  · unfold CheckedAddress
    rw [target68424]
    exact ⟨move68424, price24089⟩
  · unfold CheckedAddress
    rw [target68425]
    exact ⟨move68425, price24084⟩
  · unfold CheckedAddress
    rw [target68426]
    exact ⟨move68426, price24108⟩

end Levine.RankThreeLowCharts.Chart428
