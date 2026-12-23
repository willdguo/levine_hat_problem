import Levine.RankThreeLowCharts.Chart1349SharedShards.Input
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart1349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move113890 : moveTest 113890 = true := by kernel_check_true
private theorem target113890 : target (flat 113890) = 49501 := of_decide_eq_true (by kernel_check_true)

private theorem move113891 : moveTest 113891 = true := by kernel_check_true
private theorem target113891 : target (flat 113891) = 49539 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 113890 ≤ a) (hi : a < 113892) :
    CheckedAddress a := by
  have choice : a = 113890 ∨ a = 113891 := by omega
  rcases choice with rfl | rfl
  · unfold CheckedAddress
    rw [target113890]
    exact ⟨move113890, price49501⟩
  · unfold CheckedAddress
    rw [target113891]
    exact ⟨move113891, price49539⟩

end Levine.RankThreeLowCharts.Chart1349
