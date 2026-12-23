import Levine.RankThreeLowCharts.Chart239SharedShards.Input
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart239
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48600 : moveTest 48600 = true := by kernel_check_true
private theorem target48600 : target (flat 48600) = 17006 := of_decide_eq_true (by kernel_check_true)

private theorem move48601 : moveTest 48601 = true := by kernel_check_true
private theorem target48601 : target (flat 48601) = 16949 := of_decide_eq_true (by kernel_check_true)

private theorem move48602 : moveTest 48602 = true := by kernel_check_true
private theorem target48602 : target (flat 48602) = 16963 := of_decide_eq_true (by kernel_check_true)

private theorem move48603 : moveTest 48603 = true := by kernel_check_true
private theorem target48603 : target (flat 48603) = 16986 := of_decide_eq_true (by kernel_check_true)

private theorem move48604 : moveTest 48604 = true := by kernel_check_true
private theorem target48604 : target (flat 48604) = 17003 := of_decide_eq_true (by kernel_check_true)

private theorem move48605 : moveTest 48605 = true := by kernel_check_true
private theorem target48605 : target (flat 48605) = 17000 := of_decide_eq_true (by kernel_check_true)

private theorem move48606 : moveTest 48606 = true := by kernel_check_true
private theorem target48606 : target (flat 48606) = 16967 := of_decide_eq_true (by kernel_check_true)

private theorem move48607 : moveTest 48607 = true := by kernel_check_true
private theorem target48607 : target (flat 48607) = 16960 := of_decide_eq_true (by kernel_check_true)

private theorem move48608 : moveTest 48608 = true := by kernel_check_true
private theorem target48608 : target (flat 48608) = 16962 := of_decide_eq_true (by kernel_check_true)

private theorem move48609 : moveTest 48609 = true := by kernel_check_true
private theorem target48609 : target (flat 48609) = 16945 := of_decide_eq_true (by kernel_check_true)

private theorem move48610 : moveTest 48610 = true := by kernel_check_true
private theorem target48610 : target (flat 48610) = 16962 := of_decide_eq_true (by kernel_check_true)

private theorem move48611 : moveTest 48611 = true := by kernel_check_true
private theorem target48611 : target (flat 48611) = 16933 := of_decide_eq_true (by kernel_check_true)

private theorem move48612 : moveTest 48612 = true := by kernel_check_true
private theorem target48612 : target (flat 48612) = 16945 := of_decide_eq_true (by kernel_check_true)

private theorem move48613 : moveTest 48613 = true := by kernel_check_true
private theorem target48613 : target (flat 48613) = 16959 := of_decide_eq_true (by kernel_check_true)

private theorem move48614 : moveTest 48614 = true := by kernel_check_true
private theorem target48614 : target (flat 48614) = 16959 := of_decide_eq_true (by kernel_check_true)

private theorem move48615 : moveTest 48615 = true := by kernel_check_true
private theorem target48615 : target (flat 48615) = 16946 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 48600 ≤ a) (hi : a < 48616) :
    CheckedAddress a := by
  have choice : a = 48600 ∨ a = 48601 ∨ a = 48602 ∨ a = 48603 ∨ a = 48604 ∨ a = 48605 ∨ a = 48606 ∨ a = 48607 ∨ a = 48608 ∨ a = 48609 ∨ a = 48610 ∨ a = 48611 ∨ a = 48612 ∨ a = 48613 ∨ a = 48614 ∨ a = 48615 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48600]
    exact ⟨move48600, price17006⟩
  · unfold CheckedAddress
    rw [target48601]
    exact ⟨move48601, price16949⟩
  · unfold CheckedAddress
    rw [target48602]
    exact ⟨move48602, price16963⟩
  · unfold CheckedAddress
    rw [target48603]
    exact ⟨move48603, price16986⟩
  · unfold CheckedAddress
    rw [target48604]
    exact ⟨move48604, price17003⟩
  · unfold CheckedAddress
    rw [target48605]
    exact ⟨move48605, price17000⟩
  · unfold CheckedAddress
    rw [target48606]
    exact ⟨move48606, price16967⟩
  · unfold CheckedAddress
    rw [target48607]
    exact ⟨move48607, price16960⟩
  · unfold CheckedAddress
    rw [target48608]
    exact ⟨move48608, price16962⟩
  · unfold CheckedAddress
    rw [target48609]
    exact ⟨move48609, price16945⟩
  · unfold CheckedAddress
    rw [target48610]
    exact ⟨move48610, price16962⟩
  · unfold CheckedAddress
    rw [target48611]
    exact ⟨move48611, price16933⟩
  · unfold CheckedAddress
    rw [target48612]
    exact ⟨move48612, price16945⟩
  · unfold CheckedAddress
    rw [target48613]
    exact ⟨move48613, price16959⟩
  · unfold CheckedAddress
    rw [target48614]
    exact ⟨move48614, price16959⟩
  · unfold CheckedAddress
    rw [target48615]
    exact ⟨move48615, price16946⟩

end Levine.RankThreeLowCharts.Chart239
