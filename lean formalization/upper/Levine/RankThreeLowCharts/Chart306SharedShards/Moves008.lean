import Levine.RankThreeLowCharts.Chart306SharedShards.Input
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart306
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move59826 : moveTest 59826 = true := by kernel_check_true
private theorem target59826 : target (flat 59826) = 19863 := of_decide_eq_true (by kernel_check_true)

private theorem move59827 : moveTest 59827 = true := by kernel_check_true
private theorem target59827 : target (flat 59827) = 19853 := of_decide_eq_true (by kernel_check_true)

private theorem move59828 : moveTest 59828 = true := by kernel_check_true
private theorem target59828 : target (flat 59828) = 19809 := of_decide_eq_true (by kernel_check_true)

private theorem move59829 : moveTest 59829 = true := by kernel_check_true
private theorem target59829 : target (flat 59829) = 19824 := of_decide_eq_true (by kernel_check_true)

private theorem move59830 : moveTest 59830 = true := by kernel_check_true
private theorem target59830 : target (flat 59830) = 19812 := of_decide_eq_true (by kernel_check_true)

private theorem move59831 : moveTest 59831 = true := by kernel_check_true
private theorem target59831 : target (flat 59831) = 19869 := of_decide_eq_true (by kernel_check_true)

private theorem move59832 : moveTest 59832 = true := by kernel_check_true
private theorem target59832 : target (flat 59832) = 19856 := of_decide_eq_true (by kernel_check_true)

private theorem move59833 : moveTest 59833 = true := by kernel_check_true
private theorem target59833 : target (flat 59833) = 19851 := of_decide_eq_true (by kernel_check_true)

private theorem move59834 : moveTest 59834 = true := by kernel_check_true
private theorem target59834 : target (flat 59834) = 19904 := of_decide_eq_true (by kernel_check_true)

private theorem move59835 : moveTest 59835 = true := by kernel_check_true
private theorem target59835 : target (flat 59835) = 19878 := of_decide_eq_true (by kernel_check_true)

private theorem move59836 : moveTest 59836 = true := by kernel_check_true
private theorem target59836 : target (flat 59836) = 19845 := of_decide_eq_true (by kernel_check_true)

private theorem move59837 : moveTest 59837 = true := by kernel_check_true
private theorem target59837 : target (flat 59837) = 19894 := of_decide_eq_true (by kernel_check_true)

private theorem move59838 : moveTest 59838 = true := by kernel_check_true
private theorem target59838 : target (flat 59838) = 19867 := of_decide_eq_true (by kernel_check_true)

private theorem move59839 : moveTest 59839 = true := by kernel_check_true
private theorem target59839 : target (flat 59839) = 19856 := of_decide_eq_true (by kernel_check_true)

private theorem move59840 : moveTest 59840 = true := by kernel_check_true
private theorem target59840 : target (flat 59840) = 19843 := of_decide_eq_true (by kernel_check_true)

private theorem move59841 : moveTest 59841 = true := by kernel_check_true
private theorem target59841 : target (flat 59841) = 19892 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 59826 ≤ a) (hi : a < 59842) :
    CheckedAddress a := by
  have choice : a = 59826 ∨ a = 59827 ∨ a = 59828 ∨ a = 59829 ∨ a = 59830 ∨ a = 59831 ∨ a = 59832 ∨ a = 59833 ∨ a = 59834 ∨ a = 59835 ∨ a = 59836 ∨ a = 59837 ∨ a = 59838 ∨ a = 59839 ∨ a = 59840 ∨ a = 59841 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target59826]
    exact ⟨move59826, price19863⟩
  · unfold CheckedAddress
    rw [target59827]
    exact ⟨move59827, price19853⟩
  · unfold CheckedAddress
    rw [target59828]
    exact ⟨move59828, price19809⟩
  · unfold CheckedAddress
    rw [target59829]
    exact ⟨move59829, price19824⟩
  · unfold CheckedAddress
    rw [target59830]
    exact ⟨move59830, price19812⟩
  · unfold CheckedAddress
    rw [target59831]
    exact ⟨move59831, price19869⟩
  · unfold CheckedAddress
    rw [target59832]
    exact ⟨move59832, price19856⟩
  · unfold CheckedAddress
    rw [target59833]
    exact ⟨move59833, price19851⟩
  · unfold CheckedAddress
    rw [target59834]
    exact ⟨move59834, price19904⟩
  · unfold CheckedAddress
    rw [target59835]
    exact ⟨move59835, price19878⟩
  · unfold CheckedAddress
    rw [target59836]
    exact ⟨move59836, price19845⟩
  · unfold CheckedAddress
    rw [target59837]
    exact ⟨move59837, price19894⟩
  · unfold CheckedAddress
    rw [target59838]
    exact ⟨move59838, price19867⟩
  · unfold CheckedAddress
    rw [target59839]
    exact ⟨move59839, price19856⟩
  · unfold CheckedAddress
    rw [target59840]
    exact ⟨move59840, price19843⟩
  · unfold CheckedAddress
    rw [target59841]
    exact ⟨move59841, price19892⟩

end Levine.RankThreeLowCharts.Chart306
