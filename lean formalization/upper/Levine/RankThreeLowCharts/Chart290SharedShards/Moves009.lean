import Levine.RankThreeLowCharts.Chart290SharedShards.Input
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart290
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move58281 : moveTest 58281 = true := by kernel_check_true
private theorem target58281 : target (flat 58281) = 19154 := of_decide_eq_true (by kernel_check_true)

private theorem move58282 : moveTest 58282 = true := by kernel_check_true
private theorem target58282 : target (flat 58282) = 19150 := of_decide_eq_true (by kernel_check_true)

private theorem move58283 : moveTest 58283 = true := by kernel_check_true
private theorem target58283 : target (flat 58283) = 19150 := of_decide_eq_true (by kernel_check_true)

private theorem move58284 : moveTest 58284 = true := by kernel_check_true
private theorem target58284 : target (flat 58284) = 19149 := of_decide_eq_true (by kernel_check_true)

private theorem move58285 : moveTest 58285 = true := by kernel_check_true
private theorem target58285 : target (flat 58285) = 19148 := of_decide_eq_true (by kernel_check_true)

private theorem move58286 : moveTest 58286 = true := by kernel_check_true
private theorem target58286 : target (flat 58286) = 19161 := of_decide_eq_true (by kernel_check_true)

private theorem move58287 : moveTest 58287 = true := by kernel_check_true
private theorem target58287 : target (flat 58287) = 19161 := of_decide_eq_true (by kernel_check_true)

private theorem move58288 : moveTest 58288 = true := by kernel_check_true
private theorem target58288 : target (flat 58288) = 19161 := of_decide_eq_true (by kernel_check_true)


theorem moves9 (a : ℕ) (lo : 58281 ≤ a) (hi : a < 58289) :
    CheckedAddress a := by
  have choice : a = 58281 ∨ a = 58282 ∨ a = 58283 ∨ a = 58284 ∨ a = 58285 ∨ a = 58286 ∨ a = 58287 ∨ a = 58288 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target58281]
    exact ⟨move58281, price19154⟩
  · unfold CheckedAddress
    rw [target58282]
    exact ⟨move58282, price19150⟩
  · unfold CheckedAddress
    rw [target58283]
    exact ⟨move58283, price19150⟩
  · unfold CheckedAddress
    rw [target58284]
    exact ⟨move58284, price19149⟩
  · unfold CheckedAddress
    rw [target58285]
    exact ⟨move58285, price19148⟩
  · unfold CheckedAddress
    rw [target58286]
    exact ⟨move58286, price19161⟩
  · unfold CheckedAddress
    rw [target58287]
    exact ⟨move58287, price19161⟩
  · unfold CheckedAddress
    rw [target58288]
    exact ⟨move58288, price19161⟩

end Levine.RankThreeLowCharts.Chart290
