import Levine.RankThreeLowCharts.Chart634SharedShards.Input
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart634
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88623 : moveTest 88623 = true := by kernel_check_true
private theorem target88623 : target (flat 88623) = 36102 := of_decide_eq_true (by kernel_check_true)

private theorem move88624 : moveTest 88624 = true := by kernel_check_true
private theorem target88624 : target (flat 88624) = 36110 := of_decide_eq_true (by kernel_check_true)

private theorem move88625 : moveTest 88625 = true := by kernel_check_true
private theorem target88625 : target (flat 88625) = 36096 := of_decide_eq_true (by kernel_check_true)

private theorem move88626 : moveTest 88626 = true := by kernel_check_true
private theorem target88626 : target (flat 88626) = 36094 := of_decide_eq_true (by kernel_check_true)

private theorem move88627 : moveTest 88627 = true := by kernel_check_true
private theorem target88627 : target (flat 88627) = 36108 := of_decide_eq_true (by kernel_check_true)

private theorem move88628 : moveTest 88628 = true := by kernel_check_true
private theorem target88628 : target (flat 88628) = 36106 := of_decide_eq_true (by kernel_check_true)

private theorem move88629 : moveTest 88629 = true := by kernel_check_true
private theorem target88629 : target (flat 88629) = 36075 := of_decide_eq_true (by kernel_check_true)

private theorem move88630 : moveTest 88630 = true := by kernel_check_true
private theorem target88630 : target (flat 88630) = 36105 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 88623 ≤ a) (hi : a < 88631) :
    CheckedAddress a := by
  have choice : a = 88623 ∨ a = 88624 ∨ a = 88625 ∨ a = 88626 ∨ a = 88627 ∨ a = 88628 ∨ a = 88629 ∨ a = 88630 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88623]
    exact ⟨move88623, price36102⟩
  · unfold CheckedAddress
    rw [target88624]
    exact ⟨move88624, price36110⟩
  · unfold CheckedAddress
    rw [target88625]
    exact ⟨move88625, price36096⟩
  · unfold CheckedAddress
    rw [target88626]
    exact ⟨move88626, price36094⟩
  · unfold CheckedAddress
    rw [target88627]
    exact ⟨move88627, price36108⟩
  · unfold CheckedAddress
    rw [target88628]
    exact ⟨move88628, price36106⟩
  · unfold CheckedAddress
    rw [target88629]
    exact ⟨move88629, price36075⟩
  · unfold CheckedAddress
    rw [target88630]
    exact ⟨move88630, price36105⟩

end Levine.RankThreeLowCharts.Chart634
