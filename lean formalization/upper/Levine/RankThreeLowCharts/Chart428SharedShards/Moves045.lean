import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68355 : moveTest 68355 = true := by kernel_check_true
private theorem target68355 : target (flat 68355) = 24078 := of_decide_eq_true (by kernel_check_true)

private theorem move68356 : moveTest 68356 = true := by kernel_check_true
private theorem target68356 : target (flat 68356) = 24080 := of_decide_eq_true (by kernel_check_true)

private theorem move68357 : moveTest 68357 = true := by kernel_check_true
private theorem target68357 : target (flat 68357) = 24080 := of_decide_eq_true (by kernel_check_true)

private theorem move68358 : moveTest 68358 = true := by kernel_check_true
private theorem target68358 : target (flat 68358) = 24092 := of_decide_eq_true (by kernel_check_true)

private theorem move68359 : moveTest 68359 = true := by kernel_check_true
private theorem target68359 : target (flat 68359) = 24086 := of_decide_eq_true (by kernel_check_true)

private theorem move68360 : moveTest 68360 = true := by kernel_check_true
private theorem target68360 : target (flat 68360) = 24086 := of_decide_eq_true (by kernel_check_true)

private theorem move68361 : moveTest 68361 = true := by kernel_check_true
private theorem target68361 : target (flat 68361) = 24084 := of_decide_eq_true (by kernel_check_true)

private theorem move68362 : moveTest 68362 = true := by kernel_check_true
private theorem target68362 : target (flat 68362) = 24084 := of_decide_eq_true (by kernel_check_true)

theorem moves45 (a : ℕ) (lo : 68355 ≤ a) (hi : a < 68363) :
    CheckedAddress a := by
  have choice : a = 68355 ∨ a = 68356 ∨ a = 68357 ∨ a = 68358 ∨ a = 68359 ∨ a = 68360 ∨ a = 68361 ∨ a = 68362 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68355]
    exact ⟨move68355, price24078⟩
  · unfold CheckedAddress
    rw [target68356]
    exact ⟨move68356, price24080⟩
  · unfold CheckedAddress
    rw [target68357]
    exact ⟨move68357, price24080⟩
  · unfold CheckedAddress
    rw [target68358]
    exact ⟨move68358, price24092⟩
  · unfold CheckedAddress
    rw [target68359]
    exact ⟨move68359, price24086⟩
  · unfold CheckedAddress
    rw [target68360]
    exact ⟨move68360, price24086⟩
  · unfold CheckedAddress
    rw [target68361]
    exact ⟨move68361, price24084⟩
  · unfold CheckedAddress
    rw [target68362]
    exact ⟨move68362, price24084⟩

end Levine.RankThreeLowCharts.Chart428
