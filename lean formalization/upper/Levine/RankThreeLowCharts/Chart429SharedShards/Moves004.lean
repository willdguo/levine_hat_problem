import Levine.RankThreeLowCharts.Chart429SharedShards.Input
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart429
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68731 : moveTest 68731 = true := by kernel_check_true
private theorem target68731 : target (flat 68731) = 24149 := of_decide_eq_true (by kernel_check_true)

private theorem move68732 : moveTest 68732 = true := by kernel_check_true
private theorem target68732 : target (flat 68732) = 24172 := of_decide_eq_true (by kernel_check_true)

private theorem move68733 : moveTest 68733 = true := by kernel_check_true
private theorem target68733 : target (flat 68733) = 24155 := of_decide_eq_true (by kernel_check_true)

private theorem move68734 : moveTest 68734 = true := by kernel_check_true
private theorem target68734 : target (flat 68734) = 24125 := of_decide_eq_true (by kernel_check_true)

private theorem move68735 : moveTest 68735 = true := by kernel_check_true
private theorem target68735 : target (flat 68735) = 24151 := of_decide_eq_true (by kernel_check_true)

private theorem move68736 : moveTest 68736 = true := by kernel_check_true
private theorem target68736 : target (flat 68736) = 24128 := of_decide_eq_true (by kernel_check_true)

private theorem move68737 : moveTest 68737 = true := by kernel_check_true
private theorem target68737 : target (flat 68737) = 24115 := of_decide_eq_true (by kernel_check_true)

private theorem move68738 : moveTest 68738 = true := by kernel_check_true
private theorem target68738 : target (flat 68738) = 24179 := of_decide_eq_true (by kernel_check_true)

private theorem move68739 : moveTest 68739 = true := by kernel_check_true
private theorem target68739 : target (flat 68739) = 24152 := of_decide_eq_true (by kernel_check_true)

private theorem move68740 : moveTest 68740 = true := by kernel_check_true
private theorem target68740 : target (flat 68740) = 24176 := of_decide_eq_true (by kernel_check_true)

private theorem move68741 : moveTest 68741 = true := by kernel_check_true
private theorem target68741 : target (flat 68741) = 24178 := of_decide_eq_true (by kernel_check_true)

private theorem move68742 : moveTest 68742 = true := by kernel_check_true
private theorem target68742 : target (flat 68742) = 24186 := of_decide_eq_true (by kernel_check_true)

private theorem move68743 : moveTest 68743 = true := by kernel_check_true
private theorem target68743 : target (flat 68743) = 24188 := of_decide_eq_true (by kernel_check_true)

private theorem move68744 : moveTest 68744 = true := by kernel_check_true
private theorem target68744 : target (flat 68744) = 24192 := of_decide_eq_true (by kernel_check_true)

private theorem move68745 : moveTest 68745 = true := by kernel_check_true
private theorem target68745 : target (flat 68745) = 24183 := of_decide_eq_true (by kernel_check_true)

private theorem move68746 : moveTest 68746 = true := by kernel_check_true
private theorem target68746 : target (flat 68746) = 24150 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 68731 ≤ a) (hi : a < 68747) :
    CheckedAddress a := by
  have choice : a = 68731 ∨ a = 68732 ∨ a = 68733 ∨ a = 68734 ∨ a = 68735 ∨ a = 68736 ∨ a = 68737 ∨ a = 68738 ∨ a = 68739 ∨ a = 68740 ∨ a = 68741 ∨ a = 68742 ∨ a = 68743 ∨ a = 68744 ∨ a = 68745 ∨ a = 68746 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68731]
    exact ⟨move68731, price24149⟩
  · unfold CheckedAddress
    rw [target68732]
    exact ⟨move68732, price24172⟩
  · unfold CheckedAddress
    rw [target68733]
    exact ⟨move68733, price24155⟩
  · unfold CheckedAddress
    rw [target68734]
    exact ⟨move68734, price24125⟩
  · unfold CheckedAddress
    rw [target68735]
    exact ⟨move68735, price24151⟩
  · unfold CheckedAddress
    rw [target68736]
    exact ⟨move68736, price24128⟩
  · unfold CheckedAddress
    rw [target68737]
    exact ⟨move68737, price24115⟩
  · unfold CheckedAddress
    rw [target68738]
    exact ⟨move68738, price24179⟩
  · unfold CheckedAddress
    rw [target68739]
    exact ⟨move68739, price24152⟩
  · unfold CheckedAddress
    rw [target68740]
    exact ⟨move68740, price24176⟩
  · unfold CheckedAddress
    rw [target68741]
    exact ⟨move68741, price24178⟩
  · unfold CheckedAddress
    rw [target68742]
    exact ⟨move68742, price24186⟩
  · unfold CheckedAddress
    rw [target68743]
    exact ⟨move68743, price24188⟩
  · unfold CheckedAddress
    rw [target68744]
    exact ⟨move68744, price24192⟩
  · unfold CheckedAddress
    rw [target68745]
    exact ⟨move68745, price24183⟩
  · unfold CheckedAddress
    rw [target68746]
    exact ⟨move68746, price24150⟩

end Levine.RankThreeLowCharts.Chart429
