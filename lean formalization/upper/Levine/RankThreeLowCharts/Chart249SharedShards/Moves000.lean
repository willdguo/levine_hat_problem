import Levine.RankThreeLowCharts.Chart249SharedShards.Input
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices004

namespace Levine.RankThreeLowCharts.Chart249
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50243 : moveTest 50243 = true := by kernel_check_true
private theorem target50243 : target (flat 50243) = 17134 := of_decide_eq_true (by kernel_check_true)

private theorem move50244 : moveTest 50244 = true := by kernel_check_true
private theorem target50244 : target (flat 50244) = 17139 := of_decide_eq_true (by kernel_check_true)

private theorem move50245 : moveTest 50245 = true := by kernel_check_true
private theorem target50245 : target (flat 50245) = 17139 := of_decide_eq_true (by kernel_check_true)

private theorem move50246 : moveTest 50246 = true := by kernel_check_true
private theorem target50246 : target (flat 50246) = 17134 := of_decide_eq_true (by kernel_check_true)

private theorem move50247 : moveTest 50247 = true := by kernel_check_true
private theorem target50247 : target (flat 50247) = 17139 := of_decide_eq_true (by kernel_check_true)

private theorem move50248 : moveTest 50248 = true := by kernel_check_true
private theorem target50248 : target (flat 50248) = 17139 := of_decide_eq_true (by kernel_check_true)

private theorem move50249 : moveTest 50249 = true := by kernel_check_true
private theorem target50249 : target (flat 50249) = 17132 := of_decide_eq_true (by kernel_check_true)

private theorem move50250 : moveTest 50250 = true := by kernel_check_true
private theorem target50250 : target (flat 50250) = 17137 := of_decide_eq_true (by kernel_check_true)


theorem moves0 (a : ℕ) (lo : 50243 ≤ a) (hi : a < 50251) :
    CheckedAddress a := by
  have choice : a = 50243 ∨ a = 50244 ∨ a = 50245 ∨ a = 50246 ∨ a = 50247 ∨ a = 50248 ∨ a = 50249 ∨ a = 50250 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50243]
    exact ⟨move50243, price17134⟩
  · unfold CheckedAddress
    rw [target50244]
    exact ⟨move50244, price17139⟩
  · unfold CheckedAddress
    rw [target50245]
    exact ⟨move50245, price17139⟩
  · unfold CheckedAddress
    rw [target50246]
    exact ⟨move50246, price17134⟩
  · unfold CheckedAddress
    rw [target50247]
    exact ⟨move50247, price17139⟩
  · unfold CheckedAddress
    rw [target50248]
    exact ⟨move50248, price17139⟩
  · unfold CheckedAddress
    rw [target50249]
    exact ⟨move50249, price17132⟩
  · unfold CheckedAddress
    rw [target50250]
    exact ⟨move50250, price17137⟩

end Levine.RankThreeLowCharts.Chart249
