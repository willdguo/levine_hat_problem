import Levine.RankThreeLowCharts.Chart249SharedShards.Input
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart249
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50371 : moveTest 50371 = true := by kernel_check_true
private theorem target50371 : target (flat 50371) = 17137 := of_decide_eq_true (by kernel_check_true)

private theorem move50372 : moveTest 50372 = true := by kernel_check_true
private theorem target50372 : target (flat 50372) = 17143 := of_decide_eq_true (by kernel_check_true)

private theorem move50373 : moveTest 50373 = true := by kernel_check_true
private theorem target50373 : target (flat 50373) = 17138 := of_decide_eq_true (by kernel_check_true)

private theorem move50374 : moveTest 50374 = true := by kernel_check_true
private theorem target50374 : target (flat 50374) = 17134 := of_decide_eq_true (by kernel_check_true)

private theorem move50375 : moveTest 50375 = true := by kernel_check_true
private theorem target50375 : target (flat 50375) = 17134 := of_decide_eq_true (by kernel_check_true)

private theorem move50376 : moveTest 50376 = true := by kernel_check_true
private theorem target50376 : target (flat 50376) = 17143 := of_decide_eq_true (by kernel_check_true)

private theorem move50377 : moveTest 50377 = true := by kernel_check_true
private theorem target50377 : target (flat 50377) = 17138 := of_decide_eq_true (by kernel_check_true)

private theorem move50378 : moveTest 50378 = true := by kernel_check_true
private theorem target50378 : target (flat 50378) = 17135 := of_decide_eq_true (by kernel_check_true)


theorem moves16 (a : ℕ) (lo : 50371 ≤ a) (hi : a < 50379) :
    CheckedAddress a := by
  have choice : a = 50371 ∨ a = 50372 ∨ a = 50373 ∨ a = 50374 ∨ a = 50375 ∨ a = 50376 ∨ a = 50377 ∨ a = 50378 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50371]
    exact ⟨move50371, price17137⟩
  · unfold CheckedAddress
    rw [target50372]
    exact ⟨move50372, price17143⟩
  · unfold CheckedAddress
    rw [target50373]
    exact ⟨move50373, price17138⟩
  · unfold CheckedAddress
    rw [target50374]
    exact ⟨move50374, price17134⟩
  · unfold CheckedAddress
    rw [target50375]
    exact ⟨move50375, price17134⟩
  · unfold CheckedAddress
    rw [target50376]
    exact ⟨move50376, price17143⟩
  · unfold CheckedAddress
    rw [target50377]
    exact ⟨move50377, price17138⟩
  · unfold CheckedAddress
    rw [target50378]
    exact ⟨move50378, price17135⟩

end Levine.RankThreeLowCharts.Chart249
