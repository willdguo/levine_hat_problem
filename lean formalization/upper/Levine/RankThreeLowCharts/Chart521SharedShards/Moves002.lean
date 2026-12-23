import Levine.RankThreeLowCharts.Chart521SharedShards.Input
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart521
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move82376 : moveTest 82376 = true := by kernel_check_true
private theorem target82376 : target (flat 82376) = 31610 := of_decide_eq_true (by kernel_check_true)

private theorem move82377 : moveTest 82377 = true := by kernel_check_true
private theorem target82377 : target (flat 82377) = 31621 := of_decide_eq_true (by kernel_check_true)

private theorem move82378 : moveTest 82378 = true := by kernel_check_true
private theorem target82378 : target (flat 82378) = 31607 := of_decide_eq_true (by kernel_check_true)

private theorem move82379 : moveTest 82379 = true := by kernel_check_true
private theorem target82379 : target (flat 82379) = 31597 := of_decide_eq_true (by kernel_check_true)

private theorem move82380 : moveTest 82380 = true := by kernel_check_true
private theorem target82380 : target (flat 82380) = 31614 := of_decide_eq_true (by kernel_check_true)

private theorem move82381 : moveTest 82381 = true := by kernel_check_true
private theorem target82381 : target (flat 82381) = 31624 := of_decide_eq_true (by kernel_check_true)

private theorem move82382 : moveTest 82382 = true := by kernel_check_true
private theorem target82382 : target (flat 82382) = 31601 := of_decide_eq_true (by kernel_check_true)

private theorem move82383 : moveTest 82383 = true := by kernel_check_true
private theorem target82383 : target (flat 82383) = 31600 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 82376 ≤ a) (hi : a < 82384) :
    CheckedAddress a := by
  have choice : a = 82376 ∨ a = 82377 ∨ a = 82378 ∨ a = 82379 ∨ a = 82380 ∨ a = 82381 ∨ a = 82382 ∨ a = 82383 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target82376]
    exact ⟨move82376, price31610⟩
  · unfold CheckedAddress
    rw [target82377]
    exact ⟨move82377, price31621⟩
  · unfold CheckedAddress
    rw [target82378]
    exact ⟨move82378, price31607⟩
  · unfold CheckedAddress
    rw [target82379]
    exact ⟨move82379, price31597⟩
  · unfold CheckedAddress
    rw [target82380]
    exact ⟨move82380, price31614⟩
  · unfold CheckedAddress
    rw [target82381]
    exact ⟨move82381, price31624⟩
  · unfold CheckedAddress
    rw [target82382]
    exact ⟨move82382, price31601⟩
  · unfold CheckedAddress
    rw [target82383]
    exact ⟨move82383, price31600⟩

end Levine.RankThreeLowCharts.Chart521
