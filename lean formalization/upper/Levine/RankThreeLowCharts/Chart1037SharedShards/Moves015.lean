import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106727 : moveTest 106727 = true := by kernel_check_true
private theorem target106727 : target (flat 106727) = 45344 := of_decide_eq_true (by kernel_check_true)

private theorem move106728 : moveTest 106728 = true := by kernel_check_true
private theorem target106728 : target (flat 106728) = 45345 := of_decide_eq_true (by kernel_check_true)

private theorem move106729 : moveTest 106729 = true := by kernel_check_true
private theorem target106729 : target (flat 106729) = 45345 := of_decide_eq_true (by kernel_check_true)

private theorem move106730 : moveTest 106730 = true := by kernel_check_true
private theorem target106730 : target (flat 106730) = 45335 := of_decide_eq_true (by kernel_check_true)

private theorem move106731 : moveTest 106731 = true := by kernel_check_true
private theorem target106731 : target (flat 106731) = 45345 := of_decide_eq_true (by kernel_check_true)

private theorem move106732 : moveTest 106732 = true := by kernel_check_true
private theorem target106732 : target (flat 106732) = 45340 := of_decide_eq_true (by kernel_check_true)

private theorem move106733 : moveTest 106733 = true := by kernel_check_true
private theorem target106733 : target (flat 106733) = 45332 := of_decide_eq_true (by kernel_check_true)

private theorem move106734 : moveTest 106734 = true := by kernel_check_true
private theorem target106734 : target (flat 106734) = 45327 := of_decide_eq_true (by kernel_check_true)

theorem moves15 (a : ℕ) (lo : 106727 ≤ a) (hi : a < 106735) :
    CheckedAddress a := by
  have choice : a = 106727 ∨ a = 106728 ∨ a = 106729 ∨ a = 106730 ∨ a = 106731 ∨ a = 106732 ∨ a = 106733 ∨ a = 106734 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106727]
    exact ⟨move106727, price45344⟩
  · unfold CheckedAddress
    rw [target106728]
    exact ⟨move106728, price45345⟩
  · unfold CheckedAddress
    rw [target106729]
    exact ⟨move106729, price45345⟩
  · unfold CheckedAddress
    rw [target106730]
    exact ⟨move106730, price45335⟩
  · unfold CheckedAddress
    rw [target106731]
    exact ⟨move106731, price45345⟩
  · unfold CheckedAddress
    rw [target106732]
    exact ⟨move106732, price45340⟩
  · unfold CheckedAddress
    rw [target106733]
    exact ⟨move106733, price45332⟩
  · unfold CheckedAddress
    rw [target106734]
    exact ⟨move106734, price45327⟩

end Levine.RankThreeLowCharts.Chart1037
