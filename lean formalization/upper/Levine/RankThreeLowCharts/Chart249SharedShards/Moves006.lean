import Levine.RankThreeLowCharts.Chart249SharedShards.Input
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart249
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50291 : moveTest 50291 = true := by kernel_check_true
private theorem target50291 : target (flat 50291) = 17138 := of_decide_eq_true (by kernel_check_true)

private theorem move50292 : moveTest 50292 = true := by kernel_check_true
private theorem target50292 : target (flat 50292) = 17133 := of_decide_eq_true (by kernel_check_true)

private theorem move50293 : moveTest 50293 = true := by kernel_check_true
private theorem target50293 : target (flat 50293) = 17137 := of_decide_eq_true (by kernel_check_true)

private theorem move50294 : moveTest 50294 = true := by kernel_check_true
private theorem target50294 : target (flat 50294) = 17137 := of_decide_eq_true (by kernel_check_true)

private theorem move50295 : moveTest 50295 = true := by kernel_check_true
private theorem target50295 : target (flat 50295) = 17138 := of_decide_eq_true (by kernel_check_true)

private theorem move50296 : moveTest 50296 = true := by kernel_check_true
private theorem target50296 : target (flat 50296) = 17143 := of_decide_eq_true (by kernel_check_true)

private theorem move50297 : moveTest 50297 = true := by kernel_check_true
private theorem target50297 : target (flat 50297) = 17143 := of_decide_eq_true (by kernel_check_true)

private theorem move50298 : moveTest 50298 = true := by kernel_check_true
private theorem target50298 : target (flat 50298) = 17142 := of_decide_eq_true (by kernel_check_true)


theorem moves6 (a : ℕ) (lo : 50291 ≤ a) (hi : a < 50299) :
    CheckedAddress a := by
  have choice : a = 50291 ∨ a = 50292 ∨ a = 50293 ∨ a = 50294 ∨ a = 50295 ∨ a = 50296 ∨ a = 50297 ∨ a = 50298 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50291]
    exact ⟨move50291, price17138⟩
  · unfold CheckedAddress
    rw [target50292]
    exact ⟨move50292, price17133⟩
  · unfold CheckedAddress
    rw [target50293]
    exact ⟨move50293, price17137⟩
  · unfold CheckedAddress
    rw [target50294]
    exact ⟨move50294, price17137⟩
  · unfold CheckedAddress
    rw [target50295]
    exact ⟨move50295, price17138⟩
  · unfold CheckedAddress
    rw [target50296]
    exact ⟨move50296, price17143⟩
  · unfold CheckedAddress
    rw [target50297]
    exact ⟨move50297, price17143⟩
  · unfold CheckedAddress
    rw [target50298]
    exact ⟨move50298, price17142⟩

end Levine.RankThreeLowCharts.Chart249
