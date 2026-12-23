import Levine.RankThreeLowCharts.Chart306SharedShards.Input
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart306
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move59778 : moveTest 59778 = true := by kernel_check_true
private theorem target59778 : target (flat 59778) = 19877 := of_decide_eq_true (by kernel_check_true)

private theorem move59779 : moveTest 59779 = true := by kernel_check_true
private theorem target59779 : target (flat 59779) = 19905 := of_decide_eq_true (by kernel_check_true)

private theorem move59780 : moveTest 59780 = true := by kernel_check_true
private theorem target59780 : target (flat 59780) = 19852 := of_decide_eq_true (by kernel_check_true)

private theorem move59781 : moveTest 59781 = true := by kernel_check_true
private theorem target59781 : target (flat 59781) = 19879 := of_decide_eq_true (by kernel_check_true)

private theorem move59782 : moveTest 59782 = true := by kernel_check_true
private theorem target59782 : target (flat 59782) = 19844 := of_decide_eq_true (by kernel_check_true)

private theorem move59783 : moveTest 59783 = true := by kernel_check_true
private theorem target59783 : target (flat 59783) = 19893 := of_decide_eq_true (by kernel_check_true)

private theorem move59784 : moveTest 59784 = true := by kernel_check_true
private theorem target59784 : target (flat 59784) = 19866 := of_decide_eq_true (by kernel_check_true)

private theorem move59785 : moveTest 59785 = true := by kernel_check_true
private theorem target59785 : target (flat 59785) = 19905 := of_decide_eq_true (by kernel_check_true)

private theorem move59786 : moveTest 59786 = true := by kernel_check_true
private theorem target59786 : target (flat 59786) = 19896 := of_decide_eq_true (by kernel_check_true)

private theorem move59787 : moveTest 59787 = true := by kernel_check_true
private theorem target59787 : target (flat 59787) = 19881 := of_decide_eq_true (by kernel_check_true)

private theorem move59788 : moveTest 59788 = true := by kernel_check_true
private theorem target59788 : target (flat 59788) = 19881 := of_decide_eq_true (by kernel_check_true)

private theorem move59789 : moveTest 59789 = true := by kernel_check_true
private theorem target59789 : target (flat 59789) = 19821 := of_decide_eq_true (by kernel_check_true)

private theorem move59790 : moveTest 59790 = true := by kernel_check_true
private theorem target59790 : target (flat 59790) = 19814 := of_decide_eq_true (by kernel_check_true)

private theorem move59791 : moveTest 59791 = true := by kernel_check_true
private theorem target59791 : target (flat 59791) = 19814 := of_decide_eq_true (by kernel_check_true)

private theorem move59792 : moveTest 59792 = true := by kernel_check_true
private theorem target59792 : target (flat 59792) = 19908 := of_decide_eq_true (by kernel_check_true)

private theorem move59793 : moveTest 59793 = true := by kernel_check_true
private theorem target59793 : target (flat 59793) = 19908 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 59778 ≤ a) (hi : a < 59794) :
    CheckedAddress a := by
  have choice : a = 59778 ∨ a = 59779 ∨ a = 59780 ∨ a = 59781 ∨ a = 59782 ∨ a = 59783 ∨ a = 59784 ∨ a = 59785 ∨ a = 59786 ∨ a = 59787 ∨ a = 59788 ∨ a = 59789 ∨ a = 59790 ∨ a = 59791 ∨ a = 59792 ∨ a = 59793 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target59778]
    exact ⟨move59778, price19877⟩
  · unfold CheckedAddress
    rw [target59779]
    exact ⟨move59779, price19905⟩
  · unfold CheckedAddress
    rw [target59780]
    exact ⟨move59780, price19852⟩
  · unfold CheckedAddress
    rw [target59781]
    exact ⟨move59781, price19879⟩
  · unfold CheckedAddress
    rw [target59782]
    exact ⟨move59782, price19844⟩
  · unfold CheckedAddress
    rw [target59783]
    exact ⟨move59783, price19893⟩
  · unfold CheckedAddress
    rw [target59784]
    exact ⟨move59784, price19866⟩
  · unfold CheckedAddress
    rw [target59785]
    exact ⟨move59785, price19905⟩
  · unfold CheckedAddress
    rw [target59786]
    exact ⟨move59786, price19896⟩
  · unfold CheckedAddress
    rw [target59787]
    exact ⟨move59787, price19881⟩
  · unfold CheckedAddress
    rw [target59788]
    exact ⟨move59788, price19881⟩
  · unfold CheckedAddress
    rw [target59789]
    exact ⟨move59789, price19821⟩
  · unfold CheckedAddress
    rw [target59790]
    exact ⟨move59790, price19814⟩
  · unfold CheckedAddress
    rw [target59791]
    exact ⟨move59791, price19814⟩
  · unfold CheckedAddress
    rw [target59792]
    exact ⟨move59792, price19908⟩
  · unfold CheckedAddress
    rw [target59793]
    exact ⟨move59793, price19908⟩

end Levine.RankThreeLowCharts.Chart306
