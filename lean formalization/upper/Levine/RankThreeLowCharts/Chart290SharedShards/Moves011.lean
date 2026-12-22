import Levine.RankThreeLowCharts.Chart290SharedShards.Input
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart290
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move58297 : moveTest 58297 = true := by kernel_check_true
private theorem target58297 : target (flat 58297) = 19153 := of_decide_eq_true (by kernel_check_true)

private theorem move58298 : moveTest 58298 = true := by kernel_check_true
private theorem target58298 : target (flat 58298) = 19153 := of_decide_eq_true (by kernel_check_true)

private theorem move58299 : moveTest 58299 = true := by kernel_check_true
private theorem target58299 : target (flat 58299) = 19160 := of_decide_eq_true (by kernel_check_true)

private theorem move58300 : moveTest 58300 = true := by kernel_check_true
private theorem target58300 : target (flat 58300) = 19160 := of_decide_eq_true (by kernel_check_true)

private theorem move58301 : moveTest 58301 = true := by kernel_check_true
private theorem target58301 : target (flat 58301) = 19163 := of_decide_eq_true (by kernel_check_true)

private theorem move58302 : moveTest 58302 = true := by kernel_check_true
private theorem target58302 : target (flat 58302) = 19145 := of_decide_eq_true (by kernel_check_true)

private theorem move58303 : moveTest 58303 = true := by kernel_check_true
private theorem target58303 : target (flat 58303) = 19153 := of_decide_eq_true (by kernel_check_true)

private theorem move58304 : moveTest 58304 = true := by kernel_check_true
private theorem target58304 : target (flat 58304) = 19153 := of_decide_eq_true (by kernel_check_true)


theorem moves11 (a : ℕ) (lo : 58297 ≤ a) (hi : a < 58305) :
    CheckedAddress a := by
  have choice : a = 58297 ∨ a = 58298 ∨ a = 58299 ∨ a = 58300 ∨ a = 58301 ∨ a = 58302 ∨ a = 58303 ∨ a = 58304 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target58297]
    exact ⟨move58297, price19153⟩
  · unfold CheckedAddress
    rw [target58298]
    exact ⟨move58298, price19153⟩
  · unfold CheckedAddress
    rw [target58299]
    exact ⟨move58299, price19160⟩
  · unfold CheckedAddress
    rw [target58300]
    exact ⟨move58300, price19160⟩
  · unfold CheckedAddress
    rw [target58301]
    exact ⟨move58301, price19163⟩
  · unfold CheckedAddress
    rw [target58302]
    exact ⟨move58302, price19145⟩
  · unfold CheckedAddress
    rw [target58303]
    exact ⟨move58303, price19153⟩
  · unfold CheckedAddress
    rw [target58304]
    exact ⟨move58304, price19153⟩

end Levine.RankThreeLowCharts.Chart290
