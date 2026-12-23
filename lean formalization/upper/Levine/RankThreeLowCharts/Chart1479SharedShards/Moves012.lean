import Levine.RankThreeLowCharts.Chart1479SharedShards.Input
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart1479
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115301 : moveTest 115301 = true := by kernel_check_true
private theorem target115301 : target (flat 115301) = 50284 := of_decide_eq_true (by kernel_check_true)

private theorem move115302 : moveTest 115302 = true := by kernel_check_true
private theorem target115302 : target (flat 115302) = 50285 := of_decide_eq_true (by kernel_check_true)

private theorem move115303 : moveTest 115303 = true := by kernel_check_true
private theorem target115303 : target (flat 115303) = 50286 := of_decide_eq_true (by kernel_check_true)

private theorem move115304 : moveTest 115304 = true := by kernel_check_true
private theorem target115304 : target (flat 115304) = 50287 := of_decide_eq_true (by kernel_check_true)

private theorem move115305 : moveTest 115305 = true := by kernel_check_true
private theorem target115305 : target (flat 115305) = 50286 := of_decide_eq_true (by kernel_check_true)

private theorem move115306 : moveTest 115306 = true := by kernel_check_true
private theorem target115306 : target (flat 115306) = 50287 := of_decide_eq_true (by kernel_check_true)

private theorem move115307 : moveTest 115307 = true := by kernel_check_true
private theorem target115307 : target (flat 115307) = 50265 := of_decide_eq_true (by kernel_check_true)

private theorem move115308 : moveTest 115308 = true := by kernel_check_true
private theorem target115308 : target (flat 115308) = 50266 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 115301 ≤ a) (hi : a < 115309) :
    CheckedAddress a := by
  have choice : a = 115301 ∨ a = 115302 ∨ a = 115303 ∨ a = 115304 ∨ a = 115305 ∨ a = 115306 ∨ a = 115307 ∨ a = 115308 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115301]
    exact ⟨move115301, price50284⟩
  · unfold CheckedAddress
    rw [target115302]
    exact ⟨move115302, price50285⟩
  · unfold CheckedAddress
    rw [target115303]
    exact ⟨move115303, price50286⟩
  · unfold CheckedAddress
    rw [target115304]
    exact ⟨move115304, price50287⟩
  · unfold CheckedAddress
    rw [target115305]
    exact ⟨move115305, price50286⟩
  · unfold CheckedAddress
    rw [target115306]
    exact ⟨move115306, price50287⟩
  · unfold CheckedAddress
    rw [target115307]
    exact ⟨move115307, price50265⟩
  · unfold CheckedAddress
    rw [target115308]
    exact ⟨move115308, price50266⟩

end Levine.RankThreeLowCharts.Chart1479
