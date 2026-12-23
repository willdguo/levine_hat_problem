import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68259 : moveTest 68259 = true := by kernel_check_true
private theorem target68259 : target (flat 68259) = 24098 := of_decide_eq_true (by kernel_check_true)

private theorem move68260 : moveTest 68260 = true := by kernel_check_true
private theorem target68260 : target (flat 68260) = 24099 := of_decide_eq_true (by kernel_check_true)

private theorem move68261 : moveTest 68261 = true := by kernel_check_true
private theorem target68261 : target (flat 68261) = 24080 := of_decide_eq_true (by kernel_check_true)

private theorem move68262 : moveTest 68262 = true := by kernel_check_true
private theorem target68262 : target (flat 68262) = 24089 := of_decide_eq_true (by kernel_check_true)

private theorem move68263 : moveTest 68263 = true := by kernel_check_true
private theorem target68263 : target (flat 68263) = 24088 := of_decide_eq_true (by kernel_check_true)

private theorem move68264 : moveTest 68264 = true := by kernel_check_true
private theorem target68264 : target (flat 68264) = 24088 := of_decide_eq_true (by kernel_check_true)

private theorem move68265 : moveTest 68265 = true := by kernel_check_true
private theorem target68265 : target (flat 68265) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68266 : moveTest 68266 = true := by kernel_check_true
private theorem target68266 : target (flat 68266) = 24091 := of_decide_eq_true (by kernel_check_true)

theorem moves33 (a : ℕ) (lo : 68259 ≤ a) (hi : a < 68267) :
    CheckedAddress a := by
  have choice : a = 68259 ∨ a = 68260 ∨ a = 68261 ∨ a = 68262 ∨ a = 68263 ∨ a = 68264 ∨ a = 68265 ∨ a = 68266 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68259]
    exact ⟨move68259, price24098⟩
  · unfold CheckedAddress
    rw [target68260]
    exact ⟨move68260, price24099⟩
  · unfold CheckedAddress
    rw [target68261]
    exact ⟨move68261, price24080⟩
  · unfold CheckedAddress
    rw [target68262]
    exact ⟨move68262, price24089⟩
  · unfold CheckedAddress
    rw [target68263]
    exact ⟨move68263, price24088⟩
  · unfold CheckedAddress
    rw [target68264]
    exact ⟨move68264, price24088⟩
  · unfold CheckedAddress
    rw [target68265]
    exact ⟨move68265, price24091⟩
  · unfold CheckedAddress
    rw [target68266]
    exact ⟨move68266, price24091⟩

end Levine.RankThreeLowCharts.Chart428
