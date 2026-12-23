import Levine.RankThreeLowCharts.Chart1500SharedShards.Input
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart1500
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115545 : moveTest 115545 = true := by kernel_check_true
private theorem target115545 : target (flat 115545) = 50422 := of_decide_eq_true (by kernel_check_true)

private theorem move115546 : moveTest 115546 = true := by kernel_check_true
private theorem target115546 : target (flat 115546) = 50422 := of_decide_eq_true (by kernel_check_true)

private theorem move115547 : moveTest 115547 = true := by kernel_check_true
private theorem target115547 : target (flat 115547) = 50421 := of_decide_eq_true (by kernel_check_true)

private theorem move115548 : moveTest 115548 = true := by kernel_check_true
private theorem target115548 : target (flat 115548) = 50421 := of_decide_eq_true (by kernel_check_true)

private theorem move115549 : moveTest 115549 = true := by kernel_check_true
private theorem target115549 : target (flat 115549) = 50398 := of_decide_eq_true (by kernel_check_true)

private theorem move115550 : moveTest 115550 = true := by kernel_check_true
private theorem target115550 : target (flat 115550) = 50419 := of_decide_eq_true (by kernel_check_true)

private theorem move115551 : moveTest 115551 = true := by kernel_check_true
private theorem target115551 : target (flat 115551) = 50419 := of_decide_eq_true (by kernel_check_true)

private theorem move115552 : moveTest 115552 = true := by kernel_check_true
private theorem target115552 : target (flat 115552) = 50407 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 115545 ≤ a) (hi : a < 115553) :
    CheckedAddress a := by
  have choice : a = 115545 ∨ a = 115546 ∨ a = 115547 ∨ a = 115548 ∨ a = 115549 ∨ a = 115550 ∨ a = 115551 ∨ a = 115552 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115545]
    exact ⟨move115545, price50422⟩
  · unfold CheckedAddress
    rw [target115546]
    exact ⟨move115546, price50422⟩
  · unfold CheckedAddress
    rw [target115547]
    exact ⟨move115547, price50421⟩
  · unfold CheckedAddress
    rw [target115548]
    exact ⟨move115548, price50421⟩
  · unfold CheckedAddress
    rw [target115549]
    exact ⟨move115549, price50398⟩
  · unfold CheckedAddress
    rw [target115550]
    exact ⟨move115550, price50419⟩
  · unfold CheckedAddress
    rw [target115551]
    exact ⟨move115551, price50419⟩
  · unfold CheckedAddress
    rw [target115552]
    exact ⟨move115552, price50407⟩

end Levine.RankThreeLowCharts.Chart1500
