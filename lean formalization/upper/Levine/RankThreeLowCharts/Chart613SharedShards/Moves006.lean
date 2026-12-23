import Levine.RankThreeLowCharts.Chart613SharedShards.Input
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart613
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move86434 : moveTest 86434 = true := by kernel_check_true
private theorem target86434 : target (flat 86434) = 35053 := of_decide_eq_true (by kernel_check_true)

private theorem move86435 : moveTest 86435 = true := by kernel_check_true
private theorem target86435 : target (flat 86435) = 35040 := of_decide_eq_true (by kernel_check_true)

private theorem move86436 : moveTest 86436 = true := by kernel_check_true
private theorem target86436 : target (flat 86436) = 35051 := of_decide_eq_true (by kernel_check_true)

private theorem move86437 : moveTest 86437 = true := by kernel_check_true
private theorem target86437 : target (flat 86437) = 35066 := of_decide_eq_true (by kernel_check_true)

private theorem move86438 : moveTest 86438 = true := by kernel_check_true
private theorem target86438 : target (flat 86438) = 35052 := of_decide_eq_true (by kernel_check_true)

private theorem move86439 : moveTest 86439 = true := by kernel_check_true
private theorem target86439 : target (flat 86439) = 35043 := of_decide_eq_true (by kernel_check_true)

private theorem move86440 : moveTest 86440 = true := by kernel_check_true
private theorem target86440 : target (flat 86440) = 35070 := of_decide_eq_true (by kernel_check_true)

private theorem move86441 : moveTest 86441 = true := by kernel_check_true
private theorem target86441 : target (flat 86441) = 35073 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 86434 ≤ a) (hi : a < 86442) :
    CheckedAddress a := by
  have choice : a = 86434 ∨ a = 86435 ∨ a = 86436 ∨ a = 86437 ∨ a = 86438 ∨ a = 86439 ∨ a = 86440 ∨ a = 86441 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target86434]
    exact ⟨move86434, price35053⟩
  · unfold CheckedAddress
    rw [target86435]
    exact ⟨move86435, price35040⟩
  · unfold CheckedAddress
    rw [target86436]
    exact ⟨move86436, price35051⟩
  · unfold CheckedAddress
    rw [target86437]
    exact ⟨move86437, price35066⟩
  · unfold CheckedAddress
    rw [target86438]
    exact ⟨move86438, price35052⟩
  · unfold CheckedAddress
    rw [target86439]
    exact ⟨move86439, price35043⟩
  · unfold CheckedAddress
    rw [target86440]
    exact ⟨move86440, price35070⟩
  · unfold CheckedAddress
    rw [target86441]
    exact ⟨move86441, price35073⟩

end Levine.RankThreeLowCharts.Chart613
