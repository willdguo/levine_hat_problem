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

private theorem move115975 : moveTest 115975 = true := by kernel_check_true
private theorem target115975 : target (flat 115975) = 50486 := of_decide_eq_true (by kernel_check_true)

private theorem move115976 : moveTest 115976 = true := by kernel_check_true
private theorem target115976 : target (flat 115976) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115977 : moveTest 115977 = true := by kernel_check_true
private theorem target115977 : target (flat 115977) = 50484 := of_decide_eq_true (by kernel_check_true)

private theorem move115978 : moveTest 115978 = true := by kernel_check_true
private theorem target115978 : target (flat 115978) = 50484 := of_decide_eq_true (by kernel_check_true)

private theorem move115979 : moveTest 115979 = true := by kernel_check_true
private theorem target115979 : target (flat 115979) = 50484 := of_decide_eq_true (by kernel_check_true)

private theorem move115980 : moveTest 115980 = true := by kernel_check_true
private theorem target115980 : target (flat 115980) = 50486 := of_decide_eq_true (by kernel_check_true)

private theorem move115981 : moveTest 115981 = true := by kernel_check_true
private theorem target115981 : target (flat 115981) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115982 : moveTest 115982 = true := by kernel_check_true
private theorem target115982 : target (flat 115982) = 50488 := of_decide_eq_true (by kernel_check_true)


theorem moves14 (a : ℕ) (lo : 115975 ≤ a) (hi : a < 115983) :
    CheckedAddress a := by
  have choice : a = 115975 ∨ a = 115976 ∨ a = 115977 ∨ a = 115978 ∨ a = 115979 ∨ a = 115980 ∨ a = 115981 ∨ a = 115982 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115975]
    exact ⟨move115975, price50486⟩
  · unfold CheckedAddress
    rw [target115976]
    exact ⟨move115976, price50488⟩
  · unfold CheckedAddress
    rw [target115977]
    exact ⟨move115977, price50484⟩
  · unfold CheckedAddress
    rw [target115978]
    exact ⟨move115978, price50484⟩
  · unfold CheckedAddress
    rw [target115979]
    exact ⟨move115979, price50484⟩
  · unfold CheckedAddress
    rw [target115980]
    exact ⟨move115980, price50486⟩
  · unfold CheckedAddress
    rw [target115981]
    exact ⟨move115981, price50488⟩
  · unfold CheckedAddress
    rw [target115982]
    exact ⟨move115982, price50488⟩

end Levine.RankThreeLowCharts.Chart1520
