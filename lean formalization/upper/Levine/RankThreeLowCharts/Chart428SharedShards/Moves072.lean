import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68571 : moveTest 68571 = true := by kernel_check_true
private theorem target68571 : target (flat 68571) = 24089 := of_decide_eq_true (by kernel_check_true)

private theorem move68572 : moveTest 68572 = true := by kernel_check_true
private theorem target68572 : target (flat 68572) = 24080 := of_decide_eq_true (by kernel_check_true)

private theorem move68573 : moveTest 68573 = true := by kernel_check_true
private theorem target68573 : target (flat 68573) = 24081 := of_decide_eq_true (by kernel_check_true)

private theorem move68574 : moveTest 68574 = true := by kernel_check_true
private theorem target68574 : target (flat 68574) = 24088 := of_decide_eq_true (by kernel_check_true)

private theorem move68575 : moveTest 68575 = true := by kernel_check_true
private theorem target68575 : target (flat 68575) = 24088 := of_decide_eq_true (by kernel_check_true)

private theorem move68576 : moveTest 68576 = true := by kernel_check_true
private theorem target68576 : target (flat 68576) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68577 : moveTest 68577 = true := by kernel_check_true
private theorem target68577 : target (flat 68577) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68578 : moveTest 68578 = true := by kernel_check_true
private theorem target68578 : target (flat 68578) = 24079 := of_decide_eq_true (by kernel_check_true)

theorem moves72 (a : ℕ) (lo : 68571 ≤ a) (hi : a < 68579) :
    CheckedAddress a := by
  have choice : a = 68571 ∨ a = 68572 ∨ a = 68573 ∨ a = 68574 ∨ a = 68575 ∨ a = 68576 ∨ a = 68577 ∨ a = 68578 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68571]
    exact ⟨move68571, price24089⟩
  · unfold CheckedAddress
    rw [target68572]
    exact ⟨move68572, price24080⟩
  · unfold CheckedAddress
    rw [target68573]
    exact ⟨move68573, price24081⟩
  · unfold CheckedAddress
    rw [target68574]
    exact ⟨move68574, price24088⟩
  · unfold CheckedAddress
    rw [target68575]
    exact ⟨move68575, price24088⟩
  · unfold CheckedAddress
    rw [target68576]
    exact ⟨move68576, price24094⟩
  · unfold CheckedAddress
    rw [target68577]
    exact ⟨move68577, price24094⟩
  · unfold CheckedAddress
    rw [target68578]
    exact ⟨move68578, price24079⟩

end Levine.RankThreeLowCharts.Chart428
