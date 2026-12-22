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

private theorem move50363 : moveTest 50363 = true := by kernel_check_true
private theorem target50363 : target (flat 50363) = 17133 := of_decide_eq_true (by kernel_check_true)

private theorem move50364 : moveTest 50364 = true := by kernel_check_true
private theorem target50364 : target (flat 50364) = 17138 := of_decide_eq_true (by kernel_check_true)

private theorem move50365 : moveTest 50365 = true := by kernel_check_true
private theorem target50365 : target (flat 50365) = 17136 := of_decide_eq_true (by kernel_check_true)

private theorem move50366 : moveTest 50366 = true := by kernel_check_true
private theorem target50366 : target (flat 50366) = 17132 := of_decide_eq_true (by kernel_check_true)

private theorem move50367 : moveTest 50367 = true := by kernel_check_true
private theorem target50367 : target (flat 50367) = 17136 := of_decide_eq_true (by kernel_check_true)

private theorem move50368 : moveTest 50368 = true := by kernel_check_true
private theorem target50368 : target (flat 50368) = 17132 := of_decide_eq_true (by kernel_check_true)

private theorem move50369 : moveTest 50369 = true := by kernel_check_true
private theorem target50369 : target (flat 50369) = 17133 := of_decide_eq_true (by kernel_check_true)

private theorem move50370 : moveTest 50370 = true := by kernel_check_true
private theorem target50370 : target (flat 50370) = 17137 := of_decide_eq_true (by kernel_check_true)


theorem moves15 (a : ℕ) (lo : 50363 ≤ a) (hi : a < 50371) :
    CheckedAddress a := by
  have choice : a = 50363 ∨ a = 50364 ∨ a = 50365 ∨ a = 50366 ∨ a = 50367 ∨ a = 50368 ∨ a = 50369 ∨ a = 50370 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50363]
    exact ⟨move50363, price17133⟩
  · unfold CheckedAddress
    rw [target50364]
    exact ⟨move50364, price17138⟩
  · unfold CheckedAddress
    rw [target50365]
    exact ⟨move50365, price17136⟩
  · unfold CheckedAddress
    rw [target50366]
    exact ⟨move50366, price17132⟩
  · unfold CheckedAddress
    rw [target50367]
    exact ⟨move50367, price17136⟩
  · unfold CheckedAddress
    rw [target50368]
    exact ⟨move50368, price17132⟩
  · unfold CheckedAddress
    rw [target50369]
    exact ⟨move50369, price17133⟩
  · unfold CheckedAddress
    rw [target50370]
    exact ⟨move50370, price17137⟩

end Levine.RankThreeLowCharts.Chart249
