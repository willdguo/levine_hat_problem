import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45425 : moveTest 45425 = true := by kernel_check_true
private theorem target45425 : target (flat 45425) = 16643 := of_decide_eq_true (by kernel_check_true)

private theorem move45426 : moveTest 45426 = true := by kernel_check_true
private theorem target45426 : target (flat 45426) = 16643 := of_decide_eq_true (by kernel_check_true)

private theorem move45427 : moveTest 45427 = true := by kernel_check_true
private theorem target45427 : target (flat 45427) = 16624 := of_decide_eq_true (by kernel_check_true)

private theorem move45428 : moveTest 45428 = true := by kernel_check_true
private theorem target45428 : target (flat 45428) = 16623 := of_decide_eq_true (by kernel_check_true)

private theorem move45429 : moveTest 45429 = true := by kernel_check_true
private theorem target45429 : target (flat 45429) = 16642 := of_decide_eq_true (by kernel_check_true)

private theorem move45430 : moveTest 45430 = true := by kernel_check_true
private theorem target45430 : target (flat 45430) = 16642 := of_decide_eq_true (by kernel_check_true)

private theorem move45431 : moveTest 45431 = true := by kernel_check_true
private theorem target45431 : target (flat 45431) = 16641 := of_decide_eq_true (by kernel_check_true)

private theorem move45432 : moveTest 45432 = true := by kernel_check_true
private theorem target45432 : target (flat 45432) = 16641 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 45425 ≤ a) (hi : a < 45433) :
    CheckedAddress a := by
  have choice : a = 45425 ∨ a = 45426 ∨ a = 45427 ∨ a = 45428 ∨ a = 45429 ∨ a = 45430 ∨ a = 45431 ∨ a = 45432 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45425]
    exact ⟨move45425, price16643⟩
  · unfold CheckedAddress
    rw [target45426]
    exact ⟨move45426, price16643⟩
  · unfold CheckedAddress
    rw [target45427]
    exact ⟨move45427, price16624⟩
  · unfold CheckedAddress
    rw [target45428]
    exact ⟨move45428, price16623⟩
  · unfold CheckedAddress
    rw [target45429]
    exact ⟨move45429, price16642⟩
  · unfold CheckedAddress
    rw [target45430]
    exact ⟨move45430, price16642⟩
  · unfold CheckedAddress
    rw [target45431]
    exact ⟨move45431, price16641⟩
  · unfold CheckedAddress
    rw [target45432]
    exact ⟨move45432, price16641⟩

end Levine.RankThreeLowCharts.Chart219
