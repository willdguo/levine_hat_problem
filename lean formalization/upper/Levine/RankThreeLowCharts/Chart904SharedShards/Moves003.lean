import Levine.RankThreeLowCharts.Chart904SharedShards.Input
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart904
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101312 : moveTest 101312 = true := by kernel_check_true
private theorem target101312 : target (flat 101312) = 43619 := of_decide_eq_true (by kernel_check_true)

private theorem move101313 : moveTest 101313 = true := by kernel_check_true
private theorem target101313 : target (flat 101313) = 43630 := of_decide_eq_true (by kernel_check_true)

private theorem move101314 : moveTest 101314 = true := by kernel_check_true
private theorem target101314 : target (flat 101314) = 43661 := of_decide_eq_true (by kernel_check_true)

private theorem move101315 : moveTest 101315 = true := by kernel_check_true
private theorem target101315 : target (flat 101315) = 43647 := of_decide_eq_true (by kernel_check_true)

private theorem move101316 : moveTest 101316 = true := by kernel_check_true
private theorem target101316 : target (flat 101316) = 43629 := of_decide_eq_true (by kernel_check_true)

private theorem move101317 : moveTest 101317 = true := by kernel_check_true
private theorem target101317 : target (flat 101317) = 43637 := of_decide_eq_true (by kernel_check_true)

private theorem move101318 : moveTest 101318 = true := by kernel_check_true
private theorem target101318 : target (flat 101318) = 43624 := of_decide_eq_true (by kernel_check_true)

private theorem move101319 : moveTest 101319 = true := by kernel_check_true
private theorem target101319 : target (flat 101319) = 43656 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 101312 ≤ a) (hi : a < 101320) :
    CheckedAddress a := by
  have choice : a = 101312 ∨ a = 101313 ∨ a = 101314 ∨ a = 101315 ∨ a = 101316 ∨ a = 101317 ∨ a = 101318 ∨ a = 101319 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target101312]
    exact ⟨move101312, price43619⟩
  · unfold CheckedAddress
    rw [target101313]
    exact ⟨move101313, price43630⟩
  · unfold CheckedAddress
    rw [target101314]
    exact ⟨move101314, price43661⟩
  · unfold CheckedAddress
    rw [target101315]
    exact ⟨move101315, price43647⟩
  · unfold CheckedAddress
    rw [target101316]
    exact ⟨move101316, price43629⟩
  · unfold CheckedAddress
    rw [target101317]
    exact ⟨move101317, price43637⟩
  · unfold CheckedAddress
    rw [target101318]
    exact ⟨move101318, price43624⟩
  · unfold CheckedAddress
    rw [target101319]
    exact ⟨move101319, price43656⟩

end Levine.RankThreeLowCharts.Chart904
