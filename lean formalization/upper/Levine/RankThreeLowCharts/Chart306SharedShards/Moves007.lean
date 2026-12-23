import Levine.RankThreeLowCharts.Chart306SharedShards.Input
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart306
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move59810 : moveTest 59810 = true := by kernel_check_true
private theorem target59810 : target (flat 59810) = 19836 := of_decide_eq_true (by kernel_check_true)

private theorem move59811 : moveTest 59811 = true := by kernel_check_true
private theorem target59811 : target (flat 59811) = 19885 := of_decide_eq_true (by kernel_check_true)

private theorem move59812 : moveTest 59812 = true := by kernel_check_true
private theorem target59812 : target (flat 59812) = 19858 := of_decide_eq_true (by kernel_check_true)

private theorem move59813 : moveTest 59813 = true := by kernel_check_true
private theorem target59813 : target (flat 59813) = 19899 := of_decide_eq_true (by kernel_check_true)

private theorem move59814 : moveTest 59814 = true := by kernel_check_true
private theorem target59814 : target (flat 59814) = 19872 := of_decide_eq_true (by kernel_check_true)

private theorem move59815 : moveTest 59815 = true := by kernel_check_true
private theorem target59815 : target (flat 59815) = 19836 := of_decide_eq_true (by kernel_check_true)

private theorem move59816 : moveTest 59816 = true := by kernel_check_true
private theorem target59816 : target (flat 59816) = 19885 := of_decide_eq_true (by kernel_check_true)

private theorem move59817 : moveTest 59817 = true := by kernel_check_true
private theorem target59817 : target (flat 59817) = 19858 := of_decide_eq_true (by kernel_check_true)

private theorem move59818 : moveTest 59818 = true := by kernel_check_true
private theorem target59818 : target (flat 59818) = 19831 := of_decide_eq_true (by kernel_check_true)

private theorem move59819 : moveTest 59819 = true := by kernel_check_true
private theorem target59819 : target (flat 59819) = 19819 := of_decide_eq_true (by kernel_check_true)

private theorem move59820 : moveTest 59820 = true := by kernel_check_true
private theorem target59820 : target (flat 59820) = 19853 := of_decide_eq_true (by kernel_check_true)

private theorem move59821 : moveTest 59821 = true := by kernel_check_true
private theorem target59821 : target (flat 59821) = 19809 := of_decide_eq_true (by kernel_check_true)

private theorem move59822 : moveTest 59822 = true := by kernel_check_true
private theorem target59822 : target (flat 59822) = 19824 := of_decide_eq_true (by kernel_check_true)

private theorem move59823 : moveTest 59823 = true := by kernel_check_true
private theorem target59823 : target (flat 59823) = 19812 := of_decide_eq_true (by kernel_check_true)

private theorem move59824 : moveTest 59824 = true := by kernel_check_true
private theorem target59824 : target (flat 59824) = 19841 := of_decide_eq_true (by kernel_check_true)

private theorem move59825 : moveTest 59825 = true := by kernel_check_true
private theorem target59825 : target (flat 59825) = 19890 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 59810 ≤ a) (hi : a < 59826) :
    CheckedAddress a := by
  have choice : a = 59810 ∨ a = 59811 ∨ a = 59812 ∨ a = 59813 ∨ a = 59814 ∨ a = 59815 ∨ a = 59816 ∨ a = 59817 ∨ a = 59818 ∨ a = 59819 ∨ a = 59820 ∨ a = 59821 ∨ a = 59822 ∨ a = 59823 ∨ a = 59824 ∨ a = 59825 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target59810]
    exact ⟨move59810, price19836⟩
  · unfold CheckedAddress
    rw [target59811]
    exact ⟨move59811, price19885⟩
  · unfold CheckedAddress
    rw [target59812]
    exact ⟨move59812, price19858⟩
  · unfold CheckedAddress
    rw [target59813]
    exact ⟨move59813, price19899⟩
  · unfold CheckedAddress
    rw [target59814]
    exact ⟨move59814, price19872⟩
  · unfold CheckedAddress
    rw [target59815]
    exact ⟨move59815, price19836⟩
  · unfold CheckedAddress
    rw [target59816]
    exact ⟨move59816, price19885⟩
  · unfold CheckedAddress
    rw [target59817]
    exact ⟨move59817, price19858⟩
  · unfold CheckedAddress
    rw [target59818]
    exact ⟨move59818, price19831⟩
  · unfold CheckedAddress
    rw [target59819]
    exact ⟨move59819, price19819⟩
  · unfold CheckedAddress
    rw [target59820]
    exact ⟨move59820, price19853⟩
  · unfold CheckedAddress
    rw [target59821]
    exact ⟨move59821, price19809⟩
  · unfold CheckedAddress
    rw [target59822]
    exact ⟨move59822, price19824⟩
  · unfold CheckedAddress
    rw [target59823]
    exact ⟨move59823, price19812⟩
  · unfold CheckedAddress
    rw [target59824]
    exact ⟨move59824, price19841⟩
  · unfold CheckedAddress
    rw [target59825]
    exact ⟨move59825, price19890⟩

end Levine.RankThreeLowCharts.Chart306
