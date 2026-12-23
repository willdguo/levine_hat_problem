import Levine.RankThreeLowCharts.Chart1323SharedShards.Input
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices007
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

private theorem move113386 : moveTest 113386 = true := by kernel_check_true
private theorem target113386 : target (flat 113386) = 49205 := of_decide_eq_true (by kernel_check_true)

private theorem move113387 : moveTest 113387 = true := by kernel_check_true
private theorem target113387 : target (flat 113387) = 49189 := of_decide_eq_true (by kernel_check_true)

private theorem move113388 : moveTest 113388 = true := by kernel_check_true
private theorem target113388 : target (flat 113388) = 49196 := of_decide_eq_true (by kernel_check_true)

private theorem move113389 : moveTest 113389 = true := by kernel_check_true
private theorem target113389 : target (flat 113389) = 49206 := of_decide_eq_true (by kernel_check_true)

private theorem move113390 : moveTest 113390 = true := by kernel_check_true
private theorem target113390 : target (flat 113390) = 49215 := of_decide_eq_true (by kernel_check_true)

private theorem move113391 : moveTest 113391 = true := by kernel_check_true
private theorem target113391 : target (flat 113391) = 49202 := of_decide_eq_true (by kernel_check_true)

private theorem move113392 : moveTest 113392 = true := by kernel_check_true
private theorem target113392 : target (flat 113392) = 49200 := of_decide_eq_true (by kernel_check_true)

private theorem move113393 : moveTest 113393 = true := by kernel_check_true
private theorem target113393 : target (flat 113393) = 49187 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 113386 ≤ a) (hi : a < 113394) :
    CheckedAddress a := by
  have choice : a = 113386 ∨ a = 113387 ∨ a = 113388 ∨ a = 113389 ∨ a = 113390 ∨ a = 113391 ∨ a = 113392 ∨ a = 113393 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target113386]
    exact ⟨move113386, price49205⟩
  · unfold CheckedAddress
    rw [target113387]
    exact ⟨move113387, price49189⟩
  · unfold CheckedAddress
    rw [target113388]
    exact ⟨move113388, price49196⟩
  · unfold CheckedAddress
    rw [target113389]
    exact ⟨move113389, price49206⟩
  · unfold CheckedAddress
    rw [target113390]
    exact ⟨move113390, price49215⟩
  · unfold CheckedAddress
    rw [target113391]
    exact ⟨move113391, price49202⟩
  · unfold CheckedAddress
    rw [target113392]
    exact ⟨move113392, price49200⟩
  · unfold CheckedAddress
    rw [target113393]
    exact ⟨move113393, price49187⟩

end Levine.RankThreeLowCharts.Chart1323
