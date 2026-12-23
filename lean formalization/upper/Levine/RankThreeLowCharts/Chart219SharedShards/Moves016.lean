import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45521 : moveTest 45521 = true := by kernel_check_true
private theorem target45521 : target (flat 45521) = 16645 := of_decide_eq_true (by kernel_check_true)

private theorem move45522 : moveTest 45522 = true := by kernel_check_true
private theorem target45522 : target (flat 45522) = 16645 := of_decide_eq_true (by kernel_check_true)

private theorem move45523 : moveTest 45523 = true := by kernel_check_true
private theorem target45523 : target (flat 45523) = 16636 := of_decide_eq_true (by kernel_check_true)

private theorem move45524 : moveTest 45524 = true := by kernel_check_true
private theorem target45524 : target (flat 45524) = 16633 := of_decide_eq_true (by kernel_check_true)

private theorem move45525 : moveTest 45525 = true := by kernel_check_true
private theorem target45525 : target (flat 45525) = 16633 := of_decide_eq_true (by kernel_check_true)

private theorem move45526 : moveTest 45526 = true := by kernel_check_true
private theorem target45526 : target (flat 45526) = 16623 := of_decide_eq_true (by kernel_check_true)

private theorem move45527 : moveTest 45527 = true := by kernel_check_true
private theorem target45527 : target (flat 45527) = 16624 := of_decide_eq_true (by kernel_check_true)

private theorem move45528 : moveTest 45528 = true := by kernel_check_true
private theorem target45528 : target (flat 45528) = 16641 := of_decide_eq_true (by kernel_check_true)

theorem moves16 (a : ℕ) (lo : 45521 ≤ a) (hi : a < 45529) :
    CheckedAddress a := by
  have choice : a = 45521 ∨ a = 45522 ∨ a = 45523 ∨ a = 45524 ∨ a = 45525 ∨ a = 45526 ∨ a = 45527 ∨ a = 45528 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45521]
    exact ⟨move45521, price16645⟩
  · unfold CheckedAddress
    rw [target45522]
    exact ⟨move45522, price16645⟩
  · unfold CheckedAddress
    rw [target45523]
    exact ⟨move45523, price16636⟩
  · unfold CheckedAddress
    rw [target45524]
    exact ⟨move45524, price16633⟩
  · unfold CheckedAddress
    rw [target45525]
    exact ⟨move45525, price16633⟩
  · unfold CheckedAddress
    rw [target45526]
    exact ⟨move45526, price16623⟩
  · unfold CheckedAddress
    rw [target45527]
    exact ⟨move45527, price16624⟩
  · unfold CheckedAddress
    rw [target45528]
    exact ⟨move45528, price16641⟩

end Levine.RankThreeLowCharts.Chart219
