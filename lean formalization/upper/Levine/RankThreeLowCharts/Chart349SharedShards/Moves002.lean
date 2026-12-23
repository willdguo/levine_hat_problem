import Levine.RankThreeLowCharts.Chart349SharedShards.Input
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62230 : moveTest 62230 = true := by kernel_check_true
private theorem target62230 : target (flat 62230) = 21117 := of_decide_eq_true (by kernel_check_true)

private theorem move62231 : moveTest 62231 = true := by kernel_check_true
private theorem target62231 : target (flat 62231) = 21117 := of_decide_eq_true (by kernel_check_true)

private theorem move62232 : moveTest 62232 = true := by kernel_check_true
private theorem target62232 : target (flat 62232) = 21119 := of_decide_eq_true (by kernel_check_true)

private theorem move62233 : moveTest 62233 = true := by kernel_check_true
private theorem target62233 : target (flat 62233) = 21104 := of_decide_eq_true (by kernel_check_true)

private theorem move62234 : moveTest 62234 = true := by kernel_check_true
private theorem target62234 : target (flat 62234) = 21116 := of_decide_eq_true (by kernel_check_true)

private theorem move62235 : moveTest 62235 = true := by kernel_check_true
private theorem target62235 : target (flat 62235) = 21119 := of_decide_eq_true (by kernel_check_true)

private theorem move62236 : moveTest 62236 = true := by kernel_check_true
private theorem target62236 : target (flat 62236) = 21104 := of_decide_eq_true (by kernel_check_true)

private theorem move62237 : moveTest 62237 = true := by kernel_check_true
private theorem target62237 : target (flat 62237) = 21116 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 62230 ≤ a) (hi : a < 62238) :
    CheckedAddress a := by
  have choice : a = 62230 ∨ a = 62231 ∨ a = 62232 ∨ a = 62233 ∨ a = 62234 ∨ a = 62235 ∨ a = 62236 ∨ a = 62237 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62230]
    exact ⟨move62230, price21117⟩
  · unfold CheckedAddress
    rw [target62231]
    exact ⟨move62231, price21117⟩
  · unfold CheckedAddress
    rw [target62232]
    exact ⟨move62232, price21119⟩
  · unfold CheckedAddress
    rw [target62233]
    exact ⟨move62233, price21104⟩
  · unfold CheckedAddress
    rw [target62234]
    exact ⟨move62234, price21116⟩
  · unfold CheckedAddress
    rw [target62235]
    exact ⟨move62235, price21119⟩
  · unfold CheckedAddress
    rw [target62236]
    exact ⟨move62236, price21104⟩
  · unfold CheckedAddress
    rw [target62237]
    exact ⟨move62237, price21116⟩

end Levine.RankThreeLowCharts.Chart349
