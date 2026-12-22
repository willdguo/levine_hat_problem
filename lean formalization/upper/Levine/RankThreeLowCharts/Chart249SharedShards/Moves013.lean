import Levine.RankThreeLowCharts.Chart249SharedShards.Input
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart249
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50347 : moveTest 50347 = true := by kernel_check_true
private theorem target50347 : target (flat 50347) = 17137 := of_decide_eq_true (by kernel_check_true)

private theorem move50348 : moveTest 50348 = true := by kernel_check_true
private theorem target50348 : target (flat 50348) = 17143 := of_decide_eq_true (by kernel_check_true)

private theorem move50349 : moveTest 50349 = true := by kernel_check_true
private theorem target50349 : target (flat 50349) = 17139 := of_decide_eq_true (by kernel_check_true)

private theorem move50350 : moveTest 50350 = true := by kernel_check_true
private theorem target50350 : target (flat 50350) = 17137 := of_decide_eq_true (by kernel_check_true)

private theorem move50351 : moveTest 50351 = true := by kernel_check_true
private theorem target50351 : target (flat 50351) = 17143 := of_decide_eq_true (by kernel_check_true)

private theorem move50352 : moveTest 50352 = true := by kernel_check_true
private theorem target50352 : target (flat 50352) = 17132 := of_decide_eq_true (by kernel_check_true)

private theorem move50353 : moveTest 50353 = true := by kernel_check_true
private theorem target50353 : target (flat 50353) = 17131 := of_decide_eq_true (by kernel_check_true)

private theorem move50354 : moveTest 50354 = true := by kernel_check_true
private theorem target50354 : target (flat 50354) = 17132 := of_decide_eq_true (by kernel_check_true)


theorem moves13 (a : ℕ) (lo : 50347 ≤ a) (hi : a < 50355) :
    CheckedAddress a := by
  have choice : a = 50347 ∨ a = 50348 ∨ a = 50349 ∨ a = 50350 ∨ a = 50351 ∨ a = 50352 ∨ a = 50353 ∨ a = 50354 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50347]
    exact ⟨move50347, price17137⟩
  · unfold CheckedAddress
    rw [target50348]
    exact ⟨move50348, price17143⟩
  · unfold CheckedAddress
    rw [target50349]
    exact ⟨move50349, price17139⟩
  · unfold CheckedAddress
    rw [target50350]
    exact ⟨move50350, price17137⟩
  · unfold CheckedAddress
    rw [target50351]
    exact ⟨move50351, price17143⟩
  · unfold CheckedAddress
    rw [target50352]
    exact ⟨move50352, price17132⟩
  · unfold CheckedAddress
    rw [target50353]
    exact ⟨move50353, price17131⟩
  · unfold CheckedAddress
    rw [target50354]
    exact ⟨move50354, price17132⟩

end Levine.RankThreeLowCharts.Chart249
