import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68243 : moveTest 68243 = true := by kernel_check_true
private theorem target68243 : target (flat 68243) = 24081 := of_decide_eq_true (by kernel_check_true)

private theorem move68244 : moveTest 68244 = true := by kernel_check_true
private theorem target68244 : target (flat 68244) = 24098 := of_decide_eq_true (by kernel_check_true)

private theorem move68245 : moveTest 68245 = true := by kernel_check_true
private theorem target68245 : target (flat 68245) = 24098 := of_decide_eq_true (by kernel_check_true)

private theorem move68246 : moveTest 68246 = true := by kernel_check_true
private theorem target68246 : target (flat 68246) = 24080 := of_decide_eq_true (by kernel_check_true)

private theorem move68247 : moveTest 68247 = true := by kernel_check_true
private theorem target68247 : target (flat 68247) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68248 : moveTest 68248 = true := by kernel_check_true
private theorem target68248 : target (flat 68248) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68249 : moveTest 68249 = true := by kernel_check_true
private theorem target68249 : target (flat 68249) = 24088 := of_decide_eq_true (by kernel_check_true)

private theorem move68250 : moveTest 68250 = true := by kernel_check_true
private theorem target68250 : target (flat 68250) = 24088 := of_decide_eq_true (by kernel_check_true)

theorem moves31 (a : ℕ) (lo : 68243 ≤ a) (hi : a < 68251) :
    CheckedAddress a := by
  have choice : a = 68243 ∨ a = 68244 ∨ a = 68245 ∨ a = 68246 ∨ a = 68247 ∨ a = 68248 ∨ a = 68249 ∨ a = 68250 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68243]
    exact ⟨move68243, price24081⟩
  · unfold CheckedAddress
    rw [target68244]
    exact ⟨move68244, price24098⟩
  · unfold CheckedAddress
    rw [target68245]
    exact ⟨move68245, price24098⟩
  · unfold CheckedAddress
    rw [target68246]
    exact ⟨move68246, price24080⟩
  · unfold CheckedAddress
    rw [target68247]
    exact ⟨move68247, price24094⟩
  · unfold CheckedAddress
    rw [target68248]
    exact ⟨move68248, price24094⟩
  · unfold CheckedAddress
    rw [target68249]
    exact ⟨move68249, price24088⟩
  · unfold CheckedAddress
    rw [target68250]
    exact ⟨move68250, price24088⟩

end Levine.RankThreeLowCharts.Chart428
