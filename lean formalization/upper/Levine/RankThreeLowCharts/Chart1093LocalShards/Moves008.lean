import Levine.RankThreeLowCharts.Chart1093LocalShards.Input
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices002
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1093
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109151 : moveTest 109151 = true := by kernel_check_true
private theorem target109151 : target (flat 109151) = 45841 := of_decide_eq_true (by kernel_check_true)

private theorem move109152 : moveTest 109152 = true := by kernel_check_true
private theorem target109152 : target (flat 109152) = 45841 := of_decide_eq_true (by kernel_check_true)

private theorem move109153 : moveTest 109153 = true := by kernel_check_true
private theorem target109153 : target (flat 109153) = 45841 := of_decide_eq_true (by kernel_check_true)

private theorem move109154 : moveTest 109154 = true := by kernel_check_true
private theorem target109154 : target (flat 109154) = 45841 := of_decide_eq_true (by kernel_check_true)

private theorem move109155 : moveTest 109155 = true := by kernel_check_true
private theorem target109155 : target (flat 109155) = 45842 := of_decide_eq_true (by kernel_check_true)

private theorem move109156 : moveTest 109156 = true := by kernel_check_true
private theorem target109156 : target (flat 109156) = 45842 := of_decide_eq_true (by kernel_check_true)

private theorem move109157 : moveTest 109157 = true := by kernel_check_true
private theorem target109157 : target (flat 109157) = 45842 := of_decide_eq_true (by kernel_check_true)

private theorem move109158 : moveTest 109158 = true := by kernel_check_true
private theorem target109158 : target (flat 109158) = 45842 := of_decide_eq_true (by kernel_check_true)


theorem moves8 (a : ℕ) (lo : 109151 ≤ a) (hi : a < 109159) :
    CheckedAddress a := by
  have choice : a = 109151 ∨ a = 109152 ∨ a = 109153 ∨ a = 109154 ∨ a = 109155 ∨ a = 109156 ∨ a = 109157 ∨ a = 109158 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109151]
    exact ⟨move109151, price45841, caps45841⟩
  · unfold CheckedAddress
    rw [target109152]
    exact ⟨move109152, price45841, caps45841⟩
  · unfold CheckedAddress
    rw [target109153]
    exact ⟨move109153, price45841, caps45841⟩
  · unfold CheckedAddress
    rw [target109154]
    exact ⟨move109154, price45841, caps45841⟩
  · unfold CheckedAddress
    rw [target109155]
    exact ⟨move109155, price45842, caps45842⟩
  · unfold CheckedAddress
    rw [target109156]
    exact ⟨move109156, price45842, caps45842⟩
  · unfold CheckedAddress
    rw [target109157]
    exact ⟨move109157, price45842, caps45842⟩
  · unfold CheckedAddress
    rw [target109158]
    exact ⟨move109158, price45842, caps45842⟩

end Levine.RankThreeLowCharts.Chart1093
