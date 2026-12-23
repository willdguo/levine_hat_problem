import Levine.RankThreeLowCharts.Chart1472SharedShards.Input
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114819 : moveTest 114819 = true := by kernel_check_true
private theorem target114819 : target (flat 114819) = 50149 := of_decide_eq_true (by kernel_check_true)

private theorem move114820 : moveTest 114820 = true := by kernel_check_true
private theorem target114820 : target (flat 114820) = 50151 := of_decide_eq_true (by kernel_check_true)

private theorem move114821 : moveTest 114821 = true := by kernel_check_true
private theorem target114821 : target (flat 114821) = 50147 := of_decide_eq_true (by kernel_check_true)

private theorem move114822 : moveTest 114822 = true := by kernel_check_true
private theorem target114822 : target (flat 114822) = 50198 := of_decide_eq_true (by kernel_check_true)

private theorem move114823 : moveTest 114823 = true := by kernel_check_true
private theorem target114823 : target (flat 114823) = 50201 := of_decide_eq_true (by kernel_check_true)

private theorem move114824 : moveTest 114824 = true := by kernel_check_true
private theorem target114824 : target (flat 114824) = 50163 := of_decide_eq_true (by kernel_check_true)

private theorem move114825 : moveTest 114825 = true := by kernel_check_true
private theorem target114825 : target (flat 114825) = 50161 := of_decide_eq_true (by kernel_check_true)

private theorem move114826 : moveTest 114826 = true := by kernel_check_true
private theorem target114826 : target (flat 114826) = 50202 := of_decide_eq_true (by kernel_check_true)

private theorem move114827 : moveTest 114827 = true := by kernel_check_true
private theorem target114827 : target (flat 114827) = 50199 := of_decide_eq_true (by kernel_check_true)

private theorem move114828 : moveTest 114828 = true := by kernel_check_true
private theorem target114828 : target (flat 114828) = 50156 := of_decide_eq_true (by kernel_check_true)

private theorem move114829 : moveTest 114829 = true := by kernel_check_true
private theorem target114829 : target (flat 114829) = 50154 := of_decide_eq_true (by kernel_check_true)

private theorem move114830 : moveTest 114830 = true := by kernel_check_true
private theorem target114830 : target (flat 114830) = 50152 := of_decide_eq_true (by kernel_check_true)

private theorem move114831 : moveTest 114831 = true := by kernel_check_true
private theorem target114831 : target (flat 114831) = 50204 := of_decide_eq_true (by kernel_check_true)

private theorem move114832 : moveTest 114832 = true := by kernel_check_true
private theorem target114832 : target (flat 114832) = 50205 := of_decide_eq_true (by kernel_check_true)

private theorem move114833 : moveTest 114833 = true := by kernel_check_true
private theorem target114833 : target (flat 114833) = 50167 := of_decide_eq_true (by kernel_check_true)

private theorem move114834 : moveTest 114834 = true := by kernel_check_true
private theorem target114834 : target (flat 114834) = 50171 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 114819 ≤ a) (hi : a < 114835) :
    CheckedAddress a := by
  have choice : a = 114819 ∨ a = 114820 ∨ a = 114821 ∨ a = 114822 ∨ a = 114823 ∨ a = 114824 ∨ a = 114825 ∨ a = 114826 ∨ a = 114827 ∨ a = 114828 ∨ a = 114829 ∨ a = 114830 ∨ a = 114831 ∨ a = 114832 ∨ a = 114833 ∨ a = 114834 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114819]
    exact ⟨move114819, price50149⟩
  · unfold CheckedAddress
    rw [target114820]
    exact ⟨move114820, price50151⟩
  · unfold CheckedAddress
    rw [target114821]
    exact ⟨move114821, price50147⟩
  · unfold CheckedAddress
    rw [target114822]
    exact ⟨move114822, price50198⟩
  · unfold CheckedAddress
    rw [target114823]
    exact ⟨move114823, price50201⟩
  · unfold CheckedAddress
    rw [target114824]
    exact ⟨move114824, price50163⟩
  · unfold CheckedAddress
    rw [target114825]
    exact ⟨move114825, price50161⟩
  · unfold CheckedAddress
    rw [target114826]
    exact ⟨move114826, price50202⟩
  · unfold CheckedAddress
    rw [target114827]
    exact ⟨move114827, price50199⟩
  · unfold CheckedAddress
    rw [target114828]
    exact ⟨move114828, price50156⟩
  · unfold CheckedAddress
    rw [target114829]
    exact ⟨move114829, price50154⟩
  · unfold CheckedAddress
    rw [target114830]
    exact ⟨move114830, price50152⟩
  · unfold CheckedAddress
    rw [target114831]
    exact ⟨move114831, price50204⟩
  · unfold CheckedAddress
    rw [target114832]
    exact ⟨move114832, price50205⟩
  · unfold CheckedAddress
    rw [target114833]
    exact ⟨move114833, price50167⟩
  · unfold CheckedAddress
    rw [target114834]
    exact ⟨move114834, price50171⟩

end Levine.RankThreeLowCharts.Chart1472
