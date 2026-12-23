import Levine.RankThreeLowCharts.Chart155SharedShards.Input
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart155
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move39607 : moveTest 39607 = true := by kernel_check_true
private theorem target39607 : target (flat 39607) = 12512 := of_decide_eq_true (by kernel_check_true)

private theorem move39608 : moveTest 39608 = true := by kernel_check_true
private theorem target39608 : target (flat 39608) = 12512 := of_decide_eq_true (by kernel_check_true)

private theorem move39609 : moveTest 39609 = true := by kernel_check_true
private theorem target39609 : target (flat 39609) = 12472 := of_decide_eq_true (by kernel_check_true)

private theorem move39610 : moveTest 39610 = true := by kernel_check_true
private theorem target39610 : target (flat 39610) = 12469 := of_decide_eq_true (by kernel_check_true)

private theorem move39611 : moveTest 39611 = true := by kernel_check_true
private theorem target39611 : target (flat 39611) = 12471 := of_decide_eq_true (by kernel_check_true)

private theorem move39612 : moveTest 39612 = true := by kernel_check_true
private theorem target39612 : target (flat 39612) = 12471 := of_decide_eq_true (by kernel_check_true)

private theorem move39613 : moveTest 39613 = true := by kernel_check_true
private theorem target39613 : target (flat 39613) = 12477 := of_decide_eq_true (by kernel_check_true)

private theorem move39614 : moveTest 39614 = true := by kernel_check_true
private theorem target39614 : target (flat 39614) = 12484 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 39607 ≤ a) (hi : a < 39615) :
    CheckedAddress a := by
  have choice : a = 39607 ∨ a = 39608 ∨ a = 39609 ∨ a = 39610 ∨ a = 39611 ∨ a = 39612 ∨ a = 39613 ∨ a = 39614 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target39607]
    exact ⟨move39607, price12512⟩
  · unfold CheckedAddress
    rw [target39608]
    exact ⟨move39608, price12512⟩
  · unfold CheckedAddress
    rw [target39609]
    exact ⟨move39609, price12472⟩
  · unfold CheckedAddress
    rw [target39610]
    exact ⟨move39610, price12469⟩
  · unfold CheckedAddress
    rw [target39611]
    exact ⟨move39611, price12471⟩
  · unfold CheckedAddress
    rw [target39612]
    exact ⟨move39612, price12471⟩
  · unfold CheckedAddress
    rw [target39613]
    exact ⟨move39613, price12477⟩
  · unfold CheckedAddress
    rw [target39614]
    exact ⟨move39614, price12484⟩

end Levine.RankThreeLowCharts.Chart155
