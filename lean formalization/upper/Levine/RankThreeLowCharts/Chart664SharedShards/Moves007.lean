import Levine.RankThreeLowCharts.Chart664SharedShards.Input
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices024

namespace Levine.RankThreeLowCharts.Chart664
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89727 : moveTest 89727 = true := by kernel_check_true
private theorem target89727 : target (flat 89727) = 36700 := of_decide_eq_true (by kernel_check_true)

private theorem move89728 : moveTest 89728 = true := by kernel_check_true
private theorem target89728 : target (flat 89728) = 36722 := of_decide_eq_true (by kernel_check_true)

private theorem move89729 : moveTest 89729 = true := by kernel_check_true
private theorem target89729 : target (flat 89729) = 36719 := of_decide_eq_true (by kernel_check_true)

private theorem move89730 : moveTest 89730 = true := by kernel_check_true
private theorem target89730 : target (flat 89730) = 36748 := of_decide_eq_true (by kernel_check_true)

private theorem move89731 : moveTest 89731 = true := by kernel_check_true
private theorem target89731 : target (flat 89731) = 36704 := of_decide_eq_true (by kernel_check_true)

private theorem move89732 : moveTest 89732 = true := by kernel_check_true
private theorem target89732 : target (flat 89732) = 36739 := of_decide_eq_true (by kernel_check_true)

private theorem move89733 : moveTest 89733 = true := by kernel_check_true
private theorem target89733 : target (flat 89733) = 36702 := of_decide_eq_true (by kernel_check_true)

private theorem move89734 : moveTest 89734 = true := by kernel_check_true
private theorem target89734 : target (flat 89734) = 36706 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 89727 ≤ a) (hi : a < 89735) :
    CheckedAddress a := by
  have choice : a = 89727 ∨ a = 89728 ∨ a = 89729 ∨ a = 89730 ∨ a = 89731 ∨ a = 89732 ∨ a = 89733 ∨ a = 89734 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89727]
    exact ⟨move89727, price36700⟩
  · unfold CheckedAddress
    rw [target89728]
    exact ⟨move89728, price36722⟩
  · unfold CheckedAddress
    rw [target89729]
    exact ⟨move89729, price36719⟩
  · unfold CheckedAddress
    rw [target89730]
    exact ⟨move89730, price36748⟩
  · unfold CheckedAddress
    rw [target89731]
    exact ⟨move89731, price36704⟩
  · unfold CheckedAddress
    rw [target89732]
    exact ⟨move89732, price36739⟩
  · unfold CheckedAddress
    rw [target89733]
    exact ⟨move89733, price36702⟩
  · unfold CheckedAddress
    rw [target89734]
    exact ⟨move89734, price36706⟩

end Levine.RankThreeLowCharts.Chart664
