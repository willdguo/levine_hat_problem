import Levine.RankThreeLowCharts.Chart349SharedShards.Input
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62222 : moveTest 62222 = true := by kernel_check_true
private theorem target62222 : target (flat 62222) = 21083 := of_decide_eq_true (by kernel_check_true)

private theorem move62223 : moveTest 62223 = true := by kernel_check_true
private theorem target62223 : target (flat 62223) = 21106 := of_decide_eq_true (by kernel_check_true)

private theorem move62224 : moveTest 62224 = true := by kernel_check_true
private theorem target62224 : target (flat 62224) = 21096 := of_decide_eq_true (by kernel_check_true)

private theorem move62225 : moveTest 62225 = true := by kernel_check_true
private theorem target62225 : target (flat 62225) = 21086 := of_decide_eq_true (by kernel_check_true)

private theorem move62226 : moveTest 62226 = true := by kernel_check_true
private theorem target62226 : target (flat 62226) = 21087 := of_decide_eq_true (by kernel_check_true)

private theorem move62227 : moveTest 62227 = true := by kernel_check_true
private theorem target62227 : target (flat 62227) = 21083 := of_decide_eq_true (by kernel_check_true)

private theorem move62228 : moveTest 62228 = true := by kernel_check_true
private theorem target62228 : target (flat 62228) = 21106 := of_decide_eq_true (by kernel_check_true)

private theorem move62229 : moveTest 62229 = true := by kernel_check_true
private theorem target62229 : target (flat 62229) = 21096 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 62222 ≤ a) (hi : a < 62230) :
    CheckedAddress a := by
  have choice : a = 62222 ∨ a = 62223 ∨ a = 62224 ∨ a = 62225 ∨ a = 62226 ∨ a = 62227 ∨ a = 62228 ∨ a = 62229 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62222]
    exact ⟨move62222, price21083⟩
  · unfold CheckedAddress
    rw [target62223]
    exact ⟨move62223, price21106⟩
  · unfold CheckedAddress
    rw [target62224]
    exact ⟨move62224, price21096⟩
  · unfold CheckedAddress
    rw [target62225]
    exact ⟨move62225, price21086⟩
  · unfold CheckedAddress
    rw [target62226]
    exact ⟨move62226, price21087⟩
  · unfold CheckedAddress
    rw [target62227]
    exact ⟨move62227, price21083⟩
  · unfold CheckedAddress
    rw [target62228]
    exact ⟨move62228, price21106⟩
  · unfold CheckedAddress
    rw [target62229]
    exact ⟨move62229, price21096⟩

end Levine.RankThreeLowCharts.Chart349
