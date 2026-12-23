import Levine.RankThreeLowCharts.Chart634SharedShards.Input
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart634
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88631 : moveTest 88631 = true := by kernel_check_true
private theorem target88631 : target (flat 88631) = 36114 := of_decide_eq_true (by kernel_check_true)

private theorem move88632 : moveTest 88632 = true := by kernel_check_true
private theorem target88632 : target (flat 88632) = 36084 := of_decide_eq_true (by kernel_check_true)

private theorem move88633 : moveTest 88633 = true := by kernel_check_true
private theorem target88633 : target (flat 88633) = 36112 := of_decide_eq_true (by kernel_check_true)

private theorem move88634 : moveTest 88634 = true := by kernel_check_true
private theorem target88634 : target (flat 88634) = 36081 := of_decide_eq_true (by kernel_check_true)

private theorem move88635 : moveTest 88635 = true := by kernel_check_true
private theorem target88635 : target (flat 88635) = 36116 := of_decide_eq_true (by kernel_check_true)

private theorem move88636 : moveTest 88636 = true := by kernel_check_true
private theorem target88636 : target (flat 88636) = 36113 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 88631 ≤ a) (hi : a < 88637) :
    CheckedAddress a := by
  have choice : a = 88631 ∨ a = 88632 ∨ a = 88633 ∨ a = 88634 ∨ a = 88635 ∨ a = 88636 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88631]
    exact ⟨move88631, price36114⟩
  · unfold CheckedAddress
    rw [target88632]
    exact ⟨move88632, price36084⟩
  · unfold CheckedAddress
    rw [target88633]
    exact ⟨move88633, price36112⟩
  · unfold CheckedAddress
    rw [target88634]
    exact ⟨move88634, price36081⟩
  · unfold CheckedAddress
    rw [target88635]
    exact ⟨move88635, price36116⟩
  · unfold CheckedAddress
    rw [target88636]
    exact ⟨move88636, price36113⟩

end Levine.RankThreeLowCharts.Chart634
