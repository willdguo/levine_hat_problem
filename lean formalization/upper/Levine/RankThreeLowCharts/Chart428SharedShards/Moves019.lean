import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68147 : moveTest 68147 = true := by kernel_check_true
private theorem target68147 : target (flat 68147) = 24099 := of_decide_eq_true (by kernel_check_true)

private theorem move68148 : moveTest 68148 = true := by kernel_check_true
private theorem target68148 : target (flat 68148) = 24099 := of_decide_eq_true (by kernel_check_true)

private theorem move68149 : moveTest 68149 = true := by kernel_check_true
private theorem target68149 : target (flat 68149) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68150 : moveTest 68150 = true := by kernel_check_true
private theorem target68150 : target (flat 68150) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68151 : moveTest 68151 = true := by kernel_check_true
private theorem target68151 : target (flat 68151) = 24081 := of_decide_eq_true (by kernel_check_true)

private theorem move68152 : moveTest 68152 = true := by kernel_check_true
private theorem target68152 : target (flat 68152) = 24098 := of_decide_eq_true (by kernel_check_true)

private theorem move68153 : moveTest 68153 = true := by kernel_check_true
private theorem target68153 : target (flat 68153) = 24098 := of_decide_eq_true (by kernel_check_true)

private theorem move68154 : moveTest 68154 = true := by kernel_check_true
private theorem target68154 : target (flat 68154) = 24080 := of_decide_eq_true (by kernel_check_true)

theorem moves19 (a : ℕ) (lo : 68147 ≤ a) (hi : a < 68155) :
    CheckedAddress a := by
  have choice : a = 68147 ∨ a = 68148 ∨ a = 68149 ∨ a = 68150 ∨ a = 68151 ∨ a = 68152 ∨ a = 68153 ∨ a = 68154 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68147]
    exact ⟨move68147, price24099⟩
  · unfold CheckedAddress
    rw [target68148]
    exact ⟨move68148, price24099⟩
  · unfold CheckedAddress
    rw [target68149]
    exact ⟨move68149, price24097⟩
  · unfold CheckedAddress
    rw [target68150]
    exact ⟨move68150, price24097⟩
  · unfold CheckedAddress
    rw [target68151]
    exact ⟨move68151, price24081⟩
  · unfold CheckedAddress
    rw [target68152]
    exact ⟨move68152, price24098⟩
  · unfold CheckedAddress
    rw [target68153]
    exact ⟨move68153, price24098⟩
  · unfold CheckedAddress
    rw [target68154]
    exact ⟨move68154, price24080⟩

end Levine.RankThreeLowCharts.Chart428
