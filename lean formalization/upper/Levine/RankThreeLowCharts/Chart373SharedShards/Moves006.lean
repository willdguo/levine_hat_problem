import Levine.RankThreeLowCharts.Chart373SharedShards.Input
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices003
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

private theorem move65459 : moveTest 65459 = true := by kernel_check_true
private theorem target65459 : target (flat 65459) = 22618 := of_decide_eq_true (by kernel_check_true)

private theorem move65460 : moveTest 65460 = true := by kernel_check_true
private theorem target65460 : target (flat 65460) = 22596 := of_decide_eq_true (by kernel_check_true)

private theorem move65461 : moveTest 65461 = true := by kernel_check_true
private theorem target65461 : target (flat 65461) = 22606 := of_decide_eq_true (by kernel_check_true)

private theorem move65462 : moveTest 65462 = true := by kernel_check_true
private theorem target65462 : target (flat 65462) = 22655 := of_decide_eq_true (by kernel_check_true)

private theorem move65463 : moveTest 65463 = true := by kernel_check_true
private theorem target65463 : target (flat 65463) = 22622 := of_decide_eq_true (by kernel_check_true)

private theorem move65464 : moveTest 65464 = true := by kernel_check_true
private theorem target65464 : target (flat 65464) = 22652 := of_decide_eq_true (by kernel_check_true)

private theorem move65465 : moveTest 65465 = true := by kernel_check_true
private theorem target65465 : target (flat 65465) = 22598 := of_decide_eq_true (by kernel_check_true)

private theorem move65466 : moveTest 65466 = true := by kernel_check_true
private theorem target65466 : target (flat 65466) = 22653 := of_decide_eq_true (by kernel_check_true)

private theorem move65467 : moveTest 65467 = true := by kernel_check_true
private theorem target65467 : target (flat 65467) = 22640 := of_decide_eq_true (by kernel_check_true)

private theorem move65468 : moveTest 65468 = true := by kernel_check_true
private theorem target65468 : target (flat 65468) = 22628 := of_decide_eq_true (by kernel_check_true)

private theorem move65469 : moveTest 65469 = true := by kernel_check_true
private theorem target65469 : target (flat 65469) = 22656 := of_decide_eq_true (by kernel_check_true)

private theorem move65470 : moveTest 65470 = true := by kernel_check_true
private theorem target65470 : target (flat 65470) = 22651 := of_decide_eq_true (by kernel_check_true)

private theorem move65471 : moveTest 65471 = true := by kernel_check_true
private theorem target65471 : target (flat 65471) = 22608 := of_decide_eq_true (by kernel_check_true)

private theorem move65472 : moveTest 65472 = true := by kernel_check_true
private theorem target65472 : target (flat 65472) = 22642 := of_decide_eq_true (by kernel_check_true)

private theorem move65473 : moveTest 65473 = true := by kernel_check_true
private theorem target65473 : target (flat 65473) = 22648 := of_decide_eq_true (by kernel_check_true)

private theorem move65474 : moveTest 65474 = true := by kernel_check_true
private theorem target65474 : target (flat 65474) = 22639 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 65459 ≤ a) (hi : a < 65475) :
    CheckedAddress a := by
  have choice : a = 65459 ∨ a = 65460 ∨ a = 65461 ∨ a = 65462 ∨ a = 65463 ∨ a = 65464 ∨ a = 65465 ∨ a = 65466 ∨ a = 65467 ∨ a = 65468 ∨ a = 65469 ∨ a = 65470 ∨ a = 65471 ∨ a = 65472 ∨ a = 65473 ∨ a = 65474 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target65459]
    exact ⟨move65459, price22618⟩
  · unfold CheckedAddress
    rw [target65460]
    exact ⟨move65460, price22596⟩
  · unfold CheckedAddress
    rw [target65461]
    exact ⟨move65461, price22606⟩
  · unfold CheckedAddress
    rw [target65462]
    exact ⟨move65462, price22655⟩
  · unfold CheckedAddress
    rw [target65463]
    exact ⟨move65463, price22622⟩
  · unfold CheckedAddress
    rw [target65464]
    exact ⟨move65464, price22652⟩
  · unfold CheckedAddress
    rw [target65465]
    exact ⟨move65465, price22598⟩
  · unfold CheckedAddress
    rw [target65466]
    exact ⟨move65466, price22653⟩
  · unfold CheckedAddress
    rw [target65467]
    exact ⟨move65467, price22640⟩
  · unfold CheckedAddress
    rw [target65468]
    exact ⟨move65468, price22628⟩
  · unfold CheckedAddress
    rw [target65469]
    exact ⟨move65469, price22656⟩
  · unfold CheckedAddress
    rw [target65470]
    exact ⟨move65470, price22651⟩
  · unfold CheckedAddress
    rw [target65471]
    exact ⟨move65471, price22608⟩
  · unfold CheckedAddress
    rw [target65472]
    exact ⟨move65472, price22642⟩
  · unfold CheckedAddress
    rw [target65473]
    exact ⟨move65473, price22648⟩
  · unfold CheckedAddress
    rw [target65474]
    exact ⟨move65474, price22639⟩

end Levine.RankThreeLowCharts.Chart373
