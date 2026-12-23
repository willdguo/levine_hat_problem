import Levine.RankThreeLowCharts.Chart624SharedShards.Input
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart624
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move87217 : moveTest 87217 = true := by kernel_check_true
private theorem target87217 : target (flat 87217) = 35376 := of_decide_eq_true (by kernel_check_true)

private theorem move87218 : moveTest 87218 = true := by kernel_check_true
private theorem target87218 : target (flat 87218) = 35363 := of_decide_eq_true (by kernel_check_true)

private theorem move87219 : moveTest 87219 = true := by kernel_check_true
private theorem target87219 : target (flat 87219) = 35378 := of_decide_eq_true (by kernel_check_true)

private theorem move87220 : moveTest 87220 = true := by kernel_check_true
private theorem target87220 : target (flat 87220) = 35343 := of_decide_eq_true (by kernel_check_true)

theorem moves15 (a : ℕ) (lo : 87217 ≤ a) (hi : a < 87221) :
    CheckedAddress a := by
  have choice : a = 87217 ∨ a = 87218 ∨ a = 87219 ∨ a = 87220 := by omega
  rcases choice with rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target87217]
    exact ⟨move87217, price35376⟩
  · unfold CheckedAddress
    rw [target87218]
    exact ⟨move87218, price35363⟩
  · unfold CheckedAddress
    rw [target87219]
    exact ⟨move87219, price35378⟩
  · unfold CheckedAddress
    rw [target87220]
    exact ⟨move87220, price35343⟩

end Levine.RankThreeLowCharts.Chart624
