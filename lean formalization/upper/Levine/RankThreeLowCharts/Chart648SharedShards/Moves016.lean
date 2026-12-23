import Levine.RankThreeLowCharts.Chart648SharedShards.Input
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart648
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89256 : moveTest 89256 = true := by kernel_check_true
private theorem target89256 : target (flat 89256) = 36413 := of_decide_eq_true (by kernel_check_true)

private theorem move89257 : moveTest 89257 = true := by kernel_check_true
private theorem target89257 : target (flat 89257) = 36399 := of_decide_eq_true (by kernel_check_true)

private theorem move89258 : moveTest 89258 = true := by kernel_check_true
private theorem target89258 : target (flat 89258) = 36405 := of_decide_eq_true (by kernel_check_true)

private theorem move89259 : moveTest 89259 = true := by kernel_check_true
private theorem target89259 : target (flat 89259) = 36393 := of_decide_eq_true (by kernel_check_true)

private theorem move89260 : moveTest 89260 = true := by kernel_check_true
private theorem target89260 : target (flat 89260) = 36416 := of_decide_eq_true (by kernel_check_true)

private theorem move89261 : moveTest 89261 = true := by kernel_check_true
private theorem target89261 : target (flat 89261) = 36404 := of_decide_eq_true (by kernel_check_true)

private theorem move89262 : moveTest 89262 = true := by kernel_check_true
private theorem target89262 : target (flat 89262) = 36392 := of_decide_eq_true (by kernel_check_true)

private theorem move89263 : moveTest 89263 = true := by kernel_check_true
private theorem target89263 : target (flat 89263) = 36387 := of_decide_eq_true (by kernel_check_true)

theorem moves16 (a : ℕ) (lo : 89256 ≤ a) (hi : a < 89264) :
    CheckedAddress a := by
  have choice : a = 89256 ∨ a = 89257 ∨ a = 89258 ∨ a = 89259 ∨ a = 89260 ∨ a = 89261 ∨ a = 89262 ∨ a = 89263 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89256]
    exact ⟨move89256, price36413⟩
  · unfold CheckedAddress
    rw [target89257]
    exact ⟨move89257, price36399⟩
  · unfold CheckedAddress
    rw [target89258]
    exact ⟨move89258, price36405⟩
  · unfold CheckedAddress
    rw [target89259]
    exact ⟨move89259, price36393⟩
  · unfold CheckedAddress
    rw [target89260]
    exact ⟨move89260, price36416⟩
  · unfold CheckedAddress
    rw [target89261]
    exact ⟨move89261, price36404⟩
  · unfold CheckedAddress
    rw [target89262]
    exact ⟨move89262, price36392⟩
  · unfold CheckedAddress
    rw [target89263]
    exact ⟨move89263, price36387⟩

end Levine.RankThreeLowCharts.Chart648
