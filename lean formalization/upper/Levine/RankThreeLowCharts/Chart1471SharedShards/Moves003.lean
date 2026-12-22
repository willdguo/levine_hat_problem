import Levine.RankThreeLowCharts.Chart1471SharedShards.Input
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart1471
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114643 : moveTest 114643 = true := by kernel_check_true
private theorem target114643 : target (flat 114643) = 50117 := of_decide_eq_true (by kernel_check_true)

private theorem move114644 : moveTest 114644 = true := by kernel_check_true
private theorem target114644 : target (flat 114644) = 50115 := of_decide_eq_true (by kernel_check_true)

private theorem move114645 : moveTest 114645 = true := by kernel_check_true
private theorem target114645 : target (flat 114645) = 50119 := of_decide_eq_true (by kernel_check_true)

private theorem move114646 : moveTest 114646 = true := by kernel_check_true
private theorem target114646 : target (flat 114646) = 50121 := of_decide_eq_true (by kernel_check_true)

private theorem move114647 : moveTest 114647 = true := by kernel_check_true
private theorem target114647 : target (flat 114647) = 50095 := of_decide_eq_true (by kernel_check_true)

private theorem move114648 : moveTest 114648 = true := by kernel_check_true
private theorem target114648 : target (flat 114648) = 50097 := of_decide_eq_true (by kernel_check_true)

private theorem move114649 : moveTest 114649 = true := by kernel_check_true
private theorem target114649 : target (flat 114649) = 50102 := of_decide_eq_true (by kernel_check_true)

private theorem move114650 : moveTest 114650 = true := by kernel_check_true
private theorem target114650 : target (flat 114650) = 50100 := of_decide_eq_true (by kernel_check_true)


theorem moves3 (a : ℕ) (lo : 114643 ≤ a) (hi : a < 114651) :
    CheckedAddress a := by
  have choice : a = 114643 ∨ a = 114644 ∨ a = 114645 ∨ a = 114646 ∨ a = 114647 ∨ a = 114648 ∨ a = 114649 ∨ a = 114650 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114643]
    exact ⟨move114643, price50117⟩
  · unfold CheckedAddress
    rw [target114644]
    exact ⟨move114644, price50115⟩
  · unfold CheckedAddress
    rw [target114645]
    exact ⟨move114645, price50119⟩
  · unfold CheckedAddress
    rw [target114646]
    exact ⟨move114646, price50121⟩
  · unfold CheckedAddress
    rw [target114647]
    exact ⟨move114647, price50095⟩
  · unfold CheckedAddress
    rw [target114648]
    exact ⟨move114648, price50097⟩
  · unfold CheckedAddress
    rw [target114649]
    exact ⟨move114649, price50102⟩
  · unfold CheckedAddress
    rw [target114650]
    exact ⟨move114650, price50100⟩

end Levine.RankThreeLowCharts.Chart1471
