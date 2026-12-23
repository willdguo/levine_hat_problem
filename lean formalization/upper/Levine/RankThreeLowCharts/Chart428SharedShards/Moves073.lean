import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68579 : moveTest 68579 = true := by kernel_check_true
private theorem target68579 : target (flat 68579) = 24079 := of_decide_eq_true (by kernel_check_true)

private theorem move68580 : moveTest 68580 = true := by kernel_check_true
private theorem target68580 : target (flat 68580) = 24078 := of_decide_eq_true (by kernel_check_true)

private theorem move68581 : moveTest 68581 = true := by kernel_check_true
private theorem target68581 : target (flat 68581) = 24082 := of_decide_eq_true (by kernel_check_true)

private theorem move68582 : moveTest 68582 = true := by kernel_check_true
private theorem target68582 : target (flat 68582) = 24082 := of_decide_eq_true (by kernel_check_true)

private theorem move68583 : moveTest 68583 = true := by kernel_check_true
private theorem target68583 : target (flat 68583) = 24078 := of_decide_eq_true (by kernel_check_true)

private theorem move68584 : moveTest 68584 = true := by kernel_check_true
private theorem target68584 : target (flat 68584) = 24093 := of_decide_eq_true (by kernel_check_true)

private theorem move68585 : moveTest 68585 = true := by kernel_check_true
private theorem target68585 : target (flat 68585) = 24083 := of_decide_eq_true (by kernel_check_true)

private theorem move68586 : moveTest 68586 = true := by kernel_check_true
private theorem target68586 : target (flat 68586) = 24093 := of_decide_eq_true (by kernel_check_true)

theorem moves73 (a : ℕ) (lo : 68579 ≤ a) (hi : a < 68587) :
    CheckedAddress a := by
  have choice : a = 68579 ∨ a = 68580 ∨ a = 68581 ∨ a = 68582 ∨ a = 68583 ∨ a = 68584 ∨ a = 68585 ∨ a = 68586 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68579]
    exact ⟨move68579, price24079⟩
  · unfold CheckedAddress
    rw [target68580]
    exact ⟨move68580, price24078⟩
  · unfold CheckedAddress
    rw [target68581]
    exact ⟨move68581, price24082⟩
  · unfold CheckedAddress
    rw [target68582]
    exact ⟨move68582, price24082⟩
  · unfold CheckedAddress
    rw [target68583]
    exact ⟨move68583, price24078⟩
  · unfold CheckedAddress
    rw [target68584]
    exact ⟨move68584, price24093⟩
  · unfold CheckedAddress
    rw [target68585]
    exact ⟨move68585, price24083⟩
  · unfold CheckedAddress
    rw [target68586]
    exact ⟨move68586, price24093⟩

end Levine.RankThreeLowCharts.Chart428
