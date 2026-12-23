import Levine.RankThreeLowCharts.Chart71SharedShards.Input
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart71
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27491 : moveTest 27491 = true := by kernel_check_true
private theorem target27491 : target (flat 27491) = 6665 := of_decide_eq_true (by kernel_check_true)

private theorem move27492 : moveTest 27492 = true := by kernel_check_true
private theorem target27492 : target (flat 27492) = 6675 := of_decide_eq_true (by kernel_check_true)

private theorem move27493 : moveTest 27493 = true := by kernel_check_true
private theorem target27493 : target (flat 27493) = 6695 := of_decide_eq_true (by kernel_check_true)

private theorem move27494 : moveTest 27494 = true := by kernel_check_true
private theorem target27494 : target (flat 27494) = 6691 := of_decide_eq_true (by kernel_check_true)

private theorem move27495 : moveTest 27495 = true := by kernel_check_true
private theorem target27495 : target (flat 27495) = 6663 := of_decide_eq_true (by kernel_check_true)

private theorem move27496 : moveTest 27496 = true := by kernel_check_true
private theorem target27496 : target (flat 27496) = 6673 := of_decide_eq_true (by kernel_check_true)

private theorem move27497 : moveTest 27497 = true := by kernel_check_true
private theorem target27497 : target (flat 27497) = 6689 := of_decide_eq_true (by kernel_check_true)

private theorem move27498 : moveTest 27498 = true := by kernel_check_true
private theorem target27498 : target (flat 27498) = 6657 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 27491 ≤ a) (hi : a < 27499) :
    CheckedAddress a := by
  have choice : a = 27491 ∨ a = 27492 ∨ a = 27493 ∨ a = 27494 ∨ a = 27495 ∨ a = 27496 ∨ a = 27497 ∨ a = 27498 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27491]
    exact ⟨move27491, price6665⟩
  · unfold CheckedAddress
    rw [target27492]
    exact ⟨move27492, price6675⟩
  · unfold CheckedAddress
    rw [target27493]
    exact ⟨move27493, price6695⟩
  · unfold CheckedAddress
    rw [target27494]
    exact ⟨move27494, price6691⟩
  · unfold CheckedAddress
    rw [target27495]
    exact ⟨move27495, price6663⟩
  · unfold CheckedAddress
    rw [target27496]
    exact ⟨move27496, price6673⟩
  · unfold CheckedAddress
    rw [target27497]
    exact ⟨move27497, price6689⟩
  · unfold CheckedAddress
    rw [target27498]
    exact ⟨move27498, price6657⟩

end Levine.RankThreeLowCharts.Chart71
