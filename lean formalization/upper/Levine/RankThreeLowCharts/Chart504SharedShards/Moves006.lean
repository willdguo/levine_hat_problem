import Levine.RankThreeLowCharts.Chart504SharedShards.Input
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart504
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move79728 : moveTest 79728 = true := by kernel_check_true
private theorem target79728 : target (flat 79728) = 30636 := of_decide_eq_true (by kernel_check_true)

private theorem move79729 : moveTest 79729 = true := by kernel_check_true
private theorem target79729 : target (flat 79729) = 30631 := of_decide_eq_true (by kernel_check_true)

private theorem move79730 : moveTest 79730 = true := by kernel_check_true
private theorem target79730 : target (flat 79730) = 30602 := of_decide_eq_true (by kernel_check_true)

private theorem move79731 : moveTest 79731 = true := by kernel_check_true
private theorem target79731 : target (flat 79731) = 30612 := of_decide_eq_true (by kernel_check_true)

private theorem move79732 : moveTest 79732 = true := by kernel_check_true
private theorem target79732 : target (flat 79732) = 30602 := of_decide_eq_true (by kernel_check_true)

private theorem move79733 : moveTest 79733 = true := by kernel_check_true
private theorem target79733 : target (flat 79733) = 30638 := of_decide_eq_true (by kernel_check_true)

private theorem move79734 : moveTest 79734 = true := by kernel_check_true
private theorem target79734 : target (flat 79734) = 30638 := of_decide_eq_true (by kernel_check_true)

private theorem move79735 : moveTest 79735 = true := by kernel_check_true
private theorem target79735 : target (flat 79735) = 30624 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 79728 ≤ a) (hi : a < 79736) :
    CheckedAddress a := by
  have choice : a = 79728 ∨ a = 79729 ∨ a = 79730 ∨ a = 79731 ∨ a = 79732 ∨ a = 79733 ∨ a = 79734 ∨ a = 79735 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target79728]
    exact ⟨move79728, price30636⟩
  · unfold CheckedAddress
    rw [target79729]
    exact ⟨move79729, price30631⟩
  · unfold CheckedAddress
    rw [target79730]
    exact ⟨move79730, price30602⟩
  · unfold CheckedAddress
    rw [target79731]
    exact ⟨move79731, price30612⟩
  · unfold CheckedAddress
    rw [target79732]
    exact ⟨move79732, price30602⟩
  · unfold CheckedAddress
    rw [target79733]
    exact ⟨move79733, price30638⟩
  · unfold CheckedAddress
    rw [target79734]
    exact ⟨move79734, price30638⟩
  · unfold CheckedAddress
    rw [target79735]
    exact ⟨move79735, price30624⟩

end Levine.RankThreeLowCharts.Chart504
