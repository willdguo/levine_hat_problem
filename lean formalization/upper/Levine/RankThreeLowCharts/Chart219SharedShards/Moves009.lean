import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45465 : moveTest 45465 = true := by kernel_check_true
private theorem target45465 : target (flat 45465) = 16618 := of_decide_eq_true (by kernel_check_true)

private theorem move45466 : moveTest 45466 = true := by kernel_check_true
private theorem target45466 : target (flat 45466) = 16618 := of_decide_eq_true (by kernel_check_true)

private theorem move45467 : moveTest 45467 = true := by kernel_check_true
private theorem target45467 : target (flat 45467) = 16628 := of_decide_eq_true (by kernel_check_true)

private theorem move45468 : moveTest 45468 = true := by kernel_check_true
private theorem target45468 : target (flat 45468) = 16628 := of_decide_eq_true (by kernel_check_true)

private theorem move45469 : moveTest 45469 = true := by kernel_check_true
private theorem target45469 : target (flat 45469) = 16628 := of_decide_eq_true (by kernel_check_true)

private theorem move45470 : moveTest 45470 = true := by kernel_check_true
private theorem target45470 : target (flat 45470) = 16628 := of_decide_eq_true (by kernel_check_true)

private theorem move45471 : moveTest 45471 = true := by kernel_check_true
private theorem target45471 : target (flat 45471) = 16645 := of_decide_eq_true (by kernel_check_true)

private theorem move45472 : moveTest 45472 = true := by kernel_check_true
private theorem target45472 : target (flat 45472) = 16645 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 45465 ≤ a) (hi : a < 45473) :
    CheckedAddress a := by
  have choice : a = 45465 ∨ a = 45466 ∨ a = 45467 ∨ a = 45468 ∨ a = 45469 ∨ a = 45470 ∨ a = 45471 ∨ a = 45472 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45465]
    exact ⟨move45465, price16618⟩
  · unfold CheckedAddress
    rw [target45466]
    exact ⟨move45466, price16618⟩
  · unfold CheckedAddress
    rw [target45467]
    exact ⟨move45467, price16628⟩
  · unfold CheckedAddress
    rw [target45468]
    exact ⟨move45468, price16628⟩
  · unfold CheckedAddress
    rw [target45469]
    exact ⟨move45469, price16628⟩
  · unfold CheckedAddress
    rw [target45470]
    exact ⟨move45470, price16628⟩
  · unfold CheckedAddress
    rw [target45471]
    exact ⟨move45471, price16645⟩
  · unfold CheckedAddress
    rw [target45472]
    exact ⟨move45472, price16645⟩

end Levine.RankThreeLowCharts.Chart219
