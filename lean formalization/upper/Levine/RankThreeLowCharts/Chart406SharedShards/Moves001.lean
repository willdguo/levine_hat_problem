import Levine.RankThreeLowCharts.Chart406SharedShards.Input
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices000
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

private theorem move67310 : moveTest 67310 = true := by kernel_check_true
private theorem target67310 : target (flat 67310) = 23835 := of_decide_eq_true (by kernel_check_true)

private theorem move67311 : moveTest 67311 = true := by kernel_check_true
private theorem target67311 : target (flat 67311) = 23852 := of_decide_eq_true (by kernel_check_true)

private theorem move67312 : moveTest 67312 = true := by kernel_check_true
private theorem target67312 : target (flat 67312) = 23825 := of_decide_eq_true (by kernel_check_true)

private theorem move67313 : moveTest 67313 = true := by kernel_check_true
private theorem target67313 : target (flat 67313) = 23798 := of_decide_eq_true (by kernel_check_true)

private theorem move67314 : moveTest 67314 = true := by kernel_check_true
private theorem target67314 : target (flat 67314) = 23827 := of_decide_eq_true (by kernel_check_true)

private theorem move67315 : moveTest 67315 = true := by kernel_check_true
private theorem target67315 : target (flat 67315) = 23849 := of_decide_eq_true (by kernel_check_true)

private theorem move67316 : moveTest 67316 = true := by kernel_check_true
private theorem target67316 : target (flat 67316) = 23846 := of_decide_eq_true (by kernel_check_true)

private theorem move67317 : moveTest 67317 = true := by kernel_check_true
private theorem target67317 : target (flat 67317) = 23832 := of_decide_eq_true (by kernel_check_true)

private theorem move67318 : moveTest 67318 = true := by kernel_check_true
private theorem target67318 : target (flat 67318) = 23810 := of_decide_eq_true (by kernel_check_true)

private theorem move67319 : moveTest 67319 = true := by kernel_check_true
private theorem target67319 : target (flat 67319) = 23862 := of_decide_eq_true (by kernel_check_true)

private theorem move67320 : moveTest 67320 = true := by kernel_check_true
private theorem target67320 : target (flat 67320) = 23867 := of_decide_eq_true (by kernel_check_true)

private theorem move67321 : moveTest 67321 = true := by kernel_check_true
private theorem target67321 : target (flat 67321) = 23824 := of_decide_eq_true (by kernel_check_true)

private theorem move67322 : moveTest 67322 = true := by kernel_check_true
private theorem target67322 : target (flat 67322) = 23829 := of_decide_eq_true (by kernel_check_true)

private theorem move67323 : moveTest 67323 = true := by kernel_check_true
private theorem target67323 : target (flat 67323) = 23807 := of_decide_eq_true (by kernel_check_true)

private theorem move67324 : moveTest 67324 = true := by kernel_check_true
private theorem target67324 : target (flat 67324) = 23865 := of_decide_eq_true (by kernel_check_true)

private theorem move67325 : moveTest 67325 = true := by kernel_check_true
private theorem target67325 : target (flat 67325) = 23861 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 67310 ≤ a) (hi : a < 67326) :
    CheckedAddress a := by
  have choice : a = 67310 ∨ a = 67311 ∨ a = 67312 ∨ a = 67313 ∨ a = 67314 ∨ a = 67315 ∨ a = 67316 ∨ a = 67317 ∨ a = 67318 ∨ a = 67319 ∨ a = 67320 ∨ a = 67321 ∨ a = 67322 ∨ a = 67323 ∨ a = 67324 ∨ a = 67325 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target67310]
    exact ⟨move67310, price23835⟩
  · unfold CheckedAddress
    rw [target67311]
    exact ⟨move67311, price23852⟩
  · unfold CheckedAddress
    rw [target67312]
    exact ⟨move67312, price23825⟩
  · unfold CheckedAddress
    rw [target67313]
    exact ⟨move67313, price23798⟩
  · unfold CheckedAddress
    rw [target67314]
    exact ⟨move67314, price23827⟩
  · unfold CheckedAddress
    rw [target67315]
    exact ⟨move67315, price23849⟩
  · unfold CheckedAddress
    rw [target67316]
    exact ⟨move67316, price23846⟩
  · unfold CheckedAddress
    rw [target67317]
    exact ⟨move67317, price23832⟩
  · unfold CheckedAddress
    rw [target67318]
    exact ⟨move67318, price23810⟩
  · unfold CheckedAddress
    rw [target67319]
    exact ⟨move67319, price23862⟩
  · unfold CheckedAddress
    rw [target67320]
    exact ⟨move67320, price23867⟩
  · unfold CheckedAddress
    rw [target67321]
    exact ⟨move67321, price23824⟩
  · unfold CheckedAddress
    rw [target67322]
    exact ⟨move67322, price23829⟩
  · unfold CheckedAddress
    rw [target67323]
    exact ⟨move67323, price23807⟩
  · unfold CheckedAddress
    rw [target67324]
    exact ⟨move67324, price23865⟩
  · unfold CheckedAddress
    rw [target67325]
    exact ⟨move67325, price23861⟩

end Levine.RankThreeLowCharts.Chart406
