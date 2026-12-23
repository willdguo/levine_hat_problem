import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68347 : moveTest 68347 = true := by kernel_check_true
private theorem target68347 : target (flat 68347) = 24079 := of_decide_eq_true (by kernel_check_true)

private theorem move68348 : moveTest 68348 = true := by kernel_check_true
private theorem target68348 : target (flat 68348) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68349 : moveTest 68349 = true := by kernel_check_true
private theorem target68349 : target (flat 68349) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68350 : moveTest 68350 = true := by kernel_check_true
private theorem target68350 : target (flat 68350) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move68351 : moveTest 68351 = true := by kernel_check_true
private theorem target68351 : target (flat 68351) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move68352 : moveTest 68352 = true := by kernel_check_true
private theorem target68352 : target (flat 68352) = 24080 := of_decide_eq_true (by kernel_check_true)

private theorem move68353 : moveTest 68353 = true := by kernel_check_true
private theorem target68353 : target (flat 68353) = 24080 := of_decide_eq_true (by kernel_check_true)

private theorem move68354 : moveTest 68354 = true := by kernel_check_true
private theorem target68354 : target (flat 68354) = 24078 := of_decide_eq_true (by kernel_check_true)

theorem moves44 (a : ℕ) (lo : 68347 ≤ a) (hi : a < 68355) :
    CheckedAddress a := by
  have choice : a = 68347 ∨ a = 68348 ∨ a = 68349 ∨ a = 68350 ∨ a = 68351 ∨ a = 68352 ∨ a = 68353 ∨ a = 68354 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68347]
    exact ⟨move68347, price24079⟩
  · unfold CheckedAddress
    rw [target68348]
    exact ⟨move68348, price24090⟩
  · unfold CheckedAddress
    rw [target68349]
    exact ⟨move68349, price24090⟩
  · unfold CheckedAddress
    rw [target68350]
    exact ⟨move68350, price24087⟩
  · unfold CheckedAddress
    rw [target68351]
    exact ⟨move68351, price24087⟩
  · unfold CheckedAddress
    rw [target68352]
    exact ⟨move68352, price24080⟩
  · unfold CheckedAddress
    rw [target68353]
    exact ⟨move68353, price24080⟩
  · unfold CheckedAddress
    rw [target68354]
    exact ⟨move68354, price24078⟩

end Levine.RankThreeLowCharts.Chart428
