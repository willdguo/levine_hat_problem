import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68235 : moveTest 68235 = true := by kernel_check_true
private theorem target68235 : target (flat 68235) = 24080 := of_decide_eq_true (by kernel_check_true)

private theorem move68236 : moveTest 68236 = true := by kernel_check_true
private theorem target68236 : target (flat 68236) = 24089 := of_decide_eq_true (by kernel_check_true)

private theorem move68237 : moveTest 68237 = true := by kernel_check_true
private theorem target68237 : target (flat 68237) = 24088 := of_decide_eq_true (by kernel_check_true)

private theorem move68238 : moveTest 68238 = true := by kernel_check_true
private theorem target68238 : target (flat 68238) = 24088 := of_decide_eq_true (by kernel_check_true)

private theorem move68239 : moveTest 68239 = true := by kernel_check_true
private theorem target68239 : target (flat 68239) = 24099 := of_decide_eq_true (by kernel_check_true)

private theorem move68240 : moveTest 68240 = true := by kernel_check_true
private theorem target68240 : target (flat 68240) = 24099 := of_decide_eq_true (by kernel_check_true)

private theorem move68241 : moveTest 68241 = true := by kernel_check_true
private theorem target68241 : target (flat 68241) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68242 : moveTest 68242 = true := by kernel_check_true
private theorem target68242 : target (flat 68242) = 24097 := of_decide_eq_true (by kernel_check_true)

theorem moves30 (a : ℕ) (lo : 68235 ≤ a) (hi : a < 68243) :
    CheckedAddress a := by
  have choice : a = 68235 ∨ a = 68236 ∨ a = 68237 ∨ a = 68238 ∨ a = 68239 ∨ a = 68240 ∨ a = 68241 ∨ a = 68242 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68235]
    exact ⟨move68235, price24080⟩
  · unfold CheckedAddress
    rw [target68236]
    exact ⟨move68236, price24089⟩
  · unfold CheckedAddress
    rw [target68237]
    exact ⟨move68237, price24088⟩
  · unfold CheckedAddress
    rw [target68238]
    exact ⟨move68238, price24088⟩
  · unfold CheckedAddress
    rw [target68239]
    exact ⟨move68239, price24099⟩
  · unfold CheckedAddress
    rw [target68240]
    exact ⟨move68240, price24099⟩
  · unfold CheckedAddress
    rw [target68241]
    exact ⟨move68241, price24097⟩
  · unfold CheckedAddress
    rw [target68242]
    exact ⟨move68242, price24097⟩

end Levine.RankThreeLowCharts.Chart428
