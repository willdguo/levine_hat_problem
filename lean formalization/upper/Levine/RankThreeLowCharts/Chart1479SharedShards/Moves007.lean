import Levine.RankThreeLowCharts.Chart1479SharedShards.Input
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart1479
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115261 : moveTest 115261 = true := by kernel_check_true
private theorem target115261 : target (flat 115261) = 50285 := of_decide_eq_true (by kernel_check_true)

private theorem move115262 : moveTest 115262 = true := by kernel_check_true
private theorem target115262 : target (flat 115262) = 50284 := of_decide_eq_true (by kernel_check_true)

private theorem move115263 : moveTest 115263 = true := by kernel_check_true
private theorem target115263 : target (flat 115263) = 50262 := of_decide_eq_true (by kernel_check_true)

private theorem move115264 : moveTest 115264 = true := by kernel_check_true
private theorem target115264 : target (flat 115264) = 50262 := of_decide_eq_true (by kernel_check_true)

private theorem move115265 : moveTest 115265 = true := by kernel_check_true
private theorem target115265 : target (flat 115265) = 50264 := of_decide_eq_true (by kernel_check_true)

private theorem move115266 : moveTest 115266 = true := by kernel_check_true
private theorem target115266 : target (flat 115266) = 50264 := of_decide_eq_true (by kernel_check_true)

private theorem move115267 : moveTest 115267 = true := by kernel_check_true
private theorem target115267 : target (flat 115267) = 50288 := of_decide_eq_true (by kernel_check_true)

private theorem move115268 : moveTest 115268 = true := by kernel_check_true
private theorem target115268 : target (flat 115268) = 50288 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 115261 ≤ a) (hi : a < 115269) :
    CheckedAddress a := by
  have choice : a = 115261 ∨ a = 115262 ∨ a = 115263 ∨ a = 115264 ∨ a = 115265 ∨ a = 115266 ∨ a = 115267 ∨ a = 115268 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115261]
    exact ⟨move115261, price50285⟩
  · unfold CheckedAddress
    rw [target115262]
    exact ⟨move115262, price50284⟩
  · unfold CheckedAddress
    rw [target115263]
    exact ⟨move115263, price50262⟩
  · unfold CheckedAddress
    rw [target115264]
    exact ⟨move115264, price50262⟩
  · unfold CheckedAddress
    rw [target115265]
    exact ⟨move115265, price50264⟩
  · unfold CheckedAddress
    rw [target115266]
    exact ⟨move115266, price50264⟩
  · unfold CheckedAddress
    rw [target115267]
    exact ⟨move115267, price50288⟩
  · unfold CheckedAddress
    rw [target115268]
    exact ⟨move115268, price50288⟩

end Levine.RankThreeLowCharts.Chart1479
