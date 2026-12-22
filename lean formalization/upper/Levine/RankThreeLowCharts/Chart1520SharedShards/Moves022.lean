import Levine.RankThreeLowCharts.Chart1520SharedShards.Input
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices002

namespace Levine.RankThreeLowCharts.Chart1520
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move116039 : moveTest 116039 = true := by kernel_check_true
private theorem target116039 : target (flat 116039) = 50486 := of_decide_eq_true (by kernel_check_true)

private theorem move116040 : moveTest 116040 = true := by kernel_check_true
private theorem target116040 : target (flat 116040) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move116041 : moveTest 116041 = true := by kernel_check_true
private theorem target116041 : target (flat 116041) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move116042 : moveTest 116042 = true := by kernel_check_true
private theorem target116042 : target (flat 116042) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move116043 : moveTest 116043 = true := by kernel_check_true
private theorem target116043 : target (flat 116043) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move116044 : moveTest 116044 = true := by kernel_check_true
private theorem target116044 : target (flat 116044) = 50485 := of_decide_eq_true (by kernel_check_true)

private theorem move116045 : moveTest 116045 = true := by kernel_check_true
private theorem target116045 : target (flat 116045) = 50485 := of_decide_eq_true (by kernel_check_true)

private theorem move116046 : moveTest 116046 = true := by kernel_check_true
private theorem target116046 : target (flat 116046) = 50487 := of_decide_eq_true (by kernel_check_true)


theorem moves22 (a : ℕ) (lo : 116039 ≤ a) (hi : a < 116047) :
    CheckedAddress a := by
  have choice : a = 116039 ∨ a = 116040 ∨ a = 116041 ∨ a = 116042 ∨ a = 116043 ∨ a = 116044 ∨ a = 116045 ∨ a = 116046 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target116039]
    exact ⟨move116039, price50486⟩
  · unfold CheckedAddress
    rw [target116040]
    exact ⟨move116040, price50487⟩
  · unfold CheckedAddress
    rw [target116041]
    exact ⟨move116041, price50487⟩
  · unfold CheckedAddress
    rw [target116042]
    exact ⟨move116042, price50487⟩
  · unfold CheckedAddress
    rw [target116043]
    exact ⟨move116043, price50487⟩
  · unfold CheckedAddress
    rw [target116044]
    exact ⟨move116044, price50485⟩
  · unfold CheckedAddress
    rw [target116045]
    exact ⟨move116045, price50485⟩
  · unfold CheckedAddress
    rw [target116046]
    exact ⟨move116046, price50487⟩

end Levine.RankThreeLowCharts.Chart1520
