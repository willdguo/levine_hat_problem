import Levine.RankThreeLowCharts.Chart286SharedShards.Input
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart286
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57681 : moveTest 57681 = true := by kernel_check_true
private theorem target57681 : target (flat 57681) = 19054 := of_decide_eq_true (by kernel_check_true)

private theorem move57682 : moveTest 57682 = true := by kernel_check_true
private theorem target57682 : target (flat 57682) = 19054 := of_decide_eq_true (by kernel_check_true)

private theorem move57683 : moveTest 57683 = true := by kernel_check_true
private theorem target57683 : target (flat 57683) = 19062 := of_decide_eq_true (by kernel_check_true)

private theorem move57684 : moveTest 57684 = true := by kernel_check_true
private theorem target57684 : target (flat 57684) = 19049 := of_decide_eq_true (by kernel_check_true)

private theorem move57685 : moveTest 57685 = true := by kernel_check_true
private theorem target57685 : target (flat 57685) = 19062 := of_decide_eq_true (by kernel_check_true)

private theorem move57686 : moveTest 57686 = true := by kernel_check_true
private theorem target57686 : target (flat 57686) = 19049 := of_decide_eq_true (by kernel_check_true)

private theorem move57687 : moveTest 57687 = true := by kernel_check_true
private theorem target57687 : target (flat 57687) = 19081 := of_decide_eq_true (by kernel_check_true)

private theorem move57688 : moveTest 57688 = true := by kernel_check_true
private theorem target57688 : target (flat 57688) = 19081 := of_decide_eq_true (by kernel_check_true)

private theorem move57689 : moveTest 57689 = true := by kernel_check_true
private theorem target57689 : target (flat 57689) = 19042 := of_decide_eq_true (by kernel_check_true)

private theorem move57690 : moveTest 57690 = true := by kernel_check_true
private theorem target57690 : target (flat 57690) = 19042 := of_decide_eq_true (by kernel_check_true)

private theorem move57691 : moveTest 57691 = true := by kernel_check_true
private theorem target57691 : target (flat 57691) = 19042 := of_decide_eq_true (by kernel_check_true)

private theorem move57692 : moveTest 57692 = true := by kernel_check_true
private theorem target57692 : target (flat 57692) = 19042 := of_decide_eq_true (by kernel_check_true)

private theorem move57693 : moveTest 57693 = true := by kernel_check_true
private theorem target57693 : target (flat 57693) = 19060 := of_decide_eq_true (by kernel_check_true)

private theorem move57694 : moveTest 57694 = true := by kernel_check_true
private theorem target57694 : target (flat 57694) = 19060 := of_decide_eq_true (by kernel_check_true)

private theorem move57695 : moveTest 57695 = true := by kernel_check_true
private theorem target57695 : target (flat 57695) = 19060 := of_decide_eq_true (by kernel_check_true)

private theorem move57696 : moveTest 57696 = true := by kernel_check_true
private theorem target57696 : target (flat 57696) = 19060 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 57681 ≤ a) (hi : a < 57697) :
    CheckedAddress a := by
  have choice : a = 57681 ∨ a = 57682 ∨ a = 57683 ∨ a = 57684 ∨ a = 57685 ∨ a = 57686 ∨ a = 57687 ∨ a = 57688 ∨ a = 57689 ∨ a = 57690 ∨ a = 57691 ∨ a = 57692 ∨ a = 57693 ∨ a = 57694 ∨ a = 57695 ∨ a = 57696 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57681]
    exact ⟨move57681, price19054⟩
  · unfold CheckedAddress
    rw [target57682]
    exact ⟨move57682, price19054⟩
  · unfold CheckedAddress
    rw [target57683]
    exact ⟨move57683, price19062⟩
  · unfold CheckedAddress
    rw [target57684]
    exact ⟨move57684, price19049⟩
  · unfold CheckedAddress
    rw [target57685]
    exact ⟨move57685, price19062⟩
  · unfold CheckedAddress
    rw [target57686]
    exact ⟨move57686, price19049⟩
  · unfold CheckedAddress
    rw [target57687]
    exact ⟨move57687, price19081⟩
  · unfold CheckedAddress
    rw [target57688]
    exact ⟨move57688, price19081⟩
  · unfold CheckedAddress
    rw [target57689]
    exact ⟨move57689, price19042⟩
  · unfold CheckedAddress
    rw [target57690]
    exact ⟨move57690, price19042⟩
  · unfold CheckedAddress
    rw [target57691]
    exact ⟨move57691, price19042⟩
  · unfold CheckedAddress
    rw [target57692]
    exact ⟨move57692, price19042⟩
  · unfold CheckedAddress
    rw [target57693]
    exact ⟨move57693, price19060⟩
  · unfold CheckedAddress
    rw [target57694]
    exact ⟨move57694, price19060⟩
  · unfold CheckedAddress
    rw [target57695]
    exact ⟨move57695, price19060⟩
  · unfold CheckedAddress
    rw [target57696]
    exact ⟨move57696, price19060⟩

end Levine.RankThreeLowCharts.Chart286
