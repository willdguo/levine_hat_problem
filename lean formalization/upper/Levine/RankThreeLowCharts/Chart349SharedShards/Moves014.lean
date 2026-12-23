import Levine.RankThreeLowCharts.Chart349SharedShards.Input
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62326 : moveTest 62326 = true := by kernel_check_true
private theorem target62326 : target (flat 62326) = 21115 := of_decide_eq_true (by kernel_check_true)

private theorem move62327 : moveTest 62327 = true := by kernel_check_true
private theorem target62327 : target (flat 62327) = 21115 := of_decide_eq_true (by kernel_check_true)

private theorem move62328 : moveTest 62328 = true := by kernel_check_true
private theorem target62328 : target (flat 62328) = 21093 := of_decide_eq_true (by kernel_check_true)

private theorem move62329 : moveTest 62329 = true := by kernel_check_true
private theorem target62329 : target (flat 62329) = 21085 := of_decide_eq_true (by kernel_check_true)

private theorem move62330 : moveTest 62330 = true := by kernel_check_true
private theorem target62330 : target (flat 62330) = 21094 := of_decide_eq_true (by kernel_check_true)

private theorem move62331 : moveTest 62331 = true := by kernel_check_true
private theorem target62331 : target (flat 62331) = 21093 := of_decide_eq_true (by kernel_check_true)

private theorem move62332 : moveTest 62332 = true := by kernel_check_true
private theorem target62332 : target (flat 62332) = 21085 := of_decide_eq_true (by kernel_check_true)

private theorem move62333 : moveTest 62333 = true := by kernel_check_true
private theorem target62333 : target (flat 62333) = 21094 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 62326 ≤ a) (hi : a < 62334) :
    CheckedAddress a := by
  have choice : a = 62326 ∨ a = 62327 ∨ a = 62328 ∨ a = 62329 ∨ a = 62330 ∨ a = 62331 ∨ a = 62332 ∨ a = 62333 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62326]
    exact ⟨move62326, price21115⟩
  · unfold CheckedAddress
    rw [target62327]
    exact ⟨move62327, price21115⟩
  · unfold CheckedAddress
    rw [target62328]
    exact ⟨move62328, price21093⟩
  · unfold CheckedAddress
    rw [target62329]
    exact ⟨move62329, price21085⟩
  · unfold CheckedAddress
    rw [target62330]
    exact ⟨move62330, price21094⟩
  · unfold CheckedAddress
    rw [target62331]
    exact ⟨move62331, price21093⟩
  · unfold CheckedAddress
    rw [target62332]
    exact ⟨move62332, price21085⟩
  · unfold CheckedAddress
    rw [target62333]
    exact ⟨move62333, price21094⟩

end Levine.RankThreeLowCharts.Chart349
