import Levine.RankThreeLowCharts.Chart349SharedShards.Input
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62270 : moveTest 62270 = true := by kernel_check_true
private theorem target62270 : target (flat 62270) = 21097 := of_decide_eq_true (by kernel_check_true)

private theorem move62271 : moveTest 62271 = true := by kernel_check_true
private theorem target62271 : target (flat 62271) = 21097 := of_decide_eq_true (by kernel_check_true)

private theorem move62272 : moveTest 62272 = true := by kernel_check_true
private theorem target62272 : target (flat 62272) = 21087 := of_decide_eq_true (by kernel_check_true)

private theorem move62273 : moveTest 62273 = true := by kernel_check_true
private theorem target62273 : target (flat 62273) = 21087 := of_decide_eq_true (by kernel_check_true)

private theorem move62274 : moveTest 62274 = true := by kernel_check_true
private theorem target62274 : target (flat 62274) = 21090 := of_decide_eq_true (by kernel_check_true)

private theorem move62275 : moveTest 62275 = true := by kernel_check_true
private theorem target62275 : target (flat 62275) = 21090 := of_decide_eq_true (by kernel_check_true)

private theorem move62276 : moveTest 62276 = true := by kernel_check_true
private theorem target62276 : target (flat 62276) = 21086 := of_decide_eq_true (by kernel_check_true)

private theorem move62277 : moveTest 62277 = true := by kernel_check_true
private theorem target62277 : target (flat 62277) = 21083 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 62270 ≤ a) (hi : a < 62278) :
    CheckedAddress a := by
  have choice : a = 62270 ∨ a = 62271 ∨ a = 62272 ∨ a = 62273 ∨ a = 62274 ∨ a = 62275 ∨ a = 62276 ∨ a = 62277 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62270]
    exact ⟨move62270, price21097⟩
  · unfold CheckedAddress
    rw [target62271]
    exact ⟨move62271, price21097⟩
  · unfold CheckedAddress
    rw [target62272]
    exact ⟨move62272, price21087⟩
  · unfold CheckedAddress
    rw [target62273]
    exact ⟨move62273, price21087⟩
  · unfold CheckedAddress
    rw [target62274]
    exact ⟨move62274, price21090⟩
  · unfold CheckedAddress
    rw [target62275]
    exact ⟨move62275, price21090⟩
  · unfold CheckedAddress
    rw [target62276]
    exact ⟨move62276, price21086⟩
  · unfold CheckedAddress
    rw [target62277]
    exact ⟨move62277, price21083⟩

end Levine.RankThreeLowCharts.Chart349
