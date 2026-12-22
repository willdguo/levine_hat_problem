import Levine.RankThreeLowCharts.Chart1034SharedShards.Input
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart1034
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move105559 : moveTest 105559 = true := by kernel_check_true
private theorem target105559 : target (flat 105559) = 45277 := of_decide_eq_true (by kernel_check_true)

private theorem move105560 : moveTest 105560 = true := by kernel_check_true
private theorem target105560 : target (flat 105560) = 45273 := of_decide_eq_true (by kernel_check_true)

private theorem move105561 : moveTest 105561 = true := by kernel_check_true
private theorem target105561 : target (flat 105561) = 45277 := of_decide_eq_true (by kernel_check_true)

private theorem move105562 : moveTest 105562 = true := by kernel_check_true
private theorem target105562 : target (flat 105562) = 45273 := of_decide_eq_true (by kernel_check_true)

private theorem move105563 : moveTest 105563 = true := by kernel_check_true
private theorem target105563 : target (flat 105563) = 45265 := of_decide_eq_true (by kernel_check_true)

private theorem move105564 : moveTest 105564 = true := by kernel_check_true
private theorem target105564 : target (flat 105564) = 45261 := of_decide_eq_true (by kernel_check_true)

private theorem move105565 : moveTest 105565 = true := by kernel_check_true
private theorem target105565 : target (flat 105565) = 45265 := of_decide_eq_true (by kernel_check_true)

private theorem move105566 : moveTest 105566 = true := by kernel_check_true
private theorem target105566 : target (flat 105566) = 45261 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 105559 ≤ a) (hi : a < 105567) :
    CheckedAddress a := by
  have choice : a = 105559 ∨ a = 105560 ∨ a = 105561 ∨ a = 105562 ∨ a = 105563 ∨ a = 105564 ∨ a = 105565 ∨ a = 105566 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target105559]
    exact ⟨move105559, price45277⟩
  · unfold CheckedAddress
    rw [target105560]
    exact ⟨move105560, price45273⟩
  · unfold CheckedAddress
    rw [target105561]
    exact ⟨move105561, price45277⟩
  · unfold CheckedAddress
    rw [target105562]
    exact ⟨move105562, price45273⟩
  · unfold CheckedAddress
    rw [target105563]
    exact ⟨move105563, price45265⟩
  · unfold CheckedAddress
    rw [target105564]
    exact ⟨move105564, price45261⟩
  · unfold CheckedAddress
    rw [target105565]
    exact ⟨move105565, price45265⟩
  · unfold CheckedAddress
    rw [target105566]
    exact ⟨move105566, price45261⟩

end Levine.RankThreeLowCharts.Chart1034
