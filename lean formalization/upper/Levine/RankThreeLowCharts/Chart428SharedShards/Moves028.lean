import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68219 : moveTest 68219 = true := by kernel_check_true
private theorem target68219 : target (flat 68219) = 24098 := of_decide_eq_true (by kernel_check_true)

private theorem move68220 : moveTest 68220 = true := by kernel_check_true
private theorem target68220 : target (flat 68220) = 24080 := of_decide_eq_true (by kernel_check_true)

private theorem move68221 : moveTest 68221 = true := by kernel_check_true
private theorem target68221 : target (flat 68221) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68222 : moveTest 68222 = true := by kernel_check_true
private theorem target68222 : target (flat 68222) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68223 : moveTest 68223 = true := by kernel_check_true
private theorem target68223 : target (flat 68223) = 24088 := of_decide_eq_true (by kernel_check_true)

private theorem move68224 : moveTest 68224 = true := by kernel_check_true
private theorem target68224 : target (flat 68224) = 24088 := of_decide_eq_true (by kernel_check_true)

private theorem move68225 : moveTest 68225 = true := by kernel_check_true
private theorem target68225 : target (flat 68225) = 24089 := of_decide_eq_true (by kernel_check_true)

private theorem move68226 : moveTest 68226 = true := by kernel_check_true
private theorem target68226 : target (flat 68226) = 24097 := of_decide_eq_true (by kernel_check_true)

theorem moves28 (a : ℕ) (lo : 68219 ≤ a) (hi : a < 68227) :
    CheckedAddress a := by
  have choice : a = 68219 ∨ a = 68220 ∨ a = 68221 ∨ a = 68222 ∨ a = 68223 ∨ a = 68224 ∨ a = 68225 ∨ a = 68226 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68219]
    exact ⟨move68219, price24098⟩
  · unfold CheckedAddress
    rw [target68220]
    exact ⟨move68220, price24080⟩
  · unfold CheckedAddress
    rw [target68221]
    exact ⟨move68221, price24094⟩
  · unfold CheckedAddress
    rw [target68222]
    exact ⟨move68222, price24094⟩
  · unfold CheckedAddress
    rw [target68223]
    exact ⟨move68223, price24088⟩
  · unfold CheckedAddress
    rw [target68224]
    exact ⟨move68224, price24088⟩
  · unfold CheckedAddress
    rw [target68225]
    exact ⟨move68225, price24089⟩
  · unfold CheckedAddress
    rw [target68226]
    exact ⟨move68226, price24097⟩

end Levine.RankThreeLowCharts.Chart428
