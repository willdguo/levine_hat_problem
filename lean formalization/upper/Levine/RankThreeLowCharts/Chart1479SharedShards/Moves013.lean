import Levine.RankThreeLowCharts.Chart1479SharedShards.Input
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart1479
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115309 : moveTest 115309 = true := by kernel_check_true
private theorem target115309 : target (flat 115309) = 50269 := of_decide_eq_true (by kernel_check_true)

private theorem move115310 : moveTest 115310 = true := by kernel_check_true
private theorem target115310 : target (flat 115310) = 50265 := of_decide_eq_true (by kernel_check_true)

private theorem move115311 : moveTest 115311 = true := by kernel_check_true
private theorem target115311 : target (flat 115311) = 50266 := of_decide_eq_true (by kernel_check_true)

private theorem move115312 : moveTest 115312 = true := by kernel_check_true
private theorem target115312 : target (flat 115312) = 50269 := of_decide_eq_true (by kernel_check_true)

private theorem move115313 : moveTest 115313 = true := by kernel_check_true
private theorem target115313 : target (flat 115313) = 50280 := of_decide_eq_true (by kernel_check_true)

private theorem move115314 : moveTest 115314 = true := by kernel_check_true
private theorem target115314 : target (flat 115314) = 50280 := of_decide_eq_true (by kernel_check_true)

private theorem move115315 : moveTest 115315 = true := by kernel_check_true
private theorem target115315 : target (flat 115315) = 50282 := of_decide_eq_true (by kernel_check_true)

private theorem move115316 : moveTest 115316 = true := by kernel_check_true
private theorem target115316 : target (flat 115316) = 50281 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 115309 ≤ a) (hi : a < 115317) :
    CheckedAddress a := by
  have choice : a = 115309 ∨ a = 115310 ∨ a = 115311 ∨ a = 115312 ∨ a = 115313 ∨ a = 115314 ∨ a = 115315 ∨ a = 115316 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115309]
    exact ⟨move115309, price50269⟩
  · unfold CheckedAddress
    rw [target115310]
    exact ⟨move115310, price50265⟩
  · unfold CheckedAddress
    rw [target115311]
    exact ⟨move115311, price50266⟩
  · unfold CheckedAddress
    rw [target115312]
    exact ⟨move115312, price50269⟩
  · unfold CheckedAddress
    rw [target115313]
    exact ⟨move115313, price50280⟩
  · unfold CheckedAddress
    rw [target115314]
    exact ⟨move115314, price50280⟩
  · unfold CheckedAddress
    rw [target115315]
    exact ⟨move115315, price50282⟩
  · unfold CheckedAddress
    rw [target115316]
    exact ⟨move115316, price50281⟩

end Levine.RankThreeLowCharts.Chart1479
