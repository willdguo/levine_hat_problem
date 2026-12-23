import Levine.RankThreeLowCharts.Chart904SharedShards.Input
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart904
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101328 : moveTest 101328 = true := by kernel_check_true
private theorem target101328 : target (flat 101328) = 43640 := of_decide_eq_true (by kernel_check_true)

private theorem move101329 : moveTest 101329 = true := by kernel_check_true
private theorem target101329 : target (flat 101329) = 43632 := of_decide_eq_true (by kernel_check_true)

private theorem move101330 : moveTest 101330 = true := by kernel_check_true
private theorem target101330 : target (flat 101330) = 43662 := of_decide_eq_true (by kernel_check_true)

private theorem move101331 : moveTest 101331 = true := by kernel_check_true
private theorem target101331 : target (flat 101331) = 43649 := of_decide_eq_true (by kernel_check_true)

private theorem move101332 : moveTest 101332 = true := by kernel_check_true
private theorem target101332 : target (flat 101332) = 43648 := of_decide_eq_true (by kernel_check_true)

private theorem move101333 : moveTest 101333 = true := by kernel_check_true
private theorem target101333 : target (flat 101333) = 43631 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 101328 ≤ a) (hi : a < 101334) :
    CheckedAddress a := by
  have choice : a = 101328 ∨ a = 101329 ∨ a = 101330 ∨ a = 101331 ∨ a = 101332 ∨ a = 101333 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target101328]
    exact ⟨move101328, price43640⟩
  · unfold CheckedAddress
    rw [target101329]
    exact ⟨move101329, price43632⟩
  · unfold CheckedAddress
    rw [target101330]
    exact ⟨move101330, price43662⟩
  · unfold CheckedAddress
    rw [target101331]
    exact ⟨move101331, price43649⟩
  · unfold CheckedAddress
    rw [target101332]
    exact ⟨move101332, price43648⟩
  · unfold CheckedAddress
    rw [target101333]
    exact ⟨move101333, price43631⟩

end Levine.RankThreeLowCharts.Chart904
