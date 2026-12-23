import Levine.RankThreeLowCharts.Chart306SharedShards.Input
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart306
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move59714 : moveTest 59714 = true := by kernel_check_true
private theorem target59714 : target (flat 59714) = 19884 := of_decide_eq_true (by kernel_check_true)

private theorem move59715 : moveTest 59715 = true := by kernel_check_true
private theorem target59715 : target (flat 59715) = 19820 := of_decide_eq_true (by kernel_check_true)

private theorem move59716 : moveTest 59716 = true := by kernel_check_true
private theorem target59716 : target (flat 59716) = 19816 := of_decide_eq_true (by kernel_check_true)

private theorem move59717 : moveTest 59717 = true := by kernel_check_true
private theorem target59717 : target (flat 59717) = 19907 := of_decide_eq_true (by kernel_check_true)

private theorem move59718 : moveTest 59718 = true := by kernel_check_true
private theorem target59718 : target (flat 59718) = 19907 := of_decide_eq_true (by kernel_check_true)

private theorem move59719 : moveTest 59719 = true := by kernel_check_true
private theorem target59719 : target (flat 59719) = 19832 := of_decide_eq_true (by kernel_check_true)

private theorem move59720 : moveTest 59720 = true := by kernel_check_true
private theorem target59720 : target (flat 59720) = 19832 := of_decide_eq_true (by kernel_check_true)

private theorem move59721 : moveTest 59721 = true := by kernel_check_true
private theorem target59721 : target (flat 59721) = 19828 := of_decide_eq_true (by kernel_check_true)

private theorem move59722 : moveTest 59722 = true := by kernel_check_true
private theorem target59722 : target (flat 59722) = 19913 := of_decide_eq_true (by kernel_check_true)

private theorem move59723 : moveTest 59723 = true := by kernel_check_true
private theorem target59723 : target (flat 59723) = 19911 := of_decide_eq_true (by kernel_check_true)

private theorem move59724 : moveTest 59724 = true := by kernel_check_true
private theorem target59724 : target (flat 59724) = 19911 := of_decide_eq_true (by kernel_check_true)

private theorem move59725 : moveTest 59725 = true := by kernel_check_true
private theorem target59725 : target (flat 59725) = 19914 := of_decide_eq_true (by kernel_check_true)

private theorem move59726 : moveTest 59726 = true := by kernel_check_true
private theorem target59726 : target (flat 59726) = 19847 := of_decide_eq_true (by kernel_check_true)

private theorem move59727 : moveTest 59727 = true := by kernel_check_true
private theorem target59727 : target (flat 59727) = 19898 := of_decide_eq_true (by kernel_check_true)

private theorem move59728 : moveTest 59728 = true := by kernel_check_true
private theorem target59728 : target (flat 59728) = 19871 := of_decide_eq_true (by kernel_check_true)

private theorem move59729 : moveTest 59729 = true := by kernel_check_true
private theorem target59729 : target (flat 59729) = 19913 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 59714 ≤ a) (hi : a < 59730) :
    CheckedAddress a := by
  have choice : a = 59714 ∨ a = 59715 ∨ a = 59716 ∨ a = 59717 ∨ a = 59718 ∨ a = 59719 ∨ a = 59720 ∨ a = 59721 ∨ a = 59722 ∨ a = 59723 ∨ a = 59724 ∨ a = 59725 ∨ a = 59726 ∨ a = 59727 ∨ a = 59728 ∨ a = 59729 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target59714]
    exact ⟨move59714, price19884⟩
  · unfold CheckedAddress
    rw [target59715]
    exact ⟨move59715, price19820⟩
  · unfold CheckedAddress
    rw [target59716]
    exact ⟨move59716, price19816⟩
  · unfold CheckedAddress
    rw [target59717]
    exact ⟨move59717, price19907⟩
  · unfold CheckedAddress
    rw [target59718]
    exact ⟨move59718, price19907⟩
  · unfold CheckedAddress
    rw [target59719]
    exact ⟨move59719, price19832⟩
  · unfold CheckedAddress
    rw [target59720]
    exact ⟨move59720, price19832⟩
  · unfold CheckedAddress
    rw [target59721]
    exact ⟨move59721, price19828⟩
  · unfold CheckedAddress
    rw [target59722]
    exact ⟨move59722, price19913⟩
  · unfold CheckedAddress
    rw [target59723]
    exact ⟨move59723, price19911⟩
  · unfold CheckedAddress
    rw [target59724]
    exact ⟨move59724, price19911⟩
  · unfold CheckedAddress
    rw [target59725]
    exact ⟨move59725, price19914⟩
  · unfold CheckedAddress
    rw [target59726]
    exact ⟨move59726, price19847⟩
  · unfold CheckedAddress
    rw [target59727]
    exact ⟨move59727, price19898⟩
  · unfold CheckedAddress
    rw [target59728]
    exact ⟨move59728, price19871⟩
  · unfold CheckedAddress
    rw [target59729]
    exact ⟨move59729, price19913⟩

end Levine.RankThreeLowCharts.Chart306
