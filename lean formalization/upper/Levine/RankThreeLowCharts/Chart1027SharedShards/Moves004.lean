import Levine.RankThreeLowCharts.Chart1027SharedShards.Input
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart1027
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move104802 : moveTest 104802 = true := by kernel_check_true
private theorem target104802 : target (flat 104802) = 45143 := of_decide_eq_true (by kernel_check_true)

private theorem move104803 : moveTest 104803 = true := by kernel_check_true
private theorem target104803 : target (flat 104803) = 45149 := of_decide_eq_true (by kernel_check_true)

private theorem move104804 : moveTest 104804 = true := by kernel_check_true
private theorem target104804 : target (flat 104804) = 45123 := of_decide_eq_true (by kernel_check_true)

private theorem move104805 : moveTest 104805 = true := by kernel_check_true
private theorem target104805 : target (flat 104805) = 45155 := of_decide_eq_true (by kernel_check_true)

private theorem move104806 : moveTest 104806 = true := by kernel_check_true
private theorem target104806 : target (flat 104806) = 45122 := of_decide_eq_true (by kernel_check_true)

private theorem move104807 : moveTest 104807 = true := by kernel_check_true
private theorem target104807 : target (flat 104807) = 45154 := of_decide_eq_true (by kernel_check_true)

private theorem move104808 : moveTest 104808 = true := by kernel_check_true
private theorem target104808 : target (flat 104808) = 45121 := of_decide_eq_true (by kernel_check_true)

private theorem move104809 : moveTest 104809 = true := by kernel_check_true
private theorem target104809 : target (flat 104809) = 45153 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 104802 ≤ a) (hi : a < 104810) :
    CheckedAddress a := by
  have choice : a = 104802 ∨ a = 104803 ∨ a = 104804 ∨ a = 104805 ∨ a = 104806 ∨ a = 104807 ∨ a = 104808 ∨ a = 104809 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target104802]
    exact ⟨move104802, price45143⟩
  · unfold CheckedAddress
    rw [target104803]
    exact ⟨move104803, price45149⟩
  · unfold CheckedAddress
    rw [target104804]
    exact ⟨move104804, price45123⟩
  · unfold CheckedAddress
    rw [target104805]
    exact ⟨move104805, price45155⟩
  · unfold CheckedAddress
    rw [target104806]
    exact ⟨move104806, price45122⟩
  · unfold CheckedAddress
    rw [target104807]
    exact ⟨move104807, price45154⟩
  · unfold CheckedAddress
    rw [target104808]
    exact ⟨move104808, price45121⟩
  · unfold CheckedAddress
    rw [target104809]
    exact ⟨move104809, price45153⟩

end Levine.RankThreeLowCharts.Chart1027
