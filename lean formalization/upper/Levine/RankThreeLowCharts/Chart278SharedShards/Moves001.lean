import Levine.RankThreeLowCharts.Chart278SharedShards.Input
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart278
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56775 : moveTest 56775 = true := by kernel_check_true
private theorem target56775 : target (flat 56775) = 18834 := of_decide_eq_true (by kernel_check_true)

private theorem move56776 : moveTest 56776 = true := by kernel_check_true
private theorem target56776 : target (flat 56776) = 18834 := of_decide_eq_true (by kernel_check_true)

private theorem move56777 : moveTest 56777 = true := by kernel_check_true
private theorem target56777 : target (flat 56777) = 18823 := of_decide_eq_true (by kernel_check_true)

private theorem move56778 : moveTest 56778 = true := by kernel_check_true
private theorem target56778 : target (flat 56778) = 18831 := of_decide_eq_true (by kernel_check_true)

private theorem move56779 : moveTest 56779 = true := by kernel_check_true
private theorem target56779 : target (flat 56779) = 18839 := of_decide_eq_true (by kernel_check_true)

private theorem move56780 : moveTest 56780 = true := by kernel_check_true
private theorem target56780 : target (flat 56780) = 18823 := of_decide_eq_true (by kernel_check_true)

private theorem move56781 : moveTest 56781 = true := by kernel_check_true
private theorem target56781 : target (flat 56781) = 18839 := of_decide_eq_true (by kernel_check_true)

private theorem move56782 : moveTest 56782 = true := by kernel_check_true
private theorem target56782 : target (flat 56782) = 18831 := of_decide_eq_true (by kernel_check_true)


theorem moves1 (a : ℕ) (lo : 56775 ≤ a) (hi : a < 56783) :
    CheckedAddress a := by
  have choice : a = 56775 ∨ a = 56776 ∨ a = 56777 ∨ a = 56778 ∨ a = 56779 ∨ a = 56780 ∨ a = 56781 ∨ a = 56782 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56775]
    exact ⟨move56775, price18834⟩
  · unfold CheckedAddress
    rw [target56776]
    exact ⟨move56776, price18834⟩
  · unfold CheckedAddress
    rw [target56777]
    exact ⟨move56777, price18823⟩
  · unfold CheckedAddress
    rw [target56778]
    exact ⟨move56778, price18831⟩
  · unfold CheckedAddress
    rw [target56779]
    exact ⟨move56779, price18839⟩
  · unfold CheckedAddress
    rw [target56780]
    exact ⟨move56780, price18823⟩
  · unfold CheckedAddress
    rw [target56781]
    exact ⟨move56781, price18839⟩
  · unfold CheckedAddress
    rw [target56782]
    exact ⟨move56782, price18831⟩

end Levine.RankThreeLowCharts.Chart278
