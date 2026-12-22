import Levine.RankThreeLowCharts.Chart249SharedShards.Input
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart249
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50315 : moveTest 50315 = true := by kernel_check_true
private theorem target50315 : target (flat 50315) = 17140 := of_decide_eq_true (by kernel_check_true)

private theorem move50316 : moveTest 50316 = true := by kernel_check_true
private theorem target50316 : target (flat 50316) = 17142 := of_decide_eq_true (by kernel_check_true)

private theorem move50317 : moveTest 50317 = true := by kernel_check_true
private theorem target50317 : target (flat 50317) = 17143 := of_decide_eq_true (by kernel_check_true)

private theorem move50318 : moveTest 50318 = true := by kernel_check_true
private theorem target50318 : target (flat 50318) = 17137 := of_decide_eq_true (by kernel_check_true)

private theorem move50319 : moveTest 50319 = true := by kernel_check_true
private theorem target50319 : target (flat 50319) = 17139 := of_decide_eq_true (by kernel_check_true)

private theorem move50320 : moveTest 50320 = true := by kernel_check_true
private theorem target50320 : target (flat 50320) = 17139 := of_decide_eq_true (by kernel_check_true)

private theorem move50321 : moveTest 50321 = true := by kernel_check_true
private theorem target50321 : target (flat 50321) = 17142 := of_decide_eq_true (by kernel_check_true)

private theorem move50322 : moveTest 50322 = true := by kernel_check_true
private theorem target50322 : target (flat 50322) = 17134 := of_decide_eq_true (by kernel_check_true)


theorem moves9 (a : ℕ) (lo : 50315 ≤ a) (hi : a < 50323) :
    CheckedAddress a := by
  have choice : a = 50315 ∨ a = 50316 ∨ a = 50317 ∨ a = 50318 ∨ a = 50319 ∨ a = 50320 ∨ a = 50321 ∨ a = 50322 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50315]
    exact ⟨move50315, price17140⟩
  · unfold CheckedAddress
    rw [target50316]
    exact ⟨move50316, price17142⟩
  · unfold CheckedAddress
    rw [target50317]
    exact ⟨move50317, price17143⟩
  · unfold CheckedAddress
    rw [target50318]
    exact ⟨move50318, price17137⟩
  · unfold CheckedAddress
    rw [target50319]
    exact ⟨move50319, price17139⟩
  · unfold CheckedAddress
    rw [target50320]
    exact ⟨move50320, price17139⟩
  · unfold CheckedAddress
    rw [target50321]
    exact ⟨move50321, price17142⟩
  · unfold CheckedAddress
    rw [target50322]
    exact ⟨move50322, price17134⟩

end Levine.RankThreeLowCharts.Chart249
