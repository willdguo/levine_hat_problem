import Levine.RankThreeLowCharts.Chart373SharedShards.Input
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices006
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

private theorem move65379 : moveTest 65379 = true := by kernel_check_true
private theorem target65379 : target (flat 65379) = 22616 := of_decide_eq_true (by kernel_check_true)

private theorem move65380 : moveTest 65380 = true := by kernel_check_true
private theorem target65380 : target (flat 65380) = 22618 := of_decide_eq_true (by kernel_check_true)

private theorem move65381 : moveTest 65381 = true := by kernel_check_true
private theorem target65381 : target (flat 65381) = 22596 := of_decide_eq_true (by kernel_check_true)

private theorem move65382 : moveTest 65382 = true := by kernel_check_true
private theorem target65382 : target (flat 65382) = 22606 := of_decide_eq_true (by kernel_check_true)

private theorem move65383 : moveTest 65383 = true := by kernel_check_true
private theorem target65383 : target (flat 65383) = 22655 := of_decide_eq_true (by kernel_check_true)

private theorem move65384 : moveTest 65384 = true := by kernel_check_true
private theorem target65384 : target (flat 65384) = 22622 := of_decide_eq_true (by kernel_check_true)

private theorem move65385 : moveTest 65385 = true := by kernel_check_true
private theorem target65385 : target (flat 65385) = 22652 := of_decide_eq_true (by kernel_check_true)

private theorem move65386 : moveTest 65386 = true := by kernel_check_true
private theorem target65386 : target (flat 65386) = 22598 := of_decide_eq_true (by kernel_check_true)

private theorem move65387 : moveTest 65387 = true := by kernel_check_true
private theorem target65387 : target (flat 65387) = 22653 := of_decide_eq_true (by kernel_check_true)

private theorem move65388 : moveTest 65388 = true := by kernel_check_true
private theorem target65388 : target (flat 65388) = 22640 := of_decide_eq_true (by kernel_check_true)

private theorem move65389 : moveTest 65389 = true := by kernel_check_true
private theorem target65389 : target (flat 65389) = 22628 := of_decide_eq_true (by kernel_check_true)

private theorem move65390 : moveTest 65390 = true := by kernel_check_true
private theorem target65390 : target (flat 65390) = 22656 := of_decide_eq_true (by kernel_check_true)

private theorem move65391 : moveTest 65391 = true := by kernel_check_true
private theorem target65391 : target (flat 65391) = 22651 := of_decide_eq_true (by kernel_check_true)

private theorem move65392 : moveTest 65392 = true := by kernel_check_true
private theorem target65392 : target (flat 65392) = 22608 := of_decide_eq_true (by kernel_check_true)

private theorem move65393 : moveTest 65393 = true := by kernel_check_true
private theorem target65393 : target (flat 65393) = 22642 := of_decide_eq_true (by kernel_check_true)

private theorem move65394 : moveTest 65394 = true := by kernel_check_true
private theorem target65394 : target (flat 65394) = 22648 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 65379 ≤ a) (hi : a < 65395) :
    CheckedAddress a := by
  have choice : a = 65379 ∨ a = 65380 ∨ a = 65381 ∨ a = 65382 ∨ a = 65383 ∨ a = 65384 ∨ a = 65385 ∨ a = 65386 ∨ a = 65387 ∨ a = 65388 ∨ a = 65389 ∨ a = 65390 ∨ a = 65391 ∨ a = 65392 ∨ a = 65393 ∨ a = 65394 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target65379]
    exact ⟨move65379, price22616⟩
  · unfold CheckedAddress
    rw [target65380]
    exact ⟨move65380, price22618⟩
  · unfold CheckedAddress
    rw [target65381]
    exact ⟨move65381, price22596⟩
  · unfold CheckedAddress
    rw [target65382]
    exact ⟨move65382, price22606⟩
  · unfold CheckedAddress
    rw [target65383]
    exact ⟨move65383, price22655⟩
  · unfold CheckedAddress
    rw [target65384]
    exact ⟨move65384, price22622⟩
  · unfold CheckedAddress
    rw [target65385]
    exact ⟨move65385, price22652⟩
  · unfold CheckedAddress
    rw [target65386]
    exact ⟨move65386, price22598⟩
  · unfold CheckedAddress
    rw [target65387]
    exact ⟨move65387, price22653⟩
  · unfold CheckedAddress
    rw [target65388]
    exact ⟨move65388, price22640⟩
  · unfold CheckedAddress
    rw [target65389]
    exact ⟨move65389, price22628⟩
  · unfold CheckedAddress
    rw [target65390]
    exact ⟨move65390, price22656⟩
  · unfold CheckedAddress
    rw [target65391]
    exact ⟨move65391, price22651⟩
  · unfold CheckedAddress
    rw [target65392]
    exact ⟨move65392, price22608⟩
  · unfold CheckedAddress
    rw [target65393]
    exact ⟨move65393, price22642⟩
  · unfold CheckedAddress
    rw [target65394]
    exact ⟨move65394, price22648⟩

end Levine.RankThreeLowCharts.Chart373
