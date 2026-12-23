import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115747 : moveTest 115747 = true := by kernel_check_true
private theorem target115747 : target (flat 115747) = 50476 := of_decide_eq_true (by kernel_check_true)

private theorem move115748 : moveTest 115748 = true := by kernel_check_true
private theorem target115748 : target (flat 115748) = 50477 := of_decide_eq_true (by kernel_check_true)

private theorem move115749 : moveTest 115749 = true := by kernel_check_true
private theorem target115749 : target (flat 115749) = 50477 := of_decide_eq_true (by kernel_check_true)

private theorem move115750 : moveTest 115750 = true := by kernel_check_true
private theorem target115750 : target (flat 115750) = 50476 := of_decide_eq_true (by kernel_check_true)

private theorem move115751 : moveTest 115751 = true := by kernel_check_true
private theorem target115751 : target (flat 115751) = 50447 := of_decide_eq_true (by kernel_check_true)

private theorem move115752 : moveTest 115752 = true := by kernel_check_true
private theorem target115752 : target (flat 115752) = 50471 := of_decide_eq_true (by kernel_check_true)

private theorem move115753 : moveTest 115753 = true := by kernel_check_true
private theorem target115753 : target (flat 115753) = 50471 := of_decide_eq_true (by kernel_check_true)

private theorem move115754 : moveTest 115754 = true := by kernel_check_true
private theorem target115754 : target (flat 115754) = 50471 := of_decide_eq_true (by kernel_check_true)

theorem moves19 (a : ℕ) (lo : 115747 ≤ a) (hi : a < 115755) :
    CheckedAddress a := by
  have choice : a = 115747 ∨ a = 115748 ∨ a = 115749 ∨ a = 115750 ∨ a = 115751 ∨ a = 115752 ∨ a = 115753 ∨ a = 115754 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115747]
    exact ⟨move115747, price50476⟩
  · unfold CheckedAddress
    rw [target115748]
    exact ⟨move115748, price50477⟩
  · unfold CheckedAddress
    rw [target115749]
    exact ⟨move115749, price50477⟩
  · unfold CheckedAddress
    rw [target115750]
    exact ⟨move115750, price50476⟩
  · unfold CheckedAddress
    rw [target115751]
    exact ⟨move115751, price50447⟩
  · unfold CheckedAddress
    rw [target115752]
    exact ⟨move115752, price50471⟩
  · unfold CheckedAddress
    rw [target115753]
    exact ⟨move115753, price50471⟩
  · unfold CheckedAddress
    rw [target115754]
    exact ⟨move115754, price50471⟩

end Levine.RankThreeLowCharts.Chart1514
