import Levine.RankThreeLowCharts.Chart1093LocalShards.Input
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices002
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices003
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices004

namespace Levine.RankThreeLowCharts.Chart1093
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109095 : moveTest 109095 = true := by kernel_check_true
private theorem target109095 : target (flat 109095) = 45840 := of_decide_eq_true (by kernel_check_true)

private theorem move109096 : moveTest 109096 = true := by kernel_check_true
private theorem target109096 : target (flat 109096) = 45840 := of_decide_eq_true (by kernel_check_true)

private theorem move109097 : moveTest 109097 = true := by kernel_check_true
private theorem target109097 : target (flat 109097) = 45841 := of_decide_eq_true (by kernel_check_true)

private theorem move109098 : moveTest 109098 = true := by kernel_check_true
private theorem target109098 : target (flat 109098) = 45841 := of_decide_eq_true (by kernel_check_true)

private theorem move109099 : moveTest 109099 = true := by kernel_check_true
private theorem target109099 : target (flat 109099) = 45842 := of_decide_eq_true (by kernel_check_true)

private theorem move109100 : moveTest 109100 = true := by kernel_check_true
private theorem target109100 : target (flat 109100) = 45842 := of_decide_eq_true (by kernel_check_true)

private theorem move109101 : moveTest 109101 = true := by kernel_check_true
private theorem target109101 : target (flat 109101) = 45844 := of_decide_eq_true (by kernel_check_true)

private theorem move109102 : moveTest 109102 = true := by kernel_check_true
private theorem target109102 : target (flat 109102) = 45844 := of_decide_eq_true (by kernel_check_true)


theorem moves1 (a : ℕ) (lo : 109095 ≤ a) (hi : a < 109103) :
    CheckedAddress a := by
  have choice : a = 109095 ∨ a = 109096 ∨ a = 109097 ∨ a = 109098 ∨ a = 109099 ∨ a = 109100 ∨ a = 109101 ∨ a = 109102 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109095]
    exact ⟨move109095, price45840, caps45840⟩
  · unfold CheckedAddress
    rw [target109096]
    exact ⟨move109096, price45840, caps45840⟩
  · unfold CheckedAddress
    rw [target109097]
    exact ⟨move109097, price45841, caps45841⟩
  · unfold CheckedAddress
    rw [target109098]
    exact ⟨move109098, price45841, caps45841⟩
  · unfold CheckedAddress
    rw [target109099]
    exact ⟨move109099, price45842, caps45842⟩
  · unfold CheckedAddress
    rw [target109100]
    exact ⟨move109100, price45842, caps45842⟩
  · unfold CheckedAddress
    rw [target109101]
    exact ⟨move109101, price45844, caps45844⟩
  · unfold CheckedAddress
    rw [target109102]
    exact ⟨move109102, price45844, caps45844⟩

end Levine.RankThreeLowCharts.Chart1093
