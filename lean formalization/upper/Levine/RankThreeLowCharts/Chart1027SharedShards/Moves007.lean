import Levine.RankThreeLowCharts.Chart1027SharedShards.Input
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices027

namespace Levine.RankThreeLowCharts.Chart1027
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move104826 : moveTest 104826 = true := by kernel_check_true
private theorem target104826 : target (flat 104826) = 45153 := of_decide_eq_true (by kernel_check_true)

private theorem move104827 : moveTest 104827 = true := by kernel_check_true
private theorem target104827 : target (flat 104827) = 45148 := of_decide_eq_true (by kernel_check_true)

private theorem move104828 : moveTest 104828 = true := by kernel_check_true
private theorem target104828 : target (flat 104828) = 45141 := of_decide_eq_true (by kernel_check_true)

private theorem move104829 : moveTest 104829 = true := by kernel_check_true
private theorem target104829 : target (flat 104829) = 45139 := of_decide_eq_true (by kernel_check_true)

private theorem move104830 : moveTest 104830 = true := by kernel_check_true
private theorem target104830 : target (flat 104830) = 45117 := of_decide_eq_true (by kernel_check_true)

private theorem move104831 : moveTest 104831 = true := by kernel_check_true
private theorem target104831 : target (flat 104831) = 45150 := of_decide_eq_true (by kernel_check_true)

private theorem move104832 : moveTest 104832 = true := by kernel_check_true
private theorem target104832 : target (flat 104832) = 45139 := of_decide_eq_true (by kernel_check_true)

private theorem move104833 : moveTest 104833 = true := by kernel_check_true
private theorem target104833 : target (flat 104833) = 45170 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 104826 ≤ a) (hi : a < 104834) :
    CheckedAddress a := by
  have choice : a = 104826 ∨ a = 104827 ∨ a = 104828 ∨ a = 104829 ∨ a = 104830 ∨ a = 104831 ∨ a = 104832 ∨ a = 104833 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target104826]
    exact ⟨move104826, price45153⟩
  · unfold CheckedAddress
    rw [target104827]
    exact ⟨move104827, price45148⟩
  · unfold CheckedAddress
    rw [target104828]
    exact ⟨move104828, price45141⟩
  · unfold CheckedAddress
    rw [target104829]
    exact ⟨move104829, price45139⟩
  · unfold CheckedAddress
    rw [target104830]
    exact ⟨move104830, price45117⟩
  · unfold CheckedAddress
    rw [target104831]
    exact ⟨move104831, price45150⟩
  · unfold CheckedAddress
    rw [target104832]
    exact ⟨move104832, price45139⟩
  · unfold CheckedAddress
    rw [target104833]
    exact ⟨move104833, price45170⟩

end Levine.RankThreeLowCharts.Chart1027
