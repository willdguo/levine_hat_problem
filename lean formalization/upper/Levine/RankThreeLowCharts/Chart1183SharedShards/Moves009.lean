import Levine.RankThreeLowCharts.Chart1183SharedShards.Input
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices002

namespace Levine.RankThreeLowCharts.Chart1183
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110376 : moveTest 110376 = true := by kernel_check_true
private theorem target110376 : target (flat 110376) = 46709 := of_decide_eq_true (by kernel_check_true)

private theorem move110377 : moveTest 110377 = true := by kernel_check_true
private theorem target110377 : target (flat 110377) = 46708 := of_decide_eq_true (by kernel_check_true)

private theorem move110378 : moveTest 110378 = true := by kernel_check_true
private theorem target110378 : target (flat 110378) = 46710 := of_decide_eq_true (by kernel_check_true)

private theorem move110379 : moveTest 110379 = true := by kernel_check_true
private theorem target110379 : target (flat 110379) = 46711 := of_decide_eq_true (by kernel_check_true)

private theorem move110380 : moveTest 110380 = true := by kernel_check_true
private theorem target110380 : target (flat 110380) = 46710 := of_decide_eq_true (by kernel_check_true)

private theorem move110381 : moveTest 110381 = true := by kernel_check_true
private theorem target110381 : target (flat 110381) = 46711 := of_decide_eq_true (by kernel_check_true)

private theorem move110382 : moveTest 110382 = true := by kernel_check_true
private theorem target110382 : target (flat 110382) = 46711 := of_decide_eq_true (by kernel_check_true)

private theorem move110383 : moveTest 110383 = true := by kernel_check_true
private theorem target110383 : target (flat 110383) = 46711 := of_decide_eq_true (by kernel_check_true)


theorem moves9 (a : ℕ) (lo : 110376 ≤ a) (hi : a < 110384) :
    CheckedAddress a := by
  have choice : a = 110376 ∨ a = 110377 ∨ a = 110378 ∨ a = 110379 ∨ a = 110380 ∨ a = 110381 ∨ a = 110382 ∨ a = 110383 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110376]
    exact ⟨move110376, price46709⟩
  · unfold CheckedAddress
    rw [target110377]
    exact ⟨move110377, price46708⟩
  · unfold CheckedAddress
    rw [target110378]
    exact ⟨move110378, price46710⟩
  · unfold CheckedAddress
    rw [target110379]
    exact ⟨move110379, price46711⟩
  · unfold CheckedAddress
    rw [target110380]
    exact ⟨move110380, price46710⟩
  · unfold CheckedAddress
    rw [target110381]
    exact ⟨move110381, price46711⟩
  · unfold CheckedAddress
    rw [target110382]
    exact ⟨move110382, price46711⟩
  · unfold CheckedAddress
    rw [target110383]
    exact ⟨move110383, price46711⟩

end Levine.RankThreeLowCharts.Chart1183
