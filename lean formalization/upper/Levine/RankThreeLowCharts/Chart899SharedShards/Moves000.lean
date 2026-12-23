import Levine.RankThreeLowCharts.Chart899SharedShards.Input
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart899
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101215 : moveTest 101215 = true := by kernel_check_true
private theorem target101215 : target (flat 101215) = 43603 := of_decide_eq_true (by kernel_check_true)

private theorem move101216 : moveTest 101216 = true := by kernel_check_true
private theorem target101216 : target (flat 101216) = 43603 := of_decide_eq_true (by kernel_check_true)

private theorem move101217 : moveTest 101217 = true := by kernel_check_true
private theorem target101217 : target (flat 101217) = 43604 := of_decide_eq_true (by kernel_check_true)

private theorem move101218 : moveTest 101218 = true := by kernel_check_true
private theorem target101218 : target (flat 101218) = 43604 := of_decide_eq_true (by kernel_check_true)

private theorem move101219 : moveTest 101219 = true := by kernel_check_true
private theorem target101219 : target (flat 101219) = 43606 := of_decide_eq_true (by kernel_check_true)

private theorem move101220 : moveTest 101220 = true := by kernel_check_true
private theorem target101220 : target (flat 101220) = 43606 := of_decide_eq_true (by kernel_check_true)

private theorem move101221 : moveTest 101221 = true := by kernel_check_true
private theorem target101221 : target (flat 101221) = 43581 := of_decide_eq_true (by kernel_check_true)

private theorem move101222 : moveTest 101222 = true := by kernel_check_true
private theorem target101222 : target (flat 101222) = 43581 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 101215 ≤ a) (hi : a < 101223) :
    CheckedAddress a := by
  have choice : a = 101215 ∨ a = 101216 ∨ a = 101217 ∨ a = 101218 ∨ a = 101219 ∨ a = 101220 ∨ a = 101221 ∨ a = 101222 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target101215]
    exact ⟨move101215, price43603⟩
  · unfold CheckedAddress
    rw [target101216]
    exact ⟨move101216, price43603⟩
  · unfold CheckedAddress
    rw [target101217]
    exact ⟨move101217, price43604⟩
  · unfold CheckedAddress
    rw [target101218]
    exact ⟨move101218, price43604⟩
  · unfold CheckedAddress
    rw [target101219]
    exact ⟨move101219, price43606⟩
  · unfold CheckedAddress
    rw [target101220]
    exact ⟨move101220, price43606⟩
  · unfold CheckedAddress
    rw [target101221]
    exact ⟨move101221, price43581⟩
  · unfold CheckedAddress
    rw [target101222]
    exact ⟨move101222, price43581⟩

end Levine.RankThreeLowCharts.Chart899
