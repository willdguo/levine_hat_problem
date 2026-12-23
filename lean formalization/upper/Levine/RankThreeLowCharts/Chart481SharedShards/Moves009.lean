import Levine.RankThreeLowCharts.Chart481SharedShards.Input
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices024

namespace Levine.RankThreeLowCharts.Chart481
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move77257 : moveTest 77257 = true := by kernel_check_true
private theorem target77257 : target (flat 77257) = 29426 := of_decide_eq_true (by kernel_check_true)

private theorem move77258 : moveTest 77258 = true := by kernel_check_true
private theorem target77258 : target (flat 77258) = 29444 := of_decide_eq_true (by kernel_check_true)

private theorem move77259 : moveTest 77259 = true := by kernel_check_true
private theorem target77259 : target (flat 77259) = 29471 := of_decide_eq_true (by kernel_check_true)

private theorem move77260 : moveTest 77260 = true := by kernel_check_true
private theorem target77260 : target (flat 77260) = 29439 := of_decide_eq_true (by kernel_check_true)

private theorem move77261 : moveTest 77261 = true := by kernel_check_true
private theorem target77261 : target (flat 77261) = 29441 := of_decide_eq_true (by kernel_check_true)

private theorem move77262 : moveTest 77262 = true := by kernel_check_true
private theorem target77262 : target (flat 77262) = 29440 := of_decide_eq_true (by kernel_check_true)

private theorem move77263 : moveTest 77263 = true := by kernel_check_true
private theorem target77263 : target (flat 77263) = 29442 := of_decide_eq_true (by kernel_check_true)

private theorem move77264 : moveTest 77264 = true := by kernel_check_true
private theorem target77264 : target (flat 77264) = 29459 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 77257 ≤ a) (hi : a < 77265) :
    CheckedAddress a := by
  have choice : a = 77257 ∨ a = 77258 ∨ a = 77259 ∨ a = 77260 ∨ a = 77261 ∨ a = 77262 ∨ a = 77263 ∨ a = 77264 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target77257]
    exact ⟨move77257, price29426⟩
  · unfold CheckedAddress
    rw [target77258]
    exact ⟨move77258, price29444⟩
  · unfold CheckedAddress
    rw [target77259]
    exact ⟨move77259, price29471⟩
  · unfold CheckedAddress
    rw [target77260]
    exact ⟨move77260, price29439⟩
  · unfold CheckedAddress
    rw [target77261]
    exact ⟨move77261, price29441⟩
  · unfold CheckedAddress
    rw [target77262]
    exact ⟨move77262, price29440⟩
  · unfold CheckedAddress
    rw [target77263]
    exact ⟨move77263, price29442⟩
  · unfold CheckedAddress
    rw [target77264]
    exact ⟨move77264, price29459⟩

end Levine.RankThreeLowCharts.Chart481
