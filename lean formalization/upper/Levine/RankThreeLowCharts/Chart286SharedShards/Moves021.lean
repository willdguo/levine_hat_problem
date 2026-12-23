import Levine.RankThreeLowCharts.Chart286SharedShards.Input
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart286
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57809 : moveTest 57809 = true := by kernel_check_true
private theorem target57809 : target (flat 57809) = 19057 := of_decide_eq_true (by kernel_check_true)

private theorem move57810 : moveTest 57810 = true := by kernel_check_true
private theorem target57810 : target (flat 57810) = 19052 := of_decide_eq_true (by kernel_check_true)

private theorem move57811 : moveTest 57811 = true := by kernel_check_true
private theorem target57811 : target (flat 57811) = 19086 := of_decide_eq_true (by kernel_check_true)

private theorem move57812 : moveTest 57812 = true := by kernel_check_true
private theorem target57812 : target (flat 57812) = 19086 := of_decide_eq_true (by kernel_check_true)

private theorem move57813 : moveTest 57813 = true := by kernel_check_true
private theorem target57813 : target (flat 57813) = 19084 := of_decide_eq_true (by kernel_check_true)

private theorem move57814 : moveTest 57814 = true := by kernel_check_true
private theorem target57814 : target (flat 57814) = 19084 := of_decide_eq_true (by kernel_check_true)

private theorem move57815 : moveTest 57815 = true := by kernel_check_true
private theorem target57815 : target (flat 57815) = 19084 := of_decide_eq_true (by kernel_check_true)

private theorem move57816 : moveTest 57816 = true := by kernel_check_true
private theorem target57816 : target (flat 57816) = 19084 := of_decide_eq_true (by kernel_check_true)

private theorem move57817 : moveTest 57817 = true := by kernel_check_true
private theorem target57817 : target (flat 57817) = 19086 := of_decide_eq_true (by kernel_check_true)

private theorem move57818 : moveTest 57818 = true := by kernel_check_true
private theorem target57818 : target (flat 57818) = 19086 := of_decide_eq_true (by kernel_check_true)

private theorem move57819 : moveTest 57819 = true := by kernel_check_true
private theorem target57819 : target (flat 57819) = 19060 := of_decide_eq_true (by kernel_check_true)

private theorem move57820 : moveTest 57820 = true := by kernel_check_true
private theorem target57820 : target (flat 57820) = 19060 := of_decide_eq_true (by kernel_check_true)

private theorem move57821 : moveTest 57821 = true := by kernel_check_true
private theorem target57821 : target (flat 57821) = 19078 := of_decide_eq_true (by kernel_check_true)

private theorem move57822 : moveTest 57822 = true := by kernel_check_true
private theorem target57822 : target (flat 57822) = 19078 := of_decide_eq_true (by kernel_check_true)

private theorem move57823 : moveTest 57823 = true := by kernel_check_true
private theorem target57823 : target (flat 57823) = 19080 := of_decide_eq_true (by kernel_check_true)

private theorem move57824 : moveTest 57824 = true := by kernel_check_true
private theorem target57824 : target (flat 57824) = 19080 := of_decide_eq_true (by kernel_check_true)

theorem moves21 (a : ℕ) (lo : 57809 ≤ a) (hi : a < 57825) :
    CheckedAddress a := by
  have choice : a = 57809 ∨ a = 57810 ∨ a = 57811 ∨ a = 57812 ∨ a = 57813 ∨ a = 57814 ∨ a = 57815 ∨ a = 57816 ∨ a = 57817 ∨ a = 57818 ∨ a = 57819 ∨ a = 57820 ∨ a = 57821 ∨ a = 57822 ∨ a = 57823 ∨ a = 57824 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57809]
    exact ⟨move57809, price19057⟩
  · unfold CheckedAddress
    rw [target57810]
    exact ⟨move57810, price19052⟩
  · unfold CheckedAddress
    rw [target57811]
    exact ⟨move57811, price19086⟩
  · unfold CheckedAddress
    rw [target57812]
    exact ⟨move57812, price19086⟩
  · unfold CheckedAddress
    rw [target57813]
    exact ⟨move57813, price19084⟩
  · unfold CheckedAddress
    rw [target57814]
    exact ⟨move57814, price19084⟩
  · unfold CheckedAddress
    rw [target57815]
    exact ⟨move57815, price19084⟩
  · unfold CheckedAddress
    rw [target57816]
    exact ⟨move57816, price19084⟩
  · unfold CheckedAddress
    rw [target57817]
    exact ⟨move57817, price19086⟩
  · unfold CheckedAddress
    rw [target57818]
    exact ⟨move57818, price19086⟩
  · unfold CheckedAddress
    rw [target57819]
    exact ⟨move57819, price19060⟩
  · unfold CheckedAddress
    rw [target57820]
    exact ⟨move57820, price19060⟩
  · unfold CheckedAddress
    rw [target57821]
    exact ⟨move57821, price19078⟩
  · unfold CheckedAddress
    rw [target57822]
    exact ⟨move57822, price19078⟩
  · unfold CheckedAddress
    rw [target57823]
    exact ⟨move57823, price19080⟩
  · unfold CheckedAddress
    rw [target57824]
    exact ⟨move57824, price19080⟩

end Levine.RankThreeLowCharts.Chart286
