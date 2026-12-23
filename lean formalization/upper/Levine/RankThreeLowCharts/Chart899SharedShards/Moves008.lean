import Levine.RankThreeLowCharts.Chart899SharedShards.Input
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart899
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101279 : moveTest 101279 = true := by kernel_check_true
private theorem target101279 : target (flat 101279) = 43591 := of_decide_eq_true (by kernel_check_true)

private theorem move101280 : moveTest 101280 = true := by kernel_check_true
private theorem target101280 : target (flat 101280) = 43596 := of_decide_eq_true (by kernel_check_true)

private theorem move101281 : moveTest 101281 = true := by kernel_check_true
private theorem target101281 : target (flat 101281) = 43596 := of_decide_eq_true (by kernel_check_true)

private theorem move101282 : moveTest 101282 = true := by kernel_check_true
private theorem target101282 : target (flat 101282) = 43599 := of_decide_eq_true (by kernel_check_true)

private theorem move101283 : moveTest 101283 = true := by kernel_check_true
private theorem target101283 : target (flat 101283) = 43599 := of_decide_eq_true (by kernel_check_true)

private theorem move101284 : moveTest 101284 = true := by kernel_check_true
private theorem target101284 : target (flat 101284) = 43600 := of_decide_eq_true (by kernel_check_true)

private theorem move101285 : moveTest 101285 = true := by kernel_check_true
private theorem target101285 : target (flat 101285) = 43600 := of_decide_eq_true (by kernel_check_true)

private theorem move101286 : moveTest 101286 = true := by kernel_check_true
private theorem target101286 : target (flat 101286) = 43601 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 101279 ≤ a) (hi : a < 101287) :
    CheckedAddress a := by
  have choice : a = 101279 ∨ a = 101280 ∨ a = 101281 ∨ a = 101282 ∨ a = 101283 ∨ a = 101284 ∨ a = 101285 ∨ a = 101286 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target101279]
    exact ⟨move101279, price43591⟩
  · unfold CheckedAddress
    rw [target101280]
    exact ⟨move101280, price43596⟩
  · unfold CheckedAddress
    rw [target101281]
    exact ⟨move101281, price43596⟩
  · unfold CheckedAddress
    rw [target101282]
    exact ⟨move101282, price43599⟩
  · unfold CheckedAddress
    rw [target101283]
    exact ⟨move101283, price43599⟩
  · unfold CheckedAddress
    rw [target101284]
    exact ⟨move101284, price43600⟩
  · unfold CheckedAddress
    rw [target101285]
    exact ⟨move101285, price43600⟩
  · unfold CheckedAddress
    rw [target101286]
    exact ⟨move101286, price43601⟩

end Levine.RankThreeLowCharts.Chart899
