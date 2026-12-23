import Levine.RankThreeLowCharts.Chart349SharedShards.Input
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62286 : moveTest 62286 = true := by kernel_check_true
private theorem target62286 : target (flat 62286) = 21121 := of_decide_eq_true (by kernel_check_true)

private theorem move62287 : moveTest 62287 = true := by kernel_check_true
private theorem target62287 : target (flat 62287) = 21121 := of_decide_eq_true (by kernel_check_true)

private theorem move62288 : moveTest 62288 = true := by kernel_check_true
private theorem target62288 : target (flat 62288) = 21123 := of_decide_eq_true (by kernel_check_true)

private theorem move62289 : moveTest 62289 = true := by kernel_check_true
private theorem target62289 : target (flat 62289) = 21105 := of_decide_eq_true (by kernel_check_true)

private theorem move62290 : moveTest 62290 = true := by kernel_check_true
private theorem target62290 : target (flat 62290) = 21120 := of_decide_eq_true (by kernel_check_true)

private theorem move62291 : moveTest 62291 = true := by kernel_check_true
private theorem target62291 : target (flat 62291) = 21123 := of_decide_eq_true (by kernel_check_true)

private theorem move62292 : moveTest 62292 = true := by kernel_check_true
private theorem target62292 : target (flat 62292) = 21105 := of_decide_eq_true (by kernel_check_true)

private theorem move62293 : moveTest 62293 = true := by kernel_check_true
private theorem target62293 : target (flat 62293) = 21120 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 62286 ≤ a) (hi : a < 62294) :
    CheckedAddress a := by
  have choice : a = 62286 ∨ a = 62287 ∨ a = 62288 ∨ a = 62289 ∨ a = 62290 ∨ a = 62291 ∨ a = 62292 ∨ a = 62293 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62286]
    exact ⟨move62286, price21121⟩
  · unfold CheckedAddress
    rw [target62287]
    exact ⟨move62287, price21121⟩
  · unfold CheckedAddress
    rw [target62288]
    exact ⟨move62288, price21123⟩
  · unfold CheckedAddress
    rw [target62289]
    exact ⟨move62289, price21105⟩
  · unfold CheckedAddress
    rw [target62290]
    exact ⟨move62290, price21120⟩
  · unfold CheckedAddress
    rw [target62291]
    exact ⟨move62291, price21123⟩
  · unfold CheckedAddress
    rw [target62292]
    exact ⟨move62292, price21105⟩
  · unfold CheckedAddress
    rw [target62293]
    exact ⟨move62293, price21120⟩

end Levine.RankThreeLowCharts.Chart349
