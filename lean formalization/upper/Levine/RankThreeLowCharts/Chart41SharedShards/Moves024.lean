import Levine.RankThreeLowCharts.Chart41SharedShards.Input
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart41
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move19059 : moveTest 19059 = true := by kernel_check_true
private theorem target19059 : target (flat 19059) = 3273 := of_decide_eq_true (by kernel_check_true)

private theorem move19060 : moveTest 19060 = true := by kernel_check_true
private theorem target19060 : target (flat 19060) = 3261 := of_decide_eq_true (by kernel_check_true)

private theorem move19061 : moveTest 19061 = true := by kernel_check_true
private theorem target19061 : target (flat 19061) = 3267 := of_decide_eq_true (by kernel_check_true)

private theorem move19062 : moveTest 19062 = true := by kernel_check_true
private theorem target19062 : target (flat 19062) = 3267 := of_decide_eq_true (by kernel_check_true)

private theorem move19063 : moveTest 19063 = true := by kernel_check_true
private theorem target19063 : target (flat 19063) = 3259 := of_decide_eq_true (by kernel_check_true)

private theorem move19064 : moveTest 19064 = true := by kernel_check_true
private theorem target19064 : target (flat 19064) = 3268 := of_decide_eq_true (by kernel_check_true)

private theorem move19065 : moveTest 19065 = true := by kernel_check_true
private theorem target19065 : target (flat 19065) = 3268 := of_decide_eq_true (by kernel_check_true)

private theorem move19066 : moveTest 19066 = true := by kernel_check_true
private theorem target19066 : target (flat 19066) = 3258 := of_decide_eq_true (by kernel_check_true)


theorem moves24 (a : ℕ) (lo : 19059 ≤ a) (hi : a < 19067) :
    CheckedAddress a := by
  have choice : a = 19059 ∨ a = 19060 ∨ a = 19061 ∨ a = 19062 ∨ a = 19063 ∨ a = 19064 ∨ a = 19065 ∨ a = 19066 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target19059]
    exact ⟨move19059, price3273⟩
  · unfold CheckedAddress
    rw [target19060]
    exact ⟨move19060, price3261⟩
  · unfold CheckedAddress
    rw [target19061]
    exact ⟨move19061, price3267⟩
  · unfold CheckedAddress
    rw [target19062]
    exact ⟨move19062, price3267⟩
  · unfold CheckedAddress
    rw [target19063]
    exact ⟨move19063, price3259⟩
  · unfold CheckedAddress
    rw [target19064]
    exact ⟨move19064, price3268⟩
  · unfold CheckedAddress
    rw [target19065]
    exact ⟨move19065, price3268⟩
  · unfold CheckedAddress
    rw [target19066]
    exact ⟨move19066, price3258⟩

end Levine.RankThreeLowCharts.Chart41
