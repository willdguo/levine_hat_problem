import Levine.RankThreeLowCharts.Chart918SharedShards.Input
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart918
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101490 : moveTest 101490 = true := by kernel_check_true
private theorem target101490 : target (flat 101490) = 43805 := of_decide_eq_true (by kernel_check_true)

private theorem move101491 : moveTest 101491 = true := by kernel_check_true
private theorem target101491 : target (flat 101491) = 43805 := of_decide_eq_true (by kernel_check_true)

private theorem move101492 : moveTest 101492 = true := by kernel_check_true
private theorem target101492 : target (flat 101492) = 43804 := of_decide_eq_true (by kernel_check_true)

private theorem move101493 : moveTest 101493 = true := by kernel_check_true
private theorem target101493 : target (flat 101493) = 43807 := of_decide_eq_true (by kernel_check_true)

private theorem move101494 : moveTest 101494 = true := by kernel_check_true
private theorem target101494 : target (flat 101494) = 43804 := of_decide_eq_true (by kernel_check_true)

private theorem move101495 : moveTest 101495 = true := by kernel_check_true
private theorem target101495 : target (flat 101495) = 43807 := of_decide_eq_true (by kernel_check_true)

private theorem move101496 : moveTest 101496 = true := by kernel_check_true
private theorem target101496 : target (flat 101496) = 43806 := of_decide_eq_true (by kernel_check_true)

private theorem move101497 : moveTest 101497 = true := by kernel_check_true
private theorem target101497 : target (flat 101497) = 43806 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 101490 ≤ a) (hi : a < 101498) :
    CheckedAddress a := by
  have choice : a = 101490 ∨ a = 101491 ∨ a = 101492 ∨ a = 101493 ∨ a = 101494 ∨ a = 101495 ∨ a = 101496 ∨ a = 101497 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target101490]
    exact ⟨move101490, price43805⟩
  · unfold CheckedAddress
    rw [target101491]
    exact ⟨move101491, price43805⟩
  · unfold CheckedAddress
    rw [target101492]
    exact ⟨move101492, price43804⟩
  · unfold CheckedAddress
    rw [target101493]
    exact ⟨move101493, price43807⟩
  · unfold CheckedAddress
    rw [target101494]
    exact ⟨move101494, price43804⟩
  · unfold CheckedAddress
    rw [target101495]
    exact ⟨move101495, price43807⟩
  · unfold CheckedAddress
    rw [target101496]
    exact ⟨move101496, price43806⟩
  · unfold CheckedAddress
    rw [target101497]
    exact ⟨move101497, price43806⟩

end Levine.RankThreeLowCharts.Chart918
