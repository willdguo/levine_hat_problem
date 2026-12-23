import Levine.RankThreeLowCharts.Chart373SharedShards.Input
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart373
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move65539 : moveTest 65539 = true := by kernel_check_true
private theorem target65539 : target (flat 65539) = 22624 := of_decide_eq_true (by kernel_check_true)

private theorem move65540 : moveTest 65540 = true := by kernel_check_true
private theorem target65540 : target (flat 65540) = 22599 := of_decide_eq_true (by kernel_check_true)

private theorem move65541 : moveTest 65541 = true := by kernel_check_true
private theorem target65541 : target (flat 65541) = 22641 := of_decide_eq_true (by kernel_check_true)

private theorem move65542 : moveTest 65542 = true := by kernel_check_true
private theorem target65542 : target (flat 65542) = 22629 := of_decide_eq_true (by kernel_check_true)

private theorem move65543 : moveTest 65543 = true := by kernel_check_true
private theorem target65543 : target (flat 65543) = 22609 := of_decide_eq_true (by kernel_check_true)

private theorem move65544 : moveTest 65544 = true := by kernel_check_true
private theorem target65544 : target (flat 65544) = 22643 := of_decide_eq_true (by kernel_check_true)

private theorem move65545 : moveTest 65545 = true := by kernel_check_true
private theorem target65545 : target (flat 65545) = 22649 := of_decide_eq_true (by kernel_check_true)

private theorem move65546 : moveTest 65546 = true := by kernel_check_true
private theorem target65546 : target (flat 65546) = 22621 := of_decide_eq_true (by kernel_check_true)

private theorem move65547 : moveTest 65547 = true := by kernel_check_true
private theorem target65547 : target (flat 65547) = 22631 := of_decide_eq_true (by kernel_check_true)

private theorem move65548 : moveTest 65548 = true := by kernel_check_true
private theorem target65548 : target (flat 65548) = 22635 := of_decide_eq_true (by kernel_check_true)

private theorem move65549 : moveTest 65549 = true := by kernel_check_true
private theorem target65549 : target (flat 65549) = 22589 := of_decide_eq_true (by kernel_check_true)

private theorem move65550 : moveTest 65550 = true := by kernel_check_true
private theorem target65550 : target (flat 65550) = 22593 := of_decide_eq_true (by kernel_check_true)

private theorem move65551 : moveTest 65551 = true := by kernel_check_true
private theorem target65551 : target (flat 65551) = 22645 := of_decide_eq_true (by kernel_check_true)

private theorem move65552 : moveTest 65552 = true := by kernel_check_true
private theorem target65552 : target (flat 65552) = 22633 := of_decide_eq_true (by kernel_check_true)

private theorem move65553 : moveTest 65553 = true := by kernel_check_true
private theorem target65553 : target (flat 65553) = 22587 := of_decide_eq_true (by kernel_check_true)

private theorem move65554 : moveTest 65554 = true := by kernel_check_true
private theorem target65554 : target (flat 65554) = 22595 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 65539 ≤ a) (hi : a < 65555) :
    CheckedAddress a := by
  have choice : a = 65539 ∨ a = 65540 ∨ a = 65541 ∨ a = 65542 ∨ a = 65543 ∨ a = 65544 ∨ a = 65545 ∨ a = 65546 ∨ a = 65547 ∨ a = 65548 ∨ a = 65549 ∨ a = 65550 ∨ a = 65551 ∨ a = 65552 ∨ a = 65553 ∨ a = 65554 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target65539]
    exact ⟨move65539, price22624⟩
  · unfold CheckedAddress
    rw [target65540]
    exact ⟨move65540, price22599⟩
  · unfold CheckedAddress
    rw [target65541]
    exact ⟨move65541, price22641⟩
  · unfold CheckedAddress
    rw [target65542]
    exact ⟨move65542, price22629⟩
  · unfold CheckedAddress
    rw [target65543]
    exact ⟨move65543, price22609⟩
  · unfold CheckedAddress
    rw [target65544]
    exact ⟨move65544, price22643⟩
  · unfold CheckedAddress
    rw [target65545]
    exact ⟨move65545, price22649⟩
  · unfold CheckedAddress
    rw [target65546]
    exact ⟨move65546, price22621⟩
  · unfold CheckedAddress
    rw [target65547]
    exact ⟨move65547, price22631⟩
  · unfold CheckedAddress
    rw [target65548]
    exact ⟨move65548, price22635⟩
  · unfold CheckedAddress
    rw [target65549]
    exact ⟨move65549, price22589⟩
  · unfold CheckedAddress
    rw [target65550]
    exact ⟨move65550, price22593⟩
  · unfold CheckedAddress
    rw [target65551]
    exact ⟨move65551, price22645⟩
  · unfold CheckedAddress
    rw [target65552]
    exact ⟨move65552, price22633⟩
  · unfold CheckedAddress
    rw [target65553]
    exact ⟨move65553, price22587⟩
  · unfold CheckedAddress
    rw [target65554]
    exact ⟨move65554, price22595⟩

end Levine.RankThreeLowCharts.Chart373
