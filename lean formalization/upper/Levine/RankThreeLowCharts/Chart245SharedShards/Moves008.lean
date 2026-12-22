import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50091 : moveTest 50091 = true := by kernel_check_true
private theorem target50091 : target (flat 50091) = 17120 := of_decide_eq_true (by kernel_check_true)

private theorem move50092 : moveTest 50092 = true := by kernel_check_true
private theorem target50092 : target (flat 50092) = 17119 := of_decide_eq_true (by kernel_check_true)

private theorem move50093 : moveTest 50093 = true := by kernel_check_true
private theorem target50093 : target (flat 50093) = 17122 := of_decide_eq_true (by kernel_check_true)

private theorem move50094 : moveTest 50094 = true := by kernel_check_true
private theorem target50094 : target (flat 50094) = 17125 := of_decide_eq_true (by kernel_check_true)

private theorem move50095 : moveTest 50095 = true := by kernel_check_true
private theorem target50095 : target (flat 50095) = 17110 := of_decide_eq_true (by kernel_check_true)

private theorem move50096 : moveTest 50096 = true := by kernel_check_true
private theorem target50096 : target (flat 50096) = 17130 := of_decide_eq_true (by kernel_check_true)

private theorem move50097 : moveTest 50097 = true := by kernel_check_true
private theorem target50097 : target (flat 50097) = 17123 := of_decide_eq_true (by kernel_check_true)

private theorem move50098 : moveTest 50098 = true := by kernel_check_true
private theorem target50098 : target (flat 50098) = 17129 := of_decide_eq_true (by kernel_check_true)


theorem moves8 (a : ℕ) (lo : 50091 ≤ a) (hi : a < 50099) :
    CheckedAddress a := by
  have choice : a = 50091 ∨ a = 50092 ∨ a = 50093 ∨ a = 50094 ∨ a = 50095 ∨ a = 50096 ∨ a = 50097 ∨ a = 50098 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50091]
    exact ⟨move50091, price17120⟩
  · unfold CheckedAddress
    rw [target50092]
    exact ⟨move50092, price17119⟩
  · unfold CheckedAddress
    rw [target50093]
    exact ⟨move50093, price17122⟩
  · unfold CheckedAddress
    rw [target50094]
    exact ⟨move50094, price17125⟩
  · unfold CheckedAddress
    rw [target50095]
    exact ⟨move50095, price17110⟩
  · unfold CheckedAddress
    rw [target50096]
    exact ⟨move50096, price17130⟩
  · unfold CheckedAddress
    rw [target50097]
    exact ⟨move50097, price17123⟩
  · unfold CheckedAddress
    rw [target50098]
    exact ⟨move50098, price17129⟩

end Levine.RankThreeLowCharts.Chart245
