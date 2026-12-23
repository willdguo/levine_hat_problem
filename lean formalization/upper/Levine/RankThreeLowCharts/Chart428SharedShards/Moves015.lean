import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68115 : moveTest 68115 = true := by kernel_check_true
private theorem target68115 : target (flat 68115) = 24079 := of_decide_eq_true (by kernel_check_true)

private theorem move68116 : moveTest 68116 = true := by kernel_check_true
private theorem target68116 : target (flat 68116) = 24093 := of_decide_eq_true (by kernel_check_true)

private theorem move68117 : moveTest 68117 = true := by kernel_check_true
private theorem target68117 : target (flat 68117) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move68118 : moveTest 68118 = true := by kernel_check_true
private theorem target68118 : target (flat 68118) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move68119 : moveTest 68119 = true := by kernel_check_true
private theorem target68119 : target (flat 68119) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68120 : moveTest 68120 = true := by kernel_check_true
private theorem target68120 : target (flat 68120) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68121 : moveTest 68121 = true := by kernel_check_true
private theorem target68121 : target (flat 68121) = 24100 := of_decide_eq_true (by kernel_check_true)

private theorem move68122 : moveTest 68122 = true := by kernel_check_true
private theorem target68122 : target (flat 68122) = 24079 := of_decide_eq_true (by kernel_check_true)

theorem moves15 (a : ℕ) (lo : 68115 ≤ a) (hi : a < 68123) :
    CheckedAddress a := by
  have choice : a = 68115 ∨ a = 68116 ∨ a = 68117 ∨ a = 68118 ∨ a = 68119 ∨ a = 68120 ∨ a = 68121 ∨ a = 68122 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68115]
    exact ⟨move68115, price24079⟩
  · unfold CheckedAddress
    rw [target68116]
    exact ⟨move68116, price24093⟩
  · unfold CheckedAddress
    rw [target68117]
    exact ⟨move68117, price24087⟩
  · unfold CheckedAddress
    rw [target68118]
    exact ⟨move68118, price24087⟩
  · unfold CheckedAddress
    rw [target68119]
    exact ⟨move68119, price24097⟩
  · unfold CheckedAddress
    rw [target68120]
    exact ⟨move68120, price24097⟩
  · unfold CheckedAddress
    rw [target68121]
    exact ⟨move68121, price24100⟩
  · unfold CheckedAddress
    rw [target68122]
    exact ⟨move68122, price24079⟩

end Levine.RankThreeLowCharts.Chart428
