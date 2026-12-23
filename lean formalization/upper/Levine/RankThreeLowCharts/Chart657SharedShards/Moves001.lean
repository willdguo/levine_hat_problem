import Levine.RankThreeLowCharts.Chart657SharedShards.Input
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart657
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89601 : moveTest 89601 = true := by kernel_check_true
private theorem target89601 : target (flat 89601) = 36660 := of_decide_eq_true (by kernel_check_true)

private theorem move89602 : moveTest 89602 = true := by kernel_check_true
private theorem target89602 : target (flat 89602) = 36694 := of_decide_eq_true (by kernel_check_true)

private theorem move89603 : moveTest 89603 = true := by kernel_check_true
private theorem target89603 : target (flat 89603) = 36684 := of_decide_eq_true (by kernel_check_true)

private theorem move89604 : moveTest 89604 = true := by kernel_check_true
private theorem target89604 : target (flat 89604) = 36685 := of_decide_eq_true (by kernel_check_true)

private theorem move89605 : moveTest 89605 = true := by kernel_check_true
private theorem target89605 : target (flat 89605) = 36685 := of_decide_eq_true (by kernel_check_true)

private theorem move89606 : moveTest 89606 = true := by kernel_check_true
private theorem target89606 : target (flat 89606) = 36684 := of_decide_eq_true (by kernel_check_true)

private theorem move89607 : moveTest 89607 = true := by kernel_check_true
private theorem target89607 : target (flat 89607) = 36667 := of_decide_eq_true (by kernel_check_true)

private theorem move89608 : moveTest 89608 = true := by kernel_check_true
private theorem target89608 : target (flat 89608) = 36675 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 89601 ≤ a) (hi : a < 89609) :
    CheckedAddress a := by
  have choice : a = 89601 ∨ a = 89602 ∨ a = 89603 ∨ a = 89604 ∨ a = 89605 ∨ a = 89606 ∨ a = 89607 ∨ a = 89608 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89601]
    exact ⟨move89601, price36660⟩
  · unfold CheckedAddress
    rw [target89602]
    exact ⟨move89602, price36694⟩
  · unfold CheckedAddress
    rw [target89603]
    exact ⟨move89603, price36684⟩
  · unfold CheckedAddress
    rw [target89604]
    exact ⟨move89604, price36685⟩
  · unfold CheckedAddress
    rw [target89605]
    exact ⟨move89605, price36685⟩
  · unfold CheckedAddress
    rw [target89606]
    exact ⟨move89606, price36684⟩
  · unfold CheckedAddress
    rw [target89607]
    exact ⟨move89607, price36667⟩
  · unfold CheckedAddress
    rw [target89608]
    exact ⟨move89608, price36675⟩

end Levine.RankThreeLowCharts.Chart657
