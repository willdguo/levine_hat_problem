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

private theorem move115293 : moveTest 115293 = true := by kernel_check_true
private theorem target115293 : target (flat 115293) = 50264 := of_decide_eq_true (by kernel_check_true)

private theorem move115294 : moveTest 115294 = true := by kernel_check_true
private theorem target115294 : target (flat 115294) = 50262 := of_decide_eq_true (by kernel_check_true)

private theorem move115295 : moveTest 115295 = true := by kernel_check_true
private theorem target115295 : target (flat 115295) = 50262 := of_decide_eq_true (by kernel_check_true)

private theorem move115296 : moveTest 115296 = true := by kernel_check_true
private theorem target115296 : target (flat 115296) = 50288 := of_decide_eq_true (by kernel_check_true)

private theorem move115297 : moveTest 115297 = true := by kernel_check_true
private theorem target115297 : target (flat 115297) = 50263 := of_decide_eq_true (by kernel_check_true)

private theorem move115298 : moveTest 115298 = true := by kernel_check_true
private theorem target115298 : target (flat 115298) = 50263 := of_decide_eq_true (by kernel_check_true)

private theorem move115299 : moveTest 115299 = true := by kernel_check_true
private theorem target115299 : target (flat 115299) = 50284 := of_decide_eq_true (by kernel_check_true)

private theorem move115300 : moveTest 115300 = true := by kernel_check_true
private theorem target115300 : target (flat 115300) = 50285 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 115293 ≤ a) (hi : a < 115301) :
    CheckedAddress a := by
  have choice : a = 115293 ∨ a = 115294 ∨ a = 115295 ∨ a = 115296 ∨ a = 115297 ∨ a = 115298 ∨ a = 115299 ∨ a = 115300 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115293]
    exact ⟨move115293, price50264⟩
  · unfold CheckedAddress
    rw [target115294]
    exact ⟨move115294, price50262⟩
  · unfold CheckedAddress
    rw [target115295]
    exact ⟨move115295, price50262⟩
  · unfold CheckedAddress
    rw [target115296]
    exact ⟨move115296, price50288⟩
  · unfold CheckedAddress
    rw [target115297]
    exact ⟨move115297, price50263⟩
  · unfold CheckedAddress
    rw [target115298]
    exact ⟨move115298, price50263⟩
  · unfold CheckedAddress
    rw [target115299]
    exact ⟨move115299, price50284⟩
  · unfold CheckedAddress
    rw [target115300]
    exact ⟨move115300, price50285⟩

end Levine.RankThreeLowCharts.Chart1479
