import Levine.RankThreeLowCharts.Chart648SharedShards.Input
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart648
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89200 : moveTest 89200 = true := by kernel_check_true
private theorem target89200 : target (flat 89200) = 36385 := of_decide_eq_true (by kernel_check_true)

private theorem move89201 : moveTest 89201 = true := by kernel_check_true
private theorem target89201 : target (flat 89201) = 36398 := of_decide_eq_true (by kernel_check_true)

private theorem move89202 : moveTest 89202 = true := by kernel_check_true
private theorem target89202 : target (flat 89202) = 36403 := of_decide_eq_true (by kernel_check_true)

private theorem move89203 : moveTest 89203 = true := by kernel_check_true
private theorem target89203 : target (flat 89203) = 36391 := of_decide_eq_true (by kernel_check_true)

private theorem move89204 : moveTest 89204 = true := by kernel_check_true
private theorem target89204 : target (flat 89204) = 36382 := of_decide_eq_true (by kernel_check_true)

private theorem move89205 : moveTest 89205 = true := by kernel_check_true
private theorem target89205 : target (flat 89205) = 36401 := of_decide_eq_true (by kernel_check_true)

private theorem move89206 : moveTest 89206 = true := by kernel_check_true
private theorem target89206 : target (flat 89206) = 36409 := of_decide_eq_true (by kernel_check_true)

private theorem move89207 : moveTest 89207 = true := by kernel_check_true
private theorem target89207 : target (flat 89207) = 36410 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 89200 ≤ a) (hi : a < 89208) :
    CheckedAddress a := by
  have choice : a = 89200 ∨ a = 89201 ∨ a = 89202 ∨ a = 89203 ∨ a = 89204 ∨ a = 89205 ∨ a = 89206 ∨ a = 89207 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89200]
    exact ⟨move89200, price36385⟩
  · unfold CheckedAddress
    rw [target89201]
    exact ⟨move89201, price36398⟩
  · unfold CheckedAddress
    rw [target89202]
    exact ⟨move89202, price36403⟩
  · unfold CheckedAddress
    rw [target89203]
    exact ⟨move89203, price36391⟩
  · unfold CheckedAddress
    rw [target89204]
    exact ⟨move89204, price36382⟩
  · unfold CheckedAddress
    rw [target89205]
    exact ⟨move89205, price36401⟩
  · unfold CheckedAddress
    rw [target89206]
    exact ⟨move89206, price36409⟩
  · unfold CheckedAddress
    rw [target89207]
    exact ⟨move89207, price36410⟩

end Levine.RankThreeLowCharts.Chart648
