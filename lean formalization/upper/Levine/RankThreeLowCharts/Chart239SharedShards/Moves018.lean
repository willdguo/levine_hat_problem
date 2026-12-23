import Levine.RankThreeLowCharts.Chart239SharedShards.Input
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart239
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48680 : moveTest 48680 = true := by kernel_check_true
private theorem target48680 : target (flat 48680) = 16955 := of_decide_eq_true (by kernel_check_true)

private theorem move48681 : moveTest 48681 = true := by kernel_check_true
private theorem target48681 : target (flat 48681) = 16975 := of_decide_eq_true (by kernel_check_true)

private theorem move48682 : moveTest 48682 = true := by kernel_check_true
private theorem target48682 : target (flat 48682) = 16995 := of_decide_eq_true (by kernel_check_true)

private theorem move48683 : moveTest 48683 = true := by kernel_check_true
private theorem target48683 : target (flat 48683) = 16999 := of_decide_eq_true (by kernel_check_true)

private theorem move48684 : moveTest 48684 = true := by kernel_check_true
private theorem target48684 : target (flat 48684) = 17011 := of_decide_eq_true (by kernel_check_true)

private theorem move48685 : moveTest 48685 = true := by kernel_check_true
private theorem target48685 : target (flat 48685) = 16999 := of_decide_eq_true (by kernel_check_true)

private theorem move48686 : moveTest 48686 = true := by kernel_check_true
private theorem target48686 : target (flat 48686) = 16999 := of_decide_eq_true (by kernel_check_true)

private theorem move48687 : moveTest 48687 = true := by kernel_check_true
private theorem target48687 : target (flat 48687) = 17011 := of_decide_eq_true (by kernel_check_true)

private theorem move48688 : moveTest 48688 = true := by kernel_check_true
private theorem target48688 : target (flat 48688) = 16999 := of_decide_eq_true (by kernel_check_true)

private theorem move48689 : moveTest 48689 = true := by kernel_check_true
private theorem target48689 : target (flat 48689) = 16986 := of_decide_eq_true (by kernel_check_true)

private theorem move48690 : moveTest 48690 = true := by kernel_check_true
private theorem target48690 : target (flat 48690) = 16949 := of_decide_eq_true (by kernel_check_true)

private theorem move48691 : moveTest 48691 = true := by kernel_check_true
private theorem target48691 : target (flat 48691) = 16963 := of_decide_eq_true (by kernel_check_true)

private theorem move48692 : moveTest 48692 = true := by kernel_check_true
private theorem target48692 : target (flat 48692) = 17000 := of_decide_eq_true (by kernel_check_true)

private theorem move48693 : moveTest 48693 = true := by kernel_check_true
private theorem target48693 : target (flat 48693) = 17003 := of_decide_eq_true (by kernel_check_true)

private theorem move48694 : moveTest 48694 = true := by kernel_check_true
private theorem target48694 : target (flat 48694) = 16986 := of_decide_eq_true (by kernel_check_true)

private theorem move48695 : moveTest 48695 = true := by kernel_check_true
private theorem target48695 : target (flat 48695) = 16949 := of_decide_eq_true (by kernel_check_true)

theorem moves18 (a : ℕ) (lo : 48680 ≤ a) (hi : a < 48696) :
    CheckedAddress a := by
  have choice : a = 48680 ∨ a = 48681 ∨ a = 48682 ∨ a = 48683 ∨ a = 48684 ∨ a = 48685 ∨ a = 48686 ∨ a = 48687 ∨ a = 48688 ∨ a = 48689 ∨ a = 48690 ∨ a = 48691 ∨ a = 48692 ∨ a = 48693 ∨ a = 48694 ∨ a = 48695 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48680]
    exact ⟨move48680, price16955⟩
  · unfold CheckedAddress
    rw [target48681]
    exact ⟨move48681, price16975⟩
  · unfold CheckedAddress
    rw [target48682]
    exact ⟨move48682, price16995⟩
  · unfold CheckedAddress
    rw [target48683]
    exact ⟨move48683, price16999⟩
  · unfold CheckedAddress
    rw [target48684]
    exact ⟨move48684, price17011⟩
  · unfold CheckedAddress
    rw [target48685]
    exact ⟨move48685, price16999⟩
  · unfold CheckedAddress
    rw [target48686]
    exact ⟨move48686, price16999⟩
  · unfold CheckedAddress
    rw [target48687]
    exact ⟨move48687, price17011⟩
  · unfold CheckedAddress
    rw [target48688]
    exact ⟨move48688, price16999⟩
  · unfold CheckedAddress
    rw [target48689]
    exact ⟨move48689, price16986⟩
  · unfold CheckedAddress
    rw [target48690]
    exact ⟨move48690, price16949⟩
  · unfold CheckedAddress
    rw [target48691]
    exact ⟨move48691, price16963⟩
  · unfold CheckedAddress
    rw [target48692]
    exact ⟨move48692, price17000⟩
  · unfold CheckedAddress
    rw [target48693]
    exact ⟨move48693, price17003⟩
  · unfold CheckedAddress
    rw [target48694]
    exact ⟨move48694, price16986⟩
  · unfold CheckedAddress
    rw [target48695]
    exact ⟨move48695, price16949⟩

end Levine.RankThreeLowCharts.Chart239
