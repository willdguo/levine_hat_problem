import Levine.RankThreeLowCharts.Chart286SharedShards.Input
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart286
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57729 : moveTest 57729 = true := by kernel_check_true
private theorem target57729 : target (flat 57729) = 19040 := of_decide_eq_true (by kernel_check_true)

private theorem move57730 : moveTest 57730 = true := by kernel_check_true
private theorem target57730 : target (flat 57730) = 19032 := of_decide_eq_true (by kernel_check_true)

private theorem move57731 : moveTest 57731 = true := by kernel_check_true
private theorem target57731 : target (flat 57731) = 19059 := of_decide_eq_true (by kernel_check_true)

private theorem move57732 : moveTest 57732 = true := by kernel_check_true
private theorem target57732 : target (flat 57732) = 19040 := of_decide_eq_true (by kernel_check_true)

private theorem move57733 : moveTest 57733 = true := by kernel_check_true
private theorem target57733 : target (flat 57733) = 19032 := of_decide_eq_true (by kernel_check_true)

private theorem move57734 : moveTest 57734 = true := by kernel_check_true
private theorem target57734 : target (flat 57734) = 19059 := of_decide_eq_true (by kernel_check_true)

private theorem move57735 : moveTest 57735 = true := by kernel_check_true
private theorem target57735 : target (flat 57735) = 19066 := of_decide_eq_true (by kernel_check_true)

private theorem move57736 : moveTest 57736 = true := by kernel_check_true
private theorem target57736 : target (flat 57736) = 19066 := of_decide_eq_true (by kernel_check_true)

private theorem move57737 : moveTest 57737 = true := by kernel_check_true
private theorem target57737 : target (flat 57737) = 19076 := of_decide_eq_true (by kernel_check_true)

private theorem move57738 : moveTest 57738 = true := by kernel_check_true
private theorem target57738 : target (flat 57738) = 19076 := of_decide_eq_true (by kernel_check_true)

private theorem move57739 : moveTest 57739 = true := by kernel_check_true
private theorem target57739 : target (flat 57739) = 19074 := of_decide_eq_true (by kernel_check_true)

private theorem move57740 : moveTest 57740 = true := by kernel_check_true
private theorem target57740 : target (flat 57740) = 19074 := of_decide_eq_true (by kernel_check_true)

private theorem move57741 : moveTest 57741 = true := by kernel_check_true
private theorem target57741 : target (flat 57741) = 19078 := of_decide_eq_true (by kernel_check_true)

private theorem move57742 : moveTest 57742 = true := by kernel_check_true
private theorem target57742 : target (flat 57742) = 19078 := of_decide_eq_true (by kernel_check_true)

private theorem move57743 : moveTest 57743 = true := by kernel_check_true
private theorem target57743 : target (flat 57743) = 19080 := of_decide_eq_true (by kernel_check_true)

private theorem move57744 : moveTest 57744 = true := by kernel_check_true
private theorem target57744 : target (flat 57744) = 19080 := of_decide_eq_true (by kernel_check_true)

theorem moves16 (a : ℕ) (lo : 57729 ≤ a) (hi : a < 57745) :
    CheckedAddress a := by
  have choice : a = 57729 ∨ a = 57730 ∨ a = 57731 ∨ a = 57732 ∨ a = 57733 ∨ a = 57734 ∨ a = 57735 ∨ a = 57736 ∨ a = 57737 ∨ a = 57738 ∨ a = 57739 ∨ a = 57740 ∨ a = 57741 ∨ a = 57742 ∨ a = 57743 ∨ a = 57744 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57729]
    exact ⟨move57729, price19040⟩
  · unfold CheckedAddress
    rw [target57730]
    exact ⟨move57730, price19032⟩
  · unfold CheckedAddress
    rw [target57731]
    exact ⟨move57731, price19059⟩
  · unfold CheckedAddress
    rw [target57732]
    exact ⟨move57732, price19040⟩
  · unfold CheckedAddress
    rw [target57733]
    exact ⟨move57733, price19032⟩
  · unfold CheckedAddress
    rw [target57734]
    exact ⟨move57734, price19059⟩
  · unfold CheckedAddress
    rw [target57735]
    exact ⟨move57735, price19066⟩
  · unfold CheckedAddress
    rw [target57736]
    exact ⟨move57736, price19066⟩
  · unfold CheckedAddress
    rw [target57737]
    exact ⟨move57737, price19076⟩
  · unfold CheckedAddress
    rw [target57738]
    exact ⟨move57738, price19076⟩
  · unfold CheckedAddress
    rw [target57739]
    exact ⟨move57739, price19074⟩
  · unfold CheckedAddress
    rw [target57740]
    exact ⟨move57740, price19074⟩
  · unfold CheckedAddress
    rw [target57741]
    exact ⟨move57741, price19078⟩
  · unfold CheckedAddress
    rw [target57742]
    exact ⟨move57742, price19078⟩
  · unfold CheckedAddress
    rw [target57743]
    exact ⟨move57743, price19080⟩
  · unfold CheckedAddress
    rw [target57744]
    exact ⟨move57744, price19080⟩

end Levine.RankThreeLowCharts.Chart286
