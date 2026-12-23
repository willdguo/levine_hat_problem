import Levine.RankThreeLowCharts.Chart613SharedShards.Input
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart613
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move86410 : moveTest 86410 = true := by kernel_check_true
private theorem target86410 : target (flat 86410) = 35049 := of_decide_eq_true (by kernel_check_true)

private theorem move86411 : moveTest 86411 = true := by kernel_check_true
private theorem target86411 : target (flat 86411) = 35060 := of_decide_eq_true (by kernel_check_true)

private theorem move86412 : moveTest 86412 = true := by kernel_check_true
private theorem target86412 : target (flat 86412) = 35043 := of_decide_eq_true (by kernel_check_true)

private theorem move86413 : moveTest 86413 = true := by kernel_check_true
private theorem target86413 : target (flat 86413) = 35073 := of_decide_eq_true (by kernel_check_true)

private theorem move86414 : moveTest 86414 = true := by kernel_check_true
private theorem target86414 : target (flat 86414) = 35040 := of_decide_eq_true (by kernel_check_true)

private theorem move86415 : moveTest 86415 = true := by kernel_check_true
private theorem target86415 : target (flat 86415) = 35053 := of_decide_eq_true (by kernel_check_true)

private theorem move86416 : moveTest 86416 = true := by kernel_check_true
private theorem target86416 : target (flat 86416) = 35052 := of_decide_eq_true (by kernel_check_true)

private theorem move86417 : moveTest 86417 = true := by kernel_check_true
private theorem target86417 : target (flat 86417) = 35066 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 86410 ≤ a) (hi : a < 86418) :
    CheckedAddress a := by
  have choice : a = 86410 ∨ a = 86411 ∨ a = 86412 ∨ a = 86413 ∨ a = 86414 ∨ a = 86415 ∨ a = 86416 ∨ a = 86417 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target86410]
    exact ⟨move86410, price35049⟩
  · unfold CheckedAddress
    rw [target86411]
    exact ⟨move86411, price35060⟩
  · unfold CheckedAddress
    rw [target86412]
    exact ⟨move86412, price35043⟩
  · unfold CheckedAddress
    rw [target86413]
    exact ⟨move86413, price35073⟩
  · unfold CheckedAddress
    rw [target86414]
    exact ⟨move86414, price35040⟩
  · unfold CheckedAddress
    rw [target86415]
    exact ⟨move86415, price35053⟩
  · unfold CheckedAddress
    rw [target86416]
    exact ⟨move86416, price35052⟩
  · unfold CheckedAddress
    rw [target86417]
    exact ⟨move86417, price35066⟩

end Levine.RankThreeLowCharts.Chart613
