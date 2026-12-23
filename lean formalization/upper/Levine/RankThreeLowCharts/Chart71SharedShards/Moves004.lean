import Levine.RankThreeLowCharts.Chart71SharedShards.Input
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart71
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27483 : moveTest 27483 = true := by kernel_check_true
private theorem target27483 : target (flat 27483) = 6692 := of_decide_eq_true (by kernel_check_true)

private theorem move27484 : moveTest 27484 = true := by kernel_check_true
private theorem target27484 : target (flat 27484) = 6686 := of_decide_eq_true (by kernel_check_true)

private theorem move27485 : moveTest 27485 = true := by kernel_check_true
private theorem target27485 : target (flat 27485) = 6656 := of_decide_eq_true (by kernel_check_true)

private theorem move27486 : moveTest 27486 = true := by kernel_check_true
private theorem target27486 : target (flat 27486) = 6658 := of_decide_eq_true (by kernel_check_true)

private theorem move27487 : moveTest 27487 = true := by kernel_check_true
private theorem target27487 : target (flat 27487) = 6668 := of_decide_eq_true (by kernel_check_true)

private theorem move27488 : moveTest 27488 = true := by kernel_check_true
private theorem target27488 : target (flat 27488) = 6666 := of_decide_eq_true (by kernel_check_true)

private theorem move27489 : moveTest 27489 = true := by kernel_check_true
private theorem target27489 : target (flat 27489) = 6676 := of_decide_eq_true (by kernel_check_true)

private theorem move27490 : moveTest 27490 = true := by kernel_check_true
private theorem target27490 : target (flat 27490) = 6684 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 27483 ≤ a) (hi : a < 27491) :
    CheckedAddress a := by
  have choice : a = 27483 ∨ a = 27484 ∨ a = 27485 ∨ a = 27486 ∨ a = 27487 ∨ a = 27488 ∨ a = 27489 ∨ a = 27490 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27483]
    exact ⟨move27483, price6692⟩
  · unfold CheckedAddress
    rw [target27484]
    exact ⟨move27484, price6686⟩
  · unfold CheckedAddress
    rw [target27485]
    exact ⟨move27485, price6656⟩
  · unfold CheckedAddress
    rw [target27486]
    exact ⟨move27486, price6658⟩
  · unfold CheckedAddress
    rw [target27487]
    exact ⟨move27487, price6668⟩
  · unfold CheckedAddress
    rw [target27488]
    exact ⟨move27488, price6666⟩
  · unfold CheckedAddress
    rw [target27489]
    exact ⟨move27489, price6676⟩
  · unfold CheckedAddress
    rw [target27490]
    exact ⟨move27490, price6684⟩

end Levine.RankThreeLowCharts.Chart71
