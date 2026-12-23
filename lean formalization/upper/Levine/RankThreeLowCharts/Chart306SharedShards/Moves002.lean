import Levine.RankThreeLowCharts.Chart306SharedShards.Input
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart306
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move59730 : moveTest 59730 = true := by kernel_check_true
private theorem target59730 : target (flat 59730) = 19914 := of_decide_eq_true (by kernel_check_true)

private theorem move59731 : moveTest 59731 = true := by kernel_check_true
private theorem target59731 : target (flat 59731) = 19847 := of_decide_eq_true (by kernel_check_true)

private theorem move59732 : moveTest 59732 = true := by kernel_check_true
private theorem target59732 : target (flat 59732) = 19898 := of_decide_eq_true (by kernel_check_true)

private theorem move59733 : moveTest 59733 = true := by kernel_check_true
private theorem target59733 : target (flat 59733) = 19871 := of_decide_eq_true (by kernel_check_true)

private theorem move59734 : moveTest 59734 = true := by kernel_check_true
private theorem target59734 : target (flat 59734) = 19840 := of_decide_eq_true (by kernel_check_true)

private theorem move59735 : moveTest 59735 = true := by kernel_check_true
private theorem target59735 : target (flat 59735) = 19889 := of_decide_eq_true (by kernel_check_true)

private theorem move59736 : moveTest 59736 = true := by kernel_check_true
private theorem target59736 : target (flat 59736) = 19862 := of_decide_eq_true (by kernel_check_true)

private theorem move59737 : moveTest 59737 = true := by kernel_check_true
private theorem target59737 : target (flat 59737) = 19849 := of_decide_eq_true (by kernel_check_true)

private theorem move59738 : moveTest 59738 = true := by kernel_check_true
private theorem target59738 : target (flat 59738) = 19876 := of_decide_eq_true (by kernel_check_true)

private theorem move59739 : moveTest 59739 = true := by kernel_check_true
private theorem target59739 : target (flat 59739) = 19846 := of_decide_eq_true (by kernel_check_true)

private theorem move59740 : moveTest 59740 = true := by kernel_check_true
private theorem target59740 : target (flat 59740) = 19897 := of_decide_eq_true (by kernel_check_true)

private theorem move59741 : moveTest 59741 = true := by kernel_check_true
private theorem target59741 : target (flat 59741) = 19870 := of_decide_eq_true (by kernel_check_true)

private theorem move59742 : moveTest 59742 = true := by kernel_check_true
private theorem target59742 : target (flat 59742) = 19839 := of_decide_eq_true (by kernel_check_true)

private theorem move59743 : moveTest 59743 = true := by kernel_check_true
private theorem target59743 : target (flat 59743) = 19888 := of_decide_eq_true (by kernel_check_true)

private theorem move59744 : moveTest 59744 = true := by kernel_check_true
private theorem target59744 : target (flat 59744) = 19861 := of_decide_eq_true (by kernel_check_true)

private theorem move59745 : moveTest 59745 = true := by kernel_check_true
private theorem target59745 : target (flat 59745) = 19846 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 59730 ≤ a) (hi : a < 59746) :
    CheckedAddress a := by
  have choice : a = 59730 ∨ a = 59731 ∨ a = 59732 ∨ a = 59733 ∨ a = 59734 ∨ a = 59735 ∨ a = 59736 ∨ a = 59737 ∨ a = 59738 ∨ a = 59739 ∨ a = 59740 ∨ a = 59741 ∨ a = 59742 ∨ a = 59743 ∨ a = 59744 ∨ a = 59745 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target59730]
    exact ⟨move59730, price19914⟩
  · unfold CheckedAddress
    rw [target59731]
    exact ⟨move59731, price19847⟩
  · unfold CheckedAddress
    rw [target59732]
    exact ⟨move59732, price19898⟩
  · unfold CheckedAddress
    rw [target59733]
    exact ⟨move59733, price19871⟩
  · unfold CheckedAddress
    rw [target59734]
    exact ⟨move59734, price19840⟩
  · unfold CheckedAddress
    rw [target59735]
    exact ⟨move59735, price19889⟩
  · unfold CheckedAddress
    rw [target59736]
    exact ⟨move59736, price19862⟩
  · unfold CheckedAddress
    rw [target59737]
    exact ⟨move59737, price19849⟩
  · unfold CheckedAddress
    rw [target59738]
    exact ⟨move59738, price19876⟩
  · unfold CheckedAddress
    rw [target59739]
    exact ⟨move59739, price19846⟩
  · unfold CheckedAddress
    rw [target59740]
    exact ⟨move59740, price19897⟩
  · unfold CheckedAddress
    rw [target59741]
    exact ⟨move59741, price19870⟩
  · unfold CheckedAddress
    rw [target59742]
    exact ⟨move59742, price19839⟩
  · unfold CheckedAddress
    rw [target59743]
    exact ⟨move59743, price19888⟩
  · unfold CheckedAddress
    rw [target59744]
    exact ⟨move59744, price19861⟩
  · unfold CheckedAddress
    rw [target59745]
    exact ⟨move59745, price19846⟩

end Levine.RankThreeLowCharts.Chart306
