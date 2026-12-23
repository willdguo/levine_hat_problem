import Levine.RankThreeLowCharts.Chart521SharedShards.Input
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices024

namespace Levine.RankThreeLowCharts.Chart521
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move82400 : moveTest 82400 = true := by kernel_check_true
private theorem target82400 : target (flat 82400) = 31612 := of_decide_eq_true (by kernel_check_true)

private theorem move82401 : moveTest 82401 = true := by kernel_check_true
private theorem target82401 : target (flat 82401) = 31591 := of_decide_eq_true (by kernel_check_true)

private theorem move82402 : moveTest 82402 = true := by kernel_check_true
private theorem target82402 : target (flat 82402) = 31629 := of_decide_eq_true (by kernel_check_true)

private theorem move82403 : moveTest 82403 = true := by kernel_check_true
private theorem target82403 : target (flat 82403) = 31637 := of_decide_eq_true (by kernel_check_true)

private theorem move82404 : moveTest 82404 = true := by kernel_check_true
private theorem target82404 : target (flat 82404) = 31626 := of_decide_eq_true (by kernel_check_true)

private theorem move82405 : moveTest 82405 = true := by kernel_check_true
private theorem target82405 : target (flat 82405) = 31606 := of_decide_eq_true (by kernel_check_true)

private theorem move82406 : moveTest 82406 = true := by kernel_check_true
private theorem target82406 : target (flat 82406) = 31633 := of_decide_eq_true (by kernel_check_true)

private theorem move82407 : moveTest 82407 = true := by kernel_check_true
private theorem target82407 : target (flat 82407) = 31609 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 82400 ≤ a) (hi : a < 82408) :
    CheckedAddress a := by
  have choice : a = 82400 ∨ a = 82401 ∨ a = 82402 ∨ a = 82403 ∨ a = 82404 ∨ a = 82405 ∨ a = 82406 ∨ a = 82407 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target82400]
    exact ⟨move82400, price31612⟩
  · unfold CheckedAddress
    rw [target82401]
    exact ⟨move82401, price31591⟩
  · unfold CheckedAddress
    rw [target82402]
    exact ⟨move82402, price31629⟩
  · unfold CheckedAddress
    rw [target82403]
    exact ⟨move82403, price31637⟩
  · unfold CheckedAddress
    rw [target82404]
    exact ⟨move82404, price31626⟩
  · unfold CheckedAddress
    rw [target82405]
    exact ⟨move82405, price31606⟩
  · unfold CheckedAddress
    rw [target82406]
    exact ⟨move82406, price31633⟩
  · unfold CheckedAddress
    rw [target82407]
    exact ⟨move82407, price31609⟩

end Levine.RankThreeLowCharts.Chart521
