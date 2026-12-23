import Levine.RankThreeLowCharts.Chart624SharedShards.Input
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart624
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move87169 : moveTest 87169 = true := by kernel_check_true
private theorem target87169 : target (flat 87169) = 35389 := of_decide_eq_true (by kernel_check_true)

private theorem move87170 : moveTest 87170 = true := by kernel_check_true
private theorem target87170 : target (flat 87170) = 35377 := of_decide_eq_true (by kernel_check_true)

private theorem move87171 : moveTest 87171 = true := by kernel_check_true
private theorem target87171 : target (flat 87171) = 35399 := of_decide_eq_true (by kernel_check_true)

private theorem move87172 : moveTest 87172 = true := by kernel_check_true
private theorem target87172 : target (flat 87172) = 35367 := of_decide_eq_true (by kernel_check_true)

private theorem move87173 : moveTest 87173 = true := by kernel_check_true
private theorem target87173 : target (flat 87173) = 35396 := of_decide_eq_true (by kernel_check_true)

private theorem move87174 : moveTest 87174 = true := by kernel_check_true
private theorem target87174 : target (flat 87174) = 35346 := of_decide_eq_true (by kernel_check_true)

private theorem move87175 : moveTest 87175 = true := by kernel_check_true
private theorem target87175 : target (flat 87175) = 35393 := of_decide_eq_true (by kernel_check_true)

private theorem move87176 : moveTest 87176 = true := by kernel_check_true
private theorem target87176 : target (flat 87176) = 35378 := of_decide_eq_true (by kernel_check_true)

private theorem move87177 : moveTest 87177 = true := by kernel_check_true
private theorem target87177 : target (flat 87177) = 35343 := of_decide_eq_true (by kernel_check_true)

private theorem move87178 : moveTest 87178 = true := by kernel_check_true
private theorem target87178 : target (flat 87178) = 35376 := of_decide_eq_true (by kernel_check_true)

private theorem move87179 : moveTest 87179 = true := by kernel_check_true
private theorem target87179 : target (flat 87179) = 35363 := of_decide_eq_true (by kernel_check_true)

private theorem move87180 : moveTest 87180 = true := by kernel_check_true
private theorem target87180 : target (flat 87180) = 35365 := of_decide_eq_true (by kernel_check_true)

private theorem move87181 : moveTest 87181 = true := by kernel_check_true
private theorem target87181 : target (flat 87181) = 35376 := of_decide_eq_true (by kernel_check_true)

private theorem move87182 : moveTest 87182 = true := by kernel_check_true
private theorem target87182 : target (flat 87182) = 35363 := of_decide_eq_true (by kernel_check_true)

private theorem move87183 : moveTest 87183 = true := by kernel_check_true
private theorem target87183 : target (flat 87183) = 35343 := of_decide_eq_true (by kernel_check_true)

private theorem move87184 : moveTest 87184 = true := by kernel_check_true
private theorem target87184 : target (flat 87184) = 35400 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 87169 ≤ a) (hi : a < 87185) :
    CheckedAddress a := by
  have choice : a = 87169 ∨ a = 87170 ∨ a = 87171 ∨ a = 87172 ∨ a = 87173 ∨ a = 87174 ∨ a = 87175 ∨ a = 87176 ∨ a = 87177 ∨ a = 87178 ∨ a = 87179 ∨ a = 87180 ∨ a = 87181 ∨ a = 87182 ∨ a = 87183 ∨ a = 87184 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target87169]
    exact ⟨move87169, price35389⟩
  · unfold CheckedAddress
    rw [target87170]
    exact ⟨move87170, price35377⟩
  · unfold CheckedAddress
    rw [target87171]
    exact ⟨move87171, price35399⟩
  · unfold CheckedAddress
    rw [target87172]
    exact ⟨move87172, price35367⟩
  · unfold CheckedAddress
    rw [target87173]
    exact ⟨move87173, price35396⟩
  · unfold CheckedAddress
    rw [target87174]
    exact ⟨move87174, price35346⟩
  · unfold CheckedAddress
    rw [target87175]
    exact ⟨move87175, price35393⟩
  · unfold CheckedAddress
    rw [target87176]
    exact ⟨move87176, price35378⟩
  · unfold CheckedAddress
    rw [target87177]
    exact ⟨move87177, price35343⟩
  · unfold CheckedAddress
    rw [target87178]
    exact ⟨move87178, price35376⟩
  · unfold CheckedAddress
    rw [target87179]
    exact ⟨move87179, price35363⟩
  · unfold CheckedAddress
    rw [target87180]
    exact ⟨move87180, price35365⟩
  · unfold CheckedAddress
    rw [target87181]
    exact ⟨move87181, price35376⟩
  · unfold CheckedAddress
    rw [target87182]
    exact ⟨move87182, price35363⟩
  · unfold CheckedAddress
    rw [target87183]
    exact ⟨move87183, price35343⟩
  · unfold CheckedAddress
    rw [target87184]
    exact ⟨move87184, price35400⟩

end Levine.RankThreeLowCharts.Chart624
