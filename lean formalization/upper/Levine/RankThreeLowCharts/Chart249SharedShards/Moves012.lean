import Levine.RankThreeLowCharts.Chart249SharedShards.Input
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices005

namespace Levine.RankThreeLowCharts.Chart249
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50339 : moveTest 50339 = true := by kernel_check_true
private theorem target50339 : target (flat 50339) = 17134 := of_decide_eq_true (by kernel_check_true)

private theorem move50340 : moveTest 50340 = true := by kernel_check_true
private theorem target50340 : target (flat 50340) = 17132 := of_decide_eq_true (by kernel_check_true)

private theorem move50341 : moveTest 50341 = true := by kernel_check_true
private theorem target50341 : target (flat 50341) = 17136 := of_decide_eq_true (by kernel_check_true)

private theorem move50342 : moveTest 50342 = true := by kernel_check_true
private theorem target50342 : target (flat 50342) = 17136 := of_decide_eq_true (by kernel_check_true)

private theorem move50343 : moveTest 50343 = true := by kernel_check_true
private theorem target50343 : target (flat 50343) = 17136 := of_decide_eq_true (by kernel_check_true)

private theorem move50344 : moveTest 50344 = true := by kernel_check_true
private theorem target50344 : target (flat 50344) = 17141 := of_decide_eq_true (by kernel_check_true)

private theorem move50345 : moveTest 50345 = true := by kernel_check_true
private theorem target50345 : target (flat 50345) = 17141 := of_decide_eq_true (by kernel_check_true)

private theorem move50346 : moveTest 50346 = true := by kernel_check_true
private theorem target50346 : target (flat 50346) = 17139 := of_decide_eq_true (by kernel_check_true)


theorem moves12 (a : ℕ) (lo : 50339 ≤ a) (hi : a < 50347) :
    CheckedAddress a := by
  have choice : a = 50339 ∨ a = 50340 ∨ a = 50341 ∨ a = 50342 ∨ a = 50343 ∨ a = 50344 ∨ a = 50345 ∨ a = 50346 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50339]
    exact ⟨move50339, price17134⟩
  · unfold CheckedAddress
    rw [target50340]
    exact ⟨move50340, price17132⟩
  · unfold CheckedAddress
    rw [target50341]
    exact ⟨move50341, price17136⟩
  · unfold CheckedAddress
    rw [target50342]
    exact ⟨move50342, price17136⟩
  · unfold CheckedAddress
    rw [target50343]
    exact ⟨move50343, price17136⟩
  · unfold CheckedAddress
    rw [target50344]
    exact ⟨move50344, price17141⟩
  · unfold CheckedAddress
    rw [target50345]
    exact ⟨move50345, price17141⟩
  · unfold CheckedAddress
    rw [target50346]
    exact ⟨move50346, price17139⟩

end Levine.RankThreeLowCharts.Chart249
