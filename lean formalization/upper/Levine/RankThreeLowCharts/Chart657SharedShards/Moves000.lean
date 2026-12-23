import Levine.RankThreeLowCharts.Chart657SharedShards.Input
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart657
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89593 : moveTest 89593 = true := by kernel_check_true
private theorem target89593 : target (flat 89593) = 36688 := of_decide_eq_true (by kernel_check_true)

private theorem move89594 : moveTest 89594 = true := by kernel_check_true
private theorem target89594 : target (flat 89594) = 36688 := of_decide_eq_true (by kernel_check_true)

private theorem move89595 : moveTest 89595 = true := by kernel_check_true
private theorem target89595 : target (flat 89595) = 36687 := of_decide_eq_true (by kernel_check_true)

private theorem move89596 : moveTest 89596 = true := by kernel_check_true
private theorem target89596 : target (flat 89596) = 36687 := of_decide_eq_true (by kernel_check_true)

private theorem move89597 : moveTest 89597 = true := by kernel_check_true
private theorem target89597 : target (flat 89597) = 36686 := of_decide_eq_true (by kernel_check_true)

private theorem move89598 : moveTest 89598 = true := by kernel_check_true
private theorem target89598 : target (flat 89598) = 36660 := of_decide_eq_true (by kernel_check_true)

private theorem move89599 : moveTest 89599 = true := by kernel_check_true
private theorem target89599 : target (flat 89599) = 36694 := of_decide_eq_true (by kernel_check_true)

private theorem move89600 : moveTest 89600 = true := by kernel_check_true
private theorem target89600 : target (flat 89600) = 36686 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 89593 ≤ a) (hi : a < 89601) :
    CheckedAddress a := by
  have choice : a = 89593 ∨ a = 89594 ∨ a = 89595 ∨ a = 89596 ∨ a = 89597 ∨ a = 89598 ∨ a = 89599 ∨ a = 89600 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89593]
    exact ⟨move89593, price36688⟩
  · unfold CheckedAddress
    rw [target89594]
    exact ⟨move89594, price36688⟩
  · unfold CheckedAddress
    rw [target89595]
    exact ⟨move89595, price36687⟩
  · unfold CheckedAddress
    rw [target89596]
    exact ⟨move89596, price36687⟩
  · unfold CheckedAddress
    rw [target89597]
    exact ⟨move89597, price36686⟩
  · unfold CheckedAddress
    rw [target89598]
    exact ⟨move89598, price36660⟩
  · unfold CheckedAddress
    rw [target89599]
    exact ⟨move89599, price36694⟩
  · unfold CheckedAddress
    rw [target89600]
    exact ⟨move89600, price36686⟩

end Levine.RankThreeLowCharts.Chart657
