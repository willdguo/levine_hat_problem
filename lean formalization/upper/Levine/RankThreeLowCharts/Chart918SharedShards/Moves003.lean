import Levine.RankThreeLowCharts.Chart918SharedShards.Input
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart918
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101482 : moveTest 101482 = true := by kernel_check_true
private theorem target101482 : target (flat 101482) = 43787 := of_decide_eq_true (by kernel_check_true)

private theorem move101483 : moveTest 101483 = true := by kernel_check_true
private theorem target101483 : target (flat 101483) = 43790 := of_decide_eq_true (by kernel_check_true)

private theorem move101484 : moveTest 101484 = true := by kernel_check_true
private theorem target101484 : target (flat 101484) = 43829 := of_decide_eq_true (by kernel_check_true)

private theorem move101485 : moveTest 101485 = true := by kernel_check_true
private theorem target101485 : target (flat 101485) = 43830 := of_decide_eq_true (by kernel_check_true)

private theorem move101486 : moveTest 101486 = true := by kernel_check_true
private theorem target101486 : target (flat 101486) = 43819 := of_decide_eq_true (by kernel_check_true)

private theorem move101487 : moveTest 101487 = true := by kernel_check_true
private theorem target101487 : target (flat 101487) = 43788 := of_decide_eq_true (by kernel_check_true)

private theorem move101488 : moveTest 101488 = true := by kernel_check_true
private theorem target101488 : target (flat 101488) = 43791 := of_decide_eq_true (by kernel_check_true)

private theorem move101489 : moveTest 101489 = true := by kernel_check_true
private theorem target101489 : target (flat 101489) = 43831 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 101482 ≤ a) (hi : a < 101490) :
    CheckedAddress a := by
  have choice : a = 101482 ∨ a = 101483 ∨ a = 101484 ∨ a = 101485 ∨ a = 101486 ∨ a = 101487 ∨ a = 101488 ∨ a = 101489 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target101482]
    exact ⟨move101482, price43787⟩
  · unfold CheckedAddress
    rw [target101483]
    exact ⟨move101483, price43790⟩
  · unfold CheckedAddress
    rw [target101484]
    exact ⟨move101484, price43829⟩
  · unfold CheckedAddress
    rw [target101485]
    exact ⟨move101485, price43830⟩
  · unfold CheckedAddress
    rw [target101486]
    exact ⟨move101486, price43819⟩
  · unfold CheckedAddress
    rw [target101487]
    exact ⟨move101487, price43788⟩
  · unfold CheckedAddress
    rw [target101488]
    exact ⟨move101488, price43791⟩
  · unfold CheckedAddress
    rw [target101489]
    exact ⟨move101489, price43831⟩

end Levine.RankThreeLowCharts.Chart918
