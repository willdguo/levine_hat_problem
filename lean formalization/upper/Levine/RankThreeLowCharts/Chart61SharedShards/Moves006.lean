import Levine.RankThreeLowCharts.Chart61SharedShards.Input
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart61
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27289 : moveTest 27289 = true := by kernel_check_true
private theorem target27289 : target (flat 27289) = 6487 := of_decide_eq_true (by kernel_check_true)

private theorem move27290 : moveTest 27290 = true := by kernel_check_true
private theorem target27290 : target (flat 27290) = 6532 := of_decide_eq_true (by kernel_check_true)

private theorem move27291 : moveTest 27291 = true := by kernel_check_true
private theorem target27291 : target (flat 27291) = 6488 := of_decide_eq_true (by kernel_check_true)

private theorem move27292 : moveTest 27292 = true := by kernel_check_true
private theorem target27292 : target (flat 27292) = 6533 := of_decide_eq_true (by kernel_check_true)

private theorem move27293 : moveTest 27293 = true := by kernel_check_true
private theorem target27293 : target (flat 27293) = 6490 := of_decide_eq_true (by kernel_check_true)

private theorem move27294 : moveTest 27294 = true := by kernel_check_true
private theorem target27294 : target (flat 27294) = 6489 := of_decide_eq_true (by kernel_check_true)

private theorem move27295 : moveTest 27295 = true := by kernel_check_true
private theorem target27295 : target (flat 27295) = 6534 := of_decide_eq_true (by kernel_check_true)

private theorem move27296 : moveTest 27296 = true := by kernel_check_true
private theorem target27296 : target (flat 27296) = 6476 := of_decide_eq_true (by kernel_check_true)

private theorem move27297 : moveTest 27297 = true := by kernel_check_true
private theorem target27297 : target (flat 27297) = 6521 := of_decide_eq_true (by kernel_check_true)

private theorem move27298 : moveTest 27298 = true := by kernel_check_true
private theorem target27298 : target (flat 27298) = 6497 := of_decide_eq_true (by kernel_check_true)

private theorem move27299 : moveTest 27299 = true := by kernel_check_true
private theorem target27299 : target (flat 27299) = 6492 := of_decide_eq_true (by kernel_check_true)

private theorem move27300 : moveTest 27300 = true := by kernel_check_true
private theorem target27300 : target (flat 27300) = 6491 := of_decide_eq_true (by kernel_check_true)

private theorem move27301 : moveTest 27301 = true := by kernel_check_true
private theorem target27301 : target (flat 27301) = 6535 := of_decide_eq_true (by kernel_check_true)

private theorem move27302 : moveTest 27302 = true := by kernel_check_true
private theorem target27302 : target (flat 27302) = 6477 := of_decide_eq_true (by kernel_check_true)

private theorem move27303 : moveTest 27303 = true := by kernel_check_true
private theorem target27303 : target (flat 27303) = 6522 := of_decide_eq_true (by kernel_check_true)

private theorem move27304 : moveTest 27304 = true := by kernel_check_true
private theorem target27304 : target (flat 27304) = 6498 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 27289 ≤ a) (hi : a < 27305) :
    CheckedAddress a := by
  have choice : a = 27289 ∨ a = 27290 ∨ a = 27291 ∨ a = 27292 ∨ a = 27293 ∨ a = 27294 ∨ a = 27295 ∨ a = 27296 ∨ a = 27297 ∨ a = 27298 ∨ a = 27299 ∨ a = 27300 ∨ a = 27301 ∨ a = 27302 ∨ a = 27303 ∨ a = 27304 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27289]
    exact ⟨move27289, price6487⟩
  · unfold CheckedAddress
    rw [target27290]
    exact ⟨move27290, price6532⟩
  · unfold CheckedAddress
    rw [target27291]
    exact ⟨move27291, price6488⟩
  · unfold CheckedAddress
    rw [target27292]
    exact ⟨move27292, price6533⟩
  · unfold CheckedAddress
    rw [target27293]
    exact ⟨move27293, price6490⟩
  · unfold CheckedAddress
    rw [target27294]
    exact ⟨move27294, price6489⟩
  · unfold CheckedAddress
    rw [target27295]
    exact ⟨move27295, price6534⟩
  · unfold CheckedAddress
    rw [target27296]
    exact ⟨move27296, price6476⟩
  · unfold CheckedAddress
    rw [target27297]
    exact ⟨move27297, price6521⟩
  · unfold CheckedAddress
    rw [target27298]
    exact ⟨move27298, price6497⟩
  · unfold CheckedAddress
    rw [target27299]
    exact ⟨move27299, price6492⟩
  · unfold CheckedAddress
    rw [target27300]
    exact ⟨move27300, price6491⟩
  · unfold CheckedAddress
    rw [target27301]
    exact ⟨move27301, price6535⟩
  · unfold CheckedAddress
    rw [target27302]
    exact ⟨move27302, price6477⟩
  · unfold CheckedAddress
    rw [target27303]
    exact ⟨move27303, price6522⟩
  · unfold CheckedAddress
    rw [target27304]
    exact ⟨move27304, price6498⟩

end Levine.RankThreeLowCharts.Chart61
