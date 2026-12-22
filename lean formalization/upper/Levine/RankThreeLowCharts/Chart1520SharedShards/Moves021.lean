import Levine.RankThreeLowCharts.Chart1520SharedShards.Input
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1520
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move116031 : moveTest 116031 = true := by kernel_check_true
private theorem target116031 : target (flat 116031) = 50486 := of_decide_eq_true (by kernel_check_true)

private theorem move116032 : moveTest 116032 = true := by kernel_check_true
private theorem target116032 : target (flat 116032) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move116033 : moveTest 116033 = true := by kernel_check_true
private theorem target116033 : target (flat 116033) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move116034 : moveTest 116034 = true := by kernel_check_true
private theorem target116034 : target (flat 116034) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move116035 : moveTest 116035 = true := by kernel_check_true
private theorem target116035 : target (flat 116035) = 50486 := of_decide_eq_true (by kernel_check_true)

private theorem move116036 : moveTest 116036 = true := by kernel_check_true
private theorem target116036 : target (flat 116036) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move116037 : moveTest 116037 = true := by kernel_check_true
private theorem target116037 : target (flat 116037) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move116038 : moveTest 116038 = true := by kernel_check_true
private theorem target116038 : target (flat 116038) = 50488 := of_decide_eq_true (by kernel_check_true)


theorem moves21 (a : ℕ) (lo : 116031 ≤ a) (hi : a < 116039) :
    CheckedAddress a := by
  have choice : a = 116031 ∨ a = 116032 ∨ a = 116033 ∨ a = 116034 ∨ a = 116035 ∨ a = 116036 ∨ a = 116037 ∨ a = 116038 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target116031]
    exact ⟨move116031, price50486⟩
  · unfold CheckedAddress
    rw [target116032]
    exact ⟨move116032, price50488⟩
  · unfold CheckedAddress
    rw [target116033]
    exact ⟨move116033, price50488⟩
  · unfold CheckedAddress
    rw [target116034]
    exact ⟨move116034, price50488⟩
  · unfold CheckedAddress
    rw [target116035]
    exact ⟨move116035, price50486⟩
  · unfold CheckedAddress
    rw [target116036]
    exact ⟨move116036, price50488⟩
  · unfold CheckedAddress
    rw [target116037]
    exact ⟨move116037, price50488⟩
  · unfold CheckedAddress
    rw [target116038]
    exact ⟨move116038, price50488⟩

end Levine.RankThreeLowCharts.Chart1520
