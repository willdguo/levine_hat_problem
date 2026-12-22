import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50179 : moveTest 50179 = true := by kernel_check_true
private theorem target50179 : target (flat 50179) = 17118 := of_decide_eq_true (by kernel_check_true)

private theorem move50180 : moveTest 50180 = true := by kernel_check_true
private theorem target50180 : target (flat 50180) = 17117 := of_decide_eq_true (by kernel_check_true)

private theorem move50181 : moveTest 50181 = true := by kernel_check_true
private theorem target50181 : target (flat 50181) = 17118 := of_decide_eq_true (by kernel_check_true)

private theorem move50182 : moveTest 50182 = true := by kernel_check_true
private theorem target50182 : target (flat 50182) = 17117 := of_decide_eq_true (by kernel_check_true)

private theorem move50183 : moveTest 50183 = true := by kernel_check_true
private theorem target50183 : target (flat 50183) = 17104 := of_decide_eq_true (by kernel_check_true)

private theorem move50184 : moveTest 50184 = true := by kernel_check_true
private theorem target50184 : target (flat 50184) = 17110 := of_decide_eq_true (by kernel_check_true)

private theorem move50185 : moveTest 50185 = true := by kernel_check_true
private theorem target50185 : target (flat 50185) = 17109 := of_decide_eq_true (by kernel_check_true)

private theorem move50186 : moveTest 50186 = true := by kernel_check_true
private theorem target50186 : target (flat 50186) = 17110 := of_decide_eq_true (by kernel_check_true)


theorem moves19 (a : ℕ) (lo : 50179 ≤ a) (hi : a < 50187) :
    CheckedAddress a := by
  have choice : a = 50179 ∨ a = 50180 ∨ a = 50181 ∨ a = 50182 ∨ a = 50183 ∨ a = 50184 ∨ a = 50185 ∨ a = 50186 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50179]
    exact ⟨move50179, price17118⟩
  · unfold CheckedAddress
    rw [target50180]
    exact ⟨move50180, price17117⟩
  · unfold CheckedAddress
    rw [target50181]
    exact ⟨move50181, price17118⟩
  · unfold CheckedAddress
    rw [target50182]
    exact ⟨move50182, price17117⟩
  · unfold CheckedAddress
    rw [target50183]
    exact ⟨move50183, price17104⟩
  · unfold CheckedAddress
    rw [target50184]
    exact ⟨move50184, price17110⟩
  · unfold CheckedAddress
    rw [target50185]
    exact ⟨move50185, price17109⟩
  · unfold CheckedAddress
    rw [target50186]
    exact ⟨move50186, price17110⟩

end Levine.RankThreeLowCharts.Chart245
