import Levine.RankThreeLowCharts.Chart1093LocalShards.Input
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices001
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices002

namespace Levine.RankThreeLowCharts.Chart1093
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109087 : moveTest 109087 = true := by kernel_check_true
private theorem target109087 : target (flat 109087) = 45838 := of_decide_eq_true (by kernel_check_true)

private theorem move109088 : moveTest 109088 = true := by kernel_check_true
private theorem target109088 : target (flat 109088) = 45838 := of_decide_eq_true (by kernel_check_true)

private theorem move109089 : moveTest 109089 = true := by kernel_check_true
private theorem target109089 : target (flat 109089) = 45840 := of_decide_eq_true (by kernel_check_true)

private theorem move109090 : moveTest 109090 = true := by kernel_check_true
private theorem target109090 : target (flat 109090) = 45840 := of_decide_eq_true (by kernel_check_true)

private theorem move109091 : moveTest 109091 = true := by kernel_check_true
private theorem target109091 : target (flat 109091) = 45841 := of_decide_eq_true (by kernel_check_true)

private theorem move109092 : moveTest 109092 = true := by kernel_check_true
private theorem target109092 : target (flat 109092) = 45841 := of_decide_eq_true (by kernel_check_true)

private theorem move109093 : moveTest 109093 = true := by kernel_check_true
private theorem target109093 : target (flat 109093) = 45838 := of_decide_eq_true (by kernel_check_true)

private theorem move109094 : moveTest 109094 = true := by kernel_check_true
private theorem target109094 : target (flat 109094) = 45838 := of_decide_eq_true (by kernel_check_true)


theorem moves0 (a : ℕ) (lo : 109087 ≤ a) (hi : a < 109095) :
    CheckedAddress a := by
  have choice : a = 109087 ∨ a = 109088 ∨ a = 109089 ∨ a = 109090 ∨ a = 109091 ∨ a = 109092 ∨ a = 109093 ∨ a = 109094 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109087]
    exact ⟨move109087, price45838, caps45838⟩
  · unfold CheckedAddress
    rw [target109088]
    exact ⟨move109088, price45838, caps45838⟩
  · unfold CheckedAddress
    rw [target109089]
    exact ⟨move109089, price45840, caps45840⟩
  · unfold CheckedAddress
    rw [target109090]
    exact ⟨move109090, price45840, caps45840⟩
  · unfold CheckedAddress
    rw [target109091]
    exact ⟨move109091, price45841, caps45841⟩
  · unfold CheckedAddress
    rw [target109092]
    exact ⟨move109092, price45841, caps45841⟩
  · unfold CheckedAddress
    rw [target109093]
    exact ⟨move109093, price45838, caps45838⟩
  · unfold CheckedAddress
    rw [target109094]
    exact ⟨move109094, price45838, caps45838⟩

end Levine.RankThreeLowCharts.Chart1093
