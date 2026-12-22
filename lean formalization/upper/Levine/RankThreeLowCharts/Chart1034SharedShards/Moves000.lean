import Levine.RankThreeLowCharts.Chart1034SharedShards.Input
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart1034
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move105447 : moveTest 105447 = true := by kernel_check_true
private theorem target105447 : target (flat 105447) = 45269 := of_decide_eq_true (by kernel_check_true)

private theorem move105448 : moveTest 105448 = true := by kernel_check_true
private theorem target105448 : target (flat 105448) = 45257 := of_decide_eq_true (by kernel_check_true)

private theorem move105449 : moveTest 105449 = true := by kernel_check_true
private theorem target105449 : target (flat 105449) = 45257 := of_decide_eq_true (by kernel_check_true)

private theorem move105450 : moveTest 105450 = true := by kernel_check_true
private theorem target105450 : target (flat 105450) = 45269 := of_decide_eq_true (by kernel_check_true)

private theorem move105451 : moveTest 105451 = true := by kernel_check_true
private theorem target105451 : target (flat 105451) = 45270 := of_decide_eq_true (by kernel_check_true)

private theorem move105452 : moveTest 105452 = true := by kernel_check_true
private theorem target105452 : target (flat 105452) = 45258 := of_decide_eq_true (by kernel_check_true)

private theorem move105453 : moveTest 105453 = true := by kernel_check_true
private theorem target105453 : target (flat 105453) = 45270 := of_decide_eq_true (by kernel_check_true)

private theorem move105454 : moveTest 105454 = true := by kernel_check_true
private theorem target105454 : target (flat 105454) = 45258 := of_decide_eq_true (by kernel_check_true)


theorem moves0 (a : ℕ) (lo : 105447 ≤ a) (hi : a < 105455) :
    CheckedAddress a := by
  have choice : a = 105447 ∨ a = 105448 ∨ a = 105449 ∨ a = 105450 ∨ a = 105451 ∨ a = 105452 ∨ a = 105453 ∨ a = 105454 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target105447]
    exact ⟨move105447, price45269⟩
  · unfold CheckedAddress
    rw [target105448]
    exact ⟨move105448, price45257⟩
  · unfold CheckedAddress
    rw [target105449]
    exact ⟨move105449, price45257⟩
  · unfold CheckedAddress
    rw [target105450]
    exact ⟨move105450, price45269⟩
  · unfold CheckedAddress
    rw [target105451]
    exact ⟨move105451, price45270⟩
  · unfold CheckedAddress
    rw [target105452]
    exact ⟨move105452, price45258⟩
  · unfold CheckedAddress
    rw [target105453]
    exact ⟨move105453, price45270⟩
  · unfold CheckedAddress
    rw [target105454]
    exact ⟨move105454, price45258⟩

end Levine.RankThreeLowCharts.Chart1034
