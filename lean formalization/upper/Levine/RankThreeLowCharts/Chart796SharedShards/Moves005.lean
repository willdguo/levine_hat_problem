import Levine.RankThreeLowCharts.Chart796SharedShards.Input
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart796
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move97406 : moveTest 97406 = true := by kernel_check_true
private theorem target97406 : target (flat 97406) = 41330 := of_decide_eq_true (by kernel_check_true)

private theorem move97407 : moveTest 97407 = true := by kernel_check_true
private theorem target97407 : target (flat 97407) = 41341 := of_decide_eq_true (by kernel_check_true)

private theorem move97408 : moveTest 97408 = true := by kernel_check_true
private theorem target97408 : target (flat 97408) = 41270 := of_decide_eq_true (by kernel_check_true)

private theorem move97409 : moveTest 97409 = true := by kernel_check_true
private theorem target97409 : target (flat 97409) = 41274 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 97406 ≤ a) (hi : a < 97410) :
    CheckedAddress a := by
  have choice : a = 97406 ∨ a = 97407 ∨ a = 97408 ∨ a = 97409 := by omega
  rcases choice with rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target97406]
    exact ⟨move97406, price41330⟩
  · unfold CheckedAddress
    rw [target97407]
    exact ⟨move97407, price41341⟩
  · unfold CheckedAddress
    rw [target97408]
    exact ⟨move97408, price41270⟩
  · unfold CheckedAddress
    rw [target97409]
    exact ⟨move97409, price41274⟩

end Levine.RankThreeLowCharts.Chart796
