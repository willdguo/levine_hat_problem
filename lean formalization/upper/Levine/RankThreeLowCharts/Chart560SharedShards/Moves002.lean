import Levine.RankThreeLowCharts.Chart560SharedShards.Input
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart560
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move84091 : moveTest 84091 = true := by kernel_check_true
private theorem target84091 : target (flat 84091) = 33186 := of_decide_eq_true (by kernel_check_true)

private theorem move84092 : moveTest 84092 = true := by kernel_check_true
private theorem target84092 : target (flat 84092) = 33230 := of_decide_eq_true (by kernel_check_true)

private theorem move84093 : moveTest 84093 = true := by kernel_check_true
private theorem target84093 : target (flat 84093) = 33190 := of_decide_eq_true (by kernel_check_true)

private theorem move84094 : moveTest 84094 = true := by kernel_check_true
private theorem target84094 : target (flat 84094) = 33208 := of_decide_eq_true (by kernel_check_true)

private theorem move84095 : moveTest 84095 = true := by kernel_check_true
private theorem target84095 : target (flat 84095) = 33231 := of_decide_eq_true (by kernel_check_true)

private theorem move84096 : moveTest 84096 = true := by kernel_check_true
private theorem target84096 : target (flat 84096) = 33233 := of_decide_eq_true (by kernel_check_true)

private theorem move84097 : moveTest 84097 = true := by kernel_check_true
private theorem target84097 : target (flat 84097) = 33177 := of_decide_eq_true (by kernel_check_true)

private theorem move84098 : moveTest 84098 = true := by kernel_check_true
private theorem target84098 : target (flat 84098) = 33187 := of_decide_eq_true (by kernel_check_true)

private theorem move84099 : moveTest 84099 = true := by kernel_check_true
private theorem target84099 : target (flat 84099) = 33222 := of_decide_eq_true (by kernel_check_true)

private theorem move84100 : moveTest 84100 = true := by kernel_check_true
private theorem target84100 : target (flat 84100) = 33228 := of_decide_eq_true (by kernel_check_true)

private theorem move84101 : moveTest 84101 = true := by kernel_check_true
private theorem target84101 : target (flat 84101) = 33224 := of_decide_eq_true (by kernel_check_true)

private theorem move84102 : moveTest 84102 = true := by kernel_check_true
private theorem target84102 : target (flat 84102) = 33232 := of_decide_eq_true (by kernel_check_true)

private theorem move84103 : moveTest 84103 = true := by kernel_check_true
private theorem target84103 : target (flat 84103) = 33160 := of_decide_eq_true (by kernel_check_true)

private theorem move84104 : moveTest 84104 = true := by kernel_check_true
private theorem target84104 : target (flat 84104) = 33163 := of_decide_eq_true (by kernel_check_true)

private theorem move84105 : moveTest 84105 = true := by kernel_check_true
private theorem target84105 : target (flat 84105) = 33151 := of_decide_eq_true (by kernel_check_true)

private theorem move84106 : moveTest 84106 = true := by kernel_check_true
private theorem target84106 : target (flat 84106) = 33214 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 84091 ≤ a) (hi : a < 84107) :
    CheckedAddress a := by
  have choice : a = 84091 ∨ a = 84092 ∨ a = 84093 ∨ a = 84094 ∨ a = 84095 ∨ a = 84096 ∨ a = 84097 ∨ a = 84098 ∨ a = 84099 ∨ a = 84100 ∨ a = 84101 ∨ a = 84102 ∨ a = 84103 ∨ a = 84104 ∨ a = 84105 ∨ a = 84106 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target84091]
    exact ⟨move84091, price33186⟩
  · unfold CheckedAddress
    rw [target84092]
    exact ⟨move84092, price33230⟩
  · unfold CheckedAddress
    rw [target84093]
    exact ⟨move84093, price33190⟩
  · unfold CheckedAddress
    rw [target84094]
    exact ⟨move84094, price33208⟩
  · unfold CheckedAddress
    rw [target84095]
    exact ⟨move84095, price33231⟩
  · unfold CheckedAddress
    rw [target84096]
    exact ⟨move84096, price33233⟩
  · unfold CheckedAddress
    rw [target84097]
    exact ⟨move84097, price33177⟩
  · unfold CheckedAddress
    rw [target84098]
    exact ⟨move84098, price33187⟩
  · unfold CheckedAddress
    rw [target84099]
    exact ⟨move84099, price33222⟩
  · unfold CheckedAddress
    rw [target84100]
    exact ⟨move84100, price33228⟩
  · unfold CheckedAddress
    rw [target84101]
    exact ⟨move84101, price33224⟩
  · unfold CheckedAddress
    rw [target84102]
    exact ⟨move84102, price33232⟩
  · unfold CheckedAddress
    rw [target84103]
    exact ⟨move84103, price33160⟩
  · unfold CheckedAddress
    rw [target84104]
    exact ⟨move84104, price33163⟩
  · unfold CheckedAddress
    rw [target84105]
    exact ⟨move84105, price33151⟩
  · unfold CheckedAddress
    rw [target84106]
    exact ⟨move84106, price33214⟩

end Levine.RankThreeLowCharts.Chart560
