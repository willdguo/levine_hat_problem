import Levine.RankThreeLowCharts.Chart406SharedShards.Input
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart406
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move67294 : moveTest 67294 = true := by kernel_check_true
private theorem target67294 : target (flat 67294) = 23862 := of_decide_eq_true (by kernel_check_true)

private theorem move67295 : moveTest 67295 = true := by kernel_check_true
private theorem target67295 : target (flat 67295) = 23802 := of_decide_eq_true (by kernel_check_true)

private theorem move67296 : moveTest 67296 = true := by kernel_check_true
private theorem target67296 : target (flat 67296) = 23811 := of_decide_eq_true (by kernel_check_true)

private theorem move67297 : moveTest 67297 = true := by kernel_check_true
private theorem target67297 : target (flat 67297) = 23852 := of_decide_eq_true (by kernel_check_true)

private theorem move67298 : moveTest 67298 = true := by kernel_check_true
private theorem target67298 : target (flat 67298) = 23825 := of_decide_eq_true (by kernel_check_true)

private theorem move67299 : moveTest 67299 = true := by kernel_check_true
private theorem target67299 : target (flat 67299) = 23798 := of_decide_eq_true (by kernel_check_true)

private theorem move67300 : moveTest 67300 = true := by kernel_check_true
private theorem target67300 : target (flat 67300) = 23827 := of_decide_eq_true (by kernel_check_true)

private theorem move67301 : moveTest 67301 = true := by kernel_check_true
private theorem target67301 : target (flat 67301) = 23849 := of_decide_eq_true (by kernel_check_true)

private theorem move67302 : moveTest 67302 = true := by kernel_check_true
private theorem target67302 : target (flat 67302) = 23846 := of_decide_eq_true (by kernel_check_true)

private theorem move67303 : moveTest 67303 = true := by kernel_check_true
private theorem target67303 : target (flat 67303) = 23832 := of_decide_eq_true (by kernel_check_true)

private theorem move67304 : moveTest 67304 = true := by kernel_check_true
private theorem target67304 : target (flat 67304) = 23867 := of_decide_eq_true (by kernel_check_true)

private theorem move67305 : moveTest 67305 = true := by kernel_check_true
private theorem target67305 : target (flat 67305) = 23824 := of_decide_eq_true (by kernel_check_true)

private theorem move67306 : moveTest 67306 = true := by kernel_check_true
private theorem target67306 : target (flat 67306) = 23829 := of_decide_eq_true (by kernel_check_true)

private theorem move67307 : moveTest 67307 = true := by kernel_check_true
private theorem target67307 : target (flat 67307) = 23807 := of_decide_eq_true (by kernel_check_true)

private theorem move67308 : moveTest 67308 = true := by kernel_check_true
private theorem target67308 : target (flat 67308) = 23865 := of_decide_eq_true (by kernel_check_true)

private theorem move67309 : moveTest 67309 = true := by kernel_check_true
private theorem target67309 : target (flat 67309) = 23861 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 67294 ≤ a) (hi : a < 67310) :
    CheckedAddress a := by
  have choice : a = 67294 ∨ a = 67295 ∨ a = 67296 ∨ a = 67297 ∨ a = 67298 ∨ a = 67299 ∨ a = 67300 ∨ a = 67301 ∨ a = 67302 ∨ a = 67303 ∨ a = 67304 ∨ a = 67305 ∨ a = 67306 ∨ a = 67307 ∨ a = 67308 ∨ a = 67309 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target67294]
    exact ⟨move67294, price23862⟩
  · unfold CheckedAddress
    rw [target67295]
    exact ⟨move67295, price23802⟩
  · unfold CheckedAddress
    rw [target67296]
    exact ⟨move67296, price23811⟩
  · unfold CheckedAddress
    rw [target67297]
    exact ⟨move67297, price23852⟩
  · unfold CheckedAddress
    rw [target67298]
    exact ⟨move67298, price23825⟩
  · unfold CheckedAddress
    rw [target67299]
    exact ⟨move67299, price23798⟩
  · unfold CheckedAddress
    rw [target67300]
    exact ⟨move67300, price23827⟩
  · unfold CheckedAddress
    rw [target67301]
    exact ⟨move67301, price23849⟩
  · unfold CheckedAddress
    rw [target67302]
    exact ⟨move67302, price23846⟩
  · unfold CheckedAddress
    rw [target67303]
    exact ⟨move67303, price23832⟩
  · unfold CheckedAddress
    rw [target67304]
    exact ⟨move67304, price23867⟩
  · unfold CheckedAddress
    rw [target67305]
    exact ⟨move67305, price23824⟩
  · unfold CheckedAddress
    rw [target67306]
    exact ⟨move67306, price23829⟩
  · unfold CheckedAddress
    rw [target67307]
    exact ⟨move67307, price23807⟩
  · unfold CheckedAddress
    rw [target67308]
    exact ⟨move67308, price23865⟩
  · unfold CheckedAddress
    rw [target67309]
    exact ⟨move67309, price23861⟩

end Levine.RankThreeLowCharts.Chart406
