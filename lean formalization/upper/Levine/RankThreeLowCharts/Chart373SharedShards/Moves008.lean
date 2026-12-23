import Levine.RankThreeLowCharts.Chart373SharedShards.Input
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart373
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move65491 : moveTest 65491 = true := by kernel_check_true
private theorem target65491 : target (flat 65491) = 22600 := of_decide_eq_true (by kernel_check_true)

private theorem move65492 : moveTest 65492 = true := by kernel_check_true
private theorem target65492 : target (flat 65492) = 22618 := of_decide_eq_true (by kernel_check_true)

private theorem move65493 : moveTest 65493 = true := by kernel_check_true
private theorem target65493 : target (flat 65493) = 22616 := of_decide_eq_true (by kernel_check_true)

private theorem move65494 : moveTest 65494 = true := by kernel_check_true
private theorem target65494 : target (flat 65494) = 22598 := of_decide_eq_true (by kernel_check_true)

private theorem move65495 : moveTest 65495 = true := by kernel_check_true
private theorem target65495 : target (flat 65495) = 22608 := of_decide_eq_true (by kernel_check_true)

private theorem move65496 : moveTest 65496 = true := by kernel_check_true
private theorem target65496 : target (flat 65496) = 22656 := of_decide_eq_true (by kernel_check_true)

private theorem move65497 : moveTest 65497 = true := by kernel_check_true
private theorem target65497 : target (flat 65497) = 22620 := of_decide_eq_true (by kernel_check_true)

private theorem move65498 : moveTest 65498 = true := by kernel_check_true
private theorem target65498 : target (flat 65498) = 22653 := of_decide_eq_true (by kernel_check_true)

private theorem move65499 : moveTest 65499 = true := by kernel_check_true
private theorem target65499 : target (flat 65499) = 22596 := of_decide_eq_true (by kernel_check_true)

private theorem move65500 : moveTest 65500 = true := by kernel_check_true
private theorem target65500 : target (flat 65500) = 22652 := of_decide_eq_true (by kernel_check_true)

private theorem move65501 : moveTest 65501 = true := by kernel_check_true
private theorem target65501 : target (flat 65501) = 22642 := of_decide_eq_true (by kernel_check_true)

private theorem move65502 : moveTest 65502 = true := by kernel_check_true
private theorem target65502 : target (flat 65502) = 22630 := of_decide_eq_true (by kernel_check_true)

private theorem move65503 : moveTest 65503 = true := by kernel_check_true
private theorem target65503 : target (flat 65503) = 22655 := of_decide_eq_true (by kernel_check_true)

private theorem move65504 : moveTest 65504 = true := by kernel_check_true
private theorem target65504 : target (flat 65504) = 22650 := of_decide_eq_true (by kernel_check_true)

private theorem move65505 : moveTest 65505 = true := by kernel_check_true
private theorem target65505 : target (flat 65505) = 22606 := of_decide_eq_true (by kernel_check_true)

private theorem move65506 : moveTest 65506 = true := by kernel_check_true
private theorem target65506 : target (flat 65506) = 22640 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 65491 ≤ a) (hi : a < 65507) :
    CheckedAddress a := by
  have choice : a = 65491 ∨ a = 65492 ∨ a = 65493 ∨ a = 65494 ∨ a = 65495 ∨ a = 65496 ∨ a = 65497 ∨ a = 65498 ∨ a = 65499 ∨ a = 65500 ∨ a = 65501 ∨ a = 65502 ∨ a = 65503 ∨ a = 65504 ∨ a = 65505 ∨ a = 65506 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target65491]
    exact ⟨move65491, price22600⟩
  · unfold CheckedAddress
    rw [target65492]
    exact ⟨move65492, price22618⟩
  · unfold CheckedAddress
    rw [target65493]
    exact ⟨move65493, price22616⟩
  · unfold CheckedAddress
    rw [target65494]
    exact ⟨move65494, price22598⟩
  · unfold CheckedAddress
    rw [target65495]
    exact ⟨move65495, price22608⟩
  · unfold CheckedAddress
    rw [target65496]
    exact ⟨move65496, price22656⟩
  · unfold CheckedAddress
    rw [target65497]
    exact ⟨move65497, price22620⟩
  · unfold CheckedAddress
    rw [target65498]
    exact ⟨move65498, price22653⟩
  · unfold CheckedAddress
    rw [target65499]
    exact ⟨move65499, price22596⟩
  · unfold CheckedAddress
    rw [target65500]
    exact ⟨move65500, price22652⟩
  · unfold CheckedAddress
    rw [target65501]
    exact ⟨move65501, price22642⟩
  · unfold CheckedAddress
    rw [target65502]
    exact ⟨move65502, price22630⟩
  · unfold CheckedAddress
    rw [target65503]
    exact ⟨move65503, price22655⟩
  · unfold CheckedAddress
    rw [target65504]
    exact ⟨move65504, price22650⟩
  · unfold CheckedAddress
    rw [target65505]
    exact ⟨move65505, price22606⟩
  · unfold CheckedAddress
    rw [target65506]
    exact ⟨move65506, price22640⟩

end Levine.RankThreeLowCharts.Chart373
