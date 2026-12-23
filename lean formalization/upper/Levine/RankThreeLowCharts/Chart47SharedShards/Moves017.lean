import Levine.RankThreeLowCharts.Chart47SharedShards.Input
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart47
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move20288 : moveTest 20288 = true := by kernel_check_true
private theorem target20288 : target (flat 20288) = 3851 := of_decide_eq_true (by kernel_check_true)

private theorem move20289 : moveTest 20289 = true := by kernel_check_true
private theorem target20289 : target (flat 20289) = 3893 := of_decide_eq_true (by kernel_check_true)

private theorem move20290 : moveTest 20290 = true := by kernel_check_true
private theorem target20290 : target (flat 20290) = 3866 := of_decide_eq_true (by kernel_check_true)

private theorem move20291 : moveTest 20291 = true := by kernel_check_true
private theorem target20291 : target (flat 20291) = 3904 := of_decide_eq_true (by kernel_check_true)

private theorem move20292 : moveTest 20292 = true := by kernel_check_true
private theorem target20292 : target (flat 20292) = 3859 := of_decide_eq_true (by kernel_check_true)

private theorem move20293 : moveTest 20293 = true := by kernel_check_true
private theorem target20293 : target (flat 20293) = 3900 := of_decide_eq_true (by kernel_check_true)

private theorem move20294 : moveTest 20294 = true := by kernel_check_true
private theorem target20294 : target (flat 20294) = 3858 := of_decide_eq_true (by kernel_check_true)

private theorem move20295 : moveTest 20295 = true := by kernel_check_true
private theorem target20295 : target (flat 20295) = 3869 := of_decide_eq_true (by kernel_check_true)

private theorem move20296 : moveTest 20296 = true := by kernel_check_true
private theorem target20296 : target (flat 20296) = 3906 := of_decide_eq_true (by kernel_check_true)

private theorem move20297 : moveTest 20297 = true := by kernel_check_true
private theorem target20297 : target (flat 20297) = 3848 := of_decide_eq_true (by kernel_check_true)

private theorem move20298 : moveTest 20298 = true := by kernel_check_true
private theorem target20298 : target (flat 20298) = 3890 := of_decide_eq_true (by kernel_check_true)

private theorem move20299 : moveTest 20299 = true := by kernel_check_true
private theorem target20299 : target (flat 20299) = 3869 := of_decide_eq_true (by kernel_check_true)

private theorem move20300 : moveTest 20300 = true := by kernel_check_true
private theorem target20300 : target (flat 20300) = 3906 := of_decide_eq_true (by kernel_check_true)

private theorem move20301 : moveTest 20301 = true := by kernel_check_true
private theorem target20301 : target (flat 20301) = 3858 := of_decide_eq_true (by kernel_check_true)

private theorem move20302 : moveTest 20302 = true := by kernel_check_true
private theorem target20302 : target (flat 20302) = 3848 := of_decide_eq_true (by kernel_check_true)

private theorem move20303 : moveTest 20303 = true := by kernel_check_true
private theorem target20303 : target (flat 20303) = 3890 := of_decide_eq_true (by kernel_check_true)

theorem moves17 (a : ℕ) (lo : 20288 ≤ a) (hi : a < 20304) :
    CheckedAddress a := by
  have choice : a = 20288 ∨ a = 20289 ∨ a = 20290 ∨ a = 20291 ∨ a = 20292 ∨ a = 20293 ∨ a = 20294 ∨ a = 20295 ∨ a = 20296 ∨ a = 20297 ∨ a = 20298 ∨ a = 20299 ∨ a = 20300 ∨ a = 20301 ∨ a = 20302 ∨ a = 20303 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target20288]
    exact ⟨move20288, price3851⟩
  · unfold CheckedAddress
    rw [target20289]
    exact ⟨move20289, price3893⟩
  · unfold CheckedAddress
    rw [target20290]
    exact ⟨move20290, price3866⟩
  · unfold CheckedAddress
    rw [target20291]
    exact ⟨move20291, price3904⟩
  · unfold CheckedAddress
    rw [target20292]
    exact ⟨move20292, price3859⟩
  · unfold CheckedAddress
    rw [target20293]
    exact ⟨move20293, price3900⟩
  · unfold CheckedAddress
    rw [target20294]
    exact ⟨move20294, price3858⟩
  · unfold CheckedAddress
    rw [target20295]
    exact ⟨move20295, price3869⟩
  · unfold CheckedAddress
    rw [target20296]
    exact ⟨move20296, price3906⟩
  · unfold CheckedAddress
    rw [target20297]
    exact ⟨move20297, price3848⟩
  · unfold CheckedAddress
    rw [target20298]
    exact ⟨move20298, price3890⟩
  · unfold CheckedAddress
    rw [target20299]
    exact ⟨move20299, price3869⟩
  · unfold CheckedAddress
    rw [target20300]
    exact ⟨move20300, price3906⟩
  · unfold CheckedAddress
    rw [target20301]
    exact ⟨move20301, price3858⟩
  · unfold CheckedAddress
    rw [target20302]
    exact ⟨move20302, price3848⟩
  · unfold CheckedAddress
    rw [target20303]
    exact ⟨move20303, price3890⟩

end Levine.RankThreeLowCharts.Chart47
