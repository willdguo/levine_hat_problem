import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68139 : moveTest 68139 = true := by kernel_check_true
private theorem target68139 : target (flat 68139) = 24099 := of_decide_eq_true (by kernel_check_true)

private theorem move68140 : moveTest 68140 = true := by kernel_check_true
private theorem target68140 : target (flat 68140) = 24098 := of_decide_eq_true (by kernel_check_true)

private theorem move68141 : moveTest 68141 = true := by kernel_check_true
private theorem target68141 : target (flat 68141) = 24098 := of_decide_eq_true (by kernel_check_true)

private theorem move68142 : moveTest 68142 = true := by kernel_check_true
private theorem target68142 : target (flat 68142) = 24080 := of_decide_eq_true (by kernel_check_true)

private theorem move68143 : moveTest 68143 = true := by kernel_check_true
private theorem target68143 : target (flat 68143) = 24099 := of_decide_eq_true (by kernel_check_true)

private theorem move68144 : moveTest 68144 = true := by kernel_check_true
private theorem target68144 : target (flat 68144) = 24092 := of_decide_eq_true (by kernel_check_true)

private theorem move68145 : moveTest 68145 = true := by kernel_check_true
private theorem target68145 : target (flat 68145) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68146 : moveTest 68146 = true := by kernel_check_true
private theorem target68146 : target (flat 68146) = 24091 := of_decide_eq_true (by kernel_check_true)

theorem moves18 (a : ℕ) (lo : 68139 ≤ a) (hi : a < 68147) :
    CheckedAddress a := by
  have choice : a = 68139 ∨ a = 68140 ∨ a = 68141 ∨ a = 68142 ∨ a = 68143 ∨ a = 68144 ∨ a = 68145 ∨ a = 68146 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68139]
    exact ⟨move68139, price24099⟩
  · unfold CheckedAddress
    rw [target68140]
    exact ⟨move68140, price24098⟩
  · unfold CheckedAddress
    rw [target68141]
    exact ⟨move68141, price24098⟩
  · unfold CheckedAddress
    rw [target68142]
    exact ⟨move68142, price24080⟩
  · unfold CheckedAddress
    rw [target68143]
    exact ⟨move68143, price24099⟩
  · unfold CheckedAddress
    rw [target68144]
    exact ⟨move68144, price24092⟩
  · unfold CheckedAddress
    rw [target68145]
    exact ⟨move68145, price24091⟩
  · unfold CheckedAddress
    rw [target68146]
    exact ⟨move68146, price24091⟩

end Levine.RankThreeLowCharts.Chart428
