import Levine.RankThreeLowCharts.Chart249SharedShards.Input
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart249
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50355 : moveTest 50355 = true := by kernel_check_true
private theorem target50355 : target (flat 50355) = 17132 := of_decide_eq_true (by kernel_check_true)

private theorem move50356 : moveTest 50356 = true := by kernel_check_true
private theorem target50356 : target (flat 50356) = 17132 := of_decide_eq_true (by kernel_check_true)

private theorem move50357 : moveTest 50357 = true := by kernel_check_true
private theorem target50357 : target (flat 50357) = 17136 := of_decide_eq_true (by kernel_check_true)

private theorem move50358 : moveTest 50358 = true := by kernel_check_true
private theorem target50358 : target (flat 50358) = 17136 := of_decide_eq_true (by kernel_check_true)

private theorem move50359 : moveTest 50359 = true := by kernel_check_true
private theorem target50359 : target (flat 50359) = 17137 := of_decide_eq_true (by kernel_check_true)

private theorem move50360 : moveTest 50360 = true := by kernel_check_true
private theorem target50360 : target (flat 50360) = 17133 := of_decide_eq_true (by kernel_check_true)

private theorem move50361 : moveTest 50361 = true := by kernel_check_true
private theorem target50361 : target (flat 50361) = 17138 := of_decide_eq_true (by kernel_check_true)

private theorem move50362 : moveTest 50362 = true := by kernel_check_true
private theorem target50362 : target (flat 50362) = 17137 := of_decide_eq_true (by kernel_check_true)


theorem moves14 (a : ℕ) (lo : 50355 ≤ a) (hi : a < 50363) :
    CheckedAddress a := by
  have choice : a = 50355 ∨ a = 50356 ∨ a = 50357 ∨ a = 50358 ∨ a = 50359 ∨ a = 50360 ∨ a = 50361 ∨ a = 50362 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50355]
    exact ⟨move50355, price17132⟩
  · unfold CheckedAddress
    rw [target50356]
    exact ⟨move50356, price17132⟩
  · unfold CheckedAddress
    rw [target50357]
    exact ⟨move50357, price17136⟩
  · unfold CheckedAddress
    rw [target50358]
    exact ⟨move50358, price17136⟩
  · unfold CheckedAddress
    rw [target50359]
    exact ⟨move50359, price17137⟩
  · unfold CheckedAddress
    rw [target50360]
    exact ⟨move50360, price17133⟩
  · unfold CheckedAddress
    rw [target50361]
    exact ⟨move50361, price17138⟩
  · unfold CheckedAddress
    rw [target50362]
    exact ⟨move50362, price17137⟩

end Levine.RankThreeLowCharts.Chart249
