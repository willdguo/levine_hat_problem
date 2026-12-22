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

private theorem move50403 : moveTest 50403 = true := by kernel_check_true
private theorem target50403 : target (flat 50403) = 17137 := of_decide_eq_true (by kernel_check_true)

private theorem move50404 : moveTest 50404 = true := by kernel_check_true
private theorem target50404 : target (flat 50404) = 17139 := of_decide_eq_true (by kernel_check_true)

private theorem move50405 : moveTest 50405 = true := by kernel_check_true
private theorem target50405 : target (flat 50405) = 17139 := of_decide_eq_true (by kernel_check_true)

private theorem move50406 : moveTest 50406 = true := by kernel_check_true
private theorem target50406 : target (flat 50406) = 17138 := of_decide_eq_true (by kernel_check_true)

private theorem move50407 : moveTest 50407 = true := by kernel_check_true
private theorem target50407 : target (flat 50407) = 17143 := of_decide_eq_true (by kernel_check_true)

private theorem move50408 : moveTest 50408 = true := by kernel_check_true
private theorem target50408 : target (flat 50408) = 17142 := of_decide_eq_true (by kernel_check_true)

private theorem move50409 : moveTest 50409 = true := by kernel_check_true
private theorem target50409 : target (flat 50409) = 17142 := of_decide_eq_true (by kernel_check_true)

private theorem move50410 : moveTest 50410 = true := by kernel_check_true
private theorem target50410 : target (flat 50410) = 17133 := of_decide_eq_true (by kernel_check_true)


theorem moves20 (a : ℕ) (lo : 50403 ≤ a) (hi : a < 50411) :
    CheckedAddress a := by
  have choice : a = 50403 ∨ a = 50404 ∨ a = 50405 ∨ a = 50406 ∨ a = 50407 ∨ a = 50408 ∨ a = 50409 ∨ a = 50410 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50403]
    exact ⟨move50403, price17137⟩
  · unfold CheckedAddress
    rw [target50404]
    exact ⟨move50404, price17139⟩
  · unfold CheckedAddress
    rw [target50405]
    exact ⟨move50405, price17139⟩
  · unfold CheckedAddress
    rw [target50406]
    exact ⟨move50406, price17138⟩
  · unfold CheckedAddress
    rw [target50407]
    exact ⟨move50407, price17143⟩
  · unfold CheckedAddress
    rw [target50408]
    exact ⟨move50408, price17142⟩
  · unfold CheckedAddress
    rw [target50409]
    exact ⟨move50409, price17142⟩
  · unfold CheckedAddress
    rw [target50410]
    exact ⟨move50410, price17133⟩

end Levine.RankThreeLowCharts.Chart249
