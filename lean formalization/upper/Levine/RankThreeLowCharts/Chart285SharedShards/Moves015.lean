import Levine.RankThreeLowCharts.Chart285SharedShards.Input
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart285
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57447 : moveTest 57447 = true := by kernel_check_true
private theorem target57447 : target (flat 57447) = 19028 := of_decide_eq_true (by kernel_check_true)

private theorem move57448 : moveTest 57448 = true := by kernel_check_true
private theorem target57448 : target (flat 57448) = 19020 := of_decide_eq_true (by kernel_check_true)

private theorem move57449 : moveTest 57449 = true := by kernel_check_true
private theorem target57449 : target (flat 57449) = 18995 := of_decide_eq_true (by kernel_check_true)

private theorem move57450 : moveTest 57450 = true := by kernel_check_true
private theorem target57450 : target (flat 57450) = 18995 := of_decide_eq_true (by kernel_check_true)

private theorem move57451 : moveTest 57451 = true := by kernel_check_true
private theorem target57451 : target (flat 57451) = 19013 := of_decide_eq_true (by kernel_check_true)

private theorem move57452 : moveTest 57452 = true := by kernel_check_true
private theorem target57452 : target (flat 57452) = 19017 := of_decide_eq_true (by kernel_check_true)

private theorem move57453 : moveTest 57453 = true := by kernel_check_true
private theorem target57453 : target (flat 57453) = 19017 := of_decide_eq_true (by kernel_check_true)

private theorem move57454 : moveTest 57454 = true := by kernel_check_true
private theorem target57454 : target (flat 57454) = 19014 := of_decide_eq_true (by kernel_check_true)

theorem moves15 (a : ℕ) (lo : 57447 ≤ a) (hi : a < 57455) :
    CheckedAddress a := by
  have choice : a = 57447 ∨ a = 57448 ∨ a = 57449 ∨ a = 57450 ∨ a = 57451 ∨ a = 57452 ∨ a = 57453 ∨ a = 57454 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57447]
    exact ⟨move57447, price19028⟩
  · unfold CheckedAddress
    rw [target57448]
    exact ⟨move57448, price19020⟩
  · unfold CheckedAddress
    rw [target57449]
    exact ⟨move57449, price18995⟩
  · unfold CheckedAddress
    rw [target57450]
    exact ⟨move57450, price18995⟩
  · unfold CheckedAddress
    rw [target57451]
    exact ⟨move57451, price19013⟩
  · unfold CheckedAddress
    rw [target57452]
    exact ⟨move57452, price19017⟩
  · unfold CheckedAddress
    rw [target57453]
    exact ⟨move57453, price19017⟩
  · unfold CheckedAddress
    rw [target57454]
    exact ⟨move57454, price19014⟩

end Levine.RankThreeLowCharts.Chart285
