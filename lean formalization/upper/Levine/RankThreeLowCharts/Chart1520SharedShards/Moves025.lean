import Levine.RankThreeLowCharts.Chart1520SharedShards.Input
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices002

namespace Levine.RankThreeLowCharts.Chart1520
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move116063 : moveTest 116063 = true := by kernel_check_true
private theorem target116063 : target (flat 116063) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move116064 : moveTest 116064 = true := by kernel_check_true
private theorem target116064 : target (flat 116064) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move116065 : moveTest 116065 = true := by kernel_check_true
private theorem target116065 : target (flat 116065) = 50485 := of_decide_eq_true (by kernel_check_true)

private theorem move116066 : moveTest 116066 = true := by kernel_check_true
private theorem target116066 : target (flat 116066) = 50485 := of_decide_eq_true (by kernel_check_true)

theorem moves25 (a : ℕ) (lo : 116063 ≤ a) (hi : a < 116067) :
    CheckedAddress a := by
  have choice : a = 116063 ∨ a = 116064 ∨ a = 116065 ∨ a = 116066 := by omega
  rcases choice with rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target116063]
    exact ⟨move116063, price50487⟩
  · unfold CheckedAddress
    rw [target116064]
    exact ⟨move116064, price50487⟩
  · unfold CheckedAddress
    rw [target116065]
    exact ⟨move116065, price50485⟩
  · unfold CheckedAddress
    rw [target116066]
    exact ⟨move116066, price50485⟩

end Levine.RankThreeLowCharts.Chart1520
