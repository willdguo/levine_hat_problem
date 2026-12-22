import Levine.RankThreeLowCharts.Chart1044SharedShards.Input
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1044
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107547 : moveTest 107547 = true := by kernel_check_true
private theorem target107547 : target (flat 107547) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107548 : moveTest 107548 = true := by kernel_check_true
private theorem target107548 : target (flat 107548) = 45381 := of_decide_eq_true (by kernel_check_true)

private theorem move107549 : moveTest 107549 = true := by kernel_check_true
private theorem target107549 : target (flat 107549) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107550 : moveTest 107550 = true := by kernel_check_true
private theorem target107550 : target (flat 107550) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107551 : moveTest 107551 = true := by kernel_check_true
private theorem target107551 : target (flat 107551) = 45381 := of_decide_eq_true (by kernel_check_true)

private theorem move107552 : moveTest 107552 = true := by kernel_check_true
private theorem target107552 : target (flat 107552) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107553 : moveTest 107553 = true := by kernel_check_true
private theorem target107553 : target (flat 107553) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107554 : moveTest 107554 = true := by kernel_check_true
private theorem target107554 : target (flat 107554) = 45380 := of_decide_eq_true (by kernel_check_true)


theorem moves37 (a : ℕ) (lo : 107547 ≤ a) (hi : a < 107555) :
    CheckedAddress a := by
  have choice : a = 107547 ∨ a = 107548 ∨ a = 107549 ∨ a = 107550 ∨ a = 107551 ∨ a = 107552 ∨ a = 107553 ∨ a = 107554 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107547]
    exact ⟨move107547, price45387⟩
  · unfold CheckedAddress
    rw [target107548]
    exact ⟨move107548, price45381⟩
  · unfold CheckedAddress
    rw [target107549]
    exact ⟨move107549, price45387⟩
  · unfold CheckedAddress
    rw [target107550]
    exact ⟨move107550, price45387⟩
  · unfold CheckedAddress
    rw [target107551]
    exact ⟨move107551, price45381⟩
  · unfold CheckedAddress
    rw [target107552]
    exact ⟨move107552, price45387⟩
  · unfold CheckedAddress
    rw [target107553]
    exact ⟨move107553, price45387⟩
  · unfold CheckedAddress
    rw [target107554]
    exact ⟨move107554, price45380⟩

end Levine.RankThreeLowCharts.Chart1044
