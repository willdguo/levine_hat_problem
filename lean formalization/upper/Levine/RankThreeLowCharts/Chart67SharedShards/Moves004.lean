import Levine.RankThreeLowCharts.Chart67SharedShards.Input
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart67
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27409 : moveTest 27409 = true := by kernel_check_true
private theorem target27409 : target (flat 27409) = 6569 := of_decide_eq_true (by kernel_check_true)

private theorem move27410 : moveTest 27410 = true := by kernel_check_true
private theorem target27410 : target (flat 27410) = 6593 := of_decide_eq_true (by kernel_check_true)

private theorem move27411 : moveTest 27411 = true := by kernel_check_true
private theorem target27411 : target (flat 27411) = 6647 := of_decide_eq_true (by kernel_check_true)

private theorem move27412 : moveTest 27412 = true := by kernel_check_true
private theorem target27412 : target (flat 27412) = 6633 := of_decide_eq_true (by kernel_check_true)

private theorem move27413 : moveTest 27413 = true := by kernel_check_true
private theorem target27413 : target (flat 27413) = 6615 := of_decide_eq_true (by kernel_check_true)

private theorem move27414 : moveTest 27414 = true := by kernel_check_true
private theorem target27414 : target (flat 27414) = 6552 := of_decide_eq_true (by kernel_check_true)

private theorem move27415 : moveTest 27415 = true := by kernel_check_true
private theorem target27415 : target (flat 27415) = 6556 := of_decide_eq_true (by kernel_check_true)

private theorem move27416 : moveTest 27416 = true := by kernel_check_true
private theorem target27416 : target (flat 27416) = 6580 := of_decide_eq_true (by kernel_check_true)

private theorem move27417 : moveTest 27417 = true := by kernel_check_true
private theorem target27417 : target (flat 27417) = 6576 := of_decide_eq_true (by kernel_check_true)

private theorem move27418 : moveTest 27418 = true := by kernel_check_true
private theorem target27418 : target (flat 27418) = 6566 := of_decide_eq_true (by kernel_check_true)

private theorem move27419 : moveTest 27419 = true := by kernel_check_true
private theorem target27419 : target (flat 27419) = 6590 := of_decide_eq_true (by kernel_check_true)

private theorem move27420 : moveTest 27420 = true := by kernel_check_true
private theorem target27420 : target (flat 27420) = 6600 := of_decide_eq_true (by kernel_check_true)

private theorem move27421 : moveTest 27421 = true := by kernel_check_true
private theorem target27421 : target (flat 27421) = 6654 := of_decide_eq_true (by kernel_check_true)

private theorem move27422 : moveTest 27422 = true := by kernel_check_true
private theorem target27422 : target (flat 27422) = 6645 := of_decide_eq_true (by kernel_check_true)

private theorem move27423 : moveTest 27423 = true := by kernel_check_true
private theorem target27423 : target (flat 27423) = 6630 := of_decide_eq_true (by kernel_check_true)

private theorem move27424 : moveTest 27424 = true := by kernel_check_true
private theorem target27424 : target (flat 27424) = 6616 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 27409 ≤ a) (hi : a < 27425) :
    CheckedAddress a := by
  have choice : a = 27409 ∨ a = 27410 ∨ a = 27411 ∨ a = 27412 ∨ a = 27413 ∨ a = 27414 ∨ a = 27415 ∨ a = 27416 ∨ a = 27417 ∨ a = 27418 ∨ a = 27419 ∨ a = 27420 ∨ a = 27421 ∨ a = 27422 ∨ a = 27423 ∨ a = 27424 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27409]
    exact ⟨move27409, price6569⟩
  · unfold CheckedAddress
    rw [target27410]
    exact ⟨move27410, price6593⟩
  · unfold CheckedAddress
    rw [target27411]
    exact ⟨move27411, price6647⟩
  · unfold CheckedAddress
    rw [target27412]
    exact ⟨move27412, price6633⟩
  · unfold CheckedAddress
    rw [target27413]
    exact ⟨move27413, price6615⟩
  · unfold CheckedAddress
    rw [target27414]
    exact ⟨move27414, price6552⟩
  · unfold CheckedAddress
    rw [target27415]
    exact ⟨move27415, price6556⟩
  · unfold CheckedAddress
    rw [target27416]
    exact ⟨move27416, price6580⟩
  · unfold CheckedAddress
    rw [target27417]
    exact ⟨move27417, price6576⟩
  · unfold CheckedAddress
    rw [target27418]
    exact ⟨move27418, price6566⟩
  · unfold CheckedAddress
    rw [target27419]
    exact ⟨move27419, price6590⟩
  · unfold CheckedAddress
    rw [target27420]
    exact ⟨move27420, price6600⟩
  · unfold CheckedAddress
    rw [target27421]
    exact ⟨move27421, price6654⟩
  · unfold CheckedAddress
    rw [target27422]
    exact ⟨move27422, price6645⟩
  · unfold CheckedAddress
    rw [target27423]
    exact ⟨move27423, price6630⟩
  · unfold CheckedAddress
    rw [target27424]
    exact ⟨move27424, price6616⟩

end Levine.RankThreeLowCharts.Chart67
