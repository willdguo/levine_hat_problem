import Levine.RankThreeLowCharts.Chart373SharedShards.Input
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices007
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

private theorem move65411 : moveTest 65411 = true := by kernel_check_true
private theorem target65411 : target (flat 65411) = 22600 := of_decide_eq_true (by kernel_check_true)

private theorem move65412 : moveTest 65412 = true := by kernel_check_true
private theorem target65412 : target (flat 65412) = 22618 := of_decide_eq_true (by kernel_check_true)

private theorem move65413 : moveTest 65413 = true := by kernel_check_true
private theorem target65413 : target (flat 65413) = 22616 := of_decide_eq_true (by kernel_check_true)

private theorem move65414 : moveTest 65414 = true := by kernel_check_true
private theorem target65414 : target (flat 65414) = 22598 := of_decide_eq_true (by kernel_check_true)

private theorem move65415 : moveTest 65415 = true := by kernel_check_true
private theorem target65415 : target (flat 65415) = 22608 := of_decide_eq_true (by kernel_check_true)

private theorem move65416 : moveTest 65416 = true := by kernel_check_true
private theorem target65416 : target (flat 65416) = 22656 := of_decide_eq_true (by kernel_check_true)

private theorem move65417 : moveTest 65417 = true := by kernel_check_true
private theorem target65417 : target (flat 65417) = 22620 := of_decide_eq_true (by kernel_check_true)

private theorem move65418 : moveTest 65418 = true := by kernel_check_true
private theorem target65418 : target (flat 65418) = 22653 := of_decide_eq_true (by kernel_check_true)

private theorem move65419 : moveTest 65419 = true := by kernel_check_true
private theorem target65419 : target (flat 65419) = 22596 := of_decide_eq_true (by kernel_check_true)

private theorem move65420 : moveTest 65420 = true := by kernel_check_true
private theorem target65420 : target (flat 65420) = 22652 := of_decide_eq_true (by kernel_check_true)

private theorem move65421 : moveTest 65421 = true := by kernel_check_true
private theorem target65421 : target (flat 65421) = 22642 := of_decide_eq_true (by kernel_check_true)

private theorem move65422 : moveTest 65422 = true := by kernel_check_true
private theorem target65422 : target (flat 65422) = 22630 := of_decide_eq_true (by kernel_check_true)

private theorem move65423 : moveTest 65423 = true := by kernel_check_true
private theorem target65423 : target (flat 65423) = 22655 := of_decide_eq_true (by kernel_check_true)

private theorem move65424 : moveTest 65424 = true := by kernel_check_true
private theorem target65424 : target (flat 65424) = 22650 := of_decide_eq_true (by kernel_check_true)

private theorem move65425 : moveTest 65425 = true := by kernel_check_true
private theorem target65425 : target (flat 65425) = 22606 := of_decide_eq_true (by kernel_check_true)

private theorem move65426 : moveTest 65426 = true := by kernel_check_true
private theorem target65426 : target (flat 65426) = 22640 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 65411 ≤ a) (hi : a < 65427) :
    CheckedAddress a := by
  have choice : a = 65411 ∨ a = 65412 ∨ a = 65413 ∨ a = 65414 ∨ a = 65415 ∨ a = 65416 ∨ a = 65417 ∨ a = 65418 ∨ a = 65419 ∨ a = 65420 ∨ a = 65421 ∨ a = 65422 ∨ a = 65423 ∨ a = 65424 ∨ a = 65425 ∨ a = 65426 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target65411]
    exact ⟨move65411, price22600⟩
  · unfold CheckedAddress
    rw [target65412]
    exact ⟨move65412, price22618⟩
  · unfold CheckedAddress
    rw [target65413]
    exact ⟨move65413, price22616⟩
  · unfold CheckedAddress
    rw [target65414]
    exact ⟨move65414, price22598⟩
  · unfold CheckedAddress
    rw [target65415]
    exact ⟨move65415, price22608⟩
  · unfold CheckedAddress
    rw [target65416]
    exact ⟨move65416, price22656⟩
  · unfold CheckedAddress
    rw [target65417]
    exact ⟨move65417, price22620⟩
  · unfold CheckedAddress
    rw [target65418]
    exact ⟨move65418, price22653⟩
  · unfold CheckedAddress
    rw [target65419]
    exact ⟨move65419, price22596⟩
  · unfold CheckedAddress
    rw [target65420]
    exact ⟨move65420, price22652⟩
  · unfold CheckedAddress
    rw [target65421]
    exact ⟨move65421, price22642⟩
  · unfold CheckedAddress
    rw [target65422]
    exact ⟨move65422, price22630⟩
  · unfold CheckedAddress
    rw [target65423]
    exact ⟨move65423, price22655⟩
  · unfold CheckedAddress
    rw [target65424]
    exact ⟨move65424, price22650⟩
  · unfold CheckedAddress
    rw [target65425]
    exact ⟨move65425, price22606⟩
  · unfold CheckedAddress
    rw [target65426]
    exact ⟨move65426, price22640⟩

end Levine.RankThreeLowCharts.Chart373
