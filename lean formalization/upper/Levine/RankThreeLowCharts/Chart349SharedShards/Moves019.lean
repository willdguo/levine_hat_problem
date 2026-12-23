import Levine.RankThreeLowCharts.Chart349SharedShards.Input
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62366 : moveTest 62366 = true := by kernel_check_true
private theorem target62366 : target (flat 62366) = 21101 := of_decide_eq_true (by kernel_check_true)

private theorem move62367 : moveTest 62367 = true := by kernel_check_true
private theorem target62367 : target (flat 62367) = 21101 := of_decide_eq_true (by kernel_check_true)

private theorem move62368 : moveTest 62368 = true := by kernel_check_true
private theorem target62368 : target (flat 62368) = 21119 := of_decide_eq_true (by kernel_check_true)

private theorem move62369 : moveTest 62369 = true := by kernel_check_true
private theorem target62369 : target (flat 62369) = 21119 := of_decide_eq_true (by kernel_check_true)

private theorem move62370 : moveTest 62370 = true := by kernel_check_true
private theorem target62370 : target (flat 62370) = 21117 := of_decide_eq_true (by kernel_check_true)

private theorem move62371 : moveTest 62371 = true := by kernel_check_true
private theorem target62371 : target (flat 62371) = 21104 := of_decide_eq_true (by kernel_check_true)

private theorem move62372 : moveTest 62372 = true := by kernel_check_true
private theorem target62372 : target (flat 62372) = 21118 := of_decide_eq_true (by kernel_check_true)

private theorem move62373 : moveTest 62373 = true := by kernel_check_true
private theorem target62373 : target (flat 62373) = 21117 := of_decide_eq_true (by kernel_check_true)

theorem moves19 (a : ℕ) (lo : 62366 ≤ a) (hi : a < 62374) :
    CheckedAddress a := by
  have choice : a = 62366 ∨ a = 62367 ∨ a = 62368 ∨ a = 62369 ∨ a = 62370 ∨ a = 62371 ∨ a = 62372 ∨ a = 62373 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62366]
    exact ⟨move62366, price21101⟩
  · unfold CheckedAddress
    rw [target62367]
    exact ⟨move62367, price21101⟩
  · unfold CheckedAddress
    rw [target62368]
    exact ⟨move62368, price21119⟩
  · unfold CheckedAddress
    rw [target62369]
    exact ⟨move62369, price21119⟩
  · unfold CheckedAddress
    rw [target62370]
    exact ⟨move62370, price21117⟩
  · unfold CheckedAddress
    rw [target62371]
    exact ⟨move62371, price21104⟩
  · unfold CheckedAddress
    rw [target62372]
    exact ⟨move62372, price21118⟩
  · unfold CheckedAddress
    rw [target62373]
    exact ⟨move62373, price21117⟩

end Levine.RankThreeLowCharts.Chart349
