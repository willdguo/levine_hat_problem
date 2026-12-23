import Levine.RankThreeLowCharts.Chart521SharedShards.Input
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart521
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move82360 : moveTest 82360 = true := by kernel_check_true
private theorem target82360 : target (flat 82360) = 31613 := of_decide_eq_true (by kernel_check_true)

private theorem move82361 : moveTest 82361 = true := by kernel_check_true
private theorem target82361 : target (flat 82361) = 31617 := of_decide_eq_true (by kernel_check_true)

private theorem move82362 : moveTest 82362 = true := by kernel_check_true
private theorem target82362 : target (flat 82362) = 31628 := of_decide_eq_true (by kernel_check_true)

private theorem move82363 : moveTest 82363 = true := by kernel_check_true
private theorem target82363 : target (flat 82363) = 31636 := of_decide_eq_true (by kernel_check_true)

private theorem move82364 : moveTest 82364 = true := by kernel_check_true
private theorem target82364 : target (flat 82364) = 31615 := of_decide_eq_true (by kernel_check_true)

private theorem move82365 : moveTest 82365 = true := by kernel_check_true
private theorem target82365 : target (flat 82365) = 31625 := of_decide_eq_true (by kernel_check_true)

private theorem move82366 : moveTest 82366 = true := by kernel_check_true
private theorem target82366 : target (flat 82366) = 31605 := of_decide_eq_true (by kernel_check_true)

private theorem move82367 : moveTest 82367 = true := by kernel_check_true
private theorem target82367 : target (flat 82367) = 31622 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 82360 ≤ a) (hi : a < 82368) :
    CheckedAddress a := by
  have choice : a = 82360 ∨ a = 82361 ∨ a = 82362 ∨ a = 82363 ∨ a = 82364 ∨ a = 82365 ∨ a = 82366 ∨ a = 82367 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target82360]
    exact ⟨move82360, price31613⟩
  · unfold CheckedAddress
    rw [target82361]
    exact ⟨move82361, price31617⟩
  · unfold CheckedAddress
    rw [target82362]
    exact ⟨move82362, price31628⟩
  · unfold CheckedAddress
    rw [target82363]
    exact ⟨move82363, price31636⟩
  · unfold CheckedAddress
    rw [target82364]
    exact ⟨move82364, price31615⟩
  · unfold CheckedAddress
    rw [target82365]
    exact ⟨move82365, price31625⟩
  · unfold CheckedAddress
    rw [target82366]
    exact ⟨move82366, price31605⟩
  · unfold CheckedAddress
    rw [target82367]
    exact ⟨move82367, price31622⟩

end Levine.RankThreeLowCharts.Chart521
