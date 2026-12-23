import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106775 : moveTest 106775 = true := by kernel_check_true
private theorem target106775 : target (flat 106775) = 45345 := of_decide_eq_true (by kernel_check_true)

private theorem move106776 : moveTest 106776 = true := by kernel_check_true
private theorem target106776 : target (flat 106776) = 45327 := of_decide_eq_true (by kernel_check_true)

private theorem move106777 : moveTest 106777 = true := by kernel_check_true
private theorem target106777 : target (flat 106777) = 45344 := of_decide_eq_true (by kernel_check_true)

private theorem move106778 : moveTest 106778 = true := by kernel_check_true
private theorem target106778 : target (flat 106778) = 45346 := of_decide_eq_true (by kernel_check_true)

private theorem move106779 : moveTest 106779 = true := by kernel_check_true
private theorem target106779 : target (flat 106779) = 45345 := of_decide_eq_true (by kernel_check_true)

private theorem move106780 : moveTest 106780 = true := by kernel_check_true
private theorem target106780 : target (flat 106780) = 45335 := of_decide_eq_true (by kernel_check_true)

private theorem move106781 : moveTest 106781 = true := by kernel_check_true
private theorem target106781 : target (flat 106781) = 45345 := of_decide_eq_true (by kernel_check_true)

private theorem move106782 : moveTest 106782 = true := by kernel_check_true
private theorem target106782 : target (flat 106782) = 45326 := of_decide_eq_true (by kernel_check_true)

theorem moves21 (a : ℕ) (lo : 106775 ≤ a) (hi : a < 106783) :
    CheckedAddress a := by
  have choice : a = 106775 ∨ a = 106776 ∨ a = 106777 ∨ a = 106778 ∨ a = 106779 ∨ a = 106780 ∨ a = 106781 ∨ a = 106782 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106775]
    exact ⟨move106775, price45345⟩
  · unfold CheckedAddress
    rw [target106776]
    exact ⟨move106776, price45327⟩
  · unfold CheckedAddress
    rw [target106777]
    exact ⟨move106777, price45344⟩
  · unfold CheckedAddress
    rw [target106778]
    exact ⟨move106778, price45346⟩
  · unfold CheckedAddress
    rw [target106779]
    exact ⟨move106779, price45345⟩
  · unfold CheckedAddress
    rw [target106780]
    exact ⟨move106780, price45335⟩
  · unfold CheckedAddress
    rw [target106781]
    exact ⟨move106781, price45345⟩
  · unfold CheckedAddress
    rw [target106782]
    exact ⟨move106782, price45326⟩

end Levine.RankThreeLowCharts.Chart1037
