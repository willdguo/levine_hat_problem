import Levine.RankThreeLowCharts.Chart462SharedShards.Input
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart462
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move74171 : moveTest 74171 = true := by kernel_check_true
private theorem target74171 : target (flat 74171) = 27714 := of_decide_eq_true (by kernel_check_true)

private theorem move74172 : moveTest 74172 = true := by kernel_check_true
private theorem target74172 : target (flat 74172) = 27710 := of_decide_eq_true (by kernel_check_true)

private theorem move74173 : moveTest 74173 = true := by kernel_check_true
private theorem target74173 : target (flat 74173) = 27739 := of_decide_eq_true (by kernel_check_true)

private theorem move74174 : moveTest 74174 = true := by kernel_check_true
private theorem target74174 : target (flat 74174) = 27726 := of_decide_eq_true (by kernel_check_true)

private theorem move74175 : moveTest 74175 = true := by kernel_check_true
private theorem target74175 : target (flat 74175) = 27730 := of_decide_eq_true (by kernel_check_true)

private theorem move74176 : moveTest 74176 = true := by kernel_check_true
private theorem target74176 : target (flat 74176) = 27714 := of_decide_eq_true (by kernel_check_true)

private theorem move74177 : moveTest 74177 = true := by kernel_check_true
private theorem target74177 : target (flat 74177) = 27710 := of_decide_eq_true (by kernel_check_true)

private theorem move74178 : moveTest 74178 = true := by kernel_check_true
private theorem target74178 : target (flat 74178) = 27739 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 74171 ≤ a) (hi : a < 74179) :
    CheckedAddress a := by
  have choice : a = 74171 ∨ a = 74172 ∨ a = 74173 ∨ a = 74174 ∨ a = 74175 ∨ a = 74176 ∨ a = 74177 ∨ a = 74178 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target74171]
    exact ⟨move74171, price27714⟩
  · unfold CheckedAddress
    rw [target74172]
    exact ⟨move74172, price27710⟩
  · unfold CheckedAddress
    rw [target74173]
    exact ⟨move74173, price27739⟩
  · unfold CheckedAddress
    rw [target74174]
    exact ⟨move74174, price27726⟩
  · unfold CheckedAddress
    rw [target74175]
    exact ⟨move74175, price27730⟩
  · unfold CheckedAddress
    rw [target74176]
    exact ⟨move74176, price27714⟩
  · unfold CheckedAddress
    rw [target74177]
    exact ⟨move74177, price27710⟩
  · unfold CheckedAddress
    rw [target74178]
    exact ⟨move74178, price27739⟩

end Levine.RankThreeLowCharts.Chart462
