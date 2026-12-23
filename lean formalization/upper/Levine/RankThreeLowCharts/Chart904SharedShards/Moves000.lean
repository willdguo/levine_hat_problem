import Levine.RankThreeLowCharts.Chart904SharedShards.Input
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart904
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101288 : moveTest 101288 = true := by kernel_check_true
private theorem target101288 : target (flat 101288) = 43621 := of_decide_eq_true (by kernel_check_true)

private theorem move101289 : moveTest 101289 = true := by kernel_check_true
private theorem target101289 : target (flat 101289) = 43653 := of_decide_eq_true (by kernel_check_true)

private theorem move101290 : moveTest 101290 = true := by kernel_check_true
private theorem target101290 : target (flat 101290) = 43634 := of_decide_eq_true (by kernel_check_true)

private theorem move101291 : moveTest 101291 = true := by kernel_check_true
private theorem target101291 : target (flat 101291) = 43627 := of_decide_eq_true (by kernel_check_true)

private theorem move101292 : moveTest 101292 = true := by kernel_check_true
private theorem target101292 : target (flat 101292) = 43659 := of_decide_eq_true (by kernel_check_true)

private theorem move101293 : moveTest 101293 = true := by kernel_check_true
private theorem target101293 : target (flat 101293) = 43644 := of_decide_eq_true (by kernel_check_true)

private theorem move101294 : moveTest 101294 = true := by kernel_check_true
private theorem target101294 : target (flat 101294) = 43642 := of_decide_eq_true (by kernel_check_true)

private theorem move101295 : moveTest 101295 = true := by kernel_check_true
private theorem target101295 : target (flat 101295) = 43622 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 101288 ≤ a) (hi : a < 101296) :
    CheckedAddress a := by
  have choice : a = 101288 ∨ a = 101289 ∨ a = 101290 ∨ a = 101291 ∨ a = 101292 ∨ a = 101293 ∨ a = 101294 ∨ a = 101295 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target101288]
    exact ⟨move101288, price43621⟩
  · unfold CheckedAddress
    rw [target101289]
    exact ⟨move101289, price43653⟩
  · unfold CheckedAddress
    rw [target101290]
    exact ⟨move101290, price43634⟩
  · unfold CheckedAddress
    rw [target101291]
    exact ⟨move101291, price43627⟩
  · unfold CheckedAddress
    rw [target101292]
    exact ⟨move101292, price43659⟩
  · unfold CheckedAddress
    rw [target101293]
    exact ⟨move101293, price43644⟩
  · unfold CheckedAddress
    rw [target101294]
    exact ⟨move101294, price43642⟩
  · unfold CheckedAddress
    rw [target101295]
    exact ⟨move101295, price43622⟩

end Levine.RankThreeLowCharts.Chart904
