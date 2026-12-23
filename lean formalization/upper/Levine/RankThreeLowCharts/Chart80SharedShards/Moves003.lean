import Levine.RankThreeLowCharts.Chart80SharedShards.Input
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart80
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move29418 : moveTest 29418 = true := by kernel_check_true
private theorem target29418 : target (flat 29418) = 8412 := of_decide_eq_true (by kernel_check_true)

private theorem move29419 : moveTest 29419 = true := by kernel_check_true
private theorem target29419 : target (flat 29419) = 8412 := of_decide_eq_true (by kernel_check_true)

private theorem move29420 : moveTest 29420 = true := by kernel_check_true
private theorem target29420 : target (flat 29420) = 8421 := of_decide_eq_true (by kernel_check_true)

private theorem move29421 : moveTest 29421 = true := by kernel_check_true
private theorem target29421 : target (flat 29421) = 8421 := of_decide_eq_true (by kernel_check_true)

private theorem move29422 : moveTest 29422 = true := by kernel_check_true
private theorem target29422 : target (flat 29422) = 8409 := of_decide_eq_true (by kernel_check_true)

private theorem move29423 : moveTest 29423 = true := by kernel_check_true
private theorem target29423 : target (flat 29423) = 8409 := of_decide_eq_true (by kernel_check_true)

private theorem move29424 : moveTest 29424 = true := by kernel_check_true
private theorem target29424 : target (flat 29424) = 8388 := of_decide_eq_true (by kernel_check_true)

private theorem move29425 : moveTest 29425 = true := by kernel_check_true
private theorem target29425 : target (flat 29425) = 8427 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 29418 ≤ a) (hi : a < 29426) :
    CheckedAddress a := by
  have choice : a = 29418 ∨ a = 29419 ∨ a = 29420 ∨ a = 29421 ∨ a = 29422 ∨ a = 29423 ∨ a = 29424 ∨ a = 29425 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target29418]
    exact ⟨move29418, price8412⟩
  · unfold CheckedAddress
    rw [target29419]
    exact ⟨move29419, price8412⟩
  · unfold CheckedAddress
    rw [target29420]
    exact ⟨move29420, price8421⟩
  · unfold CheckedAddress
    rw [target29421]
    exact ⟨move29421, price8421⟩
  · unfold CheckedAddress
    rw [target29422]
    exact ⟨move29422, price8409⟩
  · unfold CheckedAddress
    rw [target29423]
    exact ⟨move29423, price8409⟩
  · unfold CheckedAddress
    rw [target29424]
    exact ⟨move29424, price8388⟩
  · unfold CheckedAddress
    rw [target29425]
    exact ⟨move29425, price8427⟩

end Levine.RankThreeLowCharts.Chart80
