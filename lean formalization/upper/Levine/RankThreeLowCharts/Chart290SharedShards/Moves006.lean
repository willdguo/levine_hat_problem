import Levine.RankThreeLowCharts.Chart290SharedShards.Input
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart290
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move58257 : moveTest 58257 = true := by kernel_check_true
private theorem target58257 : target (flat 58257) = 19146 := of_decide_eq_true (by kernel_check_true)

private theorem move58258 : moveTest 58258 = true := by kernel_check_true
private theorem target58258 : target (flat 58258) = 19154 := of_decide_eq_true (by kernel_check_true)

private theorem move58259 : moveTest 58259 = true := by kernel_check_true
private theorem target58259 : target (flat 58259) = 19154 := of_decide_eq_true (by kernel_check_true)

private theorem move58260 : moveTest 58260 = true := by kernel_check_true
private theorem target58260 : target (flat 58260) = 19149 := of_decide_eq_true (by kernel_check_true)

private theorem move58261 : moveTest 58261 = true := by kernel_check_true
private theorem target58261 : target (flat 58261) = 19150 := of_decide_eq_true (by kernel_check_true)

private theorem move58262 : moveTest 58262 = true := by kernel_check_true
private theorem target58262 : target (flat 58262) = 19150 := of_decide_eq_true (by kernel_check_true)

private theorem move58263 : moveTest 58263 = true := by kernel_check_true
private theorem target58263 : target (flat 58263) = 19157 := of_decide_eq_true (by kernel_check_true)

private theorem move58264 : moveTest 58264 = true := by kernel_check_true
private theorem target58264 : target (flat 58264) = 19155 := of_decide_eq_true (by kernel_check_true)


theorem moves6 (a : ℕ) (lo : 58257 ≤ a) (hi : a < 58265) :
    CheckedAddress a := by
  have choice : a = 58257 ∨ a = 58258 ∨ a = 58259 ∨ a = 58260 ∨ a = 58261 ∨ a = 58262 ∨ a = 58263 ∨ a = 58264 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target58257]
    exact ⟨move58257, price19146⟩
  · unfold CheckedAddress
    rw [target58258]
    exact ⟨move58258, price19154⟩
  · unfold CheckedAddress
    rw [target58259]
    exact ⟨move58259, price19154⟩
  · unfold CheckedAddress
    rw [target58260]
    exact ⟨move58260, price19149⟩
  · unfold CheckedAddress
    rw [target58261]
    exact ⟨move58261, price19150⟩
  · unfold CheckedAddress
    rw [target58262]
    exact ⟨move58262, price19150⟩
  · unfold CheckedAddress
    rw [target58263]
    exact ⟨move58263, price19157⟩
  · unfold CheckedAddress
    rw [target58264]
    exact ⟨move58264, price19155⟩

end Levine.RankThreeLowCharts.Chart290
