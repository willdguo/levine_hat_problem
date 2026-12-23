import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices004

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115643 : moveTest 115643 = true := by kernel_check_true
private theorem target115643 : target (flat 115643) = 50451 := of_decide_eq_true (by kernel_check_true)

private theorem move115644 : moveTest 115644 = true := by kernel_check_true
private theorem target115644 : target (flat 115644) = 50451 := of_decide_eq_true (by kernel_check_true)

private theorem move115645 : moveTest 115645 = true := by kernel_check_true
private theorem target115645 : target (flat 115645) = 50446 := of_decide_eq_true (by kernel_check_true)

private theorem move115646 : moveTest 115646 = true := by kernel_check_true
private theorem target115646 : target (flat 115646) = 50451 := of_decide_eq_true (by kernel_check_true)

private theorem move115647 : moveTest 115647 = true := by kernel_check_true
private theorem target115647 : target (flat 115647) = 50450 := of_decide_eq_true (by kernel_check_true)

private theorem move115648 : moveTest 115648 = true := by kernel_check_true
private theorem target115648 : target (flat 115648) = 50452 := of_decide_eq_true (by kernel_check_true)

private theorem move115649 : moveTest 115649 = true := by kernel_check_true
private theorem target115649 : target (flat 115649) = 50449 := of_decide_eq_true (by kernel_check_true)

private theorem move115650 : moveTest 115650 = true := by kernel_check_true
private theorem target115650 : target (flat 115650) = 50451 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 115643 ≤ a) (hi : a < 115651) :
    CheckedAddress a := by
  have choice : a = 115643 ∨ a = 115644 ∨ a = 115645 ∨ a = 115646 ∨ a = 115647 ∨ a = 115648 ∨ a = 115649 ∨ a = 115650 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115643]
    exact ⟨move115643, price50451⟩
  · unfold CheckedAddress
    rw [target115644]
    exact ⟨move115644, price50451⟩
  · unfold CheckedAddress
    rw [target115645]
    exact ⟨move115645, price50446⟩
  · unfold CheckedAddress
    rw [target115646]
    exact ⟨move115646, price50451⟩
  · unfold CheckedAddress
    rw [target115647]
    exact ⟨move115647, price50450⟩
  · unfold CheckedAddress
    rw [target115648]
    exact ⟨move115648, price50452⟩
  · unfold CheckedAddress
    rw [target115649]
    exact ⟨move115649, price50449⟩
  · unfold CheckedAddress
    rw [target115650]
    exact ⟨move115650, price50451⟩

end Levine.RankThreeLowCharts.Chart1514
