import Levine.RankThreeLowCharts.Chart1027SharedShards.Input
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart1027
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move104786 : moveTest 104786 = true := by kernel_check_true
private theorem target104786 : target (flat 104786) = 45142 := of_decide_eq_true (by kernel_check_true)

private theorem move104787 : moveTest 104787 = true := by kernel_check_true
private theorem target104787 : target (flat 104787) = 45146 := of_decide_eq_true (by kernel_check_true)

private theorem move104788 : moveTest 104788 = true := by kernel_check_true
private theorem target104788 : target (flat 104788) = 45132 := of_decide_eq_true (by kernel_check_true)

private theorem move104789 : moveTest 104789 = true := by kernel_check_true
private theorem target104789 : target (flat 104789) = 45160 := of_decide_eq_true (by kernel_check_true)

private theorem move104790 : moveTest 104790 = true := by kernel_check_true
private theorem target104790 : target (flat 104790) = 45157 := of_decide_eq_true (by kernel_check_true)

private theorem move104791 : moveTest 104791 = true := by kernel_check_true
private theorem target104791 : target (flat 104791) = 45125 := of_decide_eq_true (by kernel_check_true)

private theorem move104792 : moveTest 104792 = true := by kernel_check_true
private theorem target104792 : target (flat 104792) = 45119 := of_decide_eq_true (by kernel_check_true)

private theorem move104793 : moveTest 104793 = true := by kernel_check_true
private theorem target104793 : target (flat 104793) = 45151 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 104786 ≤ a) (hi : a < 104794) :
    CheckedAddress a := by
  have choice : a = 104786 ∨ a = 104787 ∨ a = 104788 ∨ a = 104789 ∨ a = 104790 ∨ a = 104791 ∨ a = 104792 ∨ a = 104793 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target104786]
    exact ⟨move104786, price45142⟩
  · unfold CheckedAddress
    rw [target104787]
    exact ⟨move104787, price45146⟩
  · unfold CheckedAddress
    rw [target104788]
    exact ⟨move104788, price45132⟩
  · unfold CheckedAddress
    rw [target104789]
    exact ⟨move104789, price45160⟩
  · unfold CheckedAddress
    rw [target104790]
    exact ⟨move104790, price45157⟩
  · unfold CheckedAddress
    rw [target104791]
    exact ⟨move104791, price45125⟩
  · unfold CheckedAddress
    rw [target104792]
    exact ⟨move104792, price45119⟩
  · unfold CheckedAddress
    rw [target104793]
    exact ⟨move104793, price45151⟩

end Levine.RankThreeLowCharts.Chart1027
