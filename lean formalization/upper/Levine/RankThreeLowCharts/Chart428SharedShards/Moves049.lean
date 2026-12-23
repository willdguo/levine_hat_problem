import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68387 : moveTest 68387 = true := by kernel_check_true
private theorem target68387 : target (flat 68387) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68388 : moveTest 68388 = true := by kernel_check_true
private theorem target68388 : target (flat 68388) = 24081 := of_decide_eq_true (by kernel_check_true)

private theorem move68389 : moveTest 68389 = true := by kernel_check_true
private theorem target68389 : target (flat 68389) = 24081 := of_decide_eq_true (by kernel_check_true)

private theorem move68390 : moveTest 68390 = true := by kernel_check_true
private theorem target68390 : target (flat 68390) = 24078 := of_decide_eq_true (by kernel_check_true)

private theorem move68391 : moveTest 68391 = true := by kernel_check_true
private theorem target68391 : target (flat 68391) = 24078 := of_decide_eq_true (by kernel_check_true)

private theorem move68392 : moveTest 68392 = true := by kernel_check_true
private theorem target68392 : target (flat 68392) = 24081 := of_decide_eq_true (by kernel_check_true)

private theorem move68393 : moveTest 68393 = true := by kernel_check_true
private theorem target68393 : target (flat 68393) = 24081 := of_decide_eq_true (by kernel_check_true)

private theorem move68394 : moveTest 68394 = true := by kernel_check_true
private theorem target68394 : target (flat 68394) = 24084 := of_decide_eq_true (by kernel_check_true)

theorem moves49 (a : ℕ) (lo : 68387 ≤ a) (hi : a < 68395) :
    CheckedAddress a := by
  have choice : a = 68387 ∨ a = 68388 ∨ a = 68389 ∨ a = 68390 ∨ a = 68391 ∨ a = 68392 ∨ a = 68393 ∨ a = 68394 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68387]
    exact ⟨move68387, price24095⟩
  · unfold CheckedAddress
    rw [target68388]
    exact ⟨move68388, price24081⟩
  · unfold CheckedAddress
    rw [target68389]
    exact ⟨move68389, price24081⟩
  · unfold CheckedAddress
    rw [target68390]
    exact ⟨move68390, price24078⟩
  · unfold CheckedAddress
    rw [target68391]
    exact ⟨move68391, price24078⟩
  · unfold CheckedAddress
    rw [target68392]
    exact ⟨move68392, price24081⟩
  · unfold CheckedAddress
    rw [target68393]
    exact ⟨move68393, price24081⟩
  · unfold CheckedAddress
    rw [target68394]
    exact ⟨move68394, price24084⟩

end Levine.RankThreeLowCharts.Chart428
