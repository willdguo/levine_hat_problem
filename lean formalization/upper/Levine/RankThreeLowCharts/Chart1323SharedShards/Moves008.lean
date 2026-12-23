import Levine.RankThreeLowCharts.Chart1323SharedShards.Input
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart1323
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move113450 : moveTest 113450 = true := by kernel_check_true
private theorem target113450 : target (flat 113450) = 49207 := of_decide_eq_true (by kernel_check_true)

private theorem move113451 : moveTest 113451 = true := by kernel_check_true
private theorem target113451 : target (flat 113451) = 49210 := of_decide_eq_true (by kernel_check_true)

private theorem move113452 : moveTest 113452 = true := by kernel_check_true
private theorem target113452 : target (flat 113452) = 49212 := of_decide_eq_true (by kernel_check_true)

private theorem move113453 : moveTest 113453 = true := by kernel_check_true
private theorem target113453 : target (flat 113453) = 49201 := of_decide_eq_true (by kernel_check_true)

private theorem move113454 : moveTest 113454 = true := by kernel_check_true
private theorem target113454 : target (flat 113454) = 49198 := of_decide_eq_true (by kernel_check_true)

private theorem move113455 : moveTest 113455 = true := by kernel_check_true
private theorem target113455 : target (flat 113455) = 49224 := of_decide_eq_true (by kernel_check_true)

private theorem move113456 : moveTest 113456 = true := by kernel_check_true
private theorem target113456 : target (flat 113456) = 49225 := of_decide_eq_true (by kernel_check_true)

private theorem move113457 : moveTest 113457 = true := by kernel_check_true
private theorem target113457 : target (flat 113457) = 49226 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 113450 ≤ a) (hi : a < 113458) :
    CheckedAddress a := by
  have choice : a = 113450 ∨ a = 113451 ∨ a = 113452 ∨ a = 113453 ∨ a = 113454 ∨ a = 113455 ∨ a = 113456 ∨ a = 113457 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target113450]
    exact ⟨move113450, price49207⟩
  · unfold CheckedAddress
    rw [target113451]
    exact ⟨move113451, price49210⟩
  · unfold CheckedAddress
    rw [target113452]
    exact ⟨move113452, price49212⟩
  · unfold CheckedAddress
    rw [target113453]
    exact ⟨move113453, price49201⟩
  · unfold CheckedAddress
    rw [target113454]
    exact ⟨move113454, price49198⟩
  · unfold CheckedAddress
    rw [target113455]
    exact ⟨move113455, price49224⟩
  · unfold CheckedAddress
    rw [target113456]
    exact ⟨move113456, price49225⟩
  · unfold CheckedAddress
    rw [target113457]
    exact ⟨move113457, price49226⟩

end Levine.RankThreeLowCharts.Chart1323
