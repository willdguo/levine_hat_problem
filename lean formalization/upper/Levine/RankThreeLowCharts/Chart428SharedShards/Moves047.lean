import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68371 : moveTest 68371 = true := by kernel_check_true
private theorem target68371 : target (flat 68371) = 24088 := of_decide_eq_true (by kernel_check_true)

private theorem move68372 : moveTest 68372 = true := by kernel_check_true
private theorem target68372 : target (flat 68372) = 24093 := of_decide_eq_true (by kernel_check_true)

private theorem move68373 : moveTest 68373 = true := by kernel_check_true
private theorem target68373 : target (flat 68373) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68374 : moveTest 68374 = true := by kernel_check_true
private theorem target68374 : target (flat 68374) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68375 : moveTest 68375 = true := by kernel_check_true
private theorem target68375 : target (flat 68375) = 24085 := of_decide_eq_true (by kernel_check_true)

private theorem move68376 : moveTest 68376 = true := by kernel_check_true
private theorem target68376 : target (flat 68376) = 24083 := of_decide_eq_true (by kernel_check_true)

private theorem move68377 : moveTest 68377 = true := by kernel_check_true
private theorem target68377 : target (flat 68377) = 24088 := of_decide_eq_true (by kernel_check_true)

private theorem move68378 : moveTest 68378 = true := by kernel_check_true
private theorem target68378 : target (flat 68378) = 24088 := of_decide_eq_true (by kernel_check_true)

theorem moves47 (a : ℕ) (lo : 68371 ≤ a) (hi : a < 68379) :
    CheckedAddress a := by
  have choice : a = 68371 ∨ a = 68372 ∨ a = 68373 ∨ a = 68374 ∨ a = 68375 ∨ a = 68376 ∨ a = 68377 ∨ a = 68378 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68371]
    exact ⟨move68371, price24088⟩
  · unfold CheckedAddress
    rw [target68372]
    exact ⟨move68372, price24093⟩
  · unfold CheckedAddress
    rw [target68373]
    exact ⟨move68373, price24091⟩
  · unfold CheckedAddress
    rw [target68374]
    exact ⟨move68374, price24091⟩
  · unfold CheckedAddress
    rw [target68375]
    exact ⟨move68375, price24085⟩
  · unfold CheckedAddress
    rw [target68376]
    exact ⟨move68376, price24083⟩
  · unfold CheckedAddress
    rw [target68377]
    exact ⟨move68377, price24088⟩
  · unfold CheckedAddress
    rw [target68378]
    exact ⟨move68378, price24088⟩

end Levine.RankThreeLowCharts.Chart428
