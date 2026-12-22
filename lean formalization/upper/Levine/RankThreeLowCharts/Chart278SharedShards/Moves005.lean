import Levine.RankThreeLowCharts.Chart278SharedShards.Input
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart278
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56807 : moveTest 56807 = true := by kernel_check_true
private theorem target56807 : target (flat 56807) = 18842 := of_decide_eq_true (by kernel_check_true)

private theorem move56808 : moveTest 56808 = true := by kernel_check_true
private theorem target56808 : target (flat 56808) = 18841 := of_decide_eq_true (by kernel_check_true)

private theorem move56809 : moveTest 56809 = true := by kernel_check_true
private theorem target56809 : target (flat 56809) = 18825 := of_decide_eq_true (by kernel_check_true)

private theorem move56810 : moveTest 56810 = true := by kernel_check_true
private theorem target56810 : target (flat 56810) = 18849 := of_decide_eq_true (by kernel_check_true)

private theorem move56811 : moveTest 56811 = true := by kernel_check_true
private theorem target56811 : target (flat 56811) = 18827 := of_decide_eq_true (by kernel_check_true)

private theorem move56812 : moveTest 56812 = true := by kernel_check_true
private theorem target56812 : target (flat 56812) = 18830 := of_decide_eq_true (by kernel_check_true)

private theorem move56813 : moveTest 56813 = true := by kernel_check_true
private theorem target56813 : target (flat 56813) = 18824 := of_decide_eq_true (by kernel_check_true)

private theorem move56814 : moveTest 56814 = true := by kernel_check_true
private theorem target56814 : target (flat 56814) = 18828 := of_decide_eq_true (by kernel_check_true)


theorem moves5 (a : ℕ) (lo : 56807 ≤ a) (hi : a < 56815) :
    CheckedAddress a := by
  have choice : a = 56807 ∨ a = 56808 ∨ a = 56809 ∨ a = 56810 ∨ a = 56811 ∨ a = 56812 ∨ a = 56813 ∨ a = 56814 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56807]
    exact ⟨move56807, price18842⟩
  · unfold CheckedAddress
    rw [target56808]
    exact ⟨move56808, price18841⟩
  · unfold CheckedAddress
    rw [target56809]
    exact ⟨move56809, price18825⟩
  · unfold CheckedAddress
    rw [target56810]
    exact ⟨move56810, price18849⟩
  · unfold CheckedAddress
    rw [target56811]
    exact ⟨move56811, price18827⟩
  · unfold CheckedAddress
    rw [target56812]
    exact ⟨move56812, price18830⟩
  · unfold CheckedAddress
    rw [target56813]
    exact ⟨move56813, price18824⟩
  · unfold CheckedAddress
    rw [target56814]
    exact ⟨move56814, price18828⟩

end Levine.RankThreeLowCharts.Chart278
