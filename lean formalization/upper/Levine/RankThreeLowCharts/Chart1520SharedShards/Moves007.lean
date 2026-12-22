import Levine.RankThreeLowCharts.Chart1520SharedShards.Input
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1520
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115919 : moveTest 115919 = true := by kernel_check_true
private theorem target115919 : target (flat 115919) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115920 : moveTest 115920 = true := by kernel_check_true
private theorem target115920 : target (flat 115920) = 50486 := of_decide_eq_true (by kernel_check_true)

private theorem move115921 : moveTest 115921 = true := by kernel_check_true
private theorem target115921 : target (flat 115921) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115922 : moveTest 115922 = true := by kernel_check_true
private theorem target115922 : target (flat 115922) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115923 : moveTest 115923 = true := by kernel_check_true
private theorem target115923 : target (flat 115923) = 50486 := of_decide_eq_true (by kernel_check_true)

private theorem move115924 : moveTest 115924 = true := by kernel_check_true
private theorem target115924 : target (flat 115924) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115925 : moveTest 115925 = true := by kernel_check_true
private theorem target115925 : target (flat 115925) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115926 : moveTest 115926 = true := by kernel_check_true
private theorem target115926 : target (flat 115926) = 50484 := of_decide_eq_true (by kernel_check_true)


theorem moves7 (a : ℕ) (lo : 115919 ≤ a) (hi : a < 115927) :
    CheckedAddress a := by
  have choice : a = 115919 ∨ a = 115920 ∨ a = 115921 ∨ a = 115922 ∨ a = 115923 ∨ a = 115924 ∨ a = 115925 ∨ a = 115926 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115919]
    exact ⟨move115919, price50488⟩
  · unfold CheckedAddress
    rw [target115920]
    exact ⟨move115920, price50486⟩
  · unfold CheckedAddress
    rw [target115921]
    exact ⟨move115921, price50488⟩
  · unfold CheckedAddress
    rw [target115922]
    exact ⟨move115922, price50488⟩
  · unfold CheckedAddress
    rw [target115923]
    exact ⟨move115923, price50486⟩
  · unfold CheckedAddress
    rw [target115924]
    exact ⟨move115924, price50488⟩
  · unfold CheckedAddress
    rw [target115925]
    exact ⟨move115925, price50488⟩
  · unfold CheckedAddress
    rw [target115926]
    exact ⟨move115926, price50484⟩

end Levine.RankThreeLowCharts.Chart1520
