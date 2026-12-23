import Levine.RankThreeLowCharts.Chart1027SharedShards.Input
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices024

namespace Levine.RankThreeLowCharts.Chart1027
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move104810 : moveTest 104810 = true := by kernel_check_true
private theorem target104810 : target (flat 104810) = 45148 := of_decide_eq_true (by kernel_check_true)

private theorem move104811 : moveTest 104811 = true := by kernel_check_true
private theorem target104811 : target (flat 104811) = 45135 := of_decide_eq_true (by kernel_check_true)

private theorem move104812 : moveTest 104812 = true := by kernel_check_true
private theorem target104812 : target (flat 104812) = 45165 := of_decide_eq_true (by kernel_check_true)

private theorem move104813 : moveTest 104813 = true := by kernel_check_true
private theorem target104813 : target (flat 104813) = 45132 := of_decide_eq_true (by kernel_check_true)

private theorem move104814 : moveTest 104814 = true := by kernel_check_true
private theorem target104814 : target (flat 104814) = 45120 := of_decide_eq_true (by kernel_check_true)

private theorem move104815 : moveTest 104815 = true := by kernel_check_true
private theorem target104815 : target (flat 104815) = 45152 := of_decide_eq_true (by kernel_check_true)

private theorem move104816 : moveTest 104816 = true := by kernel_check_true
private theorem target104816 : target (flat 104816) = 45160 := of_decide_eq_true (by kernel_check_true)

private theorem move104817 : moveTest 104817 = true := by kernel_check_true
private theorem target104817 : target (flat 104817) = 45147 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 104810 ≤ a) (hi : a < 104818) :
    CheckedAddress a := by
  have choice : a = 104810 ∨ a = 104811 ∨ a = 104812 ∨ a = 104813 ∨ a = 104814 ∨ a = 104815 ∨ a = 104816 ∨ a = 104817 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target104810]
    exact ⟨move104810, price45148⟩
  · unfold CheckedAddress
    rw [target104811]
    exact ⟨move104811, price45135⟩
  · unfold CheckedAddress
    rw [target104812]
    exact ⟨move104812, price45165⟩
  · unfold CheckedAddress
    rw [target104813]
    exact ⟨move104813, price45132⟩
  · unfold CheckedAddress
    rw [target104814]
    exact ⟨move104814, price45120⟩
  · unfold CheckedAddress
    rw [target104815]
    exact ⟨move104815, price45152⟩
  · unfold CheckedAddress
    rw [target104816]
    exact ⟨move104816, price45160⟩
  · unfold CheckedAddress
    rw [target104817]
    exact ⟨move104817, price45147⟩

end Levine.RankThreeLowCharts.Chart1027
