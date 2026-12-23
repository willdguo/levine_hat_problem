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

private theorem move89641 : moveTest 89641 = true := by kernel_check_true
private theorem target89641 : target (flat 89641) = 36668 := of_decide_eq_true (by kernel_check_true)

private theorem move89642 : moveTest 89642 = true := by kernel_check_true
private theorem target89642 : target (flat 89642) = 36676 := of_decide_eq_true (by kernel_check_true)

private theorem move89643 : moveTest 89643 = true := by kernel_check_true
private theorem target89643 : target (flat 89643) = 36681 := of_decide_eq_true (by kernel_check_true)

private theorem move89644 : moveTest 89644 = true := by kernel_check_true
private theorem target89644 : target (flat 89644) = 36692 := of_decide_eq_true (by kernel_check_true)

private theorem move89645 : moveTest 89645 = true := by kernel_check_true
private theorem target89645 : target (flat 89645) = 36674 := of_decide_eq_true (by kernel_check_true)

private theorem move89646 : moveTest 89646 = true := by kernel_check_true
private theorem target89646 : target (flat 89646) = 36666 := of_decide_eq_true (by kernel_check_true)

private theorem move89647 : moveTest 89647 = true := by kernel_check_true
private theorem target89647 : target (flat 89647) = 36693 := of_decide_eq_true (by kernel_check_true)

private theorem move89648 : moveTest 89648 = true := by kernel_check_true
private theorem target89648 : target (flat 89648) = 36691 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 89641 ≤ a) (hi : a < 89649) :
    CheckedAddress a := by
  have choice : a = 89641 ∨ a = 89642 ∨ a = 89643 ∨ a = 89644 ∨ a = 89645 ∨ a = 89646 ∨ a = 89647 ∨ a = 89648 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89641]
    exact ⟨move89641, price36668⟩
  · unfold CheckedAddress
    rw [target89642]
    exact ⟨move89642, price36676⟩
  · unfold CheckedAddress
    rw [target89643]
    exact ⟨move89643, price36681⟩
  · unfold CheckedAddress
    rw [target89644]
    exact ⟨move89644, price36692⟩
  · unfold CheckedAddress
    rw [target89645]
    exact ⟨move89645, price36674⟩
  · unfold CheckedAddress
    rw [target89646]
    exact ⟨move89646, price36666⟩
  · unfold CheckedAddress
    rw [target89647]
    exact ⟨move89647, price36693⟩
  · unfold CheckedAddress
    rw [target89648]
    exact ⟨move89648, price36691⟩

end Levine.RankThreeLowCharts.Chart657
