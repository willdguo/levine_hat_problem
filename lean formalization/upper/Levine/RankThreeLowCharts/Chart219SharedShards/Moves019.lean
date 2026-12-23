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

private theorem move45545 : moveTest 45545 = true := by kernel_check_true
private theorem target45545 : target (flat 45545) = 16618 := of_decide_eq_true (by kernel_check_true)

private theorem move45546 : moveTest 45546 = true := by kernel_check_true
private theorem target45546 : target (flat 45546) = 16618 := of_decide_eq_true (by kernel_check_true)

private theorem move45547 : moveTest 45547 = true := by kernel_check_true
private theorem target45547 : target (flat 45547) = 16628 := of_decide_eq_true (by kernel_check_true)

private theorem move45548 : moveTest 45548 = true := by kernel_check_true
private theorem target45548 : target (flat 45548) = 16628 := of_decide_eq_true (by kernel_check_true)

private theorem move45549 : moveTest 45549 = true := by kernel_check_true
private theorem target45549 : target (flat 45549) = 16628 := of_decide_eq_true (by kernel_check_true)

private theorem move45550 : moveTest 45550 = true := by kernel_check_true
private theorem target45550 : target (flat 45550) = 16628 := of_decide_eq_true (by kernel_check_true)

private theorem move45551 : moveTest 45551 = true := by kernel_check_true
private theorem target45551 : target (flat 45551) = 16645 := of_decide_eq_true (by kernel_check_true)

private theorem move45552 : moveTest 45552 = true := by kernel_check_true
private theorem target45552 : target (flat 45552) = 16645 := of_decide_eq_true (by kernel_check_true)

theorem moves19 (a : ℕ) (lo : 45545 ≤ a) (hi : a < 45553) :
    CheckedAddress a := by
  have choice : a = 45545 ∨ a = 45546 ∨ a = 45547 ∨ a = 45548 ∨ a = 45549 ∨ a = 45550 ∨ a = 45551 ∨ a = 45552 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45545]
    exact ⟨move45545, price16618⟩
  · unfold CheckedAddress
    rw [target45546]
    exact ⟨move45546, price16618⟩
  · unfold CheckedAddress
    rw [target45547]
    exact ⟨move45547, price16628⟩
  · unfold CheckedAddress
    rw [target45548]
    exact ⟨move45548, price16628⟩
  · unfold CheckedAddress
    rw [target45549]
    exact ⟨move45549, price16628⟩
  · unfold CheckedAddress
    rw [target45550]
    exact ⟨move45550, price16628⟩
  · unfold CheckedAddress
    rw [target45551]
    exact ⟨move45551, price16645⟩
  · unfold CheckedAddress
    rw [target45552]
    exact ⟨move45552, price16645⟩

end Levine.RankThreeLowCharts.Chart219
