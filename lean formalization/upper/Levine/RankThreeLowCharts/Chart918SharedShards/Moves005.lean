import Levine.RankThreeLowCharts.Chart918SharedShards.Input
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart918
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101498 : moveTest 101498 = true := by kernel_check_true
private theorem target101498 : target (flat 101498) = 43810 := of_decide_eq_true (by kernel_check_true)

private theorem move101499 : moveTest 101499 = true := by kernel_check_true
private theorem target101499 : target (flat 101499) = 43810 := of_decide_eq_true (by kernel_check_true)

private theorem move101500 : moveTest 101500 = true := by kernel_check_true
private theorem target101500 : target (flat 101500) = 43803 := of_decide_eq_true (by kernel_check_true)

private theorem move101501 : moveTest 101501 = true := by kernel_check_true
private theorem target101501 : target (flat 101501) = 43803 := of_decide_eq_true (by kernel_check_true)

private theorem move101502 : moveTest 101502 = true := by kernel_check_true
private theorem target101502 : target (flat 101502) = 43809 := of_decide_eq_true (by kernel_check_true)

private theorem move101503 : moveTest 101503 = true := by kernel_check_true
private theorem target101503 : target (flat 101503) = 43809 := of_decide_eq_true (by kernel_check_true)

private theorem move101504 : moveTest 101504 = true := by kernel_check_true
private theorem target101504 : target (flat 101504) = 43808 := of_decide_eq_true (by kernel_check_true)

private theorem move101505 : moveTest 101505 = true := by kernel_check_true
private theorem target101505 : target (flat 101505) = 43808 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 101498 ≤ a) (hi : a < 101506) :
    CheckedAddress a := by
  have choice : a = 101498 ∨ a = 101499 ∨ a = 101500 ∨ a = 101501 ∨ a = 101502 ∨ a = 101503 ∨ a = 101504 ∨ a = 101505 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target101498]
    exact ⟨move101498, price43810⟩
  · unfold CheckedAddress
    rw [target101499]
    exact ⟨move101499, price43810⟩
  · unfold CheckedAddress
    rw [target101500]
    exact ⟨move101500, price43803⟩
  · unfold CheckedAddress
    rw [target101501]
    exact ⟨move101501, price43803⟩
  · unfold CheckedAddress
    rw [target101502]
    exact ⟨move101502, price43809⟩
  · unfold CheckedAddress
    rw [target101503]
    exact ⟨move101503, price43809⟩
  · unfold CheckedAddress
    rw [target101504]
    exact ⟨move101504, price43808⟩
  · unfold CheckedAddress
    rw [target101505]
    exact ⟨move101505, price43808⟩

end Levine.RankThreeLowCharts.Chart918
