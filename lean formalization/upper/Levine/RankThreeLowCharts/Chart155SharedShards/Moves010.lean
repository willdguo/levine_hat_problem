import Levine.RankThreeLowCharts.Chart155SharedShards.Input
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices023
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices024
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices025

namespace Levine.RankThreeLowCharts.Chart155
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move39655 : moveTest 39655 = true := by kernel_check_true
private theorem target39655 : target (flat 39655) = 12495 := of_decide_eq_true (by kernel_check_true)

private theorem move39656 : moveTest 39656 = true := by kernel_check_true
private theorem target39656 : target (flat 39656) = 12520 := of_decide_eq_true (by kernel_check_true)

private theorem move39657 : moveTest 39657 = true := by kernel_check_true
private theorem target39657 : target (flat 39657) = 12519 := of_decide_eq_true (by kernel_check_true)

private theorem move39658 : moveTest 39658 = true := by kernel_check_true
private theorem target39658 : target (flat 39658) = 12516 := of_decide_eq_true (by kernel_check_true)

private theorem move39659 : moveTest 39659 = true := by kernel_check_true
private theorem target39659 : target (flat 39659) = 12516 := of_decide_eq_true (by kernel_check_true)

private theorem move39660 : moveTest 39660 = true := by kernel_check_true
private theorem target39660 : target (flat 39660) = 12496 := of_decide_eq_true (by kernel_check_true)

private theorem move39661 : moveTest 39661 = true := by kernel_check_true
private theorem target39661 : target (flat 39661) = 12517 := of_decide_eq_true (by kernel_check_true)

private theorem move39662 : moveTest 39662 = true := by kernel_check_true
private theorem target39662 : target (flat 39662) = 12517 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 39655 ≤ a) (hi : a < 39663) :
    CheckedAddress a := by
  have choice : a = 39655 ∨ a = 39656 ∨ a = 39657 ∨ a = 39658 ∨ a = 39659 ∨ a = 39660 ∨ a = 39661 ∨ a = 39662 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target39655]
    exact ⟨move39655, price12495⟩
  · unfold CheckedAddress
    rw [target39656]
    exact ⟨move39656, price12520⟩
  · unfold CheckedAddress
    rw [target39657]
    exact ⟨move39657, price12519⟩
  · unfold CheckedAddress
    rw [target39658]
    exact ⟨move39658, price12516⟩
  · unfold CheckedAddress
    rw [target39659]
    exact ⟨move39659, price12516⟩
  · unfold CheckedAddress
    rw [target39660]
    exact ⟨move39660, price12496⟩
  · unfold CheckedAddress
    rw [target39661]
    exact ⟨move39661, price12517⟩
  · unfold CheckedAddress
    rw [target39662]
    exact ⟨move39662, price12517⟩

end Levine.RankThreeLowCharts.Chart155
