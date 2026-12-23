import Levine.RankThreeLowCharts.Chart1500SharedShards.Input
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart1500
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115569 : moveTest 115569 = true := by kernel_check_true
private theorem target115569 : target (flat 115569) = 50387 := of_decide_eq_true (by kernel_check_true)

private theorem move115570 : moveTest 115570 = true := by kernel_check_true
private theorem target115570 : target (flat 115570) = 50389 := of_decide_eq_true (by kernel_check_true)

private theorem move115571 : moveTest 115571 = true := by kernel_check_true
private theorem target115571 : target (flat 115571) = 50392 := of_decide_eq_true (by kernel_check_true)

private theorem move115572 : moveTest 115572 = true := by kernel_check_true
private theorem target115572 : target (flat 115572) = 50391 := of_decide_eq_true (by kernel_check_true)

private theorem move115573 : moveTest 115573 = true := by kernel_check_true
private theorem target115573 : target (flat 115573) = 50390 := of_decide_eq_true (by kernel_check_true)

private theorem move115574 : moveTest 115574 = true := by kernel_check_true
private theorem target115574 : target (flat 115574) = 50425 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 115569 ≤ a) (hi : a < 115575) :
    CheckedAddress a := by
  have choice : a = 115569 ∨ a = 115570 ∨ a = 115571 ∨ a = 115572 ∨ a = 115573 ∨ a = 115574 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115569]
    exact ⟨move115569, price50387⟩
  · unfold CheckedAddress
    rw [target115570]
    exact ⟨move115570, price50389⟩
  · unfold CheckedAddress
    rw [target115571]
    exact ⟨move115571, price50392⟩
  · unfold CheckedAddress
    rw [target115572]
    exact ⟨move115572, price50391⟩
  · unfold CheckedAddress
    rw [target115573]
    exact ⟨move115573, price50390⟩
  · unfold CheckedAddress
    rw [target115574]
    exact ⟨move115574, price50425⟩

end Levine.RankThreeLowCharts.Chart1500
