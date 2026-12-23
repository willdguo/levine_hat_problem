import Levine.RankThreeLowCharts.Chart613SharedShards.Input
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart613
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move86402 : moveTest 86402 = true := by kernel_check_true
private theorem target86402 : target (flat 86402) = 35056 := of_decide_eq_true (by kernel_check_true)

private theorem move86403 : moveTest 86403 = true := by kernel_check_true
private theorem target86403 : target (flat 86403) = 35069 := of_decide_eq_true (by kernel_check_true)

private theorem move86404 : moveTest 86404 = true := by kernel_check_true
private theorem target86404 : target (flat 86404) = 35065 := of_decide_eq_true (by kernel_check_true)

private theorem move86405 : moveTest 86405 = true := by kernel_check_true
private theorem target86405 : target (flat 86405) = 35050 := of_decide_eq_true (by kernel_check_true)

private theorem move86406 : moveTest 86406 = true := by kernel_check_true
private theorem target86406 : target (flat 86406) = 35061 := of_decide_eq_true (by kernel_check_true)

private theorem move86407 : moveTest 86407 = true := by kernel_check_true
private theorem target86407 : target (flat 86407) = 35062 := of_decide_eq_true (by kernel_check_true)

private theorem move86408 : moveTest 86408 = true := by kernel_check_true
private theorem target86408 : target (flat 86408) = 35064 := of_decide_eq_true (by kernel_check_true)

private theorem move86409 : moveTest 86409 = true := by kernel_check_true
private theorem target86409 : target (flat 86409) = 35068 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 86402 ≤ a) (hi : a < 86410) :
    CheckedAddress a := by
  have choice : a = 86402 ∨ a = 86403 ∨ a = 86404 ∨ a = 86405 ∨ a = 86406 ∨ a = 86407 ∨ a = 86408 ∨ a = 86409 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target86402]
    exact ⟨move86402, price35056⟩
  · unfold CheckedAddress
    rw [target86403]
    exact ⟨move86403, price35069⟩
  · unfold CheckedAddress
    rw [target86404]
    exact ⟨move86404, price35065⟩
  · unfold CheckedAddress
    rw [target86405]
    exact ⟨move86405, price35050⟩
  · unfold CheckedAddress
    rw [target86406]
    exact ⟨move86406, price35061⟩
  · unfold CheckedAddress
    rw [target86407]
    exact ⟨move86407, price35062⟩
  · unfold CheckedAddress
    rw [target86408]
    exact ⟨move86408, price35064⟩
  · unfold CheckedAddress
    rw [target86409]
    exact ⟨move86409, price35068⟩

end Levine.RankThreeLowCharts.Chart613
