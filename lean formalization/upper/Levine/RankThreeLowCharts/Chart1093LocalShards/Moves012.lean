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

private theorem move109183 : moveTest 109183 = true := by kernel_check_true
private theorem target109183 : target (flat 109183) = 45844 := of_decide_eq_true (by kernel_check_true)

private theorem move109184 : moveTest 109184 = true := by kernel_check_true
private theorem target109184 : target (flat 109184) = 45844 := of_decide_eq_true (by kernel_check_true)

private theorem move109185 : moveTest 109185 = true := by kernel_check_true
private theorem target109185 : target (flat 109185) = 45844 := of_decide_eq_true (by kernel_check_true)

private theorem move109186 : moveTest 109186 = true := by kernel_check_true
private theorem target109186 : target (flat 109186) = 45844 := of_decide_eq_true (by kernel_check_true)

private theorem move109187 : moveTest 109187 = true := by kernel_check_true
private theorem target109187 : target (flat 109187) = 45842 := of_decide_eq_true (by kernel_check_true)

private theorem move109188 : moveTest 109188 = true := by kernel_check_true
private theorem target109188 : target (flat 109188) = 45842 := of_decide_eq_true (by kernel_check_true)

private theorem move109189 : moveTest 109189 = true := by kernel_check_true
private theorem target109189 : target (flat 109189) = 45841 := of_decide_eq_true (by kernel_check_true)

private theorem move109190 : moveTest 109190 = true := by kernel_check_true
private theorem target109190 : target (flat 109190) = 45841 := of_decide_eq_true (by kernel_check_true)


theorem moves12 (a : ℕ) (lo : 109183 ≤ a) (hi : a < 109191) :
    CheckedAddress a := by
  have choice : a = 109183 ∨ a = 109184 ∨ a = 109185 ∨ a = 109186 ∨ a = 109187 ∨ a = 109188 ∨ a = 109189 ∨ a = 109190 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109183]
    exact ⟨move109183, price45844, caps45844⟩
  · unfold CheckedAddress
    rw [target109184]
    exact ⟨move109184, price45844, caps45844⟩
  · unfold CheckedAddress
    rw [target109185]
    exact ⟨move109185, price45844, caps45844⟩
  · unfold CheckedAddress
    rw [target109186]
    exact ⟨move109186, price45844, caps45844⟩
  · unfold CheckedAddress
    rw [target109187]
    exact ⟨move109187, price45842, caps45842⟩
  · unfold CheckedAddress
    rw [target109188]
    exact ⟨move109188, price45842, caps45842⟩
  · unfold CheckedAddress
    rw [target109189]
    exact ⟨move109189, price45841, caps45841⟩
  · unfold CheckedAddress
    rw [target109190]
    exact ⟨move109190, price45841, caps45841⟩

end Levine.RankThreeLowCharts.Chart1093
