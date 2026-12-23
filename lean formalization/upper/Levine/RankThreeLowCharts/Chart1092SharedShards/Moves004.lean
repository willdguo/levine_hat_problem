import Levine.RankThreeLowCharts.Chart1092SharedShards.Input
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart1092
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109029 : moveTest 109029 = true := by kernel_check_true
private theorem target109029 : target (flat 109029) = 45827 := of_decide_eq_true (by kernel_check_true)

private theorem move109030 : moveTest 109030 = true := by kernel_check_true
private theorem target109030 : target (flat 109030) = 45828 := of_decide_eq_true (by kernel_check_true)

private theorem move109031 : moveTest 109031 = true := by kernel_check_true
private theorem target109031 : target (flat 109031) = 45829 := of_decide_eq_true (by kernel_check_true)

private theorem move109032 : moveTest 109032 = true := by kernel_check_true
private theorem target109032 : target (flat 109032) = 45818 := of_decide_eq_true (by kernel_check_true)

private theorem move109033 : moveTest 109033 = true := by kernel_check_true
private theorem target109033 : target (flat 109033) = 45815 := of_decide_eq_true (by kernel_check_true)

private theorem move109034 : moveTest 109034 = true := by kernel_check_true
private theorem target109034 : target (flat 109034) = 45795 := of_decide_eq_true (by kernel_check_true)

private theorem move109035 : moveTest 109035 = true := by kernel_check_true
private theorem target109035 : target (flat 109035) = 45797 := of_decide_eq_true (by kernel_check_true)

private theorem move109036 : moveTest 109036 = true := by kernel_check_true
private theorem target109036 : target (flat 109036) = 45833 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 109029 ≤ a) (hi : a < 109037) :
    CheckedAddress a := by
  have choice : a = 109029 ∨ a = 109030 ∨ a = 109031 ∨ a = 109032 ∨ a = 109033 ∨ a = 109034 ∨ a = 109035 ∨ a = 109036 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109029]
    exact ⟨move109029, price45827⟩
  · unfold CheckedAddress
    rw [target109030]
    exact ⟨move109030, price45828⟩
  · unfold CheckedAddress
    rw [target109031]
    exact ⟨move109031, price45829⟩
  · unfold CheckedAddress
    rw [target109032]
    exact ⟨move109032, price45818⟩
  · unfold CheckedAddress
    rw [target109033]
    exact ⟨move109033, price45815⟩
  · unfold CheckedAddress
    rw [target109034]
    exact ⟨move109034, price45795⟩
  · unfold CheckedAddress
    rw [target109035]
    exact ⟨move109035, price45797⟩
  · unfold CheckedAddress
    rw [target109036]
    exact ⟨move109036, price45833⟩

end Levine.RankThreeLowCharts.Chart1092
