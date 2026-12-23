import Levine.RankThreeLowCharts.Chart648SharedShards.Input
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart648
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89176 : moveTest 89176 = true := by kernel_check_true
private theorem target89176 : target (flat 89176) = 36389 := of_decide_eq_true (by kernel_check_true)

private theorem move89177 : moveTest 89177 = true := by kernel_check_true
private theorem target89177 : target (flat 89177) = 36398 := of_decide_eq_true (by kernel_check_true)

private theorem move89178 : moveTest 89178 = true := by kernel_check_true
private theorem target89178 : target (flat 89178) = 36415 := of_decide_eq_true (by kernel_check_true)

private theorem move89179 : moveTest 89179 = true := by kernel_check_true
private theorem target89179 : target (flat 89179) = 36402 := of_decide_eq_true (by kernel_check_true)

private theorem move89180 : moveTest 89180 = true := by kernel_check_true
private theorem target89180 : target (flat 89180) = 36390 := of_decide_eq_true (by kernel_check_true)

private theorem move89181 : moveTest 89181 = true := by kernel_check_true
private theorem target89181 : target (flat 89181) = 36403 := of_decide_eq_true (by kernel_check_true)

private theorem move89182 : moveTest 89182 = true := by kernel_check_true
private theorem target89182 : target (flat 89182) = 36391 := of_decide_eq_true (by kernel_check_true)

private theorem move89183 : moveTest 89183 = true := by kernel_check_true
private theorem target89183 : target (flat 89183) = 36382 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 89176 ≤ a) (hi : a < 89184) :
    CheckedAddress a := by
  have choice : a = 89176 ∨ a = 89177 ∨ a = 89178 ∨ a = 89179 ∨ a = 89180 ∨ a = 89181 ∨ a = 89182 ∨ a = 89183 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89176]
    exact ⟨move89176, price36389⟩
  · unfold CheckedAddress
    rw [target89177]
    exact ⟨move89177, price36398⟩
  · unfold CheckedAddress
    rw [target89178]
    exact ⟨move89178, price36415⟩
  · unfold CheckedAddress
    rw [target89179]
    exact ⟨move89179, price36402⟩
  · unfold CheckedAddress
    rw [target89180]
    exact ⟨move89180, price36390⟩
  · unfold CheckedAddress
    rw [target89181]
    exact ⟨move89181, price36403⟩
  · unfold CheckedAddress
    rw [target89182]
    exact ⟨move89182, price36391⟩
  · unfold CheckedAddress
    rw [target89183]
    exact ⟨move89183, price36382⟩

end Levine.RankThreeLowCharts.Chart648
