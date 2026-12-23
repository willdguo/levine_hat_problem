import Levine.RankThreeLowCharts.Chart1323SharedShards.Input
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart1323
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move113402 : moveTest 113402 = true := by kernel_check_true
private theorem target113402 : target (flat 113402) = 49203 := of_decide_eq_true (by kernel_check_true)

private theorem move113403 : moveTest 113403 = true := by kernel_check_true
private theorem target113403 : target (flat 113403) = 49215 := of_decide_eq_true (by kernel_check_true)

private theorem move113404 : moveTest 113404 = true := by kernel_check_true
private theorem target113404 : target (flat 113404) = 49214 := of_decide_eq_true (by kernel_check_true)

private theorem move113405 : moveTest 113405 = true := by kernel_check_true
private theorem target113405 : target (flat 113405) = 49202 := of_decide_eq_true (by kernel_check_true)

private theorem move113406 : moveTest 113406 = true := by kernel_check_true
private theorem target113406 : target (flat 113406) = 49205 := of_decide_eq_true (by kernel_check_true)

private theorem move113407 : moveTest 113407 = true := by kernel_check_true
private theorem target113407 : target (flat 113407) = 49204 := of_decide_eq_true (by kernel_check_true)

private theorem move113408 : moveTest 113408 = true := by kernel_check_true
private theorem target113408 : target (flat 113408) = 49189 := of_decide_eq_true (by kernel_check_true)

private theorem move113409 : moveTest 113409 = true := by kernel_check_true
private theorem target113409 : target (flat 113409) = 49206 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 113402 ≤ a) (hi : a < 113410) :
    CheckedAddress a := by
  have choice : a = 113402 ∨ a = 113403 ∨ a = 113404 ∨ a = 113405 ∨ a = 113406 ∨ a = 113407 ∨ a = 113408 ∨ a = 113409 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target113402]
    exact ⟨move113402, price49203⟩
  · unfold CheckedAddress
    rw [target113403]
    exact ⟨move113403, price49215⟩
  · unfold CheckedAddress
    rw [target113404]
    exact ⟨move113404, price49214⟩
  · unfold CheckedAddress
    rw [target113405]
    exact ⟨move113405, price49202⟩
  · unfold CheckedAddress
    rw [target113406]
    exact ⟨move113406, price49205⟩
  · unfold CheckedAddress
    rw [target113407]
    exact ⟨move113407, price49204⟩
  · unfold CheckedAddress
    rw [target113408]
    exact ⟨move113408, price49189⟩
  · unfold CheckedAddress
    rw [target113409]
    exact ⟨move113409, price49206⟩

end Levine.RankThreeLowCharts.Chart1323
