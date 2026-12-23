import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115619 : moveTest 115619 = true := by kernel_check_true
private theorem target115619 : target (flat 115619) = 50470 := of_decide_eq_true (by kernel_check_true)

private theorem move115620 : moveTest 115620 = true := by kernel_check_true
private theorem target115620 : target (flat 115620) = 50470 := of_decide_eq_true (by kernel_check_true)

private theorem move115621 : moveTest 115621 = true := by kernel_check_true
private theorem target115621 : target (flat 115621) = 50478 := of_decide_eq_true (by kernel_check_true)

private theorem move115622 : moveTest 115622 = true := by kernel_check_true
private theorem target115622 : target (flat 115622) = 50478 := of_decide_eq_true (by kernel_check_true)

private theorem move115623 : moveTest 115623 = true := by kernel_check_true
private theorem target115623 : target (flat 115623) = 50445 := of_decide_eq_true (by kernel_check_true)

private theorem move115624 : moveTest 115624 = true := by kernel_check_true
private theorem target115624 : target (flat 115624) = 50470 := of_decide_eq_true (by kernel_check_true)

private theorem move115625 : moveTest 115625 = true := by kernel_check_true
private theorem target115625 : target (flat 115625) = 50470 := of_decide_eq_true (by kernel_check_true)

private theorem move115626 : moveTest 115626 = true := by kernel_check_true
private theorem target115626 : target (flat 115626) = 50470 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 115619 ≤ a) (hi : a < 115627) :
    CheckedAddress a := by
  have choice : a = 115619 ∨ a = 115620 ∨ a = 115621 ∨ a = 115622 ∨ a = 115623 ∨ a = 115624 ∨ a = 115625 ∨ a = 115626 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115619]
    exact ⟨move115619, price50470⟩
  · unfold CheckedAddress
    rw [target115620]
    exact ⟨move115620, price50470⟩
  · unfold CheckedAddress
    rw [target115621]
    exact ⟨move115621, price50478⟩
  · unfold CheckedAddress
    rw [target115622]
    exact ⟨move115622, price50478⟩
  · unfold CheckedAddress
    rw [target115623]
    exact ⟨move115623, price50445⟩
  · unfold CheckedAddress
    rw [target115624]
    exact ⟨move115624, price50470⟩
  · unfold CheckedAddress
    rw [target115625]
    exact ⟨move115625, price50470⟩
  · unfold CheckedAddress
    rw [target115626]
    exact ⟨move115626, price50470⟩

end Levine.RankThreeLowCharts.Chart1514
