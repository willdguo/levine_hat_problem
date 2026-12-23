import Levine.RankThreeLowCharts.Chart349SharedShards.Input
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62278 : moveTest 62278 = true := by kernel_check_true
private theorem target62278 : target (flat 62278) = 21086 := of_decide_eq_true (by kernel_check_true)

private theorem move62279 : moveTest 62279 = true := by kernel_check_true
private theorem target62279 : target (flat 62279) = 21083 := of_decide_eq_true (by kernel_check_true)

private theorem move62280 : moveTest 62280 = true := by kernel_check_true
private theorem target62280 : target (flat 62280) = 21106 := of_decide_eq_true (by kernel_check_true)

private theorem move62281 : moveTest 62281 = true := by kernel_check_true
private theorem target62281 : target (flat 62281) = 21106 := of_decide_eq_true (by kernel_check_true)

private theorem move62282 : moveTest 62282 = true := by kernel_check_true
private theorem target62282 : target (flat 62282) = 21096 := of_decide_eq_true (by kernel_check_true)

private theorem move62283 : moveTest 62283 = true := by kernel_check_true
private theorem target62283 : target (flat 62283) = 21096 := of_decide_eq_true (by kernel_check_true)

private theorem move62284 : moveTest 62284 = true := by kernel_check_true
private theorem target62284 : target (flat 62284) = 21098 := of_decide_eq_true (by kernel_check_true)

private theorem move62285 : moveTest 62285 = true := by kernel_check_true
private theorem target62285 : target (flat 62285) = 21098 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 62278 ≤ a) (hi : a < 62286) :
    CheckedAddress a := by
  have choice : a = 62278 ∨ a = 62279 ∨ a = 62280 ∨ a = 62281 ∨ a = 62282 ∨ a = 62283 ∨ a = 62284 ∨ a = 62285 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62278]
    exact ⟨move62278, price21086⟩
  · unfold CheckedAddress
    rw [target62279]
    exact ⟨move62279, price21083⟩
  · unfold CheckedAddress
    rw [target62280]
    exact ⟨move62280, price21106⟩
  · unfold CheckedAddress
    rw [target62281]
    exact ⟨move62281, price21106⟩
  · unfold CheckedAddress
    rw [target62282]
    exact ⟨move62282, price21096⟩
  · unfold CheckedAddress
    rw [target62283]
    exact ⟨move62283, price21096⟩
  · unfold CheckedAddress
    rw [target62284]
    exact ⟨move62284, price21098⟩
  · unfold CheckedAddress
    rw [target62285]
    exact ⟨move62285, price21098⟩

end Levine.RankThreeLowCharts.Chart349
