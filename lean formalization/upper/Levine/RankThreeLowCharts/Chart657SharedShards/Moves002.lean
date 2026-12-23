import Levine.RankThreeLowCharts.Chart657SharedShards.Input
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart657
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89609 : moveTest 89609 = true := by kernel_check_true
private theorem target89609 : target (flat 89609) = 36681 := of_decide_eq_true (by kernel_check_true)

private theorem move89610 : moveTest 89610 = true := by kernel_check_true
private theorem target89610 : target (flat 89610) = 36676 := of_decide_eq_true (by kernel_check_true)

private theorem move89611 : moveTest 89611 = true := by kernel_check_true
private theorem target89611 : target (flat 89611) = 36668 := of_decide_eq_true (by kernel_check_true)

private theorem move89612 : moveTest 89612 = true := by kernel_check_true
private theorem target89612 : target (flat 89612) = 36692 := of_decide_eq_true (by kernel_check_true)

private theorem move89613 : moveTest 89613 = true := by kernel_check_true
private theorem target89613 : target (flat 89613) = 36666 := of_decide_eq_true (by kernel_check_true)

private theorem move89614 : moveTest 89614 = true := by kernel_check_true
private theorem target89614 : target (flat 89614) = 36674 := of_decide_eq_true (by kernel_check_true)

private theorem move89615 : moveTest 89615 = true := by kernel_check_true
private theorem target89615 : target (flat 89615) = 36693 := of_decide_eq_true (by kernel_check_true)

private theorem move89616 : moveTest 89616 = true := by kernel_check_true
private theorem target89616 : target (flat 89616) = 36691 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 89609 ≤ a) (hi : a < 89617) :
    CheckedAddress a := by
  have choice : a = 89609 ∨ a = 89610 ∨ a = 89611 ∨ a = 89612 ∨ a = 89613 ∨ a = 89614 ∨ a = 89615 ∨ a = 89616 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89609]
    exact ⟨move89609, price36681⟩
  · unfold CheckedAddress
    rw [target89610]
    exact ⟨move89610, price36676⟩
  · unfold CheckedAddress
    rw [target89611]
    exact ⟨move89611, price36668⟩
  · unfold CheckedAddress
    rw [target89612]
    exact ⟨move89612, price36692⟩
  · unfold CheckedAddress
    rw [target89613]
    exact ⟨move89613, price36666⟩
  · unfold CheckedAddress
    rw [target89614]
    exact ⟨move89614, price36674⟩
  · unfold CheckedAddress
    rw [target89615]
    exact ⟨move89615, price36693⟩
  · unfold CheckedAddress
    rw [target89616]
    exact ⟨move89616, price36691⟩

end Levine.RankThreeLowCharts.Chart657
