import Levine.RankThreeLowCharts.Chart637SharedShards.Input
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart637
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88733 : moveTest 88733 = true := by kernel_check_true
private theorem target88733 : target (flat 88733) = 36187 := of_decide_eq_true (by kernel_check_true)

private theorem move88734 : moveTest 88734 = true := by kernel_check_true
private theorem target88734 : target (flat 88734) = 36197 := of_decide_eq_true (by kernel_check_true)

private theorem move88735 : moveTest 88735 = true := by kernel_check_true
private theorem target88735 : target (flat 88735) = 36129 := of_decide_eq_true (by kernel_check_true)

private theorem move88736 : moveTest 88736 = true := by kernel_check_true
private theorem target88736 : target (flat 88736) = 36197 := of_decide_eq_true (by kernel_check_true)

private theorem move88737 : moveTest 88737 = true := by kernel_check_true
private theorem target88737 : target (flat 88737) = 36211 := of_decide_eq_true (by kernel_check_true)

private theorem move88738 : moveTest 88738 = true := by kernel_check_true
private theorem target88738 : target (flat 88738) = 36193 := of_decide_eq_true (by kernel_check_true)

private theorem move88739 : moveTest 88739 = true := by kernel_check_true
private theorem target88739 : target (flat 88739) = 36199 := of_decide_eq_true (by kernel_check_true)

private theorem move88740 : moveTest 88740 = true := by kernel_check_true
private theorem target88740 : target (flat 88740) = 36159 := of_decide_eq_true (by kernel_check_true)

private theorem move88741 : moveTest 88741 = true := by kernel_check_true
private theorem target88741 : target (flat 88741) = 36203 := of_decide_eq_true (by kernel_check_true)

private theorem move88742 : moveTest 88742 = true := by kernel_check_true
private theorem target88742 : target (flat 88742) = 36216 := of_decide_eq_true (by kernel_check_true)

private theorem move88743 : moveTest 88743 = true := by kernel_check_true
private theorem target88743 : target (flat 88743) = 36200 := of_decide_eq_true (by kernel_check_true)

private theorem move88744 : moveTest 88744 = true := by kernel_check_true
private theorem target88744 : target (flat 88744) = 36203 := of_decide_eq_true (by kernel_check_true)

private theorem move88745 : moveTest 88745 = true := by kernel_check_true
private theorem target88745 : target (flat 88745) = 36159 := of_decide_eq_true (by kernel_check_true)

private theorem move88746 : moveTest 88746 = true := by kernel_check_true
private theorem target88746 : target (flat 88746) = 36160 := of_decide_eq_true (by kernel_check_true)

private theorem move88747 : moveTest 88747 = true := by kernel_check_true
private theorem target88747 : target (flat 88747) = 36204 := of_decide_eq_true (by kernel_check_true)

private theorem move88748 : moveTest 88748 = true := by kernel_check_true
private theorem target88748 : target (flat 88748) = 36199 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 88733 ≤ a) (hi : a < 88749) :
    CheckedAddress a := by
  have choice : a = 88733 ∨ a = 88734 ∨ a = 88735 ∨ a = 88736 ∨ a = 88737 ∨ a = 88738 ∨ a = 88739 ∨ a = 88740 ∨ a = 88741 ∨ a = 88742 ∨ a = 88743 ∨ a = 88744 ∨ a = 88745 ∨ a = 88746 ∨ a = 88747 ∨ a = 88748 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88733]
    exact ⟨move88733, price36187⟩
  · unfold CheckedAddress
    rw [target88734]
    exact ⟨move88734, price36197⟩
  · unfold CheckedAddress
    rw [target88735]
    exact ⟨move88735, price36129⟩
  · unfold CheckedAddress
    rw [target88736]
    exact ⟨move88736, price36197⟩
  · unfold CheckedAddress
    rw [target88737]
    exact ⟨move88737, price36211⟩
  · unfold CheckedAddress
    rw [target88738]
    exact ⟨move88738, price36193⟩
  · unfold CheckedAddress
    rw [target88739]
    exact ⟨move88739, price36199⟩
  · unfold CheckedAddress
    rw [target88740]
    exact ⟨move88740, price36159⟩
  · unfold CheckedAddress
    rw [target88741]
    exact ⟨move88741, price36203⟩
  · unfold CheckedAddress
    rw [target88742]
    exact ⟨move88742, price36216⟩
  · unfold CheckedAddress
    rw [target88743]
    exact ⟨move88743, price36200⟩
  · unfold CheckedAddress
    rw [target88744]
    exact ⟨move88744, price36203⟩
  · unfold CheckedAddress
    rw [target88745]
    exact ⟨move88745, price36159⟩
  · unfold CheckedAddress
    rw [target88746]
    exact ⟨move88746, price36160⟩
  · unfold CheckedAddress
    rw [target88747]
    exact ⟨move88747, price36204⟩
  · unfold CheckedAddress
    rw [target88748]
    exact ⟨move88748, price36199⟩

end Levine.RankThreeLowCharts.Chart637
