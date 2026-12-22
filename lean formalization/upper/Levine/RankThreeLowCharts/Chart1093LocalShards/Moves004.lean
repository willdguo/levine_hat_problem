import Levine.RankThreeLowCharts.Chart1093LocalShards.Input
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices002
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1093
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109119 : moveTest 109119 = true := by kernel_check_true
private theorem target109119 : target (flat 109119) = 45842 := of_decide_eq_true (by kernel_check_true)

private theorem move109120 : moveTest 109120 = true := by kernel_check_true
private theorem target109120 : target (flat 109120) = 45842 := of_decide_eq_true (by kernel_check_true)

private theorem move109121 : moveTest 109121 = true := by kernel_check_true
private theorem target109121 : target (flat 109121) = 45842 := of_decide_eq_true (by kernel_check_true)

private theorem move109122 : moveTest 109122 = true := by kernel_check_true
private theorem target109122 : target (flat 109122) = 45842 := of_decide_eq_true (by kernel_check_true)

private theorem move109123 : moveTest 109123 = true := by kernel_check_true
private theorem target109123 : target (flat 109123) = 45841 := of_decide_eq_true (by kernel_check_true)

private theorem move109124 : moveTest 109124 = true := by kernel_check_true
private theorem target109124 : target (flat 109124) = 45841 := of_decide_eq_true (by kernel_check_true)

private theorem move109125 : moveTest 109125 = true := by kernel_check_true
private theorem target109125 : target (flat 109125) = 45841 := of_decide_eq_true (by kernel_check_true)

private theorem move109126 : moveTest 109126 = true := by kernel_check_true
private theorem target109126 : target (flat 109126) = 45841 := of_decide_eq_true (by kernel_check_true)


theorem moves4 (a : ℕ) (lo : 109119 ≤ a) (hi : a < 109127) :
    CheckedAddress a := by
  have choice : a = 109119 ∨ a = 109120 ∨ a = 109121 ∨ a = 109122 ∨ a = 109123 ∨ a = 109124 ∨ a = 109125 ∨ a = 109126 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109119]
    exact ⟨move109119, price45842, caps45842⟩
  · unfold CheckedAddress
    rw [target109120]
    exact ⟨move109120, price45842, caps45842⟩
  · unfold CheckedAddress
    rw [target109121]
    exact ⟨move109121, price45842, caps45842⟩
  · unfold CheckedAddress
    rw [target109122]
    exact ⟨move109122, price45842, caps45842⟩
  · unfold CheckedAddress
    rw [target109123]
    exact ⟨move109123, price45841, caps45841⟩
  · unfold CheckedAddress
    rw [target109124]
    exact ⟨move109124, price45841, caps45841⟩
  · unfold CheckedAddress
    rw [target109125]
    exact ⟨move109125, price45841, caps45841⟩
  · unfold CheckedAddress
    rw [target109126]
    exact ⟨move109126, price45841, caps45841⟩

end Levine.RankThreeLowCharts.Chart1093
