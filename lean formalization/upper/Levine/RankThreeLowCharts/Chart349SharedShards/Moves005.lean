import Levine.RankThreeLowCharts.Chart349SharedShards.Input
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62254 : moveTest 62254 = true := by kernel_check_true
private theorem target62254 : target (flat 62254) = 21108 := of_decide_eq_true (by kernel_check_true)

private theorem move62255 : moveTest 62255 = true := by kernel_check_true
private theorem target62255 : target (flat 62255) = 21108 := of_decide_eq_true (by kernel_check_true)

private theorem move62256 : moveTest 62256 = true := by kernel_check_true
private theorem target62256 : target (flat 62256) = 21115 := of_decide_eq_true (by kernel_check_true)

private theorem move62257 : moveTest 62257 = true := by kernel_check_true
private theorem target62257 : target (flat 62257) = 21115 := of_decide_eq_true (by kernel_check_true)

private theorem move62258 : moveTest 62258 = true := by kernel_check_true
private theorem target62258 : target (flat 62258) = 21103 := of_decide_eq_true (by kernel_check_true)

private theorem move62259 : moveTest 62259 = true := by kernel_check_true
private theorem target62259 : target (flat 62259) = 21111 := of_decide_eq_true (by kernel_check_true)

private theorem move62260 : moveTest 62260 = true := by kernel_check_true
private theorem target62260 : target (flat 62260) = 21103 := of_decide_eq_true (by kernel_check_true)

private theorem move62261 : moveTest 62261 = true := by kernel_check_true
private theorem target62261 : target (flat 62261) = 21111 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 62254 ≤ a) (hi : a < 62262) :
    CheckedAddress a := by
  have choice : a = 62254 ∨ a = 62255 ∨ a = 62256 ∨ a = 62257 ∨ a = 62258 ∨ a = 62259 ∨ a = 62260 ∨ a = 62261 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62254]
    exact ⟨move62254, price21108⟩
  · unfold CheckedAddress
    rw [target62255]
    exact ⟨move62255, price21108⟩
  · unfold CheckedAddress
    rw [target62256]
    exact ⟨move62256, price21115⟩
  · unfold CheckedAddress
    rw [target62257]
    exact ⟨move62257, price21115⟩
  · unfold CheckedAddress
    rw [target62258]
    exact ⟨move62258, price21103⟩
  · unfold CheckedAddress
    rw [target62259]
    exact ⟨move62259, price21111⟩
  · unfold CheckedAddress
    rw [target62260]
    exact ⟨move62260, price21103⟩
  · unfold CheckedAddress
    rw [target62261]
    exact ⟨move62261, price21111⟩

end Levine.RankThreeLowCharts.Chart349
