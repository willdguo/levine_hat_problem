import Levine.RankThreeLowCharts.Chart1034SharedShards.Input
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart1034
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move105535 : moveTest 105535 = true := by kernel_check_true
private theorem target105535 : target (flat 105535) = 45276 := of_decide_eq_true (by kernel_check_true)

private theorem move105536 : moveTest 105536 = true := by kernel_check_true
private theorem target105536 : target (flat 105536) = 45276 := of_decide_eq_true (by kernel_check_true)

private theorem move105537 : moveTest 105537 = true := by kernel_check_true
private theorem target105537 : target (flat 105537) = 45264 := of_decide_eq_true (by kernel_check_true)

private theorem move105538 : moveTest 105538 = true := by kernel_check_true
private theorem target105538 : target (flat 105538) = 45264 := of_decide_eq_true (by kernel_check_true)

private theorem move105539 : moveTest 105539 = true := by kernel_check_true
private theorem target105539 : target (flat 105539) = 45262 := of_decide_eq_true (by kernel_check_true)

private theorem move105540 : moveTest 105540 = true := by kernel_check_true
private theorem target105540 : target (flat 105540) = 45262 := of_decide_eq_true (by kernel_check_true)

private theorem move105541 : moveTest 105541 = true := by kernel_check_true
private theorem target105541 : target (flat 105541) = 45274 := of_decide_eq_true (by kernel_check_true)

private theorem move105542 : moveTest 105542 = true := by kernel_check_true
private theorem target105542 : target (flat 105542) = 45274 := of_decide_eq_true (by kernel_check_true)


theorem moves11 (a : ℕ) (lo : 105535 ≤ a) (hi : a < 105543) :
    CheckedAddress a := by
  have choice : a = 105535 ∨ a = 105536 ∨ a = 105537 ∨ a = 105538 ∨ a = 105539 ∨ a = 105540 ∨ a = 105541 ∨ a = 105542 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target105535]
    exact ⟨move105535, price45276⟩
  · unfold CheckedAddress
    rw [target105536]
    exact ⟨move105536, price45276⟩
  · unfold CheckedAddress
    rw [target105537]
    exact ⟨move105537, price45264⟩
  · unfold CheckedAddress
    rw [target105538]
    exact ⟨move105538, price45264⟩
  · unfold CheckedAddress
    rw [target105539]
    exact ⟨move105539, price45262⟩
  · unfold CheckedAddress
    rw [target105540]
    exact ⟨move105540, price45262⟩
  · unfold CheckedAddress
    rw [target105541]
    exact ⟨move105541, price45274⟩
  · unfold CheckedAddress
    rw [target105542]
    exact ⟨move105542, price45274⟩

end Levine.RankThreeLowCharts.Chart1034
