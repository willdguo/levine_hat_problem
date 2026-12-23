import Levine.RankThreeLowCharts.Chart634SharedShards.Input
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart634
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88607 : moveTest 88607 = true := by kernel_check_true
private theorem target88607 : target (flat 88607) = 36097 := of_decide_eq_true (by kernel_check_true)

private theorem move88608 : moveTest 88608 = true := by kernel_check_true
private theorem target88608 : target (flat 88608) = 36103 := of_decide_eq_true (by kernel_check_true)

private theorem move88609 : moveTest 88609 = true := by kernel_check_true
private theorem target88609 : target (flat 88609) = 36101 := of_decide_eq_true (by kernel_check_true)

private theorem move88610 : moveTest 88610 = true := by kernel_check_true
private theorem target88610 : target (flat 88610) = 36109 := of_decide_eq_true (by kernel_check_true)

private theorem move88611 : moveTest 88611 = true := by kernel_check_true
private theorem target88611 : target (flat 88611) = 36095 := of_decide_eq_true (by kernel_check_true)

private theorem move88612 : moveTest 88612 = true := by kernel_check_true
private theorem target88612 : target (flat 88612) = 36093 := of_decide_eq_true (by kernel_check_true)

private theorem move88613 : moveTest 88613 = true := by kernel_check_true
private theorem target88613 : target (flat 88613) = 36107 := of_decide_eq_true (by kernel_check_true)

private theorem move88614 : moveTest 88614 = true := by kernel_check_true
private theorem target88614 : target (flat 88614) = 36071 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 88607 ≤ a) (hi : a < 88615) :
    CheckedAddress a := by
  have choice : a = 88607 ∨ a = 88608 ∨ a = 88609 ∨ a = 88610 ∨ a = 88611 ∨ a = 88612 ∨ a = 88613 ∨ a = 88614 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88607]
    exact ⟨move88607, price36097⟩
  · unfold CheckedAddress
    rw [target88608]
    exact ⟨move88608, price36103⟩
  · unfold CheckedAddress
    rw [target88609]
    exact ⟨move88609, price36101⟩
  · unfold CheckedAddress
    rw [target88610]
    exact ⟨move88610, price36109⟩
  · unfold CheckedAddress
    rw [target88611]
    exact ⟨move88611, price36095⟩
  · unfold CheckedAddress
    rw [target88612]
    exact ⟨move88612, price36093⟩
  · unfold CheckedAddress
    rw [target88613]
    exact ⟨move88613, price36107⟩
  · unfold CheckedAddress
    rw [target88614]
    exact ⟨move88614, price36071⟩

end Levine.RankThreeLowCharts.Chart634
