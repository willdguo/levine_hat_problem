import Levine.RankThreeLowCharts.Chart576SharedShards.Input
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart576
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move85731 : moveTest 85731 = true := by kernel_check_true
private theorem target85731 : target (flat 85731) = 34476 := of_decide_eq_true (by kernel_check_true)

private theorem move85732 : moveTest 85732 = true := by kernel_check_true
private theorem target85732 : target (flat 85732) = 34466 := of_decide_eq_true (by kernel_check_true)

private theorem move85733 : moveTest 85733 = true := by kernel_check_true
private theorem target85733 : target (flat 85733) = 34478 := of_decide_eq_true (by kernel_check_true)

private theorem move85734 : moveTest 85734 = true := by kernel_check_true
private theorem target85734 : target (flat 85734) = 34477 := of_decide_eq_true (by kernel_check_true)

private theorem move85735 : moveTest 85735 = true := by kernel_check_true
private theorem target85735 : target (flat 85735) = 34497 := of_decide_eq_true (by kernel_check_true)

private theorem move85736 : moveTest 85736 = true := by kernel_check_true
private theorem target85736 : target (flat 85736) = 34471 := of_decide_eq_true (by kernel_check_true)

private theorem move85737 : moveTest 85737 = true := by kernel_check_true
private theorem target85737 : target (flat 85737) = 34487 := of_decide_eq_true (by kernel_check_true)

private theorem move85738 : moveTest 85738 = true := by kernel_check_true
private theorem target85738 : target (flat 85738) = 34520 := of_decide_eq_true (by kernel_check_true)

private theorem move85739 : moveTest 85739 = true := by kernel_check_true
private theorem target85739 : target (flat 85739) = 34518 := of_decide_eq_true (by kernel_check_true)

private theorem move85740 : moveTest 85740 = true := by kernel_check_true
private theorem target85740 : target (flat 85740) = 34522 := of_decide_eq_true (by kernel_check_true)

private theorem move85741 : moveTest 85741 = true := by kernel_check_true
private theorem target85741 : target (flat 85741) = 34481 := of_decide_eq_true (by kernel_check_true)

private theorem move85742 : moveTest 85742 = true := by kernel_check_true
private theorem target85742 : target (flat 85742) = 34480 := of_decide_eq_true (by kernel_check_true)

private theorem move85743 : moveTest 85743 = true := by kernel_check_true
private theorem target85743 : target (flat 85743) = 34467 := of_decide_eq_true (by kernel_check_true)

private theorem move85744 : moveTest 85744 = true := by kernel_check_true
private theorem target85744 : target (flat 85744) = 34490 := of_decide_eq_true (by kernel_check_true)

private theorem move85745 : moveTest 85745 = true := by kernel_check_true
private theorem target85745 : target (flat 85745) = 34484 := of_decide_eq_true (by kernel_check_true)

private theorem move85746 : moveTest 85746 = true := by kernel_check_true
private theorem target85746 : target (flat 85746) = 34525 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 85731 ≤ a) (hi : a < 85747) :
    CheckedAddress a := by
  have choice : a = 85731 ∨ a = 85732 ∨ a = 85733 ∨ a = 85734 ∨ a = 85735 ∨ a = 85736 ∨ a = 85737 ∨ a = 85738 ∨ a = 85739 ∨ a = 85740 ∨ a = 85741 ∨ a = 85742 ∨ a = 85743 ∨ a = 85744 ∨ a = 85745 ∨ a = 85746 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target85731]
    exact ⟨move85731, price34476⟩
  · unfold CheckedAddress
    rw [target85732]
    exact ⟨move85732, price34466⟩
  · unfold CheckedAddress
    rw [target85733]
    exact ⟨move85733, price34478⟩
  · unfold CheckedAddress
    rw [target85734]
    exact ⟨move85734, price34477⟩
  · unfold CheckedAddress
    rw [target85735]
    exact ⟨move85735, price34497⟩
  · unfold CheckedAddress
    rw [target85736]
    exact ⟨move85736, price34471⟩
  · unfold CheckedAddress
    rw [target85737]
    exact ⟨move85737, price34487⟩
  · unfold CheckedAddress
    rw [target85738]
    exact ⟨move85738, price34520⟩
  · unfold CheckedAddress
    rw [target85739]
    exact ⟨move85739, price34518⟩
  · unfold CheckedAddress
    rw [target85740]
    exact ⟨move85740, price34522⟩
  · unfold CheckedAddress
    rw [target85741]
    exact ⟨move85741, price34481⟩
  · unfold CheckedAddress
    rw [target85742]
    exact ⟨move85742, price34480⟩
  · unfold CheckedAddress
    rw [target85743]
    exact ⟨move85743, price34467⟩
  · unfold CheckedAddress
    rw [target85744]
    exact ⟨move85744, price34490⟩
  · unfold CheckedAddress
    rw [target85745]
    exact ⟨move85745, price34484⟩
  · unfold CheckedAddress
    rw [target85746]
    exact ⟨move85746, price34525⟩

end Levine.RankThreeLowCharts.Chart576
