import Levine.RankThreeLowCharts.Chart1034SharedShards.Input
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart1034
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move105495 : moveTest 105495 = true := by kernel_check_true
private theorem target105495 : target (flat 105495) = 45254 := of_decide_eq_true (by kernel_check_true)

private theorem move105496 : moveTest 105496 = true := by kernel_check_true
private theorem target105496 : target (flat 105496) = 45253 := of_decide_eq_true (by kernel_check_true)

private theorem move105497 : moveTest 105497 = true := by kernel_check_true
private theorem target105497 : target (flat 105497) = 45254 := of_decide_eq_true (by kernel_check_true)

private theorem move105498 : moveTest 105498 = true := by kernel_check_true
private theorem target105498 : target (flat 105498) = 45260 := of_decide_eq_true (by kernel_check_true)

private theorem move105499 : moveTest 105499 = true := by kernel_check_true
private theorem target105499 : target (flat 105499) = 45260 := of_decide_eq_true (by kernel_check_true)

private theorem move105500 : moveTest 105500 = true := by kernel_check_true
private theorem target105500 : target (flat 105500) = 45272 := of_decide_eq_true (by kernel_check_true)

private theorem move105501 : moveTest 105501 = true := by kernel_check_true
private theorem target105501 : target (flat 105501) = 45271 := of_decide_eq_true (by kernel_check_true)

private theorem move105502 : moveTest 105502 = true := by kernel_check_true
private theorem target105502 : target (flat 105502) = 45259 := of_decide_eq_true (by kernel_check_true)


theorem moves6 (a : ℕ) (lo : 105495 ≤ a) (hi : a < 105503) :
    CheckedAddress a := by
  have choice : a = 105495 ∨ a = 105496 ∨ a = 105497 ∨ a = 105498 ∨ a = 105499 ∨ a = 105500 ∨ a = 105501 ∨ a = 105502 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target105495]
    exact ⟨move105495, price45254⟩
  · unfold CheckedAddress
    rw [target105496]
    exact ⟨move105496, price45253⟩
  · unfold CheckedAddress
    rw [target105497]
    exact ⟨move105497, price45254⟩
  · unfold CheckedAddress
    rw [target105498]
    exact ⟨move105498, price45260⟩
  · unfold CheckedAddress
    rw [target105499]
    exact ⟨move105499, price45260⟩
  · unfold CheckedAddress
    rw [target105500]
    exact ⟨move105500, price45272⟩
  · unfold CheckedAddress
    rw [target105501]
    exact ⟨move105501, price45271⟩
  · unfold CheckedAddress
    rw [target105502]
    exact ⟨move105502, price45259⟩

end Levine.RankThreeLowCharts.Chart1034
