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

private theorem move114803 : moveTest 114803 = true := by kernel_check_true
private theorem target114803 : target (flat 114803) = 50147 := of_decide_eq_true (by kernel_check_true)

private theorem move114804 : moveTest 114804 = true := by kernel_check_true
private theorem target114804 : target (flat 114804) = 50198 := of_decide_eq_true (by kernel_check_true)

private theorem move114805 : moveTest 114805 = true := by kernel_check_true
private theorem target114805 : target (flat 114805) = 50201 := of_decide_eq_true (by kernel_check_true)

private theorem move114806 : moveTest 114806 = true := by kernel_check_true
private theorem target114806 : target (flat 114806) = 50154 := of_decide_eq_true (by kernel_check_true)

private theorem move114807 : moveTest 114807 = true := by kernel_check_true
private theorem target114807 : target (flat 114807) = 50156 := of_decide_eq_true (by kernel_check_true)

private theorem move114808 : moveTest 114808 = true := by kernel_check_true
private theorem target114808 : target (flat 114808) = 50152 := of_decide_eq_true (by kernel_check_true)

private theorem move114809 : moveTest 114809 = true := by kernel_check_true
private theorem target114809 : target (flat 114809) = 50204 := of_decide_eq_true (by kernel_check_true)

private theorem move114810 : moveTest 114810 = true := by kernel_check_true
private theorem target114810 : target (flat 114810) = 50205 := of_decide_eq_true (by kernel_check_true)

private theorem move114811 : moveTest 114811 = true := by kernel_check_true
private theorem target114811 : target (flat 114811) = 50166 := of_decide_eq_true (by kernel_check_true)

private theorem move114812 : moveTest 114812 = true := by kernel_check_true
private theorem target114812 : target (flat 114812) = 50170 := of_decide_eq_true (by kernel_check_true)

private theorem move114813 : moveTest 114813 = true := by kernel_check_true
private theorem target114813 : target (flat 114813) = 50171 := of_decide_eq_true (by kernel_check_true)

private theorem move114814 : moveTest 114814 = true := by kernel_check_true
private theorem target114814 : target (flat 114814) = 50167 := of_decide_eq_true (by kernel_check_true)

private theorem move114815 : moveTest 114815 = true := by kernel_check_true
private theorem target114815 : target (flat 114815) = 50159 := of_decide_eq_true (by kernel_check_true)

private theorem move114816 : moveTest 114816 = true := by kernel_check_true
private theorem target114816 : target (flat 114816) = 50157 := of_decide_eq_true (by kernel_check_true)

private theorem move114817 : moveTest 114817 = true := by kernel_check_true
private theorem target114817 : target (flat 114817) = 50206 := of_decide_eq_true (by kernel_check_true)

private theorem move114818 : moveTest 114818 = true := by kernel_check_true
private theorem target114818 : target (flat 114818) = 50207 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 114803 ≤ a) (hi : a < 114819) :
    CheckedAddress a := by
  have choice : a = 114803 ∨ a = 114804 ∨ a = 114805 ∨ a = 114806 ∨ a = 114807 ∨ a = 114808 ∨ a = 114809 ∨ a = 114810 ∨ a = 114811 ∨ a = 114812 ∨ a = 114813 ∨ a = 114814 ∨ a = 114815 ∨ a = 114816 ∨ a = 114817 ∨ a = 114818 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114803]
    exact ⟨move114803, price50147⟩
  · unfold CheckedAddress
    rw [target114804]
    exact ⟨move114804, price50198⟩
  · unfold CheckedAddress
    rw [target114805]
    exact ⟨move114805, price50201⟩
  · unfold CheckedAddress
    rw [target114806]
    exact ⟨move114806, price50154⟩
  · unfold CheckedAddress
    rw [target114807]
    exact ⟨move114807, price50156⟩
  · unfold CheckedAddress
    rw [target114808]
    exact ⟨move114808, price50152⟩
  · unfold CheckedAddress
    rw [target114809]
    exact ⟨move114809, price50204⟩
  · unfold CheckedAddress
    rw [target114810]
    exact ⟨move114810, price50205⟩
  · unfold CheckedAddress
    rw [target114811]
    exact ⟨move114811, price50166⟩
  · unfold CheckedAddress
    rw [target114812]
    exact ⟨move114812, price50170⟩
  · unfold CheckedAddress
    rw [target114813]
    exact ⟨move114813, price50171⟩
  · unfold CheckedAddress
    rw [target114814]
    exact ⟨move114814, price50167⟩
  · unfold CheckedAddress
    rw [target114815]
    exact ⟨move114815, price50159⟩
  · unfold CheckedAddress
    rw [target114816]
    exact ⟨move114816, price50157⟩
  · unfold CheckedAddress
    rw [target114817]
    exact ⟨move114817, price50206⟩
  · unfold CheckedAddress
    rw [target114818]
    exact ⟨move114818, price50207⟩

end Levine.RankThreeLowCharts.Chart1472
