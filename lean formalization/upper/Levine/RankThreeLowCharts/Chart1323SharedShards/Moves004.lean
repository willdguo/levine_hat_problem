import Levine.RankThreeLowCharts.Chart1323SharedShards.Input
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart1323
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move113418 : moveTest 113418 = true := by kernel_check_true
private theorem target113418 : target (flat 113418) = 49211 := of_decide_eq_true (by kernel_check_true)

private theorem move113419 : moveTest 113419 = true := by kernel_check_true
private theorem target113419 : target (flat 113419) = 49208 := of_decide_eq_true (by kernel_check_true)

private theorem move113420 : moveTest 113420 = true := by kernel_check_true
private theorem target113420 : target (flat 113420) = 49191 := of_decide_eq_true (by kernel_check_true)

private theorem move113421 : moveTest 113421 = true := by kernel_check_true
private theorem target113421 : target (flat 113421) = 49216 := of_decide_eq_true (by kernel_check_true)

private theorem move113422 : moveTest 113422 = true := by kernel_check_true
private theorem target113422 : target (flat 113422) = 49201 := of_decide_eq_true (by kernel_check_true)

private theorem move113423 : moveTest 113423 = true := by kernel_check_true
private theorem target113423 : target (flat 113423) = 49191 := of_decide_eq_true (by kernel_check_true)

private theorem move113424 : moveTest 113424 = true := by kernel_check_true
private theorem target113424 : target (flat 113424) = 49193 := of_decide_eq_true (by kernel_check_true)

private theorem move113425 : moveTest 113425 = true := by kernel_check_true
private theorem target113425 : target (flat 113425) = 49207 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 113418 ≤ a) (hi : a < 113426) :
    CheckedAddress a := by
  have choice : a = 113418 ∨ a = 113419 ∨ a = 113420 ∨ a = 113421 ∨ a = 113422 ∨ a = 113423 ∨ a = 113424 ∨ a = 113425 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target113418]
    exact ⟨move113418, price49211⟩
  · unfold CheckedAddress
    rw [target113419]
    exact ⟨move113419, price49208⟩
  · unfold CheckedAddress
    rw [target113420]
    exact ⟨move113420, price49191⟩
  · unfold CheckedAddress
    rw [target113421]
    exact ⟨move113421, price49216⟩
  · unfold CheckedAddress
    rw [target113422]
    exact ⟨move113422, price49201⟩
  · unfold CheckedAddress
    rw [target113423]
    exact ⟨move113423, price49191⟩
  · unfold CheckedAddress
    rw [target113424]
    exact ⟨move113424, price49193⟩
  · unfold CheckedAddress
    rw [target113425]
    exact ⟨move113425, price49207⟩

end Levine.RankThreeLowCharts.Chart1323
