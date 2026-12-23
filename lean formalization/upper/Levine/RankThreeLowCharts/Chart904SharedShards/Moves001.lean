import Levine.RankThreeLowCharts.Chart904SharedShards.Input
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart904
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101296 : moveTest 101296 = true := by kernel_check_true
private theorem target101296 : target (flat 101296) = 43654 := of_decide_eq_true (by kernel_check_true)

private theorem move101297 : moveTest 101297 = true := by kernel_check_true
private theorem target101297 : target (flat 101297) = 43635 := of_decide_eq_true (by kernel_check_true)

private theorem move101298 : moveTest 101298 = true := by kernel_check_true
private theorem target101298 : target (flat 101298) = 43626 := of_decide_eq_true (by kernel_check_true)

private theorem move101299 : moveTest 101299 = true := by kernel_check_true
private theorem target101299 : target (flat 101299) = 43658 := of_decide_eq_true (by kernel_check_true)

private theorem move101300 : moveTest 101300 = true := by kernel_check_true
private theorem target101300 : target (flat 101300) = 43643 := of_decide_eq_true (by kernel_check_true)

private theorem move101301 : moveTest 101301 = true := by kernel_check_true
private theorem target101301 : target (flat 101301) = 43620 := of_decide_eq_true (by kernel_check_true)

private theorem move101302 : moveTest 101302 = true := by kernel_check_true
private theorem target101302 : target (flat 101302) = 43652 := of_decide_eq_true (by kernel_check_true)

private theorem move101303 : moveTest 101303 = true := by kernel_check_true
private theorem target101303 : target (flat 101303) = 43633 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 101296 ≤ a) (hi : a < 101304) :
    CheckedAddress a := by
  have choice : a = 101296 ∨ a = 101297 ∨ a = 101298 ∨ a = 101299 ∨ a = 101300 ∨ a = 101301 ∨ a = 101302 ∨ a = 101303 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target101296]
    exact ⟨move101296, price43654⟩
  · unfold CheckedAddress
    rw [target101297]
    exact ⟨move101297, price43635⟩
  · unfold CheckedAddress
    rw [target101298]
    exact ⟨move101298, price43626⟩
  · unfold CheckedAddress
    rw [target101299]
    exact ⟨move101299, price43658⟩
  · unfold CheckedAddress
    rw [target101300]
    exact ⟨move101300, price43643⟩
  · unfold CheckedAddress
    rw [target101301]
    exact ⟨move101301, price43620⟩
  · unfold CheckedAddress
    rw [target101302]
    exact ⟨move101302, price43652⟩
  · unfold CheckedAddress
    rw [target101303]
    exact ⟨move101303, price43633⟩

end Levine.RankThreeLowCharts.Chart904
