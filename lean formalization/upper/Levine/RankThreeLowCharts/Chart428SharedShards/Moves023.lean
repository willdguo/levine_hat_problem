import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68179 : moveTest 68179 = true := by kernel_check_true
private theorem target68179 : target (flat 68179) = 24096 := of_decide_eq_true (by kernel_check_true)

private theorem move68180 : moveTest 68180 = true := by kernel_check_true
private theorem target68180 : target (flat 68180) = 24098 := of_decide_eq_true (by kernel_check_true)

private theorem move68181 : moveTest 68181 = true := by kernel_check_true
private theorem target68181 : target (flat 68181) = 24098 := of_decide_eq_true (by kernel_check_true)

private theorem move68182 : moveTest 68182 = true := by kernel_check_true
private theorem target68182 : target (flat 68182) = 24100 := of_decide_eq_true (by kernel_check_true)

private theorem move68183 : moveTest 68183 = true := by kernel_check_true
private theorem target68183 : target (flat 68183) = 24082 := of_decide_eq_true (by kernel_check_true)

private theorem move68184 : moveTest 68184 = true := by kernel_check_true
private theorem target68184 : target (flat 68184) = 24096 := of_decide_eq_true (by kernel_check_true)

private theorem move68185 : moveTest 68185 = true := by kernel_check_true
private theorem target68185 : target (flat 68185) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68186 : moveTest 68186 = true := by kernel_check_true
private theorem target68186 : target (flat 68186) = 24095 := of_decide_eq_true (by kernel_check_true)

theorem moves23 (a : ℕ) (lo : 68179 ≤ a) (hi : a < 68187) :
    CheckedAddress a := by
  have choice : a = 68179 ∨ a = 68180 ∨ a = 68181 ∨ a = 68182 ∨ a = 68183 ∨ a = 68184 ∨ a = 68185 ∨ a = 68186 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68179]
    exact ⟨move68179, price24096⟩
  · unfold CheckedAddress
    rw [target68180]
    exact ⟨move68180, price24098⟩
  · unfold CheckedAddress
    rw [target68181]
    exact ⟨move68181, price24098⟩
  · unfold CheckedAddress
    rw [target68182]
    exact ⟨move68182, price24100⟩
  · unfold CheckedAddress
    rw [target68183]
    exact ⟨move68183, price24082⟩
  · unfold CheckedAddress
    rw [target68184]
    exact ⟨move68184, price24096⟩
  · unfold CheckedAddress
    rw [target68185]
    exact ⟨move68185, price24095⟩
  · unfold CheckedAddress
    rw [target68186]
    exact ⟨move68186, price24095⟩

end Levine.RankThreeLowCharts.Chart428
