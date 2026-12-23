import Levine.RankThreeLowCharts.Chart349SharedShards.Input
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62246 : moveTest 62246 = true := by kernel_check_true
private theorem target62246 : target (flat 62246) = 21095 := of_decide_eq_true (by kernel_check_true)

private theorem move62247 : moveTest 62247 = true := by kernel_check_true
private theorem target62247 : target (flat 62247) = 21085 := of_decide_eq_true (by kernel_check_true)

private theorem move62248 : moveTest 62248 = true := by kernel_check_true
private theorem target62248 : target (flat 62248) = 21092 := of_decide_eq_true (by kernel_check_true)

private theorem move62249 : moveTest 62249 = true := by kernel_check_true
private theorem target62249 : target (flat 62249) = 21095 := of_decide_eq_true (by kernel_check_true)

private theorem move62250 : moveTest 62250 = true := by kernel_check_true
private theorem target62250 : target (flat 62250) = 21085 := of_decide_eq_true (by kernel_check_true)

private theorem move62251 : moveTest 62251 = true := by kernel_check_true
private theorem target62251 : target (flat 62251) = 21092 := of_decide_eq_true (by kernel_check_true)

private theorem move62252 : moveTest 62252 = true := by kernel_check_true
private theorem target62252 : target (flat 62252) = 21094 := of_decide_eq_true (by kernel_check_true)

private theorem move62253 : moveTest 62253 = true := by kernel_check_true
private theorem target62253 : target (flat 62253) = 21094 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 62246 ≤ a) (hi : a < 62254) :
    CheckedAddress a := by
  have choice : a = 62246 ∨ a = 62247 ∨ a = 62248 ∨ a = 62249 ∨ a = 62250 ∨ a = 62251 ∨ a = 62252 ∨ a = 62253 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62246]
    exact ⟨move62246, price21095⟩
  · unfold CheckedAddress
    rw [target62247]
    exact ⟨move62247, price21085⟩
  · unfold CheckedAddress
    rw [target62248]
    exact ⟨move62248, price21092⟩
  · unfold CheckedAddress
    rw [target62249]
    exact ⟨move62249, price21095⟩
  · unfold CheckedAddress
    rw [target62250]
    exact ⟨move62250, price21085⟩
  · unfold CheckedAddress
    rw [target62251]
    exact ⟨move62251, price21092⟩
  · unfold CheckedAddress
    rw [target62252]
    exact ⟨move62252, price21094⟩
  · unfold CheckedAddress
    rw [target62253]
    exact ⟨move62253, price21094⟩

end Levine.RankThreeLowCharts.Chart349
