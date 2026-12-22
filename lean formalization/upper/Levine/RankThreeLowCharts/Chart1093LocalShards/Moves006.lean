import Levine.RankThreeLowCharts.Chart1093LocalShards.Input
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices001
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices002

namespace Levine.RankThreeLowCharts.Chart1093
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109135 : moveTest 109135 = true := by kernel_check_true
private theorem target109135 : target (flat 109135) = 45838 := of_decide_eq_true (by kernel_check_true)

private theorem move109136 : moveTest 109136 = true := by kernel_check_true
private theorem target109136 : target (flat 109136) = 45838 := of_decide_eq_true (by kernel_check_true)

private theorem move109137 : moveTest 109137 = true := by kernel_check_true
private theorem target109137 : target (flat 109137) = 45838 := of_decide_eq_true (by kernel_check_true)

private theorem move109138 : moveTest 109138 = true := by kernel_check_true
private theorem target109138 : target (flat 109138) = 45838 := of_decide_eq_true (by kernel_check_true)

private theorem move109139 : moveTest 109139 = true := by kernel_check_true
private theorem target109139 : target (flat 109139) = 45840 := of_decide_eq_true (by kernel_check_true)

private theorem move109140 : moveTest 109140 = true := by kernel_check_true
private theorem target109140 : target (flat 109140) = 45840 := of_decide_eq_true (by kernel_check_true)

private theorem move109141 : moveTest 109141 = true := by kernel_check_true
private theorem target109141 : target (flat 109141) = 45840 := of_decide_eq_true (by kernel_check_true)

private theorem move109142 : moveTest 109142 = true := by kernel_check_true
private theorem target109142 : target (flat 109142) = 45840 := of_decide_eq_true (by kernel_check_true)


theorem moves6 (a : ℕ) (lo : 109135 ≤ a) (hi : a < 109143) :
    CheckedAddress a := by
  have choice : a = 109135 ∨ a = 109136 ∨ a = 109137 ∨ a = 109138 ∨ a = 109139 ∨ a = 109140 ∨ a = 109141 ∨ a = 109142 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109135]
    exact ⟨move109135, price45838, caps45838⟩
  · unfold CheckedAddress
    rw [target109136]
    exact ⟨move109136, price45838, caps45838⟩
  · unfold CheckedAddress
    rw [target109137]
    exact ⟨move109137, price45838, caps45838⟩
  · unfold CheckedAddress
    rw [target109138]
    exact ⟨move109138, price45838, caps45838⟩
  · unfold CheckedAddress
    rw [target109139]
    exact ⟨move109139, price45840, caps45840⟩
  · unfold CheckedAddress
    rw [target109140]
    exact ⟨move109140, price45840, caps45840⟩
  · unfold CheckedAddress
    rw [target109141]
    exact ⟨move109141, price45840, caps45840⟩
  · unfold CheckedAddress
    rw [target109142]
    exact ⟨move109142, price45840, caps45840⟩

end Levine.RankThreeLowCharts.Chart1093
