import Levine.RankThreeLowCharts.Chart648SharedShards.Input
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart648
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89136 : moveTest 89136 = true := by kernel_check_true
private theorem target89136 : target (flat 89136) = 36387 := of_decide_eq_true (by kernel_check_true)

private theorem move89137 : moveTest 89137 = true := by kernel_check_true
private theorem target89137 : target (flat 89137) = 36413 := of_decide_eq_true (by kernel_check_true)

private theorem move89138 : moveTest 89138 = true := by kernel_check_true
private theorem target89138 : target (flat 89138) = 36405 := of_decide_eq_true (by kernel_check_true)

private theorem move89139 : moveTest 89139 = true := by kernel_check_true
private theorem target89139 : target (flat 89139) = 36393 := of_decide_eq_true (by kernel_check_true)

private theorem move89140 : moveTest 89140 = true := by kernel_check_true
private theorem target89140 : target (flat 89140) = 36416 := of_decide_eq_true (by kernel_check_true)

private theorem move89141 : moveTest 89141 = true := by kernel_check_true
private theorem target89141 : target (flat 89141) = 36387 := of_decide_eq_true (by kernel_check_true)

private theorem move89142 : moveTest 89142 = true := by kernel_check_true
private theorem target89142 : target (flat 89142) = 36405 := of_decide_eq_true (by kernel_check_true)

private theorem move89143 : moveTest 89143 = true := by kernel_check_true
private theorem target89143 : target (flat 89143) = 36413 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 89136 ≤ a) (hi : a < 89144) :
    CheckedAddress a := by
  have choice : a = 89136 ∨ a = 89137 ∨ a = 89138 ∨ a = 89139 ∨ a = 89140 ∨ a = 89141 ∨ a = 89142 ∨ a = 89143 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89136]
    exact ⟨move89136, price36387⟩
  · unfold CheckedAddress
    rw [target89137]
    exact ⟨move89137, price36413⟩
  · unfold CheckedAddress
    rw [target89138]
    exact ⟨move89138, price36405⟩
  · unfold CheckedAddress
    rw [target89139]
    exact ⟨move89139, price36393⟩
  · unfold CheckedAddress
    rw [target89140]
    exact ⟨move89140, price36416⟩
  · unfold CheckedAddress
    rw [target89141]
    exact ⟨move89141, price36387⟩
  · unfold CheckedAddress
    rw [target89142]
    exact ⟨move89142, price36405⟩
  · unfold CheckedAddress
    rw [target89143]
    exact ⟨move89143, price36413⟩

end Levine.RankThreeLowCharts.Chart648
